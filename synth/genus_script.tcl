# -----------------------------------------------------------------------------
# Countdown timer: complete RTL-to-GDS example
# File:    genus_script.tcl - Genus synthesis script (run from the Sintesis folder)
# Author:  Javier Sanchis Muñoz <javio@javio.org>
# Repo:    https://github.com/ikn00s/rtl-to-gds-complete-example
# License: Apache-2.0 (see LICENSE and NOTICE)
# SPDX-License-Identifier: Apache-2.0
# -----------------------------------------------------------------------------
file mkdir reports outputs

# Liberty library (slow corner) and HDL sources
set_db init_lib_search_path /eda/gsclib045_all_v4.4/gsclib045/timing/
set_db init_hdl_search_path ../Descripcion
read_libs slow_vdd1v0_basicCells.lib
read_hdl Temporizador.v
elaborate temporizador
read_sdc ./constraints.sdc

set_db syn_generic_effort medium
set_db syn_map_effort medium
set_db syn_opt_effort medium
syn_generic
syn_map
syn_opt

report_timing > reports/report_timing.rpt
report_timing -to [all_outputs] > reports/report_timing_salidas.rpt
report_power  > reports/report_power.rpt
report_area   > reports/report_area.rpt
report_gates  > reports/report_gates.rpt
report_qor    > reports/report_qor.rpt

# Netlist, constraints and SDF for the next stages
write_hdl > outputs/temporizador_netlist.v
write_sdc > outputs/temporizador_sintesis.sdc
write_sdf -timescale ns -nonegchecks -recrem split -edges check_edge -setuphold split > outputs/delays.sdf

gui_show
