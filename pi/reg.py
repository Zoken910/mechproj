#!/usr/bin/env python3
"""Leer y escribir registros de la FPGA por el UART (docs/registros.md), para las pruebas a mano.
Corre en la Pi, en Windows y en la Mac (pip install pyserial). Sirve con cualquier bitstream que
tenga el banco de registros (paso5, paso7, paso9, velocidad o uno generado desde un JSON).

Uso (desde la carpeta del repo):
    python3 pi/reg.py R ID                           # leer (nombre o direccion: R 0x1B)
    python3 pi/reg.py W CONTROL 3                    # escribir y leer de vuelta
    python3 pi/reg.py W GEN_FREQ 1398 R BUILD_ID     # varias en una linea, en orden
    python3 pi/reg.py todo                           # todos los registros
    python3 pi/reg.py --puerto COM5 R ID             # puerto a mano (si no, busca la CMOD sola)
    python3 pi/reg.py --rango 10 R ADC0              # voltios del ADC con el AD7606 en +-10 V
Sin --puerto prueba los puertos FTDI de la CMOD y usa el que contesta ID = 0xA7A7.
(Reemplaza a test.py, que usa 0x00/0x01 como comandos en vez de 'R'/'W' y nunca recibe respuesta.)
"""
import sys
import time

import serial  # pip install pyserial
from serial.tools import list_ports

REG = {"ID": 0x00, "CONTROL": 0x01, "DAC1_MANUAL": 0x02, "DAC2_MANUAL": 0x03, "SETPOINT": 0x04,
       "KP": 0x05, "GEN_FORMA": 0x06, "GEN_FREQ": 0x07, "GEN_AMP": 0x08, "GEN_OFFSET": 0x09,
       "USR_P1": 0x0A, "USR_P2": 0x0B, "KI": 0x0C, "KD": 0x0D,
       **{f"ADC{i}": 0x10 + i for i in range(8)},
       "DAC1_ACTUAL": 0x18, "DAC2_ACTUAL": 0x19, "SALIDAS_SD": 0x1A, "BUILD_ID": 0x1B,
       "SPI_IN0": 0x1C, "SPI_IN1": 0x1D}
NOMBRE = {v: k for k, v in REG.items()}
ESCRIBIBLES = set(range(0x01, 0x0E))


def leer(s, addr):
    s.reset_input_buffer()
    s.write(bytes([0x52, addr]))                       # 'R', direccion
    r = s.read(2)
    if len(r) != 2:
        raise IOError(f"sin respuesta al leer 0x{addr:02X} (puerto? bitstream cargado?)")
    return (r[0] << 8) | r[1]


def escribir(s, addr, valor):
    s.write(bytes([0x57, addr, (valor >> 8) & 0xFF, valor & 0xFF]))   # 'W', dir, alto, bajo


def candidatos():
    """Puertos de la CMOD: su chip FTDI tiene dos canales (A = JTAG, B = UART). El UART suele
    ser el que termina en 1 (/dev/ttyUSB1, /dev/cu.usbserial-XXXX1); en Windows es un COMx."""
    ps = [p for p in list_ports.comports()
          if p.vid == 0x0403 or "usbserial" in p.device or "if01" in (p.hwid or "")]
    ps.sort(key=lambda p: (not p.device.endswith("1"), p.device))
    return [p.device for p in ps] or [p.device for p in list_ports.comports()]


def abrir(puerto=None):
    """Abre el UART de la CMOD. Devuelve el puerto abierto o termina con un mensaje claro."""
    probados = []
    for dev in ([puerto] if puerto else candidatos()):
        try:
            s = serial.Serial(dev, 115200, timeout=0.3)
            time.sleep(0.05)
            ident = leer(s, 0x00)
            if ident == 0xA7A7:
                return s
            probados.append(f"{dev}: ID = 0x{ident:04X}")
            s.close()
        except (OSError, serial.SerialException) as e:
            probados.append(f"{dev}: {e}")
    sys.exit("ERROR: la FPGA no contesta ID = 0xA7A7 en ningun puerto.\n  " +
             ("\n  ".join(probados) or "no hay puertos serie: cable USB de la CMOD conectado?") +
             "\n  Revisa: bitstream cargado (openFPGALoader), puerto cerrado en la UI, cable USB de datos.")


def direccion(texto):
    t = texto.upper()
    if t in REG:
        return REG[t]
    try:
        return int(texto, 0)
    except ValueError:
        sys.exit(f"ERROR: no conozco el registro {texto}. Hay: {', '.join(REG)} (o una direccion como 0x1B)")


def mostrar(addr, v, rango):
    nombre = NOMBRE.get(addr, "?")
    extra = ""
    if 0x10 <= addr <= 0x17:                           # ADC: 16 bits con signo
        c = v - 65536 if v & 0x8000 else v
        extra = f"  -> {c:+6d} = {c * rango / 32768:+.3f} V (rango +-{rango:g} V)"
    elif addr in (0x18, 0x19, 0x02, 0x03):
        extra = f"  -> {v * 3.3 / 4095:.3f} V en el DAC"
    elif v == 0xDEAD:
        extra = "  (direccion que no existe)"
    print(f"R 0x{addr:02X} {nombre:12s} = 0x{v:04X} ({v}){extra}")


def main(args):
    puerto, rango = None, 5.0
    if "--puerto" in args:
        i = args.index("--puerto"); puerto = args[i + 1]; del args[i:i + 2]
    if "--rango" in args:
        i = args.index("--rango"); rango = float(args[i + 1]); del args[i:i + 2]
    if not args:
        print(__doc__)
        return 1
    s = abrir(puerto)
    print(f"Puerto {s.port}: ID = 0xA7A7")
    if args == ["todo"]:
        for addr in list(range(0x00, 0x0E)) + list(range(0x10, 0x1E)):
            mostrar(addr, leer(s, addr), rango)
        return 0
    errores = 0
    while args:
        op = args.pop(0).upper()
        if op == "R" and args:
            addr = direccion(args.pop(0))
            mostrar(addr, leer(s, addr), rango)
        elif op == "W" and len(args) >= 2:
            addr, valor = direccion(args.pop(0)), int(args.pop(0), 0) & 0xFFFF
            escribir(s, addr, valor)
            v = leer(s, addr)
            if addr in ESCRIBIBLES:
                ok = v == valor
                errores += not ok
                print(f"W 0x{addr:02X} {NOMBRE.get(addr, '?'):12s} = {valor} -> lee {v} {'ok' if ok else 'MAL'}")
            else:
                print(f"W 0x{addr:02X} {NOMBRE.get(addr, '?'):12s}: es de solo lectura, no cambia (lee 0x{v:04X})")
        else:
            sys.exit(f"ERROR: no entiendo '{op}'. Uso: R <registro> | W <registro> <valor> | todo")
    s.close()
    return 1 if errores else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
