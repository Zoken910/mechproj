#!/bin/zsh
# Doble clic una vez (Mac): crea el entorno de Python de la UI (ui/.venv) e instala lo que necesita.
cd "$(dirname "$0")"
LOG="setup_log.txt"
exec > >(tee "$LOG") 2>&1
echo "== Python =="; which python3; python3 --version
[ -d .venv ] || python3 -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip
pip install -r requirements.txt
echo "SETUP_OK: ahora doble clic en run.command"
