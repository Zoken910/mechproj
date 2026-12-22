// Prueba de adc_xadc.v (el ADC integrado, en lugar del AD7606) contra el modelo del XADC.
// Correr: iverilog -g2012 -o sim_xadc sim/tb_xadc.v sim/modelo_xadc.v rtl/blocks/adc_xadc.v && vvp sim_xadc
// Listo cuando imprime "XADC OK". Revisa: la escala (la misma de antes: 16 bits con signo, +-5 V), que los
// canales no se crucen, el promedio de 4, los limites, el periodo de 100 us y que sin conversiones no
// haya 'nueva'. Los supuestos del modelo estan en sim/modelo_xadc.v.
`timescale 1ns/1ps
module tb_xadc;
    reg clk = 0; always #41.667 clk = ~clk;        // 12 MHz
    wire [127:0] valores; wire nueva;
    adc_xadc dut (.clk(clk), .ain_p(2'b00), .ain_n(2'b00), .valores(valores), .nueva(nueva));

    integer errores = 0, ciclos = 0, ultima = -1, pulsos = 0;
    reg revisar_periodo = 1, nueva_antes = 0;
    always @(posedge clk) begin
        ciclos <= ciclos + 1;
        nueva_antes <= nueva;
        if (nueva) begin
            pulsos <= pulsos + 1;
            if (nueva_antes) begin $display("MAL: 'nueva' dura mas de 1 ciclo"); errores = errores + 1; end
            if (revisar_periodo && ultima >= 0 && ciclos - ultima != 1200) begin
                $display("MAL: %0d ciclos entre muestras (deben ser 1200)", ciclos - ultima); errores = errores + 1; end
            ultima <= ciclos;
        end
    end

    function [9:0] a_cadena(input [15:0] v); a_cadena = v[15:6] ^ 10'h200; endfunction   // igual que el top

    real v0, v1; integer c0, c1, e0, e1, k, antes;
    task medir(input real a, input real b, input integer tol); begin
        dut.u_xadc.v_dip15 = a; dut.u_xadc.v_dip16 = b;
        repeat (2) @(posedge nueva); #1;            // la primera puede traer muestras del valor anterior
        c0 = $signed(valores[15:0]); c1 = $signed(valores[31:16]);
        e0 = $rtoi((a < 0 ? 0.0 : a > 3.32 ? 3.32 : a) / 5.0 * 32768.0);
        e1 = $rtoi((b < 0 ? 0.0 : b > 3.32 ? 3.32 : b) / 5.0 * 32768.0);
        if (c0 - e0 > tol || e0 - c0 > tol || c1 - e1 > tol || e1 - c1 > tol) begin
            $display("MAL: %0.3f V y %0.3f V -> %0d y %0d (esperado %0d y %0d)", a, b, c0, c1, e0, e1);
            errores = errores + 1;
        end else
            $display("  DIP 15 = %6.3f V -> %6d (cadena %4d)    DIP 16 = %6.3f V -> %6d (cadena %4d)",
                     a, c0, a_cadena(valores[15:0]), b, c1, a_cadena(valores[31:16]));
        if (valores[127:32] !== 96'd0) begin $display("MAL: los canales 2 a 7 no son 0"); errores = errores + 1; end
    end endtask

    initial begin
        // 1) escala y canales sin cruzar. Tolerancia: 1 LSB de 12 bits = 5.3 codigos (0.8 mV)
        medir(0.0, 3.3, 7);
        if (a_cadena(valores[15:0]) != 512 || a_cadena(valores[31:16]) != 849) begin
            $display("MAL: en la cadena 0 V y 3.3 V deben ser 512 y 849"); errores = errores + 1; end
        medir(3.3, 0.0, 7);
        medir(0.1, 1.0, 7);
        medir(1.65, 0.5, 7);
        medir(2.5, 1.953, 7);
        for (k = 0; k < 20; k = k + 1) begin
            v0 = ($urandom % 3300) / 1000.0; v1 = ($urandom % 3300) / 1000.0;
            dut.u_xadc.latencia = 2 + $urandom % 12;               // DRDY puede tardar mas o menos
            medir(v0, v1, 7);
        end
        // 2) fuera de rango: se queda en el limite, no da la vuelta (en la placa: no hacerlo)
        medir(3.6, -0.2, 7);

        // 3) promedio: la entrada salta entre 1.0 y 1.2 V en cada pareja -> 1.1 V
        fork : salto
            forever begin
                dut.u_xadc.v_dip15 = 1.0; dut.u_xadc.v_dip16 = 1.2; repeat (2) @(dut.u_xadc.muestras); #1;
                dut.u_xadc.v_dip15 = 1.2; dut.u_xadc.v_dip16 = 1.0; repeat (2) @(dut.u_xadc.muestras); #1;
            end
            begin repeat (3) @(posedge nueva); #1; disable salto; end
        join
        c0 = $signed(valores[15:0]); c1 = $signed(valores[31:16]);
        $display("  promedio de 1.0 y 1.2 V: %0d y %0d (esperado 7209)", c0, c1);
        if (c0 < 7199 || c0 > 7219 || c1 < 7199 || c1 > 7219) begin
            $display("MAL: no promedia"); errores = errores + 1; end

        // 4) si el XADC se detiene, no hay muestras nuevas; al volver, sigue bien
        revisar_periodo = 0;
        dut.u_xadc.parado = 1; @(posedge nueva or posedge clk); #250_000; antes = pulsos; #500_000;
        if (pulsos != antes) begin $display("MAL: 'nueva' sin conversiones"); errores = errores + 1; end
        else $display("  XADC detenido: sin 'nueva' (el contador de la trama SPI se congela)");
        dut.u_xadc.parado = 0; repeat (2) @(posedge nueva); revisar_periodo = 1;
        medir(0.8, 2.2, 7);

        errores = errores + dut.u_xadc.errores;
        if (errores == 0) $display("XADC OK"); else $display("XADC MAL: %0d errores", errores);
        $finish;
    end
    initial begin #50_000_000 $display("XADC MAL: timeout"); $finish; end
endmodule
