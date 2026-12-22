// ADC integrado de la FPGA (XADC) en los pines analogicos de la CMOD A7. Reemplaza al AD7606 (22.12.2026).
// Dos entradas de 0 a 3.3 V respecto a GND (DIP 25). NUNCA voltajes negativos ni mas de 3.3 V:
//   canal 0 = DIP 15 (VAUX4,  pines G3/G2)        canal 1 = DIP 16 (VAUX12, pines H2/J2)
//   canales 2 a 7 = 0 siempre: la CMOD solo tiene dos entradas analogicas acondicionadas.
// Da lo mismo que daba adc_ad7606 ('valores' y 'nueva' a 10 kHz), asi que registros, trama SPI, cadena
// y PID no cambian: 16 bits con signo en la escala de +-5 V (0 V = 0, 3.3 V = 21 628; cadena 512 a 849).
//
// Como mide: el XADC convierte solo, sin parar, primero VAUX4 y despues VAUX12 (EOS = termino la pareja,
// cada 10.7 us). Este bloque lee los dos resultados, junta 4 parejas y cada 100 us saca el promedio.
// Si el XADC se detiene no hay 'nueva': el contador de la trama SPI se congela y el PID no integra.
//
// Escala: la CMOD divide la entrada con 2.32 k y 1 k, asi que el fondo de escala (1 V en el XADC) son
// 3.32 V en el pin. codigo = V * 32768 / 5 = suma_de_4 / 16384 * 3.32 * 32768 / 5 = suma_de_4 * 85 / 64.
// Por ese divisor la entrada carga con 3.3 kohm a lo que se conecte (el AD7606 eran 1 Mohm).
//
// OJO al compilar: usar hacer_bit.py, pipeline/build.py o build.sh. La toolchain abierta no sabe conectar
// los pines analogicos al XADC, y pipeline/openxc7.py le agrega esos bits (docs/xadc.md). Con apio solo no
// sirve. Por lo mismo aqui VAUXP/VAUXN van a 0 (nextpnr no acepta otra cosa) y los pines a un IBUF sin usar
// (asi quedan reservados y sin resistencia de pull-down). En Vivado seria al reves: ain_p/ain_n a
// VAUXP/VAUXN[4] y [12], y sin IBUF.
module adc_xadc #(parameter PERIODO = 1200) (      // 12 MHz / 1200 = 10 000 muestras/s por canal
    input  wire         clk,            // 12 MHz (el XADC divide por 2: 6 MHz)
    input  wire [1:0]   ain_p,          // [0] = DIP 15, [1] = DIP 16
    input  wire [1:0]   ain_n,          // el GND de cada divisor, dentro de la CMOD
    output reg  [127:0] valores = 0,    // canal 0 en [15:0] ... canal 7 en [127:112], con signo
    output reg          nueva   = 0     // pulso de 1 ciclo con cada juego de valores
);
    (* keep *) IBUF pad_p0 (.I(ain_p[0]), .O());
    (* keep *) IBUF pad_n0 (.I(ain_n[0]), .O());
    (* keep *) IBUF pad_p1 (.I(ain_p[1]), .O());
    (* keep *) IBUF pad_n1 (.I(ain_n[1]), .O());

    wire        eos, drdy;
    wire [15:0] dato;                   // resultado de 12 bits en [15:4]
    reg         den = 0;
    reg  [6:0]  dir = 7'h14;            // registro que se lee: 0x14 = VAUX4, 0x1C = VAUX12
    XADC #(.INIT_40(16'h0000),          // sin promedio interno, entradas unipolares
           .INIT_41(16'h21AF),          // secuencia continua, calibracion aplicada, alarmas apagadas
           .INIT_42(16'h0200),          // reloj del ADC = clk / 2
           .INIT_48(16'h0000),          // la secuencia: ningun canal interno...
           .INIT_49(16'h1010),          // ...solo VAUX4 y VAUX12
           .INIT_4F(16'h1010))          // adquisicion larga en los dos (menos mezcla entre canales)
        u_xadc (.DCLK(clk), .DADDR(dir), .DEN(den), .DI(16'd0), .DWE(1'b0), .DO(dato), .DRDY(drdy),
                .EOS(eos), .RESET(1'b0), .CONVST(1'b0), .CONVSTCLK(1'b0),
                .VP(1'b0), .VN(1'b0), .VAUXP(16'd0), .VAUXN(16'd0),
                .EOC(), .BUSY(), .CHANNEL(), .ALM(), .OT(), .MUXADDR(),
                .JTAGBUSY(), .JTAGLOCKED(), .JTAGMODIFIED());

    function [15:0] a_codigo(input [13:0] suma);           // suma * 85 / 64, redondeado
        reg [21:0] x5, x85;
        begin
            x5  = suma + {suma, 2'b00};
            x85 = x5 + {x5, 4'b0000} + 22'd32;
            a_codigo = x85[21:6];
        end
    endfunction

    localparam ESPERA = 0, LEE_0 = 1, PIDE_1 = 2, LEE_1 = 3;
    reg [1:0]  estado = ESPERA;
    reg [10:0] t      = 0;              // cuenta el periodo de muestreo
    reg [2:0]  n      = 0;              // parejas juntadas en este periodo (0 a 4)
    reg [13:0] suma_0 = 0, suma_1 = 0;  // 4 x 4095 = 16 380

    always @(posedge clk) begin
        nueva <= 0;
        den   <= 0;
        t     <= (t == PERIODO - 1) ? 0 : t + 1;
        case (estado)
            ESPERA: if (eos && n < 4) begin dir <= 7'h14; den <= 1; estado <= LEE_0; end
            LEE_0:  if (drdy) begin suma_0 <= suma_0 + dato[15:4]; dir <= 7'h1C; estado <= PIDE_1; end
            PIDE_1: begin den <= 1; estado <= LEE_1; end   // un ciclo despues: DRDY ya bajo
            LEE_1:  if (drdy) begin suma_1 <= suma_1 + dato[15:4]; n <= n + 1; estado <= ESPERA; end
        endcase
        if (t == PERIODO - 1) begin                        // fin del periodo: sacar y empezar de nuevo
            if (n == 4) begin
                valores <= {96'd0, a_codigo(suma_1), a_codigo(suma_0)};
                nueva   <= 1;
            end
            n <= 0; suma_0 <= 0; suma_1 <= 0; estado <= ESPERA;
        end
    end
endmodule
