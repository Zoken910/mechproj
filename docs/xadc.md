# El ADC integrado (XADC) en lugar del AD7606

Cambio del 22.12.2026: el módulo AD7606 no funciona, así que las entradas analógicas usan el ADC que ya trae
la FPGA de la CMOD A7. **Todavía falta probarlo en la placa** (ver "Prueba en la placa").

| | AD7606 (antes) | XADC (ahora) |
|---|---|---|
| Entradas | 8 | **2**: canal 0 = DIP 15, canal 1 = DIP 16 |
| Rango | ±5 V o ±10 V | **0 a 3.3 V**, nunca negativo |
| Resolución | 16 bits | 12 bits (0.8 mV); en la cadena, 338 pasos de 9.8 mV entre 0 y 3.3 V |
| Carga para lo que se conecta | 1 MΩ | **3.3 kΩ** |
| Muestras | 10 000/s | 10 000/s (cada una, promedio de 4) |
| Conexión | módulo en el Pmod JA | directo a los pines; el Pmod JA queda libre |

## Conectar

- Señal a **DIP 15** (canal 0) o **DIP 16** (canal 1), y el GND de la señal a **DIP 25**.
- **De 0 a 3.3 V.** Medir con el multímetro antes de conectar. Un voltaje negativo o de más de 3.3 V no se
  puede medir y puede dañar la FPGA.
- La CMOD divide la entrada con 2.32 kΩ y 1 kΩ, o sea que cada entrada carga con 3.3 kΩ. Lo que se conecte tiene
  que poder con eso: el PmodDA2 puede; un potenciómetro de 10 kΩ no (a la mitad da 0.94 V en vez de 1.65 V).
  Usar uno de 1 kΩ o un op-amp como seguidor.
- Una entrada sin conectar lee 0 V.

**Con el motor:** el sensor de velocidad no puede dar voltaje negativo. Con la etapa de salida de ±5 V, el
código 0 del DAC (salidas apagadas, o la CMOD recién encendida) son −5 V: el motor gira al revés y un tacogenerador
mandaría un voltaje negativo a DIP 15. Antes de conectar el motor: etapa de 0 a +5 V (con `y_min` = 512) o un
driver con enable, y además una protección contra voltaje negativo en DIP 15 (que la revise Persona 1). Si el sensor da más de 3.3 V a la velocidad máxima,
un divisor delante.

## Lo que no cambia

El bloque nuevo (`rtl/blocks/adc_xadc.v`) entrega lo mismo que el anterior, en la misma escala:

- Registros 0x10 a 0x17: 16 bits con signo, voltios = valor × 5 / 32768. 0 V = 0 y 3.3 V = 21 627. Los
  canales 2 a 7 son siempre 0.
- Cadena: 512 = 0 V y 849 = 3.3 V. Los setpoints alcanzables van de 512 a 849.
- La trama SPI, el JSON, las huellas de los diagramas y las ganancias del PID son las de antes.

Sí cambia: `adc_in` solo acepta `canal` 0 o 1. El generador y la UI rechazan los demás con un mensaje.

## Compilar

Una sola vez en cada laptop (Windows, Linux o Mac), desde la carpeta del repo:

```
python tools/instalar_openxc7.py
```

Baja unos 160 MB y ocupa 1.7 GB en `~/openxc7-toolchain`. yosys sale de OSS CAD Suite o de apio, como antes. Después
todo es igual: `python hacer_bit.py paso7`, `paso9` o `ejemplos/velocidad.json`, y el botón *Compile* de la UI.

**No compilar con `apio build` un diseño que use el ADC.** El openXC7 que trae apio (2026-11-27) no puede colocar el
XADC. Cuando apio se actualice podrá, pero el `.bit` saldría sin las entradas conectadas.

**En la Raspberry Pi** no hay paquete de openXC7 (linux-arm64). Lo práctico: compilar en la laptop y cargar en la Pi con
`openFPGALoader -b cmoda7_35t bits/<nombre>.bit`. Para que *Synthesize & Flash* funcione en la Pi hay que compilar openXC7
allí con [toolchain-installer](https://github.com/openXC7/toolchain-installer), versión del 07.12.2026 o más nueva
(tarda horas). `build.sh` ya está preparado para eso, pero no se ha probado en la Pi.

### Los 4 bits que faltan en la toolchain abierta

nextpnr configura el XADC, pero no conecta los pines a él: hay un bit por pin que la base de datos abierta no conoce.
Sin ellos el `.bit` se compila y se carga sin ningún error, y el XADC no mide lo que hay en DIP 15 y DIP 16.

Se encontraron en los dos `.bit` de la demo del XADC de Digilent para esta placa (Vivado 2018.2 y 2020.1): son los únicos
bits sin nombre de todo el archivo y hay justo uno en cada pin analógico. `pipeline/openxc7.py` los pone, apaga el
buffer digital de esos pines y revisa que queden iguales a los de Vivado. Si no coinciden, no hay `.bit`.

| Pin | Tile | Frame | Palabra, bit |
|---|---|---|---|
| DIP 15 (G3, G2) | RIOB33_X43Y97 | 0x15A6 y 0x15A7 | 97, 24 y 96, 7 |
| DIP 16 (H2, J2) | RIOB33_X43Y95 | 0x15A6 y 0x15A7 | 93, 24 y 92, 7 |

## Prueba en la placa

En este orden; si algo falla, parar ahí.

1. `openFPGALoader -b cmoda7_35t bits/paso7.bit`
2. `python3 pi/prueba_adc.py --veces 0` y comparar con el multímetro en el pin: DIP 15 a GND → 0 V; una pila AA → ~1.5 V;
   3.3 V de la Pi → 3.3 V. Lo mismo con DIP 16. Error normal: hasta ±3 %.
3. Cable de DAC1 a DIP 15: `python3 pi/prueba_dac.py --lazo` → `DAC OK`.
4. `bits/paso9.bit`, el mismo cable: `python3 pi/prueba_pid.py` → `PID OK`.
5. En la Pi: `python3 pi/prueba_spi.py` → `SPI OK`.

Si el paso 2 no coincide con el multímetro, cargar la demo de Digilent, hecha con Vivado (`XADCdemo.bit`, dentro del ZIP de
[Cmod-A7-35T-XADC v2020.1-1](https://github.com/Digilent/Cmod-A7-35T-XADC/releases/tag/v2020.1-1)): el LED RGB rojo brilla más
cuanto más voltaje hay en DIP 15. Si la demo responde y `paso7.bit` no, el problema está en nuestro `.bit`; si la demo
tampoco responde, está en el cable o en la placa.

No usar `openFPGALoader --read-xadc` con nuestro diseño cargado: no lee estos pines y deja el ADC detenido hasta volver a
cargar el `.bit`.

Probado hasta ahora: los 17 testbenches (con un modelo del XADC), la síntesis de todos los tops, la simulación de paso7
ya sintetizado, y que en los `.bit` los pines analógicos son iguales a los de Vivado y los demás iguales a los `.bit`
anteriores. Nada de eso reemplaza la prueba de arriba.

## Si hacen falta más entradas

En los pines DIP hay otros dos pares analógicos libres: DIP 12 (+) con DIP 14 (−) y DIP 22 (+) con DIP 21 (−). No tienen divisor en
la CMOD: su rango es de **0 a 1 V**. Habría que ampliar `adc_xadc.v`, el XDC y `pipeline/openxc7.py`.

## Volver al AD7606

`rtl/blocks/adc_ad7606.v`, su testbench y su modelo siguen en el repo, sin que ningún top los use. Las conexiones
anteriores del top y del XDC están en el commit `57d6d4a`.
