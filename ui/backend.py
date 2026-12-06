"""One place that talks to the FPGA. Every tab uses these helpers.

On the Raspberry Pi it uses Levi's real files from ../pipeline (fpga_io.py, fpga_stream.py,
build.py). On the Mac those cannot load (no spidev, no serial port, no toolchain), so it falls
back to backend_stub.py.

Only two methods of Levi's FPGA class are used: escribir(addr, value) and leer(addr), with
integer addresses (docs/registros.md). Everything else is built on top of them here.
"""

import sys
import time
from pathlib import Path

import streamlit as st

from config_export import start_registers
from hw import REPO

_PIPELINE = REPO / "pipeline"
if _PIPELINE.is_dir():
    sys.path.insert(0, str(_PIPELINE))

try:
    from fpga_io import FPGA
    from fpga_stream import StreamSPI
    from build import construir_y_flashear
    ON_PI = True
except ImportError:
    from backend_stub import FPGA, StreamSPI, construir_y_flashear
    ON_PI = False

# Register map: docs/registros.md (updated 17.11.2026). 16 bits each.
REG = {
    "ID": 0x00, "CONTROL": 0x01, "DAC1_MANUAL": 0x02, "DAC2_MANUAL": 0x03,
    "SETPOINT": 0x04, "KP": 0x05,
    "GEN_FORMA": 0x06, "GEN_FREQ": 0x07, "GEN_AMP": 0x08, "GEN_OFFSET": 0x09,
    "USR_P1": 0x0A, "USR_P2": 0x0B, "KI": 0x0C, "KD": 0x0D,
    "ADC_CH0": 0x10, "DAC1_ACTUAL": 0x18, "DAC2_ACTUAL": 0x19,
    "SALIDAS_SD": 0x1A, "BUILD_ID": 0x1B, "SPI_IN0": 0x1C, "SPI_IN1": 0x1D,
}
# Every register the Pi writes, with the value it has after loading a bitstream.
BOOT = {"CONTROL": 0, "DAC1_MANUAL": 0, "DAC2_MANUAL": 0, "SETPOINT": 512, "KP": 256,
        "GEN_FORMA": 0, "GEN_FREQ": 14, "GEN_AMP": 256, "GEN_OFFSET": 512,
        "USR_P1": 0, "USR_P2": 0, "KI": 0, "KD": 0}
FPGA_ID = 0xA7A7


@st.cache_resource
def get_fpga():
    """Opened once per app (the serial port must not be opened twice)."""
    return FPGA()


@st.cache_resource
def get_stream():
    return StreamSPI() if ON_PI else StreamSPI(get_fpga())


def close_connections():
    """Close the UART and SPI ports (before loading a bitstream: the CMOD restarts its USB)."""
    for getter in (get_fpga, get_stream):
        try:
            getter().cerrar()
        except Exception:
            pass
    get_fpga.clear()
    get_stream.clear()


def reopen(tries=10, wait=0.5):
    """After a new bitstream the CMOD's USB serial port comes back after a moment: open it again
    until ID (0x00) reads 0xA7A7. Returns True if the FPGA answers."""
    close_connections()
    for _ in range(tries):
        try:
            if get_fpga().leer(REG["ID"]) == FPGA_ID:
                return True
        except Exception:
            pass
        get_fpga.clear()
        time.sleep(wait)
    return False


def read(name):
    return get_fpga().leer(REG[name])


def write_confirm(name, value, remember=True):
    """Write a register, read it back and (remember=True) keep it for after the next flash.
    Returns (value read back, ok)."""
    value = int(value) & 0xFFFF
    fpga = get_fpga()
    fpga.escribir(REG[name], value)
    back = fpga.leer(REG[name])
    if remember:
        st.session_state.setdefault("settings", {})[name] = value
    return back, back == value


def values_to_restore(cfg):
    """What every writable register should hold: what the user set in the Dashboard, else the
    start value from the editor, else the value after loading."""
    return {**BOOT, **start_registers(cfg or {}), **st.session_state.get("settings", {})}


def rewrite_all(cfg):
    """After loading a bitstream every register is back at its start value (KI and KD at 0):
    write ALL of them again and read each one back. Returns [(name, value, read back, ok)]."""
    out = []
    for name, value in values_to_restore(cfg).items():
        back, ok = write_confirm(name, value, remember=False)
        out.append((name, int(value) & 0xFFFF, back, ok))
    return out


def read_sample(send=None):
    """One frame of fast data. send=(v0, v1) also sends values to the spi_in blocks."""
    stream = get_stream()
    if send is None:
        return stream.leer_muestra()
    try:
        return stream.leer_muestra(enviar=send)
    except TypeError:            # older fpga_stream.py without the 'enviar' argument
        return stream.leer_muestra()
