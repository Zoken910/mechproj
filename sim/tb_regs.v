// tb_regs.v: ida y vuelta del UART con el top generado de ejemplos/escalones.json (Paso 10).
// Lee el ID, escribe y lee GEN_FREQ (0x07) y USR_P1 (0x0A), y lee SALIDAS_SD (0x1A = 2: en este
// diagrama la salida 2 va por sigma-delta), BUILD_ID (0x1B = la huella) y una direccion que no existe.
// Correr (desde la carpeta del repo, con OSS CAD Suite):
//   python pipeline/generar_verilog.py ejemplos/escalones.json -o build_top.v
//   iverilog -g2012 -o sim_regs sim/tb_regs.v sim/modelo_xadc.v build_top.v rtl/blocks/*.v && vvp sim_regs
// En Windows el * puede no expandirse. La ventana de OSS CAD Suite es cmd: escribe primero
// powershell (hereda el PATH de OSS CAD Suite) y despues:
//   iverilog -g2012 -o sim_regs sim/tb_regs.v sim/modelo_xadc.v build_top.v (Get-ChildItem rtl/blocks/*.v | Resolve-Path -Relative)
//   vvp sim_regs
// Listo cuando imprime "TODO OK".
// HUELLA: el generador la escribe en la consola ("huella (registro 0x1B): 0x...."). Si cambias
// escalones.json cambia la huella: actualizala aqui o pasala con -Ptb_regs.HUELLA=<valor>.
// (En la guia era f195; el 17.11 escalones.json cambio de control_p a control_pid.)
`timescale 1ns/1ps
module tb_regs;
    parameter [15:0] HUELLA = 16'h8c63;   // huella de ejemplos/escalones.json

    reg clk = 0; always #41.67 clk = ~clk;      // 12 MHz
    reg rx = 1; wire tx;
    top dut (.clk(clk), .uart_rx_pin(rx), .uart_tx_pin(tx),
             .ain_p(2'b00), .ain_n(2'b00),
             .pi_sck(1'b0), .pi_cs_n(1'b1), .pi_mosi(1'b0));

    localparam BIT = 8680;                       // 115200 baudios

    task byte_out(input [7:0] b); integer i; begin
        rx = 0; #BIT;
        for (i = 0; i < 8; i = i + 1) begin rx = b[i]; #BIT; end
        rx = 1; #BIT;
    end endtask

    task byte_in(output [7:0] b); integer i; begin
        @(negedge tx); #(BIT * 1.5);
        for (i = 0; i < 8; i = i + 1) begin b[i] = tx; #BIT; end
    end endtask

    reg [7:0] hi, lo;
    integer errores = 0;

    task escribir(input [7:0] a, input [15:0] v); begin
        byte_out("W"); byte_out(a); byte_out(v[15:8]); byte_out(v[7:0]);
    end endtask

    task leer(input [7:0] a, input [15:0] esperado); begin
        byte_out("R");
        fork                                     // la respuesta empieza mientras termina la direccion
            byte_out(a);
            begin byte_in(hi); byte_in(lo); end
        join
        $display("R 0x%h -> 0x%h%h (esperado 0x%h)", a, hi, lo, esperado);
        if ({hi, lo} !== esperado) begin
            $display("  ERROR en 0x%h", a);
            errores = errores + 1;
        end
    end endtask

    initial begin
        #20000;
        leer(8'h00, 16'hA7A7);                   // ID
        leer(8'h07, 16'd14);                     // GEN_FREQ arranca en 14 (10 Hz)
        escribir(8'h07, 16'd1398);               // 1 kHz
        leer(8'h07, 16'd1398);
        escribir(8'h0A, 16'h0123);               // USR_P1
        leer(8'h0A, 16'h0123);
        leer(8'h1A, 16'h0002);                   // la salida 2 va por sigma-delta en este diagrama
        leer(8'h1B, HUELLA);                     // huella del diagrama
        leer(8'h33, 16'hDEAD);                   // direccion que no existe
        if (errores == 0) $display("TODO OK");
        else              $display("%0d ERRORES", errores);
        $finish;
    end
endmodule
