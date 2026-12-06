# Temporizador de cuenta atrás: ejemplo completo RTL-to-GDS

🇬🇧 [English version](README.md)

Diseño completo de un circuito integrado digital, un **temporizador de cuenta atrás**, desde la idea hasta los ficheros de fabricación: descripción RTL en Verilog, verificación con testbench, síntesis lógica con **Cadence Genus**, simulación a nivel de puertas con retardos reales (SDF) e implementación física con **Cadence Innovus** en la tecnología genérica de 45 nm (gpdk045), con análisis de tiempos, consumo y caída de tensión (**Voltus**).

El repositorio incluye el código fuente, los scripts del flujo, las figuras y una **guía paso a paso** (en castellano y en inglés) para reproducir el proyecto completo, con los problemas reales que aparecen y cómo se resuelven.

## Documentación

| Documento | Castellano | English |
|---|---|---|
| Guía completa del proyecto (unas 90 páginas) | [Guion_Temporizador_RTL_a_Layout_ES.pdf](docs/Guion_Temporizador_RTL_a_Layout_ES.pdf) | [Countdown_Timer_RTL_to_Layout_EN.pdf](docs/Countdown_Timer_RTL_to_Layout_EN.pdf) |
| Métricas de un diseño digital: cómo obtenerlas y compararlas (13 páginas) | [Metricas_Diseno_Digital_ES.pdf](docs/Metricas_Diseno_Digital_ES.pdf) | [Design_Metrics_EN.pdf](docs/Design_Metrics_EN.pdf) |

## Estructura

```
rtl/        Temporizador.v                  Diseño RTL (FSM, reloj de 500 Hz)
tb/         Test_Temporizador.v             Testbench autocomprobado (RTL)
            Test_Temporizador_puertas.v     Testbench de la simulación de puertas con SDF
synth/      constraints.sdc                 Restricciones de tiempo (250 MHz)
            genus_script.tcl                Script de síntesis de Genus
pnr/        temporizador.view               Vista MMMC de Innovus
            Temporizador_pins.io            Posición de los pines
            temporizador_power.tcl          Conexión de alimentación para el análisis de consumo
docs/       Guías en PDF (castellano e inglés)
figures/    Diagramas (SVG/PNG), capturas de las herramientas y ondas de simulación
results/    Resumen de los resultados de referencia
```

## Cómo reproducirlo

Se necesita un entorno con las herramientas de Cadence (Xcelium, Genus, Innovus/Voltus) y el PDK gpdk045 con la biblioteca gsclib045. **Las herramientas, el PDK y las bibliotecas no se incluyen en este repositorio**; las rutas de los scripts (`/eda/...`) son las de la instalación usada y hay que adaptarlas. La simulación RTL también se puede hacer con Icarus Verilog o con el simulador en línea [HDLsim](https://hdlsim.uv.es).

La guía usa una carpeta por etapa. Copia los ficheros así:

| Carpeta de trabajo de la guía | Ficheros del repositorio |
|---|---|
| `Descripcion/` | `rtl/Temporizador.v`, `tb/Test_Temporizador.v` |
| `Sintesis/` | `rtl/Temporizador.v`, `synth/*` |
| `SimulaPuertas/` | `tb/Test_Temporizador_puertas.v` |
| `Implementacion/` | `pnr/*` |

```bash
# Simulación RTL (Icarus)
iverilog -o run rtl/Temporizador.v tb/Test_Temporizador.v && ./run

# Síntesis (desde Sintesis/)
genus -f genus_script.tcl

# Implementación (desde Implementacion/): seguir el capítulo 5 de la guía
innovus -stylus
```

## Resultados de referencia

| Métrica | Síntesis (Genus) | Implementación (Innovus) |
|---|---|---|
| Celdas lógicas | 170 (133 comb. + 37 registros) | 176 (+38 endcaps y 255 fillers) |
| Área de celdas | 448,0 µm² | ≈ 458 µm² (core 1124 µm², die 1505 µm²) |
| WNS de setup / f_max | 2,245 ns / 570 MHz | 1,986 ns / 497 MHz |
| WNS de hold | — | 0,069 ns |
| Consumo total (0,9 V, 125 °C, 250 MHz) | 37,68 µW | 41,24 µW |
| Caída de tensión máxima | — | ≈ 26 µV (raíles de Metal1) |
| Violaciones DRC / conectividad / antenas | — | 0 / 0 / 0 |

Más detalles en [results/resumen.md](results/resumen.md).

## Contexto

El proyecto se realizó como trabajo de la asignatura Laboratorio de Diseño CMOS Digital del Máster Multinacional en Microelectrónica de la Universitat de València (curso 2026/27), **fuera del horario de clases del máster**. El flujo de trabajo es el aprendido en la asignatura, y todo se ejecutó en el servidor de herramientas de Cadence de la universidad, con licencias académicas.

El objetivo ha sido plasmar en un solo documento el trabajo realizado y la experiencia adquirida, para que cualquier persona pueda reproducir el proyecto completo paso a paso.

Desarrollarlo, incluida la ejecución del flujo en las herramientas, la depuración, la documentación y el repositorio de GitHub, llevó unas 20 horas. Reproducirlo siguiendo la guía lleva unas 7,5–10 horas; la guía indica el tiempo estimado de cada etapa.

## Autoría y origen del material

Todo el contenido es obra del autor: el diseño, el código, la ejecución del flujo, los resultados, las capturas, las figuras y la redacción. De la asignatura solo se ha tomado la propuesta de diseñar un temporizador y el flujo de trabajo aprendido; no se ha reutilizado texto, figuras, capturas ni código del material de la asignatura. La guía se escribió ejecutando el flujo completo paso a paso y resolviendo por prueba y error los problemas que surgieron.

## Uso de inteligencia artificial

En el proyecto se ha usado un asistente de IA (Claude, de Anthropic) para depurar el diseño y los scripts, interpretar los logs de las herramientas, afinar el flujo de trabajo, resolver dudas técnicas, recopilar y generar la documentación y preparar y subir el proyecto a GitHub.

**Por qué uso IA.** Trabajar con un asistente de IA me permite llegar a sitios a los que no llegaría solo, o al menos no en tan poco tiempo. Lo veo como un exoesqueleto para el cerebro: la diferencia entre labrar con azada o con tractor. El tractor no decide qué sembrar ni dónde; esas decisiones, la ejecución del trabajo en las herramientas reales y la responsabilidad del resultado siguen siendo mías. Por eso indico siempre qué partes de mi trabajo se han hecho con ayuda de IA: no pretendo adueñarme del trabajo de la IA ni hacerlo pasar por mío.

## Licencia

- **Código** (Verilog, testbenches, SDC y scripts): [Apache 2.0](LICENSE). Conserva el fichero [NOTICE](NOTICE) en cualquier redistribución.
- **Documentación y figuras** (`docs/`, `figures/`): [CC BY 4.0](LICENSE-docs).

Genus, Xcelium, SimVision, Innovus, Voltus y Virtuoso son marcas de Cadence Design Systems, Inc. El simulador en línea HDLsim (https://hdlsim.uv.es) es obra de Fernando Pardo Carpio; este proyecto solo lo usa como herramienta y no incluye ninguna parte de él.

## Cómo citar

> Sanchis Muñoz, J. (2026). *Temporizador de cuenta atrás: del RTL al layout. Proyecto completo RTL-to-GDS.* https://github.com/ikn00s/rtl-to-gds-complete-example

Ver también [CITATION.cff](CITATION.cff).

## Autor

**Javier Sanchis Muñoz** · javio@javio.org · [github.com/ikn00s](https://github.com/ikn00s)
