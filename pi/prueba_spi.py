#!/usr/bin/env python3
"""Prueba del SPI rapido FPGA <-> Pi (Paso 8) en la placa real. Corre en la Pi.

Necesita:
  - un bitstream con spi_stream: bits/paso9.bit, bits/velocidad.bit o uno generado desde un JSON
    (NO paso5 ni paso7: esos no tienen SPI);
  - el USB de la CMOD en la Pi (UART, para comparar) y los cables DIP 17..20 -> GPIO 11, 10, 9, 8
    (SCLK, MOSI, MISO, CE0) con GND comun;
  - el SPI activado: sudo raspi-config -> Interface Options -> SPI (aparece /dev/spidev0.0)
    y pip install spidev pyserial.
SIN MOTOR CONECTADO: un momento pone las salidas en modo manual (DAC1 ~0.8 V, DAC2 ~2.4 V).

Uso (desde la carpeta del repo):
    python3 pi/prueba_spi.py                   # antes de soldar el ADC
    python3 pi/prueba_spi.py --adc             # despues: ademas el contador tiene que correr y los
                                               # 8 canales por SPI tienen que coincidir con el UART
    python3 pi/prueba_spi.py --rango 10 --adc  # AD7606 en +-10 V (por defecto +-5 V)
    python3 pi/prueba_spi.py --hz 500000       # SCLK mas lento (maximo 1 MHz, docs/tabla_pines.md)
    python3 pi/prueba_spi.py --enviar 700 512  # solo manda valor0 y valor1 a los bloques spi_in y sale
Imprime SPI OK si la trama, las salidas y el camino Pi -> FPGA (bloques spi_in) estan bien.
Trama (docs/registros.md): 12 palabras de 16 bits, palabra 0 primero: 0xA5A5, contador, ADC 0..7,
DAC1, DAC2. En la misma transferencia la Pi manda 0x5A5A, valor0, valor1 (registros 0x1C y 0x1D).
"""
import argparse
import glob
import struct
import sys
import time

import serial   # pip install pyserial
import spidev   # pip install spidev (solo en la Pi)

p = argparse.ArgumentParser()
p.add_argument("puerto", nargs="?", help="UART de la CMOD (por defecto /dev/serial/by-id/*if01*)")
p.add_argument("--adc", action="store_true", help="el ADC ya esta en modo serie: revisar tambien los canales")
p.add_argument("--rango", type=float, default=5.0, choices=[5.0, 10.0], help="rango del AD7606 (+-V)")
p.add_argument("--hz", type=int, default=1_000_000, help="SCLK en Hz (maximo 1 MHz)")
p.add_argument("--enviar", type=int, nargs=2, metavar=("V0", "V1"),
               help="solo mandar estos dos valores (0..1023, 512 = 0 V) a spi_in canal 0 y 1, y salir")
a = p.parse_args()
if a.hz > 1_000_000:
    sys.exit("ERROR: la FPGA necesita SCLK <= 1 MHz (sincroniza SCLK con su reloj de 12 MHz)")

# ---------------- UART (para comparar lo que llega por SPI)
puerto = a.puerto or (sorted(glob.glob("/dev/serial/by-id/*if01*")) or ["/dev/ttyUSB1"])[0]
s = serial.Serial(puerto, 115200, timeout=0.3)


def leer(addr):
    s.reset_input_buffer()
    s.write(bytes([0x52, addr]))
    r = s.read(2)
    if len(r) != 2:
        raise SystemExit(f"ERROR: sin respuesta por el UART al leer 0x{addr:02X} ({puerto}). Bitstream cargado?")
    return (r[0] << 8) | r[1]


def escribir(addr, valor):
    s.write(bytes([0x57, addr, (valor >> 8) & 0xFF, valor & 0xFF]))


# ---------------- SPI
spi = spidev.SpiDev()
try:
    spi.open(0, 0)                         # /dev/spidev0.0 = CE0 (GPIO 8, DIP 20)
except (FileNotFoundError, OSError) as e:
    raise SystemExit(f"ERROR: no se puede abrir /dev/spidev0.0 ({e}). Activa el SPI con raspi-config y reinicia.")
spi.mode = 0                               # CPOL = 0, CPHA = 0 (como spi_stream.v)
spi.max_speed_hz = a.hz


def trama(enviar=None):
    """Una foto: dict con las 12 palabras. enviar=(v0, v1) manda tambien 0x5A5A, v0, v1."""
    tx = [0] * 24
    if enviar is not None:
        v0, v1 = enviar
        tx[:6] = [0x5A, 0x5A, v0 >> 8, v0 & 0xFF, v1 >> 8, v1 & 0xFF]
    rx = bytes(spi.xfer2(tx))
    w = struct.unpack(">HH8h2H", rx)
    return {"sync": w[0], "contador": w[1], "adc": list(w[2:10]), "dac1": w[10], "dac2": w[11], "crudo": rx}


errores = 0


def revisar(nombre, ok, detalle=""):
    global errores
    errores += not ok
    print(f"  {'ok ' if ok else 'MAL'} {nombre}" + (f"  ({detalle})" if detalle else ""))


# ---- 1. el UART contesta y que diagrama esta cargado
ident, build = leer(0x00), leer(0x1B)
print(f"UART {puerto}: ID 0x{ident:04X}, BUILD_ID 0x{build:04X}  (paso9.bit = 0x0009)")
if ident != 0xA7A7:
    raise SystemExit("ERROR: el UART no da 0xA7A7: primero pi/prueba_uart.py / pi/reg.py R ID")
if build in (0x0005, 0x0007):
    raise SystemExit("ERROR: ese bitstream (paso5 / paso7) no tiene SPI. Carga bits/paso9.bit.")

if a.enviar:                               # modo "solo mandar": para mover un spi_in a mano
    v0, v1 = (max(0, min(1023, v)) for v in a.enviar)
    trama(enviar=(v0, v1))
    r0, r1 = leer(0x1C), leer(0x1D)
    print(f"mandado {v0}, {v1} -> SPI_IN0 = {r0}, SPI_IN1 = {r1} {'ok' if (r0, r1) == (v0, v1) else 'MAL'}")
    raise SystemExit(0 if (r0, r1) == (v0, v1) else 1)

# ---- 2. la trama: 200 fotos seguidas con la palabra 0 = 0xA5A5
print(f"\n1) Trama ({a.hz / 1e6:g} MHz, modo 0)")
fotos = [trama() for _ in range(200)]
malas = [f for f in fotos if f["sync"] != 0xA5A5]
revisar("200 fotos con la palabra 0 = 0xA5A5", not malas, f"{len(malas)} malas" if malas else "")
if malas:
    w0 = malas[0]["sync"]
    print(f"      primera mala: palabra 0 = 0x{w0:04X}, bytes {malas[0]['crudo'][:6].hex(' ')}")
    if w0 in (0x0000, 0xFFFF):
        print("      todo 0 o todo 1: MISO no llega (DIP 19 -> GPIO 9), CS (DIP 20 -> GPIO 8) o GND comun")
    elif w0 in (0x4B4A, 0x4B4B, 0x52D2, 0xD2D2):
        print("      la trama sale corrida un bit: SPI en otro modo o SCLK muy rapido (probar --hz 500000)")
    else:
        print("      bits sueltos: cables largos o flojos en SCLK/MISO; probar --hz 250000")

# ---- 3. el contador de muestras (+1 por cada lectura del ADC = 10 000 por segundo)
print("\n2) Contador de muestras (word 1)")
c1, t1 = trama()["contador"], time.time()
time.sleep(1.0)
c2, t2 = trama()["contador"], time.time()
tasa = ((c2 - c1) % 65536) / (t2 - t1)
if c1 == c2:
    msg = "el contador no se mueve: el bloque del ADC espera BUSY"
    if a.adc:
        revisar(msg, False, "revisa CONVST (JA1), BUSY (JA9), 5 V del modulo, recarga el bitstream")
    else:
        print(f"  --  {msg}. Normal si el AD7606 no esta conectado/alimentado; no es un error del SPI.")
else:
    revisar("el contador corre a ~10 000 por segundo", 9000 <= tasa <= 11000, f"{tasa:.0f} /s")

# ---- 4. las salidas que se ven en la trama (palabras 10 y 11) = lo que dice el UART
print("\n3) Salidas en la trama (modo manual)")
escribir(0x01, 0x0001)                     # CONTROL = 1: salidas encendidas, modo manual
escribir(0x02, 1000)
escribir(0x03, 3000)
time.sleep(0.01)
f = trama()
revisar("DAC1 = 1000 en la trama y en el registro 0x18", f["dac1"] == 1000 and leer(0x18) == 1000,
        f"trama {f['dac1']}, UART {leer(0x18)}")
revisar("DAC2 = 3000 en la trama y en el registro 0x19", f["dac2"] == 3000 and leer(0x19) == 3000,
        f"trama {f['dac2']}, UART {leer(0x19)}")
escribir(0x01, 0x0000)                     # apagar: las dos salidas a 0
escribir(0x02, 0)
escribir(0x03, 0)                          # y dejar los valores manuales como al cargar
time.sleep(0.01)
f = trama()
revisar("CONTROL = 0 apaga: DAC1 = DAC2 = 0", f["dac1"] == 0 and f["dac2"] == 0, f"{f['dac1']}, {f['dac2']}")

# ---- 5. de la Pi a la FPGA (bloques spi_in): 0x5A5A, valor0, valor1 -> registros 0x1C, 0x1D
print("\n4) Pi -> FPGA (spi_in)")
for v0, v1 in ((300, 700), (1023, 0), (512, 512)):
    trama(enviar=(v0, v1))
    r0, r1 = leer(0x1C), leer(0x1D)
    revisar(f"manda {v0}, {v1} -> SPI_IN0/1 leen {r0}, {r1}", (r0, r1) == (v0, v1))
trama()                                    # una lectura con ceros no tiene que borrarlos
revisar("una lectura sin 0x5A5A no cambia SPI_IN", (leer(0x1C), leer(0x1D)) == (512, 512))

# ---- 6. despues de soldar: los 8 canales por SPI = por UART
print("\n5) Canales del ADC (palabras 2..9)")
f = trama()
uart = [leer(0x10 + i) for i in range(8)]
uart = [v - 65536 if v & 0x8000 else v for v in uart]
lsb = a.rango / 32768
print("      canal:   " + "  ".join(f"{i:>7d}" for i in range(8)))
print("      SPI  V:  " + "  ".join(f"{v * lsb:+7.3f}" for v in f["adc"]))
print("      UART V:  " + "  ".join(f"{v * lsb:+7.3f}" for v in uart))
if a.adc:
    lejos = [i for i in range(8) if abs(f["adc"][i] - uart[i]) * lsb > 0.05]
    revisar("SPI y UART dan lo mismo en los 8 canales (+-50 mV)", not lejos,
            f"distintos: {lejos}" if lejos else "")
else:
    print("  --  antes de soldar estos numeros no significan nada (el AD7606 sigue en modo 8080)")

spi.close()
s.close()
print("\nSPI OK" if errores == 0 else f"\nSPI MAL: {errores} errores")
sys.exit(1 if errores else 0)
