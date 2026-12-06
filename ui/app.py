"""Main entry point. Run with:  streamlit run app.py"""

import streamlit as st

import build_tab
import dashboard
import editor

st.set_page_config(page_title="RPi / FPGA Control", layout="wide")
st.title("Raspberry Pi / FPGA Signal Processing")

tab_editor, tab_build, tab_dashboard = st.tabs(["Block Editor", "Build & Flash", "Dashboard"])

with tab_editor:
    editor.render()
with tab_build:
    build_tab.render()
with tab_dashboard:
    dashboard.render()
