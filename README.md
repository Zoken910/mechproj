# Mechatronisches Projekt: Raspberry Pi + FPGA

Una caja que lee señales analógicas (2 entradas de 0 a 3.3 V, con el ADC integrado de la FPGA), las procesa en tiempo real en una FPGA (CMOD-A7-35T) y saca
2 señales analógicas. La demo: regular la velocidad de un motor DC con un PID que corre en la FPGA.
La Raspberry Pi configura (UART) y observa (SPI); el lazo rápido no depende de ella.

## Carpetas

| Carpeta | Qué hay |
|---|---|
| `rtl/blocks/` | Los bloques de Verilog: `uart_parser` + `registros` (ajustes por UART), `adc_xadc` (el ADC; `adc_ad7606` queda de reserva), `dac_pmodda2`, `sigma_delta`, `spi_stream`, y los de la cadena: `control_pid`, `filtro_media`, `sig_gen` (signal), `combinar` (combine) |
| `rtl/top_template.v` | El top final; la cadena del usuario va en el módulo `cadena` (`rtl/cadena_template.v`) |
| `rtl/cmod_a7.xdc` | La tabla de pines final (congelada el 08.11, entradas analógicas cambiadas el 22.12; ver `docs/tabla_pines.md`) |
| `rtl/paso3`, `paso5`, `paso7`, `paso9` | Tops de prueba de cada paso para la placa |
| `sim/` | Testbenches (`tb_*.v`) y modelos de los chips y del motor DC |
| `pi/` | Pruebas en la placa desde la Pi (`prueba_uart.py`, `prueba_adc.py`, `prueba_dac.py`, `prueba_spi.py`, `prueba_pid.py`) |
| `tools/` | `correr_pruebas.py` (todas las simulaciones y síntesis), `generar_icestudio.py` (el diagrama de Icestudio), `instalar_openxc7.py` y `actualizar_oss_cad_suite.sh` / `.ps1` |
| `pipeline/` | `generar_verilog.py`: del JSON de la UI al top de Verilog (Paso 10); `openxc7.py`: del Verilog al `.bit`, con las entradas analógicas conectadas |
| `ejemplos/` | JSON de ejemplo: `velocidad.json` (la demo del PID), `escalones.json`, `usuario.json`, `todos_los_bloques.json` (el que exporta la UI, con los 10 bloques) |
| `icestudio/` | El diagrama para el profe (Paso 11): `sistema.ice` y un bloque por módulo en `bloques/`; se generan con `tools/generar_icestudio.py` |
| `docs/` | `registros.md` (mapa de registros), `tabla_pines.md`, `xadc.md` (el ADC integrado: conexión, compilar y probar), `paso9.md` (cambios de la reunión del 17.11) |
| `bits/` | Bitstreams de prueba compilados en la laptop para cargar en la Pi |

## Probar antes de subir

Con OSS CAD Suite en el PATH (instalar o actualizar: `tools/actualizar_oss_cad_suite.sh` o `.ps1`):

```
python tools/correr_pruebas.py --sintesis
```

Regla del equipo: solo se sube a `main` lo que pasa, y en el commit se dice qué prueba se corrió.
GitHub corre las mismas pruebas en cada push.

## Compilar y cargar

- Una vez en cada laptop: `python tools/instalar_openxc7.py` (el ADC integrado necesita un openXC7 más nuevo que el de apio)
- En la laptop: `python hacer_bit.py paso9` y en la Pi `openFPGALoader -b cmoda7_35t bits/paso9.bit`
- Un diagrama de la UI: `python hacer_bit.py ejemplos/velocidad.json` (deja `bits/velocidad.bit` y dice qué huella debe dar el registro 0x1B)
- En la Pi: `./build.sh rtl/top_template.v rtl/paso9/cadena_paso9.v rtl/blocks/*.v`, solo con openXC7 nuevo compilado allí (`docs/xadc.md`)
