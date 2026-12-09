"""build.py - "Synthesize & Flash" for the UI (ui/backend.py imports construir_y_flashear from here).

    construir_y_flashear(config, log=print, flashear=True) -> dict
        ok, mensaje, segundos, build_id (+ bit = path of the bitstream, top_v = the generated Verilog)
1. pipeline/generar_verilog.py turns the diagram (generator JSON, version 3) into top.v. If it refuses
   the diagram, ok is False and mensaje is its message, word for word.
2. The bitstream is built with what this computer has, in this order:
     - openXC7 (yosys + nextpnr-xilinx + fasm2frames + xc7frames2bit) through ./build.sh, as on the Pi;
     - apio (pip install apio, then apio packages install), the same way hacer_bit.py does it.
3. openFPGALoader -b cmoda7_35t loads it into the FPGA (RAM: it is gone when the board loses power).
   On Windows openFPGALoader needs the WinUSB driver on the CMOD's "Interface 0" (Zadig). Without it the
   .bit is still built, and the message says where it is so it can be loaded from the Pi.
Everything it writes goes to build/ui/ and build_apio/ui/ (both ignored by git).
From a terminal:  python pipeline/build.py ejemplos/prueba_sin_adc.json [--no-load]
"""
import importlib.util
import json
import os
import platform
import shutil
import subprocess
import sys
import time
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
if str(RAIZ / "pipeline") not in sys.path:
    sys.path.insert(0, str(RAIZ / "pipeline"))
import generar_verilog                                         # noqa: E402

BOARD = "cmoda7_35t"
SALIDA = RAIZ / "build" / "ui"
WINDOWS = platform.system() == "Windows"


def _hacer_bit():
    """hacer_bit.py of the repo, for its block list (BLOQUES_JSON) and its apio.ini: one source of truth."""
    spec = importlib.util.spec_from_file_location("hacer_bit", RAIZ / "hacer_bit.py")
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def _run(cmd, log, cwd=None, env=None):
    """Runs cmd, sends each line of its output to log and returns its exit code."""
    log("$ " + " ".join(str(c) for c in cmd))
    try:
        proc = subprocess.Popen([str(c) for c in cmd], cwd=cwd, env=env, stdout=subprocess.PIPE,
                                stderr=subprocess.STDOUT, text=True, encoding="utf-8", errors="replace")
    except OSError as exc:
        log(f"cannot start {cmd[0]}: {exc}")
        return 127
    for line in proc.stdout:
        line = line.rstrip().split("\r")[-1]               # progress bars: keep the last state
        if line:
            log(line)
    return proc.wait()


def _tool(name):
    """A tool from the PATH, else from the usual OSS CAD Suite and apio folders."""
    found = shutil.which(name)
    if found:
        return found
    exe = name + (".exe" if WINDOWS else "")
    for folder in (Path.home() / "oss-cad-suite" / "bin", Path("C:/oss-cad-suite/bin"),
                   Path.home() / ".apio" / "packages" / "oss-cad-suite" / "bin"):
        if (folder / exe).is_file():
            return str(folder / exe)
    return None


def _openxc7_ready():
    """True if ./build.sh can run here (Linux / the Pi with openXC7 installed)."""
    chipdb = Path(os.environ.get("CHIPDB", str(Path.home() / "openxc7" / "chipdb" / "xc7a35tcpg236-1.bin")))
    tools = all(shutil.which(t) for t in ("nextpnr-xilinx", "fasm2frames", "xc7frames2bit"))
    return bool(not WINDOWS and shutil.which("bash") and tools and _tool("yosys")
                and os.environ.get("PRJXRAY_DB_DIR") and chipdb.is_file())


def _apio():
    """How to call apio here, or None."""
    found = shutil.which("apio")
    if found:
        return [found]
    here = Path(sys.executable).parent / ("apio.exe" if WINDOWS else "apio")
    if here.is_file():
        return [str(here)]
    if importlib.util.find_spec("apio") is not None:
        return [sys.executable, "-m", "apio"]
    return None


def _build_openxc7(top_file, log):
    files = [top_file.relative_to(RAIZ).as_posix(), *_hacer_bit().BLOQUES_JSON]
    code = _run(["bash", "build.sh", *files], log, cwd=RAIZ, env={**os.environ, "SIN_CARGAR": "1"})
    bit = RAIZ / "build" / "top.bit"
    return code == 0 and bit.is_file(), bit


def _build_apio(top_v, log):
    hb = _hacer_bit()
    folder = RAIZ / "build_apio" / "ui"
    if folder.exists():
        shutil.rmtree(folder)
    folder.mkdir(parents=True)
    for f in hb.BLOQUES_JSON:
        shutil.copy(RAIZ / f, folder / Path(f).name)
    (folder / "top_generado.v").write_text(top_v, encoding="utf-8")
    shutil.copy(RAIZ / "rtl" / "cmod_a7.xdc", folder / "pines.xdc")
    (folder / "apio.ini").write_text(hb.APIO_INI)
    env = {**os.environ, "YOSYS_MAX_THREADS": "1", "PYTHONUNBUFFERED": "1"}   # as hacer_bit.py
    code = _run([*_apio(), "build"], log, cwd=folder, env=env)
    bits = sorted(folder.glob("_build/**/*.bit"))
    return code == 0 and bool(bits), (bits[0] if bits else None)


def _load(bit, log):
    loader = _tool("openFPGALoader")
    if loader is None:
        return False, "openFPGALoader not found (it comes with OSS CAD Suite and with apio's packages)."
    code = _run([loader, "-b", BOARD, str(bit)], log)
    if code == 0:
        return True, ""
    hint = (" On Windows it needs the WinUSB driver on the CMOD's 'Interface 0' (Zadig), or load the .bit "
            "from the Pi." if WINDOWS else
            " Check the USB data cable and the udev rules (openFPGALoader --detect).")
    return False, f"openFPGALoader failed (exit code {code}).{hint}"


def construir_y_flashear(config, log=print, flashear=True):
    t0 = time.time()

    def fin(ok, mensaje, **extra):
        return {"ok": ok, "mensaje": mensaje, "segundos": round(time.time() - t0, 1), **extra}

    log("== 1/3 Verilog (pipeline/generar_verilog.py) ==")
    try:
        top_v = generar_verilog.generar(config)
    except ValueError as exc:                            # the diagram has an error: its message as it is
        return fin(False, str(exc))
    build_id = generar_verilog.huella(config)
    SALIDA.mkdir(parents=True, exist_ok=True)
    top_file = SALIDA / "top_generado.v"
    top_file.write_text(top_v, encoding="utf-8")
    (SALIDA / "backend_config.json").write_text(json.dumps(config, indent=2, ensure_ascii=False) + "\n",
                                                encoding="utf-8")
    log(f"top.v: {top_v.count(chr(10))} lines, fingerprint 0x{build_id:04X} -> build/ui/top_generado.v")

    log("== 2/3 Bitstream ==")
    if _openxc7_ready():
        log("toolchain: openXC7 (./build.sh)")
        ok, bit = _build_openxc7(top_file, log)
    elif _apio():
        log("toolchain: apio (as hacer_bit.py)")
        ok, bit = _build_apio(top_v, log)
    else:
        return fin(False, "No FPGA toolchain on this computer: install apio (pip install apio, then "
                          "'apio packages install') or openXC7. The Verilog is in build/ui/top_generado.v.",
                   build_id=build_id, top_v=top_v)
    if not ok:
        return fin(False, "The bitstream build failed: see the log above.", build_id=build_id, top_v=top_v)
    final = SALIDA / f"ui_{build_id:04x}.bit"
    shutil.copy(bit, final)
    log(f"bitstream: build/ui/{final.name}")
    if not flashear:
        return fin(True, f"Bitstream built (not loaded): build/ui/{final.name}", build_id=build_id,
                   bit=str(final), top_v=top_v)

    log("== 3/3 Load the FPGA (openFPGALoader) ==")
    ok, error = _load(final, log)
    if not ok:
        return fin(False, f"{error} The bitstream is build/ui/{final.name}.", build_id=build_id,
                   bit=str(final), top_v=top_v)
    return fin(True, f"FPGA programmed with build/ui/{final.name}", build_id=build_id, bit=str(final),
               top_v=top_v)


if __name__ == "__main__":
    if len(sys.argv) < 2:
        sys.exit("usage: python pipeline/build.py <diagram>.json [--no-load]")
    cfg = json.loads(Path(sys.argv[1]).read_text(encoding="utf-8-sig"))
    res = construir_y_flashear(cfg, flashear="--no-load" not in sys.argv)
    print(("OK: " if res["ok"] else "ERROR: ") + res["mensaje"] + f" ({res['segundos']} s)")
    sys.exit(0 if res["ok"] else 1)
