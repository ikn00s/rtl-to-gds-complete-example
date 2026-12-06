# Resultados de referencia

🇬🇧 [English version](summary.md)

Valores obtenidos al ejecutar el flujo completo (Genus e Innovus/Voltus, gpdk045/gsclib045, esquina lenta de 0,9 V y 125 °C para setup y consumo, periodo de reloj de 4 ns = 250 MHz). Los logs originales de las herramientas no se publican; las cifras se han copiado de ellos.

## Síntesis (Genus)

| Métrica | Valor |
|---|---|
| Celdas | 170 (133 combinacionales, 37 registros) |
| Área de celdas | 448,02 µm² |
| Slack de setup (WNS) | 2,245 ns → f_max ≈ 570 MHz |
| Camino crítico | `key[2]` → `cuenta_reg[2]` |
| Retraso reloj → salida | 278 ps |
| Consumo total | 37,68 µW (registros 28,86, combinacional 7,32, reloj 1,50) |
| Biestables | `DFFSHQX1` para los registros que se ponen a 1 con el reset; biestable de scan `SDFFRHQX1` para `estado_actual[1]` (SE usado como habilitación de carga) |

## Implementación (Innovus / Voltus)

| Fase | Métrica | Valor |
|---|---|---|
| Floorplan | Core / die | 34,6 × 32,49 µm (1124 µm²) / 39,8 × 37,81 µm (1505 µm²), 19 filas, utilización 0,40 |
| Emplazado | WNS de setup, densidad | 2,059 ns, 41,8 % |
| CTS | Buffers de reloj, skew, WNS de setup | 0, 0,000 ns, 2,005 ns |
| Rutado | Violaciones DRC / antena, cable, vías | 0 / 0, ≈ 1800 µm en Metal1–Metal5, 1273 vías |
| Fillers | Instancias | 255 fillers; 469 instancias en total (176 lógicas, 38 endcaps, 255 fillers) |
| Tiempos post-route (OCV, SI) | WNS de setup (reg2reg) | 1,986 ns (2,010 ns) → f_max ≈ 497 MHz |
| | WNS de hold | 0,069 ns |
| | Peor camino a una salida | `led_r_reg[0]` → `led[0]`, 244 ps (slack 2,756 ns) |
| Consumo (estático, actividad del 20 %) | Interno / conmutación / pérdidas / total | 35,15 µW / 6,08 µW / 10,2 nW / 41,24 µW |
| | Registros / combinacional / reloj | 31,30 µW / 9,93 µW / 0 |
| Caída de tensión | Máxima, posición | ≈ 25,8 µV, raíles de Metal1 del centro del core |
| Verificación | DRC / conectividad | 0 / 0 |

## Slack de setup a lo largo del flujo

| Etapa | Síntesis | Emplazado | CTS | Rutado |
|---|---|---|---|---|
| WNS (ns) | 2,245 | 2,059 | 2,005 | 1,986 |
| f_max = 1/(T − WNS) | 570 MHz | 515 MHz | 501 MHz | 497 MHz |

Las guías (`docs/`) explican de dónde sale cada valor y por qué cambia entre etapas.
