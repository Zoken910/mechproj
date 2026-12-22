"""
config_export.py  -  Interface UI (Patricio) -> Verilog generator (Kenzo, pipeline/generar_verilog.py)

Converts the block editor state (streamlit-flow) into the JSON configuration, validates it with
the same rules as the generator, and translates it into the format the generator reads
("bloques" / "conexiones", version 3).

Block types use the generator's names directly (adc_in, control_pid, ...), so the UI file and the
backend file talk about the same blocks. Old UI files (schema 1.1 / 1.2, with adc_input, pid, ...)
are converted when they are loaded (migrate_ui_config).

Editor convention: every StreamlitFlowNode carries in node.data
    {"content": "<display text>", "block_type": "<type>", "params": {...}}

History
  1.1  DAC outputs instead of PWM (whiteboard 20 Oct)
  1.2  Blocks from the 27 Oct meeting: spi_input, signal_gen, combine, verilog_block,
       sigma_delta_output. Outputs can be DAC or sigma-delta.
  1.3  Step 10 (29 Nov): the generator's block names, control_pid instead of control_p (y_min),
       KI / KD registers, generator shape 4 = noise.
       (22 Dec: same schema, but adc_in only has canal 0 and 1: the FPGA's own ADC replaced the AD7606.)
"""

import hashlib
import json
import math
import re
from datetime import datetime

SCHEMA_VERSION = "1.3"
BACKEND_VERSION = 3

# Default body of a user Verilog block (only the body: no module / endmodule).
DEFAULT_VERILOG = "    assign y = a;   // y is a wire: give it a value with assign\n"

GEN_SHAPES = ("sine", "square", "triangle", "saw", "noise")     # GEN_FORMA 0..4
COMBINE_OPS = ("suma", "resta", "producto")
Y_MIN_CHOICES = (0, 512)          # 512 if the motor driver does not accept negative voltages

# Catalog of the blocks the generator knows (docs/paso9.md, "Para el Paso 10").
#   inputs           -> ports that must be connected
#   optional_inputs  -> ports that may stay empty (they read 512 = 0 V)
#   params           -> default values. "backend" lists the ones that go into the JSON for the
#                       generator (fixed when the FPGA is built); the rest are start values of
#                       UART registers, written after every Synthesize & Flash and changed live
#                       from the Dashboard.
#   channel          -> (min, max) for blocks that have a "canal"
BLOCK_CATALOG = {
    # ---- sources ----
    "adc_in":       {"inputs": [], "outputs": ["out"], "channel": (0, 1),
                     "params": {"canal": 0}, "backend": []},
    "spi_in":       {"inputs": [], "outputs": ["out"], "channel": (0, 1),
                     "params": {"canal": 0}, "backend": []},
    "setpoint_reg": {"inputs": [], "outputs": ["out"],
                     "params": {"value": 512}, "backend": []},            # register 0x04
    "generador":    {"inputs": [], "outputs": ["out"],
                     "params": {"forma": "sine", "freq_hz": 10.0, "amp": 256, "offset": 512},
                     "backend": []},                                       # registers 0x06..0x09
    # ---- processing ----
    "filtro_media": {"inputs": ["x"], "outputs": ["out"],
                     "params": {"log2n": 3}, "backend": ["log2n"]},        # average of 2^log2n samples
    "combinar":     {"inputs": ["a", "b"], "outputs": ["out"],
                     "params": {"op": "resta"}, "backend": ["op"]},
    "control_pid":  {"inputs": ["setpoint", "medida"], "outputs": ["out"],
                     "params": {"kp": 1.0, "ki": 0.0, "kd": 0.0, "y_min": 0},
                     "backend": ["y_min"]},                                # KP 0x05, KI 0x0C, KD 0x0D
    "verilog_usuario": {"inputs": [], "optional_inputs": ["a", "b"], "outputs": ["out"],
                        "params": {"codigo": DEFAULT_VERILOG, "p1": 0, "p2": 0},
                        "backend": ["codigo"]},                            # USR_P1 0x0A, USR_P2 0x0B
    # ---- outputs ----
    "dac_out":         {"inputs": ["x"], "outputs": [], "channel": (1, 2),
                        "params": {"canal": 1}, "backend": []},            # PmodDA2 -> low-pass -> SMA
    "sigma_delta_out": {"inputs": ["x"], "outputs": [], "channel": (1, 2),
                        "params": {"canal": 1}, "backend": []},            # FPGA pin -> RC + op-amp -> SMA
}

OUTPUT_TYPES = ("dac_out", "sigma_delta_out")
SINGLETONS = ("generador", "control_pid")     # the FPGA has one set of registers for each


def all_inputs(block_type):
    """Required and optional input ports of a block type, in catalog order."""
    cat = BLOCK_CATALOG.get(block_type, {})
    return cat.get("inputs", []) + cat.get("optional_inputs", [])


# ---------------------------------------------------------------------------
# Register conversions (docs/registros.md)
# ---------------------------------------------------------------------------
HZ_PER_STEP = 12_000_000 / 2 ** 24           # generator: frequency = GEN_FREQ x 0.715 Hz
KP_MAX, KI_MAX, KD_MAX = 255.99, 1000.0, 0.256


def _reg16(x):
    return max(0, min(0xFFFF, int(round(x))))


def kp_to_reg(kp):            # kp without units: 1.0 -> 256
    return _reg16(kp * 256)


def ki_to_reg(ki_per_s):      # Ki in 1/s with the 1 kHz tick: 40 /s -> 2621
    return _reg16(ki_per_s * 65.536)


def kd_to_reg(kd_s):          # Kd in seconds with the 1 kHz tick: 0.01 s -> 2560
    return _reg16(kd_s * 256000)


def reg_to_kp(r):
    return round(r / 256, 3)


def reg_to_ki(r):
    return round(r / 65.536, 1)


def reg_to_kd(r):
    return round(r / 256000, 4)


def hz_to_gen_freq(hz):
    return max(0, min(0xFFFF, round(hz / HZ_PER_STEP)))


# ---------------------------------------------------------------------------
# Old UI files (schema 1.1 / 1.2) -> 1.3
# ---------------------------------------------------------------------------
OLD_TYPES = {"adc_input": "adc_in", "spi_input": "spi_in", "setpoint": "setpoint_reg",
             "signal_gen": "generador", "lowpass": "filtro_media", "combine": "combinar",
             "pid": "control_pid", "verilog_block": "verilog_usuario",
             "dac_output": "dac_out", "sigma_delta_output": "sigma_delta_out"}
OLD_PORTS = {"in": "x", "measured": "medida"}
OLD_OPS = {"sum": "suma", "difference": "resta", "product": "producto"}


def _migrate_params(old_type, p):
    new = OLD_TYPES[old_type]
    out = dict(BLOCK_CATALOG[new]["params"])
    if "channel" in p:
        out["canal"] = int(p["channel"])
    if old_type == "setpoint":
        out["value"] = int(p.get("value", 512))
    elif old_type == "lowpass":
        alpha = max(min(float(p.get("alpha", 0.125)), 0.5), 1 / 64)
        out["log2n"] = max(1, min(6, round(-math.log2(alpha))))
    elif old_type == "combine":
        out["op"] = OLD_OPS.get(p.get("op"), "resta")
    elif old_type == "pid":
        out.update({k: float(p.get(k, out[k])) for k in ("kp", "ki", "kd")})
        out["y_min"] = 512 if float(p.get("out_min", -1.0)) >= 0 else 0
    elif old_type == "verilog_block":
        out["codigo"] = p.get("code", DEFAULT_VERILOG)
    return out


def migrate_ui_config(cfg):
    """Old UI file (adc_input, pid, ...) -> schema 1.3. Files already in 1.3 come back unchanged.
    Raises ValueError for blocks the team's Verilog library does not have (gain, sum)."""
    if cfg.get("schema_version") == SCHEMA_VERSION:
        return cfg
    blocks = []
    for b in cfg.get("blocks", []):
        t = b.get("type")
        if t in BLOCK_CATALOG:                     # already a new name
            blocks.append(b)
            continue
        if t not in OLD_TYPES:
            raise ValueError(f"Block '{b.get('id')}' has type '{t}', which the Verilog generator "
                             "does not have (only: " + ", ".join(BLOCK_CATALOG) + ")")
        blocks.append({**b, "type": OLD_TYPES[t], "params": _migrate_params(t, b.get("params", {}))})
    connections = []
    for c in cfg.get("connections", []):
        port = c["to"]["port"]
        connections.append({**c, "to": {**c["to"], "port": OLD_PORTS.get(port, port)}})
    return {**cfg, "schema_version": SCHEMA_VERSION, "blocks": blocks, "connections": connections}


# ---------------------------------------------------------------------------
# Editor -> UI config
# ---------------------------------------------------------------------------
DEFAULT_IO = {
    # 2 analog inputs -> the FPGA's own ADC (XADC, 12 bit, 0 to 3.3 V): DIP 15 and DIP 16 of the CMOD A7
    # (since 22.12.2026; before: 8 SMA -> AD7606). 2 SMA outputs <- low-pass <- PmodDA2 or sigma-delta
    "inputs": [{"id": f"adc_ch{i}", "channel": i, "kind": "xadc", "dip_pin": 15 + i, "range_v": [0.0, 3.3]}
               for i in range(2)],
    "outputs": [{"id": "out1", "channel": 1, "kind": "sma_dac_or_sd"},
                {"id": "out2", "channel": 2, "kind": "sma_dac_or_sd"}],
}


def _get(obj, name, default=None):
    """Reads an attribute or dict key (streamlit-flow objects or plain dicts)."""
    if isinstance(obj, dict):
        return obj.get(name, default)
    return getattr(obj, name, default)


def flow_state_to_config(nodes, edges, project_name="Untitled", description=""):
    """Builds the config dict from the block editor nodes/edges."""
    blocks = []
    for n in nodes:
        data = _get(n, "data", {}) or {}
        btype = data.get("block_type")
        defaults = BLOCK_CATALOG.get(btype, {}).get("params", {})
        params = {**defaults, **data.get("params", {})}
        pos = _get(n, "position", None) or _get(n, "pos", None) or {"x": 0, "y": 0}
        if isinstance(pos, (tuple, list)):
            pos = {"x": pos[0], "y": pos[1]}
        blocks.append({"id": _get(n, "id"), "type": btype, "label": data.get("content", btype),
                       "params": params, "position": {"x": pos.get("x", 0), "y": pos.get("y", 0)}})

    # streamlit-flow has no named ports. Port assignment priority:
    # 1) targetHandle if present  2) edge label = port name
    # 3) otherwise the next free input of the target block (catalog order),
    #    e.g. combinar: first wire = a, second = b.
    types_by_id = {b["id"]: b["type"] for b in blocks}
    taken, pending, connections = {}, [], []
    for e in edges:
        dst = _get(e, "target")
        inputs = all_inputs(types_by_id.get(dst))
        port = _get(e, "targetHandle") or None
        label = _get(e, "label") or ""
        if not port and label in inputs:
            port = label
        if port:
            taken.setdefault(dst, set()).add(port)
        pending.append((e, port))
    for e, port in pending:                  # wires without a port take what is left
        src, dst = _get(e, "source"), _get(e, "target")
        if not port:
            inputs = all_inputs(types_by_id.get(dst))
            free = [p for p in inputs if p not in taken.get(dst, set())]
            port = free[0] if free else (inputs[0] if inputs else "x")
            taken.setdefault(dst, set()).add(port)
        connections.append({"id": _get(e, "id"),
                            "from": {"block": src, "port": _get(e, "sourceHandle") or "out"},
                            "to": {"block": dst, "port": port}})

    return {
        "schema_version": SCHEMA_VERSION,
        "project": {"name": project_name,
                    "created": datetime.now().isoformat(timespec="seconds"),
                    "description": description},
        "target": {"board": "cmod_a7_35t", "clock_hz": 12_000_000},
        "io": DEFAULT_IO,
        "blocks": blocks,
        "connections": connections,
    }


# ---------------------------------------------------------------------------
# Rules (the same ones generar_verilog.py checks, so the user sees them while drawing)
# ---------------------------------------------------------------------------
ID_RULE = re.compile(r"[A-Za-z][A-Za-z0-9_]*")


def check_verilog_body(code):
    """Rules for the body of a user Verilog block. Returns a list of errors."""
    code = code or ""
    if re.search(r"\b(module|endmodule)\b", code):
        return ["Write only the body: no 'module' or 'endmodule' (the header is fixed)"]
    if not re.search(r"\bassign\s+y\b", code):
        return ["The output y is a wire: give it a value with 'assign y = ...;' "
                "(for a register: reg [9:0] r; ... assign y = r;)"]
    return []


def validate_config(cfg):
    """Returns a list of error messages (empty = valid)."""
    errors = []
    if cfg.get("schema_version") != SCHEMA_VERSION:
        errors.append(f"schema_version must be {SCHEMA_VERSION}")

    raw = cfg.get("blocks", [])
    blocks = {b["id"]: b for b in raw}
    if len(blocks) != len(raw):
        errors.append("Block IDs are not unique")

    for b in blocks.values():
        t, p = b["type"], b.get("params", {})
        if t not in BLOCK_CATALOG:
            errors.append(f"Block {b['id']}: unknown type '{t}'")
            continue
        if not ID_RULE.fullmatch(str(b["id"])):
            errors.append(f"Block {b['id']}: the id must start with a letter and use only letters, "
                          "numbers and _ (it becomes a Verilog name)")
        rng = BLOCK_CATALOG[t].get("channel")
        if rng and not (isinstance(p.get("canal"), int) and rng[0] <= p["canal"] <= rng[1]):
            errors.append(f"Block {b['id']}: canal must be {rng[0]}..{rng[1]}")
        if t == "combinar" and p.get("op") not in COMBINE_OPS:
            errors.append(f"Block {b['id']}: op must be suma, resta or producto")
        if t == "filtro_media" and not 1 <= int(p.get("log2n", 0)) <= 6:
            errors.append(f"Block {b['id']}: log2n must be 1..6 (average of 2 to 64 samples)")
        if t == "control_pid" and p.get("y_min") not in Y_MIN_CHOICES:
            errors.append(f"Block {b['id']}: y_min must be 0 or 512")
        if t == "generador" and p.get("forma") not in GEN_SHAPES:
            errors.append(f"Block {b['id']}: forma must be one of {', '.join(GEN_SHAPES)}")
        if t == "verilog_usuario":
            for msg in check_verilog_body(p.get("codigo", "")):
                errors.append(f"Block {b['id']}: {msg}")

    types = [b["type"] for b in blocks.values()]
    for t in SINGLETONS:
        if types.count(t) > 1:
            errors.append(f"Only one {t} block is allowed (the FPGA has one set of registers for it)")
    outputs = [b for b in blocks.values() if b["type"] in OUTPUT_TYPES]
    if not outputs:
        errors.append("At least one output block (dac_out or sigma_delta_out) is required")
    used_channels = {}
    for b in outputs:
        ch = b.get("params", {}).get("canal")
        if ch in used_channels:
            errors.append(f"Output {ch} is used twice ({used_channels[ch]} and {b['id']})")
        used_channels[ch] = b["id"]

    used_inputs = set()
    for c in cfg.get("connections", []):
        src, dst = c["from"]["block"], c["to"]["block"]
        if src not in blocks or dst not in blocks:
            errors.append(f"Connection {c['id']}: block does not exist")
            continue
        if c["from"]["port"] not in BLOCK_CATALOG.get(blocks[src]["type"], {}).get("outputs", []):
            errors.append(f"Connection {c['id']}: block {src} has no output")
        if c["to"]["port"] not in all_inputs(blocks[dst]["type"]):
            errors.append(f"Connection {c['id']}: block {dst} has no input '{c['to']['port']}'")
        key = (dst, c["to"]["port"])
        if key in used_inputs:
            errors.append(f"Input {dst}.{c['to']['port']} is connected twice")
        used_inputs.add(key)

    for b in blocks.values():
        for port in BLOCK_CATALOG.get(b["type"], {}).get("inputs", []):
            if (b["id"], port) not in used_inputs:
                errors.append(f"Input {b['id']}.{port} is not connected")

    # No cycles in the digital signal path (feedback goes through the physical plant)
    graph = {bid: [] for bid in blocks}
    for c in cfg.get("connections", []):
        if c["from"]["block"] in graph:
            graph[c["from"]["block"]].append(c["to"]["block"])
    state = {}

    def has_cycle(v):
        state[v] = 1
        for w in graph.get(v, []):
            if state.get(w) == 1 or (state.get(w) is None and has_cycle(w)):
                return True
        state[v] = 2
        return False

    if any(state.get(v) is None and has_cycle(v) for v in graph):
        errors.append("Signal path contains a cycle")
    return errors


# ---------------------------------------------------------------------------
# Backend format: what pipeline/generar_verilog.py reads (version 3)
# ---------------------------------------------------------------------------

def to_backend_config(cfg):
    """UI config -> {"version": 3, "bloques": [...], "conexiones": [...]}.
    bloques: id, tipo, canal (only blocks that have one), params (only what the generator uses).
    conexiones: "de" = source block, "a" = "block.input"."""
    bloques = []
    for b in cfg["blocks"]:
        t, p = b["type"], b.get("params", {})
        if t not in BLOCK_CATALOG:
            raise ValueError(f"Block '{b['id']}': unknown type '{t}'")
        item = {"id": b["id"], "tipo": t}
        if "channel" in BLOCK_CATALOG[t]:
            item["canal"] = int(p["canal"])
        backend = {k: p[k] for k in BLOCK_CATALOG[t]["backend"] if k in p}
        if t == "filtro_media":
            backend["log2n"] = int(backend.get("log2n", 3))
        if t == "control_pid":
            backend["y_min"] = int(backend.get("y_min", 0))
        if backend:
            item["params"] = backend
        bloques.append(item)
    conexiones = [{"de": c["from"]["block"], "a": f"{c['to']['block']}.{c['to']['port']}"}
                  for c in cfg["connections"]]
    return {"version": BACKEND_VERSION, "bloques": bloques, "conexiones": conexiones}


def from_backend_config(bcfg, project_name="Imported"):
    """The other direction: a generator JSON (bloques/conexiones, version 2 or 3) -> UI config,
    so Kenzo's example files open in the editor. control_p (old guide) becomes control_pid."""
    types = {}
    blocks = []
    for i, b in enumerate(bcfg.get("bloques", [])):
        t = "control_pid" if b["tipo"] == "control_p" else b["tipo"]
        if t not in BLOCK_CATALOG:
            raise ValueError(f"Unknown block type in the generator file: {b['tipo']}")
        params = dict(BLOCK_CATALOG[t]["params"])
        params.update(b.get("params", {}))
        if "canal" in b:
            params["canal"] = int(b["canal"])
        types[b["id"]] = t
        blocks.append({"id": b["id"], "type": t, "label": t, "params": params,
                       "position": {"x": 60 + 200 * (i % 4), "y": 60 + 140 * (i // 4)}})
    connections = []
    for i, c in enumerate(bcfg.get("conexiones", [])):
        dst, _, port = c["a"].partition(".")
        if not port:                                 # "a": "mot" = the only input of the block
            ins = all_inputs(types.get(dst))
            port = ins[0] if ins else "x"
        connections.append({"id": f"e{i}_{c['de']}_{dst}", "from": {"block": c["de"], "port": "out"},
                            "to": {"block": dst, "port": port}})
    return {"schema_version": SCHEMA_VERSION,
            "project": {"name": project_name, "created": datetime.now().isoformat(timespec="seconds"),
                        "description": ""},
            "target": {"board": "cmod_a7_35t", "clock_hz": 12_000_000},
            "io": DEFAULT_IO, "blocks": blocks, "connections": connections}


def fingerprint(backend_cfg):
    """Copy of huella() in pipeline/generar_verilog.py (guide, step 10): what register 0x1B
    reads after this diagram is loaded. generator.huella() uses Kenzo's own function when the
    file exists; this copy is only the fallback."""
    return int(hashlib.sha1(json.dumps(backend_cfg, sort_keys=True).encode()).hexdigest()[:4], 16)


# ---------------------------------------------------------------------------
# Registers written after every flash (start values from the editor)
# ---------------------------------------------------------------------------

def start_registers(cfg):
    """Register values that come from the blocks in the diagram (editor start values)."""
    regs = {}
    for b in cfg.get("blocks", []):
        t, p = b["type"], b.get("params", {})
        if t == "setpoint_reg":
            regs["SETPOINT"] = int(p.get("value", 512))
        elif t == "control_pid":
            regs["KP"] = kp_to_reg(p.get("kp", 1.0))
            regs["KI"] = ki_to_reg(p.get("ki", 0.0))
            regs["KD"] = kd_to_reg(p.get("kd", 0.0))
        elif t == "generador":
            regs["GEN_FORMA"] = GEN_SHAPES.index(p.get("forma", "sine"))
            regs["GEN_FREQ"] = hz_to_gen_freq(float(p.get("freq_hz", 10.0)))
            regs["GEN_AMP"] = int(p.get("amp", 256))
            regs["GEN_OFFSET"] = int(p.get("offset", 512))
        elif t == "verilog_usuario":
            regs["USR_P1"] = int(p.get("p1", 0))
            regs["USR_P2"] = int(p.get("p2", 0))
    return regs


def save_config(cfg, path="signal_chain.json"):
    errors = validate_config(cfg)
    if errors:
        raise ValueError("Invalid configuration:\n- " + "\n- ".join(errors))
    with open(path, "w", encoding="utf-8") as f:
        json.dump(cfg, f, indent=2, ensure_ascii=False)
    return path


def load_config(path="signal_chain.json"):
    """Read (and convert, if old) a UI config file and validate it."""
    with open(path, encoding="utf-8") as f:
        cfg = json.load(f)
    cfg = from_backend_config(cfg) if "bloques" in cfg else migrate_ui_config(cfg)
    errors = validate_config(cfg)
    if errors:
        raise ValueError("Invalid configuration:\n- " + "\n- ".join(errors))
    return cfg
