"""Tab 2: Build & Flash.

1. Hardware files: the diagram goes to Kenzo's generator (pipeline/generar_verilog.py of the repo)
   as the version 3 JSON. If it refuses the diagram, its error message is shown exactly as it
   says it. If it works: top.v (top + cadena + your Verilog blocks), cmod_a7.xdc (rtl/), apio.ini,
   blocks.cir (block netlist), the JSON, and a ZIP with all of them.
2. Compile on this computer (laptop): builds the .bit from those files with pipeline/openxc7.py, like
   hacer_bit.py. (Not with apio since 22.12.2026: it cannot connect the analog pins, docs/xadc.md.)
   Then load it onto the board with openFPGALoader: into the FPGA (SRAM, temporary) or into the
   flash of the CMOD (permanent), and read ID and BUILD_ID back over the UART.
3. Synthesize & Flash: calls construir_y_flashear() (Levi's pipeline/build.py on the Pi, the
   simulated one on the Mac). After loading: reopen the port, write ALL the registers again (they
   are back at their start values, KI and KD at 0) and check BUILD_ID (0x1B) == huella(config).

(Named build_tab.py, not build.py, so it does not hide Levi's build.py on the Pi.)
"""

import json
import time
from pathlib import Path

import streamlit as st

import backend
import hw
from config_export import to_backend_config


def _dumps(obj):
    return json.dumps(obj, indent=2, ensure_ascii=False)


def render():
    cfg = st.session_state.get("config")
    if not cfg or not cfg["blocks"]:
        st.info("Build a diagram in the Block Editor first.")
        return
    errors = st.session_state.get("config_errors", [])
    if errors:
        st.error("Fix the diagram before building:\n\n- " + "\n- ".join(errors))
        return

    backend_cfg = to_backend_config(cfg)
    expected = hw.huella(backend_cfg)
    name = (st.session_state.get("project_name") or "design").strip().replace(" ", "_") or "design"

    st.subheader("1. Verilog from the generator")
    ok, where = hw.generator_status()
    if not ok:
        st.warning(f"Kenzo's generator is not available: {where}. "
                   "When pipeline/generar_verilog.py is in the repo (git pull), this tab uses it.")
        top_v = None
    else:
        st.caption(f"Generator: {where}")
        top_v, gen_error = hw.generate(backend_cfg)
        if gen_error:
            st.error("The generator did not accept this diagram. Its message:")
            st.code(gen_error, language="text")

    st.caption(f"Fingerprint of this diagram: 0x{expected:04X} ({hw.huella_source()}). "
               "After loading, register 0x1B (BUILD_ID) has to read the same.")
    st.download_button("Download the generator JSON (backend_config.json, version 3)", _dumps(backend_cfg),
                       file_name="backend_config.json", mime="application/json", key="dl_backend")
    with st.expander("JSON for the generator (version 3) and UI JSON"):
        c1, c2 = st.columns(2)
        with c1:
            st.caption("What generar_verilog.py receives")
            st.json(backend_cfg, expanded=True)
        with c2:
            st.caption("UI file (schema 1.3)")
            st.json(cfg, expanded=False)

    if top_v:
        _hardware_files(backend_cfg, top_v, name, expected)

    st.divider()
    st.subheader("3. Synthesize & flash")
    st.caption("Running on the Raspberry Pi (pipeline/build.py)" if backend.ON_PI
               else "Simulated FPGA (Mac): the Verilog really comes from generar_verilog.py, synthesis "
                    "and loading are simulated, and the register write-back and fingerprint check work "
                    "the same way")
    if st.button("Synthesize & Flash FPGA", type="primary", disabled=not ok):
        _build_and_flash(cfg, backend_cfg, expected)

    last = st.session_state.get("last_build")
    if last:
        st.caption(f"Last build: {last['when']}, BUILD_ID 0x{last['loaded']:04X}, "
                   f"expected 0x{last['expected']:04X}, {last['seconds']} s")


# ------------------------------------------------------------------ hardware files

def _hardware_files(backend_cfg, top_v, name, expected):
    files = hw.hardware_files(backend_cfg, top_v)
    blocks = sorted(k.split("/", 1)[1] for k in files if k.startswith("rtl_blocks/"))
    st.success(f"top.v generated: {top_v.count(chr(10))} lines. With rtl/cmod_a7.xdc and the block "
               f"modules it uses ({', '.join(blocks) or 'none'}).")
    st.download_button("Download the project as ZIP (top.v, blocks, cmod_a7.xdc, apio.ini, "
                       "blocks.cir, JSON)", hw.zip_files(files, name), file_name=f"{name}_fpga.zip",
                       mime="application/zip", type="primary", key="dl_zip")

    tabs = st.tabs(["Verilog (top.v)", "Pins (cmod_a7.xdc)", "apio.ini", "Netlist (blocks.cir)"])
    shown = [("top.v", "verilog", "What generar_verilog.py returned: the top (rtl/top_template.v), the "
                                  "module cadena with your diagram and your Verilog blocks."),
             ("cmod_a7.xdc", "tcl", "The team's pin table (rtl/cmod_a7.xdc)."),
             ("apio.ini", "ini", "For apio (lint, simulation): board, main module (top) and pin file. apio cannot "
                                  "build a design that reads the ADC (docs/xadc.md)."),
             ("blocks.cir", "text", "Block-level netlist in SPICE syntax, same wire names (s_<id>) as in "
                                    "the module cadena.")]
    for tab, (fname, lang, text) in zip(tabs, shown):
        with tab:
            st.caption(text)
            st.download_button(f"Download {fname}", files[fname], file_name=fname, key=f"dl_{fname}")
            st.code(files[fname], language=lang, line_numbers=lang == "verilog", height=420)

    st.subheader("2. Compile on this computer")
    ok, info = hw.toolchain_status()
    if not ok:
        st.caption(f"Not available: {info}. On a Mac: double-click instalar_apio.command in the ui folder "
                   "once (it installs everything), then restart the UI.")
        return
    st.caption(f"{info}. Written to ui/build_local/{name}/ and built there (10 to 60 s).")
    job = hw.JOBS.get(name)
    st.button("Compile", key="local_build", disabled=bool(job) and not job["done"],
              on_click=hw.start_build, args=(files, name, expected))
    _build_progress(name)
    _upload_section(name)


@st.fragment(run_every=1)
def _build_progress(name):
    job = hw.JOBS.get(name)
    if not job:
        return
    if not job["done"]:
        st.info(f"Build running... {time.time() - job['started']:.0f} s")
        st.code("\n".join(job["lines"][-25:]) or "starting...")
        return
    if not job.get("shown"):
        job["shown"] = True
        st.rerun(scope="app")
    res = job["result"] or {}
    if not res.get("ok"):
        st.error("The build failed. Its log:")
        st.code("\n".join(job["lines"]) or "(empty)")
        return
    fmax = ", ".join(f"{f} MHz" for f in res.get("fmax", {}).values())
    st.success(f".bit built in {res['seconds']} s (fingerprint 0x{job['build_id']:04X})."
               + (f" Timing: up to {fmax}; the board clock is 12 MHz." if fmax else ""))
    st.download_button("Download the .bit", Path(res["bit"]).read_bytes(), file_name=f"{name}.bit",
                       mime="application/octet-stream", key="dl_bit")
    with st.expander("Build log"):
        st.code("\n".join(job["lines"]))


# ------------------------------------------------------------------ load onto the board

@st.fragment(run_every=1)
def _upload_section(name):
    job = hw.JOBS.get(name)
    res = (job or {}).get("result") or {}
    if not (job and job["done"] and res.get("ok")):
        return
    st.markdown("**Load the .bit onto the board (USB cable to the CMOD-A7)**")
    target = st.radio("Where to", list(hw.TARGETS), format_func=hw.TARGETS.get, key="upload_target",
                      horizontal=False)
    cmd = hw.loader_command()
    st.code(" ".join((cmd or ["openFPGALoader"])[:1] + hw.loader_args("hardware.bit", target)), language="bash")
    if cmd is None:
        st.warning("openFPGALoader not found. It comes with apio's tools: double-click instalar_apio.command.")
        return
    up = hw.UPLOADS.get("job")
    busy = bool(up) and not up["done"]
    c1, c2 = st.columns(2)
    if c1.button("Detect board", key="detect_board", disabled=busy):
        st.session_state.board_detect = hw.detect_board()
    det = st.session_state.get("board_detect")
    if det:
        (st.success if det[0] else st.error)("CMOD-A7 found" if det[0] else "Board not found")
        st.code(det[1], language="text")
    c2.button("Upload to " + ("Flash" if target == "flash" else "FPGA (SRAM)"), type="primary",
              key="upload_bit", disabled=busy, on_click=hw.start_upload,
              args=(res["bit"], target, job["build_id"]))
    if not up:
        return
    where = "flash" if up["target"] == "flash" else "FPGA (SRAM)"
    if not up["done"]:
        st.info(f"Loading into {where}... {time.time() - up['started']:.0f} s"
                + (" (flash takes 30 to 60 s)" if up["target"] == "flash" else ""))
        st.code("\n".join(up["lines"][-15:]) or "starting openFPGALoader...")
        return
    if not up["ok"]:
        st.error(f"Loading into {where} failed. openFPGALoader says:")
        st.code("\n".join(up["lines"]) or "(empty)")
        return
    v = up.get("verify") or {}
    msg = f"Loaded into {where} in {up.get('seconds')} s."
    if v.get("ok"):
        st.success(f"{msg} UART {v['port']}: ID 0xA7A7, BUILD_ID 0x{v['build_id']:04X} = fingerprint. "
                   "The board runs this diagram.")
    elif "build_id" in v:
        st.warning(f"{msg} The FPGA answers (ID 0xA7A7) but BUILD_ID is 0x{v['build_id']:04X}, expected "
                   f"0x{up['build_id']:04X}: another design is running.")
    else:
        st.warning(f"{msg} Could not check it over the UART: {v.get('error')}")
    if up["target"] == "flash":
        st.caption("Flash: unplug and plug the USB cable again; the design has to start by itself.")
    with st.expander("openFPGALoader log"):
        st.code("\n".join(up["lines"]))


# ------------------------------------------------------------------ build and flash

def _build_and_flash(cfg, backend_cfg, expected):
    with st.status("Building and loading the FPGA...", expanded=True) as status:
        box = st.empty()
        lines = []

        def log(line):
            lines.append(str(line))
            box.code("\n".join(lines[-40:]))      # last 40 lines, live

        # The generator's own message first, exactly as it says it (also on the Pi, before Levi's build)
        _, gen_error = hw.generate(backend_cfg)
        if gen_error:
            status.update(label="The generator did not accept this diagram", state="error")
            st.code(gen_error, language="text")
            return

        backend.close_connections()               # the CMOD restarts its USB when it is loaded
        result = backend.construir_y_flashear(backend_cfg, log=log)
        if not result.get("ok"):
            status.update(label="Failed: see the message below", state="error")
            st.code(str(result.get("mensaje")), language="text")   # as build.py / the generator says it
            with st.expander("Full log"):
                st.code("\n".join(lines))
            return

        # 1) reopen the port  2) write ALL registers again  3) BUILD_ID == huella(config)
        if not backend.reopen():
            status.update(label="Loaded, but the FPGA does not answer on the UART (ID is not 0xA7A7). "
                                "Check the USB cable and press Synthesize & Flash again.", state="error")
            return
        log("UART port reopened: ID = 0xA7A7")
        rewritten = backend.rewrite_all(cfg)
        bad = [f"{n} (sent {v}, reads {b})" for n, v, b, good in rewritten if not good]
        log(f"Registers written again: {len(rewritten) - len(bad)} of {len(rewritten)} confirmed"
            + (f"; not confirmed: {', '.join(bad)}" if bad else ""))
        log("  " + ", ".join(f"{n}={v}" for n, v, _, _ in rewritten))

        loaded = backend.read("BUILD_ID")
        st.session_state.last_build = {"loaded": loaded, "expected": expected,
                                       "seconds": result.get("segundos"), "when": time.strftime("%H:%M:%S")}
        if loaded == expected and not bad:
            status.update(label=f"Done in {result.get('segundos')} s: the FPGA runs this diagram "
                                f"(BUILD_ID 0x{loaded:04X} = huella) and all registers are set again",
                          state="complete")
        elif loaded == expected:
            status.update(label=f"The FPGA runs this diagram (0x{loaded:04X}), but some registers were not "
                                "confirmed: see the log", state="error")
        else:
            status.update(label=f"Loaded, but BUILD_ID does not match: FPGA 0x{loaded:04X}, huella(config) "
                                f"0x{expected:04X}. Another design is on the board, or the generator wrote "
                                "a different build_id.", state="error")
