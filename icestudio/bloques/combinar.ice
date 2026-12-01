{
  "version": "1.2",
  "package": {
    "name": "combinar",
    "version": "1.0",
    "description": "combinar: bloque \"combine\" de la cadena (Paso 9B.2, pedido por el profe el 27.10 y el 17.11).",
    "author": "Mechproj",
    "image": ""
  },
  "design": {
    "board": "alhambra-ii",
    "graph": {
      "blocks": [
        {
          "id": "e48630b7-d8ac-5d65-b618-e664ac490279",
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
          "id": "2720e380-fbe7-50e8-99ff-953b17886397",
          "type": "basic.input",
          "data": {
            "name": "a",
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
            "y": 64
          }
        },
        {
          "id": "1306be4f-1e9d-5a2e-8b9e-a3e849bca63c",
          "type": "basic.input",
          "data": {
            "name": "b",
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
          "id": "b0733e63-6b2d-5da8-aa6e-a51145756217",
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
          "id": "8e48ab72-1d63-556a-9190-5367beb6efe7",
          "type": "basic.constant",
          "data": {
            "name": "OP",
            "value": "2",
            "local": false
          },
          "position": {
            "x": 296,
            "y": -168
          }
        },
        {
          "id": "f75e4d91-75d2-55f1-afa7-0a48088042ae",
          "type": "basic.code",
          "data": {
            "ports": {
              "in": [
                {
                  "name": "clk"
                },
                {
                  "name": "a",
                  "range": "[9:0]",
                  "size": 10
                },
                {
                  "name": "b",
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
                "name": "OP"
              }
            ],
            "code": "// Copia de rtl/blocks/combinar.v: el .v manda (si cambia, correr tools/generar_icestudio.py)\nreg [9:0] y_q = 10'd512;\nassign y = y_q;\n    // cadena -> Q2.16: 512 = 0, 1023 = +511/512, 0 = -1.0 (x 128)\n    wire signed [10:0] da = $signed({1'b0, a}) - 11'sd512;\n    wire signed [10:0] db = $signed({1'b0, b}) - 11'sd512;\n    wire signed [17:0] sa = da <<< 7;\n    wire signed [17:0] sb = db <<< 7;\n    localparam [2:0] CODIGO = OP;\n    wire signed [17:0] r;\n    signalcombiner u_profe (.sig1(sa), .sig2(sb), .op(CODIGO), .clk(clk), .ce(1'b1), .rst(1'b0), .out(r));\n\n    // Q2.16 -> cadena (/128) y_q recorte; el producto queda a x b / 512 en unidades de la cadena\n    wire signed [18:0] v = 19'sd512 + (r >>> 7);\n    always @(posedge clk)\n        if      (v < 0)    y_q <= 10'd0;\n        else if (v > 1023) y_q <= 10'd1023;\n        else               y_q <= v[9:0];\nendmodule   // cierra este bloque; los submodulos que usa van despues\n\n// ---- submodulo: rtl/blocks/signalcombiner.v ----\n// signalcombiner: combinador de senales del profesor (proyecto Vivado_Artix7_2025_06_24),\n// corregido. Lo usa combinar.v (bloque \"combine\" de la cadena). Formato Q2.16 con signo\n// (65536 = 1.0, rango -2.0 .. +1.99998).\n//   op: 000 = sig1, 001 = sig2, 010 = sig1 + sig2, 011 = sig1 - sig2, 100 = sig1 x sig2\n// Errores comprobados simulando el original sin cambios:\n// CORREGIDO (C1): la suma y la resta se hacian en 18 bits y, al pasar de +-2.0, daban la vuelta\n//   (1.5 + 1.5 salia -1.0). Ahora se calculan con un bit mas y se saturan.\n// CORREGIDO (C2): el producto tomaba {product[35], product[32], product[31:16]}: bien mientras\n//   |sig1 x sig2| < 2.0, pero con resultados mayores salia cualquier cosa (-2.0 x -2.0 daba 0). Ahora se toma product >>> 16 y se satura.\n// ADAPTADO: reset sincrono (en este proyecto no hay reset global; el top lo deja en 0).\nmodule signalcombiner (\n    input  wire signed [17:0] sig1,      // primera senal\n    input  wire signed [17:0] sig2,      // segunda senal\n    input  wire        [2:0]  op,        // operacion (ver arriba)\n    input  wire               clk,       // reloj del sistema (12 MHz)\n    input  wire               ce,        // clock enable\n    input  wire               rst,       // reset sincrono\n    output reg  signed [17:0] out = 18'sd0\n);\n    localparam signed [21:0] MAXIMO = 22'sd131071, MINIMO = -22'sd131072;\n\n    wire signed [35:0] product    = sig1 * sig2;\n    wire signed [21:0] sum        = sig1 + sig2;           // CORREGIDO (C1): sin vuelta\n    wire signed [21:0] difference = sig1 - sig2;\n    wire signed [21:0] prod_q216  = product >>> 16;        // CORREGIDO (C2): Q4.32 -> Q2.16 (+-4.0 cabe)\n\n    function signed [17:0] saturar(input signed [21:0] x);\n        saturar = (x > MAXIMO) ? 18'sd131071 : (x < MINIMO) ? -18'sd131072 : x[17:0];\n    endfunction\n\n    always @(posedge clk) begin\n        if (rst)\n            out <= 18'sd0;\n        else if (ce) begin\n            case (op)\n                3'b000:  out <= sig1;                      // solo sig1\n                3'b001:  out <= sig2;                      // solo sig2\n                3'b010:  out <= saturar(sum);              // suma\n                3'b011:  out <= saturar(difference);       // resta\n                3'b100:  out <= saturar(prod_q216);        // producto\n                default: out <= sig1;\n            endcase\n        end\n    end"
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
            "block": "e48630b7-d8ac-5d65-b618-e664ac490279",
            "port": "out"
          },
          "target": {
            "block": "f75e4d91-75d2-55f1-afa7-0a48088042ae",
            "port": "clk"
          }
        },
        {
          "source": {
            "block": "2720e380-fbe7-50e8-99ff-953b17886397",
            "port": "out"
          },
          "target": {
            "block": "f75e4d91-75d2-55f1-afa7-0a48088042ae",
            "port": "a"
          },
          "size": 10
        },
        {
          "source": {
            "block": "1306be4f-1e9d-5a2e-8b9e-a3e849bca63c",
            "port": "out"
          },
          "target": {
            "block": "f75e4d91-75d2-55f1-afa7-0a48088042ae",
            "port": "b"
          },
          "size": 10
        },
        {
          "source": {
            "block": "f75e4d91-75d2-55f1-afa7-0a48088042ae",
            "port": "y"
          },
          "target": {
            "block": "b0733e63-6b2d-5da8-aa6e-a51145756217",
            "port": "in"
          },
          "size": 10
        },
        {
          "source": {
            "block": "8e48ab72-1d63-556a-9190-5367beb6efe7",
            "port": "constant-out"
          },
          "target": {
            "block": "f75e4d91-75d2-55f1-afa7-0a48088042ae",
            "port": "OP"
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
