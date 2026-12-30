# 8-Bit 10 MS/s Asynchronous SAR ADC

IEEE SSCS Chipathon 2026 (Track A)  
Team A49: Berkah Saluyu (Institut Teknologi Bandung)

This repository contains the schematics, physical layout, reference Layout Versus Schematic (LVS) netlists, and verification scripts for a full-rail 8-bit 10 MS/s asynchronous successive-approximation register (SAR) analog-to-digital converter (ADC) in GlobalFoundries 180 nm MCU (GF180MCU Variant D, 3.3 V, 5-layer metal [5LM], metal-insulator-metal capacitor option B [MIM-B]).

---

## Architecture Overview

The top-level macro (`sar_adc_top`) is a single-ended, self-timed 8-bit charge-redistribution SAR ADC aligned to the `605 µm × 1110 µm` `A49_BV` Design Exchange Format (DEF) project slot (`DIEAREA ( 0 0 ) ( 121000 222000 )`, `UNITS DISTANCE MICRONS 200`). It integrates all sub-blocks inside a P+ substrate guard ring with analog fill-blocking layers (`Metal1_BLK` to `Metal5_BLK`, datatype `*/5`, and no local `*/4` dummy metal fill) and non-slotted (`< 30 µm`) Metal 5 `vdd`/`vss` supply straps. The pad interface provides 14 functional pads (`W12–W22`, `N01–N03`) and 83 digital I/O control ports tied to `vdd` (27) or `vss` (56) through `rm2` (`Metal2_Res` `110/12` + `RES_MK` `110/5`) resistors for 97-port DEF and LVS compliance.

| Block | Cell | Summary |
| :--- | :--- | :--- |
| Secondary analog ESD | `io_secondary_5p0` | Electrostatic discharge (ESD) protection on `vin` and `vref`: `4× diode_nd2ps_06v0` to `vss`, `4× diode_pd2nw_06v0` to `vdd`, and a `ppolyf_u` (`W=40 µm, L=10 µm`) series resistor per analog input. |
| Sample-and-hold | `sample_hold` | Full-rail transmission-gate sampling switch with dummy compensation driving an on-chip MIM hold capacitor (`cap_mim_2f0_m4m5_noshield`, `30 µm × 25 µm`). |
| Capacitive DAC | `cdac_8bit` | 8-bit binary-weighted MIM-B capacitive digital-to-analog converter (`2.0 fF/µm²`) with parallel CMOS bottom-plate drivers on MSB/MSB-1 (`bit6`, `bit7`), top-plate reset (`dac_rst`), and on-chip `vref` MIM decoupling (`dec_vref`). |
| Dynamic comparator | `strongarm_comp` | Full-rail dynamic StrongARM comparator with 4-NAND2 XOR completion detection (`comp_xor_fast`) and buffered output drivers. |
| Asynchronous SAR controller | `async_sar` | Self-timed domino control loop, 8-bit shift and bit registers, delay chains, and an isolated fan-out-of-4 (FO4) output buffer on `dout[0]`. |

---

## Verification Summary & Simulated Performance

### Physical & DEF Interface Sign-Off (`layout/sar_adc/sar_adc_top.gds`)

| Check | Status | Details |
| :--- | :---: | :--- |
| `A49_BV` DEF alignment (`reports/def_alignment.json`) | **PASS** | `605 × 1110 µm` `PR_bndry` (`0/0`), `97/97` logical pins, `121/121` Metal2 rectangles, `14/14` `info.yaml` functional pads |
| Installed GF180MCU Design Rule Check (DRC) (`flat`, `offgrid=true`, `5LM/11K/MIM B`) | **PASS** | `0` violations (`651` categories) |
| Installed Antenna DRC (`deep`) | **PASS** | `0` violations (`12` categories) |
| Committee Issue #78 DRC (`all,-density`, deep & flat) | **PASS** | `0` violations (`766` categories; dummy fill deferred to chip integration) |
| Magic 8.3.486 + Netgen 1.5.272 LVS (`cdl/sar_adc_top.spice`) | **PASS** | `Circuits match uniquely.` (`874/874` top-level instances / `878` flattened primitives, `451/451` nets, `97/97` pins, `0` property errors) |
| KLayout `gf180mcu.lvs` (`netlist/sar_adc_top_klayout_lvs.spice`) | **PASS** | `Congratulations! Netlists match.` (`0` warnings) |

### Post-layout simulation results

The current layout completed all six sampled conversions, but four missed the accuracy check (`|code error| <= 1 LSB` with `dout[0]` settled within 10%/90% of supply at `done`). The least significant bit met its voltage threshold when `done` rose in all six cases, and the codes measured 2 ns later matched those at `done`.

#### Current layout · `5095affbcfe1`

The inputs were 128.5, 129.5 and 192.0 least significant bits (LSB). Each column shows the measured output followed by its error relative to the expected code; a cycle passes when `|error| <= 1 LSB` and `dout[0]` meets the 10%/90% settling threshold.

| Simulation | Expected 128 | Expected 129 | Expected 192 | Conversion time | Checks passed |
| --- | ---: | ---: | ---: | ---: | ---: |
| [Typical, 3.30 V, 27 °C](reports/simulation/nominal/results.json) | 129 (+1) | 130 (+1) | 194 (+2) | 59.78–61.33 ns | 2 of 3 |
| [Fast, 3.63 V, −40 °C](reports/simulation/cold/results.json) | 130 (+2) | 132 (+3) | 196 (+4) | 40.55–41.55 ns | 0 of 3 |

The cold run used high resistance and typical capacitance. It stopped before the 1 LSB input. These spot checks do not establish accuracy across all 256 codes.

**Reference voltage.** The [cold diagnostic](reports/simulation/diagnostics/ideal_reference/results.json) reduced the reference metal resistance to nearly zero. All three output codes stayed the same. The input protection resistor still showed a peak drop of 0.611 V at a peak reference current of 8.25 mA. This points to the resistor as a contributor to the error. The diagnostic did not isolate it as the sole cause.

**Reset stress.** At 3.63 V and −40 °C, the [original 223.35 LSB input](reports/simulation/reset/results_table.csv) produced code 228 (`3.675 V` peak reset gate-oxide voltage). The [follow-up sweep](reports/simulation/reset_code_223/results_table.csv) tested two adjusted inputs: Trial 1 (`218.35 LSB`, code 222) peaked at `3.807 V` gate-oxide voltage and `4.397 V` drain-to-source voltage during reset, and Trial 2 (`219.47 LSB`, code 223) peaked at `3.719 V` gate-oxide voltage and `4.314 V` drain-to-source voltage during reset (neither exceeded `3.90 V` during reset). During conversion, the monitored gate voltage difference peaked at `3.927 V` and exceeded `3.90 V` for `123 ps` in both trials. Reliability review remains open.

#### Previous layout · `6e467e528960`

The following measurements come from the previous layout (`6e467e528960`). The current layout (`5095affbcfe1`) still needs its own dynamic, corner, and power simulations.

| Test | Recorded result |
| --- | --- |
| [Dynamic accuracy](reports/simulation/previous_layout/performance/fft16_99fs_summary.json) | A 16-sample Fast Fourier Transform (FFT) at 10 MS/s with a 1.875 MHz input at 99% of full scale gave 7.508 effective number of bits (ENOB), 46.96 dB signal-to-noise-and-distortion ratio (SNDR), 51.17 dBc spurious-free dynamic range (SFDR), and −47.18 dB total harmonic distortion (THD). |
| [Power](reports/simulation/previous_layout/performance/fft16_99fs_summary.json) | At 27 °C, the supply drew 2.262 mW and the reference drew 1.071 mW. Total power was 3.333 mW, or 333.31 pJ per conversion. The Walden figure of merit was 1,831 fJ per conversion step. |
| [Timing and output checks](reports/simulation/previous_layout/performance/results.json) | All four tests passed. At the slow corner (125 °C, 2.97 V) with a 50 fF load, the longest conversion took 104.05 ns of the 105 ns budget at 8 MS/s. |
| [Supply rail checks](reports/simulation/previous_layout/partial_rails/results.json) | At fast cold (`FF −40 °C`, 3.63 V): full flat-RC high-resistance (`R1`) timed out at 1,800 s; flat-RC typical-resistance (`R2`, `+5/+7/+8 LSB`) and flat-RC shorted-rail (`R3`, `+2/+3 LSB`) failed accuracy; local-RC high-resistance (`R4`, `0/0 LSB`) passed. |
| [Reset stress](reports/simulation/previous_layout/reset/results_table.csv) | Peak gate-oxide voltage ranged from 4.069 to 5.188 V. All four runs exceeded 3.90 V during reset. |

The [simulation directory](reports/simulation/) includes the JSON results and CSV tables. Chip-level dummy fill, foundry Calibre DRC, confirmation of the `ppolyf_u` bulk convention and silicon measurements remain open.

---

## Tapeout and Verification Artifacts

| Artifact | Path | Description |
| :--- | :--- | :--- |
| Project manifest | [`info.yaml`](info.yaml) | Chipathon 2026 metadata, 14-pin `A49_BV` pad mapping, and DEF/DRC/LVS readiness flags |
| Automated LVS config | [`lvs_config.json`](lvs_config.json) | Top-level LVS configuration (`sar_adc_top`: `layout/sar_adc/sar_adc_top.gds` vs. `cdl/sar_adc_top.spice`) |
| Export control form | [`documents/Export_Control_GF_Rev2.pdf`](documents/Export_Control_GF_Rev2.pdf) | Signed GlobalFoundries Export Control document (`EAR99`) |
| Top-level GDSII | [`layout/sar_adc/sar_adc_top.gds`](layout/sar_adc/sar_adc_top.gds) | Final full-rail macro (`605 × 1110 µm`, 97 DEF ports, SHA-256 `5095affbcfe186346727c0cc7ac08b8b2d72bf87b0aba99faee62bdbb3a85487`) |
| Netgen LVS netlist | [`cdl/sar_adc_top.spice`](cdl/sar_adc_top.spice) | Golden 97-port SPICE netlist for Magic + Netgen LVS (SHA-256 `7b82cff67cbc7b5a31023b8384f88b7f78ca5d28bd814c2acc8416645211c826`) |
| Simulation | [sar_adc_top.spice](netlist/sar_adc_top.spice) and [sar_adc_top_golden.spice](netlist/sar_adc_top_golden.spice) | Identical 97-port ngspice includes. Use either one in a testbench. The second name supports existing scripts. |
| Schematic | [sar_adc_top.sch](xschem/sar_adc/sar_adc_top.sch) and [sar_adc_top.sym](xschem/sar_adc/sar_adc_top.sym) | Open the top schematic in Xschem to inspect the hierarchy and the 83 I/O control connections in addition to the 14 functional pads. |
| Standalone blocks | [Layouts](layout/sar_adc/blocks/), [schematics](xschem/sar_adc/blocks/) and [CDLs](cdl/) | The [verification guide](docs/VERIFICATION.md#standalone-blocks) explains how the 39 layouts correspond to 47 electrical blocks. |
| KLayout LVS netlist | [`netlist/sar_adc_top_klayout_lvs.spice`](netlist/sar_adc_top_klayout_lvs.spice) | Golden 97-port SPICE netlist for KLayout native LVS (SHA-256 `c56440e8fa1a333bd26a2e326ceec2d820fee92841e674f6f8e104bdaefc8559`) |
| DEF alignment report | [`reports/def_alignment.json`](reports/def_alignment.json) | Verified `A49_BV.def` die area, 97-port, and 121-shape coverage report |
| DEF interface checker | [`verification/check_def_interface.py`](verification/check_def_interface.py) | KLayout batch script verifying `info.yaml`, `A49_BV.def`, GDS pins, and netlist port order |
| Silicon test plan | [`docs/TEST_PLAN.md`](docs/TEST_PLAN.md) | Pinout, timing protocol, PCB filtering, lab instruments, and silicon bring-up checks |
| Verification guide | [`docs/VERIFICATION.md`](docs/VERIFICATION.md) | DRC, antenna, DEF interface, and LVS verification commands |
| LVS guide | [`docs/LVS_GUIDE.md`](docs/LVS_GUIDE.md) | Magic + Netgen and KLayout LVS workflow and troubleshooting |

---

## Physical Verification Guide (DRC, DEF Interface, and LVS)

All verification commands run inside the `hpretl/iic-osic-tools:chipathon26` Docker container against GF180MCU Variant D (`gf180mcuD`).

### 1. Start the Container

```bash
docker run --rm -it \
  -v $(pwd):/foss/designs/chipathon26-SAR_ADC \
  -w /foss/designs/chipathon26-SAR_ADC \
  hpretl/iic-osic-tools:chipathon26 --skip bash
```

### 2. Design Rule Checking (KLayout DRC & Antenna)

```bash
# Main DRC (top-level sar_adc_top.gds)
python3 /foss/pdks/gf180mcuD/libs.tech/klayout/tech/drc/run_drc.py \
  --path=layout/sar_adc/sar_adc_top.gds \
  --variant=D \
  --thr=8 \
  --run_dir=reports/drc_sar_adc_top

# Antenna DRC
python3 /foss/pdks/gf180mcuD/libs.tech/klayout/tech/drc/run_drc.py \
  --path=layout/sar_adc/sar_adc_top.gds \
  --variant=D \
  --antenna_only \
  --thr=8 \
  --run_dir=reports/antenna_sar_adc_top
```

This macro intentionally omits local dummy metal fill (`*/4`); dummy fill and chip-level density checks are applied during chip integration.

### 3. DEF Interface Check (`A49_BV`)

```bash
klayout -b -zz -r verification/check_def_interface.py -rd archive=/path/to/A49.def.tgz
```

### 4. Layout Versus Schematic (Magic + Netgen LVS)

```bash
./scripts/run_netgen_lvs.sh \
  layout/sar_adc/sar_adc_top.gds \
  sar_adc_top \
  cdl/sar_adc_top.spice
```

Inspect `lvs/reports/sar_adc_top_comp.out`:
```text
Device classes sar_adc_top and sar_adc_top are equivalent.
Final result: Circuits match uniquely.
```

---

## Repository Structure

```text
chipathon26-SAR_ADC/
├── info.yaml                               # Chipathon 2026 project manifest and 14-pin pad mapping
├── lvs_config.json                         # Automated top-level LVS configuration
├── Makefile                                # Inherited LibreLane template Makefile (legacy async_sar DRC/LVS targets)
├── AUTHORS.md                              # Team and upstream template contributors
├── CREDITS.md                              # Upstream template and workshop padring attribution
├── documents/
│   └── Export_Control_GF_Rev2.pdf          # Signed GF export control document
├── docs/
│   ├── TEST_PLAN.md                        # Silicon bring-up and bench test plan
│   ├── VERIFICATION.md                     # DRC, DEF interface, and LVS verification guide
│   ├── LVS_GUIDE.md                        # Magic + Netgen and KLayout LVS guide
│   ├── PRD_8bit_Async_SAR_ADC_GF180MCU_3V3.md # Historical pre-design literature PRD
│   ├── chipathon_tools_guide.md            # IIC-OSIC-Tools host and container command guide
│   ├── reproducing-docker.md               # Inherited upstream workshop-slot Docker guide
│   ├── reproducing-native.md               # Inherited upstream workshop-slot Nix guide
│   ├── workshop-slot-spec.md               # Inherited upstream workshop-slot pad specification
│   └── images/                             # Schematic, layout, and simulation plots
├── cdl/
│   ├── sar_adc_top.spice                   # Golden 97-port Netgen LVS SPICE netlist
│   └── *.spice                             # 47 block netlists with their dependencies
├── layout/
│   └── sar_adc/
│       ├── sar_adc_top.gds                 # Top-level handoff GDSII (605 µm × 1110 µm, 97 DEF ports)
│       └── blocks/                         # 39 standalone layouts from the top GDS and separate fill references
├── netlist/
│   ├── sar_adc_top_klayout_lvs.spice       # Golden 97-port KLayout LVS SPICE netlist
│   ├── sar_adc_top.spice                   # 97-port ngspice include
│   ├── sar_adc_top_golden.spice            # Identical copy for existing testbenches
│   └── *.spice                             # Controller and comparator simulation files
├── lvs/
│   └── gf180mcuD_setup.tcl                 # Netgen setup deck for GF180MCU Variant D
├── reports/
│   ├── def_alignment.json                  # Verified A49_BV DEF alignment report
│   └── simulation/                         # Post-layout JSON and CSV simulation result tables
├── scripts/
│   ├── sync_block_cdl.py                   # Export standalone electrical blocks
│   ├── run_drc.py                          # KLayout DRC runner
│   ├── run_netgen_lvs.sh                   # Magic extraction + Netgen LVS runner
│   └── run_docker_iic.sh                   # IIC-OSIC-Tools Docker wrapper
├── verification/
│   ├── check_def_interface.py              # Compare DEF, GDS, info.yaml and four top netlists
│   └── sync_*.py                           # Regenerate and check the design files
└── xschem/
    └── sar_adc/                            # Xschem schematics, symbols, and SPICE testbenches
```

---

## License

Developed by Team A49 Berkah Saluyu (Institut Teknologi Bandung) for IEEE SSCS Chipathon 2026 under the [Apache-2.0](LICENSE) License.
