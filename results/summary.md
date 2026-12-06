# Reference results

🇪🇸 [Versión en castellano](resumen.md)

Values obtained by running the complete flow (Genus and Innovus/Voltus, gpdk045/gsclib045, slow corner 0.9 V and 125 °C for setup and power, clock period 4 ns = 250 MHz). Raw tool logs are not published; the figures below were copied from them.

## Synthesis (Genus)

| Metric | Value |
|---|---|
| Cells | 170 (133 combinational, 37 registers) |
| Cell area | 448.02 µm² |
| Setup slack (WNS) | 2.245 ns → f_max ≈ 570 MHz |
| Critical path | `key[2]` → `cuenta_reg[2]` |
| Clock-to-output delay | 278 ps |
| Total power | 37.68 µW (registers 28.86, combinational 7.32, clock 1.50) |
| Flip-flops | `DFFSHQX1` for registers that reset to 1; `SDFFRHQX1` scan flip-flop for `estado_actual[1]` (SE used as load enable) |

## Implementation (Innovus / Voltus)

| Phase | Metric | Value |
|---|---|---|
| Floorplan | Core / die | 34.6 × 32.49 µm (1124 µm²) / 39.8 × 37.81 µm (1505 µm²), 19 rows, utilisation 0.40 |
| Placement | Setup WNS, density | 2.059 ns, 41.8 % |
| CTS | Clock buffers, skew, setup WNS | 0, 0.000 ns, 2.005 ns |
| Routing | DRC / antenna violations, wire, vias | 0 / 0, ≈ 1800 µm on Metal1–Metal5, 1273 vias |
| Fillers | Instances | 255 fillers; 469 instances in total (176 logic, 38 endcaps, 255 fillers) |
| Post-route timing (OCV, SI) | Setup WNS (reg2reg) | 1.986 ns (2.010 ns) → f_max ≈ 497 MHz |
| | Hold WNS | 0.069 ns |
| | Worst output path | `led_r_reg[0]` → `led[0]`, 244 ps (slack 2.756 ns) |
| Power (static, 20 % activity) | Internal / switching / leakage / total | 35.15 µW / 6.08 µW / 10.2 nW / 41.24 µW |
| | Registers / combinational / clock | 31.30 µW / 9.93 µW / 0 |
| IR drop | Maximum, location | ≈ 25.8 µV, Metal1 rails in the centre of the core |
| Verification | DRC / connectivity | 0 / 0 |

## Setup slack along the flow

| Stage | Synthesis | Placement | CTS | Routing |
|---|---|---|---|---|
| WNS (ns) | 2.245 | 2.059 | 2.005 | 1.986 |
| f_max = 1/(T − WNS) | 570 MHz | 515 MHz | 501 MHz | 497 MHz |

The guides (`docs/`) explain where each value comes from and why it changes between stages.
