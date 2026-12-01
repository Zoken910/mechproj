{
  "version": "1.2",
  "package": {
    "name": "uart_rx",
    "version": "1.0",
    "description": "uart_rx: recibe bytes por UART (1 inicio, 8 datos LSB primero, 1 parada)",
    "author": "Mechproj",
    "image": ""
  },
  "design": {
    "board": "alhambra-ii",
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
