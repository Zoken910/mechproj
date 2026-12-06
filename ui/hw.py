"""hw.py - connects the UI with the team repo: Kenzo's Verilog generator and the hardware files.

The UI lives in the ui/ folder of the repo (Zoken910/mechproj), so the repo is the folder above
this one. Set the environment variable MECHPROJ to use another copy of the repo.

  generator_status()      is pipeline/generar_verilog.py there, and does it load?
  generate(backend_cfg)   -> (top.v text, None) or (None, the generator's error message as it is)
  huella(backend_cfg)     generar_verilog.huella() if it exists, else the UI's copy of the formula
  hardware_files(...)     top.v, cmod_a7.xdc, apio.ini, blocks.cir, backend_config.json
  apio_*                  compile on this computer with apio (like hacer_bit.py), in the background
"""
import importlib.util
import io
import json
import os
import re
import shutil
import subprocess
import sys
import threading
import time
import traceback
import zipfile
from datetime import datetime
from pathlib import Path

from config_export import fingerprint

HERE = Path(__file__).resolve().parent
REPO = Path(os.environ.get("MECHPROJ") or HERE.parent).resolve()
GENERATOR = REPO / "pipeline" / "generar_verilog.py"

_module, _load_error, _loaded_mtime = None, "", None


def _generator():
    """Loads pipeline/generar_verilog.py (again when the file changed, so a git pull is picked up
    without restarting the UI). Returns the module or None."""
    global _module, _load_error, _loaded_mtime
    if not GENERATOR.is_file():
        _module, _load_error = None, f"{GENERATOR} does not exist yet"
        return None
    mtime = GENERATOR.stat().st_mtime
    if _module is not None and mtime == _loaded_mtime:
        return _module
    try:
        spec = importlib.util.spec_from_file_location("generar_verilog", GENERATOR)
        mod = importlib.util.module_from_spec(spec)
        sys.path.insert(0, str(GENERATOR.parent))      # so it can import its neighbours
        spec.loader.exec_module(mod)
        if not hasattr(mod, "generar"):
            raise AttributeError("it has no function generar(config)")
        _module, _load_error, _loaded_mtime = mod, "", mtime
    except Exception as exc:                            # a broken file must not break the UI
        _module, _load_error = None, f"{type(exc).__name__}: {exc}"
    return _module


def generator_status():
    """(True, path) or (False, reason)."""
    mod = _generator()
    return (True, str(GENERATOR)) if mod else (False, _load_error)


def generate(backend_cfg):
    """Runs generar(config). Returns (top_v, None) or (None, message).
    The message is exactly what the generator says (ValueError text); anything else that goes
    wrong inside it comes with its traceback, so Kenzo can see where."""
    mod = _generator()
    if mod is None:
        return None, f"pipeline/generar_verilog.py not available: {_load_error}"
    try:
        return mod.generar(backend_cfg), None
    except ValueError as exc:
        return None, str(exc)
    except Exception:
        return None, traceback.format_exc()


def huella(backend_cfg):
    """Expected value of register 0x1B for this diagram."""
    mod = _generator()
    if mod is not None and hasattr(mod, "huella"):
        return int(mod.huella(backend_cfg))
    return fingerprint(backend_cfg)


def huella_source():
    mod = _generator()
    return ("huella() of pipeline/generar_verilog.py" if mod is not None and hasattr(mod, "huella")
            else "the UI's copy of the huella() formula (generar_verilog.py not loaded)")


# ------------------------------------------------------------------ hardware files

APIO_INI = """[env:default]
board = cmod-a7-35t
top-module = top
constraint-file = cmod_a7.xdc
; everything in one module before optimizing (same as hacer_bit.py and build.sh)
yosys-extra-options =
    -flatten
"""


def _blocks_needed(top_v):
    """rtl/blocks/*.v files whose modules top.v uses but does not define itself."""
    defined = set(re.findall(r"^\s*module\s+(\w+)", top_v, re.M))
    files = {}
    for f in sorted((REPO / "rtl" / "blocks").glob("*.v")):
        mods = set(re.findall(r"^\s*module\s+(\w+)", f.read_text(errors="replace"), re.M))
        if mods and not mods & defined:
            files[f.name] = f.read_text(errors="replace")
    # keep only what is reachable from the top (apio compiles every .v of the folder)
    pool = {**{"top.v": top_v}, **files}
    defs = {}
    for name, text in pool.items():
        for m in re.findall(r"^\s*module\s+(\w+)", text, re.M):
            defs[m] = name
    keep, todo = {"top.v"}, ["top.v"]
    while todo:
        text = pool[todo.pop()]
        body = re.sub(r"//.*", "", text)
        for m, fname in defs.items():
            if fname not in keep and re.search(rf"^\s*{m}\b\s*(#|\w)", body, re.M):
                keep.add(fname)
                todo.append(fname)
    return {k: v for k, v in files.items() if k in keep}


def hardware_files(backend_cfg, top_v):
    """Everything the apio project and the professor's list need, as {name: text}."""
    xdc = (REPO / "rtl" / "cmod_a7.xdc").read_text()
    files = {"top.v": top_v, "cmod_a7.xdc": xdc, "apio.ini": APIO_INI,
             "blocks.cir": netlist(backend_cfg),
             "backend_config.json": json.dumps(backend_cfg, indent=2, ensure_ascii=False) + "\n"}
    files.update({f"rtl_blocks/{k}": v for k, v in _blocks_needed(top_v).items()})
    return files


def zip_files(files, folder):
    """ZIP with one folder ready for 'apio build' (block modules next to top.v)."""
    buf = io.BytesIO()
    with zipfile.ZipFile(buf, "w", zipfile.ZIP_DEFLATED) as z:
        for name, text in files.items():
            z.writestr(f"{folder}/{name.replace('rtl_blocks/', '')}", text)
    return buf.getvalue()


# ------------------------------------------------------------------ block netlist (SPICE syntax)

SUBCKT_PORTS = {
    "adc_in": ["adc_ch", "y"], "spi_in": ["spi_ch", "y"], "setpoint_reg": ["reg_setpoint", "y"],
    "generador": ["clk", "gen_forma", "gen_freq", "gen_amp", "gen_offset", "y"],
    "filtro_media": ["clk", "muestra", "x", "y"], "combinar": ["clk", "a", "b", "y"],
    "control_pid": ["clk", "enable", "muestra", "setpoint", "medida", "kp", "ki", "kd", "y"],
    "verilog_usuario": ["clk", "a", "b", "p1", "p2", "y"],
    "dac_out": ["x", "dac_lazo"], "sigma_delta_out": ["x", "dac_lazo"],
}


def netlist(cfg):
    """Block-level netlist: one .SUBCKT per block type, one X instance per block, one net per
    wire (net s_<block> = the wire of the same name in the generated Verilog)."""
    src = {}
    for c in cfg["conexiones"]:
        dst, _, port = c["a"].partition(".")
        src[(dst, port or "x")] = f"s_{c['de']}"
    out = ["* blocks.cir - block-level netlist generated by the RPi/FPGA UI",
           f"* {datetime.now():%Y-%m-%d %H:%M}, diagram fingerprint 0x{huella(cfg):04X}",
           "* Every net is a 10-bit bus on the FPGA (0..1023, 512 = 0 V); clk is the 12 MHz clock.",
           "", "* ---------------- block types used in this diagram"]
    for t in dict.fromkeys(b["tipo"] for b in cfg["bloques"]):
        out += [f".SUBCKT {t.upper()} {' '.join(SUBCKT_PORTS[t])}", f".ENDS {t.upper()}"]
    out += ["", "* ---------------- instances (one per block)"]
    for b in cfg["bloques"]:
        t, i, p = b["tipo"], b["id"], b.get("params", {})
        y, g = f"s_{i}", lambda port: src.get((i, port), "const_512")
        nets = {"adc_in": [f"adc_ch{b.get('canal')}", y], "spi_in": [f"spi_ch{b.get('canal')}", y],
                "setpoint_reg": ["reg_setpoint", y],
                "generador": ["clk", "gen_forma", "gen_freq", "gen_amp", "gen_offset", y],
                "filtro_media": ["clk", "muestra", g("x"), y],
                "combinar": ["clk", g("a"), g("b"), y],
                "control_pid": ["clk", "loop_on", "muestra", g("setpoint"), g("medida"), "kp", "ki", "kd", y],
                "verilog_usuario": ["clk", g("a"), g("b"), "usr_p1", "usr_p2", y],
                }.get(t, [g("x"), f"dac{b.get('canal')}_lazo"])
        prm = " ".join(f"{k.upper()}={v}" for k, v in p.items() if k != "codigo")
        if "canal" in b:
            prm = (f"CANAL={b['canal']} " + prm).strip()
        out.append(f"X{i} {' '.join(nets)} {t.upper()}" + (f" PARAMS: {prm}" if prm else ""))
    return "\n".join(out + ["", ".END", ""])


# ------------------------------------------------------------------ apio build on this computer

APIO_DIR = HERE / "build_apio"          # one folder per project: ui/build_apio/<name>/ (git ignores it)


def apio_command():
    """apio of this Python environment (.venv) first, then the PATH."""
    here = Path(sys.executable).parent / "apio"
    if here.is_file():
        return [str(here)]
    found = shutil.which("apio")
    return [found] if found else None


def apio_status():
    """(True, version text) or (False, what is missing)."""
    cmd = apio_command()
    if cmd is None:
        return False, "apio is not installed in this Python environment"
    packages = Path.home() / ".apio" / "packages"
    missing = [p for p in ("oss-cad-suite", "openxc7") if not (packages / p).is_dir()]
    if missing:
        return False, f"apio is installed but its tools are missing ({', '.join(missing)})"
    try:
        out = subprocess.run(cmd + ["--version"], capture_output=True, text=True, timeout=30)
        return True, out.stdout.strip() or "apio"
    except (OSError, subprocess.TimeoutExpired) as exc:
        return False, f"apio does not start: {exc}"


def write_project(files, name):
    """Write the apio project to build_apio/<name>/ (old build removed). Returns the folder."""
    folder = APIO_DIR / name
    if folder.exists():
        shutil.rmtree(folder)
    folder.mkdir(parents=True)
    for fname, text in files.items():
        if fname.endswith(".json") or fname.endswith(".cir"):
            continue                              # apio only needs the Verilog, the XDC and apio.ini
        (folder / fname.replace("rtl_blocks/", "")).write_text(text, newline="\n")
    return folder


def run_apio(folder, log=print):
    cmd = apio_command()
    start = time.time()
    env = {**os.environ, "YOSYS_MAX_THREADS": "1", "PYTHONUNBUFFERED": "1"}   # same as hacer_bit.py
    proc = subprocess.Popen(cmd + ["build"], cwd=folder, env=env, text=True,
                            stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    for line in proc.stdout:
        log(line.rstrip())
    proc.wait()
    bit = folder / "_build" / "default" / "hardware.bit"
    result = {"ok": proc.returncode == 0 and bit.is_file(), "seconds": round(time.time() - start, 1)}
    if bit.is_file():
        result["bit"] = str(bit)
    report = folder / "_build" / "default" / "hardware.pnr"
    if report.is_file():
        try:
            r = json.loads(report.read_text())
            result["fmax"] = {k: round(v["achieved"], 1) for k, v in r.get("fmax", {}).items()}
        except (ValueError, KeyError, TypeError):
            pass
    return result


# apio runs in a background thread: a Streamlit rerun must not stop a build that is half done.
JOBS = {}


def start_apio(files, name, build_id):
    job = JOBS.get(name)
    if job and not job["done"]:
        return job
    job = {"lines": [], "done": False, "result": None, "started": time.time(), "build_id": build_id}
    JOBS[name] = job

    def work():
        try:
            job["result"] = run_apio(write_project(files, name), job["lines"].append)
        except Exception as exc:
            job["lines"].append(f"ERROR: {type(exc).__name__}: {exc}")
            job["result"] = {"ok": False, "seconds": round(time.time() - job["started"], 1)}
        job["done"] = True

    threading.Thread(target=work, daemon=True).start()
    return job


# ------------------------------------------------------------------ load the .bit onto the board

# Feedback of the professor (review before 30.11): the .bit can go to the FPGA (SRAM: fast, lost
# when the board loses power) or to the flash of the CMOD (slower, stays and loads by itself at
# power-up). Both with openFPGALoader, the same tool apio and the Pi use:
#   openFPGALoader -b cmoda7_35t hardware.bit       -> SRAM
#   openFPGALoader -b cmoda7_35t -f hardware.bit    -> flash
BOARD = "cmoda7_35t"
TARGETS = {"sram": "FPGA (SRAM): fast, lost when the board loses power",
           "flash": "Flash: slower, stays on the board and loads by itself at power-up"}


def loader_command():
    """openFPGALoader: in the PATH, else the one that comes with apio's tools (oss-cad-suite)."""
    candidates = [shutil.which("openFPGALoader"),
                  Path.home() / ".apio" / "packages" / "oss-cad-suite" / "bin" / "openFPGALoader",
                  Path.home() / "oss-cad-suite" / "bin" / "openFPGALoader"]
    for c in candidates:
        if c and Path(c).is_file():
            return [str(c)]
    return None


def loader_args(bit, target):
    """Arguments after the openFPGALoader path (target 'sram' or 'flash')."""
    return ["-b", BOARD] + (["-f"] if target == "flash" else []) + [str(bit)]


def detect_board():
    """(True, text) if openFPGALoader sees the CMOD-A7 (xc7a35t) on USB, else (False, text)."""
    cmd = loader_command()
    if cmd is None:
        return False, "openFPGALoader not found (it comes with apio's tools: run instalar_apio.command)"
    try:
        out = subprocess.run(cmd + ["-b", BOARD, "--detect"], capture_output=True, text=True, timeout=30)
    except (OSError, subprocess.TimeoutExpired) as exc:
        return False, f"openFPGALoader does not start: {exc}"
    text = (out.stdout + out.stderr).strip()
    return (out.returncode == 0 and "xc7a35" in text.lower()), text or "(no output)"


UPLOADS = {}


def start_upload(bit, target, build_id):
    """Load the .bit in a background thread (flash takes ~30-60 s). One job at a time."""
    job = UPLOADS.get("job")
    if job and not job["done"]:
        return job
    job = {"lines": [], "done": False, "ok": False, "target": target, "bit": str(bit),
           "build_id": build_id, "started": time.time(), "verify": None}
    UPLOADS["job"] = job

    def work():
        cmd = loader_command()
        try:
            if cmd is None:
                raise FileNotFoundError("openFPGALoader not found (run instalar_apio.command)")
            full = cmd + loader_args(bit, target)
            job["lines"].append("$ " + " ".join(full))
            proc = subprocess.Popen(full, text=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
            for line in proc.stdout:
                # progress bars come as one long line with \r: keep only the last state
                job["lines"].append(line.rstrip().split("\r")[-1])
            proc.wait()
            job["ok"] = proc.returncode == 0
            if job["ok"]:
                time.sleep(1.5)                      # the CMOD's USB serial port comes back
                job["verify"] = verify_on_board(build_id)
        except Exception as exc:
            job["lines"].append(f"ERROR: {type(exc).__name__}: {exc}")
        job["seconds"] = round(time.time() - job["started"], 1)
        job["done"] = True

    threading.Thread(target=work, daemon=True).start()
    return job


def _uart_candidates():
    """Serial ports of the CMOD. Its FTDI chip has two channels: A = JTAG, B = UART.
    On the Mac they are /dev/cu.usbserial-XXXX0 and ...1 (the UART is the one that ends in 1)."""
    try:
        from serial.tools import list_ports
    except ImportError:
        return []
    ports = [p for p in list_ports.comports() if p.vid == 0x0403 or "usbserial" in p.device]
    ports.sort(key=lambda p: (not p.device.endswith("1"), p.device))   # channel B first
    return [p.device for p in ports]


def verify_on_board(expected):
    """Reads ID (0x00) and BUILD_ID (0x1B) over the UART (docs/registros.md: 'R', address ->
    high byte, low byte). Returns {"port", "id", "build_id", "ok"} or {"error": text}."""
    try:
        import serial
    except ImportError:
        return {"error": "pyserial is not installed (setup.command installs it)"}
    ports = _uart_candidates()
    if not ports:
        return {"error": "no serial port of the CMOD found (USB cable plugged in?)"}
    last = ""
    for dev in ports:
        try:
            with serial.Serial(dev, 115200, timeout=0.3) as s:
                def read(addr):
                    s.reset_input_buffer()
                    s.write(bytes([0x52, addr]))
                    r = s.read(2)
                    if len(r) != 2:
                        raise IOError(f"no answer at 0x{addr:02X}")
                    return (r[0] << 8) | r[1]
                time.sleep(0.05)
                fid = read(0x00)
                if fid != 0xA7A7:
                    last = f"{dev}: ID = 0x{fid:04X} (expected 0xA7A7)"
                    continue
                bid = read(0x1B)
                return {"port": dev, "id": fid, "build_id": bid, "ok": bid == expected}
        except Exception as exc:
            last = f"{dev}: {exc}"
    return {"error": f"the FPGA does not answer on the UART ({last})"}
