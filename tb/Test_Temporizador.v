// -----------------------------------------------------------------------------
// Countdown timer: complete RTL-to-GDS example
// File:    Test_Temporizador.v - self-checking RTL testbench
// Author:  Javier Sanchis Muñoz <javio@javio.org>
// Repo:    https://github.com/ikn00s/rtl-to-gds-complete-example
// License: Apache-2.0 (see LICENSE and NOTICE)
// SPDX-License-Identifier: Apache-2.0
// -----------------------------------------------------------------------------
// Sequence: reset, load 20 s with PROG, start, pause, resume and run to 0.
// Run:  iverilog -o run Temporizador.v Test_Temporizador.v && ./run
//       xrun Temporizador.v Test_Temporizador.v [-access +rwc -gui]

`timescale 1ms/1ms

module test;

reg clk;
reg [2:0] key;
wire [1:0] led;
wire [6:0] hex0;
wire [6:0] hex1;

integer cuenta_congelada;   // count captured at the pause
integer errores;            // failed checks

temporizador dut (
  .clk(clk),
  .key(key),
  .led(led),
  .hex0(hex0),
  .hex1(hex1)
);

// 500 Hz clock (2 ms period)
always begin
  #1 clk=~clk;
end

// Press an active-low button for 10 ms, then release it for 10 ms
task pulsa(input integer boton);
  begin
    key[boton] = 1'b0;
    #10;
    key[boton] = 1'b1;
    #10;
  end
endtask

// 7-segment code -> hex digit (for text output and waveforms)
function [3:0] seg2hex(input [6:0] seg);
  begin
    case (seg)
      7'b1000000: seg2hex = 4'h0;
      7'b1111001: seg2hex = 4'h1;
      7'b0100100: seg2hex = 4'h2;
      7'b0110000: seg2hex = 4'h3;
      7'b0011001: seg2hex = 4'h4;
      7'b0010010: seg2hex = 4'h5;
      7'b0000010: seg2hex = 4'h6;
      7'b1111000: seg2hex = 4'h7;
      7'b0000000: seg2hex = 4'h8;
      7'b0011000: seg2hex = 4'h9;
      7'b0001000: seg2hex = 4'hA;
      7'b0000011: seg2hex = 4'hB;
      7'b1000110: seg2hex = 4'hC;
      7'b0100001: seg2hex = 4'hD;
      7'b0000110: seg2hex = 4'hE;
      7'b0001110: seg2hex = 4'hF;
      default:    seg2hex = 4'hx;
    endcase
  end
endfunction

wire [3:0] digito1;         // digits shown on the displays
wire [3:0] digito0;

assign digito1 = seg2hex(hex1);
assign digito0 = seg2hex(hex0);

initial begin
  $dumpfile("test.vcd");
  $dumpvars(0,test);
  $monitor("t=%6d ms key=%b state=%d count=%3d displays=%h%h led=%b",
           $time, key, dut.estado_actual, dut.cuenta, digito1, digito0, led);

  clk=0;
  key=3'b110;               // RESET pressed from t=0: no X values
  errores=0;

  #20;
  key[0] = 1'b1;            // release RESET
  #10;

  repeat (20) pulsa(1);     // load 20 (14h)

  #10;
  $display("--- Programmed count: %0d (displays=%h%h) ---", dut.cuenta, digito1, digito0);
  if (dut.cuenta != 20) begin
    $display("ERROR: the programmed count should be 20");
    errores = errores + 1;
  end

  $display("--- START: countdown begins ---");
  pulsa(2);

  #5000;                    // about 5 s, then pause
  $display("--- START: countdown paused ---");
  pulsa(2);
  cuenta_congelada = dut.cuenta;

  #2000;                    // the count must not change while paused
  if (dut.cuenta != cuenta_congelada) begin
    $display("ERROR: the count changed during the pause");
    errores = errores + 1;
  end
  else
    $display("--- OK: the count stayed at %0d during the pause ---", cuenta_congelada);

  $display("--- START: countdown resumed ---");
  pulsa(2);
  #17000;

  // Final check: count 0, led[1] on, led[0] off, displays 00
  if (dut.cuenta == 0 && led == 2'b10 && hex1 == 7'b1000000 && hex0 == 7'b1000000)
    $display("--- OK: countdown finished (displays=00, led[1]=1, led[0]=0) ---");
  else begin
    $display("ERROR: the countdown did not finish correctly");
    errores = errores + 1;
  end

  $display("Simulation finished at t = %0d ms with %0d errors", $time, errores);
  $finish;
end

endmodule
