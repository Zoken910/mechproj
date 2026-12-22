"""Fake backend to work on the Mac without the Pi or the FPGA.

It copies the names Levi uses on the Pi, so app code does not change:
  FPGA                  -> fpga_io.FPGA            (registers over UART: escribir / leer)
  StreamSPI             -> fpga_stream.StreamSPI   (fast data: leer_muestra)
  construir_y_flashear  -> build.construir_y_flashear  (generate, synthesize and load)

The fake chip behaves like registros.v: start values from docs/registros.md, read-only registers
ignore writes, and loading a bitstream puts every register back to its start value (KI = KD = 0)
with BUILD_ID = the build_id written in the generated Verilog.
"""

import math
import random
import re
import time

import hw

# Start values from docs/registros.md (everything else reads 0, unknown addresses 0xDEAD)
_START = {0x00: 0xA7A7, 0x04: 512, 0x05: 256, 0x06: 0, 0x07: 14, 0x08: 256, 0x09: 512,
          0x0C: 0, 0x0D: 0, 0x1C: 512, 0x1D: 512}
_READ_ONLY = {0x00} | set(range(0x10, 0x1E))
_LAST = 0x1D

# One fake chip for the whole app: closing and opening the "port" does not reset it,
# only loading a bitstream does (like the real board).
CHIP = dict(_START)


class FPGA:
    """Fake register bank. Same methods as Levi's fpga_io.FPGA."""

    def __init__(self, *args, **kwargs):
        self.regs = CHIP

    def escribir(self, addr, valor):
        if addr <= _LAST and addr not in _READ_ONLY:   # like registros.v
            self.regs[addr] = int(valor) & 0xFFFF

    def leer(self, addr):
        return self.regs.get(addr, 0xDEAD if addr > _LAST else 0)

    def load_bitstream(self, top_v):
        """What the real FPGA does when it is loaded: registers back to their start values."""
        m = re.search(r"assign\s+build_id\s*=\s*16'h([0-9a-fA-F]+)", top_v or "")
        CHIP.clear()
        CHIP.update(_START)
        CHIP[0x1B] = int(m.group(1), 16) if m else 0

    def cerrar(self):
        pass


class StreamSPI:
    """Fake fast data: 2 inputs that move a little (0 to 3.3 V, like the XADC), 6 at 0 V and 2 outputs."""

    def __init__(self, fpga=None, *args, **kwargs):
        self.t0, self.n, self.fpga = time.time(), 0, fpga

    def leer_muestra(self, enviar=None):
        if enviar is not None:
            CHIP[0x1C], CHIP[0x1D] = (max(0, min(1023, int(v))) for v in enviar)
        self.n += 1
        t = time.time() - self.t0
        adc = [1.65 + 1.5 * math.sin(2 * math.pi * 0.5 * t + i) + random.gauss(0, 0.01) for i in range(2)] + [0.0] * 6
        out1 = 1.65 + 1.2 * math.sin(2 * math.pi * 0.25 * t)
        out2 = CHIP.get(0x1C, 512) / 1023 * 3.3        # output 2 follows "Pi input 0"
        return {"contador": self.n & 0xFFFF, "adc_v": adc, "dac_v": [out1, out2]}

    def cerrar(self):
        pass


def construir_y_flashear(config, log=print, flashear=True):
    """Generates the Verilog with Kenzo's generar_verilog.py (for real) and pretends to run yosys,
    nextpnr, the bitstream and openFPGALoader. Returns the same dict as Levi's build.py:
    ok, mensaje, segundos, build_id; plus top_v (the generated Verilog)."""
    t0 = time.time()
    log("== Generating Verilog with pipeline/generar_verilog.py ==")
    top_v, error = hw.generate(config)
    if error:
        for line in error.splitlines():
            log(line)
        return {"ok": False, "mensaje": error, "segundos": round(time.time() - t0, 1)}
    log(f"top.v: {top_v.count(chr(10))} lines")
    for step in ("Synthesis (yosys)", "Place & Route (nextpnr-xilinx)", "Bitstream (fasm2frames)",
                 "Load FPGA (openFPGALoader)" if flashear else "Load skipped"):
        log(f"== {step} == (simulated)")
        time.sleep(0.15)
    if flashear:
        FPGA().load_bitstream(top_v)
    m = re.search(r"assign\s+build_id\s*=\s*16'h([0-9a-fA-F]+)", top_v)
    return {"ok": True, "mensaje": "FPGA programmed (simulated)", "segundos": round(time.time() - t0, 1),
            "build_id": int(m.group(1), 16) if m else None, "top_v": top_v}
