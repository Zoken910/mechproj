#!/usr/bin/env python3
"""Compila un top en la laptop (Windows, Linux de PC o Mac) y deja el bitstream en bits/<nombre>.bit
para cargarlo en la CMOD (desde la Pi o desde la misma laptop) con openFPGALoader. No toca los archivos
de rtl/: copia lo necesario a build_apio/<nombre>/ (el repo tiene varios modulos "top").

Desde el 22.12.2026 compila con pipeline/openxc7.py: el ADC es el XADC de la FPGA, apio todavia no lo
soporta y ademas hay que conectar sus pines analogicos (docs/xadc.md). Una sola vez:
    python tools/instalar_openxc7.py
blinky y paso5 no usan el ADC: si no esta instalado, esos dos se compilan con apio como antes.

Uso (desde la carpeta principal del repo):
    python hacer_bit.py blinky     # rtl/top.v + rtl/paso3/cmod_paso3.xdc
    python hacer_bit.py paso5      # UART + registros
    python hacer_bit.py paso7      # UART + registros + ADC + DAC
    python hacer_bit.py paso9      # top final + cadena de velocidad con el PID (huella 0x0009)
    python hacer_bit.py ejemplos/velocidad.json   # Paso 10: top generado desde un JSON de la UI
Despues:
    git add bits/<nombre>.bit && git commit -m "bit de <nombre>" && git push
En la Pi:
    git pull && openFPGALoader -b cmoda7_35t bits/<nombre>.bit
"""
import json
import os
import re
import shutil
import subprocess
import sys
from pathlib import Path

RAIZ = Path(__file__).resolve().parent
SIN_ADC = ("blinky", "paso5")                # estos tambien se pueden compilar con apio
UART = ["rtl/blocks/uart_rx.v", "rtl/blocks/uart_tx.v", "rtl/blocks/regs_uart.v",
        "rtl/blocks/uart_parser.v", "rtl/blocks/registros.v"]   # regs_uart = parser + registros
PRUEBAS = {
    "blinky": ("rtl/paso3/cmod_paso3.xdc", ["rtl/top.v"]),
    "paso5": ("rtl/paso5/cmod_paso5.xdc", ["rtl/paso5/top_paso5.v", *UART]),
    "paso7": ("rtl/paso7/cmod_paso7.xdc", ["rtl/paso7/top_paso7.v", *UART,
                                           "rtl/blocks/adc_xadc.v", "rtl/blocks/dac_pmodda2.v"]),
    # paso 9: el top final (uart parser + register separados) con la cadena de velocidad a mano
    "paso9": ("rtl/cmod_a7.xdc", ["rtl/top_template.v", "rtl/paso9/cadena_paso9.v",
                                  "rtl/blocks/uart_rx.v", "rtl/blocks/uart_tx.v",
                                  "rtl/blocks/uart_parser.v", "rtl/blocks/registros.v",
                                  "rtl/blocks/adc_xadc.v", "rtl/blocks/dac_pmodda2.v",
                                  "rtl/blocks/spi_stream.v", "rtl/blocks/sigma_delta.v",
                                  "rtl/blocks/v_fpga_fpt2p16_2o_sdm.v",
                                  "rtl/blocks/filtro_media.v", "rtl/blocks/control_pid.v"]),
}
# Paso 10: un top generado desde un JSON (rtl/top_template.v + cadena) necesita los bloques del top
# del paso 9 y todos los de la cadena; los que el diagrama no usa los quita yosys
BLOQUES_JSON = [f for f in PRUEBAS["paso9"][1] if f.startswith("rtl/blocks/")] + [
    "rtl/blocks/sig_gen.v", "rtl/blocks/signalgenerator.v", "rtl/blocks/urandgenerator.v",
    "rtl/blocks/combinar.v", "rtl/blocks/signalcombiner.v"]
APIO_INI = """; OJO: apio no conecta los pines analogicos del XADC (docs/xadc.md): solo para tops sin ADC
[env:default]
board = cmod-a7-35t
top-module = top
constraint-file = pines.xdc
; todo en un solo modulo antes de optimizar (como build.sh en la Pi). Sin esto, el yosys de
; apio en Windows se cae con varios modulos: std::system_error Invalid argument
yosys-extra-options =
    -flatten
"""


def error(msg):
    print(f"ERROR: {msg}")
    sys.exit(1)


def comando_apio():
    if shutil.which("apio"):
        return [shutil.which("apio")]
    try:                                     # apio instalado con pip pero no en el PATH
        import apio  # noqa: F401
        return [sys.executable, "-m", "apio"]
    except ImportError:
        error("no encuentro apio. Instalalo con: pip install apio")


def desde_json(ruta):
    """Paso 10: genera el top desde un JSON de la UI con pipeline/generar_verilog.py.
    Devuelve (nombre del .bit, Verilog, huella, ruta del JSON desde la carpeta del repo)."""
    archivo = Path(ruta)
    if not archivo.is_file():
        error(f"no existe {ruta}")
    sys.dont_write_bytecode = True                   # sin __pycache__ en pipeline/
    sys.path.insert(0, str(RAIZ / "pipeline"))
    import generar_verilog
    try:
        config = json.loads(archivo.read_text(encoding="utf-8-sig"))
        verilog = generar_verilog.generar(config)
    except ValueError as e:                          # JSON mal escrito o diagrama con un error
        error(f"{archivo.name}: {e}")
    nombre = re.sub(r"[^A-Za-z0-9_-]", "_", archivo.stem)
    if nombre in PRUEBAS:                            # que no pise bits/paso9.bit y los otros
        nombre = "json_" + nombre
    try:
        mostrar = archivo.resolve().relative_to(RAIZ).as_posix()
    except ValueError:                               # JSON fuera de la carpeta del repo
        mostrar = archivo.name
    return nombre, verilog, generar_verilog.huella(config), mostrar


def con_apio(proyecto):
    """Como antes del 22.12, para los tops que no usan el ADC. Devuelve la ruta del .bit."""
    (proyecto / "apio.ini").write_text(APIO_INI)
    print("Compilando con apio (la primera vez descarga la toolchain y tarda unos minutos)...")
    # YOSYS_MAX_THREADS=1: el yosys de apio en Windows se cae (std::system_error Invalid argument)
    # cuando reparte el trabajo en hilos, cosa que hace con disenos de mas de ~1000 celdas (paso7).
    entorno = {**os.environ, "YOSYS_MAX_THREADS": "1"}
    r = subprocess.run([*comando_apio(), "build"], cwd=proyecto, env=entorno)
    if r.returncode != 0:
        error("apio build fallo (mira el mensaje de arriba). Si faltan paquetes: apio packages install")
    bits = sorted(proyecto.glob("_build/**/*.bit"))
    if not bits:
        error("apio termino pero no encuentro el .bit en build_apio/<nombre>/_build/")
    return bits[0]


def main():
    if len(sys.argv) != 2 or (sys.argv[1] not in PRUEBAS and not sys.argv[1].lower().endswith(".json")):
        error(f"uso: python hacer_bit.py {' | '.join(PRUEBAS)} | <diagrama>.json")
    generado = huella = ruta_json = None
    if sys.argv[1] in PRUEBAS:
        nombre = sys.argv[1]
        xdc, fuentes = PRUEBAS[nombre]
    else:                                            # Paso 10: un diagrama de la UI
        nombre, generado, huella, ruta_json = desde_json(sys.argv[1])
        xdc, fuentes = "rtl/cmod_a7.xdc", BLOQUES_JSON
        print(f"{ruta_json}: top generado, huella 0x{huella:04x}")
    for f in [xdc, *fuentes]:
        if not (RAIZ / f).is_file():
            error(f"no existe {f} (git pull hecho?)")

    proyecto = RAIZ / "build_apio" / nombre
    archivos = {Path(f).name: (RAIZ / f).read_text(encoding="utf-8") for f in fuentes}
    if generado is not None:                     # el top que salio del JSON
        archivos = {"top_generado.v": generado, **archivos}
    pines = (RAIZ / xdc).read_text(encoding="utf-8")
    print(f"Proyecto en {proyecto.relative_to(RAIZ)}: {', '.join(archivos)} + {xdc}")

    sys.dont_write_bytecode = True               # sin __pycache__ en pipeline/
    sys.path.insert(0, str(RAIZ / "pipeline"))
    import openxc7
    herramientas, falta = openxc7.buscar()
    if herramientas:
        r = openxc7.compilar(archivos, pines, proyecto)
        if not r["ok"]:
            error(r["mensaje"])
        if nombre not in SIN_ADC and not r["analogicas"]:
            error("este top deberia usar el ADC y el bitstream no lo tiene")
        bit = r["bit"]
    elif nombre in SIN_ADC and generado is None:
        if proyecto.exists():
            shutil.rmtree(proyecto)
        proyecto.mkdir(parents=True)
        for f, texto in {**archivos, "pines.xdc": pines}.items():
            (proyecto / f).write_text(texto, encoding="utf-8")
        bit = con_apio(proyecto)
    else:
        error(falta)

    destino = RAIZ / "bits" / f"{nombre}.bit"
    destino.parent.mkdir(exist_ok=True)
    shutil.copy(bit, destino)
    print(f"\nLISTO: bits/{nombre}.bit ({destino.stat().st_size // 1024} KB)")
    print(f"Subirlo:   git add bits/{nombre}.bit && git commit -m \"bit de {nombre}\" && git push")
    print(f"En la Pi:  git pull && openFPGALoader -b cmoda7_35t bits/{nombre}.bit")
    if huella is not None:
        print(f"Huella:    con este bitstream el registro 0x1B debe dar 0x{huella:04x}")
        print(f"Probarlo:  python3 pi/prueba_pid.py --json {ruta_json}   (si es la cadena de velocidad)")


if __name__ == "__main__":
    main()
