#!/usr/bin/env python3
"""Prueba del ADC en la placa real (con bits/paso7.bit cargado). Desde el 22.12.2026 el ADC es el que trae la
FPGA (XADC), no el AD7606. Dos entradas en los pines de la CMOD, de 0 a 3.3 V respecto a GND (DIP 25):
    canal 0 = DIP 15        canal 1 = DIP 16
Nunca voltajes negativos ni mas de 3.3 V: medir con el multimetro antes de conectar.

Uso (en la Pi, o en Windows con el COM de la CMOD):
  python3 pi/prueba_adc.py                 # /dev/ttyUSB1, 20 lecturas
  python3 pi/prueba_adc.py COM5            # otro puerto
  python3 pi/prueba_adc.py --veces 0       # lee sin parar (Ctrl+C para salir)
Que probar, en este orden, y comparar con el multimetro en el mismo pin:
  1. DIP 15 a GND (DIP 25)   -> ~0.00 V
  2. DIP 15 a una pila AA    -> lo que diga el multimetro (~1.5 V)   (el - de la pila a GND)
  3. DIP 15 a 3.3 V de la Pi -> ~3.30 V  (header, pin 1)
  4. lo mismo con DIP 16, y mirar que el otro canal no se mueva
Despues: cable de DAC1 a DIP 15 y python3 pi/prueba_dac.py --lazo.
Una entrada sin conectar lee ~0 V: la CMOD la lleva a GND con 3.3 kohm."""
import argparse, time, serial  # pip install pyserial

p = argparse.ArgumentParser()
p.add_argument("puerto", nargs="?", default="/dev/ttyUSB1")
p.add_argument("--veces", type=int, default=20, help="lecturas (0 = sin parar)")
a = p.parse_args()

s = serial.Serial(a.puerto, 115200, timeout=0.2)

def leer(addr):
    s.reset_input_buffer()
    s.write(bytes([ord("R"), addr]))
    r = s.read(2)
    if len(r) != 2:
        raise RuntimeError(f"sin respuesta al leer 0x{addr:02X} (puerto? bitstream cargado?)")
    return (r[0] << 8) | r[1]

ident, build = leer(0x00), leer(0x1B)
if ident != 0xA7A7:
    raise SystemExit(f"ID = 0x{ident:04X}, esperado 0xA7A7: el UART no funciona")
if build != 0x0007:
    raise SystemExit(f"BUILD = 0x{build:04X}: carga primero bits/paso7.bit (debe dar 0x0007)")

print("Voltios en cada pin:\n   DIP 15   DIP 16")
lecturas, n = [], 0
try:
    while a.veces == 0 or n < a.veces:
        crudos = [leer(0x10), leer(0x11)]            # 16 bits con signo, 5 V = 32768 (docs/registros.md)
        lecturas = (lecturas + [crudos])[-50:]
        print("  ".join(f"{v * 5 / 32768:7.3f}" for v in crudos))
        n += 1
        time.sleep(0.3)
except KeyboardInterrupt:
    pass

print()
otros = [leer(0x12 + i) for i in range(6)]
if any(otros) or any(v > 0x7FFF for par in lecturas for v in par):
    print("MAL: esto no parece el bitstream con el ADC integrado (los canales 2 a 7 deben ser 0 y ninguno negativo).")
    print("Es un paso7.bit de antes del 22.12.2026? Carga el nuevo.")
elif all(par == [0, 0] for par in lecturas):
    print("Las dos entradas dan exactamente 0. Con los pines sin conectar o a GND es normal.")
    print("(Un paso7.bit de antes del 22.12.2026, sin el AD7606, tambien da esto: carga el nuevo.)")
    print("Si hay voltaje en DIP 15 o DIP 16: revisa con el multimetro en el pin mismo y que GND (DIP 25) sea comun.")
    print("Si el multimetro ve voltaje y aqui sigue 0: probar la demo de Digilent (docs/xadc.md, 'Prueba en la placa').")
else:
    print("El ADC responde. Compara con el multimetro: deben coincidir a +-3 % (la referencia interna y las")
    print("resistencias de la CMOD). Si un canal se queda clavado en ~3.32 V, la entrada pasa de 3.3 V: desconectala.")
