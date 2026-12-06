# -----------------------------------------------------------------------------
# Countdown timer: complete RTL-to-GDS example
# File:    Temporizador_pins.io - Innovus pin placement (offsets in um from the die lower-left corner)
# Author:  Javier Sanchis Muñoz <javio@javio.org>
# Repo:    https://github.com/ikn00s/rtl-to-gds-complete-example
# License: Apache-2.0 (see LICENSE and NOTICE)
# SPDX-License-Identifier: Apache-2.0
# -----------------------------------------------------------------------------
(globals
  version=3
  in_order=clockwise
  total_edge=4
  space=2
)
(iopin
  (left
    (pin name="clk" offset=8 layer=3 width=0.2 depth=0.4 place_status=fixed)
    (pin name="key[0]" space=4  layer=3 width=0.2 depth=0.4 place_status=fixed)
    (pin name="key[1]" space=4  layer=3 width=0.2 depth=0.4 place_status=fixed)
    (pin name="key[2]" space=4  layer=3 width=0.2 depth=0.4 place_status=fixed)
  )
  (top
    (pin name="hex1[0]" offset=8 layer=3 width=0.2 depth=0.4 place_status=fixed)
    (pin name="hex1[1]" space=4  layer=3 width=0.2 depth=0.4 place_status=fixed)
    (pin name="hex1[2]" space=4  layer=3 width=0.2 depth=0.4 place_status=fixed)
    (pin name="hex1[3]" space=4  layer=3 width=0.2 depth=0.4 place_status=fixed)
    (pin name="hex1[4]" space=4  layer=3 width=0.2 depth=0.4 place_status=fixed)
    (pin name="hex1[5]" space=4  layer=3 width=0.2 depth=0.4 place_status=fixed)
    (pin name="hex1[6]" space=4  layer=3 width=0.2 depth=0.4 place_status=fixed)
  )
  (right
    (pin name="led[0]" offset=8 layer=3 width=0.2 depth=0.4 place_status=fixed)
    (pin name="led[1]" space=4  layer=3 width=0.2 depth=0.4 place_status=fixed)
  )
  (bottom
    (pin name="hex0[0]" offset=8 layer=3 width=0.2 depth=0.4 place_status=fixed)
    (pin name="hex0[1]" space=4  layer=3 width=0.2 depth=0.4 place_status=fixed)
    (pin name="hex0[2]" space=4  layer=3 width=0.2 depth=0.4 place_status=fixed)
    (pin name="hex0[3]" space=4  layer=3 width=0.2 depth=0.4 place_status=fixed)
    (pin name="hex0[4]" space=4  layer=3 width=0.2 depth=0.4 place_status=fixed)
    (pin name="hex0[5]" space=4  layer=3 width=0.2 depth=0.4 place_status=fixed)
    (pin name="hex0[6]" space=4  layer=3 width=0.2 depth=0.4 place_status=fixed)
  )
)
