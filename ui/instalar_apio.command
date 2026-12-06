#!/bin/zsh
# Doble clic una vez: instala apio en el entorno de la UI (.venv) y descarga sus herramientas
# (yosys, nextpnr-xilinx/openXC7, unos 800 MB). Despues el boton "Compile with apio" de la UI funciona.
cd "$(dirname "$0")"
source .venv/bin/activate
python -m pip install --upgrade apio
apio packages install
apio --version && echo "APIO_OK: cierra esta ventana y vuelve a abrir la UI con run.command"
