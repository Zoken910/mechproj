"""How each block looks and behaves in the editor.

The source of truth for block types, ports and default values is BLOCK_CATALOG in
config_export.py (the contract with the Verilog generator). The palette shows the generator's
names exactly (adc_in, control_pid, ...). This file only adds what the UI needs on top of it:
  label      -> what the block does, shown next to its name
  group      -> section of the palette (Sources, Processing, Outputs)
  node_type  -> connection points: "input" (only output dot), "default" (both), "output" (only input dot)
  color      -> background color of the block
  ranges     -> min / max / step for each numeric parameter
  choices    -> allowed values for a parameter shown as a dropdown
  help       -> one line shown under the parameters
"""

from config_export import BLOCK_CATALOG, COMBINE_OPS, GEN_SHAPES, Y_MIN_CHOICES, KP_MAX, KI_MAX, KD_MAX

SOURCE, PROCESS, OUTPUT = "#d6ecff", "#fff1c7", "#dcf5dc"

UI_BLOCKS = {
    # ---------------- sources
    "adc_in": {
        "label": "ADC input", "group": "Sources", "node_type": "input", "color": SOURCE,
        "ranges": {"canal": (0, 1, 1)},
        "help": "Analog input of the FPGA's own ADC: canal 0 = DIP 15, canal 1 = DIP 16. 0 to 3.3 V only "
                "(never negative): 0 V = 512, 3.3 V = 849.",
    },
    "spi_in": {
        "label": "Pi input (SPI)", "group": "Sources", "node_type": "input", "color": SOURCE,
        "ranges": {"canal": (0, 1, 1)},
        "help": "A value the Pi sends over SPI (canal 0 or 1). Move it from the Dashboard.",
    },
    "setpoint_reg": {
        "label": "Setpoint", "group": "Sources", "node_type": "input", "color": SOURCE,
        "ranges": {"value": (0, 1023, 1)},
        "help": "Register 0x04. 512 = 0 V. value is the start value; change it live in the Dashboard.",
    },
    "generador": {
        "label": "Signal generator", "group": "Sources", "node_type": "input", "color": SOURCE,
        "ranges": {"freq_hz": (0.7, 2000.0, 0.1), "amp": (0, 1023, 1), "offset": (0, 1023, 1)},
        "choices": {"forma": GEN_SHAPES},
        "help": "Registers 0x06-0x09: shape (4 = noise), frequency, amplitude (512 = full range), "
                "centre (512 = 0 V). Start values; change them live in the Dashboard.",
    },
    # ---------------- processing
    "filtro_media": {
        "label": "Moving average", "group": "Processing", "node_type": "default", "color": PROCESS,
        "ranges": {"log2n": (1, 6, 1)},
        "help": "Average of the last 2^log2n ADC samples (log2n 3 = 8 samples).",
    },
    "combinar": {
        "label": "Combine", "group": "Processing", "node_type": "default", "color": PROCESS,
        "ranges": {}, "choices": {"op": COMBINE_OPS},
        "help": "a + b (suma), a - b (resta) or a x b (producto). Pick which wire is a and b below.",
    },
    "control_pid": {
        "label": "PID controller", "group": "Processing", "node_type": "default", "color": "#ffe0d1",
        "ranges": {"kp": (0.0, KP_MAX, 0.05), "ki": (0.0, KI_MAX, 1.0), "kd": (0.0, KD_MAX, 0.001)},
        "choices": {"y_min": Y_MIN_CHOICES},
        "help": "Inputs setpoint and medida. kp, ki (1/s), kd (s) are start values of KP 0x05, "
                "KI 0x0C, KD 0x0D (change them live in the Dashboard). y_min: 0, or 512 if the "
                "motor driver does not accept negative voltages (fixed when building).",
    },
    "verilog_usuario": {
        "label": "Your Verilog", "group": "Processing", "node_type": "default", "color": "#eadcff",
        "ranges": {"p1": (0, 65535, 1), "p2": (0, 65535, 1)},
        "help": "Your own Verilog. Inputs a and b are optional (512 if empty). p1 / p2 are the start "
                "values of USR_P1 0x0A / USR_P2 0x0B.",
    },
    # ---------------- outputs
    "dac_out": {
        "label": "DAC output", "group": "Outputs", "node_type": "output", "color": OUTPUT,
        "ranges": {"canal": (1, 2, 1)},
        "help": "Output 1 or 2 through the PmodDA2.",
    },
    "sigma_delta_out": {
        "label": "Sigma-delta output", "group": "Outputs", "node_type": "output", "color": OUTPUT,
        "ranges": {"canal": (1, 2, 1)},
        "help": "Output 1 or 2 through an FPGA pin + low-pass filter (no DAC chip).",
    },
}

GROUPS = ("Sources", "Processing", "Outputs")

# Safety check: the UI and the contract must list the same blocks.
assert set(UI_BLOCKS) == set(BLOCK_CATALOG), "blocks.py and config_export.py are out of sync"


def default_params(block_type):
    """Fresh copy of the default parameters from the contract."""
    return dict(BLOCK_CATALOG[block_type]["params"])


def param_spec(block_type, name):
    """(min, max, step) for a numeric parameter, with types matching the default value."""
    lo, hi, step = UI_BLOCKS[block_type]["ranges"][name]
    if isinstance(BLOCK_CATALOG[block_type]["params"][name], int):
        return int(lo), int(hi), int(step)
    return float(lo), float(hi), float(step)
