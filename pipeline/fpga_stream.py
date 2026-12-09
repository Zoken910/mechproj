"""fpga_stream.py - fast data from the FPGA over SPI (Raspberry Pi), for the UI's Dashboard.

    stream = StreamSPI()                       # /dev/spidev0.0, mode 0, 1 MHz
    m = stream.leer_muestra()                  # one snapshot of the FPGA
    m = stream.leer_muestra(enviar=(v0, v1))   # ... and send two values to the spi_in blocks (0..1023)
    stream.cerrar()
leer_muestra() returns {"contador", "adc", "adc_v", "dac", "dac_v"}: the sample counter (+1 per ADC
reading, 10 000 per second), the 8 ADC words (16-bit signed) and in volts, the 2 DAC codes and in volts
(0..3.3 V, before the output filter). A frame whose word 0 is not 0xA5A5 raises IOError: the Dashboard
shows it and keeps going.
Frame (docs/registros.md, rtl/blocks/spi_stream.v): 12 words of 16 bits, word 0 first, MSB first:
0xA5A5, counter, ADC 0..7, DAC1, DAC2. In the same transfer the Pi sends 0x5A5A, value0, value1
(registers 0x1C and 0x1D).
Settings (environment variables): MECHPROJ_ADC_RANGE = 5 or 10 (the AD7606 RANGE pin, default 5),
MECHPROJ_SPI_HZ (default 1000000; the FPGA needs 1 MHz or less).
spidev is only imported when a StreamSPI is created, so this file also loads on a laptop. There the
Dashboard says that live data needs the Pi, and everything that goes over the UART still works.
"""
import os
import struct

SYNC = 0xA5A5


class StreamSPI:
    def __init__(self, bus=0, device=0, hz=None, rango=None):
        try:
            import spidev                  # pip install spidev (Raspberry Pi only)
        except ImportError:
            raise IOError("live SPI data needs the Raspberry Pi (spidev is not installed here); "
                          "the UART part of the UI still works") from None
        self.hz = int(hz or os.environ.get("MECHPROJ_SPI_HZ", 1_000_000))
        if self.hz > 1_000_000:
            raise IOError("SPI clock above 1 MHz: the FPGA needs 1 MHz or less (docs/tabla_pines.md)")
        self.rango = float(rango or os.environ.get("MECHPROJ_ADC_RANGE", 5.0))
        self.spi = spidev.SpiDev()
        try:
            self.spi.open(bus, device)
        except OSError as exc:
            raise IOError(f"cannot open /dev/spidev{bus}.{device} ({exc}): enable SPI with "
                          "sudo raspi-config -> Interface Options -> SPI, then reboot") from None
        self.spi.mode = 0                  # CPOL = 0, CPHA = 0, as spi_stream.v
        self.spi.max_speed_hz = self.hz

    def leer_muestra(self, enviar=None):
        tx = [0] * 24
        if enviar is not None:
            v0, v1 = (max(0, min(1023, int(v))) for v in enviar)
            tx[:6] = [0x5A, 0x5A, v0 >> 8, v0 & 0xFF, v1 >> 8, v1 & 0xFF]
        w = struct.unpack(">HH8h2H", bytes(self.spi.xfer2(tx)))
        if w[0] != SYNC:
            raise IOError(f"bad SPI frame: word 0 = 0x{w[0]:04X} instead of 0xA5A5 "
                          "(check MISO, CE0 and GND; SCLK 1 MHz or less)")
        adc, dac = list(w[2:10]), [w[10], w[11]]
        return {"contador": w[1], "adc": adc, "adc_v": [v * self.rango / 32768 for v in adc],
                "dac": dac, "dac_v": [c * 3.3 / 4095 for c in dac]}

    def cerrar(self):
        try:
            self.spi.close()
        except Exception:
            pass
