# Countdown timer: complete RTL-to-GDS example

🇪🇸 [Versión en castellano](README.es.md)

Complete design of a digital integrated circuit, a **countdown timer**, from the idea to the manufacturing files: RTL description in Verilog, verification with a testbench, logic synthesis with **Cadence Genus**, gate-level simulation with real delays (SDF) and physical implementation with **Cadence Innovus** in the generic 45 nm technology (gpdk045), with timing, power and voltage-drop analysis (**Voltus**).

The repository includes the source code, the flow scripts, the figures and a **step-by-step guide** (in Spanish and English) to reproduce the whole project, including the real problems that come up and how to solve them.

## Documentation

| Document | Spanish | English |
|---|---|---|
| Complete project guide (about 90 pages) | [Guion_Temporizador_RTL_a_Layout_ES.pdf](docs/Guion_Temporizador_RTL_a_Layout_ES.pdf) | [Countdown_Timer_RTL_to_Layout_EN.pdf](docs/Countdown_Timer_RTL_to_Layout_EN.pdf) |
| Metrics of a digital design: how to obtain and compare them (13 pages) | [Metricas_Diseno_Digital_ES.pdf](docs/Metricas_Diseno_Digital_ES.pdf) | [Design_Metrics_EN.pdf](docs/Design_Metrics_EN.pdf) |

## Structure

```
rtl/        Temporizador.v                  RTL design (FSM, 500 Hz clock)
tb/         Test_Temporizador.v             Self-checking RTL testbench
            Test_Temporizador_puertas.v     Gate-level testbench with SDF
synth/      constraints.sdc                 Timing constraints (250 MHz)
            genus_script.tcl                Genus synthesis script
pnr/        temporizador.view               Innovus MMMC view
            Temporizador_pins.io            Pin placement
            temporizador_power.tcl          Power connections for power analysis
docs/       PDF guides (Spanish and English)
figures/    Diagrams (SVG/PNG), tool screenshots and simulation waveforms
results/    Summary of the reference results
```

Signal and module names in the code are in Spanish (`cuenta`, `estado_actual`, `Temporizador`); the comments are in English.

## How to reproduce it

You need an environment with the Cadence tools (Xcelium, Genus, Innovus/Voltus) and the gpdk045 PDK with the gsclib045 library. **The tools, the PDK and the libraries are not included in this repository**; the paths in the scripts (`/eda/...`) are those of the installation used and must be adapted. The RTL simulation can also be run with Icarus Verilog or with the online simulator [HDLsim](https://hdlsim.uv.es).

The guide uses one folder per stage. Copy the files as follows:

| Guide working folder | Repository files |
|---|---|
| `Descripcion/` | `rtl/Temporizador.v`, `tb/Test_Temporizador.v` |
| `Sintesis/` | `rtl/Temporizador.v`, `synth/*` |
| `SimulaPuertas/` | `tb/Test_Temporizador_puertas.v` |
| `Implementacion/` | `pnr/*` |

```bash
# RTL simulation (Icarus)
iverilog -o run rtl/Temporizador.v tb/Test_Temporizador.v && ./run

# Synthesis (from Sintesis/)
genus -f genus_script.tcl

# Implementation (from Implementacion/): follow chapter 5 of the guide
innovus -stylus
```

## Reference results

| Metric | Synthesis (Genus) | Implementation (Innovus) |
|---|---|---|
| Logic cells | 170 (133 comb. + 37 registers) | 176 (+38 endcaps and 255 fillers) |
| Cell area | 448.0 µm² | ≈ 458 µm² (core 1124 µm², die 1505 µm²) |
| Setup WNS / f_max | 2.245 ns / 570 MHz | 1.986 ns / 497 MHz |
| Hold WNS | — | 0.069 ns |
| Total power (0.9 V, 125 °C, 250 MHz) | 37.68 µW | 41.24 µW |
| Maximum voltage drop | — | ≈ 26 µV (Metal1 rails) |
| DRC / connectivity / antenna violations | — | 0 / 0 / 0 |

More details in [results/summary.md](results/summary.md).

## Context

The project was carried out as coursework for the Digital CMOS Design Laboratory course of the Multinational Master's Degree in Microelectronics at the Universitat de València (academic year 2026/27), **outside the master's class hours**. The workflow is the one learned in the course, and everything was run on the university's Cadence tool server, with academic licences.

The aim has been to capture in a single document the work done and the experience gained, so that anyone can reproduce the complete project step by step.

Developing it, including running the flow on the tools, debugging, the documentation and the GitHub repository, took about 20 hours. Reproducing it by following the guide takes about 7.5–10 hours; the guide gives the estimated time for each stage.

## Authorship and origin of the material

All the content is the author's own work: the design, the code, running the flow, the results, the screenshots, the figures and the writing. From the course, only the proposal of designing a timer and the workflow learned have been taken; no text, figure, screenshot or code from the course material has been reused. The guide was written by running the complete flow step by step and solving by trial and error the problems that came up.

## Use of artificial intelligence

An AI assistant (Claude, by Anthropic) was used in the project to debug the design and the scripts, interpret the tool logs, refine the workflow, answer technical questions, gather and generate the documentation, and prepare and upload the project to GitHub.

**Why I use AI.** Working with an AI assistant lets me reach places I could not reach on my own, or at least not in such a short time. I see it as an exoskeleton for the brain: the difference between ploughing with a hoe and ploughing with a tractor. The tractor does not decide what to sow or where; those decisions, running the work on the real tools and the responsibility for the result remain mine. That is why I always state which parts of my work were done with AI assistance: I do not intend to claim AI work as my own.

## License

- **Code** (Verilog, testbenches, SDC and scripts): [Apache 2.0](LICENSE). Keep the [NOTICE](NOTICE) file in any redistribution.
- **Documentation and figures** (`docs/`, `figures/`): [CC BY 4.0](LICENSE-docs).

Genus, Xcelium, SimVision, Innovus, Voltus and Virtuoso are trademarks of Cadence Design Systems, Inc. The online simulator HDLsim (https://hdlsim.uv.es) is the work of Fernando Pardo Carpio; this project only uses it as a tool and does not include any part of it.

## How to cite

> Sanchis Muñoz, J. (2026). *Countdown timer: from RTL to layout. A complete RTL-to-GDS project.* https://github.com/ikn00s/rtl-to-gds-complete-example

See also [CITATION.cff](CITATION.cff).

## Author

**Javier Sanchis Muñoz** · javio@javio.org · [github.com/ikn00s](https://github.com/ikn00s)
