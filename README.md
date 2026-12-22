# CapSense on IHP SG13G2

Switched-capacitor readout for a capacitive pressure sensor (Murata SCB10H), ported from SCL 0.8 µm / 5 V to the open IHP SG13G2 130 nm PDK at 3.3 V (analog) and 1.2 V (digital). RTL, transistor sizing, layout and sign-off use open-source tools only.

![Chip layout](docs/img/chip.png)

## Status

| Check | Tool | Result |
|---|---|---|
| Full-chip DRC with density, antenna, recommended rules | KLayout, IHP deck | **0 violations** |
| Full-chip LVS (pads, analog, digital) | KLayout, IHP deck, flat | **match** |
| Core LVS | KLayout and Netgen | **match** in both |
| Core DRC | KLayout and Magic | **0 violations** in both |
| RTL simulation and post-route gate simulation | Icarus | 4412 checks, 0 errors each |
| RTL vs routed netlist | Yosys SAT, induction | proven equivalent |
| Digital timing at 1 MHz, 3 corners | OpenSTA (estimated wires) | setup slack 898 ns, hold slack 0.13 ns |

LVS and DRC both pass on the final filled GDS in `gds/`.

Die: 1280 x 1253 µm = **1.60 mm²**, 24 pads, seal ring and fill included. Reports are in `signoff/`.

## Simulated performance (ngspice, PSP103 models)

TT, 27 °C, 3.3 V unless stated. Tables are in `sim/results/`; `sim/run_characterization.py` repeats them.

| Quantity | Schematic | Post-layout (C extraction) |
|---|---|---|
| Slope, 95–105 kPa | 12.37 mV/kPa | 12.32 mV/kPa |
| Output at 0 / 30 / 100 / 120 kPa | −808 / −583 / 115 / 382 mV | −802 / −578 / 116 / 382 mV |
| Peak voltage on the sensor drive plate (TXP), after start-up | 3.65 V | 3.36 V |
| Same, first three frames after power-up | 4.32 V | 4.31 V |
| Power from 3.3 V | 365 µW | 366 µW |
| Noise per sample (100 µs frame) | 179 µV rms = 14.5 Pa rms | – |

The output follows a + b·Cs·10 pF/(Cs + 10 pF) within 0.24 mV over 0–120 kPa, so the curve is the known charge-sharing law and can be inverted in software.

![Verification](docs/img/verification.png)

| Condition | Result |
|---|---|
| 45 PVT corners (TT/SS/FF/SF/FS, −40/27/125 °C, 2.97/3.3/3.63 V, schematic) | slope 11.06–13.65 mV/kPa; divided by supply it stays within −0.6/+0.4 % |
| Settling after a pressure step | at most 0.64 mV change in the third frame |
| Input common-mode error over PVT | at most 38 mV |
| Post-layout corners (6) | slope 11.07–13.51 mV/kPa, TXP peak at most 3.70 V at 3.63 V supply |
| Mismatch, 30 seeds, 95 kPa | output 55.1 mV, SD 7.6 mV (0.62 kPa); slope SD 0.07 % |
| Sensor tolerance, 7.32 to 14.50 pF | −732 to 867 mV, not clipped |
| Noise at TT 125 °C / SS −40 °C 2.97 V / FF 125 °C 3.63 V | 206 / 155 / 210 µV rms |
| Start-up, SS 125 °C 2.97 V | within 1 mV from the 12th frame (1.2 ms) |

Noise is the root sum of squares of the `.noise` result in the transfer phase, the same in the reset phase, and kT/C of the sensor and sampling capacitors. Noise slower than about 4 kHz is taken as cancelled by the reset. ADC noise is not included.

## Compared with the 800 nm design

| | SCL 800 nm, 5 V | IHP 130 nm, 3.3 V | Consequence |
|---|---|---|---|
| Slope, 95–105 kPa | 15.96 mV/kPa (v1, schematic) | 12.32 mV/kPa (post-layout) | less output, because of the lower supply |
| Slope per supply volt | 3.19 | 3.73 | 17 % more after resizing |
| OTA gain, unity-gain frequency | 87.5 dB, 1.37 MHz (5 pF) | 77 dB, 1.07 MHz (7 pF) | still settles in the 33.5 µs window |
| Power | 3.42 mW (with track-and-hold and buffers) | 0.37 mW (core only) | not the same blocks |
| RX plate reset to ground, then switched to mid-supply | same circuit | throws the TX plate to 4.27 V, limit 3.63 V | RX now resets to VREF; **fixed after start-up**, see open item 1 |
| Common-mode loop | in range at the tested corners | too much gain in FF, 3.63 V | 6.4 mV ripple; **fixed** |
| Reference-clock delay | inverter with a 16 µm long gate | gate node was driven to 6.9 V | replaced by an RC; **fixed** |

## Sensitivity options (schematic, not in the layout)

| Option | Slope (mV/kPa) | Noise (Pa rms) | Checked range |
|---|---|---|---|
| A: this chip | 12.4 | 14.5 | 0–120 kPa |
| B: Cfb 2.5 pF | 17.3 | 13.7 | 30–120 kPa |
| C: Cs 15 pF, Ccm 16 pF | 18.2 | 12.0 | 0–120 kPa |
| D: B and C | 25.4 | 11.5 | 30–120 kPa |
| E: Cfb 1 pF, reference 10.5 pF | 41.9 | 12.8 | 85–115 kPa |
| F: E with Cs 15 pF, Ccm 16 pF | 61.1 | 10.9 | 85–115 kPa |

More gain mostly relaxes the ADC. Averaging lowers the noise itself: 100 frames (10 ms) would give about 1.5 Pa rms if the samples are independent. Only TT, 27 °C, 3.3 V was run for B to F. In D, E and F the summing node dips to −0.3 to −0.6 V, which can forward-bias junctions.

## What changed in the port

| SCL design (OS0223 v3) | This design |
|---|---|
| 5 V, 0.8 µm N/P | `sg13_hv_nmos` / `sg13_hv_pmos`, 3.3 V, W and L about half |
| 2.5 V common mode | 1.65 V, still generated on chip |
| MOS-gate capacitors, series pair with precharged midpoint in feedback | `cap_cmim`; the midpoint bias network is no longer needed |
| RPP and 140 µm long MOS resistors | `rhigh` |
| RTL phase generator in SCL cells | **same Verilog**, `sg13g2_stdcell` at 1.2 V, 12 level shifters |
| Transistor-level shift register / SR latch for the correction window | two flip-flops and an OR in `rtl/capsense_digital.v`; the window opens 1 µs later |
| IREF filter: MOS capacitors, long-channel MOS resistors | 71 pF MIM, 2.8 MΩ `rhigh` |
| RX plate reset to ground | RX plate reset to VREF: removes the jump that overvolted TXP in normal operation |
| 16 µm delay inverter in the reference clock | 125 kΩ and 0.3 pF |
| – | antenna diode on the IREF control node |

`analog/design.py` lists every device with its original SCL device number. The simulation netlist, LVS netlist, schematics and layout are all generated from it.

## Open items before tape-out

1. **Overvoltage at power-up.** In the first three frames the summing nodes are still high, and TXP/TXN jump to 4.0–4.3 V when PHIT closes, against the 3.63 V limit used here. From the fourth frame on the peak is 3.36 V. This needs a start-up clamp on the summing nodes or a reliability case.
2. **Short overshoots at the top supply corner.** At 3.63 V, FF, −20 °C the post-layout scan finds short gate-coupling peaks up to 3.93 V, against the 3.63 V limit used here. At 3.3 V nothing exceeds 3.58 V once settled. Check with IHP reliability rules or limit the supply.
3. The output is proportional to the 3.3 V supply. Use the same supply as the ADC reference, or regulate it.
4. Each chip needs a one-point offset calibration (mismatch, 7.6 mV SD).
5. Not simulated: wire resistance, pads and package, post-layout noise and mismatch, all 45 corners after layout, sensor temperature drift.
6. The digital block is in the chip LVS, but the analog post-layout runs drive the core with ideal 1.2 V phases.
7. VSS and IOVSS meet only through the substrate on chip. Join them on the board.

## Reproduce

On Ubuntu 24.04 x86-64. The first line compiles four tools from pinned commits, about 70 minutes on 2 cores; it is needed once.

```bash
tools/setup.sh                        # installs the exact tools and PDK in ~/capsense-tools
source ~/capsense-tools/env.sh
make reproduce
```

Or in a container: `docker build -t capsense . && docker run --rm -v "$PWD":/work -w /work capsense make reproduce`

| Command | What it does | Time, 2 cores |
|---|---|---|
| `make quick` | versions, RTL simulation, one post-layout simulation | 6 min |
| `make check` | LVS, DRC with density and antenna, and post-layout simulation of the shipped files | about 20 to 28 min |
| `make reproduce` | rebuilds RTL and sizing to GDS, compares it with the shipped GDS shape by shape, then runs every check | 24 to 33 min |
| `make characterize` | pressure range, 45 PVT corners, mismatch, noise | about 2 h |

Each run works on a copy in `build/`, prints claim against result with PASS or FAIL, and writes `build/<command>/report.md`. A report from a clean clone is in [`signoff/reproduce_report.md`](signoff/reproduce_report.md).

| Tool | Version |
|---|---|
| PDK | [IHP-Open-PDK](https://github.com/IHP-GmbH/IHP-Open-PDK) at `e73adb4045731ddec21634146d536380057f6a26`, SG13G2 |
| OpenROAD | 2.0-12381-g01bba3695 |
| KLayout | 0.30.14 (layout scripts), 0.30.9 (DRC and LVS decks) |
| Magic, Netgen | 8.3.718, 1.5.337 |
| Yosys, Icarus Verilog | 0.72, 13.0 |
| ngspice, OpenVAF-Reloaded | commits `69fd6d47`, `c73ac1ee` |
| Xschem | Ubuntu package, for viewing only |

No proprietary tool was used for this version. The layout is generated by the scripts in `layout/` and `chip/`; nothing is drawn by hand.

| Path | Content |
|---|---|
| `gds/` | final chip, core and digital GDS |
| `rtl/`, `digital/` | Verilog, testbench, synthesis, place and route |
| `analog/design.py` | all device sizes |
| `xschem/` | editable schematics (`xschem --rcfile xschemrc capsense_analog.sch`) |
| `layout/`, `chip/` | layout generators and routing |
| `sim/` | benches and results (`run_pressure.py`, `run_characterization.py`) |
| `netlist/`, `pex/`, `signoff/` | LVS netlists, extracted netlist, reports |

## Pads (counter-clockwise from bottom left)

- Bottom, left to right: TRIM7, TRIM6, VDDA (3.3 V), TRIM5, TRIM4, TRIM3
- Right, bottom to top: TRIM2, TRIM1, TRIM0, RST_N, CLK_1MHZ, SAMPLE_VALID
- Top, right to left: SENSN, OUTN, VREF, VDDA, OUTP, SENSP
- Left, top to bottom: IOVDD (3.3 V), IOVSS, VSS, VDD12 (1.2 V), IOVSS, IOVDD

Nominal trim code: TRIM[7:0] = 01110011.

## Licence

Design sources: Apache-2.0 (`LICENSE`). Documentation: CC-BY-4.0. The original circuit is the MIT-licensed [CapSense_SEC_7](https://github.com/Shreyasilver22/CapSense_SEC_7); see `NOTICE`.
