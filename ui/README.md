# ui/: la interfaz de Streamlit (Patricio)

Editor de bloques, Build & Flash y Dashboard. Se dibuja el diagrama y la UI lo exporta como el
JSON del generador (version 3). Lo pasa a `pipeline/generar_verilog.py` y, en la Pi, a
`pipeline/build.py`. Después escribe los registros por UART (`docs/registros.md`).

## Arrancar

- Mac: doble clic en `setup.command` (una vez) y luego en `run.command`.
- Pi o Linux: `cd ui && python3 -m venv .venv && . .venv/bin/activate && pip install -r requirements.txt && streamlit run app.py`

La UI busca el repo en la carpeta de arriba (`ui/..`). Para usar otra copia: `MECHPROJ=/ruta/al/repo`.
En la Pi usa `pipeline/fpga_io.py`, `fpga_stream.py` y `build.py` de Levi. Si no están (Mac),
usa `backend_stub.py`: es una FPGA simulada con el mismo mapa de registros. El Verilog sale del
generador de verdad.

## Contrato con el generador (Paso 10)

- **Bloques de la paleta (nombres exactos):** `adc_in`, `spi_in`, `setpoint_reg`, `generador`,
  `filtro_media`, `combinar`, `control_pid`, `verilog_usuario`, `dac_out`, `sigma_delta_out`.
- **JSON** (botón *Export generator JSON* o pestaña Build & Flash):
  `{"version": 3, "bloques": [{"id", "tipo", "canal"?, "params"?}], "conexiones": [{"de", "a": "bloque.entrada"}]}`.
  - `canal` solo lo llevan `adc_in` (0..1: DIP 15 y DIP 16, de 0 a 3.3 V), `spi_in` (0..1), `dac_out` y `sigma_delta_out` (1..2).
  - `params` solo lleva lo que usa el generador: `filtro_media {log2n}`,
    `combinar {op: suma|resta|producto}`, `control_pid {y_min: 0|512}`, `verilog_usuario {codigo}`.
  - Las entradas de un solo cable se llaman `x` (`"a": "mot.x"`). Las del PID son `setpoint` y
    `medida`, y las de `combinar` y `verilog_usuario` son `a` y `b`.
- **Reglas que revisa la UI** (las mismas que el generador):
  - ids únicos que empiezan con letra;
  - como mucho un `generador` y un `control_pid`;
  - al menos una salida, canal 1 o 2 sin repetir;
  - cada entrada conectada una sola vez, y todas las obligatorias conectadas;
  - sin ciclos.
- **`verilog_usuario`:** solo el cuerpo, con la cabecera fija
  `module usr_<id>(clk, a, b, p1, p2, y)`. `a`, `b` e `y` son de 10 bits (512 = 0 V) y `p1`, `p2`
  de 16 bits. `y` es `wire`, así que se asigna con `assign`.
- **Errores:** si el generador rechaza el diagrama, la UI muestra su mensaje tal cual (`ValueError`).
  Si el generador truena por otra cosa, muestra el traceback.

## Registros (docs/registros.md)

| Slider | Registro | Conversión |
|---|---|---|
| Kp | KP 0x05 | `round(kp * 256)` |
| Ki [1/s] | KI 0x0C | `round(ki * 65.536)` |
| Kd [s] | KD 0x0D | `round(kd * 256000)` |
| Generador | 0x06 forma (0 seno, 1 cuadrada, 2 triángulo, 3 sierra, 4 ruido), 0x07 Hz / 0.715, 0x08 amplitud, 0x09 centro | |
| p1 / p2 de `verilog_usuario` | USR_P1 0x0A / USR_P2 0x0B | directo |

Los valores de los bloques en el editor (kp, ki, kd, setpoint, generador, p1/p2) son valores de
arranque. Si se mueven en el Dashboard, gana lo del Dashboard.

## Synthesize & Flash

1. Llama al generador. Si da error, lo muestra tal cual y se detiene.
2. Cierra el puerto y llama a `construir_y_flashear(config)` de `pipeline/build.py`.
3. Vuelve a abrir el puerto hasta que ID (0x00) = 0xA7A7.
4. Escribe otra vez **todos** los registros de 0x01 a 0x0D y lee cada uno de vuelta. Al cargar el
   `.bit` vuelven a su valor de arranque y KI y KD quedan en 0.
5. Comprueba que BUILD_ID (0x1B) = `huella(config)` de `generar_verilog.py`. Si ese archivo no
   tiene `huella()`, usa la copia de la fórmula en `config_export.fingerprint`.

## Cargar el .bit en la placa (SRAM o Flash)

Lo pidió el profe en la revisión antes del 30.11. En Build & Flash, después de "Compile":

- **Where to:** *FPGA (SRAM)* (rápido, se borra al quitar la corriente) o *Flash* (más lento, se
  queda en la CMOD y arranca solo al conectarla).
- **Detect board:** `openFPGALoader -b cmoda7_35t --detect`. Tiene que aparecer un xc7a35t.
- **Upload:** `openFPGALoader -b cmoda7_35t hardware.bit` (SRAM) o con `-f` (Flash). Usa el
  openFPGALoader del PATH o el que trae apio (`~/.apio/packages/oss-cad-suite/bin`).
- Al terminar lee por UART ID (0x00 = 0xA7A7) y BUILD_ID (0x1B) y lo compara con la huella. En la
  Mac el UART de la CMOD es `/dev/cu.usbserial-XXXX1` (canal B del FTDI).

## Archivos

| Archivo | Qué hace |
|---|---|
| `app.py` | Las tres pestañas |
| `editor.py`, `blocks.py` | Editor de bloques y paleta |
| `config_export.py` | Contrato: catálogo, reglas, JSON versión 3, conversiones de registros, lectura de archivos viejos (schema 1.2) |
| `hw.py` | Carga `pipeline/generar_verilog.py`, `huella()`, archivos de hardware (top.v, XDC, apio.ini, netlist) y compilación con `pipeline/openxc7.py` (`docs/xadc.md`) |
| `build_tab.py`, `dashboard.py` | Pestañas Build & Flash y Dashboard |
| `backend.py`, `backend_stub.py` | UART y SPI con la FPGA (de verdad en la Pi, simulada en la Mac) |
| `examples/` | Diagramas de la UI. En `examples/para_generador/` están los mismos en el JSON del generador |
