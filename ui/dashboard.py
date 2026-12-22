"""Tab 3: Dashboard.

Left: settings written over UART and read back (the professor's "UART input-output").
  Only the panels for blocks that are in the diagram are shown.
Right: live plots of the fast SPI data (8 inputs, 2 outputs), and sliders that send
  values back to the FPGA over SPI (spi_input blocks).

Values on the signal chain are 10 bit: 0 = -range, 512 = 0 V, 1023 = +range.
"""

import time
from collections import deque

import plotly.graph_objects as go
import streamlit as st

import backend
import hw
from config_export import (GEN_SHAPES, HZ_PER_STEP, KD_MAX, KI_MAX, hz_to_gen_freq, kd_to_reg,
                           ki_to_reg, kp_to_reg, reg_to_kd, reg_to_ki, reg_to_kp, start_registers,
                           to_backend_config)

HISTORY = 600          # samples kept for the plot


# ------------------------------------------------------------ helpers

def _types():
    cfg = st.session_state.get("config") or {"blocks": []}
    return [b["type"] for b in cfg["blocks"]]


def _expected_fingerprint():
    if not st.session_state.get("config_valid"):
        return None
    try:
        return hw.huella(to_backend_config(st.session_state.config))
    except ValueError:
        return None


def _apply(name, value, label=None):
    """Write one register, read it back and leave a message for the user."""
    back, ok = backend.write_confirm(name, value)
    st.session_state.setdefault("readback", {})[name] = (int(value) & 0xFFFF, back, ok)


def _show_readback(*names):
    for name in names:
        info = st.session_state.get("readback", {}).get(name)
        if info is None:
            continue
        sent, back, ok = info
        if ok:
            st.caption(f"{name}: the FPGA confirms {back}")
        else:
            st.warning(f"{name}: sent {sent} but the FPGA reads {back}. Check the UART cable.")


def _start(name, default, from_reg=lambda r: r):
    """Slider start: what was written last, else the editor's start value, else the default."""
    reg = st.session_state.get("settings", {}).get(name)
    if reg is None:
        reg = start_registers(st.session_state.get("config") or {}).get(name)
    return default if reg is None else from_reg(reg)


def _slider_with_write(label, name, lo, hi, default, to_reg=lambda v: v, from_reg=lambda r: r, **kw):
    """A slider that writes its register when the user lets go of it."""
    key = f"dash_{name}"
    if key not in st.session_state:
        st.session_state[key] = type(lo)(min(max(_start(name, default, from_reg), lo), hi))
    st.slider(label, lo, hi, key=key,
              on_change=lambda: _apply(name, to_reg(st.session_state[key])), **kw)


# ------------------------------------------------------------ panels

def _status_panel():
    st.subheader("FPGA")
    if st.button("Check connection"):
        fid = backend.read("ID")
        st.session_state.conn_check = fid
    fid = st.session_state.get("conn_check")
    if fid is not None:
        if fid == backend.FPGA_ID:
            st.success("Connected: ID 0xA7A7")
        else:
            st.error(f"ID reads 0x{fid:04X} instead of 0xA7A7. Is the FPGA loaded and the UART connected?")

    sd = backend.read("SALIDAS_SD")
    st.caption(f"Output 1: {'sigma-delta' if sd & 1 else 'DAC'} · "
               f"Output 2: {'sigma-delta' if sd & 2 else 'DAC'}")
    expected = _expected_fingerprint()
    loaded = backend.read("BUILD_ID")
    if expected is None:
        st.caption("Fix the diagram in the editor to compare it with the FPGA.")
    elif loaded == expected:
        st.success(f"The FPGA runs the diagram in the editor (0x{loaded:04X})")
    else:
        st.warning(f"The FPGA runs a different diagram (0x{loaded:04X}, editor 0x{expected:04X}). "
                   "Build & Flash again.")


def _control_panel(types):
    st.subheader("Outputs and loop")
    ctrl = backend.read("CONTROL")
    enabled = st.toggle("Outputs enabled", value=bool(ctrl & 1), key="dash_enable")
    closed = st.toggle("Closed loop (the diagram drives the outputs)", value=bool(ctrl & 2),
                       key="dash_closed", help="Off = manual mode: the outputs take the "
                                               "values of the two sliders below.")
    new_ctrl = int(enabled) | (int(closed) << 1)
    if new_ctrl != ctrl:
        _apply("CONTROL", new_ctrl)
    _show_readback("CONTROL")

    if not closed:
        _slider_with_write("Output 1 manual (0 = 0 V, 4095 = 3.3 V)", "DAC1_MANUAL", 0, 4095, 0)
        _slider_with_write("Output 2 manual", "DAC2_MANUAL", 0, 4095, 0)
        _show_readback("DAC1_MANUAL", "DAC2_MANUAL")

    if "setpoint_reg" in types:
        _slider_with_write("Setpoint (512 = 0 V)", "SETPOINT", 0, 1023, 512)
        _show_readback("SETPOINT")
    if "control_pid" in types:
        st.markdown("**PID gains** (docs/registros.md)")
        _slider_with_write("Kp", "KP", 0.0, 20.0, 1.0, to_reg=kp_to_reg, from_reg=reg_to_kp, step=0.05,
                           help="KP (0x05) = round(Kp x 256): 1.0 -> 256. Up to 255.99 in the register.")
        _slider_with_write("Ki (1/s)", "KI", 0.0, KI_MAX, 0.0, to_reg=ki_to_reg, from_reg=reg_to_ki,
                           step=1.0, help="KI (0x0C) = round(Ki x 65.536), 1 kHz tick: 40 /s -> 2621. "
                                          "0 = no integral (P controller).")
        _slider_with_write("Kd (s)", "KD", 0.0, KD_MAX, 0.0, to_reg=kd_to_reg, from_reg=reg_to_kd,
                           step=0.001, format="%.3f",
                           help="KD (0x0D) = round(Kd x 256000): 0.01 s -> 2560. Put a filtro_media "
                                "before 'medida' if you use it.")
        regs = {n: st.session_state.get(f"dash_{n}") for n in ("KP", "KI", "KD")}
        st.caption(f"Registers: KP = {kp_to_reg(regs['KP'])}, KI = {ki_to_reg(regs['KI'])}, "
                   f"KD = {kd_to_reg(regs['KD'])}")
        _show_readback("KP", "KI", "KD")


def _generator_panel():
    st.subheader("Signal generator")
    names = {"sine": "0 sine", "square": "1 square", "triangle": "2 triangle", "saw": "3 saw",
             "noise": "4 noise"}
    start = start_registers(st.session_state.get("config") or {})
    settings = st.session_state.get("settings", {})
    get = lambda n, d: settings.get(n, start.get(n, d))
    shape = st.selectbox("Shape (GEN_FORMA 0x06)", GEN_SHAPES, index=min(get("GEN_FORMA", 0), 4),
                         format_func=names.get, key="gen_shape")
    hz = st.slider("Frequency in Hz (GEN_FREQ 0x07 = Hz / 0.715)", 0.7, 2000.0,
                   float(round(get("GEN_FREQ", 14) * HZ_PER_STEP, 1)), key="gen_hz",
                   disabled=shape == "noise")
    amp = st.slider("Amplitude (GEN_AMP 0x08, 512 = full range)", 0, 1023, get("GEN_AMP", 256), key="gen_amp")
    offset = st.slider("Center (GEN_OFFSET 0x09, 512 = 0 V)", 0, 1023, get("GEN_OFFSET", 512),
                       key="gen_offset")
    if st.button("Send to generator"):
        for name, v in (("GEN_FORMA", GEN_SHAPES.index(shape)), ("GEN_FREQ", hz_to_gen_freq(hz)),
                        ("GEN_AMP", amp), ("GEN_OFFSET", offset)):
            _apply(name, v)
    info = st.session_state.get("readback", {}).get("GEN_FREQ")
    if info and info[2]:
        st.caption(f"Real frequency: GEN_FREQ = {info[1]} -> {info[1] * HZ_PER_STEP:.1f} Hz")
    _show_readback("GEN_FORMA", "GEN_FREQ", "GEN_AMP", "GEN_OFFSET")


def _verilog_params_panel():
    st.subheader("verilog_usuario parameters")
    st.caption("p1 (USR_P1 0x0A) and p2 (USR_P2 0x0B) inside your Verilog code. "
               "Example: gain with p1, 256 = 1.0.")
    c1, c2 = st.columns(2)
    for col, name in ((c1, "USR_P1"), (c2, "USR_P2")):
        with col:
            v = st.number_input(name, 0, 65535, int(_start(name, 0)), key=f"dash_{name}")
            if st.button(f"Write {name}"):
                _apply(name, v)
    _show_readback("USR_P1", "USR_P2")


def _spi_in_panel(types):
    cfg = st.session_state.config
    channels = sorted({b["params"]["canal"] for b in cfg["blocks"] if b["type"] == "spi_in"})
    st.subheader("Send to the FPGA over SPI")
    st.caption("Values for the Pi Input blocks, sent with every live-data frame (no rebuild).")
    for ch in channels:
        st.slider(f"Pi input, channel {ch} (512 = 0 V)", 0, 1023, 512, key=f"spi_in{ch}")
    if st.button("Read back from the FPGA"):
        st.session_state.spi_readback = [backend.read(f"SPI_IN{ch}") for ch in (0, 1)]
    if st.session_state.get("spi_readback"):
        r = st.session_state.spi_readback
        st.caption(f"FPGA has: channel 0 = {r[0]}, channel 1 = {r[1]}")


# ------------------------------------------------------------ live plot

def _buffer():
    if "live" not in st.session_state:
        st.session_state.live = {"t": deque(maxlen=HISTORY), "adc": deque(maxlen=HISTORY),
                                 "out": deque(maxlen=HISTORY), "t0": time.time()}
    return st.session_state.live


def _read_frames(n, send):
    buf = _buffer()
    for _ in range(n):
        try:
            m = backend.read_sample(send)
        except IOError as exc:            # bad SPI frame: show it once, keep going
            st.session_state.live_error = str(exc)
            continue
        buf["t"].append(time.time() - buf["t0"])
        buf["adc"].append(m["adc_v"])
        buf["out"].append(m["dac_v"])


@st.fragment(run_every=0.5)
def _live_plot():
    types = _types()
    running = st.session_state.get("live_on", False)
    send = None
    if "spi_in" in types:
        send = (st.session_state.get("spi_in0", 512), st.session_state.get("spi_in1", 512))
    if running:
        _read_frames(20, send)
    buf = _buffer()
    sd = backend.read("SALIDAS_SD")
    out_names = [f"Output 1 ({'sigma-delta' if sd & 1 else 'DAC'})",
                 f"Output 2 ({'sigma-delta' if sd & 2 else 'DAC'})"]
    chans = st.session_state.get("live_channels", [0])
    t = list(buf["t"])

    fig_in = go.Figure()
    for ch in chans:
        fig_in.add_trace(go.Scatter(x=t, y=[s[ch] for s in buf["adc"]], mode="lines",
                                    name=f"Input {ch}"))
    fig_in.update_layout(height=260, margin=dict(l=10, r=10, t=30, b=10), title="Inputs (V)",
                         xaxis_title="s", legend=dict(orientation="h"))
    st.plotly_chart(fig_in, width="stretch")

    fig_out = go.Figure()
    for i in range(2):
        fig_out.add_trace(go.Scatter(x=t, y=[s[i] for s in buf["out"]], mode="lines",
                                     name=out_names[i]))
    fig_out.update_layout(height=220, margin=dict(l=10, r=10, t=30, b=10),
                          title="Outputs before the filter (V, 0 to 3.3)", xaxis_title="s",
                          legend=dict(orientation="h"))
    st.plotly_chart(fig_out, width="stretch")
    if st.session_state.get("live_error"):
        st.warning(f"SPI: {st.session_state.live_error}")


def render():
    types = _types()
    if not types:
        st.info("Build a diagram in the Block Editor first: the Dashboard shows the "
                "controls for the blocks in it.")
    st.caption("Running on the Raspberry Pi" if backend.ON_PI
               else "Simulated FPGA (Mac): values are stored in a fake register bank")

    left, right = st.columns([1, 2])
    with left:
        _status_panel()
        st.divider()
        _control_panel(types)
        if "generador" in types:
            st.divider()
            _generator_panel()
        if "verilog_usuario" in types:
            st.divider()
            _verilog_params_panel()
        if "spi_in" in types:
            st.divider()
            _spi_in_panel(types)

    with right:
        st.subheader("Live data (SPI)")
        c1, c2, c3 = st.columns([1, 2, 1])
        with c1:
            st.toggle("Live", key="live_on")
        with c2:
            adc_used = sorted({b["params"]["canal"] for b in st.session_state.config["blocks"]
                               if b["type"] == "adc_in"}) if types else []
            st.multiselect("Inputs to plot", [0, 1], default=adc_used or [0], key="live_channels",
                           format_func=lambda c: f"Input {c} (DIP {15 + c})")
        with c3:
            if st.button("Clear plot"):
                st.session_state.pop("live", None)
        _live_plot()
