# -----------------------------------------------------------------------------
# Countdown timer: complete RTL-to-GDS example
# File:    temporizador_power.tcl - global VDD/VSS connections (source before power analysis)
# Author:  Javier Sanchis Muñoz <javio@javio.org>
# Repo:    https://github.com/ikn00s/rtl-to-gds-complete-example
# License: Apache-2.0 (see LICENSE and NOTICE)
# SPDX-License-Identifier: Apache-2.0
# -----------------------------------------------------------------------------
connect_global_net VDD -type pg_pin -pin VDD -inst *
connect_global_net VSS -type pg_pin -pin VSS -inst *
connect_global_net VDD -type tie_hi
connect_global_net VSS -type tie_lo
connect_global_net VDD -type tie_hi -pin VDD -inst *
connect_global_net VSS -type tie_lo -pin VSS -inst *

