#!/bin/zsh
# Doble clic una vez: instala apio en el entorno de la UI (.venv) y descarga sus herramientas
# (yosys y openFPGALoader, unos 800 MB), y despues openXC7 con soporte del ADC integrado (unos 160 MB; el que
# trae apio es anterior). Despues el boton "Compile" de la UI funciona.
cd "$(dirname "$0")"
source .venv/bin/activate
python -m pip install --upgrade apio
apio packages install
python ../tools/instalar_openxc7.py && echo "APIO_OK: cierra esta ventana y vuelve a abrir la UI con run.command"
