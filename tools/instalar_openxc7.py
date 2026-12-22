#!/usr/bin/env python3
"""Instala openXC7 (nextpnr-xilinx, fasm2frames, xc7frames2bit y la base de datos) en ~/openxc7-toolchain.

    python tools/instalar_openxc7.py            # Windows, Linux de PC y Mac (Apple Silicon)
Son unos 160 MB de descarga. Hace falta desde el 22.12.2026: el ADC es el XADC de la FPGA y el openXC7 que trae
apio (version 2026-11-27) es de unos dias antes de que se le agregara el XADC. No toca la instalacion de apio.
yosys sigue saliendo de OSS CAD Suite o de apio. Para borrarlo: borrar la carpeta ~/openxc7-toolchain.
La version esta fija y se comprueba su SHA-256: asi todas las laptops compilan con lo mismo que se probo.

En la Raspberry Pi no sirve: openXC7 no publica paquetes para linux-arm64 (ver docs/xadc.md).
Solo usa la biblioteca estandar.
"""
import hashlib
import platform
import shutil
import sys
import tarfile
import tempfile
import urllib.request
from pathlib import Path

VERSION = "2026-12-21"
URL = f"https://github.com/openXC7/distribution/releases/download/{VERSION}/"
PAQUETES = {   # (sistema, procesador): (archivo, SHA-256 del SHA256SUMS de esa version)
    ("Windows", "amd64"): ("openxc7-toolchain-windows-amd64-20261221.tgz",
                           "681ea80b12ec12ab3a9525cb42317387b12929421cd03923b543c231328dc4d0"),
    ("Linux", "x86_64"): ("openxc7-toolchain-linux-x86-64-20261221.tgz",
                          "996d097346cc72faa8e3e4b9ad8a59ebd17e8c194fc578486159c9caf178a54f"),
    ("Darwin", "arm64"): ("openxc7-toolchain-darwin-arm64-20261221.tgz",
                          "e1bec0f699d3772af49d5e5ccfbb07541ba7c9c8c8ae387ad0ea6a8990a5fc8b"),
}
DESTINO = Path.home() / "openxc7-toolchain"


def main():
    sistema = (platform.system(), platform.machine().lower())
    if sistema not in PAQUETES:
        print(f"ERROR: no hay paquete de openXC7 para {sistema[0]} {sistema[1]}. Compila en una laptop y carga el .bit "
              "desde aqui (docs/xadc.md).")
        return 1
    archivo, sha = PAQUETES[sistema]
    with tempfile.TemporaryDirectory(dir=DESTINO.parent, prefix="openxc7-") as tmp:
        tmp = Path(tmp)
        print(f"Descargando {archivo} (unos 160 MB)...")
        cuenta = hashlib.sha256()
        with urllib.request.urlopen(URL + archivo) as r, open(tmp / archivo, "wb") as f:
            total, hecho, dicho = int(r.headers.get("Content-Length") or 0), 0, 0
            while bloque := r.read(1 << 20):
                f.write(bloque)
                cuenta.update(bloque)
                hecho += len(bloque)
                if total and hecho * 10 // total > dicho:
                    dicho = hecho * 10 // total
                    print(f"  {dicho * 10} %", flush=True)
        if cuenta.hexdigest() != sha:
            print("ERROR: el SHA-256 no coincide: descarga incompleta o archivo cambiado. No se instalo nada.")
            return 1
        print("Descomprimiendo...")
        with tarfile.open(tmp / archivo) as t:
            if hasattr(tarfile, "data_filter"):
                t.extractall(tmp / "nueva", filter="data")
            else:
                t.extractall(tmp / "nueva")
        if DESTINO.exists():
            shutil.rmtree(DESTINO)
        shutil.move(str(tmp / "nueva"), str(DESTINO))
    print(f"LISTO: openXC7 {VERSION} en {DESTINO}")
    sys.dont_write_bytecode = True
    sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "pipeline"))
    import openxc7
    h, falta = openxc7.buscar()
    print(f"yosys: {h['yosys']}\nYa puedes compilar: python hacer_bit.py paso7" if h else f"FALTA: {falta}")
    return 0 if h else 1


if __name__ == "__main__":
    sys.exit(main())
