{
  "version": "1.2",
  "package": {
    "name": "sigma_delta",
    "version": "1.0",
    "description": "sigma_delta: salida analogica sin chip DAC (Paso 9B.3) con el modulador de 2o orden del profesor",
    "author": "Mechproj",
    "image": ""
  },
  "design": {
    "board": "alhambra-ii",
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
