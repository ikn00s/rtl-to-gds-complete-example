# -----------------------------------------------------------------------------
# Countdown timer: complete RTL-to-GDS example
# File:    constraints.sdc - timing constraints (times in ns)
# Author:  Javier Sanchis Muñoz <javio@javio.org>
# Repo:    https://github.com/ikn00s/rtl-to-gds-complete-example
# License: Apache-2.0 (see LICENSE and NOTICE)
# SPDX-License-Identifier: Apache-2.0
# -----------------------------------------------------------------------------
# 250 MHz clock: 4 ns period
create_clock -name clk -period 4 -waveform {0 2} [get_ports "clk"]
set_clock_transition -rise 0.1 [get_clocks "clk"]
set_clock_transition -fall 0.1 [get_clocks "clk"]
set_clock_uncertainty 0.01 [get_ports "clk"]
# Inputs: key[0]=reset, key[1]=prog, key[2]=start
set_input_delay -max 1.0 [get_ports "key"] -clock [get_clocks "clk"]
# Outputs: leds and both displays
set_output_delay -max 1.0 [get_ports "led"]  -clock [get_clocks "clk"]
set_output_delay -max 1.0 [get_ports "hex0"] -clock [get_clocks "clk"]
set_output_delay -max 1.0 [get_ports "hex1"] -clock [get_clocks "clk"]
# No set_driving_cell / set_load: inputs are ideal drivers, outputs unloaded
