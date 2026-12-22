{
  "version": "1.2",
  "package": {
    "name": "adc_xadc",
    "version": "1.0",
    "description": "ADC integrado de la FPGA (XADC) en los pines analogicos de la CMOD A7. Reemplaza al AD7606 (22.12.2026).",
    "author": "Mechproj",
    "image": ""
  },
  "design": {
    "board": "alhambra-ii",
    "graph": {
      "blocks": [
        {
          "id": "02abc140-9f7a-5b46-9a88-55fd094c5a2b",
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
          "id": "004e35a6-63be-54ae-ae2f-619fdf3cc3be",
          "type": "basic.input",
          "data": {
            "name": "ain_p",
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
            "y": 64
          }
        },
        {
          "id": "da90d015-70cb-5b56-b472-8c127411456e",
          "type": "basic.input",
          "data": {
            "name": "ain_n",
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
            "y": 128
          }
        },
        {
          "id": "56f261de-11b1-54da-b84e-d77a444a63ad",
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
            "y": 0
          }
        },
        {
          "id": "50c6339a-a103-5e7d-bec6-89a82ae02f7b",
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
            "y": 64
          }
        },
        {
          "id": "665c0917-71c4-5bfe-a48b-c74386e989ec",
          "type": "basic.constant",
          "data": {
            "name": "PERIODO",
            "value": "1200",
            "local": false
          },
          "position": {
            "x": 296,
            "y": -168
          }
        },
        {
          "id": "5e9703e5-7ac7-512e-87fd-f1e8ecad200c",
          "type": "basic.code",
          "data": {
            "ports": {
              "in": [
                {
                  "name": "clk"
                },
                {
                  "name": "ain_p",
                  "range": "[1:0]",
                  "size": 2
                },
                {
                  "name": "ain_n",
                  "range": "[1:0]",
                  "size": 2
                }
              ],
              "out": [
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
                "name": "PERIODO"
              }
            ],
            "code": "// Copia de rtl/blocks/adc_xadc.v: el .v manda (si cambia, correr tools/generar_icestudio.py)\nreg [127:0] valores_q = 0;\nassign valores = valores_q;\nreg nueva_q = 0;\nassign nueva = nueva_q;\n    (* keep *) IBUF pad_p0 (.I(ain_p[0]), .O());\n    (* keep *) IBUF pad_n0 (.I(ain_n[0]), .O());\n    (* keep *) IBUF pad_p1 (.I(ain_p[1]), .O());\n    (* keep *) IBUF pad_n1 (.I(ain_n[1]), .O());\n\n    wire        eos, drdy;\n    wire [15:0] dato;                   // resultado de 12 bits en [15:4]\n    reg         den = 0;\n    reg  [6:0]  dir = 7'h14;            // registro que se lee: 0x14 = VAUX4, 0x1C = VAUX12\n    XADC #(.INIT_40(16'h0000),          // sin promedio interno, entradas unipolares\n           .INIT_41(16'h21AF),          // secuencia continua, calibracion aplicada, alarmas apagadas\n           .INIT_42(16'h0200),          // reloj del ADC = clk / 2\n           .INIT_48(16'h0000),          // la secuencia: ningun canal interno...\n           .INIT_49(16'h1010),          // ...solo VAUX4 y VAUX12\n           .INIT_4F(16'h1010))          // adquisicion larga en los dos (menos mezcla entre canales)\n        u_xadc (.DCLK(clk), .DADDR(dir), .DEN(den), .DI(16'd0), .DWE(1'b0), .DO(dato), .DRDY(drdy),\n                .EOS(eos), .RESET(1'b0), .CONVST(1'b0), .CONVSTCLK(1'b0),\n                .VP(1'b0), .VN(1'b0), .VAUXP(16'd0), .VAUXN(16'd0),\n                .EOC(), .BUSY(), .CHANNEL(), .ALM(), .OT(), .MUXADDR(),\n                .JTAGBUSY(), .JTAGLOCKED(), .JTAGMODIFIED());\n\n    function [15:0] a_codigo(input [13:0] suma);           // suma * 85 / 64, redondeado\n        reg [21:0] x5, x85;\n        begin\n            x5  = suma + {suma, 2'b00};\n            x85 = x5 + {x5, 4'b0000} + 22'd32;\n            a_codigo = x85[21:6];\n        end\n    endfunction\n\n    localparam ESPERA = 0, LEE_0 = 1, PIDE_1 = 2, LEE_1 = 3;\n    reg [1:0]  estado = ESPERA;\n    reg [10:0] t      = 0;              // cuenta el periodo de muestreo\n    reg [2:0]  n      = 0;              // parejas juntadas en este periodo (0 a 4)\n    reg [13:0] suma_0 = 0, suma_1 = 0;  // 4 x 4095 = 16 380\n\n    always @(posedge clk) begin\n        nueva_q <= 0;\n        den   <= 0;\n        t     <= (t == PERIODO - 1) ? 0 : t + 1;\n        case (estado)\n            ESPERA: if (eos && n < 4) begin dir <= 7'h14; den <= 1; estado <= LEE_0; end\n            LEE_0:  if (drdy) begin suma_0 <= suma_0 + dato[15:4]; dir <= 7'h1C; estado <= PIDE_1; end\n            PIDE_1: begin den <= 1; estado <= LEE_1; end   // un ciclo despues: DRDY ya bajo\n            LEE_1:  if (drdy) begin suma_1 <= suma_1 + dato[15:4]; n <= n + 1; estado <= ESPERA; end\n        endcase\n        if (t == PERIODO - 1) begin                        // fin del periodo: sacar y empezar de nuevo\n            if (n == 4) begin\n                valores_q <= {96'd0, a_codigo(suma_1), a_codigo(suma_0)};\n                nueva_q   <= 1;\n            end\n            n <= 0; suma_0 <= 0; suma_1 <= 0; estado <= ESPERA;\n        end\n    end"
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
            "block": "02abc140-9f7a-5b46-9a88-55fd094c5a2b",
            "port": "out"
          },
          "target": {
            "block": "5e9703e5-7ac7-512e-87fd-f1e8ecad200c",
            "port": "clk"
          }
        },
        {
          "source": {
            "block": "004e35a6-63be-54ae-ae2f-619fdf3cc3be",
            "port": "out"
          },
          "target": {
            "block": "5e9703e5-7ac7-512e-87fd-f1e8ecad200c",
            "port": "ain_p"
          },
          "size": 2
        },
        {
          "source": {
            "block": "da90d015-70cb-5b56-b472-8c127411456e",
            "port": "out"
          },
          "target": {
            "block": "5e9703e5-7ac7-512e-87fd-f1e8ecad200c",
            "port": "ain_n"
          },
          "size": 2
        },
        {
          "source": {
            "block": "5e9703e5-7ac7-512e-87fd-f1e8ecad200c",
            "port": "valores"
          },
          "target": {
            "block": "56f261de-11b1-54da-b84e-d77a444a63ad",
            "port": "in"
          },
          "size": 128
        },
        {
          "source": {
            "block": "5e9703e5-7ac7-512e-87fd-f1e8ecad200c",
            "port": "nueva"
          },
          "target": {
            "block": "50c6339a-a103-5e7d-bec6-89a82ae02f7b",
            "port": "in"
          }
        },
        {
          "source": {
            "block": "665c0917-71c4-5bfe-a48b-c74386e989ec",
            "port": "constant-out"
          },
          "target": {
            "block": "5e9703e5-7ac7-512e-87fd-f1e8ecad200c",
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
