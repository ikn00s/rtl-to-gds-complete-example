// -----------------------------------------------------------------------------
// Countdown timer: complete RTL-to-GDS example
// File:    Test_Temporizador_puertas.v - gate-level testbench (netlist + SDF)
// Author:  Javier Sanchis Muñoz <javio@javio.org>
// Repo:    https://github.com/ikn00s/rtl-to-gds-complete-example
// License: Apache-2.0 (see LICENSE and NOTICE)
// SPDX-License-Identifier: Apache-2.0
// -----------------------------------------------------------------------------
// 250 MHz clock (T = 4 ns): one timer "second" = 500 cycles = 2 us.
// Inputs change mid-cycle; only outputs are checked (internal names may change
// in the netlist). Measures the clock-to-output delay.
// Run: xrun -timescale 1ns/10ps Test_Temporizador_puertas.v <netlist.v> \
//        -v <slow_vdd1v0_basicCells.v> -access +rwc -define SDF_TEST -mess

`timescale 1ns/10ps     // same time unit as the SDF

module test;

localparam real T = 4.0;   // clock period (ns), as in constraints.sdc

reg clk;
reg [2:0] key;
wire [1:0] led;
wire [6:0] hex0;
wire [6:0] hex1;

realtime t_flanco;      // last rising clock edge
realtime retardo;       // delay of the last output change
realtime retardo_max;   // maximum clock-to-output delay
integer errores;        // failed checks
reg [7:0] valor_pausa;  // displays during the pause

temporizador dut (
  .clk(clk),
  .key(key),
  .led(led),
  .hex0(hex0),
  .hex1(hex1)
);

// Back-annotate cell delays (compile with -define SDF_TEST)
initial begin
`ifdef SDF_TEST
  $sdf_annotate("../Sintesis/outputs/delays.sdf", test.dut, , "sdf.log", "MAXIMUM");
`endif
end

always begin
  #(T/2) clk=~clk;
end

// Press an active-low button for 5 cycles, then release it for 5 cycles
task pulsa(input integer boton);
  begin
    key[boton] = 1'b0;
    #(5*T);
    key[boton] = 1'b1;
    #(5*T);
  end
endtask

// 7-segment code -> hex digit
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

wire [3:0] digito1;
wire [3:0] digito0;

assign digito1 = seg2hex(hex1);
assign digito0 = seg2hex(hex0);

// Clock-to-output delay measurement
always @(posedge clk) t_flanco = $realtime;

always @(led or hex0 or hex1) begin
  if ($realtime > 10*T) begin          // ignore start-up changes
    retardo = $realtime - t_flanco;
    if (retardo > retardo_max) retardo_max = retardo;
  end
end

initial begin
  $dumpfile("test_puertas.vcd");
  $dumpvars(0,test);
  $monitor("t=%10.2f ns key=%b displays=%h%h led=%b (clk->output delay = %5.3f ns)",
           $realtime, key, digito1, digito0, led, retardo);

  clk=0;
  key=3'b110;                          // RESET pressed from t=0
  errores=0;
  retardo=0;
  retardo_max=0;

  #(10*T);
  key[0] = 1'b1;                       // release RESET (falling edge)
  #(2*T);

  repeat (10) pulsa(1);                // load 10 (0Ah)
  #(2*T);
  $display("--- Programmed count: displays=%h%h ---", digito1, digito0);
  if ({digito1,digito0} != 8'h0A) begin
    $display("ERROR: the programmed count should be 0A");
    errores = errores + 1;
  end

  $display("--- START: countdown begins ---");
  pulsa(2);

  #(3*500*T);                          // about 3 "seconds", then pause
  $display("--- START: pause ---");
  pulsa(2);
  valor_pausa = {digito1,digito0};
  #(500*T);
  if ({digito1,digito0} != valor_pausa) begin
    $display("ERROR: the count changed during the pause");
    errores = errores + 1;
  end
  else
    $display("--- OK: the count stays at %h during the pause ---", valor_pausa);

  $display("--- START: countdown resumed ---");
  pulsa(2);
  #(9*500*T);

  if ({digito1,digito0} == 8'h00 && led == 2'b10)
    $display("--- OK: countdown finished (displays=00, led[1]=1, led[0]=0) ---");
  else begin
    $display("ERROR: the countdown did not finish correctly");
    errores = errores + 1;
  end

  $display("Maximum clk -> output delay = %5.3f ns", retardo_max);
  $display("Simulation finished at t = %0.2f ns with %0d errors", $realtime, errores);
  $finish;
end

endmodule
