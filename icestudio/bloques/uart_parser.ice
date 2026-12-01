{
  "version": "1.2",
  "package": {
    "name": "uart_parser",
    "version": "1.0",
    "description": "uart_parser: bloque \"UART parser\" (reunion con el profe del 17.11.2026).",
    "author": "Mechproj",
    "image": ""
  },
  "design": {
    "board": "alhambra-ii",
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
  },
  "dependencies": {},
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
