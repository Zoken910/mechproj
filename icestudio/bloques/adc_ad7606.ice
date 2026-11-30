{
  "version": "1.2",
  "package": {
    "name": "adc_ad7606",
    "version": "1.0",
    "description": "AD7606 en modo serie (pin SER/PAR/BYTE SEL en alto en el modulo).",
    "author": "Mechproj",
    "image": ""
  },
  "design": {
    "board": "alhambra-ii",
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
