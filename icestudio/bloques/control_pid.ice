{
  "version": "1.2",
  "package": {
    "name": "control_pid",
    "version": "1.0",
    "description": "control_pid: bloque \"PID\" (reunion con el profe del 17.11.2026). Reemplaza al control_p de la",
    "author": "Mechproj",
    "image": ""
  },
  "design": {
    "board": "alhambra-ii",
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
