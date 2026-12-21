# 8-Bit 10 MS/s Asynchronous SAR ADC

IEEE SSCS Chipathon 2026 (Track A)  
Team A49: Berkah Saluyu (Institut Teknologi Bandung)

[![DRC Status](https://img.shields.io/badge/DRC-PASS%20(0%20errors)-brightgreen)](docs/VERIFICATION.md)
[![LVS Status](https://img.shields.io/badge/LVS-MATCH%20(100%25)-brightgreen)](docs/VERIFICATION.md)
[![PDK](https://img.shields.io/badge/PDK-GF180MCU--D%20(3.3V)-blue)](info.yaml)
[![Team](https://img.shields.io/badge/Team-A49%20Berkah%20Saluyu-orange)](info.yaml)

This repository contains the schematics, physical layout, golden netlists, and verification scripts for an 8-bit 10 MS/s asynchronous successive-approximation register (SAR) analog-to-digital converter (ADC) in GlobalFoundries 180 nm MCU (GF180MCU Variant D, 3.3 V, 5LM).

---

## Project Overview

The converter (`sar_adc_top`) is a single-ended, self-timed 8-bit charge-redistribution SAR ADC inside the 605 µm × 1110 µm `A49_BV` project slot:
- Top-level integration (`sar_adc_top`): Combines all sub-blocks inside a P+ substrate guard ring with analog fill-blocking layers (`Metal1_BLK` to `Metal5_BLK`, datatype `*/5` over `(106, 339)` to `(461, 568)` µm; no local `*/4` dummy metal fill), 14 functional pins (`W12–W22`, `N01–N03`), and 83 digital I/O control pins tied to `vdd` (27) or `vss` (56) through `rm2` (`Metal2_Res` `110/12` + `RES_MK` `110/5`) resistors for 97-port LVS compliance.
- Asynchronous SAR controller (`async_sar`): Self-timed domino loop, TSPC flip-flops (`dff_cell`, `dff_cell_set`), 8-bit shift register (`shift_reg_8bit`), bit registers (`bit_reg`), and delay chains (`async_start_delay`, `async_delay_chain`).
- Dynamic StrongARM comparator (`strongarm_comp`): Regenerative latch (`strongarm_comp_core`) with output buffers and completion detection (`comp_xor_fast`, `comp_nand2`).
- Bootstrapped sample-and-hold (`sample_hold`): Constant-$V_{\text{GS}}$ sampling switch driving a 380 fF sampling capacitor ($C_{\text{hold}}$).
- Capacitive DAC (`cdac_8bit`): 8-bit binary-weighted MIM-B capacitor array (`cap_mim_2f0m4m5_noshield`, 2.0 fF/µm²) with unit-sized CMOS bottom-plate drivers (`cdac_switch_1b`) and top-plate reset (`dac_rst`).

---

## Key Performance Specifications (Post-Layout Flat PEX, `ngspice-42`)

All dynamic, static-linearity, and PVT metrics below come from flat C-only post-layout extraction (`Magic 8.3.486`, `2,008` positive parasitic capacitors, `0` negative capacitors, `83` `rm2` tie-offs, `278` `cap_mim` devices) on the `605 µm × 1110 µm` `v8-8` layout (`layout/sar_adc/sar_adc_top.gds`; fill-blocking layers `*/5` were temporarily stripped on a scratch copy only to avoid a Magic `flatten` obstruction-plane artifact, leaving the handoff GDS unchanged). Flat RC (`extresist`, `9,768` resistors, `3,492` positive capacitors, `0` negative capacitors) cross-checks are noted where measured.

| Parameter | Post-Layout Flat PEX Value | Unit |
| :--- | :--- | :---: |
| Process technology | GlobalFoundries GF180MCU Variant D (5LM, MIM-B) | 180 nm |
| Project slot area (`PR_bndry` `0/0`) | 605 × 1110 | µm² |
| Supply voltage ($V_{\text{DD}}$) / Reference ($V_{\text{REF}}$) | 3.30 / 3.30 | V |
| Resolution | 8 | bits |
| Sampling rate ($f_s$) | 10 (typical; $\le 8$ at SS 125 °C / 2.97 V) | MS/s |
| Track / reset pulse width ($T_{\text{samp}}$) | 15.0 | ns |
| Asynchronous conversion delay ($t_{\text{conv}}$, `start`↓ to `done`↑) | Flat C: 59.66 mean (58.05 to 62.90); Flat RC: 58.30 mean (56.65 to 60.76) | ns |
| Active linear input window ($V_{\text{in}}$) | 0.85 to 2.45 (1.60 $\text{V}_{\text{pp}}$ at $V_{\text{cm}} = 1.65\text{ V}$; 0 to 3.3 V reference range) | V |
| Coherent dynamic test frequency ($f_{\text{in}}$, $M/N = 7/32$) | 2.1875 ($A = 0.75\text{ V}$, $1.50\text{ V}_{\text{pp}}$) | MHz |
| Effective number of bits (ENOB) | 7.76 full-scale normalized (FS, dBFS); 6.63 raw ($1.50\text{ V}_{\text{pp}}$ input) | bits |
| Signal-to-noise-and-distortion ratio (SNDR) | 48.49 full-scale normalized (dBFS); 41.65 raw (dB, $1.50\text{ V}_{\text{pp}}$ input) | dBFS / dB |
| Spurious-free dynamic range (SFDR) | 49.46 | dBc |
| Total harmonic distortion (THD) | -46.54 | dB |
| Differential non-linearity (DNL, 161-pt + 1 mV fine resolve) | 0.35 RMS (-0.60 to +0.61; 0 missing codes, monotonic) | LSB |
| Integral non-linearity (INL, endpoint / best-fit) | 0.35 RMS (-0.74 to +0.79) / 0.28 RMS (-0.61 to +0.71) | LSB |
| Gain error / Midscale offset (161-pt linear fit) | +3.93% (`80.62 LSB/V`, $q_{\text{eff}} = 12.42\text{ mV}$) / +2.53 LSB at 1.65 V | % / LSB |
| Core active power ($P_{\text{core}} = P_{\text{VDD}} + P_{\text{VREF}}$ at 10 MS/s) | Flat C: 3.70 (2.50 + 1.20); Flat RC: 3.51 (2.23 + 1.28) | mW |
| Core Walden figure of merit ($\text{FoM}_W$ at 10 MS/s) | 1702.8 (FS normalized); 3746.5 (raw $1.50\text{ V}_{\text{pp}}$) | fJ/conv-step |
| Physical verification (DRC / Antenna / LVS) | 0 DRC violations / 0 Antenna violations / 100% LVS match (97/97 ports) | - |

> **Full-Scale Normalization Note:** The `ENOB` and `SNDR` values labeled "full-scale normalized (FS, dBFS)" apply a mathematical amplitude normalization of $20\log_{10}(1.65\text{ V} / 0.75\text{ V}) = +6.85\text{ dB}$ from the $1.50\text{ V}_{\text{pp}}$ test sine wave ($A = 0.75\text{ V}$ centered at $V_{\text{cm}} = 1.65\text{ V}$) to the full $3.30\text{ V}_{\text{pp}}$ CDAC reference range ($A_{\text{FS}} = 1.65\text{ V}$). This is standard full-scale normalization (`dBFS`), not digital calibration of ADC errors. The test input is restricted to 0.85 V to 2.45 V because the NMOS StrongARM comparator input stage is not rail-to-rail.

---

## Tapeout and Silicon Test Documentation

| Document / Artifact | Path | Description |
| :--- | :--- | :--- |
| Project configuration | [`info.yaml`](info.yaml) | Chipathon 2026 metadata, 14-pin `A49_BV` pad mapping, and sign-off flags |
| Export control certification | [`documents/Export_Control_GF_Rev2.docx`](documents/Export_Control_GF_Rev2.docx) | Completed GlobalFoundries Export Control form (`EAR99`, HTS `8542.39.0030`) |
| Silicon bring-up and test plan | [`docs/TEST_PLAN.md`](docs/TEST_PLAN.md) | Pinout, timing protocol, PCB filtering, lab instruments, and pass criteria |
| Final handoff GDSII | [`layout/sar_adc/sar_adc_top.gds`](layout/sar_adc/sar_adc_top.gds) | Top-level layout (`605 µm × 1110 µm`, 97 DEF `v8-8` ports, SHA-256 `3550d5f6b3e3190cd88826e0e46f73633b7b2e1166a90551d8dfef161129393e`) |

---

## Physical Verification Guide (DRC and LVS)

All verification commands run inside the `hpretl/iic-osic-tools:chipathon26` Docker container against GF180MCU Variant D (`gf180mcuD`).

### 1. Start the Container

```bash
docker exec -it iic-osic-tools_chipathon_xserver_uid_1000 bash
# Or start a new container instance:
docker run --rm -it \
  -v $(pwd):/foss/designs/chipathon26-SAR_ADC \
  -w /foss/designs/chipathon26-SAR_ADC \
  hpretl/iic-osic-tools:chipathon26 --skip bash
```

### 2. Design Rule Checking (KLayout DRC)

#### A. Full Top-Level DRC (`sar_adc_top.gds`)
```bash
python3 /foss/pdks/gf180mcuD/libs.tech/klayout/tech/drc/run_drc.py \
  --path=layout/sar_adc/sar_adc_top.gds \
  --variant=D \
  --thr=8 \
  --run_dir=reports/drc_sar_adc_top
```

#### B. Metal Density DRC (`M1.d` to `M5.d`)
```bash
python3 /foss/pdks/gf180mcuD/libs.tech/klayout/tech/drc/run_drc.py \
  --path=layout/sar_adc/sar_adc_top.gds \
  --variant=D \
  --density_only \
  --thr=8 \
  --run_dir=reports/drc_sar_adc_top
```

#### C. Antenna Rule DRC
```bash
python3 /foss/pdks/gf180mcuD/libs.tech/klayout/tech/drc/run_drc.py \
  --path=layout/sar_adc/sar_adc_top.gds \
  --variant=D \
  --antenna_only \
  --thr=8 \
  --run_dir=reports/antenna_sar_adc_top
```

#### D. Sub-Block DRC
```bash
# Asynchronous SAR controller
python3 /foss/pdks/gf180mcuD/libs.tech/klayout/tech/drc/run_drc.py \
  --path=layout/sar_adc/blocks/async_sar/async_sar.gds --variant=D --thr=8 --run_dir=reports/drc_async_sar

# 8-bit CDAC array
python3 /foss/pdks/gf180mcuD/libs.tech/klayout/tech/drc/run_drc.py \
  --path=layout/sar_adc/blocks/cdac/cdac_8bit.gds --variant=D --thr=8 --run_dir=reports/drc_cdac_8bit

# StrongARM dynamic comparator
python3 /foss/pdks/gf180mcuD/libs.tech/klayout/tech/drc/run_drc.py \
  --path=layout/sar_adc/blocks/comparator/strongarm_comp.gds --variant=D --thr=8 --run_dir=reports/drc_strongarm_comp

# Bootstrapped sample-and-hold
python3 /foss/pdks/gf180mcuD/libs.tech/klayout/tech/drc/run_drc.py \
  --path=layout/sar_adc/blocks/sample_hold/sample_hold.gds --variant=D --thr=8 --run_dir=reports/drc_sample_hold
```

### 3. Layout Versus Schematic (Magic + Netgen LVS)

#### A. Top-Level LVS (`sar_adc_top`)
```bash
./scripts/run_netgen_lvs.sh \
  layout/sar_adc/sar_adc_top.gds \
  sar_adc_top \
  cdl/sar_adc_top.spice
```

#### B. Sub-Block LVS
```bash
./scripts/run_netgen_lvs.sh layout/sar_adc/blocks/async_sar/async_sar.gds async_sar cdl/async_sar.spice
./scripts/run_netgen_lvs.sh layout/sar_adc/blocks/cdac/cdac_8bit.gds cdac_8bit cdl/cdac_8bit.spice
./scripts/run_netgen_lvs.sh layout/sar_adc/blocks/comparator/strongarm_comp.gds strongarm_comp cdl/strongarm_comp.spice
./scripts/run_netgen_lvs.sh layout/sar_adc/blocks/sample_hold/sample_hold.gds sample_hold cdl/sample_hold.spice
```

#### C. Inspect LVS Report
```bash
cat lvs/reports/sar_adc_top_comp.out
```
Expected result:
```text
Device classes sar_adc_top and sar_adc_top are equivalent.
Circuits match uniquely.
```

---

## Sign-Off Verification Summary

| Cell / Block Name | Function | GDS Path | Golden Netlist | DRC Status | LVS Status |
| :--- | :--- | :--- | :--- | :---: | :---: |
| `sar_adc_top` (TOP) | Top-level 8-bit SAR ADC macro | `layout/sar_adc/sar_adc_top.gds` | `cdl/sar_adc_top.spice` | 0 violations | Match |
| `async_sar` | Self-timed SAR logic controller | `layout/sar_adc/blocks/async_sar/async_sar.gds` | `cdl/async_sar.spice` | 0 violations | Match |
| `cdac_8bit` | 8-bit MIM-B capacitor DAC array | `layout/sar_adc/blocks/cdac/cdac_8bit.gds` | `cdl/cdac_8bit.spice` | 0 violations | Match |
| `strongarm_comp` | Dynamic StrongARM comparator | `layout/sar_adc/blocks/comparator/strongarm_comp.gds` | `cdl/strongarm_comp.spice` | 0 violations | Match |
| `sample_hold` | Bootstrapped track-and-hold switch | `layout/sar_adc/blocks/sample_hold/sample_hold.gds` | `cdl/sample_hold.spice` | 0 violations | Match |

---

## Repository Structure

```text
chipathon26-SAR_ADC/
├── info.yaml                  # Chipathon 2026 project manifest and 14-pin pad mapping
├── lvs_config.json            # Automated LVS configuration
├── Makefile                   # Make targets for DRC and LVS
├── documents/
│   └── Export_Control_GF_Rev2.docx  # Signed GF export control questionnaire
├── docs/
│   ├── TEST_PLAN.md           # Silicon bring-up and bench test plan
│   ├── VERIFICATION.md        # DRC and LVS verification instructions
│   ├── LVS_GUIDE.md           # Magic + Netgen LVS guide
│   └── images/                # Schematic, layout, and simulation plots
├── cdl/                       # Golden SPICE netlists for LVS sign-off
│   ├── sar_adc_top.spice
│   ├── async_sar.spice
│   ├── cdac_8bit.spice
│   ├── strongarm_comp.spice
│   └── sample_hold.spice
├── layout/                    # Physical GDSII layouts
│   └── sar_adc/
│       ├── sar_adc_top.gds    # Final handoff GDSII (605 µm × 1110 µm)
│       └── blocks/            # Hierarchical sub-block GDSII cells
├── lvs/
│   └── gf180mcuD_setup.tcl    # Netgen setup deck for GF180MCU Variant D
├── reports/
│   ├── def_alignment.json     # Verified A49_BV pin coordinate alignment report
│   └── sar_adc_top_performance_panel.png
├── scripts/
│   ├── run_drc.py             # Batch KLayout DRC runner
│   ├── run_netgen_lvs.sh      # Magic extraction + Netgen LVS script
│   └── run_docker_iic.sh      # IIC-OSIC-Tools Docker wrapper
└── xschem/
    └── sar_adc/               # Xschem schematics, symbols, and SPICE testbenches
```

---

## License

Developed by Team A49 Berkah Saluyu (Institut Teknologi Bandung) for IEEE SSCS Chipathon 2026 under the [Apache-2.0](LICENSE) License.
