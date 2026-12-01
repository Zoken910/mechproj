{
  "version": "1.2",
  "package": {
    "name": "sistema",
    "version": "1.0",
    "description": "Sistema RPi + FPGA: rtl/top_template.v con la cadena de ejemplos/velocidad.json",
    "author": "Mechproj",
    "image": ""
  },
  "design": {
    "board": "alhambra-ii",
    "graph": {
      "blocks": [
        {
          "id": "1b6bec6c-5897-5138-8e0d-0a800193e104",
          "type": "basic.info",
          "data": {
            "info": "## Sistema RPi + FPGA (CMOD A7)\n\nConectado igual que **rtl/top_template.v**, con la cadena de **ejemplos/velocidad.json** (huella 0x1fe2). Lo genera `python tools/generar_icestudio.py`: si cambia un bloque, manda el .v de rtl/blocks/.\n\nLas entradas y salidas son virtuales (los pines de verdad estan en rtl/cmod_a7.xdc). La placa de Icestudio es la Alhambra II porque la CMOD A7 no esta en Icestudio: la FPGA se compila con build.sh o hacer_bit.py.",
            "readonly": true
          },
          "position": {
            "x": 0,
            "y": -384
          },
          "size": {
            "width": 1152,
            "height": 256
          }
        },
        {
          "id": "b74077c3-ada7-57ff-b9a7-1bb933d80827",
          "type": "basic.info",
          "data": {
            "info": "### Cadena (la arma la UI)\n\nAqui la de ejemplos/velocidad.json: canal 0 del ADC -> filtro_media -> control_pid -> salida 1; el filtro sale tambien por la salida 2 (osciloscopio). Los bloques de codigo chicos son los assign de top_template.v.",
            "readonly": true
          },
          "position": {
            "x": 1408,
            "y": 416
          },
          "size": {
            "width": 1216,
            "height": 192
          }
        },
        {
          "id": "36aeef56-db62-5a6b-9025-9f8aa127b5dc",
          "type": "basic.input",
          "data": {
            "name": "clk",
            "pins": [
              {
                "index": "0",
                "name": "NULL",
                "value": "NULL"
              }
            ],
            "virtual": true,
            "clock": false,
            "isParametric": false
          },
          "position": {
            "x": 0,
            "y": 0
          }
        },
        {
          "id": "5b47799e-25fa-54a4-8e1b-ff5071489d84",
          "type": "basic.input",
          "data": {
            "name": "uart_rx_pin",
            "pins": [
              {
                "index": "0",
                "name": "NULL",
                "value": "NULL"
              }
            ],
            "virtual": true,
            "clock": false,
            "isParametric": false
          },
          "position": {
            "x": 0,
            "y": 192
          }
        },
        {
          "id": "332e9fd3-8b8d-538c-8925-a99c6d6fb4cd",
          "type": "basic.input",
          "data": {
            "name": "adc_douta",
            "pins": [
              {
                "index": "0",
                "name": "NULL",
                "value": "NULL"
              }
            ],
            "virtual": true,
            "clock": false,
            "isParametric": false
          },
          "position": {
            "x": 0,
            "y": 704
          }
        },
        {
          "id": "590865c8-f5a6-5ded-aaff-12c2853d8b14",
          "type": "basic.input",
          "data": {
            "name": "adc_doutb",
            "pins": [
              {
                "index": "0",
                "name": "NULL",
                "value": "NULL"
              }
            ],
            "virtual": true,
            "clock": false,
            "isParametric": false
          },
          "position": {
            "x": 0,
            "y": 768
          }
        },
        {
          "id": "5e89e840-a68c-5c7f-8f29-4a283759fa86",
          "type": "basic.input",
          "data": {
            "name": "adc_busy",
            "pins": [
              {
                "index": "0",
                "name": "NULL",
                "value": "NULL"
              }
            ],
            "virtual": true,
            "clock": false,
            "isParametric": false
          },
          "position": {
            "x": 0,
            "y": 832
          }
        },
        {
          "id": "55f70d8d-907a-5407-9251-5157ae063904",
          "type": "basic.input",
          "data": {
            "name": "pi_sck",
            "pins": [
              {
                "index": "0",
                "name": "NULL",
                "value": "NULL"
              }
            ],
            "virtual": true,
            "clock": false,
            "isParametric": false
          },
          "position": {
            "x": 0,
            "y": 1472
          }
        },
        {
          "id": "0d29ebe2-b08d-525f-82ef-109970a032aa",
          "type": "basic.input",
          "data": {
            "name": "pi_cs_n",
            "pins": [
              {
                "index": "0",
                "name": "NULL",
                "value": "NULL"
              }
            ],
            "virtual": true,
            "clock": false,
            "isParametric": false
          },
          "position": {
            "x": 0,
            "y": 1536
          }
        },
        {
          "id": "1934c1ab-de12-53aa-942c-994746f0f47c",
          "type": "basic.input",
          "data": {
            "name": "pi_mosi",
            "pins": [
              {
                "index": "0",
                "name": "NULL",
                "value": "NULL"
              }
            ],
            "virtual": true,
            "clock": false,
            "isParametric": false
          },
          "position": {
            "x": 0,
            "y": 1600
          }
        },
        {
          "id": "6b5481b5-2eec-5080-9417-ce2f2ca3514b",
          "type": "basic.output",
          "data": {
            "name": "uart_tx_pin",
            "pins": [
              {
                "index": "0",
                "name": "NULL",
                "value": "NULL"
              }
            ],
            "virtual": true
          },
          "position": {
            "x": 832,
            "y": 448
          }
        },
        {
          "id": "18db6c89-f13e-539c-8df4-9f3d1a3fb0c3",
          "type": "basic.output",
          "data": {
            "name": "adc_convst",
            "pins": [
              {
                "index": "0",
                "name": "NULL",
                "value": "NULL"
              }
            ],
            "virtual": true
          },
          "position": {
            "x": 608,
            "y": 672
          }
        },
        {
          "id": "f104d9d8-5157-5f94-8d25-ffc0feeb379a",
          "type": "basic.output",
          "data": {
            "name": "adc_reset",
            "pins": [
              {
                "index": "0",
                "name": "NULL",
                "value": "NULL"
              }
            ],
            "virtual": true
          },
          "position": {
            "x": 608,
            "y": 736
          }
        },
        {
          "id": "530760df-6f07-54fd-a3c4-5833bfaeb02a",
          "type": "basic.output",
          "data": {
            "name": "adc_cs_n",
            "pins": [
              {
                "index": "0",
                "name": "NULL",
                "value": "NULL"
              }
            ],
            "virtual": true
          },
          "position": {
            "x": 608,
            "y": 800
          }
        },
        {
          "id": "9696df98-533e-5a3b-bc61-8bef4ac2d32c",
          "type": "basic.output",
          "data": {
            "name": "adc_sclk",
            "pins": [
              {
                "index": "0",
                "name": "NULL",
                "value": "NULL"
              }
            ],
            "virtual": true
          },
          "position": {
            "x": 608,
            "y": 864
          }
        },
        {
          "id": "d7b734d8-6245-540a-a7cb-3a5dd803e09a",
          "type": "basic.output",
          "data": {
            "name": "dac_sync_n",
            "pins": [
              {
                "index": "0",
                "name": "NULL",
                "value": "NULL"
              }
            ],
            "virtual": true
          },
          "position": {
            "x": 3904,
            "y": 448
          }
        },
        {
          "id": "9467c393-7cf1-514b-b3aa-569a8f7061e6",
          "type": "basic.output",
          "data": {
            "name": "dac_sclk",
            "pins": [
              {
                "index": "0",
                "name": "NULL",
                "value": "NULL"
              }
            ],
            "virtual": true
          },
          "position": {
            "x": 3904,
            "y": 512
          }
        },
        {
          "id": "d095879f-3028-584f-9c7e-299e9021aa7e",
          "type": "basic.output",
          "data": {
            "name": "dac_dina",
            "pins": [
              {
                "index": "0",
                "name": "NULL",
                "value": "NULL"
              }
            ],
            "virtual": true
          },
          "position": {
            "x": 3904,
            "y": 576
          }
        },
        {
          "id": "9d01d36a-dbd9-53f4-9f14-210ba180041e",
          "type": "basic.output",
          "data": {
            "name": "dac_dinb",
            "pins": [
              {
                "index": "0",
                "name": "NULL",
                "value": "NULL"
              }
            ],
            "virtual": true
          },
          "position": {
            "x": 3904,
            "y": 640
          }
        },
        {
          "id": "856f123c-cf87-58dc-98fa-5a4706f44d00",
          "type": "basic.output",
          "data": {
            "name": "sd_out0",
            "pins": [
              {
                "index": "0",
                "name": "NULL",
                "value": "NULL"
              }
            ],
            "virtual": true
          },
          "position": {
            "x": 3904,
            "y": 736
          }
        },
        {
          "id": "a325454b-202c-5482-aede-21cf93fe9a50",
          "type": "basic.output",
          "data": {
            "name": "sd_out1",
            "pins": [
              {
                "index": "0",
                "name": "NULL",
                "value": "NULL"
              }
            ],
            "virtual": true
          },
          "position": {
            "x": 3904,
            "y": 864
          }
        },
        {
          "id": "169e1a28-8582-54e2-a2e5-8ce1f0390d30",
          "type": "basic.output",
          "data": {
            "name": "pi_miso",
            "pins": [
              {
                "index": "0",
                "name": "NULL",
                "value": "NULL"
              }
            ],
            "virtual": true
          },
          "position": {
            "x": 3904,
            "y": 1248
          }
        },
        {
          "id": "eebdb78a-1389-5aa1-a636-2491b713d08d",
          "type": "basic.output",
          "data": {
            "name": "led0",
            "pins": [
              {
                "index": "0",
                "name": "NULL",
                "value": "NULL"
              }
            ],
            "virtual": true
          },
          "position": {
            "x": 1920,
            "y": 0
          }
        },
        {
          "id": "22a50989-0e4b-58c8-aced-3319afa9ad1f",
          "type": "basic.output",
          "data": {
            "name": "led1",
            "pins": [
              {
                "index": "0",
                "name": "NULL",
                "value": "NULL"
              }
            ],
            "virtual": true
          },
          "position": {
            "x": 1920,
            "y": 64
          }
        },
        {
          "id": "424a55cd-73ea-5d59-b4c8-b5644b63c7b8",
          "type": "d15876cd357bd54423598bdb2105ab0d7f9ab9fe",
          "position": {
            "x": 256,
            "y": 160
          },
          "size": {
            "width": 192,
            "height": 96
          }
        },
        {
          "id": "b5f4d8f6-2918-5dbe-8d33-f66a8965994d",
          "type": "4c4623ba87ba206f66f459ccf5e315734e64f561",
          "position": {
            "x": 256,
            "y": 640
          },
          "size": {
            "width": 192,
            "height": 224
          }
        },
        {
          "id": "2a096edd-4bfb-5564-998d-f41fdbb6b22d",
          "type": "d5f79ba8ce63a5ebb16dd46631aa5b047610e8b0",
          "position": {
            "x": 576,
            "y": 96
          },
          "size": {
            "width": 192,
            "height": 192
          }
        },
        {
          "id": "a94f8e76-3b0a-5bd2-aef3-39dbb88e36b7",
          "type": "d1466e4912a3dca4ab34b9488e237958461afc16",
          "position": {
            "x": 576,
            "y": 416
          },
          "size": {
            "width": 192,
            "height": 128
          }
        },
        {
          "id": "2fdec442-5721-5bfb-8ef4-072636fd1bf3",
          "type": "6b1fd04ab9d531f2f8a71dbd53936466fbe1d5dc",
          "position": {
            "x": 1024,
            "y": 64
          },
          "size": {
            "width": 192,
            "height": 480
          }
        },
        {
          "id": "b64f0522-8fd0-55e3-951c-4e0123ddf3f1",
          "type": "8086afc6412e06174774fc50ab9551c0ef8ff3ca",
          "position": {
            "x": 2112,
            "y": 704
          },
          "size": {
            "width": 192,
            "height": 128
          }
        },
        {
          "id": "12d0b829-b9cd-58bb-b65b-febe41061400",
          "type": "f279dc44c634a1c115900c39ed353ba28a5bb457",
          "position": {
            "x": 2432,
            "y": 512
          },
          "size": {
            "width": 192,
            "height": 288
          }
        },
        {
          "id": "78854ffc-48f6-56f2-ac88-815fa4a2ec14",
          "type": "8398259afe0f1acd53ee55a678f374e0acc72e69",
          "position": {
            "x": 3520,
            "y": 448
          },
          "size": {
            "width": 192,
            "height": 160
          }
        },
        {
          "id": "7de56be7-a9fb-58f2-b36a-d806c43b43a3",
          "type": "b6f8a0da0b9735b5b7b8a0a96bf26003dece2ddb",
          "position": {
            "x": 3520,
            "y": 704
          },
          "size": {
            "width": 192,
            "height": 96
          }
        },
        {
          "id": "556d4240-3163-5051-907a-c4e4dffd159b",
          "type": "b6f8a0da0b9735b5b7b8a0a96bf26003dece2ddb",
          "position": {
            "x": 3520,
            "y": 832
          },
          "size": {
            "width": 192,
            "height": 96
          }
        },
        {
          "id": "fea7d554-7362-5155-b5fe-865fbed694f1",
          "type": "11e523fb043309068dc545c1852bb264faa02f15",
          "position": {
            "x": 3520,
            "y": 1216
          },
          "size": {
            "width": 192,
            "height": 192
          }
        },
        {
          "id": "23738f1d-48cb-51c9-ba48-c24596c21733",
          "type": "basic.code",
          "data": {
            "ports": {
              "in": [
                {
                  "name": "control",
                  "range": "[15:0]",
                  "size": 16
                }
              ],
              "out": [
                {
                  "name": "led0"
                },
                {
                  "name": "led1"
                }
              ]
            },
            "params": [],
            "code": "// LEDs de la placa (top_template.v)\nassign led0 = control[0];   // salidas encendidas\nassign led1 = control[1];   // lazo cerrado"
          },
          "position": {
            "x": 1408,
            "y": 0
          },
          "size": {
            "width": 448,
            "height": 128
          }
        },
        {
          "id": "53b1a6e0-f1e6-52e5-aca4-c3a8db0927e7",
          "type": "basic.code",
          "data": {
            "ports": {
              "in": [
                {
                  "name": "adc",
                  "range": "[127:0]",
                  "size": 128
                },
                {
                  "name": "setpoint",
                  "range": "[15:0]",
                  "size": 16
                },
                {
                  "name": "control",
                  "range": "[15:0]",
                  "size": 16
                }
              ],
              "out": [
                {
                  "name": "adc_ch0",
                  "range": "[9:0]",
                  "size": 10
                },
                {
                  "name": "reg_setpoint",
                  "range": "[9:0]",
                  "size": 10
                },
                {
                  "name": "enable"
                }
              ]
            },
            "params": [],
            "code": "// lo que la cadena toma del top (el modulo cadena de top_template.v)\nassign adc_ch0      = adc[15:6] ^ 10'h200;      // canal 0: 16 bits con signo -> 10 bits, 512 = 0 V\nassign reg_setpoint = setpoint[9:0];            // registro 0x04 (slider de la UI)\nassign enable       = control[0] & control[1];  // PID activo: salidas on y lazo cerrado"
          },
          "position": {
            "x": 1408,
            "y": 640
          },
          "size": {
            "width": 640,
            "height": 160
          }
        },
        {
          "id": "813129f0-bb78-5552-ace1-9f6b6f117c6f",
          "type": "basic.code",
          "data": {
            "ports": {
              "in": [],
              "out": [
                {
                  "name": "sd_sel",
                  "range": "[1:0]",
                  "size": 2
                },
                {
                  "name": "build_id",
                  "range": "[15:0]",
                  "size": 16
                }
              ]
            },
            "params": [],
            "code": "// lo demas que da la cadena generada desde ejemplos/velocidad.json\nassign sd_sel   = 2'b00;      // las dos salidas por el PmodDA2 (1 = por sigma-delta)\nassign build_id = 16'h1fe2;   // huella del diagrama (registro 0x1B)"
          },
          "position": {
            "x": 1408,
            "y": 896
          },
          "size": {
            "width": 640,
            "height": 128
          }
        },
        {
          "id": "e6a314f0-c19e-5870-acd1-f448257dedb8",
          "type": "basic.code",
          "data": {
            "ports": {
              "in": [
                {
                  "name": "control",
                  "range": "[15:0]",
                  "size": 16
                },
                {
                  "name": "dac1_lazo",
                  "range": "[9:0]",
                  "size": 10
                },
                {
                  "name": "dac2_lazo",
                  "range": "[9:0]",
                  "size": 10
                },
                {
                  "name": "dac1_manual",
                  "range": "[15:0]",
                  "size": 16
                },
                {
                  "name": "dac2_manual",
                  "range": "[15:0]",
                  "size": 16
                },
                {
                  "name": "sd_sel",
                  "range": "[1:0]",
                  "size": 2
                }
              ],
              "out": [
                {
                  "name": "dac1_final",
                  "range": "[11:0]",
                  "size": 12
                },
                {
                  "name": "dac2_final",
                  "range": "[11:0]",
                  "size": 12
                },
                {
                  "name": "valor_a",
                  "range": "[11:0]",
                  "size": 12
                },
                {
                  "name": "valor_b",
                  "range": "[11:0]",
                  "size": 12
                },
                {
                  "name": "sd_x1",
                  "range": "[11:0]",
                  "size": 12
                },
                {
                  "name": "sd_x2",
                  "range": "[11:0]",
                  "size": 12
                }
              ]
            },
            "params": [],
            "code": "// salidas (top_template.v): apagadas (CONTROL bit 0 = 0), lazo cerrado (bit 1 = 1) o manual\nassign dac1_final = !control[0] ? 12'd0 : (control[1] ? {dac1_lazo, 2'b00} : dac1_manual[11:0]);\nassign dac2_final = !control[0] ? 12'd0 : (control[1] ? {dac2_lazo, 2'b00} : dac2_manual[11:0]);\n// cada salida va por el PmodDA2 o por sigma-delta, nunca por los dos\nassign valor_a = sd_sel[0] ? 12'd0 : dac1_final;\nassign valor_b = sd_sel[1] ? 12'd0 : dac2_final;\nassign sd_x1   = sd_sel[0] ? dac1_final : 12'd0;\nassign sd_x2   = sd_sel[1] ? dac2_final : 12'd0;"
          },
          "position": {
            "x": 2752,
            "y": 512
          },
          "size": {
            "width": 704,
            "height": 256
          }
        },
        {
          "id": "161214e3-d555-5673-bca8-f04db468856c",
          "type": "basic.code",
          "data": {
            "ports": {
              "in": [
                {
                  "name": "clk"
                },
                {
                  "name": "adc_nueva"
                }
              ],
              "out": [
                {
                  "name": "contador",
                  "range": "[15:0]",
                  "size": 16
                }
              ]
            },
            "params": [],
            "code": "// contador de muestras del ADC: la palabra 1 de la trama SPI\nreg [15:0] contador_q = 0;\nalways @(posedge clk)\n  if (adc_nueva) contador_q <= contador_q + 1;\nassign contador = contador_q;"
          },
          "position": {
            "x": 256,
            "y": 1056
          },
          "size": {
            "width": 512,
            "height": 160
          }
        },
        {
          "id": "609328ea-eb27-5f17-8cee-08f37f779b14",
          "type": "basic.code",
          "data": {
            "ports": {
              "in": [
                {
                  "name": "dac2_final",
                  "range": "[11:0]",
                  "size": 12
                },
                {
                  "name": "dac1_final",
                  "range": "[11:0]",
                  "size": 12
                },
                {
                  "name": "adc",
                  "range": "[127:0]",
                  "size": 128
                },
                {
                  "name": "contador",
                  "range": "[15:0]",
                  "size": 16
                }
              ],
              "out": [
                {
                  "name": "datos",
                  "range": "[191:0]",
                  "size": 192
                }
              ]
            },
            "params": [],
            "code": "// lo que lee la Pi por SPI: 12 palabras, la 0 primero (A5A5, contador, ADC 0..7, DAC1, DAC2)\nassign datos = {4'd0, dac2_final, 4'd0, dac1_final, adc, contador, 16'hA5A5};"
          },
          "position": {
            "x": 2752,
            "y": 1216
          },
          "size": {
            "width": 704,
            "height": 160
          }
        }
      ],
      "wires": [
        {
          "source": {
            "block": "36aeef56-db62-5a6b-9025-9f8aa127b5dc",
            "port": "out"
          },
          "target": {
            "block": "424a55cd-73ea-5d59-b4c8-b5644b63c7b8",
            "port": "18f27935-0761-5598-b1dd-3ce449622ce0"
          }
        },
        {
          "source": {
            "block": "36aeef56-db62-5a6b-9025-9f8aa127b5dc",
            "port": "out"
          },
          "target": {
            "block": "a94f8e76-3b0a-5bd2-aef3-39dbb88e36b7",
            "port": "662bc6c8-06f7-5b19-9eb5-144593f2187a"
          }
        },
        {
          "source": {
            "block": "36aeef56-db62-5a6b-9025-9f8aa127b5dc",
            "port": "out"
          },
          "target": {
            "block": "2a096edd-4bfb-5564-998d-f41fdbb6b22d",
            "port": "d4f2f3eb-d02f-5b52-b0ef-6bf39146fe63"
          }
        },
        {
          "source": {
            "block": "36aeef56-db62-5a6b-9025-9f8aa127b5dc",
            "port": "out"
          },
          "target": {
            "block": "2fdec442-5721-5bfb-8ef4-072636fd1bf3",
            "port": "179c4d20-dbf4-5dda-9401-41e63d71aec8"
          }
        },
        {
          "source": {
            "block": "36aeef56-db62-5a6b-9025-9f8aa127b5dc",
            "port": "out"
          },
          "target": {
            "block": "b5f4d8f6-2918-5dbe-8d33-f66a8965994d",
            "port": "566b0569-97f8-506a-89ef-2cf3012670a2"
          }
        },
        {
          "source": {
            "block": "36aeef56-db62-5a6b-9025-9f8aa127b5dc",
            "port": "out"
          },
          "target": {
            "block": "b64f0522-8fd0-55e3-951c-4e0123ddf3f1",
            "port": "1843b726-e909-5c3e-a45a-42567f96c0ea"
          }
        },
        {
          "source": {
            "block": "36aeef56-db62-5a6b-9025-9f8aa127b5dc",
            "port": "out"
          },
          "target": {
            "block": "12d0b829-b9cd-58bb-b65b-febe41061400",
            "port": "baed9a2a-cb3a-52c1-8a7c-93634d8b9c68"
          }
        },
        {
          "source": {
            "block": "36aeef56-db62-5a6b-9025-9f8aa127b5dc",
            "port": "out"
          },
          "target": {
            "block": "78854ffc-48f6-56f2-ac88-815fa4a2ec14",
            "port": "838a4472-d19c-5f75-bfe8-27ac249b7945"
          }
        },
        {
          "source": {
            "block": "36aeef56-db62-5a6b-9025-9f8aa127b5dc",
            "port": "out"
          },
          "target": {
            "block": "7de56be7-a9fb-58f2-b36a-d806c43b43a3",
            "port": "a041af36-0cea-595b-98ca-99f5058aaf70"
          }
        },
        {
          "source": {
            "block": "36aeef56-db62-5a6b-9025-9f8aa127b5dc",
            "port": "out"
          },
          "target": {
            "block": "556d4240-3163-5051-907a-c4e4dffd159b",
            "port": "a041af36-0cea-595b-98ca-99f5058aaf70"
          }
        },
        {
          "source": {
            "block": "36aeef56-db62-5a6b-9025-9f8aa127b5dc",
            "port": "out"
          },
          "target": {
            "block": "fea7d554-7362-5155-b5fe-865fbed694f1",
            "port": "a73a4ffd-494c-53c1-af85-18f36b7b387a"
          }
        },
        {
          "source": {
            "block": "36aeef56-db62-5a6b-9025-9f8aa127b5dc",
            "port": "out"
          },
          "target": {
            "block": "161214e3-d555-5673-bca8-f04db468856c",
            "port": "clk"
          }
        },
        {
          "source": {
            "block": "5b47799e-25fa-54a4-8e1b-ff5071489d84",
            "port": "out"
          },
          "target": {
            "block": "424a55cd-73ea-5d59-b4c8-b5644b63c7b8",
            "port": "3d9010d7-9dd7-510a-bf25-7e7b840cb438"
          }
        },
        {
          "source": {
            "block": "424a55cd-73ea-5d59-b4c8-b5644b63c7b8",
            "port": "51240fc0-0675-53ba-a51d-ebd8c37004ae"
          },
          "target": {
            "block": "2a096edd-4bfb-5564-998d-f41fdbb6b22d",
            "port": "e4013592-b060-5efb-8ad8-e0938108030b"
          },
          "size": 8
        },
        {
          "source": {
            "block": "424a55cd-73ea-5d59-b4c8-b5644b63c7b8",
            "port": "33e39852-08c7-59b6-8adc-c2d14f2bd778"
          },
          "target": {
            "block": "2a096edd-4bfb-5564-998d-f41fdbb6b22d",
            "port": "308999f7-d1ae-5903-8b70-50f30a761be5"
          }
        },
        {
          "source": {
            "block": "2a096edd-4bfb-5564-998d-f41fdbb6b22d",
            "port": "92e3890c-060e-5a7c-b026-8b87a35ec305"
          },
          "target": {
            "block": "a94f8e76-3b0a-5bd2-aef3-39dbb88e36b7",
            "port": "77ec2c21-8e16-51d1-ae02-4669240d6560"
          },
          "size": 8
        },
        {
          "source": {
            "block": "2a096edd-4bfb-5564-998d-f41fdbb6b22d",
            "port": "3455b6e2-68e7-55fa-bc31-20e8d61ced51"
          },
          "target": {
            "block": "a94f8e76-3b0a-5bd2-aef3-39dbb88e36b7",
            "port": "70f9fa76-4fe9-50e0-bcad-93d226796c9c"
          }
        },
        {
          "source": {
            "block": "a94f8e76-3b0a-5bd2-aef3-39dbb88e36b7",
            "port": "4204a21f-6209-5b09-b8ec-fb8c1cb5e4df"
          },
          "target": {
            "block": "2a096edd-4bfb-5564-998d-f41fdbb6b22d",
            "port": "f7de3c1b-5272-5a39-9453-00fa6d8f5c38"
          }
        },
        {
          "source": {
            "block": "a94f8e76-3b0a-5bd2-aef3-39dbb88e36b7",
            "port": "2f5880ea-71e6-5a3a-bf8a-8c30988052ab"
          },
          "target": {
            "block": "6b5481b5-2eec-5080-9417-ce2f2ca3514b",
            "port": "in"
          }
        },
        {
          "source": {
            "block": "2a096edd-4bfb-5564-998d-f41fdbb6b22d",
            "port": "618ce76a-5630-5813-97c6-728205e86d15"
          },
          "target": {
            "block": "2fdec442-5721-5bfb-8ef4-072636fd1bf3",
            "port": "fc27ae59-e47d-5582-8a8e-d59f0be551bb"
          }
        },
        {
          "source": {
            "block": "2a096edd-4bfb-5564-998d-f41fdbb6b22d",
            "port": "61e814df-e68e-53cf-8d0a-8db375771bb9"
          },
          "target": {
            "block": "2fdec442-5721-5bfb-8ef4-072636fd1bf3",
            "port": "b859e57f-2986-5590-aea6-2048da05c4ef"
          },
          "size": 8
        },
        {
          "source": {
            "block": "2a096edd-4bfb-5564-998d-f41fdbb6b22d",
            "port": "5dcf0bb2-3dee-5f74-9899-f7e1a5e70a1f"
          },
          "target": {
            "block": "2fdec442-5721-5bfb-8ef4-072636fd1bf3",
            "port": "66e16983-3453-503c-913d-fccccf55669b"
          },
          "size": 16
        },
        {
          "source": {
            "block": "2fdec442-5721-5bfb-8ef4-072636fd1bf3",
            "port": "b20ffad0-568b-5da1-92d0-ec4b90038cdb"
          },
          "target": {
            "block": "2a096edd-4bfb-5564-998d-f41fdbb6b22d",
            "port": "9f5fe997-bcbe-5116-99ae-a4cccc94ce6d"
          },
          "size": 16
        },
        {
          "source": {
            "block": "332e9fd3-8b8d-538c-8925-a99c6d6fb4cd",
            "port": "out"
          },
          "target": {
            "block": "b5f4d8f6-2918-5dbe-8d33-f66a8965994d",
            "port": "308b2243-069e-53ff-b70f-d5ac3727c333"
          }
        },
        {
          "source": {
            "block": "590865c8-f5a6-5ded-aaff-12c2853d8b14",
            "port": "out"
          },
          "target": {
            "block": "b5f4d8f6-2918-5dbe-8d33-f66a8965994d",
            "port": "1d882212-d025-562f-8c36-c29030a6c48f"
          }
        },
        {
          "source": {
            "block": "5e89e840-a68c-5c7f-8f29-4a283759fa86",
            "port": "out"
          },
          "target": {
            "block": "b5f4d8f6-2918-5dbe-8d33-f66a8965994d",
            "port": "90518446-fcc3-5d95-9fa9-199e01d52ecf"
          }
        },
        {
          "source": {
            "block": "b5f4d8f6-2918-5dbe-8d33-f66a8965994d",
            "port": "68f8fff5-6dec-5260-8aa6-be382822264b"
          },
          "target": {
            "block": "18db6c89-f13e-539c-8df4-9f3d1a3fb0c3",
            "port": "in"
          }
        },
        {
          "source": {
            "block": "b5f4d8f6-2918-5dbe-8d33-f66a8965994d",
            "port": "ddee05a2-6998-5a3c-acc6-18827186f467"
          },
          "target": {
            "block": "f104d9d8-5157-5f94-8d25-ffc0feeb379a",
            "port": "in"
          }
        },
        {
          "source": {
            "block": "b5f4d8f6-2918-5dbe-8d33-f66a8965994d",
            "port": "11331cff-8fd0-5e60-9b05-42847d84fbb5"
          },
          "target": {
            "block": "530760df-6f07-54fd-a3c4-5833bfaeb02a",
            "port": "in"
          }
        },
        {
          "source": {
            "block": "b5f4d8f6-2918-5dbe-8d33-f66a8965994d",
            "port": "ff46de12-f03f-54c2-8b6c-6f2742186af4"
          },
          "target": {
            "block": "9696df98-533e-5a3b-bc61-8bef4ac2d32c",
            "port": "in"
          }
        },
        {
          "source": {
            "block": "b5f4d8f6-2918-5dbe-8d33-f66a8965994d",
            "port": "c76af250-7f1f-52f6-9010-2e91088ee580"
          },
          "target": {
            "block": "2fdec442-5721-5bfb-8ef4-072636fd1bf3",
            "port": "5586c3ea-369b-5899-870b-d93b45e37202"
          },
          "size": 128
        },
        {
          "source": {
            "block": "b5f4d8f6-2918-5dbe-8d33-f66a8965994d",
            "port": "c76af250-7f1f-52f6-9010-2e91088ee580"
          },
          "target": {
            "block": "53b1a6e0-f1e6-52e5-aca4-c3a8db0927e7",
            "port": "adc"
          },
          "size": 128
        },
        {
          "source": {
            "block": "b5f4d8f6-2918-5dbe-8d33-f66a8965994d",
            "port": "c76af250-7f1f-52f6-9010-2e91088ee580"
          },
          "target": {
            "block": "609328ea-eb27-5f17-8cee-08f37f779b14",
            "port": "adc"
          },
          "size": 128
        },
        {
          "source": {
            "block": "b5f4d8f6-2918-5dbe-8d33-f66a8965994d",
            "port": "c59cb9c3-421a-507d-89f8-1b531af0ed48"
          },
          "target": {
            "block": "b64f0522-8fd0-55e3-951c-4e0123ddf3f1",
            "port": "9bc0f16e-95a9-58f8-b261-ff8f65009262"
          }
        },
        {
          "source": {
            "block": "b5f4d8f6-2918-5dbe-8d33-f66a8965994d",
            "port": "c59cb9c3-421a-507d-89f8-1b531af0ed48"
          },
          "target": {
            "block": "12d0b829-b9cd-58bb-b65b-febe41061400",
            "port": "ada2d0c0-4875-5384-95cd-214bc0a87094"
          }
        },
        {
          "source": {
            "block": "b5f4d8f6-2918-5dbe-8d33-f66a8965994d",
            "port": "c59cb9c3-421a-507d-89f8-1b531af0ed48"
          },
          "target": {
            "block": "161214e3-d555-5673-bca8-f04db468856c",
            "port": "adc_nueva"
          }
        },
        {
          "source": {
            "block": "2fdec442-5721-5bfb-8ef4-072636fd1bf3",
            "port": "cc14549a-ac76-50a6-82c8-ad1c19d6092b"
          },
          "target": {
            "block": "53b1a6e0-f1e6-52e5-aca4-c3a8db0927e7",
            "port": "control"
          },
          "size": 16
        },
        {
          "source": {
            "block": "2fdec442-5721-5bfb-8ef4-072636fd1bf3",
            "port": "cc14549a-ac76-50a6-82c8-ad1c19d6092b"
          },
          "target": {
            "block": "e6a314f0-c19e-5870-acd1-f448257dedb8",
            "port": "control"
          },
          "size": 16
        },
        {
          "source": {
            "block": "2fdec442-5721-5bfb-8ef4-072636fd1bf3",
            "port": "cc14549a-ac76-50a6-82c8-ad1c19d6092b"
          },
          "target": {
            "block": "23738f1d-48cb-51c9-ba48-c24596c21733",
            "port": "control"
          },
          "size": 16
        },
        {
          "source": {
            "block": "2fdec442-5721-5bfb-8ef4-072636fd1bf3",
            "port": "c0cd007a-aab1-5e40-a086-ebc5312c31e0"
          },
          "target": {
            "block": "53b1a6e0-f1e6-52e5-aca4-c3a8db0927e7",
            "port": "setpoint"
          },
          "size": 16
        },
        {
          "source": {
            "block": "2fdec442-5721-5bfb-8ef4-072636fd1bf3",
            "port": "89159b80-3d64-5e09-ba41-f42b425fe4a2"
          },
          "target": {
            "block": "12d0b829-b9cd-58bb-b65b-febe41061400",
            "port": "5630aab2-a01a-5479-b340-902d51ceda72"
          },
          "size": 16
        },
        {
          "source": {
            "block": "2fdec442-5721-5bfb-8ef4-072636fd1bf3",
            "port": "0f83a298-3546-5801-9e82-8dcadddaed99"
          },
          "target": {
            "block": "12d0b829-b9cd-58bb-b65b-febe41061400",
            "port": "256b58bf-d220-527b-9aa8-600ade35ca37"
          },
          "size": 16
        },
        {
          "source": {
            "block": "2fdec442-5721-5bfb-8ef4-072636fd1bf3",
            "port": "cfe9c2ed-b1df-5fb0-bc8d-a696e736e5eb"
          },
          "target": {
            "block": "12d0b829-b9cd-58bb-b65b-febe41061400",
            "port": "b7e5dcae-1c87-5919-b89d-af544efb02b9"
          },
          "size": 16
        },
        {
          "source": {
            "block": "2fdec442-5721-5bfb-8ef4-072636fd1bf3",
            "port": "8162335a-5f1f-5ca7-8fb2-59175c5bb95e"
          },
          "target": {
            "block": "e6a314f0-c19e-5870-acd1-f448257dedb8",
            "port": "dac1_manual"
          },
          "size": 16
        },
        {
          "source": {
            "block": "2fdec442-5721-5bfb-8ef4-072636fd1bf3",
            "port": "db7a1a0b-8e13-5e26-a952-eee06e52dae9"
          },
          "target": {
            "block": "e6a314f0-c19e-5870-acd1-f448257dedb8",
            "port": "dac2_manual"
          },
          "size": 16
        },
        {
          "source": {
            "block": "53b1a6e0-f1e6-52e5-aca4-c3a8db0927e7",
            "port": "adc_ch0"
          },
          "target": {
            "block": "b64f0522-8fd0-55e3-951c-4e0123ddf3f1",
            "port": "4e5fe6bc-2806-5bf1-8b53-52cf3c0444e1"
          },
          "size": 10
        },
        {
          "source": {
            "block": "53b1a6e0-f1e6-52e5-aca4-c3a8db0927e7",
            "port": "reg_setpoint"
          },
          "target": {
            "block": "12d0b829-b9cd-58bb-b65b-febe41061400",
            "port": "c98a8543-89fc-544a-b3fd-61125548d820"
          },
          "size": 10
        },
        {
          "source": {
            "block": "53b1a6e0-f1e6-52e5-aca4-c3a8db0927e7",
            "port": "enable"
          },
          "target": {
            "block": "12d0b829-b9cd-58bb-b65b-febe41061400",
            "port": "a181441f-ce31-5850-afb5-9267d79ac35a"
          }
        },
        {
          "source": {
            "block": "b64f0522-8fd0-55e3-951c-4e0123ddf3f1",
            "port": "a38f5687-ba53-5827-83ba-26c7517c1f08"
          },
          "target": {
            "block": "12d0b829-b9cd-58bb-b65b-febe41061400",
            "port": "8ae4495c-beb4-568d-bb47-f02b999481ef"
          },
          "size": 10
        },
        {
          "source": {
            "block": "12d0b829-b9cd-58bb-b65b-febe41061400",
            "port": "5c82ee15-d83e-5957-8548-35870c369a31"
          },
          "target": {
            "block": "e6a314f0-c19e-5870-acd1-f448257dedb8",
            "port": "dac1_lazo"
          },
          "size": 10
        },
        {
          "source": {
            "block": "b64f0522-8fd0-55e3-951c-4e0123ddf3f1",
            "port": "a38f5687-ba53-5827-83ba-26c7517c1f08"
          },
          "target": {
            "block": "e6a314f0-c19e-5870-acd1-f448257dedb8",
            "port": "dac2_lazo"
          },
          "size": 10
        },
        {
          "source": {
            "block": "813129f0-bb78-5552-ace1-9f6b6f117c6f",
            "port": "sd_sel"
          },
          "target": {
            "block": "e6a314f0-c19e-5870-acd1-f448257dedb8",
            "port": "sd_sel"
          },
          "size": 2
        },
        {
          "source": {
            "block": "813129f0-bb78-5552-ace1-9f6b6f117c6f",
            "port": "sd_sel"
          },
          "target": {
            "block": "2fdec442-5721-5bfb-8ef4-072636fd1bf3",
            "port": "a7ecd0a0-3460-5cb1-8970-482db3cf988d"
          },
          "size": 2
        },
        {
          "source": {
            "block": "813129f0-bb78-5552-ace1-9f6b6f117c6f",
            "port": "build_id"
          },
          "target": {
            "block": "2fdec442-5721-5bfb-8ef4-072636fd1bf3",
            "port": "279a6a2c-19fa-57a5-9a65-9c0157626047"
          },
          "size": 16
        },
        {
          "source": {
            "block": "e6a314f0-c19e-5870-acd1-f448257dedb8",
            "port": "dac1_final"
          },
          "target": {
            "block": "2fdec442-5721-5bfb-8ef4-072636fd1bf3",
            "port": "691ff3d9-7cb0-51e5-a259-60d8fc36cbbe"
          },
          "size": 12
        },
        {
          "source": {
            "block": "e6a314f0-c19e-5870-acd1-f448257dedb8",
            "port": "dac2_final"
          },
          "target": {
            "block": "2fdec442-5721-5bfb-8ef4-072636fd1bf3",
            "port": "98b09abd-2d30-5b70-943c-5bc8b0f37417"
          },
          "size": 12
        },
        {
          "source": {
            "block": "e6a314f0-c19e-5870-acd1-f448257dedb8",
            "port": "valor_a"
          },
          "target": {
            "block": "78854ffc-48f6-56f2-ac88-815fa4a2ec14",
            "port": "5a42ddf2-f1af-5ed4-9dac-8dea67c7e790"
          },
          "size": 12
        },
        {
          "source": {
            "block": "e6a314f0-c19e-5870-acd1-f448257dedb8",
            "port": "valor_b"
          },
          "target": {
            "block": "78854ffc-48f6-56f2-ac88-815fa4a2ec14",
            "port": "50767536-884d-59e9-b113-1fc048249d08"
          },
          "size": 12
        },
        {
          "source": {
            "block": "78854ffc-48f6-56f2-ac88-815fa4a2ec14",
            "port": "202ad69c-37f4-5b28-b456-8263d1b015e7"
          },
          "target": {
            "block": "d7b734d8-6245-540a-a7cb-3a5dd803e09a",
            "port": "in"
          }
        },
        {
          "source": {
            "block": "78854ffc-48f6-56f2-ac88-815fa4a2ec14",
            "port": "b168c947-a07a-5e75-8802-59730f68bd29"
          },
          "target": {
            "block": "9467c393-7cf1-514b-b3aa-569a8f7061e6",
            "port": "in"
          }
        },
        {
          "source": {
            "block": "78854ffc-48f6-56f2-ac88-815fa4a2ec14",
            "port": "fc97963c-7f8d-57e0-a940-ed17db577da7"
          },
          "target": {
            "block": "d095879f-3028-584f-9c7e-299e9021aa7e",
            "port": "in"
          }
        },
        {
          "source": {
            "block": "78854ffc-48f6-56f2-ac88-815fa4a2ec14",
            "port": "3c5a9514-53a4-55b7-b83d-e241df1a5090"
          },
          "target": {
            "block": "9d01d36a-dbd9-53f4-9f14-210ba180041e",
            "port": "in"
          }
        },
        {
          "source": {
            "block": "e6a314f0-c19e-5870-acd1-f448257dedb8",
            "port": "sd_x1"
          },
          "target": {
            "block": "7de56be7-a9fb-58f2-b36a-d806c43b43a3",
            "port": "a5b75ebc-21be-561f-86a5-7288e730bed0"
          },
          "size": 12
        },
        {
          "source": {
            "block": "e6a314f0-c19e-5870-acd1-f448257dedb8",
            "port": "sd_x2"
          },
          "target": {
            "block": "556d4240-3163-5051-907a-c4e4dffd159b",
            "port": "a5b75ebc-21be-561f-86a5-7288e730bed0"
          },
          "size": 12
        },
        {
          "source": {
            "block": "7de56be7-a9fb-58f2-b36a-d806c43b43a3",
            "port": "248696ab-362a-53f4-92a3-580ca537c4b8"
          },
          "target": {
            "block": "856f123c-cf87-58dc-98fa-5a4706f44d00",
            "port": "in"
          }
        },
        {
          "source": {
            "block": "556d4240-3163-5051-907a-c4e4dffd159b",
            "port": "248696ab-362a-53f4-92a3-580ca537c4b8"
          },
          "target": {
            "block": "a325454b-202c-5482-aede-21cf93fe9a50",
            "port": "in"
          }
        },
        {
          "source": {
            "block": "e6a314f0-c19e-5870-acd1-f448257dedb8",
            "port": "dac1_final"
          },
          "target": {
            "block": "609328ea-eb27-5f17-8cee-08f37f779b14",
            "port": "dac1_final"
          },
          "size": 12
        },
        {
          "source": {
            "block": "e6a314f0-c19e-5870-acd1-f448257dedb8",
            "port": "dac2_final"
          },
          "target": {
            "block": "609328ea-eb27-5f17-8cee-08f37f779b14",
            "port": "dac2_final"
          },
          "size": 12
        },
        {
          "source": {
            "block": "161214e3-d555-5673-bca8-f04db468856c",
            "port": "contador"
          },
          "target": {
            "block": "609328ea-eb27-5f17-8cee-08f37f779b14",
            "port": "contador"
          },
          "size": 16
        },
        {
          "source": {
            "block": "609328ea-eb27-5f17-8cee-08f37f779b14",
            "port": "datos"
          },
          "target": {
            "block": "fea7d554-7362-5155-b5fe-865fbed694f1",
            "port": "1eac7baf-33e6-559c-9818-270e693c84ba"
          },
          "size": 192
        },
        {
          "source": {
            "block": "55f70d8d-907a-5407-9251-5157ae063904",
            "port": "out"
          },
          "target": {
            "block": "fea7d554-7362-5155-b5fe-865fbed694f1",
            "port": "78dad3e4-cc42-598c-8c09-f9df181b7227"
          }
        },
        {
          "source": {
            "block": "0d29ebe2-b08d-525f-82ef-109970a032aa",
            "port": "out"
          },
          "target": {
            "block": "fea7d554-7362-5155-b5fe-865fbed694f1",
            "port": "b6be4459-bdca-5675-8f58-c7f60143f535"
          }
        },
        {
          "source": {
            "block": "1934c1ab-de12-53aa-942c-994746f0f47c",
            "port": "out"
          },
          "target": {
            "block": "fea7d554-7362-5155-b5fe-865fbed694f1",
            "port": "069cc191-99ef-508e-9faa-3303e6a981b7"
          }
        },
        {
          "source": {
            "block": "fea7d554-7362-5155-b5fe-865fbed694f1",
            "port": "6b731e66-5c40-5f7a-b8a1-a41805cb744d"
          },
          "target": {
            "block": "169e1a28-8582-54e2-a2e5-8ce1f0390d30",
            "port": "in"
          }
        },
        {
          "source": {
            "block": "fea7d554-7362-5155-b5fe-865fbed694f1",
            "port": "1e1ffe3c-cc79-5a97-a99f-39563b6af10f"
          },
          "target": {
            "block": "2fdec442-5721-5bfb-8ef4-072636fd1bf3",
            "port": "30db2f4a-46ce-5a3d-b828-fb969a01e26d"
          },
          "size": 16
        },
        {
          "source": {
            "block": "fea7d554-7362-5155-b5fe-865fbed694f1",
            "port": "7c48a686-8e99-587e-a81a-7fc896e01cb7"
          },
          "target": {
            "block": "2fdec442-5721-5bfb-8ef4-072636fd1bf3",
            "port": "88e81cc6-8d82-51b7-bb61-bfefb0687f26"
          },
          "size": 16
        },
        {
          "source": {
            "block": "23738f1d-48cb-51c9-ba48-c24596c21733",
            "port": "led0"
          },
          "target": {
            "block": "eebdb78a-1389-5aa1-a636-2491b713d08d",
            "port": "in"
          }
        },
        {
          "source": {
            "block": "23738f1d-48cb-51c9-ba48-c24596c21733",
            "port": "led1"
          },
          "target": {
            "block": "22a50989-0e4b-58c8-aced-3319afa9ad1f",
            "port": "in"
          }
        }
      ]
    }
  },
  "dependencies": {
    "d15876cd357bd54423598bdb2105ab0d7f9ab9fe": {
      "package": {
        "name": "uart_rx",
        "version": "1.0",
        "description": "uart_rx: recibe bytes por UART (1 inicio, 8 datos LSB primero, 1 parada)",
        "author": "Mechproj",
        "image": ""
      },
      "design": {
        "graph": {
          "blocks": [
            {
              "id": "18f27935-0761-5598-b1dd-3ce449622ce0",
              "type": "basic.input",
              "data": {
                "name": "clk",
                "pins": [
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 0
              }
            },
            {
              "id": "3d9010d7-9dd7-510a-bf25-7e7b840cb438",
              "type": "basic.input",
              "data": {
                "name": "rx",
                "pins": [
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 64
              }
            },
            {
              "id": "51240fc0-0675-53ba-a51d-ebd8c37004ae",
              "type": "basic.output",
              "data": {
                "name": "data",
                "range": "[7:0]",
                "pins": [
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true
              },
              "position": {
                "x": 1088,
                "y": 0
              }
            },
            {
              "id": "33e39852-08c7-59b6-8adc-c2d14f2bd778",
              "type": "basic.output",
              "data": {
                "name": "valid",
                "pins": [
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true
              },
              "position": {
                "x": 1088,
                "y": 64
              }
            },
            {
              "id": "f5cb0fc8-45f3-5e03-97e6-15de88385d55",
              "type": "basic.constant",
              "data": {
                "name": "CLKS_PER_BIT",
                "value": "104",
                "local": false
              },
              "position": {
                "x": 296,
                "y": -168
              }
            },
            {
              "id": "ad808f2b-ff62-5938-be0f-fdea12541429",
              "type": "basic.code",
              "data": {
                "ports": {
                  "in": [
                    {
                      "name": "clk"
                    },
                    {
                      "name": "rx"
                    }
                  ],
                  "out": [
                    {
                      "name": "data",
                      "range": "[7:0]",
                      "size": 8
                    },
                    {
                      "name": "valid"
                    }
                  ]
                },
                "params": [
                  {
                    "name": "CLKS_PER_BIT"
                  }
                ],
                "code": "// Copia de rtl/blocks/uart_rx.v: el .v manda (si cambia, correr tools/generar_icestudio.py)\nreg [7:0] data_q = 0;\nassign data = data_q;\nreg valid_q = 0;\nassign valid = valid_q;\n    reg [1:0] sync = 2'b11;          // sincronizador (2 FF) contra metaestabilidad\n    reg [7:0] cnt  = 0;\n    reg [2:0] bitn = 0;\n    reg [1:0] st   = 0;\n\n    always @(posedge clk) begin\n        sync  <= {sync[0], rx};\n        valid_q <= 0;\n        case (st)\n            0: if (!sync[1]) begin cnt <= CLKS_PER_BIT/2; st <= 1; end      // posible bit de inicio\n            1: if (cnt == 0) begin                                          // mitad del bit de inicio\n                   if (!sync[1]) begin cnt <= CLKS_PER_BIT-1; bitn <= 0; st <= 2; end\n                   else st <= 0;                                            // era ruido\n               end else cnt <= cnt - 1;\n            2: if (cnt == 0) begin                                          // centro de cada bit\n                   data_q <= {sync[1], data_q[7:1]};\n                   cnt  <= CLKS_PER_BIT-1;\n                   if (bitn == 7) st <= 3; else bitn <= bitn + 1;\n               end else cnt <= cnt - 1;\n            3: if (cnt == 0) begin valid_q <= 1; st <= 0; end                 // bit de parada\n               else cnt <= cnt - 1;\n        endcase\n    end"
              },
              "position": {
                "x": 256,
                "y": 0
              },
              "size": {
                "width": 736,
                "height": 448
              }
            }
          ],
          "wires": [
            {
              "source": {
                "block": "18f27935-0761-5598-b1dd-3ce449622ce0",
                "port": "out"
              },
              "target": {
                "block": "ad808f2b-ff62-5938-be0f-fdea12541429",
                "port": "clk"
              }
            },
            {
              "source": {
                "block": "3d9010d7-9dd7-510a-bf25-7e7b840cb438",
                "port": "out"
              },
              "target": {
                "block": "ad808f2b-ff62-5938-be0f-fdea12541429",
                "port": "rx"
              }
            },
            {
              "source": {
                "block": "ad808f2b-ff62-5938-be0f-fdea12541429",
                "port": "data"
              },
              "target": {
                "block": "51240fc0-0675-53ba-a51d-ebd8c37004ae",
                "port": "in"
              },
              "size": 8
            },
            {
              "source": {
                "block": "ad808f2b-ff62-5938-be0f-fdea12541429",
                "port": "valid"
              },
              "target": {
                "block": "33e39852-08c7-59b6-8adc-c2d14f2bd778",
                "port": "in"
              }
            },
            {
              "source": {
                "block": "f5cb0fc8-45f3-5e03-97e6-15de88385d55",
                "port": "constant-out"
              },
              "target": {
                "block": "ad808f2b-ff62-5938-be0f-fdea12541429",
                "port": "CLKS_PER_BIT"
              }
            }
          ]
        }
      }
    },
    "4c4623ba87ba206f66f459ccf5e315734e64f561": {
      "package": {
        "name": "adc_ad7606",
        "version": "1.0",
        "description": "AD7606 en modo serie (pin SER/PAR/BYTE SEL en alto en el modulo).",
        "author": "Mechproj",
        "image": ""
      },
      "design": {
        "graph": {
          "blocks": [
            {
              "id": "566b0569-97f8-506a-89ef-2cf3012670a2",
              "type": "basic.input",
              "data": {
                "name": "clk",
                "pins": [
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 0
              }
            },
            {
              "id": "308b2243-069e-53ff-b70f-d5ac3727c333",
              "type": "basic.input",
              "data": {
                "name": "douta",
                "pins": [
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 64
              }
            },
            {
              "id": "1d882212-d025-562f-8c36-c29030a6c48f",
              "type": "basic.input",
              "data": {
                "name": "doutb",
                "pins": [
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 128
              }
            },
            {
              "id": "90518446-fcc3-5d95-9fa9-199e01d52ecf",
              "type": "basic.input",
              "data": {
                "name": "busy",
                "pins": [
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 192
              }
            },
            {
              "id": "68f8fff5-6dec-5260-8aa6-be382822264b",
              "type": "basic.output",
              "data": {
                "name": "convst",
                "pins": [
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true
              },
              "position": {
                "x": 1088,
                "y": 0
              }
            },
            {
              "id": "ddee05a2-6998-5a3c-acc6-18827186f467",
              "type": "basic.output",
              "data": {
                "name": "reset",
                "pins": [
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true
              },
              "position": {
                "x": 1088,
                "y": 64
              }
            },
            {
              "id": "11331cff-8fd0-5e60-9b05-42847d84fbb5",
              "type": "basic.output",
              "data": {
                "name": "cs_n",
                "pins": [
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true
              },
              "position": {
                "x": 1088,
                "y": 128
              }
            },
            {
              "id": "ff46de12-f03f-54c2-8b6c-6f2742186af4",
              "type": "basic.output",
              "data": {
                "name": "sclk",
                "pins": [
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true
              },
              "position": {
                "x": 1088,
                "y": 192
              }
            },
            {
              "id": "c76af250-7f1f-52f6-9010-2e91088ee580",
              "type": "basic.output",
              "data": {
                "name": "valores",
                "range": "[127:0]",
                "pins": [
                  {
                    "index": "127",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "126",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "125",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "124",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "123",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "122",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "121",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "120",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "119",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "118",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "117",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "116",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "115",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "114",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "113",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "112",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "111",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "110",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "109",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "108",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "107",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "106",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "105",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "104",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "103",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "102",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "101",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "100",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "99",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "98",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "97",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "96",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "95",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "94",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "93",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "92",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "91",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "90",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "89",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "88",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "87",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "86",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "85",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "84",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "83",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "82",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "81",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "80",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "79",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "78",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "77",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "76",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "75",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "74",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "73",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "72",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "71",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "70",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "69",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "68",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "67",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "66",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "65",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "64",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "63",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "62",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "61",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "60",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "59",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "58",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "57",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "56",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "55",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "54",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "53",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "52",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "51",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "50",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "49",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "48",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "47",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "46",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "45",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "44",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "43",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "42",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "41",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "40",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "39",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "38",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "37",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "36",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "35",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "34",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "33",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "32",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "31",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "30",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "29",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "28",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "27",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "26",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "25",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "24",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "23",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "22",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "21",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "20",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "19",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "18",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "17",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "16",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "15",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "14",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "13",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "12",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "11",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "10",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "9",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "8",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true
              },
              "position": {
                "x": 1088,
                "y": 256
              }
            },
            {
              "id": "c59cb9c3-421a-507d-89f8-1b531af0ed48",
              "type": "basic.output",
              "data": {
                "name": "nueva",
                "pins": [
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true
              },
              "position": {
                "x": 1088,
                "y": 320
              }
            },
            {
              "id": "a2b8573b-d330-5010-acb6-f3388fb8056b",
              "type": "basic.constant",
              "data": {
                "name": "CLK_DIV",
                "value": "3",
                "local": false
              },
              "position": {
                "x": 296,
                "y": -168
              }
            },
            {
              "id": "90a489d9-9c96-53e1-a4fd-bc07d114fd4f",
              "type": "basic.constant",
              "data": {
                "name": "PERIODO",
                "value": "1200",
                "local": false
              },
              "position": {
                "x": 456,
                "y": -168
              }
            },
            {
              "id": "66ace44c-72b3-5c79-9146-a9591c2c3e9e",
              "type": "basic.code",
              "data": {
                "ports": {
                  "in": [
                    {
                      "name": "clk"
                    },
                    {
                      "name": "douta"
                    },
                    {
                      "name": "doutb"
                    },
                    {
                      "name": "busy"
                    }
                  ],
                  "out": [
                    {
                      "name": "convst"
                    },
                    {
                      "name": "reset"
                    },
                    {
                      "name": "cs_n"
                    },
                    {
                      "name": "sclk"
                    },
                    {
                      "name": "valores",
                      "range": "[127:0]",
                      "size": 128
                    },
                    {
                      "name": "nueva"
                    }
                  ]
                },
                "params": [
                  {
                    "name": "CLK_DIV"
                  },
                  {
                    "name": "PERIODO"
                  }
                ],
                "code": "// Copia de rtl/blocks/adc_ad7606.v: el .v manda (si cambia, correr tools/generar_icestudio.py)\nreg convst_q = 1;\nassign convst = convst_q;\nreg reset_q = 1;\nassign reset = reset_q;\nreg cs_n_q = 1;\nassign cs_n = cs_n_q;\nreg sclk_q = 1;\nassign sclk = sclk_q;\nreg [127:0] valores_q = 0;\nassign valores = valores_q;\nreg nueva_q = 0;\nassign nueva = nueva_q;\n    localparam RST = 0, PAUSA = 1, CONV = 2, ESP_ALTO = 3, ESP_BAJO = 4, LEER = 5, FIN = 6;\n    reg [2:0]  estado  = RST;\n    reg [10:0] t       = 0;     // cuenta el periodo de muestreo\n    reg [3:0]  div     = 0;\n    reg [6:0]  bit_cnt = 0;\n    reg [63:0] sa = 0, sb = 0;\n    reg [1:0]  busy_s  = 0;     // sincronizar BUSY con nuestro reloj\n\n    always @(posedge clk) begin\n        busy_s <= {busy_s[0], busy};\n        nueva_q  <= 0;\n        t      <= (t == PERIODO - 1) ? 0 : t + 1;\n        case (estado)\n            RST:      if (t == 15) begin reset_q <= 0; estado <= PAUSA; end\n            PAUSA:    if (t == PERIODO - 1) begin convst_q <= 0; estado <= CONV; end\n            CONV:     begin convst_q <= 1; estado <= ESP_ALTO; end   // 83 ns en bajo (minimo 25 ns)\n            ESP_ALTO: if (busy_s[1]) estado <= ESP_BAJO;\n            ESP_BAJO: if (!busy_s[1]) begin cs_n_q <= 0; div <= 0; bit_cnt <= 0; estado <= LEER; end\n            LEER: begin\n                if (div == CLK_DIV - 1) begin\n                    div <= 0;\n                    if (sclk_q) sclk_q <= 0;                 // bajada\n                    else begin                           // leer justo antes de la subida\n                        sa <= {sa[62:0], douta};\n                        sb <= {sb[62:0], doutb};\n                        sclk_q <= 1;\n                        bit_cnt <= bit_cnt + 1;\n                        if (bit_cnt == 63) estado <= FIN;\n                    end\n                end else div <= div + 1;\n            end\n            FIN: begin\n                cs_n_q    <= 1;\n                valores_q <= {sb[15:0], sb[31:16], sb[47:32], sb[63:48],\n                            sa[15:0], sa[31:16], sa[47:32], sa[63:48]};\n                nueva_q   <= 1;\n                estado  <= PAUSA;\n            end\n        endcase\n    end"
              },
              "position": {
                "x": 256,
                "y": 0
              },
              "size": {
                "width": 736,
                "height": 448
              }
            }
          ],
          "wires": [
            {
              "source": {
                "block": "566b0569-97f8-506a-89ef-2cf3012670a2",
                "port": "out"
              },
              "target": {
                "block": "66ace44c-72b3-5c79-9146-a9591c2c3e9e",
                "port": "clk"
              }
            },
            {
              "source": {
                "block": "308b2243-069e-53ff-b70f-d5ac3727c333",
                "port": "out"
              },
              "target": {
                "block": "66ace44c-72b3-5c79-9146-a9591c2c3e9e",
                "port": "douta"
              }
            },
            {
              "source": {
                "block": "1d882212-d025-562f-8c36-c29030a6c48f",
                "port": "out"
              },
              "target": {
                "block": "66ace44c-72b3-5c79-9146-a9591c2c3e9e",
                "port": "doutb"
              }
            },
            {
              "source": {
                "block": "90518446-fcc3-5d95-9fa9-199e01d52ecf",
                "port": "out"
              },
              "target": {
                "block": "66ace44c-72b3-5c79-9146-a9591c2c3e9e",
                "port": "busy"
              }
            },
            {
              "source": {
                "block": "66ace44c-72b3-5c79-9146-a9591c2c3e9e",
                "port": "convst"
              },
              "target": {
                "block": "68f8fff5-6dec-5260-8aa6-be382822264b",
                "port": "in"
              }
            },
            {
              "source": {
                "block": "66ace44c-72b3-5c79-9146-a9591c2c3e9e",
                "port": "reset"
              },
              "target": {
                "block": "ddee05a2-6998-5a3c-acc6-18827186f467",
                "port": "in"
              }
            },
            {
              "source": {
                "block": "66ace44c-72b3-5c79-9146-a9591c2c3e9e",
                "port": "cs_n"
              },
              "target": {
                "block": "11331cff-8fd0-5e60-9b05-42847d84fbb5",
                "port": "in"
              }
            },
            {
              "source": {
                "block": "66ace44c-72b3-5c79-9146-a9591c2c3e9e",
                "port": "sclk"
              },
              "target": {
                "block": "ff46de12-f03f-54c2-8b6c-6f2742186af4",
                "port": "in"
              }
            },
            {
              "source": {
                "block": "66ace44c-72b3-5c79-9146-a9591c2c3e9e",
                "port": "valores"
              },
              "target": {
                "block": "c76af250-7f1f-52f6-9010-2e91088ee580",
                "port": "in"
              },
              "size": 128
            },
            {
              "source": {
                "block": "66ace44c-72b3-5c79-9146-a9591c2c3e9e",
                "port": "nueva"
              },
              "target": {
                "block": "c59cb9c3-421a-507d-89f8-1b531af0ed48",
                "port": "in"
              }
            },
            {
              "source": {
                "block": "a2b8573b-d330-5010-acb6-f3388fb8056b",
                "port": "constant-out"
              },
              "target": {
                "block": "66ace44c-72b3-5c79-9146-a9591c2c3e9e",
                "port": "CLK_DIV"
              }
            },
            {
              "source": {
                "block": "90a489d9-9c96-53e1-a4fd-bc07d114fd4f",
                "port": "constant-out"
              },
              "target": {
                "block": "66ace44c-72b3-5c79-9146-a9591c2c3e9e",
                "port": "PERIODO"
              }
            }
          ]
        }
      }
    },
    "d5f79ba8ce63a5ebb16dd46631aa5b047610e8b0": {
      "package": {
        "name": "uart_parser",
        "version": "1.0",
        "description": "uart_parser: bloque \"UART parser\" (reunion con el profe del 17.11.2026).",
        "author": "Mechproj",
        "image": ""
      },
      "design": {
        "graph": {
          "blocks": [
            {
              "id": "d4f2f3eb-d02f-5b52-b0ef-6bf39146fe63",
              "type": "basic.input",
              "data": {
                "name": "clk",
                "pins": [
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 0
              }
            },
            {
              "id": "e4013592-b060-5efb-8ad8-e0938108030b",
              "type": "basic.input",
              "data": {
                "name": "rx_data",
                "range": "[7:0]",
                "pins": [
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 64
              }
            },
            {
              "id": "308999f7-d1ae-5903-8b70-50f30a761be5",
              "type": "basic.input",
              "data": {
                "name": "rx_valid",
                "pins": [
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 128
              }
            },
            {
              "id": "f7de3c1b-5272-5a39-9453-00fa6d8f5c38",
              "type": "basic.input",
              "data": {
                "name": "tx_busy",
                "pins": [
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 192
              }
            },
            {
              "id": "9f5fe997-bcbe-5116-99ae-a4cccc94ce6d",
              "type": "basic.input",
              "data": {
                "name": "dato_r",
                "range": "[15:0]",
                "pins": [
                  {
                    "index": "15",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "14",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "13",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "12",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "11",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "10",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "9",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "8",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 256
              }
            },
            {
              "id": "92e3890c-060e-5a7c-b026-8b87a35ec305",
              "type": "basic.output",
              "data": {
                "name": "tx_data",
                "range": "[7:0]",
                "pins": [
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true
              },
              "position": {
                "x": 1088,
                "y": 0
              }
            },
            {
              "id": "3455b6e2-68e7-55fa-bc31-20e8d61ced51",
              "type": "basic.output",
              "data": {
                "name": "tx_start",
                "pins": [
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true
              },
              "position": {
                "x": 1088,
                "y": 64
              }
            },
            {
              "id": "618ce76a-5630-5813-97c6-728205e86d15",
              "type": "basic.output",
              "data": {
                "name": "escribir",
                "pins": [
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true
              },
              "position": {
                "x": 1088,
                "y": 128
              }
            },
            {
              "id": "61e814df-e68e-53cf-8d0a-8db375771bb9",
              "type": "basic.output",
              "data": {
                "name": "dir",
                "range": "[7:0]",
                "pins": [
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true
              },
              "position": {
                "x": 1088,
                "y": 192
              }
            },
            {
              "id": "5dcf0bb2-3dee-5f74-9899-f7e1a5e70a1f",
              "type": "basic.output",
              "data": {
                "name": "dato_w",
                "range": "[15:0]",
                "pins": [
                  {
                    "index": "15",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "14",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "13",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "12",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "11",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "10",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "9",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "8",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true
              },
              "position": {
                "x": 1088,
                "y": 256
              }
            },
            {
              "id": "5fced2f4-ae0b-55c2-97cd-a86485a15ca5",
              "type": "basic.constant",
              "data": {
                "name": "TIMEOUT",
                "value": "24000",
                "local": false
              },
              "position": {
                "x": 296,
                "y": -168
              }
            },
            {
              "id": "cd638fc6-bf7b-59b2-b57f-54eedcabdfd5",
              "type": "basic.code",
              "data": {
                "ports": {
                  "in": [
                    {
                      "name": "clk"
                    },
                    {
                      "name": "rx_data",
                      "range": "[7:0]",
                      "size": 8
                    },
                    {
                      "name": "rx_valid"
                    },
                    {
                      "name": "tx_busy"
                    },
                    {
                      "name": "dato_r",
                      "range": "[15:0]",
                      "size": 16
                    }
                  ],
                  "out": [
                    {
                      "name": "tx_data",
                      "range": "[7:0]",
                      "size": 8
                    },
                    {
                      "name": "tx_start"
                    },
                    {
                      "name": "escribir"
                    },
                    {
                      "name": "dir",
                      "range": "[7:0]",
                      "size": 8
                    },
                    {
                      "name": "dato_w",
                      "range": "[15:0]",
                      "size": 16
                    }
                  ]
                },
                "params": [
                  {
                    "name": "TIMEOUT"
                  }
                ],
                "code": "// Copia de rtl/blocks/uart_parser.v: el .v manda (si cambia, correr tools/generar_icestudio.py)\nreg [7:0] tx_data_q = 0;\nassign tx_data = tx_data_q;\nreg tx_start_q = 0;\nassign tx_start = tx_start_q;\nreg escribir_q = 0;\nassign escribir = escribir_q;\nreg [7:0] dir_q = 0;\nassign dir = dir_q;\nreg [15:0] dato_w_q = 0;\nassign dato_w = dato_w_q;\n    localparam ESPERA_CMD = 0, ESPERA_DIR = 1, ESPERA_HI = 2, ESPERA_LO = 3,\n               MANDA_HI = 4, PAUSA = 5, MANDA_LO = 6;\n    reg [2:0]  st         = ESPERA_CMD;\n    reg        es_lectura = 0;\n    reg [7:0]  hi         = 0;\n    reg [15:0] dato_lat   = 0;                      // copia congelada mientras se responde\n    reg [15:0] quieto     = 0;                      // ciclos sin bytes a mitad de un comando\n    wire       vencido    = (quieto == TIMEOUT - 1);\n\n    always @(posedge clk) begin\n        tx_start_q <= 0;\n        escribir_q <= 0;\n        // cuenta el tiempo sin bytes solo mientras faltan bytes de un comando\n        if (rx_valid || st == ESPERA_CMD || st >= MANDA_HI) quieto <= 0;\n        else quieto <= quieto + 1;\n\n        case (st)\n            ESPERA_CMD: if (rx_valid && (rx_data == \"W\" || rx_data == \"R\")) begin\n                            es_lectura <= (rx_data == \"R\");\n                            st <= ESPERA_DIR;\n                        end                                   // cualquier otro byte se ignora\n            ESPERA_DIR: if (rx_valid) begin\n                            dir_q <= rx_data;\n                            st  <= es_lectura ? MANDA_HI : ESPERA_HI;\n                        end else if (vencido) st <= ESPERA_CMD;\n            ESPERA_HI:  if (rx_valid) begin hi <= rx_data; st <= ESPERA_LO; end\n                        else if (vencido) st <= ESPERA_CMD;\n            ESPERA_LO:  if (rx_valid) begin\n                            dato_w_q   <= {hi, rx_data};\n                            escribir_q <= 1;                    // registros.v lo guarda en el siguiente ciclo\n                            st       <= ESPERA_CMD;\n                        end else if (vencido) st <= ESPERA_CMD;\n            MANDA_HI:   if (!tx_busy) begin\n                            dato_lat <= dato_r;               // congela el valor completo\n                            tx_data_q  <= dato_r[15:8];\n                            tx_start_q <= 1;\n                            st       <= PAUSA;\n                        end\n            PAUSA:      st <= MANDA_LO;                       // da tiempo a que tx_busy suba\n            MANDA_LO:   if (!tx_busy) begin\n                            tx_data_q  <= dato_lat[7:0];\n                            tx_start_q <= 1;\n                            st       <= ESPERA_CMD;\n                        end\n            default:    st <= ESPERA_CMD;\n        endcase\n    end"
              },
              "position": {
                "x": 256,
                "y": 0
              },
              "size": {
                "width": 736,
                "height": 448
              }
            }
          ],
          "wires": [
            {
              "source": {
                "block": "d4f2f3eb-d02f-5b52-b0ef-6bf39146fe63",
                "port": "out"
              },
              "target": {
                "block": "cd638fc6-bf7b-59b2-b57f-54eedcabdfd5",
                "port": "clk"
              }
            },
            {
              "source": {
                "block": "e4013592-b060-5efb-8ad8-e0938108030b",
                "port": "out"
              },
              "target": {
                "block": "cd638fc6-bf7b-59b2-b57f-54eedcabdfd5",
                "port": "rx_data"
              },
              "size": 8
            },
            {
              "source": {
                "block": "308999f7-d1ae-5903-8b70-50f30a761be5",
                "port": "out"
              },
              "target": {
                "block": "cd638fc6-bf7b-59b2-b57f-54eedcabdfd5",
                "port": "rx_valid"
              }
            },
            {
              "source": {
                "block": "f7de3c1b-5272-5a39-9453-00fa6d8f5c38",
                "port": "out"
              },
              "target": {
                "block": "cd638fc6-bf7b-59b2-b57f-54eedcabdfd5",
                "port": "tx_busy"
              }
            },
            {
              "source": {
                "block": "9f5fe997-bcbe-5116-99ae-a4cccc94ce6d",
                "port": "out"
              },
              "target": {
                "block": "cd638fc6-bf7b-59b2-b57f-54eedcabdfd5",
                "port": "dato_r"
              },
              "size": 16
            },
            {
              "source": {
                "block": "cd638fc6-bf7b-59b2-b57f-54eedcabdfd5",
                "port": "tx_data"
              },
              "target": {
                "block": "92e3890c-060e-5a7c-b026-8b87a35ec305",
                "port": "in"
              },
              "size": 8
            },
            {
              "source": {
                "block": "cd638fc6-bf7b-59b2-b57f-54eedcabdfd5",
                "port": "tx_start"
              },
              "target": {
                "block": "3455b6e2-68e7-55fa-bc31-20e8d61ced51",
                "port": "in"
              }
            },
            {
              "source": {
                "block": "cd638fc6-bf7b-59b2-b57f-54eedcabdfd5",
                "port": "escribir"
              },
              "target": {
                "block": "618ce76a-5630-5813-97c6-728205e86d15",
                "port": "in"
              }
            },
            {
              "source": {
                "block": "cd638fc6-bf7b-59b2-b57f-54eedcabdfd5",
                "port": "dir"
              },
              "target": {
                "block": "61e814df-e68e-53cf-8d0a-8db375771bb9",
                "port": "in"
              },
              "size": 8
            },
            {
              "source": {
                "block": "cd638fc6-bf7b-59b2-b57f-54eedcabdfd5",
                "port": "dato_w"
              },
              "target": {
                "block": "5dcf0bb2-3dee-5f74-9899-f7e1a5e70a1f",
                "port": "in"
              },
              "size": 16
            },
            {
              "source": {
                "block": "5fced2f4-ae0b-55c2-97cd-a86485a15ca5",
                "port": "constant-out"
              },
              "target": {
                "block": "cd638fc6-bf7b-59b2-b57f-54eedcabdfd5",
                "port": "TIMEOUT"
              }
            }
          ]
        }
      }
    },
    "d1466e4912a3dca4ab34b9488e237958461afc16": {
      "package": {
        "name": "uart_tx",
        "version": "1.0",
        "description": "uart_tx: manda un byte por UART (1 inicio, 8 datos LSB primero, 1 parada)",
        "author": "Mechproj",
        "image": ""
      },
      "design": {
        "graph": {
          "blocks": [
            {
              "id": "662bc6c8-06f7-5b19-9eb5-144593f2187a",
              "type": "basic.input",
              "data": {
                "name": "clk",
                "pins": [
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 0
              }
            },
            {
              "id": "70f9fa76-4fe9-50e0-bcad-93d226796c9c",
              "type": "basic.input",
              "data": {
                "name": "start",
                "pins": [
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 64
              }
            },
            {
              "id": "77ec2c21-8e16-51d1-ae02-4669240d6560",
              "type": "basic.input",
              "data": {
                "name": "data",
                "range": "[7:0]",
                "pins": [
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 128
              }
            },
            {
              "id": "2f5880ea-71e6-5a3a-bf8a-8c30988052ab",
              "type": "basic.output",
              "data": {
                "name": "tx",
                "pins": [
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true
              },
              "position": {
                "x": 1088,
                "y": 0
              }
            },
            {
              "id": "4204a21f-6209-5b09-b8ec-fb8c1cb5e4df",
              "type": "basic.output",
              "data": {
                "name": "busy",
                "pins": [
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true
              },
              "position": {
                "x": 1088,
                "y": 64
              }
            },
            {
              "id": "8eaf6021-8132-5da8-9d14-004a18fb1d1b",
              "type": "basic.constant",
              "data": {
                "name": "CLKS_PER_BIT",
                "value": "104",
                "local": false
              },
              "position": {
                "x": 296,
                "y": -168
              }
            },
            {
              "id": "b34f2f68-6a83-57a8-9d8e-05ea461631f9",
              "type": "basic.code",
              "data": {
                "ports": {
                  "in": [
                    {
                      "name": "clk"
                    },
                    {
                      "name": "start"
                    },
                    {
                      "name": "data",
                      "range": "[7:0]",
                      "size": 8
                    }
                  ],
                  "out": [
                    {
                      "name": "tx"
                    },
                    {
                      "name": "busy"
                    }
                  ]
                },
                "params": [
                  {
                    "name": "CLKS_PER_BIT"
                  }
                ],
                "code": "// Copia de rtl/blocks/uart_tx.v: el .v manda (si cambia, correr tools/generar_icestudio.py)\nreg tx_q = 1;\nassign tx = tx_q;\nreg busy_q = 0;\nassign busy = busy_q;\n    reg [8:0] shift = 9'h1FF;        // {bit de parada, 8 datos}\n    reg [7:0] cnt   = 0;\n    reg [3:0] bitn  = 0;\n\n    always @(posedge clk) begin\n        if (!busy_q) begin\n            tx_q <= 1;\n            if (start) begin\n                shift <= {1'b1, data}; tx_q <= 0; busy_q <= 1; cnt <= 0; bitn <= 0;\n            end\n        end else if (cnt < CLKS_PER_BIT-1) cnt <= cnt + 1;\n        else begin\n            cnt <= 0;\n            if (bitn == 9) busy_q <= 0;\n            else begin tx_q <= shift[0]; shift <= {1'b1, shift[8:1]}; bitn <= bitn + 1; end\n        end\n    end"
              },
              "position": {
                "x": 256,
                "y": 0
              },
              "size": {
                "width": 736,
                "height": 448
              }
            }
          ],
          "wires": [
            {
              "source": {
                "block": "662bc6c8-06f7-5b19-9eb5-144593f2187a",
                "port": "out"
              },
              "target": {
                "block": "b34f2f68-6a83-57a8-9d8e-05ea461631f9",
                "port": "clk"
              }
            },
            {
              "source": {
                "block": "70f9fa76-4fe9-50e0-bcad-93d226796c9c",
                "port": "out"
              },
              "target": {
                "block": "b34f2f68-6a83-57a8-9d8e-05ea461631f9",
                "port": "start"
              }
            },
            {
              "source": {
                "block": "77ec2c21-8e16-51d1-ae02-4669240d6560",
                "port": "out"
              },
              "target": {
                "block": "b34f2f68-6a83-57a8-9d8e-05ea461631f9",
                "port": "data"
              },
              "size": 8
            },
            {
              "source": {
                "block": "b34f2f68-6a83-57a8-9d8e-05ea461631f9",
                "port": "tx"
              },
              "target": {
                "block": "2f5880ea-71e6-5a3a-bf8a-8c30988052ab",
                "port": "in"
              }
            },
            {
              "source": {
                "block": "b34f2f68-6a83-57a8-9d8e-05ea461631f9",
                "port": "busy"
              },
              "target": {
                "block": "4204a21f-6209-5b09-b8ec-fb8c1cb5e4df",
                "port": "in"
              }
            },
            {
              "source": {
                "block": "8eaf6021-8132-5da8-9d14-004a18fb1d1b",
                "port": "constant-out"
              },
              "target": {
                "block": "b34f2f68-6a83-57a8-9d8e-05ea461631f9",
                "port": "CLKS_PER_BIT"
              }
            }
          ]
        }
      }
    },
    "6b1fd04ab9d531f2f8a71dbd53936466fbe1d5dc": {
      "package": {
        "name": "registros",
        "version": "1.0",
        "description": "registros: bloque \"register\" (reunion con el profe del 17.11.2026).",
        "author": "Mechproj",
        "image": ""
      },
      "design": {
        "graph": {
          "blocks": [
            {
              "id": "179c4d20-dbf4-5dda-9401-41e63d71aec8",
              "type": "basic.input",
              "data": {
                "name": "clk",
                "pins": [
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 0
              }
            },
            {
              "id": "fc27ae59-e47d-5582-8a8e-d59f0be551bb",
              "type": "basic.input",
              "data": {
                "name": "escribir",
                "pins": [
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 64
              }
            },
            {
              "id": "b859e57f-2986-5590-aea6-2048da05c4ef",
              "type": "basic.input",
              "data": {
                "name": "dir",
                "range": "[7:0]",
                "pins": [
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 128
              }
            },
            {
              "id": "66e16983-3453-503c-913d-fccccf55669b",
              "type": "basic.input",
              "data": {
                "name": "dato_w",
                "range": "[15:0]",
                "pins": [
                  {
                    "index": "15",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "14",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "13",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "12",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "11",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "10",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "9",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "8",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 192
              }
            },
            {
              "id": "5586c3ea-369b-5899-870b-d93b45e37202",
              "type": "basic.input",
              "data": {
                "name": "adc",
                "range": "[127:0]",
                "pins": [
                  {
                    "index": "127",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "126",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "125",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "124",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "123",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "122",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "121",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "120",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "119",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "118",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "117",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "116",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "115",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "114",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "113",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "112",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "111",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "110",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "109",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "108",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "107",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "106",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "105",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "104",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "103",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "102",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "101",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "100",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "99",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "98",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "97",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "96",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "95",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "94",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "93",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "92",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "91",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "90",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "89",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "88",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "87",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "86",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "85",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "84",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "83",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "82",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "81",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "80",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "79",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "78",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "77",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "76",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "75",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "74",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "73",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "72",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "71",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "70",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "69",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "68",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "67",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "66",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "65",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "64",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "63",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "62",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "61",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "60",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "59",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "58",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "57",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "56",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "55",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "54",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "53",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "52",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "51",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "50",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "49",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "48",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "47",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "46",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "45",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "44",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "43",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "42",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "41",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "40",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "39",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "38",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "37",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "36",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "35",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "34",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "33",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "32",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "31",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "30",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "29",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "28",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "27",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "26",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "25",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "24",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "23",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "22",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "21",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "20",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "19",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "18",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "17",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "16",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "15",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "14",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "13",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "12",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "11",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "10",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "9",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "8",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 256
              }
            },
            {
              "id": "691ff3d9-7cb0-51e5-a259-60d8fc36cbbe",
              "type": "basic.input",
              "data": {
                "name": "dac1_actual",
                "range": "[11:0]",
                "pins": [
                  {
                    "index": "11",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "10",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "9",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "8",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 320
              }
            },
            {
              "id": "98b09abd-2d30-5b70-943c-5bc8b0f37417",
              "type": "basic.input",
              "data": {
                "name": "dac2_actual",
                "range": "[11:0]",
                "pins": [
                  {
                    "index": "11",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "10",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "9",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "8",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 384
              }
            },
            {
              "id": "a7ecd0a0-3460-5cb1-8970-482db3cf988d",
              "type": "basic.input",
              "data": {
                "name": "salidas_sd",
                "range": "[1:0]",
                "pins": [
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 448
              }
            },
            {
              "id": "279a6a2c-19fa-57a5-9a65-9c0157626047",
              "type": "basic.input",
              "data": {
                "name": "build_id",
                "range": "[15:0]",
                "pins": [
                  {
                    "index": "15",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "14",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "13",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "12",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "11",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "10",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "9",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "8",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 512
              }
            },
            {
              "id": "30db2f4a-46ce-5a3d-b828-fb969a01e26d",
              "type": "basic.input",
              "data": {
                "name": "spi_in0",
                "range": "[15:0]",
                "pins": [
                  {
                    "index": "15",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "14",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "13",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "12",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "11",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "10",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "9",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "8",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 576
              }
            },
            {
              "id": "88e81cc6-8d82-51b7-bb61-bfefb0687f26",
              "type": "basic.input",
              "data": {
                "name": "spi_in1",
                "range": "[15:0]",
                "pins": [
                  {
                    "index": "15",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "14",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "13",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "12",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "11",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "10",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "9",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "8",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 640
              }
            },
            {
              "id": "b20ffad0-568b-5da1-92d0-ec4b90038cdb",
              "type": "basic.output",
              "data": {
                "name": "dato_r",
                "range": "[15:0]",
                "pins": [
                  {
                    "index": "15",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "14",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "13",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "12",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "11",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "10",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "9",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "8",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true
              },
              "position": {
                "x": 1088,
                "y": 0
              }
            },
            {
              "id": "cc14549a-ac76-50a6-82c8-ad1c19d6092b",
              "type": "basic.output",
              "data": {
                "name": "control",
                "range": "[15:0]",
                "pins": [
                  {
                    "index": "15",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "14",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "13",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "12",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "11",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "10",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "9",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "8",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true
              },
              "position": {
                "x": 1088,
                "y": 64
              }
            },
            {
              "id": "8162335a-5f1f-5ca7-8fb2-59175c5bb95e",
              "type": "basic.output",
              "data": {
                "name": "dac1_manual",
                "range": "[15:0]",
                "pins": [
                  {
                    "index": "15",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "14",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "13",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "12",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "11",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "10",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "9",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "8",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true
              },
              "position": {
                "x": 1088,
                "y": 128
              }
            },
            {
              "id": "db7a1a0b-8e13-5e26-a952-eee06e52dae9",
              "type": "basic.output",
              "data": {
                "name": "dac2_manual",
                "range": "[15:0]",
                "pins": [
                  {
                    "index": "15",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "14",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "13",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "12",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "11",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "10",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "9",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "8",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true
              },
              "position": {
                "x": 1088,
                "y": 192
              }
            },
            {
              "id": "c0cd007a-aab1-5e40-a086-ebc5312c31e0",
              "type": "basic.output",
              "data": {
                "name": "setpoint",
                "range": "[15:0]",
                "pins": [
                  {
                    "index": "15",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "14",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "13",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "12",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "11",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "10",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "9",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "8",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true
              },
              "position": {
                "x": 1088,
                "y": 256
              }
            },
            {
              "id": "89159b80-3d64-5e09-ba41-f42b425fe4a2",
              "type": "basic.output",
              "data": {
                "name": "kp",
                "range": "[15:0]",
                "pins": [
                  {
                    "index": "15",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "14",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "13",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "12",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "11",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "10",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "9",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "8",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true
              },
              "position": {
                "x": 1088,
                "y": 320
              }
            },
            {
              "id": "883ad038-0872-56be-acac-a2f09f8a5149",
              "type": "basic.output",
              "data": {
                "name": "gen_forma",
                "range": "[15:0]",
                "pins": [
                  {
                    "index": "15",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "14",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "13",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "12",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "11",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "10",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "9",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "8",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true
              },
              "position": {
                "x": 1088,
                "y": 384
              }
            },
            {
              "id": "1a5696a0-344e-53d7-b77f-fdd9d59f95ae",
              "type": "basic.output",
              "data": {
                "name": "gen_freq",
                "range": "[15:0]",
                "pins": [
                  {
                    "index": "15",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "14",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "13",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "12",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "11",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "10",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "9",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "8",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true
              },
              "position": {
                "x": 1088,
                "y": 448
              }
            },
            {
              "id": "8a46d993-0d64-50b3-bb64-3f64e2a10acc",
              "type": "basic.output",
              "data": {
                "name": "gen_amp",
                "range": "[15:0]",
                "pins": [
                  {
                    "index": "15",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "14",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "13",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "12",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "11",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "10",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "9",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "8",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true
              },
              "position": {
                "x": 1088,
                "y": 512
              }
            },
            {
              "id": "c26c3848-9561-5d59-98ed-9b1dd931e17b",
              "type": "basic.output",
              "data": {
                "name": "gen_offset",
                "range": "[15:0]",
                "pins": [
                  {
                    "index": "15",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "14",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "13",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "12",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "11",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "10",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "9",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "8",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true
              },
              "position": {
                "x": 1088,
                "y": 576
              }
            },
            {
              "id": "4a616b8a-0be1-5dce-9d49-6f751788f897",
              "type": "basic.output",
              "data": {
                "name": "usr_p1",
                "range": "[15:0]",
                "pins": [
                  {
                    "index": "15",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "14",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "13",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "12",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "11",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "10",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "9",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "8",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true
              },
              "position": {
                "x": 1088,
                "y": 640
              }
            },
            {
              "id": "cd889313-6eb8-578b-aa85-cb4b8bfe7e34",
              "type": "basic.output",
              "data": {
                "name": "usr_p2",
                "range": "[15:0]",
                "pins": [
                  {
                    "index": "15",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "14",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "13",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "12",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "11",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "10",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "9",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "8",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true
              },
              "position": {
                "x": 1088,
                "y": 704
              }
            },
            {
              "id": "0f83a298-3546-5801-9e82-8dcadddaed99",
              "type": "basic.output",
              "data": {
                "name": "ki",
                "range": "[15:0]",
                "pins": [
                  {
                    "index": "15",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "14",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "13",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "12",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "11",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "10",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "9",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "8",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true
              },
              "position": {
                "x": 1088,
                "y": 768
              }
            },
            {
              "id": "cfe9c2ed-b1df-5fb0-bc8d-a696e736e5eb",
              "type": "basic.output",
              "data": {
                "name": "kd",
                "range": "[15:0]",
                "pins": [
                  {
                    "index": "15",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "14",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "13",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "12",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "11",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "10",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "9",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "8",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true
              },
              "position": {
                "x": 1088,
                "y": 832
              }
            },
            {
              "id": "fb865820-eeb4-5198-9d71-d151c8a4cab9",
              "type": "basic.code",
              "data": {
                "ports": {
                  "in": [
                    {
                      "name": "clk"
                    },
                    {
                      "name": "escribir"
                    },
                    {
                      "name": "dir",
                      "range": "[7:0]",
                      "size": 8
                    },
                    {
                      "name": "dato_w",
                      "range": "[15:0]",
                      "size": 16
                    },
                    {
                      "name": "adc",
                      "range": "[127:0]",
                      "size": 128
                    },
                    {
                      "name": "dac1_actual",
                      "range": "[11:0]",
                      "size": 12
                    },
                    {
                      "name": "dac2_actual",
                      "range": "[11:0]",
                      "size": 12
                    },
                    {
                      "name": "salidas_sd",
                      "range": "[1:0]",
                      "size": 2
                    },
                    {
                      "name": "build_id",
                      "range": "[15:0]",
                      "size": 16
                    },
                    {
                      "name": "spi_in0",
                      "range": "[15:0]",
                      "size": 16
                    },
                    {
                      "name": "spi_in1",
                      "range": "[15:0]",
                      "size": 16
                    }
                  ],
                  "out": [
                    {
                      "name": "dato_r",
                      "range": "[15:0]",
                      "size": 16
                    },
                    {
                      "name": "control",
                      "range": "[15:0]",
                      "size": 16
                    },
                    {
                      "name": "dac1_manual",
                      "range": "[15:0]",
                      "size": 16
                    },
                    {
                      "name": "dac2_manual",
                      "range": "[15:0]",
                      "size": 16
                    },
                    {
                      "name": "setpoint",
                      "range": "[15:0]",
                      "size": 16
                    },
                    {
                      "name": "kp",
                      "range": "[15:0]",
                      "size": 16
                    },
                    {
                      "name": "gen_forma",
                      "range": "[15:0]",
                      "size": 16
                    },
                    {
                      "name": "gen_freq",
                      "range": "[15:0]",
                      "size": 16
                    },
                    {
                      "name": "gen_amp",
                      "range": "[15:0]",
                      "size": 16
                    },
                    {
                      "name": "gen_offset",
                      "range": "[15:0]",
                      "size": 16
                    },
                    {
                      "name": "usr_p1",
                      "range": "[15:0]",
                      "size": 16
                    },
                    {
                      "name": "usr_p2",
                      "range": "[15:0]",
                      "size": 16
                    },
                    {
                      "name": "ki",
                      "range": "[15:0]",
                      "size": 16
                    },
                    {
                      "name": "kd",
                      "range": "[15:0]",
                      "size": 16
                    }
                  ]
                },
                "params": [],
                "code": "// Copia de rtl/blocks/registros.v: el .v manda (si cambia, correr tools/generar_icestudio.py)\nreg [15:0] dato_r_q;\nassign dato_r = dato_r_q;\nreg [15:0] control_q = 16'd0;\nassign control = control_q;\nreg [15:0] dac1_manual_q = 16'd0;\nassign dac1_manual = dac1_manual_q;\nreg [15:0] dac2_manual_q = 16'd0;\nassign dac2_manual = dac2_manual_q;\nreg [15:0] setpoint_q = 16'd512;\nassign setpoint = setpoint_q;\nreg [15:0] kp_q = 16'd256;\nassign kp = kp_q;\nreg [15:0] gen_forma_q = 16'd0;\nassign gen_forma = gen_forma_q;\nreg [15:0] gen_freq_q = 16'd14;\nassign gen_freq = gen_freq_q;\nreg [15:0] gen_amp_q = 16'd256;\nassign gen_amp = gen_amp_q;\nreg [15:0] gen_offset_q = 16'd512;\nassign gen_offset = gen_offset_q;\nreg [15:0] usr_p1_q = 16'd0;\nassign usr_p1 = usr_p1_q;\nreg [15:0] usr_p2_q = 16'd0;\nassign usr_p2 = usr_p2_q;\nreg [15:0] ki_q = 16'd0;\nassign ki = ki_q;\nreg [15:0] kd_q = 16'd0;\nassign kd = kd_q;\n    always @(*) begin                        // que se responde al leer\n        case (dir)\n            8'h00: dato_r_q = 16'hA7A7;\n            8'h01: dato_r_q = control_q;      8'h02: dato_r_q = dac1_manual_q;\n            8'h03: dato_r_q = dac2_manual_q;  8'h04: dato_r_q = setpoint_q;\n            8'h05: dato_r_q = kp_q;\n            8'h06: dato_r_q = gen_forma_q;    8'h07: dato_r_q = gen_freq_q;\n            8'h08: dato_r_q = gen_amp_q;      8'h09: dato_r_q = gen_offset_q;\n            8'h0A: dato_r_q = usr_p1_q;       8'h0B: dato_r_q = usr_p2_q;\n            8'h0C: dato_r_q = ki_q;           8'h0D: dato_r_q = kd_q;\n            8'h10: dato_r_q = adc[ 15:  0]; 8'h11: dato_r_q = adc[ 31: 16];\n            8'h12: dato_r_q = adc[ 47: 32]; 8'h13: dato_r_q = adc[ 63: 48];\n            8'h14: dato_r_q = adc[ 79: 64]; 8'h15: dato_r_q = adc[ 95: 80];\n            8'h16: dato_r_q = adc[111: 96]; 8'h17: dato_r_q = adc[127:112];\n            8'h18: dato_r_q = {4'd0, dac1_actual};\n            8'h19: dato_r_q = {4'd0, dac2_actual};\n            8'h1A: dato_r_q = {14'd0, salidas_sd};\n            8'h1B: dato_r_q = build_id;\n            8'h1C: dato_r_q = spi_in0;\n            8'h1D: dato_r_q = spi_in1;\n            default: dato_r_q = 16'hDEAD;\n        endcase\n    end\n\n    always @(posedge clk)\n        if (escribir)\n            case (dir)\n                8'h01: control_q     <= dato_w;\n                8'h02: dac1_manual_q <= dato_w;\n                8'h03: dac2_manual_q <= dato_w;\n                8'h04: setpoint_q    <= dato_w;\n                8'h05: kp_q          <= dato_w;\n                8'h06: gen_forma_q   <= dato_w;\n                8'h07: gen_freq_q    <= dato_w;\n                8'h08: gen_amp_q     <= dato_w;\n                8'h09: gen_offset_q  <= dato_w;\n                8'h0A: usr_p1_q      <= dato_w;\n                8'h0B: usr_p2_q      <= dato_w;\n                8'h0C: ki_q          <= dato_w;\n                8'h0D: kd_q          <= dato_w;\n                default: ;                       // solo lectura o no existe: se ignora\n            endcase"
              },
              "position": {
                "x": 256,
                "y": 0
              },
              "size": {
                "width": 736,
                "height": 896
              }
            }
          ],
          "wires": [
            {
              "source": {
                "block": "179c4d20-dbf4-5dda-9401-41e63d71aec8",
                "port": "out"
              },
              "target": {
                "block": "fb865820-eeb4-5198-9d71-d151c8a4cab9",
                "port": "clk"
              }
            },
            {
              "source": {
                "block": "fc27ae59-e47d-5582-8a8e-d59f0be551bb",
                "port": "out"
              },
              "target": {
                "block": "fb865820-eeb4-5198-9d71-d151c8a4cab9",
                "port": "escribir"
              }
            },
            {
              "source": {
                "block": "b859e57f-2986-5590-aea6-2048da05c4ef",
                "port": "out"
              },
              "target": {
                "block": "fb865820-eeb4-5198-9d71-d151c8a4cab9",
                "port": "dir"
              },
              "size": 8
            },
            {
              "source": {
                "block": "66e16983-3453-503c-913d-fccccf55669b",
                "port": "out"
              },
              "target": {
                "block": "fb865820-eeb4-5198-9d71-d151c8a4cab9",
                "port": "dato_w"
              },
              "size": 16
            },
            {
              "source": {
                "block": "5586c3ea-369b-5899-870b-d93b45e37202",
                "port": "out"
              },
              "target": {
                "block": "fb865820-eeb4-5198-9d71-d151c8a4cab9",
                "port": "adc"
              },
              "size": 128
            },
            {
              "source": {
                "block": "691ff3d9-7cb0-51e5-a259-60d8fc36cbbe",
                "port": "out"
              },
              "target": {
                "block": "fb865820-eeb4-5198-9d71-d151c8a4cab9",
                "port": "dac1_actual"
              },
              "size": 12
            },
            {
              "source": {
                "block": "98b09abd-2d30-5b70-943c-5bc8b0f37417",
                "port": "out"
              },
              "target": {
                "block": "fb865820-eeb4-5198-9d71-d151c8a4cab9",
                "port": "dac2_actual"
              },
              "size": 12
            },
            {
              "source": {
                "block": "a7ecd0a0-3460-5cb1-8970-482db3cf988d",
                "port": "out"
              },
              "target": {
                "block": "fb865820-eeb4-5198-9d71-d151c8a4cab9",
                "port": "salidas_sd"
              },
              "size": 2
            },
            {
              "source": {
                "block": "279a6a2c-19fa-57a5-9a65-9c0157626047",
                "port": "out"
              },
              "target": {
                "block": "fb865820-eeb4-5198-9d71-d151c8a4cab9",
                "port": "build_id"
              },
              "size": 16
            },
            {
              "source": {
                "block": "30db2f4a-46ce-5a3d-b828-fb969a01e26d",
                "port": "out"
              },
              "target": {
                "block": "fb865820-eeb4-5198-9d71-d151c8a4cab9",
                "port": "spi_in0"
              },
              "size": 16
            },
            {
              "source": {
                "block": "88e81cc6-8d82-51b7-bb61-bfefb0687f26",
                "port": "out"
              },
              "target": {
                "block": "fb865820-eeb4-5198-9d71-d151c8a4cab9",
                "port": "spi_in1"
              },
              "size": 16
            },
            {
              "source": {
                "block": "fb865820-eeb4-5198-9d71-d151c8a4cab9",
                "port": "dato_r"
              },
              "target": {
                "block": "b20ffad0-568b-5da1-92d0-ec4b90038cdb",
                "port": "in"
              },
              "size": 16
            },
            {
              "source": {
                "block": "fb865820-eeb4-5198-9d71-d151c8a4cab9",
                "port": "control"
              },
              "target": {
                "block": "cc14549a-ac76-50a6-82c8-ad1c19d6092b",
                "port": "in"
              },
              "size": 16
            },
            {
              "source": {
                "block": "fb865820-eeb4-5198-9d71-d151c8a4cab9",
                "port": "dac1_manual"
              },
              "target": {
                "block": "8162335a-5f1f-5ca7-8fb2-59175c5bb95e",
                "port": "in"
              },
              "size": 16
            },
            {
              "source": {
                "block": "fb865820-eeb4-5198-9d71-d151c8a4cab9",
                "port": "dac2_manual"
              },
              "target": {
                "block": "db7a1a0b-8e13-5e26-a952-eee06e52dae9",
                "port": "in"
              },
              "size": 16
            },
            {
              "source": {
                "block": "fb865820-eeb4-5198-9d71-d151c8a4cab9",
                "port": "setpoint"
              },
              "target": {
                "block": "c0cd007a-aab1-5e40-a086-ebc5312c31e0",
                "port": "in"
              },
              "size": 16
            },
            {
              "source": {
                "block": "fb865820-eeb4-5198-9d71-d151c8a4cab9",
                "port": "kp"
              },
              "target": {
                "block": "89159b80-3d64-5e09-ba41-f42b425fe4a2",
                "port": "in"
              },
              "size": 16
            },
            {
              "source": {
                "block": "fb865820-eeb4-5198-9d71-d151c8a4cab9",
                "port": "gen_forma"
              },
              "target": {
                "block": "883ad038-0872-56be-acac-a2f09f8a5149",
                "port": "in"
              },
              "size": 16
            },
            {
              "source": {
                "block": "fb865820-eeb4-5198-9d71-d151c8a4cab9",
                "port": "gen_freq"
              },
              "target": {
                "block": "1a5696a0-344e-53d7-b77f-fdd9d59f95ae",
                "port": "in"
              },
              "size": 16
            },
            {
              "source": {
                "block": "fb865820-eeb4-5198-9d71-d151c8a4cab9",
                "port": "gen_amp"
              },
              "target": {
                "block": "8a46d993-0d64-50b3-bb64-3f64e2a10acc",
                "port": "in"
              },
              "size": 16
            },
            {
              "source": {
                "block": "fb865820-eeb4-5198-9d71-d151c8a4cab9",
                "port": "gen_offset"
              },
              "target": {
                "block": "c26c3848-9561-5d59-98ed-9b1dd931e17b",
                "port": "in"
              },
              "size": 16
            },
            {
              "source": {
                "block": "fb865820-eeb4-5198-9d71-d151c8a4cab9",
                "port": "usr_p1"
              },
              "target": {
                "block": "4a616b8a-0be1-5dce-9d49-6f751788f897",
                "port": "in"
              },
              "size": 16
            },
            {
              "source": {
                "block": "fb865820-eeb4-5198-9d71-d151c8a4cab9",
                "port": "usr_p2"
              },
              "target": {
                "block": "cd889313-6eb8-578b-aa85-cb4b8bfe7e34",
                "port": "in"
              },
              "size": 16
            },
            {
              "source": {
                "block": "fb865820-eeb4-5198-9d71-d151c8a4cab9",
                "port": "ki"
              },
              "target": {
                "block": "0f83a298-3546-5801-9e82-8dcadddaed99",
                "port": "in"
              },
              "size": 16
            },
            {
              "source": {
                "block": "fb865820-eeb4-5198-9d71-d151c8a4cab9",
                "port": "kd"
              },
              "target": {
                "block": "cfe9c2ed-b1df-5fb0-bc8d-a696e736e5eb",
                "port": "in"
              },
              "size": 16
            }
          ]
        }
      }
    },
    "8086afc6412e06174774fc50ab9551c0ef8ff3ca": {
      "package": {
        "name": "filtro_media",
        "version": "1.0",
        "description": "filtro_media: promedio movil de 2^LOG2N muestras (Paso 9.2). Formato de la cadena (512 = 0 V).",
        "author": "Mechproj",
        "image": ""
      },
      "design": {
        "graph": {
          "blocks": [
            {
              "id": "1843b726-e909-5c3e-a45a-42567f96c0ea",
              "type": "basic.input",
              "data": {
                "name": "clk",
                "pins": [
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 0
              }
            },
            {
              "id": "9bc0f16e-95a9-58f8-b261-ff8f65009262",
              "type": "basic.input",
              "data": {
                "name": "muestra",
                "pins": [
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 64
              }
            },
            {
              "id": "4e5fe6bc-2806-5bf1-8b53-52cf3c0444e1",
              "type": "basic.input",
              "data": {
                "name": "x",
                "range": "[9:0]",
                "pins": [
                  {
                    "index": "9",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "8",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 128
              }
            },
            {
              "id": "a38f5687-ba53-5827-83ba-26c7517c1f08",
              "type": "basic.output",
              "data": {
                "name": "y",
                "range": "[9:0]",
                "pins": [
                  {
                    "index": "9",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "8",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true
              },
              "position": {
                "x": 1088,
                "y": 0
              }
            },
            {
              "id": "ef3b3997-df82-5af6-aefc-2c1f49af66c1",
              "type": "basic.constant",
              "data": {
                "name": "LOG2N",
                "value": "3",
                "local": false
              },
              "position": {
                "x": 296,
                "y": -168
              }
            },
            {
              "id": "e3c3692c-512e-5a81-984f-740cb245fcb7",
              "type": "basic.code",
              "data": {
                "ports": {
                  "in": [
                    {
                      "name": "clk"
                    },
                    {
                      "name": "muestra"
                    },
                    {
                      "name": "x",
                      "range": "[9:0]",
                      "size": 10
                    }
                  ],
                  "out": [
                    {
                      "name": "y",
                      "range": "[9:0]",
                      "size": 10
                    }
                  ]
                },
                "params": [
                  {
                    "name": "LOG2N"
                  }
                ],
                "code": "// Copia de rtl/blocks/filtro_media.v: el .v manda (si cambia, correr tools/generar_icestudio.py)\nreg [9:0] y_q = 10'd512;\nassign y = y_q;\n    localparam N = 1 << LOG2N;\n    reg [9:0]       hist [0:N-1];                 // las ultimas N muestras\n    reg [LOG2N-1:0] p    = 0;                     // donde va la siguiente\n    reg [9+LOG2N:0] suma = 512 * N;               // suma de las N muestras\n    integer i;\n    initial for (i = 0; i < N; i = i + 1) hist[i] = 10'd512;\n\n    always @(posedge clk) begin\n        if (muestra) begin\n            suma    <= suma + x - hist[p];        // entra la nueva, sale la mas vieja\n            hist[p] <= x;\n            p       <= p + 1;\n        end\n        y_q <= suma[9+LOG2N:LOG2N];                 // dividir entre N = quitar LOG2N bits\n    end"
              },
              "position": {
                "x": 256,
                "y": 0
              },
              "size": {
                "width": 736,
                "height": 448
              }
            }
          ],
          "wires": [
            {
              "source": {
                "block": "1843b726-e909-5c3e-a45a-42567f96c0ea",
                "port": "out"
              },
              "target": {
                "block": "e3c3692c-512e-5a81-984f-740cb245fcb7",
                "port": "clk"
              }
            },
            {
              "source": {
                "block": "9bc0f16e-95a9-58f8-b261-ff8f65009262",
                "port": "out"
              },
              "target": {
                "block": "e3c3692c-512e-5a81-984f-740cb245fcb7",
                "port": "muestra"
              }
            },
            {
              "source": {
                "block": "4e5fe6bc-2806-5bf1-8b53-52cf3c0444e1",
                "port": "out"
              },
              "target": {
                "block": "e3c3692c-512e-5a81-984f-740cb245fcb7",
                "port": "x"
              },
              "size": 10
            },
            {
              "source": {
                "block": "e3c3692c-512e-5a81-984f-740cb245fcb7",
                "port": "y"
              },
              "target": {
                "block": "a38f5687-ba53-5827-83ba-26c7517c1f08",
                "port": "in"
              },
              "size": 10
            },
            {
              "source": {
                "block": "ef3b3997-df82-5af6-aefc-2c1f49af66c1",
                "port": "constant-out"
              },
              "target": {
                "block": "e3c3692c-512e-5a81-984f-740cb245fcb7",
                "port": "LOG2N"
              }
            }
          ]
        }
      }
    },
    "f279dc44c634a1c115900c39ed353ba28a5bb457": {
      "package": {
        "name": "control_pid",
        "version": "1.0",
        "description": "control_pid: bloque \"PID\" (reunion con el profe del 17.11.2026). Reemplaza al control_p de la",
        "author": "Mechproj",
        "image": ""
      },
      "design": {
        "graph": {
          "blocks": [
            {
              "id": "baed9a2a-cb3a-52c1-8a7c-93634d8b9c68",
              "type": "basic.input",
              "data": {
                "name": "clk",
                "pins": [
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 0
              }
            },
            {
              "id": "a181441f-ce31-5850-afb5-9267d79ac35a",
              "type": "basic.input",
              "data": {
                "name": "enable",
                "pins": [
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 64
              }
            },
            {
              "id": "ada2d0c0-4875-5384-95cd-214bc0a87094",
              "type": "basic.input",
              "data": {
                "name": "muestra",
                "pins": [
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 128
              }
            },
            {
              "id": "c98a8543-89fc-544a-b3fd-61125548d820",
              "type": "basic.input",
              "data": {
                "name": "setpoint",
                "range": "[9:0]",
                "pins": [
                  {
                    "index": "9",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "8",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 192
              }
            },
            {
              "id": "8ae4495c-beb4-568d-bb47-f02b999481ef",
              "type": "basic.input",
              "data": {
                "name": "medida",
                "range": "[9:0]",
                "pins": [
                  {
                    "index": "9",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "8",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 256
              }
            },
            {
              "id": "5630aab2-a01a-5479-b340-902d51ceda72",
              "type": "basic.input",
              "data": {
                "name": "kp",
                "range": "[15:0]",
                "pins": [
                  {
                    "index": "15",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "14",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "13",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "12",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "11",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "10",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "9",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "8",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 320
              }
            },
            {
              "id": "256b58bf-d220-527b-9aa8-600ade35ca37",
              "type": "basic.input",
              "data": {
                "name": "ki",
                "range": "[15:0]",
                "pins": [
                  {
                    "index": "15",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "14",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "13",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "12",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "11",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "10",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "9",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "8",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 384
              }
            },
            {
              "id": "b7e5dcae-1c87-5919-b89d-af544efb02b9",
              "type": "basic.input",
              "data": {
                "name": "kd",
                "range": "[15:0]",
                "pins": [
                  {
                    "index": "15",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "14",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "13",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "12",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "11",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "10",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "9",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "8",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 448
              }
            },
            {
              "id": "5c82ee15-d83e-5957-8548-35870c369a31",
              "type": "basic.output",
              "data": {
                "name": "y",
                "range": "[9:0]",
                "pins": [
                  {
                    "index": "9",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "8",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true
              },
              "position": {
                "x": 1088,
                "y": 0
              }
            },
            {
              "id": "3e9357db-bbf7-5e1f-8968-8ffa4f48a9b7",
              "type": "basic.constant",
              "data": {
                "name": "DIV",
                "value": "10",
                "local": false
              },
              "position": {
                "x": 296,
                "y": -168
              }
            },
            {
              "id": "0aa9c40b-e906-5132-96f2-03e9c279fcbb",
              "type": "basic.constant",
              "data": {
                "name": "Y_MIN",
                "value": "0",
                "local": false
              },
              "position": {
                "x": 456,
                "y": -168
              }
            },
            {
              "id": "60b0ab06-c9b6-5d88-83ce-3821e98d0d7a",
              "type": "basic.constant",
              "data": {
                "name": "Y_MAX",
                "value": "1023",
                "local": false
              },
              "position": {
                "x": 616,
                "y": -168
              }
            },
            {
              "id": "30b00ea9-6c22-5a90-bb78-ff377e336c68",
              "type": "basic.constant",
              "data": {
                "name": "Y_REPOSO",
                "value": "512",
                "local": false
              },
              "position": {
                "x": 776,
                "y": -168
              }
            },
            {
              "id": "65f42ddf-d006-5f71-be8a-7c7d538b0372",
              "type": "basic.code",
              "data": {
                "ports": {
                  "in": [
                    {
                      "name": "clk"
                    },
                    {
                      "name": "enable"
                    },
                    {
                      "name": "muestra"
                    },
                    {
                      "name": "setpoint",
                      "range": "[9:0]",
                      "size": 10
                    },
                    {
                      "name": "medida",
                      "range": "[9:0]",
                      "size": 10
                    },
                    {
                      "name": "kp",
                      "range": "[15:0]",
                      "size": 16
                    },
                    {
                      "name": "ki",
                      "range": "[15:0]",
                      "size": 16
                    },
                    {
                      "name": "kd",
                      "range": "[15:0]",
                      "size": 16
                    }
                  ],
                  "out": [
                    {
                      "name": "y",
                      "range": "[9:0]",
                      "size": 10
                    }
                  ]
                },
                "params": [
                  {
                    "name": "DIV"
                  },
                  {
                    "name": "Y_MIN"
                  },
                  {
                    "name": "Y_MAX"
                  },
                  {
                    "name": "Y_REPOSO"
                  }
                ],
                "code": "// Copia de rtl/blocks/control_pid.v: el .v manda (si cambia, correr tools/generar_icestudio.py)\nreg [9:0] y_q = Y_REPOSO;\nassign y = y_q;\n    localparam signed [31:0] I_MAX = 32'sd512 <<< 16;     // integral maxima: 512 LSB de salida\n    localparam signed [24:0] YMIN  = Y_MIN, YMAX = Y_MAX;\n\n    // ---- tick: una vez cada DIV muestras (el primero, DIV muestras despues de encender) ----\n    reg [15:0] cuenta = 0;\n    reg        tick   = 0;\n    always @(posedge clk) begin\n        tick <= 0;\n        if (!enable) cuenta <= 0;\n        else if (muestra) begin\n            if (cuenta >= DIV - 1) begin cuenta <= 0; tick <= 1; end\n            else cuenta <= cuenta + 1;\n        end\n    end\n\n    // ---- el calculo, en 4 pasos despues de cada tick (4 ciclos = 0.3 us, nada frente a 1 ms) ----\n    reg [2:0]          paso       = 0;\n    reg [9:0]          medida_ant = 0;\n    reg signed [11:0]  e          = 0;        // setpoint - medida: -1023..+1023\n    reg signed [11:0]  dm         = 0;        // medida_anterior - medida\n    reg signed [28:0]  p_prod     = 0;        // e x KP   (8 bits de fraccion)\n    reg signed [28:0]  i_prod     = 0;        // e x KI   (16 bits de fraccion)\n    reg signed [28:0]  d_prod     = 0;        // dm x KD  (8 bits de fraccion)\n    reg signed [31:0]  integral   = 0;        // suma de e x KI (16 bits de fraccion)\n    reg                sat_alto   = 0, sat_bajo = 0;   // la ultima salida quedo recortada\n\n    wire signed [32:0] i_nueva = integral + i_prod;\n    // u con 16 bits de fraccion; +32768 = redondear al entero mas cercano\n    wire signed [39:0] u_q16   = (p_prod <<< 8) + integral + (d_prod <<< 8) + 40'sd32768;\n    wire signed [24:0] v       = 25'sd512 + (u_q16 >>> 16);\n\n    always @(posedge clk) begin\n        if (!enable) begin\n            y_q          <= Y_REPOSO;\n            integral   <= 0;\n            sat_alto   <= 0;\n            sat_bajo   <= 0;\n            medida_ant <= medida;                 // al encender, la derivada no ve un salto viejo\n            paso       <= 0;\n        end else case (paso)\n            0: if (tick) begin\n                   e          <= $signed({2'b00, setpoint}) - $signed({2'b00, medida});\n                   dm         <= $signed({2'b00, medida_ant}) - $signed({2'b00, medida});\n                   medida_ant <= medida;\n                   paso       <= 1;\n               end\n            1: begin\n                   p_prod <= e  * $signed({1'b0, kp});\n                   i_prod <= e  * $signed({1'b0, ki});\n                   d_prod <= dm * $signed({1'b0, kd});\n                   paso   <= 2;\n               end\n            2: begin                              // integral con anti-windup\n                   if (!(sat_alto && e > 0) && !(sat_bajo && e < 0)) begin\n                       if      (i_nueva >  I_MAX) integral <=  I_MAX;\n                       else if (i_nueva < -I_MAX) integral <= -I_MAX;\n                       else                       integral <= i_nueva[31:0];\n                   end\n                   paso <= 3;\n               end\n            3: begin                              // salida recortada\n                   if      (v > YMAX) y_q <= Y_MAX;\n                   else if (v < YMIN) y_q <= Y_MIN;\n                   else               y_q <= v[9:0];\n                   sat_alto <= (v > YMAX);\n                   sat_bajo <= (v < YMIN);\n                   paso     <= 0;\n               end\n            default: paso <= 0;\n        endcase\n    end"
              },
              "position": {
                "x": 256,
                "y": 0
              },
              "size": {
                "width": 736,
                "height": 512
              }
            }
          ],
          "wires": [
            {
              "source": {
                "block": "baed9a2a-cb3a-52c1-8a7c-93634d8b9c68",
                "port": "out"
              },
              "target": {
                "block": "65f42ddf-d006-5f71-be8a-7c7d538b0372",
                "port": "clk"
              }
            },
            {
              "source": {
                "block": "a181441f-ce31-5850-afb5-9267d79ac35a",
                "port": "out"
              },
              "target": {
                "block": "65f42ddf-d006-5f71-be8a-7c7d538b0372",
                "port": "enable"
              }
            },
            {
              "source": {
                "block": "ada2d0c0-4875-5384-95cd-214bc0a87094",
                "port": "out"
              },
              "target": {
                "block": "65f42ddf-d006-5f71-be8a-7c7d538b0372",
                "port": "muestra"
              }
            },
            {
              "source": {
                "block": "c98a8543-89fc-544a-b3fd-61125548d820",
                "port": "out"
              },
              "target": {
                "block": "65f42ddf-d006-5f71-be8a-7c7d538b0372",
                "port": "setpoint"
              },
              "size": 10
            },
            {
              "source": {
                "block": "8ae4495c-beb4-568d-bb47-f02b999481ef",
                "port": "out"
              },
              "target": {
                "block": "65f42ddf-d006-5f71-be8a-7c7d538b0372",
                "port": "medida"
              },
              "size": 10
            },
            {
              "source": {
                "block": "5630aab2-a01a-5479-b340-902d51ceda72",
                "port": "out"
              },
              "target": {
                "block": "65f42ddf-d006-5f71-be8a-7c7d538b0372",
                "port": "kp"
              },
              "size": 16
            },
            {
              "source": {
                "block": "256b58bf-d220-527b-9aa8-600ade35ca37",
                "port": "out"
              },
              "target": {
                "block": "65f42ddf-d006-5f71-be8a-7c7d538b0372",
                "port": "ki"
              },
              "size": 16
            },
            {
              "source": {
                "block": "b7e5dcae-1c87-5919-b89d-af544efb02b9",
                "port": "out"
              },
              "target": {
                "block": "65f42ddf-d006-5f71-be8a-7c7d538b0372",
                "port": "kd"
              },
              "size": 16
            },
            {
              "source": {
                "block": "65f42ddf-d006-5f71-be8a-7c7d538b0372",
                "port": "y"
              },
              "target": {
                "block": "5c82ee15-d83e-5957-8548-35870c369a31",
                "port": "in"
              },
              "size": 10
            },
            {
              "source": {
                "block": "3e9357db-bbf7-5e1f-8968-8ffa4f48a9b7",
                "port": "constant-out"
              },
              "target": {
                "block": "65f42ddf-d006-5f71-be8a-7c7d538b0372",
                "port": "DIV"
              }
            },
            {
              "source": {
                "block": "0aa9c40b-e906-5132-96f2-03e9c279fcbb",
                "port": "constant-out"
              },
              "target": {
                "block": "65f42ddf-d006-5f71-be8a-7c7d538b0372",
                "port": "Y_MIN"
              }
            },
            {
              "source": {
                "block": "60b0ab06-c9b6-5d88-83ce-3821e98d0d7a",
                "port": "constant-out"
              },
              "target": {
                "block": "65f42ddf-d006-5f71-be8a-7c7d538b0372",
                "port": "Y_MAX"
              }
            },
            {
              "source": {
                "block": "30b00ea9-6c22-5a90-bb78-ff377e336c68",
                "port": "constant-out"
              },
              "target": {
                "block": "65f42ddf-d006-5f71-be8a-7c7d538b0372",
                "port": "Y_REPOSO"
              }
            }
          ]
        }
      }
    },
    "8398259afe0f1acd53ee55a678f374e0acc72e69": {
      "package": {
        "name": "dac_pmodda2",
        "version": "1.0",
        "description": "dac_pmodda2: driver del PmodDA2 (dos DAC121S101 de 12 bits con SYNC y SCLK compartidos).",
        "author": "Mechproj",
        "image": ""
      },
      "design": {
        "graph": {
          "blocks": [
            {
              "id": "838a4472-d19c-5f75-bfe8-27ac249b7945",
              "type": "basic.input",
              "data": {
                "name": "clk",
                "pins": [
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 0
              }
            },
            {
              "id": "5a42ddf2-f1af-5ed4-9dac-8dea67c7e790",
              "type": "basic.input",
              "data": {
                "name": "valor_a",
                "range": "[11:0]",
                "pins": [
                  {
                    "index": "11",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "10",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "9",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "8",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 64
              }
            },
            {
              "id": "50767536-884d-59e9-b113-1fc048249d08",
              "type": "basic.input",
              "data": {
                "name": "valor_b",
                "range": "[11:0]",
                "pins": [
                  {
                    "index": "11",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "10",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "9",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "8",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 128
              }
            },
            {
              "id": "202ad69c-37f4-5b28-b456-8263d1b015e7",
              "type": "basic.output",
              "data": {
                "name": "sync_n",
                "pins": [
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true
              },
              "position": {
                "x": 1088,
                "y": 0
              }
            },
            {
              "id": "b168c947-a07a-5e75-8802-59730f68bd29",
              "type": "basic.output",
              "data": {
                "name": "sclk",
                "pins": [
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true
              },
              "position": {
                "x": 1088,
                "y": 64
              }
            },
            {
              "id": "fc97963c-7f8d-57e0-a940-ed17db577da7",
              "type": "basic.output",
              "data": {
                "name": "dina",
                "pins": [
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true
              },
              "position": {
                "x": 1088,
                "y": 128
              }
            },
            {
              "id": "3c5a9514-53a4-55b7-b83d-e241df1a5090",
              "type": "basic.output",
              "data": {
                "name": "dinb",
                "pins": [
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true
              },
              "position": {
                "x": 1088,
                "y": 192
              }
            },
            {
              "id": "098fc392-2da6-5cdf-a30a-fa69ef3aa22f",
              "type": "basic.constant",
              "data": {
                "name": "CLK_DIV",
                "value": "1",
                "local": false
              },
              "position": {
                "x": 296,
                "y": -168
              }
            },
            {
              "id": "896cfc53-8920-5d9e-b65e-cc0db1bc324c",
              "type": "basic.code",
              "data": {
                "ports": {
                  "in": [
                    {
                      "name": "clk"
                    },
                    {
                      "name": "valor_a",
                      "range": "[11:0]",
                      "size": 12
                    },
                    {
                      "name": "valor_b",
                      "range": "[11:0]",
                      "size": 12
                    }
                  ],
                  "out": [
                    {
                      "name": "sync_n"
                    },
                    {
                      "name": "sclk"
                    },
                    {
                      "name": "dina"
                    },
                    {
                      "name": "dinb"
                    }
                  ]
                },
                "params": [
                  {
                    "name": "CLK_DIV"
                  }
                ],
                "code": "// Copia de rtl/blocks/dac_pmodda2.v: el .v manda (si cambia, correr tools/generar_icestudio.py)\nreg sync_n_q = 1;\nassign sync_n = sync_n_q;\nreg sclk_q = 0;\nassign sclk = sclk_q;\n    localparam CARGA = 0, ENVIO = 1, FIN = 2, PAUSA = 3;\n    reg [15:0] sa = 0, sb = 0;\n    reg [3:0]  bit_cnt = 0;                     // bajadas ya dadas (0..15)\n    reg [7:0]  div     = 0;\n    reg [1:0]  estado  = CARGA;\n\n    assign dina = sa[15];\n    assign dinb = sb[15];\n\n    always @(posedge clk) begin\n        case (estado)\n            CARGA: begin                        // copia los valores UNA vez por trama: nunca sale\n                sa <= {4'b0000, valor_a};       // una trama mezclada si el valor cambia a mitad\n                sb <= {4'b0000, valor_b};\n                sync_n_q <= 0; bit_cnt <= 0; div <= 0; estado <= ENVIO;\n            end\n            ENVIO: if (div == CLK_DIV - 1) begin\n                div <= 0;\n                if (!sclk_q) begin                // subida: el DAC no lee aqui; pasa al bit siguiente\n                    sclk_q <= 1;                  // (la primera subida no mueve nada: DB15 ya esta en DIN)\n                    if (bit_cnt != 0) begin sa <= sa << 1; sb <= sb << 1; end\n                end else begin                  // bajada: el DAC lee DINA y DINB\n                    sclk_q <= 0;\n                    bit_cnt <= bit_cnt + 1;\n                    if (bit_cnt == 15) estado <= FIN;   // fue la 16a bajada: el DAC ya actualizo\n                end\n            end else div <= div + 1;\n            FIN:   begin sync_n_q <= 1; estado <= PAUSA; end   // SYNC sube 1 ciclo despues de la 16a bajada\n            PAUSA: estado <= CARGA;                          // SYNC en alto 2 ciclos = 167 ns (min 20 ns)\n        endcase\n    end"
              },
              "position": {
                "x": 256,
                "y": 0
              },
              "size": {
                "width": 736,
                "height": 448
              }
            }
          ],
          "wires": [
            {
              "source": {
                "block": "838a4472-d19c-5f75-bfe8-27ac249b7945",
                "port": "out"
              },
              "target": {
                "block": "896cfc53-8920-5d9e-b65e-cc0db1bc324c",
                "port": "clk"
              }
            },
            {
              "source": {
                "block": "5a42ddf2-f1af-5ed4-9dac-8dea67c7e790",
                "port": "out"
              },
              "target": {
                "block": "896cfc53-8920-5d9e-b65e-cc0db1bc324c",
                "port": "valor_a"
              },
              "size": 12
            },
            {
              "source": {
                "block": "50767536-884d-59e9-b113-1fc048249d08",
                "port": "out"
              },
              "target": {
                "block": "896cfc53-8920-5d9e-b65e-cc0db1bc324c",
                "port": "valor_b"
              },
              "size": 12
            },
            {
              "source": {
                "block": "896cfc53-8920-5d9e-b65e-cc0db1bc324c",
                "port": "sync_n"
              },
              "target": {
                "block": "202ad69c-37f4-5b28-b456-8263d1b015e7",
                "port": "in"
              }
            },
            {
              "source": {
                "block": "896cfc53-8920-5d9e-b65e-cc0db1bc324c",
                "port": "sclk"
              },
              "target": {
                "block": "b168c947-a07a-5e75-8802-59730f68bd29",
                "port": "in"
              }
            },
            {
              "source": {
                "block": "896cfc53-8920-5d9e-b65e-cc0db1bc324c",
                "port": "dina"
              },
              "target": {
                "block": "fc97963c-7f8d-57e0-a940-ed17db577da7",
                "port": "in"
              }
            },
            {
              "source": {
                "block": "896cfc53-8920-5d9e-b65e-cc0db1bc324c",
                "port": "dinb"
              },
              "target": {
                "block": "3c5a9514-53a4-55b7-b83d-e241df1a5090",
                "port": "in"
              }
            },
            {
              "source": {
                "block": "098fc392-2da6-5cdf-a30a-fa69ef3aa22f",
                "port": "constant-out"
              },
              "target": {
                "block": "896cfc53-8920-5d9e-b65e-cc0db1bc324c",
                "port": "CLK_DIV"
              }
            }
          ]
        }
      }
    },
    "b6f8a0da0b9735b5b7b8a0a96bf26003dece2ddb": {
      "package": {
        "name": "sigma_delta",
        "version": "1.0",
        "description": "sigma_delta: salida analogica sin chip DAC (Paso 9B.3) con el modulador de 2o orden del profesor",
        "author": "Mechproj",
        "image": ""
      },
      "design": {
        "graph": {
          "blocks": [
            {
              "id": "a041af36-0cea-595b-98ca-99f5058aaf70",
              "type": "basic.input",
              "data": {
                "name": "clk",
                "pins": [
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 0
              }
            },
            {
              "id": "a5b75ebc-21be-561f-86a5-7288e730bed0",
              "type": "basic.input",
              "data": {
                "name": "x",
                "range": "[11:0]",
                "pins": [
                  {
                    "index": "11",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "10",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "9",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "8",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 64
              }
            },
            {
              "id": "248696ab-362a-53f4-92a3-580ca537c4b8",
              "type": "basic.output",
              "data": {
                "name": "salida",
                "pins": [
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true
              },
              "position": {
                "x": 1088,
                "y": 0
              }
            },
            {
              "id": "9f5b38c8-a1c8-5586-a1e4-4db36ce689ec",
              "type": "basic.code",
              "data": {
                "ports": {
                  "in": [
                    {
                      "name": "clk"
                    },
                    {
                      "name": "x",
                      "range": "[11:0]",
                      "size": 12
                    }
                  ],
                  "out": [
                    {
                      "name": "salida"
                    }
                  ]
                },
                "params": [],
                "code": "// Copia de rtl/blocks/sigma_delta.v: el .v manda (si cambia, correr tools/generar_icestudio.py)\n    wire signed [17:0] d = ($signed({6'd0, x}) - 18'sd2048) <<< 5;\n    v_fpga_fpt2p16_2o_sdm u_sdm (.d_o(salida), .clk_i(clk), .ce_i(1'b1), .d_i(d), .rstb_i(1'b1));\nendmodule   // cierra este bloque; los submodulos que usa van despues\n\n// ---- submodulo: rtl/blocks/v_fpga_fpt2p16_2o_sdm.v ----\n// v_fpga_fpt2p16_2o_sdm: modulador sigma-delta de 2o orden del profesor (v_blinky_example.v,\n// 04.11.2026), sin cambios salvo los integradores con saturacion (CORREGIDO (6)).\n// Entrada d_i: Q2.16 con signo (65536 = 1.0), rango util -1.0 .. +1.0 -> proporcion de unos (d+1)/2.\n// Ruido conformado con NTF = (1 - z^-1)^2 (ganancias 1/4, 1/2 y realimentacion 1/4).\nmodule v_fpga_fpt2p16_2o_sdm\n(\n  output wire d_o,\n  input wire clk_i,\n  input wire ce_i,\n  input wire [17:0] d_i,\n  input wire rstb_i\n);\n\n\n  wire signed [35:0] Gain_cast;  // sfix36_En18\n  wire signed [17:0] Gain_out1;  // sfix18_En16\n  wire signed [17:0] Constant2_out1;  // sfix18_En16\n  wire signed [17:0] Constant1_out1;  // sfix18_En16\n  wire signed [17:0] Constant_out1;  // sfix18_En16\n  wire signed [17:0] Switch_out1;  // sfix18_En16\n  wire signed [35:0] Gain3_cast;  // sfix36_En34\n  wire signed [17:0] Gain3_out1;  // sfix18_En16\n  wire signed [35:0] Gain1_cast;  // sfix36_En18\n  wire signed [17:0] Gain1_out1;  // sfix18_En16\n  wire signed [17:0] Add_out1;  // sfix18_En16\n  reg signed [17:0] Discrete_Time_Integrator_x_reg;  // sfix18_En16\n \n  wire signed [17:0] Discrete_Time_Integrator_u_add;  // sfix18_En16\n  wire signed [35:0] Gain2_cast;  // sfix36_En33\n  wire signed [17:0] Gain2_out1;  // sfix18_En16\n  wire signed [17:0] Add1_out1;  // sfix18_En16\n  reg signed [17:0] Discrete_Time_Integrator1_x_reg;  // sfix18_En16\n  wire signed [17:0] Discrete_Time_Integrator1_u_add;  // sfix18_En16\n  initial begin\n     Discrete_Time_Integrator_x_reg=0;\n     Discrete_Time_Integrator1_x_reg=0;\n  end\n\n\n  assign Gain_cast = {{18{d_i[17]}}, d_i};\n  assign Gain_out1 = Gain_cast[19:2];\n  assign Constant2_out1 = 18'sb110000000000000000;\n  assign Constant1_out1 = 18'sb010000000000000000;\n\n  assign Constant_out1 = 18'sb000000000000000000;\n  assign Gain3_cast = {{2{Switch_out1[17]}}, {Switch_out1, 16'b0000000000000000}};\n  assign Gain3_out1 = Gain3_cast[35:18];\n  assign Switch_out1 = (d_o == 1'b0 ? Constant2_out1 :\n              Constant1_out1);\n  assign Gain1_cast = {{18{Switch_out1[17]}}, Switch_out1};\n  assign Gain1_out1 = Gain1_cast[19:2];\n  assign Add_out1 = Gain_out1 - Gain1_out1;\n  // CORREGIDO (6): integradores con saturacion. Antes desbordaban (vuelta de -2 a +2) con\n  // |d_i| > ~0.93 y la salida se quedaba en ~50 % aunque se pidiera casi el maximo.\n  wire signed [18:0] int0_sum = {Discrete_Time_Integrator_x_reg[17], Discrete_Time_Integrator_x_reg}\n                              + {Add_out1[17], Add_out1};\n  assign Discrete_Time_Integrator_u_add = (int0_sum >  19'sd131071) ?  18'sd131071 :\n                                          (int0_sum < -19'sd131072) ? -18'sd131072 : int0_sum[17:0];\n\n  always @(posedge clk_i or negedge rstb_i)\n    begin : Discrete_Time_Integrator_reg_process\n      if (!rstb_i) begin\n        Discrete_Time_Integrator_x_reg <= 18'sb000000000000000000;\n      end\n      else begin\n        if (ce_i) begin\n          Discrete_Time_Integrator_x_reg <= Discrete_Time_Integrator_u_add;\n        end\n      end\n    end\n  assign Gain2_cast = {{2{Discrete_Time_Integrator_x_reg[17]}}, {Discrete_Time_Integrator_x_reg, 16'b0000000000000000}};\n  assign Gain2_out1 = Gain2_cast[34:17];\n  assign Add1_out1 = Gain2_out1 - Gain3_out1;\n  wire signed [18:0] int1_sum = {Discrete_Time_Integrator1_x_reg[17], Discrete_Time_Integrator1_x_reg}\n                              + {Add1_out1[17], Add1_out1};\n  assign Discrete_Time_Integrator1_u_add = (int1_sum >  19'sd131071) ?  18'sd131071 :\n                                           (int1_sum < -19'sd131072) ? -18'sd131072 : int1_sum[17:0];\n\n  always @(posedge clk_i or negedge rstb_i)\n    begin : Discrete_Time_Integrator1_reg_process\n      if (!rstb_i) begin\n        Discrete_Time_Integrator1_x_reg <= 18'sb000000000000000000;\n      end\n      else begin\n        if (ce_i) begin\n          Discrete_Time_Integrator1_x_reg <= Discrete_Time_Integrator1_u_add;\n        end\n      end\n    end\n  \n  // assign d_o = Discrete_Time_Integrator1_x_reg > Constant_out1;\n \n  assign d_o = ~Discrete_Time_Integrator1_x_reg[17];"
              },
              "position": {
                "x": 256,
                "y": 0
              },
              "size": {
                "width": 736,
                "height": 448
              }
            }
          ],
          "wires": [
            {
              "source": {
                "block": "a041af36-0cea-595b-98ca-99f5058aaf70",
                "port": "out"
              },
              "target": {
                "block": "9f5b38c8-a1c8-5586-a1e4-4db36ce689ec",
                "port": "clk"
              }
            },
            {
              "source": {
                "block": "a5b75ebc-21be-561f-86a5-7288e730bed0",
                "port": "out"
              },
              "target": {
                "block": "9f5b38c8-a1c8-5586-a1e4-4db36ce689ec",
                "port": "x"
              },
              "size": 12
            },
            {
              "source": {
                "block": "9f5b38c8-a1c8-5586-a1e4-4db36ce689ec",
                "port": "salida"
              },
              "target": {
                "block": "248696ab-362a-53f4-92a3-580ca537c4b8",
                "port": "in"
              }
            }
          ]
        }
      }
    },
    "11e523fb043309068dc545c1852bb264faa02f15": {
      "package": {
        "name": "spi_stream",
        "version": "1.0",
        "description": "spi_stream: SPI esclavo (modo 0) con la Raspberry Pi, en los dos sentidos (Paso 8).",
        "author": "Mechproj",
        "image": ""
      },
      "design": {
        "graph": {
          "blocks": [
            {
              "id": "a73a4ffd-494c-53c1-af85-18f36b7b387a",
              "type": "basic.input",
              "data": {
                "name": "clk",
                "pins": [
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 0
              }
            },
            {
              "id": "78dad3e4-cc42-598c-8c09-f9df181b7227",
              "type": "basic.input",
              "data": {
                "name": "sck",
                "pins": [
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 64
              }
            },
            {
              "id": "b6be4459-bdca-5675-8f58-c7f60143f535",
              "type": "basic.input",
              "data": {
                "name": "cs_n",
                "pins": [
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 128
              }
            },
            {
              "id": "069cc191-99ef-508e-9faa-3303e6a981b7",
              "type": "basic.input",
              "data": {
                "name": "mosi",
                "pins": [
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 192
              }
            },
            {
              "id": "1eac7baf-33e6-559c-9818-270e693c84ba",
              "type": "basic.input",
              "data": {
                "name": "datos",
                "range": "[191:0]",
                "pins": [
                  {
                    "index": "191",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "190",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "189",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "188",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "187",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "186",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "185",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "184",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "183",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "182",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "181",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "180",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "179",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "178",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "177",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "176",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "175",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "174",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "173",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "172",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "171",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "170",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "169",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "168",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "167",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "166",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "165",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "164",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "163",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "162",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "161",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "160",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "159",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "158",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "157",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "156",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "155",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "154",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "153",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "152",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "151",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "150",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "149",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "148",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "147",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "146",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "145",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "144",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "143",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "142",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "141",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "140",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "139",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "138",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "137",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "136",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "135",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "134",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "133",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "132",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "131",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "130",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "129",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "128",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "127",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "126",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "125",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "124",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "123",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "122",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "121",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "120",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "119",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "118",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "117",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "116",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "115",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "114",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "113",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "112",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "111",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "110",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "109",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "108",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "107",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "106",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "105",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "104",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "103",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "102",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "101",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "100",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "99",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "98",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "97",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "96",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "95",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "94",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "93",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "92",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "91",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "90",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "89",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "88",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "87",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "86",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "85",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "84",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "83",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "82",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "81",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "80",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "79",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "78",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "77",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "76",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "75",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "74",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "73",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "72",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "71",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "70",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "69",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "68",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "67",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "66",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "65",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "64",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "63",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "62",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "61",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "60",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "59",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "58",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "57",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "56",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "55",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "54",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "53",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "52",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "51",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "50",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "49",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "48",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "47",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "46",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "45",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "44",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "43",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "42",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "41",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "40",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "39",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "38",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "37",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "36",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "35",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "34",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "33",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "32",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "31",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "30",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "29",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "28",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "27",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "26",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "25",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "24",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "23",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "22",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "21",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "20",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "19",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "18",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "17",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "16",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "15",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "14",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "13",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "12",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "11",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "10",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "9",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "8",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true,
                "clock": false,
                "isParametric": false
              },
              "position": {
                "x": 0,
                "y": 256
              }
            },
            {
              "id": "6b731e66-5c40-5f7a-b8a1-a41805cb744d",
              "type": "basic.output",
              "data": {
                "name": "miso",
                "pins": [
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true
              },
              "position": {
                "x": 1088,
                "y": 0
              }
            },
            {
              "id": "1e1ffe3c-cc79-5a97-a99f-39563b6af10f",
              "type": "basic.output",
              "data": {
                "name": "rx0",
                "range": "[15:0]",
                "pins": [
                  {
                    "index": "15",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "14",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "13",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "12",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "11",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "10",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "9",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "8",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true
              },
              "position": {
                "x": 1088,
                "y": 64
              }
            },
            {
              "id": "7c48a686-8e99-587e-a81a-7fc896e01cb7",
              "type": "basic.output",
              "data": {
                "name": "rx1",
                "range": "[15:0]",
                "pins": [
                  {
                    "index": "15",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "14",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "13",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "12",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "11",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "10",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "9",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "8",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "7",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "6",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "5",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "4",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "3",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "2",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "1",
                    "name": "NULL",
                    "value": "NULL"
                  },
                  {
                    "index": "0",
                    "name": "NULL",
                    "value": "NULL"
                  }
                ],
                "virtual": true
              },
              "position": {
                "x": 1088,
                "y": 128
              }
            },
            {
              "id": "c95e9089-8290-5c67-8111-7d4519960ece",
              "type": "basic.constant",
              "data": {
                "name": "PALABRAS",
                "value": "12",
                "local": false
              },
              "position": {
                "x": 296,
                "y": -168
              }
            },
            {
              "id": "71f5a78c-21a1-58a1-8a8b-ace84daeaa0e",
              "type": "basic.code",
              "data": {
                "ports": {
                  "in": [
                    {
                      "name": "clk"
                    },
                    {
                      "name": "sck"
                    },
                    {
                      "name": "cs_n"
                    },
                    {
                      "name": "mosi"
                    },
                    {
                      "name": "datos",
                      "range": "[191:0]",
                      "size": 192
                    }
                  ],
                  "out": [
                    {
                      "name": "miso"
                    },
                    {
                      "name": "rx0",
                      "range": "[15:0]",
                      "size": 16
                    },
                    {
                      "name": "rx1",
                      "range": "[15:0]",
                      "size": 16
                    }
                  ]
                },
                "params": [
                  {
                    "name": "PALABRAS"
                  }
                ],
                "code": "// Copia de rtl/blocks/spi_stream.v: el .v manda (si cambia, correr tools/generar_icestudio.py)\nreg [15:0] rx0_q = 16'd512;\nassign rx0 = rx0_q;\nreg [15:0] rx1_q = 16'd512;\nassign rx1 = rx1_q;\n    reg [2:0] sck_s = 0, cs_s = 3'b111, mosi_s = 0;\n    always @(posedge clk) begin\n        sck_s  <= {sck_s[1:0],  sck};\n        cs_s   <= {cs_s[1:0],   cs_n};\n        mosi_s <= {mosi_s[1:0], mosi};\n    end\n    wire sck_baja = (sck_s[2:1] == 2'b10);\n    wire sck_sube = (sck_s[2:1] == 2'b01);\n    wire cs_sube  = (cs_s[2:1]  == 2'b01);\n    wire activo   = !cs_s[1];\n\n    // ---- salida hacia la Pi ----\n    reg [16*PALABRAS-1:0] sr = 0;\n    assign miso = sr[16*PALABRAS-1];                 // bit mas alto primero\n    integer i;\n    always @(posedge clk) begin\n        if (!activo)                                 // con CS en alto la foto se recarga siempre:\n            for (i = 0; i < PALABRAS; i = i + 1)     // al bajar CS el primer bit ya esta en MISO\n                sr[16*(PALABRAS-1-i) +: 16] <= datos[16*i +: 16];   // (palabra 0 hasta arriba)\n        else if (sck_baja)\n            sr <= sr << 1;                           // en modo 0 el dato cambia en la bajada\n    end\n\n    // ---- entrada desde la Pi ----\n    reg [47:0] rin = 0;\n    reg [5:0]  n   = 0;                              // bits recibidos (se detiene en 48)\n    always @(posedge clk) begin\n        if (!activo) n <= 0;                         // CS en alto: lista para la siguiente\n        else if (sck_sube && n < 48) begin           // en modo 0 se lee en la subida\n            rin <= {rin[46:0], mosi_s[1]};\n            n   <= n + 1;\n        end\n        if (cs_sube && n == 48 && rin[47:32] == 16'h5A5A) begin\n            rx0_q <= rin[31:16];\n            rx1_q <= rin[15:0];\n        end\n    end"
              },
              "position": {
                "x": 256,
                "y": 0
              },
              "size": {
                "width": 736,
                "height": 448
              }
            }
          ],
          "wires": [
            {
              "source": {
                "block": "a73a4ffd-494c-53c1-af85-18f36b7b387a",
                "port": "out"
              },
              "target": {
                "block": "71f5a78c-21a1-58a1-8a8b-ace84daeaa0e",
                "port": "clk"
              }
            },
            {
              "source": {
                "block": "78dad3e4-cc42-598c-8c09-f9df181b7227",
                "port": "out"
              },
              "target": {
                "block": "71f5a78c-21a1-58a1-8a8b-ace84daeaa0e",
                "port": "sck"
              }
            },
            {
              "source": {
                "block": "b6be4459-bdca-5675-8f58-c7f60143f535",
                "port": "out"
              },
              "target": {
                "block": "71f5a78c-21a1-58a1-8a8b-ace84daeaa0e",
                "port": "cs_n"
              }
            },
            {
              "source": {
                "block": "069cc191-99ef-508e-9faa-3303e6a981b7",
                "port": "out"
              },
              "target": {
                "block": "71f5a78c-21a1-58a1-8a8b-ace84daeaa0e",
                "port": "mosi"
              }
            },
            {
              "source": {
                "block": "1eac7baf-33e6-559c-9818-270e693c84ba",
                "port": "out"
              },
              "target": {
                "block": "71f5a78c-21a1-58a1-8a8b-ace84daeaa0e",
                "port": "datos"
              },
              "size": 192
            },
            {
              "source": {
                "block": "71f5a78c-21a1-58a1-8a8b-ace84daeaa0e",
                "port": "miso"
              },
              "target": {
                "block": "6b731e66-5c40-5f7a-b8a1-a41805cb744d",
                "port": "in"
              }
            },
            {
              "source": {
                "block": "71f5a78c-21a1-58a1-8a8b-ace84daeaa0e",
                "port": "rx0"
              },
              "target": {
                "block": "1e1ffe3c-cc79-5a97-a99f-39563b6af10f",
                "port": "in"
              },
              "size": 16
            },
            {
              "source": {
                "block": "71f5a78c-21a1-58a1-8a8b-ace84daeaa0e",
                "port": "rx1"
              },
              "target": {
                "block": "7c48a686-8e99-587e-a81a-7fc896e01cb7",
                "port": "in"
              },
              "size": 16
            },
            {
              "source": {
                "block": "c95e9089-8290-5c67-8111-7d4519960ece",
                "port": "constant-out"
              },
              "target": {
                "block": "71f5a78c-21a1-58a1-8a8b-ace84daeaa0e",
                "port": "PALABRAS"
              }
            }
          ]
        }
      }
    }
  },
  "settings": {
    "version": 1,
    "tools": {
      "verify": {
        "override": false,
        "relaxRealToInt": false,
        "relaxIoPrimitives": false,
        "allowLogicLoops": false,
        "verilatorFlags": ""
      },
      "build": {
        "override": false,
        "yosysFlags": "",
        "nextpnrFlags": ""
      },
      "upload": {
        "override": false
      }
    }
  }
}
