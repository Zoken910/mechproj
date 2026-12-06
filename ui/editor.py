"""Tab 1: block editor.

The user builds the signal chain by adding blocks and connecting them.
Exporting, validating and the JSON format all live in config_export.py
(the contract with the backend). This file is only the UI.

Data kept in st.session_state:
  flow   -> StreamlitFlowState: what the canvas shows (nodes, wires, positions)
  meta   -> {block_id: {"block_type": ..., "params": {...}}}: block settings
  ports  -> {wire_id: port}: which input a wire goes into (a / b, setpoint / measured)
"""

import json
import uuid

import streamlit as st
from streamlit_flow import streamlit_flow
from streamlit_flow.elements import StreamlitFlowEdge, StreamlitFlowNode
from streamlit_flow.state import StreamlitFlowState

from blocks import GROUPS, UI_BLOCKS, default_params, param_spec
from config_export import (BLOCK_CATALOG, all_inputs, check_verilog_body, flow_state_to_config,
                           from_backend_config, migrate_ui_config, to_backend_config,
                           validate_config)

# Fixed header the generator writes around the user's Verilog (generar_verilog.py, guide step 10).
# Signals use the chain format: 10 bits without sign, 0 = -range, 512 = 0 V, 1023 = +range.
VERILOG_HEADER = """module usr_<id> (
    input  wire        clk,   // 12 MHz
    input  wire [9:0]  a,     // input a (512 = 0 V); 512 if nothing is connected
    input  wire [9:0]  b,     // input b
    input  wire [15:0] p1,    // register USR_P1 (0x0A), changed live from the Dashboard
    input  wire [15:0] p2,    // register USR_P2 (0x0B)
    output wire [9:0]  y      // output (512 = 0 V). A wire: give it a value with assign
);"""


# ---------------------------------------------------------------- canvas

def _init():
    if "flow" not in st.session_state:
        st.session_state.flow = StreamlitFlowState([], [])
        st.session_state.meta = {}
    st.session_state.setdefault("ports", {})


def _make_node(node_id, block_type, pos):
    ui = UI_BLOCKS[block_type]
    return StreamlitFlowNode(
        id=node_id,
        pos=pos,
        data={"content": f"**{block_type}**  \n{ui['label']}"},
        node_type=ui["node_type"],
        source_position="right",
        target_position="left",
        connectable=True,   # without this, wires cannot be drawn
        deletable=True,
        selectable=True,
        style={"background": ui["color"], "width": "160px", "fontSize": "13px"},
    )


def _make_edge(edge_id, src, dst, port=None):
    return StreamlitFlowEdge(edge_id, src, dst, animated=True, deletable=True,
                             label=port or "", label_show_bg=bool(port))


def _set_flow(nodes, edges):
    # A brand-new state object (new timestamp) tells the canvas to redraw.
    st.session_state.flow = StreamlitFlowState(nodes, edges)


def _add_block(block_type):
    flow = st.session_state.flow
    # ids become Verilog names: letters, numbers and _ only
    node_id = f"{block_type}_{uuid.uuid4().hex[:4]}"
    n = len(flow.nodes)
    pos = (60 + 50 * (n % 6), 60 + 40 * (n % 6))
    _set_flow(flow.nodes + [_make_node(node_id, block_type, pos)], flow.edges)
    st.session_state.meta[node_id] = {"block_type": block_type,
                                      "params": default_params(block_type)}


def _clear():
    _set_flow([], [])
    st.session_state.meta = {}
    st.session_state.ports = {}


def _load_config(cfg):
    """Rebuild the canvas from a UI file (schema 1.1 / 1.2 / 1.3) or a generator file
    ("bloques" / "conexiones")."""
    cfg = from_backend_config(cfg) if "bloques" in cfg else migrate_ui_config(cfg)
    nodes, meta, ports = [], {}, {}
    for i, block in enumerate(cfg.get("blocks", [])):
        btype = block.get("type")
        if btype not in BLOCK_CATALOG:
            raise ValueError(f"Unknown block type: {btype}")
        pos = block.get("position", {"x": 60 + 180 * i, "y": 100})
        nodes.append(_make_node(block["id"], btype, (pos["x"], pos["y"])))
        params = default_params(btype)
        params.update(block.get("params", {}))
        meta[block["id"]] = {"block_type": btype, "params": params}
    edges = []
    for c in cfg.get("connections", []):
        src, dst = c["from"]["block"], c["to"]["block"]
        if src in meta and dst in meta:
            eid = c.get("id", f"{src}-{dst}")
            port = c["to"].get("port")
            show = port if len(all_inputs(meta[dst]["block_type"])) > 1 else None
            if show:
                ports[eid] = port
            edges.append(_make_edge(eid, src, dst, show))
    _set_flow(nodes, edges)
    st.session_state.meta = meta
    st.session_state.ports = ports


# ---------------------------------------------------------- config export

def _auto_port(src_type, dst_type):
    """Default port when the user has not picked one.
    control_pid: a wire from setpoint_reg, generador or spi_in goes to 'setpoint',
    anything else to 'medida'. Other blocks: config_export takes the next free input."""
    if dst_type == "control_pid":
        return "setpoint" if src_type in ("setpoint_reg", "generador", "spi_in") else "medida"
    return None


def build_config(project_name):
    """Turn what is on the canvas into the UI config dict."""
    flow, meta, ports = st.session_state.flow, st.session_state.meta, st.session_state.ports
    nodes = [{"id": n.id, "position": n.position,
              "data": {"content": meta[n.id]["block_type"],
                       "block_type": meta[n.id]["block_type"],
                       "params": meta[n.id]["params"]}}
             for n in flow.nodes if n.id in meta]
    edges = []
    for e in flow.edges:
        if e.source in meta and e.target in meta:
            port = ports.get(e.id) or _auto_port(meta[e.source]["block_type"],
                                                 meta[e.target]["block_type"])
            edges.append({"id": e.id, "source": e.source, "target": e.target,
                          "targetHandle": port})
    return flow_state_to_config(nodes, edges, project_name)


# ------------------------------------------------------------------- UI

def _block_palette():
    st.subheader("Blocks")
    for group in GROUPS:
        st.caption(group)
        for btype, ui in UI_BLOCKS.items():
            if ui["group"] != group:
                continue
            if st.button(f"+ {btype}", key=f"add_{btype}", width="stretch", help=ui["label"]):
                _add_block(btype)
                st.rerun()
    st.divider()
    if st.button("Clear canvas", width="stretch"):
        _clear()
        st.rerun()


def _verilog_panel(node_id, params):
    st.code(VERILOG_HEADER.replace("<id>", node_id), language="verilog")
    params["codigo"] = st.text_area("Module body", params.get("codigo", ""), height=200,
                                    key=f"code_{node_id}",
                                    help="Only the body. The generator adds the header above "
                                         "and 'endmodule'. y is a wire: assign y = ...;")
    for e in check_verilog_body(params["codigo"]):
        st.error(e)
    st.caption("endmodule")
    st.caption("Syntax errors only show up when compiling: read the log in Build & Flash.")


def _port_panel(node_id, btype):
    """Blocks with two inputs: let the user pick where each incoming wire goes."""
    inputs = all_inputs(btype)
    if len(inputs) < 2:
        return
    flow, meta, ports = st.session_state.flow, st.session_state.meta, st.session_state.ports
    incoming = [e for e in flow.edges if e.target == node_id and e.source in meta]
    if not incoming:
        st.caption(f"Inputs: {', '.join(inputs)}. Connect wires to choose which goes where.")
        return
    st.markdown("**Inputs**")
    for e in incoming:
        current = ports.get(e.id) or _auto_port(meta[e.source]["block_type"], btype)
        if current not in inputs:
            # same rule as config_export: next free port in catalog order
            taken = {ports.get(x.id) for x in incoming if x.id != e.id}
            current = next((p for p in inputs if p not in taken), inputs[0])
        src_label = meta[e.source]["block_type"]
        chosen = st.selectbox(f"Wire from {src_label} ({e.source}) goes to",
                              inputs, index=inputs.index(current), key=f"port_{e.id}")
        if chosen != ports.get(e.id) or (e.label or "") != chosen:
            ports[e.id] = chosen
            edges = [_make_edge(x.id, x.source, x.target, ports.get(x.id)) if x.id in ports
                     else x for x in flow.edges]
            _set_flow(flow.nodes, edges)     # redraw so the wire shows its port name
            st.rerun()


def _parameter_panel():
    meta = st.session_state.meta
    ids = [n.id for n in st.session_state.flow.nodes if n.id in meta]
    st.subheader("Parameters")
    if not ids:
        st.caption("Add a block to edit its parameters.")
        return

    selected = st.session_state.flow.selected_id
    index = ids.index(selected) if selected in ids else 0
    node_id = st.selectbox(
        "Block (or click it on the canvas)", ids, index=index,
        format_func=lambda i: f"{meta[i]['block_type']}  ({i})")

    btype = meta[node_id]["block_type"]
    ui = UI_BLOCKS[btype]
    params = meta[node_id]["params"]
    fixed = BLOCK_CATALOG[btype]["backend"]
    st.caption(ui["help"])
    for name in params:
        if name == "codigo":
            _verilog_panel(node_id, params)
        elif name in ui.get("choices", {}):
            options = list(ui["choices"][name])
            params[name] = st.selectbox(name, options, index=options.index(params[name])
                                        if params[name] in options else 0,
                                        key=f"param_{node_id}_{name}")
        else:
            lo, hi, step = param_spec(btype, name)
            value = min(max(type(lo)(params[name]), lo), hi)
            params[name] = st.number_input(
                name, min_value=lo, max_value=hi, step=step, value=value,
                key=f"param_{node_id}_{name}",
                help="Fixed when the FPGA is built" if name in fixed or name == "canal"
                     else "Start value of a register: written after every flash, "
                          "changed live from the Dashboard")
    _port_panel(node_id, btype)


def _import_export(cfg, errors):
    st.subheader("Save / Load")
    for e in errors:
        st.warning(e)
    if cfg["blocks"] and not errors:
        st.success("Diagram is valid.")

    st.download_button("Export JSON (UI, to open it again here)",
                       json.dumps(cfg, indent=2, ensure_ascii=False),
                       file_name="signal_chain.json", mime="application/json",
                       disabled=bool(errors), width="stretch")
    backend_json = json.dumps(to_backend_config(cfg), indent=2, ensure_ascii=False) if not errors else ""
    st.download_button("Export generator JSON (version 3, for generar_verilog.py)", backend_json,
                       file_name="backend_config.json", mime="application/json",
                       disabled=bool(errors), width="stretch")

    uploaded = st.file_uploader("Load a saved diagram (also generator files: bloques / conexiones)",
                                type="json")
    # Only load each file once, otherwise every rerun would reset the canvas.
    if uploaded is not None and st.session_state.get("loaded_file") != uploaded.file_id:
        st.session_state.loaded_file = uploaded.file_id
        try:
            data = json.load(uploaded)
            _load_config(data)
            # Applied on the next run, before the name box is drawn.
            st.session_state.pending_name = data.get("project", {}).get(
                "name", uploaded.name.rsplit(".", 1)[0])
            st.rerun()
        except (ValueError, KeyError, TypeError) as exc:
            st.error(f"Could not load the file: {exc}")


def render():
    _init()
    left, center, right = st.columns([1.3, 5, 2.2])

    with left:
        _block_palette()

    with center:
        if "pending_name" in st.session_state:
            st.session_state.project_name = st.session_state.pop("pending_name")
        st.text_input("Project name", key="project_name",
                      placeholder="Motor Speed Control Demo")
        st.session_state.flow = streamlit_flow(
            "editor", st.session_state.flow, height=540, fit_view=True, min_zoom=0.5,
            allow_new_edges=True, animate_new_edges=True,
            get_node_on_click=True, enable_node_menu=True, enable_edge_menu=True,
            hide_watermark=True)
        st.caption("Drag from the dot on the right of a block to the dot on the left "
                   "of the next one. Right-click a block or wire to delete it. "
                   "Blocks with two inputs (combinar, control_pid, verilog_usuario): "
                   "select the block and choose where each wire goes in the panel on the right.")

    # forget ports of wires that were deleted on the canvas
    alive = {e.id for e in st.session_state.flow.edges}
    st.session_state.ports = {k: v for k, v in st.session_state.ports.items() if k in alive}

    with right:
        _parameter_panel()

    cfg = build_config(st.session_state.get("project_name") or "Untitled")
    errors = validate_config(cfg) if cfg["blocks"] else ["The diagram is empty."]
    with right:
        _import_export(cfg, errors)

    # Shared with the other tabs (Build & Flash and Dashboard read it).
    st.session_state.config = cfg
    st.session_state.config_valid = not errors
    st.session_state.config_errors = errors
