#!/usr/bin/env python3
"""openxc7.py: de Verilog a .bit con yosys + openXC7, con las entradas analogicas del XADC conectadas.
Lo usan hacer_bit.py, pipeline/build.py y la UI (ui/hw.py); build.sh usa la parte de las entradas analogicas.

Por que existe (22.12.2026, al cambiar el AD7606 por el ADC integrado; mas en docs/xadc.md):
  1. nextpnr-xilinx coloca el XADC desde el 30.11.2026. El paquete openXC7 que instala apio es del 27.11
     y no puede: tools/instalar_openxc7.py instala uno que si.
  2. Ni ese conecta los pines analogicos al XADC. Son 4 bits, uno por pin, que la base de datos abierta no
     conoce: sin ellos el .bit se hace y se carga igual, pero el XADC no mide los pines. Salen de comparar con los
     .bit que Digilent hizo con Vivado para esta misma placa (Cmod-A7-35T-XADC, 2018.2 y 2020.1).
conectar_analogicas() pone esos 4 bits entre fasm2frames y xc7frames2bit, y deja los cuatro pines
exactamente igual que Vivado, bit por bit. Si algo no coincide, da un error y no hay .bit.

Uso a mano (desde la carpeta del repo):
    python pipeline/openxc7.py                                # que herramientas encuentra
    python pipeline/openxc7.py build/top.fasm build/top.frames    # solo el paso de las entradas analogicas
Solo usa la biblioteca estandar.
"""
import json
import os
import platform
import re
import shutil
import subprocess
import sys
import time
from pathlib import Path

PARTE = "xc7a35tcpg236-1"
WINDOWS = platform.system() == "Windows"
CARPETA = Path.home() / "openxc7-toolchain"          # donde la deja tools/instalar_openxc7.py
INSTALAR = "python tools/instalar_openxc7.py"


# ------------------------------------------------------------------ entradas analogicas

# Los pines de cada entrada ocupan un tile entero (los dos: _p y _n): 4 palabras de 32 bits en los
# frames 0x1580 + 26..41 (los frames 0 a 25 son del ruteo vecino, que otras senales pueden usar).
# Aqui (frame, bit) dentro del tile; las dos mitades son IOB_Y0 e IOB_Y1.
FRAME_BASE = 0x1580
FRAMES_DEL_PIN = range(26, 42)
TILES = {"RIOB33_X43Y97": (95, "DIP 15"), "RIOB33_X43Y95": (91, "DIP 16")}      # tile: (primera palabra, pin)
AL_XADC = {(38, 88), (39, 39)}                       # los bits que faltan: conectan el pin al XADC
BUFFER_DIGITAL = {(38, 86), (39, 85), (39, 87),      # el buffer de entrada digital, que Vivado deja apagado
                  (39, 41), (38, 42), (38, 40)}
# el tile entero en los dos .bit de Digilent: solo entrada, sin pull-up ni pull-down, buffer digital apagado
EN_VIVADO = AL_XADC | {(38, 2), (38, 8), (38, 14), (38, 94), (38, 118),
                       (39, 9), (39, 33), (39, 113), (39, 119), (39, 125)}


def _bits(filas, palabra):
    """Los (frame, bit) en 1 del tile que empieza en esa palabra."""
    unos = set()
    for f in FRAMES_DEL_PIN:
        for k in range(4):
            v = filas[FRAME_BASE + f][palabra + k] if FRAME_BASE + f in filas else 0
            unos |= {(f, 32 * k + b) for b in range(32) if v >> b & 1}
    return unos


def conectar_analogicas(fasm, frames, log=print):
    """Si el diseno usa el XADC, conecta DIP 15 y DIP 16 en el archivo .frames (lo reescribe).
    Devuelve True si lo hizo y False si el diseno no usa el XADC. ValueError si algo no cuadra."""
    texto = Path(fasm).read_text()
    if not re.search(r"^MONITOR_BOT\w*\.XADC\.IN_USE\b", texto, re.M):
        return False
    filas = {}
    for linea in Path(frames).read_text().splitlines():
        if linea.strip():
            direccion, palabras = linea.split(None, 1)
            filas[int(direccion, 16)] = [int(p, 16) for p in palabras.split(",")]
    for tile, (palabra, pin) in TILES.items():
        for mitad in ("IOB_Y0", "IOB_Y1"):
            if not re.search(rf"^{tile}\.{mitad}\.PULLTYPE\.NONE\b", texto, re.M):
                raise ValueError(f"el diseno usa el XADC pero no reserva los pines de {pin}: faltan ain_p / ain_n "
                                 "en el XDC (rtl/cmod_a7.xdc) o el IBUF de rtl/blocks/adc_xadc.v")
        for f, b in AL_XADC | BUFFER_DIGITAL:
            v = filas[FRAME_BASE + f][palabra + b // 32]
            m = 1 << b % 32
            filas[FRAME_BASE + f][palabra + b // 32] = v | m if (f, b) in AL_XADC else v & ~m
        if _bits(filas, palabra) != EN_VIVADO:
            raise ValueError(f"los pines de {pin} no quedaron como los deja Vivado: cambio la toolchain? "
                             f"(sobran o faltan los bits {sorted(_bits(filas, palabra) ^ EN_VIVADO)})")
    Path(frames).write_bytes("".join(f"0x{d:08X} " + ",".join(f"0x{p:08X}" for p in filas[d]) + "\n"
                                     for d in sorted(filas)).encode())
    log("entradas analogicas DIP 15 y DIP 16 conectadas al XADC (iguales a las de Vivado)")
    return True


# ------------------------------------------------------------------ herramientas

def _exe(carpeta, nombre):
    for fin in ((".exe", ".cmd", ".bat") if WINDOWS else ("",)):
        if (carpeta / (nombre + fin)).is_file():
            return str(carpeta / (nombre + fin))
    return None


def _yosys():
    casa = Path.home()
    en_path = shutil.which("yosys")
    carpetas = ([Path(en_path).parent] if en_path else []) + [
        Path("C:/oss-cad-suite/bin"), casa / "oss-cad-suite" / "bin",
        casa / ".apio" / "packages" / "oss-cad-suite" / "bin"]
    return next((y for y in (_exe(c, "yosys") for c in carpetas) if y), None)


def buscar():
    """(herramientas, "") si aqui se puede compilar un diseno con el XADC; si no, (None, que falta)."""
    yosys = _yosys()
    if yosys is None:
        return None, "no encuentro yosys (OSS CAD Suite: tools/actualizar_oss_cad_suite, o apio packages install)"
    propias = [Path(os.environ["OPENXC7"])] if os.environ.get("OPENXC7") else []
    sin_xadc = None
    for raiz in propias + [CARPETA, Path("C:/openxc7-toolchain"), Path.home() / ".apio" / "packages" / "openxc7"]:
        h = {n: _exe(raiz / "bin", n) for n in ("nextpnr-xilinx", "fasm2frames", "xc7frames2bit")}
        if not all(h.values()):
            continue
        db = raiz / "share" / "nextpnr" / "external" / "prjxray-db" / "artix7"
        if not (db / "segbits_monitor_bot.db").is_file():        # la base de datos no conoce el XADC
            sin_xadc = raiz
            continue
        ruta = [str(raiz / "bin"), str(Path(yosys).parent)]
        if WINDOWS:                                              # las DLL de yosys y el python3 de la suite
            ruta.append(str(Path(yosys).parent.parent / "lib"))
        env = {**os.environ, "PATH": os.pathsep.join(ruta + [os.environ.get("PATH", "")]),
               "YOSYS_MAX_THREADS": "1"}     # en Windows yosys se cae con varios hilos (std::system_error)
        return {**h, "yosys": yosys, "db": db, "env": env, "raiz": raiz}, ""
    if platform.system() == "Linux" and platform.machine() in ("aarch64", "arm64"):
        return None, ("openXC7 no publica paquetes para la Raspberry Pi: compila en una laptop y carga aqui el .bit, "
                      "o usa build.sh con openXC7 compilado en la Pi (docs/xadc.md)")
    if sin_xadc:
        return None, f"el openXC7 de {sin_xadc} es anterior al soporte del XADC. Instala uno nuevo: {INSTALAR}"
    return None, f"no encuentro openXC7. Instalalo con: {INSTALAR}"


# ------------------------------------------------------------------ compilar

def compilar(fuentes, xdc, carpeta, log=print):
    """Compila en 'carpeta' (se borra y se crea). fuentes: {nombre.v: texto}; xdc: texto; el modulo principal es top.
    Devuelve {"ok", "mensaje", "segundos"} y, si salio bien, "bit" (Path), "fmax" (MHz o None) y "analogicas"."""
    t0 = time.time()

    def fin(ok, mensaje, **extra):
        return {"ok": ok, "mensaje": mensaje, "segundos": round(time.time() - t0, 1), **extra}

    h, falta = buscar()
    if h is None:
        return fin(False, falta)
    carpeta = Path(carpeta)
    if carpeta.exists():
        shutil.rmtree(carpeta)
    carpeta.mkdir(parents=True)
    for nombre, texto in fuentes.items():
        (carpeta / nombre).write_bytes(texto.encode("utf-8"))
    (carpeta / "pines.xdc").write_bytes(xdc.encode("utf-8"))

    def paso(titulo, cmd, registro, salida=None):
        log(f"-- {titulo}")
        with open(carpeta / registro, "wb") as reg:
            if salida is None:
                r = subprocess.run(cmd, cwd=carpeta, env=h["env"], stdout=reg, stderr=subprocess.STDOUT)
            else:
                with open(carpeta / salida, "wb") as s:
                    r = subprocess.run(cmd, cwd=carpeta, env=h["env"], stdout=s, stderr=reg)
        if r.returncode != 0:
            for linea in (carpeta / registro).read_text(errors="replace").splitlines()[-25:]:
                log(linea)
            raise RuntimeError(f"fallo: {titulo}. El registro completo esta en {carpeta / registro}")

    try:
        paso("1/4 sintesis (yosys)",
             [h["yosys"], "-p", "synth_xilinx -flatten -abc9 -arch xc7 -top top; write_json top.json", *fuentes],
             "yosys.log")
        paso("2/4 place & route (nextpnr-xilinx)",
             [h["nextpnr-xilinx"], "--device", PARTE, "-o", "xdc=pines.xdc", "-o", "fasm=top.fasm",
              "--json", "top.json", "--report", "top.pnr"], "nextpnr.log")
        paso("3/4 frames (fasm2frames)",
             [h["fasm2frames"], "--part", PARTE, "--db-root", str(h["db"]), "top.fasm"], "fasm2frames.log", "top.frames")
        analogicas = conectar_analogicas(carpeta / "top.fasm", carpeta / "top.frames", log)
        paso("4/4 bitstream (xc7frames2bit)",
             [h["xc7frames2bit"], "--part_file", str(h["db"] / PARTE / "part.yaml"), "--part_name", PARTE,
              "--frm_file", "top.frames", "--output_file", "top.bit"], "xc7frames2bit.log")
    except (OSError, RuntimeError, ValueError) as e:
        return fin(False, str(e))
    bit = carpeta / "top.bit"
    if not bit.is_file() or bit.stat().st_size < 2_000_000:
        return fin(False, f"xc7frames2bit termino pero {bit} no es un bitstream completo")
    try:
        fmax = min(v["achieved"] for v in json.loads((carpeta / "top.pnr").read_text())["fmax"].values())
    except (OSError, ValueError, KeyError, TypeError):
        fmax = None
    if fmax is not None:
        log(f"frecuencia maxima: {fmax:.1f} MHz (el reloj de la placa es de 12 MHz)")
    return fin(True, "bitstream listo", bit=bit, fmax=fmax, analogicas=analogicas)


def main(args):
    if len(args) == 2:                                   # build.sh: <top.fasm> <top.frames>
        try:
            if not conectar_analogicas(*args):
                print("el diseno no usa el XADC: nada que conectar")
        except (OSError, ValueError) as e:
            print(f"ERROR: {e}", file=sys.stderr)
            return 1
        return 0
    if args:
        print(__doc__)
        return 1
    h, falta = buscar()
    if h is None:
        print(f"ERROR: {falta}")
        return 1
    print(f"yosys:   {h['yosys']}\nopenXC7: {h['raiz']} (con XADC)")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
