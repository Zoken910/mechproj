{
  "version": "1.2",
  "package": {
    "name": "dac_pmodda2",
    "version": "1.0",
    "description": "dac_pmodda2: driver del PmodDA2 (dos DAC121S101 de 12 bits con SYNC y SCLK compartidos).",
    "author": "Mechproj",
    "image": ""
  },
  "design": {
    "board": "alhambra-ii",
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
