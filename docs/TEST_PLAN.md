# Silicon Bring-Up and Test Plan: 8-Bit Asynchronous SAR ADC (`sar_adc_top`)

## 1. Slot, Database, and Pad-Ring Summary

| Field | Value |
| :--- | :--- |
| Project Title | 8-bit Asynchronous SAR ADC |
| Team | A49 Berkah Saluyu (Institut Teknologi Bandung) |
| Slot / Variant | `A49 / BV` (`A49_BV` padframe segment) |
| Technology | GlobalFoundries GF180MCU Variant D (180 nm, 3.3 V CMOS, 5LM, MIM-B 2.0 fF/µm²) |
| Project Tile Area | `605 µm × 1110 µm` (`PR_bndry` layer `0/0` rectangle at `(0, 0)` to `(605, 1110)`) |
| Final Handoff GDS | [`layout/sar_adc/sar_adc_top.gds`](../layout/sar_adc/sar_adc_top.gds) (top cell `sar_adc_top`) |
| Final GDS SHA-256 | `3550d5f6b3e3190cd88826e0e46f73633b7b2e1166a90551d8dfef161129393e` |
| CDL Netlist | [`cdl/sar_adc_top.spice`](../cdl/sar_adc_top.spice) |

### Pin Plan (`info.yaml` Order)

The design uses 14 pads across the West (`W12–W22`) and North (`N01–N03`) edges of the `A49_BV` slot.

| Pad | Pin Name | `info.yaml` `io_type` | Pad Cell (`gf180mcu_fd_io`) | Hard-Wired On-Chip Pad Tie-Offs | Function |
| :---: | :--- | :--- | :--- | :--- | :--- |
| `W12` | `vss` | `ground` | `gf180mcu_fd_io__dvss` | Connected to internal M1/M2/M3 ground ring | 0 V ground return |
| `W13` | `vdd` | `power` | `gf180mcu_fd_io__dvdd` | Connected to internal M1/M2/M3 supply ring | 3.3 V supply (analog core, digital logic, and I/O segment) |
| `W14` | `start` | `input_schmitt` | `gf180mcu_fd_io__in_s` | `PU = 0`, `PD = 0` (tied to `vss`) | Active-high track/reset input; falling edge starts conversion |
| `W15` | `done` | `bidirectional` | `gf180mcu_fd_io__bi_t` | `OE = 1`, `IE = 0`, `PDRV = 11` (16 mA), `SL = 0` (fast), `CS = 0`, `PU = 0`, `PD = 0` | Active-high conversion-complete output flag |
| `W16–W22` | `dout[0:6]` | `bidirectional` | `gf180mcu_fd_io__bi_t` | `OE = 1`, `IE = 0`, `PDRV = 11` (16 mA), `SL = 0` (fast), `CS = 0`, `PU = 0`, `PD = 0` | Digital output bits 0 to 6 (`dout[0]` = LSB) |
| `N01` | `dout[7]` | `bidirectional` | `gf180mcu_fd_io__bi_t` | `OE = 1`, `IE = 0`, `PDRV = 11` (16 mA), `SL = 0` (fast), `CS = 0`, `PU = 0`, `PD = 0` | Digital output bit 7 (`dout[7]` = MSB) |
| `N02` | `vref` | `analog` | `gf180mcu_fd_io__asig_5p0` | Direct analog path (`ASIG5V`) + on-chip MIM decoupling (`dec_vref`) | CDAC positive reference voltage (3.3 V nominal) |
| `N03` | `vin` | `analog` | `gf180mcu_fd_io__asig_5p0` | Direct analog path (`ASIG5V`) to bootstrapped S/H switch | Single-ended analog input voltage |

### Pad-Ring Supply Isolation and Internal Nets

- Pad-ring power domain: In the `A49_BV` wrapper, `BRK_BEFORE` and `BRK_AFTER` break cells isolate the project pad-ring segment from adjacent slots. Pad `W13` (`vdd`, `gf180mcu_fd_io__dvdd`) and pad `W12` (`vss`, `gf180mcu_fd_io__dvss`) supply both the internal core rings and the 12 signal pads (`W14–W22`, `N01–N03`).
- Input pull configuration: Because `start_PU` and `start_PD` are hard-tied to `vss`, pad `W14` (`start`) has no internal pull-up or pull-down resistor. The bench setup must actively drive `start` with a 3.3 V CMOS source or terminate it with a 10 kΩ external pull-down resistor on the carrier PCB.
- Internal nets not brought out to pads: The layout contains internal probe labels (`vhold`, `vdac`, `sample_en`, `comp_done`) used for LVS and post-layout parasitic extraction (PEX). These nets have no external bond pads and are not accessible during silicon testing.

---

## 2. Asynchronous Timing Protocol

The converter uses an internal self-timed domino loop and does not require an external bit clock. One conversion cycle consists of three phases controlled by `start` (`W14`) and `done` (`W15`):

1. Track and Reset Phase (`start = 3.3 V`):
   - `start` passes through two internal inverters (`x_inv_se1 -> x_inv_se2`) to assert `sample_en = 3.3 V` and close the bootstrapped sample-and-hold (S/H) switch (`C_hold = 380 fF`, extracted PEX tracking time constant $\tau = 166.1\text{ ps}$, $6.24\tau = 1.04\text{ ns}$).
   - At the same time, `rst_n_int = 0 V` clears the 8-bit shift register and SAR data registers, sets `dac_in[7:0] = 0`, and discharges the capacitive DAC (CDAC) common bottom plate on `Metal4` (`vdac = 0 V`).
   - Required `start` pulse width ($T_{\text{samp}}$): 15.0 ns nominal ($\ge 10\text{ ns}$ minimum) to propagate through the internal delay chain (`async_start_delay`, 8.5 ns to 12.0 ns) and settle `C_hold` to within 0.0025 mV (14.5× margin below 0.5 LSB).
2. Asynchronous Conversion Phase (`start = 0 V`, triggered on the `start` falling edge):
   - The falling edge of `start` opens the S/H switch, releases internal reset, and starts the StrongARM comparator (`strongarm_comp`) for MSB (`dout[7]`) evaluation.
   - Each comparator completion pulse (`comp_done`) advances the shift register from `dout[7]` down to `dout[0]`.
   - Post-layout PEX conversion time ($t_{\text{conv}}$, measured from the 50% falling edge of `start` to the 50% rising edge of `done` on the `605 µm × 1110 µm` `v8-8` layout): flat C-only 58.05 ns to 62.90 ns (59.66 ns mean across 32 steady cycles at 3.3 V, TT); flat RC (`extresist`) 56.65 ns to 60.76 ns (58.30 ns mean across 8 steady cycles).
3. Data Readout Phase (`done = 3.3 V`):
   - When the LSB (`Q7`) latches, the internal gate `NAND(Q7, comp_done) -> INV` drives `done` to 3.3 V.
   - Output bus `dout[7:0]` is valid on the rising edge of `done` and remains latched until the next rising edge of `start`. Because `done` is a short self-timed strobe (flat C-only: 1.94 ns to 2.28 ns pulse width, 2.10 ns mean; flat RC: 0.65 ns to 0.92 ns width, 2.21 V to 2.40 V core peak), bench capture must trigger on the rising edge of `done`.

```text
          |<-- Tsamp = 15 ns -->|<------------ Thold = 85 ns (at 10 MS/s) ------------>|
          +---------------------+                                                      +---
start     |  Track & Reset      |                  Conversion Phase                    |
      ----+                     +------------------------------------------------------+
                                |<--- t_conv = 58.1..62.9 ns --->|
                                                                 +---------------------+
done                            |                                |   Data Valid        |
      --------------------------+--------------------------------+                     +---
                                                                 |====== dout[7:0] ====|
```

---

## 3. Bench Stimulus, Off-Chip Filtering, and Output Load

1. Power Supply (`vdd` at `W13`, `vss` at `W12`):
   - Apply a regulated 3.30 V DC supply with the current limit set to 20 mA during initial bring-up.
   - Place a 100 nF NP0/C0G (0402) capacitor in parallel with a 10 µF X5R ceramic capacitor within 3 mm of pins `W13` and `W12`.
2. Reference Voltage (`vref` at `N02`):
   - Apply a low-noise 3.30 V DC reference (for example, REF3033 or an OPA350 buffer) bypassed at pin `N02` with 100 nF NP0 + 10 µF X5R capacitors to supply dynamic CDAC reference current ($I_{\text{vref,avg}} \approx 0.36\text{ mA}$ at 10 MS/s).
3. Analog Input (`vin` at `N03`):
   - Active linear input range: 0.85 V to 2.45 V ($1.60\text{ V}_{\text{pp}}$ centered at $V_{\text{cm}} = 1.65\text{ V}$; full CDAC reference span is 0 V to 3.3 V with $1\text{ LSB}_{3.3\text{V}} = 12.89\text{ mV}$). The input range is limited to 0.85 V to 2.45 V because the NMOS StrongARM comparator input stage is not rail-to-rail.
   - Drive `vin` through a low-distortion op-amp buffer followed by a passive RC anti-kickback filter ($R_s = 22\ \Omega\text{ to }50\ \Omega$, $C_{\text{shunt}} = 47\text{ pF to }100\text{ pF}$ NP0 to ground at pin `N03`) to absorb S/H charge injection.
4. Digital Stimulus (`start` at `W14`) and Output Load (`done` at `W15`, `dout[7:0]` at `W16–W22`, `N01`):
   - Drive `start` with a 3.3 V CMOS pulse ($V_{\text{IH}} = 3.3\text{ V}$, $V_{\text{IL}} = 0\text{ V}$, pulse width $T_{\text{samp}} = 15\text{ ns}$).
   - Because all 9 output pads are hard-wired to 16 mA fast slew (`PDRV = 11`, `SL = 0`) and share the single `vdd`/`vss` pad pair with the analog core, place $47\ \Omega\text{ to }100\ \Omega$ series damping resistors at pins `W15–W22` and `N01` and keep probe/FPGA input capacitance $\le 10\text{ pF}$ per pin.

---

## 4. Required Test Equipment

All measurements use standard benchtop instruments at the Institut Teknologi Bandung (ITB) IC characterization laboratory:

- Dual-channel linear DC power supply (3.30 V for `vdd` and `vref`, with mA current measurement).
- 6.5-digit digital multimeter (DMM) for continuity, ESD diode verification, and static/active current measurement ($I_{\text{VDD}}$, $I_{\text{VREF}}$).
- Low-distortion arbitrary waveform / function generator (0.85 V to 2.45 V sine and ramp source, 100 kHz to 5 MHz) with passive bandpass filters.
- FPGA or high-speed microcontroller capture board to generate the `start` pulse ($f_s = 1\text{ MS/s}, 2.5\text{ MS/s}, 5\text{ MS/s}, 10\text{ MS/s}$) and latch `dout[7:0]` on the rising edge of `done`.
- 4-channel mixed-signal oscilloscope ($\ge 100\text{ MHz}$ bandwidth) to probe `start`, `done`, `vin`, and `dout[7]`.

---

## 5. Measurement Procedure and Pass Criteria

The reference values below come from flat post-layout parasitic-extracted (PEX) SPICE simulations in `ngspice-42` on the `605 µm × 1110 µm` `v8-8` layout (`layout/sar_adc/sar_adc_top.gds`, extracted via Magic `8.3.486`; fill-blocking layers `*/5` were temporarily stripped on a scratch copy only to avoid a Magic `flatten` obstruction-plane artifact, leaving the handoff GDS unchanged). The flat C-only netlist contains `2,008` positive parasitic capacitances, `0` negative capacitances, `83` `rm2` tie-offs, and `278` `cap_mim` devices. The flat RC (`extresist`) cross-check netlist contains `9,768` resistors, `3,492` positive capacitances, and `0` negative capacitances.

> **Full-Scale Normalization Note:** `ENOB_FS` and `SNDR_FS` normalize the $1.50\text{ V}_{\text{pp}}$ active-window test sine wave ($A = 0.75\text{ V}$ at $V_{\text{cm}} = 1.65\text{ V}$) to the $3.30\text{ V}_{\text{pp}}$ CDAC reference range ($A_{\text{FS}} = 1.65\text{ V}$) by adding $20\log_{10}(1.65 / 0.75) = +6.85\text{ dB}$. This is full-scale normalization (`dBFS`), not digital calibration of ADC errors. The test window is restricted to 0.85 V to 2.45 V because the NMOS StrongARM comparator is not rail-to-rail.

| Step | Test | Stimulus and Condition | Measurement Method | Post-Layout Flat PEX Reference | Silicon Pass Criterion |
| :---: | :--- | :--- | :--- | :---: | :---: |
| T0 | Continuity and ESD Diode Check | Unpowered chip; DMM in diode mode | Measure forward voltage from `vss` to each pad and from each pad to `vdd` | Valid ESD diode path on all 14 pads | No `vdd`-to-`vss` short; forward diode drop 0.45 V to 0.85 V on all pads |
| T1 | Power-Up and Static Current | `vdd = 3.30 V`, `vref = 3.30 V` (20 mA limit), **`start = 3.30 V`** (held in reset/track; holding `start = 0 V` enables internal activity and draws 0.97 mA to 9.69 mA across corners) | Measure quiescent $I_{\text{VDD,static}}$ with DMM | Flat C: $2.27\text{ nA}$ (2.19 nA to 4.72 nA across 5 PVT corners); $I_{\text{VREF}} = 5.16\text{ pA}$. Flat RC: $12.68\text{ nA}$; $I_{\text{VREF}} = 1.89\text{ nA}$ | No latch-up; $I_{\text{VDD,static}} < 100\ \mu\text{A}$ with `start = 3.30 V` |
| T2 | DC Point Check and Handshake Timing | $f_s = 1\text{ MS/s}$ ($T_{\text{samp}} = 15\text{ ns}$); DC `vin` = 0.85 V, 1.65 V, 2.45 V | Measure `start`-to-`done` delay on oscilloscope; capture `dout[7:0]` at `done` rising edge | Flat C: $t_{\text{conv}} = 59.66\text{ ns}$ mean (58.05 ns to 62.90 ns); output codes 66, 131, 191. Flat RC: 58.30 ns mean (56.65 ns to 60.76 ns), codes within $\pm 1\text{ LSB}$ | `done` asserts every cycle ($t_{\text{conv}} < 80\text{ ns}$ at 27 °C / 3.3 V); output codes monotonic within $\pm 6\text{ LSB}$ of reference |
| T3 | Static Linearity (DNL and INL) | 161-point DC sweep or slow linear ramp from 0.85 V to 2.45 V (10 mV step; plus 1 mV fine check around narrow codes) at $f_s = 1\text{ MS/s to }10\text{ MS/s}$ | Compute endpoint and best-fit DNL/INL from code transitions | Monotonic, 0 missing codes across 66..191 (code 176 resolved at 2.212 V to 2.216 V, 5.0 mV width); DNL 0.35 RMS (-0.60 to +0.61 LSB); INL endpoint 0.35 RMS (-0.74 to +0.79 LSB), best-fit 0.28 RMS (-0.61 to +0.71 LSB); gain error +3.93% (`80.62 LSB/V`), offset +2.53 LSB at 1.65 V | Monotonic transfer curve with no missing codes across active window; RMS $\text{DNL} < 1.0\text{ LSB}$ |
| T4 | Dynamic Coherent FFT | Coherent sine wave ($V_{\text{cm}} = 1.65\text{ V}$, $A = 0.75\text{ V}$, $1.50\text{ V}_{\text{pp}}$, $f_{\text{in}} = 2.1875\text{ MHz}$) at $f_s = 10\text{ MS/s}$ ($M/N = 7/32$) | Capture $N = 32\text{ to }1024$ coherent samples on `done` rising edge; run FFT | Flat C: $\text{ENOB}_{\text{FS}} = 7.76\text{ bits}$ (raw 6.63 bits), $\text{SNDR}_{\text{FS}} = 48.49\text{ dBFS}$ (raw 41.65 dB), SFDR = 49.46 dBc, THD = -46.54 dB | Full-scale normalized $\text{ENOB}_{\text{FS}} \ge 7.0\text{ bits}$ (raw $\ge 6.5\text{ bits}$ at $1.50\text{ V}_{\text{pp}}$), $\text{SNDR}_{\text{FS}} \ge 44.0\text{ dBFS}$, SFDR $\ge 46.0\text{ dBc}$ |
| T5 | Sampling Rate Sweep | Sweep $f_s = 1, 2.5, 5, 10\text{ MS/s}$ with $T_{\text{samp}} = 15\text{ ns}$ | Record ENOB and conversion completion rate vs. $f_s$ | Flat C: 32/32 completed cycles at 10 MS/s (TT/FS/SF/FF); Flat RC: 8/8 steady cycles at 10 MS/s; SS (125 °C / 2.97 V) requires $\le 8\text{ MS/s}$ | Continuous conversion from 1 MS/s to 10 MS/s at nominal supply/temperature without missing `done` pulses |
| T6 | Active Power and Walden FoM | Continuous conversion at $f_s = 10\text{ MS/s}$, $V_{\text{DD}} = 3.30\text{ V}$ | Measure average $I_{\text{VDD}}$ and $I_{\text{VREF}}$; calculate $\text{FoM}_W = P / (2^{\text{ENOB}} \cdot f_s)$ | Flat C: 3.70 mW (`vdd` 2.50 mW + `vref` 1.20 mW; $\text{FoM}_W = 1.70\text{ pJ/conv-step}$ at $\text{ENOB}_{\text{FS}}$, 3.75 pJ/conv-step raw). Flat RC: 3.51 mW (2.23 + 1.28 mW) | Total active power within $\pm 35\%$ of PEX model; record power vs. $f_s$ |

### 5.1 Flat PEX Model Cross-Check, PVT Corners, and Supply Sensitivity

**Flat C-only vs. Flat RC (`extresist`, 8 steady cycles at `fs = 10 MS/s`, TT 27 °C / 3.30 V):**

| Model | Parasitic Elements | Completed Cycles | `t_conv` (ns) | `done` Width / Peak | `I_VDD` / `I_VREF` (µA) | Core Power (mW) | Code Difference vs. Flat C |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| Flat C-only | 2,008 C+, 0 C- | 8/8 | 58.46–62.43 (59.83 mean) | 1.94–2.27 ns / 3.21–3.29 V | 754.11 / 365.19 | 3.694 | Reference |
| Flat RC (`extresist`) | 9,768 R, 3,492 C+, 0 C- | 8/8 | 56.65–60.76 (58.30 mean) | 0.65–0.92 ns / 2.21–2.40 V | 675.74 / 386.85 | 3.507 | -1 to +1 LSB |

**PVT Corners (Flat C-only PEX, genuine `sm141064.ngspice` corner libraries):**

| Corner | Temp / $V_{\text{DD}}$ | `.op` $I_{\text{VDD}}$ (`start=VDD`) | `.op` $I_{\text{VDD}}$ (`start=0 V`) | `done` at 10 MS/s | `t_conv` (ns) | DC Codes (`0.85 / 1.65 / 2.45 V`) | Core Power (mW) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `TT` | 27 °C / 3.30 V | 2.27 nA | 1.88 mA | 9/9 | 58.21–62.43 (59.65 mean) | 66 / 131 / 191 | 3.694 |
| `SS` | 125 °C / 2.97 V | 4.72 nA | 0.97 mA | 0/9 (>85 ns) | 92.27–101.95 (150 ns window) | 74 / 145 / 217 | 2.403\* |
| `FF` | -40 °C / 3.63 V | 2.43 nA | 9.69 mA | 9/9 | 40.44–42.20 (41.15 mean) | 61 / 119 / 178 | 5.713 |
| `FS` | 27 °C / 3.30 V | 3.21 nA | 5.29 mA | 9/9 | 58.20–60.96 (59.27 mean) | 67 / 131 / 191 | 3.677 |
| `SF` | 27 °C / 3.30 V | 2.19 nA | 1.62 mA | 9/9 | 58.83–64.43 (60.66 mean) | 66 / 131 / 195 | 3.692 |

\*Average over 100 ns to 900 ns while conversions remained incomplete within the 85 ns budget; derate `f_s` to $\le 8\text{ MS/s}$ (or 5 MS/s with margin) at the SS corner.

**Bondwire and Load Sensitivity (Flat C-only bare core without `bi_t` pad drivers, 9 cycles at 10 MS/s, TT):**

- Core-level 50 fF pad-input load on `done`/`dout[7:0]` + 2 nH / 0.1 Ω series bondwire on `vdd`/`vss`/`vref` (no decap): 9/9 completed, `t_conv` = 58.38–62.91 ns (59.80 ns mean), `done` peak = 2.76–2.98 V, `vdd - vss` internal range = 3.001–3.605 V (604 mVpp), core power = 3.724 mW, code delta = -1 to 0 LSB vs. ideal.
- Same case with 100 pF decoupling across `vdd`-`vss` and `vref`-`vss`: 9/9 completed, `t_conv` = 58.83–62.99 ns (60.04 ns mean), `done` peak = 2.75–2.97 V, `vdd - vss` internal range = 3.227–3.367 V (140 mVpp, 4.3× bounce reduction), core power = 3.721 mW, code delta = -1 to 0 LSB.
- Direct 47 Ω + 10 pF loading on bare core outputs (without the on-chip 16 mA `gf180mcu_fd_io__bi_t` buffer) attenuates `done`/`dout[7:0]` peaks to ~0.05 V because the core output inverters are `W_p = 1.0 µm / W_n = 0.5 µm`, confirming that the external 47 Ω + 10 pF load must only be driven through the padframe buffers.

---

## 6. Troubleshooting Fallbacks

- If `done` does not assert: Confirm that `start` reaches 3.3 V and remains high for at least 15 ns. Pulses narrower than 8 ns do not propagate through `async_start_delay`. If operating at elevated temperature or reduced supply near the `SS` corner (125 °C, 2.97 V), reduce $f_s$ from 10 MS/s to 5 MS/s so the conversion window exceeds 102 ns.
- If static current reads mA during T1: Confirm that `start` is held high at 3.30 V. Holding `start = 0 V` enables internal self-timed activity and produces 0.97 mA to 9.69 mA in DC `.op` simulations.
- If the FPGA misses narrow `done` strobes: Configure the capture input as rising-edge triggered (not level-polled), because flat RC extraction shows a 0.65 ns to 0.92 ns `done` pulse width (1.94 ns to 2.28 ns in flat C-only).
- If ground bounce from the 16 mA output drivers degrades ENOB at 10 MS/s: Reduce $f_s$ to 5 MS/s or 2.5 MS/s and increase the series damping resistors on `dout[7:0]` (`W16–W22`, `N01`) from $47\ \Omega$ to $100\ \Omega$.
