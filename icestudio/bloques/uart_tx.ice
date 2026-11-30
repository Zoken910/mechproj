{
  "version": "1.2",
  "package": {
    "name": "uart_tx",
    "version": "1.0",
    "description": "uart_tx: manda un byte por UART (1 inicio, 8 datos LSB primero, 1 parada)",
    "author": "Mechproj",
    "image": ""
  },
  "design": {
    "board": "alhambra-ii",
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
