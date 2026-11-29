#!/usr/bin/env python3
"""Prueba del ADC AD7606 en la placa real (corre en la Pi, con top_paso7 cargado).
Uso:
  python3 pi/prueba_adc.py                 # rango +-5 V (RANGE del modulo a GND)
  python3 pi/prueba_adc.py --rango 10      # rango +-10 V (RANGE a 3.3 V)
  python3 pi/prueba_adc.py --veces 0       # lee sin parar (Ctrl+C para salir)
Muestra los 8 canales en voltios. Para probar: V1 a GND -> ~0 V, V1 a 3.3 V -> ~3.3 V,
o un potenciometro en V1. Despues: cable de DAC1 a V1 y python3 pi/prueba_dac.py --lazo."""
import argparse, time, serial  # pip install pyserial

p = argparse.ArgumentParser()
p.add_argument("puerto", nargs="?", default="/dev/ttyUSB1")
p.add_argument("--rango", type=float, default=5.0, choices=[5.0, 10.0])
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

print(f"Rango +-{a.rango:g} V.  Canales V1..V8 en voltios:")
anteriores, iguales, n = None, 0, 0
try:
    while a.veces == 0 or n < a.veces:
        crudos = [leer(0x10 + i) for i in range(8)]
        voltios = [(v - 65536 if v > 32767 else v) * a.rango / 32768 for v in crudos]
        print("  ".join(f"{x:+7.3f}" for x in voltios))
        iguales = iguales + 1 if crudos == anteriores else 0
        anteriores = crudos
        n += 1
        time.sleep(0.3)
except KeyboardInterrupt:
    pass

print()
if anteriores is not None and all(v == 0 for v in anteriores) and iguales >= 3:
    print("El ADC no responde: todo exactamente 0 y sin cambios. El bloque espera BUSY.")
    print("Revisa: CVA y CVB a JA1, BUSY a JA9, +5V, VIO a 3.3 V, STBY en alto y modo serie (DB15 a GND).")
elif iguales >= 3:
    print("Aviso: los valores no cambian nada entre lecturas (un ADC real siempre tiene algo de ruido).")
    print("Revisa RD a JA4, CS a JA3, DB7 a JA7 y DB8 a JA8.")
else:
    print("El ADC responde. Compara V1 con lo que mides con el multimetro.")
