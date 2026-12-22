// Modelo de simulacion del XADC (y del IBUF) de la FPGA, para adc_xadc.v. Solo para iverilog: yosys ya
// conoce las dos primitivas. Hace lo que usa este proyecto, segun UG480 (manual del XADC de AMD):
//   - secuencia continua VAUX4 -> VAUX12; cada conversion son 22 ciclos del reloj del ADC mas 4 de
//     adquisicion (10 si INIT_4F lo pide); toma la muestra al final de la adquisicion;
//   - EOS dura un ciclo y sale cuando el resultado de VAUX12 ya esta en su registro;
//   - DRP: DEN un ciclo, DO solo vale mientras DRDY = 1 (despues es x), y no se puede pedir otra
//     lectura antes de que llegue la anterior ni en los primeros 20 ciclos.
// El testbench pone los voltajes en los pines DIP: dut.u_adc.u_xadc.v_dip15 = 1.65;
// Lo que supone y hay que comprobar en la placa: el divisor de la CMOD (2.32 k / 1 k: 3.32 V = fondo de
// escala) y cuantos ciclos tarda DRDY (UG480 no da el numero; el bloque espera a DRDY, asi que da igual).
`timescale 1ns/1ps
module IBUF (input wire I, output wire O);
    assign O = I;
endmodule

module XADC #(
    parameter [15:0] INIT_40 = 0, INIT_41 = 0, INIT_42 = 0, INIT_48 = 0, INIT_49 = 0, INIT_4F = 0
) (
    input  wire        DCLK, DEN, DWE, RESET, CONVST, CONVSTCLK, VP, VN,
    input  wire [6:0]  DADDR,
    input  wire [15:0] DI, VAUXP, VAUXN,
    output reg  [15:0] DO = 16'hxxxx,
    output reg         DRDY = 0, EOS = 0, EOC = 0,
    output wire        BUSY, OT, JTAGBUSY, JTAGLOCKED, JTAGMODIFIED,
    output wire [7:0]  ALM,
    output wire [4:0]  CHANNEL, MUXADDR
);
    localparam real FONDO = 3.32;                 // V en el pin DIP que dan 1 V en el XADC
    real    v_dip15 = 0.0, v_dip16 = 0.0;         // los pone el testbench
    reg     parado  = 0;                          // 1 = el XADC deja de convertir
    integer errores = 0, latencia = 4;            // ciclos de DEN a DRDY (el testbench la cambia)
    integer muestras = 0;                         // conversiones hechas (para el testbench)

    reg [15:0] r14 = 0, r1c = 0;                  // registros de resultado
    reg [11:0] codigo = 0;
    integer ciclo = 0, canal = 0, encendido = 0, falta = 0;
    integer div, adq [0:1], total;
    assign {BUSY, OT, JTAGBUSY, JTAGLOCKED, JTAGMODIFIED, ALM, CHANNEL, MUXADDR} = 0;

    task mal(input [8*60-1:0] que); begin
        $display("XADC MAL: %0s (t = %0t)", que, $time); errores = errores + 1;
    end endtask
    function [11:0] convertir(input real v); real x; begin
        x = v / FONDO * 4096.0;
        convertir = x <= 0.0 ? 12'd0 : x >= 4095.0 ? 12'd4095 : $rtoi(x);
    end endfunction

    initial begin
        div    = INIT_42[15:8] < 2 ? 2 : INIT_42[15:8];
        adq[0] = INIT_4F[4]  ? 10 : 4;
        adq[1] = INIT_4F[12] ? 10 : 4;
        if (INIT_41[15:12] !== 4'b0010) mal("INIT_41 no es secuencia continua");
        if (INIT_48 !== 16'h0000 || INIT_49 !== 16'h1010) mal("la secuencia no es VAUX4 y VAUX12");
        if (INIT_40 !== 16'h0000) mal("INIT_40: este modelo no hace promedios");
    end

    always @(posedge DCLK) begin
        EOS <= 0; EOC <= 0; DRDY <= 0; DO <= 16'hxxxx;
        encendido <= encendido + 1;
        // ---- conversiones ----
        if (!parado) begin
            total = (22 + adq[canal]) * div;
            if (ciclo == adq[canal] * div) begin   // fin de la adquisicion: esta es la muestra
                codigo   <= convertir(canal ? v_dip16 : v_dip15);
                muestras <= muestras + 1;
            end
            if (ciclo == total - 1) begin
                ciclo <= 0; EOC <= 1; canal <= 1 - canal;
                if (canal == 0) r14 <= {codigo, 4'h5};          // los 4 bits de abajo no son del resultado
                else begin r1c <= {codigo, 4'hA}; EOS <= 1; end
            end else ciclo <= ciclo + 1;
        end
        // ---- lectura por el DRP ----
        if (DEN) begin
            if (encendido < 20) mal("DEN en los primeros 20 ciclos");
            if (falta != 0)     mal("DEN sin esperar a DRDY");
            if (DRDY)           mal("DEN con DRDY en alto");
            if (DWE)            mal("escritura en el DRP");
            if (DADDR !== 7'h14 && DADDR !== 7'h1C) mal("DADDR distinto de 14 y 1C");
            falta <= latencia;
        end else if (falta != 0) begin
            falta <= falta - 1;
            if (falta == 1) begin DRDY <= 1; DO <= (DADDR == 7'h14) ? r14 : r1c; end
        end
    end
endmodule
