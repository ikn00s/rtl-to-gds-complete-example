// -----------------------------------------------------------------------------
// Countdown timer: complete RTL-to-GDS example
// File:    Temporizador.v - FSM-based countdown timer (500 Hz clock)
// Author:  Javier Sanchis Muñoz <javio@javio.org>
// Repo:    https://github.com/ikn00s/rtl-to-gds-complete-example
// License: Apache-2.0 (see LICENSE and NOTICE)
// SPDX-License-Identifier: Apache-2.0
// -----------------------------------------------------------------------------
// Buttons (active low): key[0] = RESET, key[1] = PROG (+1), key[2] = START/STOP.
// Outputs: led[0] blinks while counting down, led[1] on when the count is 0,
//          hex1/hex0 show the count in hexadecimal (7-segment, active low).
// Two-block FSM: block 1 holds only the state register, block 2 the data path
// and the registered outputs (one clock cycle of latency, glitch-free).
// Port names match the HDLsim virtual board (https://hdlsim.uv.es).

`timescale 1ms/1ms

module temporizador(
  input clk,
  input [2:0] key,
  output [1:0] led,
  output [6:0] hex0,
  output [6:0] hex1
);

localparam CICLOS_SEG  = 9'd500;   // clock cycles per second
localparam MEDIO_SEG   = 9'd250;   // half a second (led[0] blink)

// FSM states
localparam ST_RESET       = 2'b00;
localparam ST_PARO        = 2'b01;   // stopped
localparam ST_INCREMENTA  = 2'b10;   // add one
localparam ST_DESCUENTA   = 2'b11;   // counting down

// Buttons (active low)
wire reset;
wire prog;
wire start;

assign reset  = key[0];
assign prog   = key[1];
assign start  = key[2];

reg [1:0] estado_actual;    // FSM state

reg [7:0] cuenta;           // count shown on the displays
reg [8:0] contclk;          // clock-cycle counter for 1 s (0..499)
reg prog_ant;               // previous value of prog
reg start_ant;              // previous value of start

reg [1:0] led_r;            // registered outputs
reg [6:0] hex0_r;
reg [6:0] hex1_r;

// Falling-edge detection (button just pressed)
wire pulsa_prog;
wire pulsa_start;

assign pulsa_prog  = (prog_ant  == 1'b1) && (prog  == 1'b0);
assign pulsa_start = (start_ant == 1'b1) && (start == 1'b0);

assign led  = led_r;
assign hex0 = hex0_r;
assign hex1 = hex1_r;

// -----------------------------------------------------------------------------
// Block 1: state register and transitions
// -----------------------------------------------------------------------------
always @(posedge clk, negedge reset)
begin
  if (reset == 1'b0)
    estado_actual <= ST_RESET;
  else
    case (estado_actual)

      ST_RESET:
        estado_actual <= ST_PARO;

      ST_PARO:
        if (pulsa_prog)
          estado_actual <= ST_INCREMENTA;
        else if (pulsa_start && cuenta > 0)     // only start with a loaded count
          estado_actual <= ST_DESCUENTA;

      ST_INCREMENTA:
        estado_actual <= ST_PARO;

      ST_DESCUENTA:
        if (pulsa_start || cuenta == 0)         // pause or end of count
          estado_actual <= ST_PARO;

      default: estado_actual <= ST_PARO;
    endcase
end

// -----------------------------------------------------------------------------
// Block 2: data path and registered outputs
// -----------------------------------------------------------------------------
always @(posedge clk, negedge reset)
begin
  if (reset == 1'b0)
    begin
      cuenta    <= 8'd0;
      contclk   <= 9'd0;
      prog_ant  <= 1'b1;                // buttons released after reset
      start_ant <= 1'b1;
      led_r     <= 2'b10;               // count = 0 -> led[1] on
      hex0_r    <= dec7seg(4'd0);
      hex1_r    <= dec7seg(4'd0);
    end
  else
    begin
      prog_ant  <= prog;
      start_ant <= start;

      case (estado_actual)

        ST_RESET:
          begin
            cuenta  <= 8'd0;
            contclk <= 9'd0;
          end

        ST_PARO:
          contclk <= 9'd0;

        ST_INCREMENTA:
          cuenta <= cuenta + 8'd1;

        ST_DESCUENTA:
          if (!pulsa_start && cuenta != 0)
            begin
              if (contclk < CICLOS_SEG - 1)
                contclk <= contclk + 9'd1;
              else
                begin
                  contclk <= 9'd0;
                  cuenta  <= cuenta - 8'd1;   // one second elapsed
                end
            end

        default: ;
      endcase

      led_r[0] <= (estado_actual == ST_DESCUENTA) && (cuenta != 0) && (contclk < MEDIO_SEG);
      led_r[1] <= (cuenta == 0);
      hex0_r   <= dec7seg(cuenta[3:0]);
      hex1_r   <= dec7seg(cuenta[7:4]);
    end
end

// 7-segment encoder (active-low segments, gfedcba)
function [6:0] dec7seg(input [3:0] val);
  begin
    case (val)
      0: dec7seg=7'b1000000;
      1: dec7seg=7'b1111001;
      2: dec7seg=7'b0100100;
      3: dec7seg=7'b0110000;
      4: dec7seg=7'b0011001;
      5: dec7seg=7'b0010010;
      6: dec7seg=7'b0000010;
      7: dec7seg=7'b1111000;
      8: dec7seg=7'b0000000;
      9: dec7seg=7'b0011000;
      10: dec7seg=7'b0001000;
      11: dec7seg=7'b0000011;
      12: dec7seg=7'b1000110;
      13: dec7seg=7'b0100001;
      14: dec7seg=7'b0000110;
      15: dec7seg=7'b0001110;
      default: dec7seg=7'b1111111;
    endcase
  end
endfunction

endmodule
