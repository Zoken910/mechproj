"""fpga_io.py - the FPGA's registers over the UART (docs/registros.md), for the UI and for scripts.

ui/backend.py uses exactly this:
    fpga = FPGA()              # finds the CMOD by itself: the serial port that answers ID = 0xA7A7
    fpga.escribir(0x04, 600)   # 'W', address, high byte, low byte (the FPGA does not answer)
    fpga.leer(0x1B)            # 'R', address -> high byte, low byte, as an int (IOError if no answer)
    fpga.cerrar()
Works on the Raspberry Pi, Windows and the Mac (pip install pyserial).
To choose the port by hand: environment variable MECHPROJ_UART (COM5, /dev/ttyUSB1, /dev/cu.usbserial-XXXX1).
To work without the board: MECHPROJ_SIM=1 makes the UI use its simulated FPGA (ui/backend_stub.py).
"""
import os
import threading
import time

if os.environ.get("MECHPROJ_SIM") == "1":           # ui/backend.py falls back to backend_stub.py
    raise ImportError("MECHPROJ_SIM=1: the UI uses the simulated FPGA")

import serial                       # pip install pyserial  # noqa: E402
from serial.tools import list_ports  # noqa: E402

ID = 0xA7A7


def candidate_ports():
    """Serial ports of the CMOD. Its FTDI chip has two channels (A = JTAG, B = UART); the UART is
    usually the one ending in 1 (/dev/ttyUSB1, /dev/cu.usbserial-XXXX1). On Windows it is a COMx."""
    ports = [p for p in list_ports.comports()
             if p.vid == 0x0403 or "usbserial" in p.device or "if01" in (p.hwid or "")]
    ports.sort(key=lambda p: (not p.device.endswith("1"), p.device))
    return [p.device for p in ports]


class FPGA:
    """Register bank of the FPGA over the UART: 115200 baud, 8N1."""

    def __init__(self, puerto=None, baudios=115200, timeout=0.3):
        self._lock = threading.Lock()          # one command at a time (Streamlit reruns, fragments)
        self.s, self.puerto = None, None
        wanted = puerto or os.environ.get("MECHPROJ_UART")
        tried = []
        for dev in ([wanted] if wanted else candidate_ports()):
            try:
                self.s = serial.Serial(dev, baudios, timeout=timeout)
                time.sleep(0.05)
                ident = self.leer(0x00)
            except (OSError, serial.SerialException) as exc:      # also "no answer" (IOError)
                tried.append(f"{dev}: {exc}")
                self.cerrar()
                continue
            if ident == ID:
                self.puerto = dev
                return
            tried.append(f"{dev}: ID = 0x{ident:04X}")
            self.cerrar()
        raise IOError("The FPGA does not answer ID 0xA7A7 on any serial port ("
                      + ("; ".join(tried) or "no serial ports: is the CMOD's USB cable plugged in?")
                      + "). Is a bitstream loaded? MECHPROJ_UART chooses the port by hand.")

    def leer(self, addr):
        with self._lock:
            self.s.reset_input_buffer()
            self.s.write(bytes([0x52, addr & 0xFF]))
            r = self.s.read(2)
        if len(r) != 2:
            raise IOError(f"no answer reading register 0x{addr:02X} on {self.puerto or 'the UART'}")
        return (r[0] << 8) | r[1]

    def escribir(self, addr, valor):
        valor = int(valor) & 0xFFFF
        with self._lock:
            self.s.write(bytes([0x57, addr & 0xFF, valor >> 8, valor & 0xFF]))

    def cerrar(self):
        if self.s is not None:
            try:
                self.s.close()
            except Exception:
                pass
            self.s = None
