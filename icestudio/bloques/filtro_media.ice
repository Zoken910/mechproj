{
  "version": "1.2",
  "package": {
    "name": "filtro_media",
    "version": "1.0",
    "description": "filtro_media: promedio movil de 2^LOG2N muestras (Paso 9.2). Formato de la cadena (512 = 0 V).",
    "author": "Mechproj",
    "image": ""
  },
  "design": {
    "board": "alhambra-ii",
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
