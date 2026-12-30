# Silicon Bring-Up and Test Plan: 8-Bit Asynchronous SAR ADC (`sar_adc_top`)

## 1. Slot, Database, and Pad-Ring Summary

The submission macro [`layout/sar_adc/sar_adc_top.gds`](../layout/sar_adc/sar_adc_top.gds) implements a full-rail 8-bit asynchronous successive-approximation register (SAR) analog-to-digital converter (ADC) aligned to the `605 µm × 1110 µm` `A49_BV` Design Exchange Format (DEF) slot (`DIEAREA ( 0 0 ) ( 121000 222000 )`, `UNITS DISTANCE MICRONS 200`, 97 logical ports, 121 Metal2 pin rectangles). It includes secondary analog electrostatic discharge (ESD) protection (`io_secondary_5p0`) on `vin` and `vref`, a fan-out-of-4 (FO4) output buffer on `dout[0]`, and Metal 5 `vdd`/`vss` supply straps.

| Field | Value |
| :--- | :--- |
| Project Title | 8-bit Asynchronous SAR ADC |
| Team | A49 Berkah Saluyu (Institut Teknologi Bandung) |
| Slot / Variant | `A49 / BV` (`A49_BV` padframe segment) |
| Technology | GlobalFoundries GF180MCU Variant D (180 nm, 3.3 V CMOS, 5LM, MIM-B 2.0 fF/µm²) |
| Project Tile Area | `605 µm × 1110 µm` (`PR_bndry` layer `0/0` rectangle at `(0, 0)` to `(605, 1110)`) |
| Top-Level GDSII | [`layout/sar_adc/sar_adc_top.gds`](../layout/sar_adc/sar_adc_top.gds) (top cell `sar_adc_top`) |
| Top-Level GDSII SHA-256 | `5095affbcfe186346727c0cc7ac08b8b2d72bf87b0aba99faee62bdbb3a85487` |
| Netgen LVS Netlist | [`cdl/sar_adc_top.spice`](../cdl/sar_adc_top.spice) (SHA-256 `7b82cff67cbc7b5a31023b8384f88b7f78ca5d28bd814c2acc8416645211c826`) |
| KLayout LVS Netlist | [`netlist/sar_adc_top_klayout_lvs.spice`](../netlist/sar_adc_top_klayout_lvs.spice) (SHA-256 `c56440e8fa1a333bd26a2e326ceec2d820fee92841e674f6f8e104bdaefc8559`) |
| DEF Alignment Report | [`reports/def_alignment.json`](../reports/def_alignment.json) (`PASS_DEF_ALIGNED`, 97 pins, 121/121 shapes) |

### Pin Plan (`info.yaml` Order)

The design uses 14 pads across the West (`W12–W22`) and North (`N01–N03`) edges of the `A49_BV` slot.

| Pad | Pin Name | `info.yaml` `io_type` | Pad Cell (`gf180mcu_fd_io`) | Hard-Wired On-Chip Pad Tie-Offs | Function |
| :---: | :--- | :--- | :--- | :--- | :--- |
| `W12` | `vss` | `ground` | `gf180mcu_fd_io__dvss` | Connected to internal M1–M5 ground network | 0 V ground return |
| `W13` | `vdd` | `power` | `gf180mcu_fd_io__dvdd` | Connected to internal M1–M5 supply network | 3.3 V supply (analog core, digital logic, and I/O segment) |
| `W14` | `start` | `input_schmitt` | `gf180mcu_fd_io__in_s` | `PU = 0`, `PD = 0` (tied to `vss`) | Active-high track/reset input; falling edge starts conversion |
| `W15` | `done` | `bidirectional` | `gf180mcu_fd_io__bi_t` | `OE = 1`, `IE = 0`, `IN = 0`, `PDRV = 11` (16 mA), `SL = 0` (fast), `CS = 0`, `PU = 0`, `PD = 0` | Active-high conversion-complete output flag |
| `W16–W22` | `dout[0:6]` | `bidirectional` | `gf180mcu_fd_io__bi_t` | `OE = 1`, `IE = 0`, `IN = 0`, `PDRV = 11` (16 mA), `SL = 0` (fast), `CS = 0`, `PU = 0`, `PD = 0` | Digital output bits 0 to 6 (`dout[0]` = LSB, isolated FO4 buffer) |
| `N01` | `dout[7]` | `bidirectional` | `gf180mcu_fd_io__bi_t` | `OE = 1`, `IE = 0`, `IN = 0`, `PDRV = 11` (16 mA), `SL = 0` (fast), `CS = 0`, `PU = 0`, `PD = 0` | Digital output bit 7 (`dout[7]` = MSB) |
| `N02` | `vref` | `analog` | `gf180mcu_fd_io__asig_5p0` | Secondary ESD (`io_secondary_5p0`) + on-chip MIM decoupling (`dec_vref`) | CDAC positive reference voltage (3.3 V nominal) |
| `N03` | `vin` | `analog` | `gf180mcu_fd_io__asig_5p0` | Secondary ESD (`io_secondary_5p0`) to full-rail S/H switch | Single-ended analog input voltage (`0` to `vref`) |

### Pad-Ring Supply Isolation and Internal Nets

In the `A49_BV` wrapper, `BRK_BEFORE_BV` and `BRK_AFTER_BV` break cells isolate the project pad-ring segment from adjacent slots. Pad `W13` (`vdd`, `gf180mcu_fd_io__dvdd`) and pad `W12` (`vss`, `gf180mcu_fd_io__dvss`) supply both the internal core rails and the 12 signal pads (`W14–W22`, `N01–N03`).

Because `start_PU` and `start_PD` are hard-tied to `vss`, pad `W14` (`start`) has no internal pull-up or pull-down resistor. Actively drive `start` with a 3.3 V CMOS source or terminate it with a 10 kΩ external pull-down resistor on the carrier PCB.

Both `vin` and `vref` pass through `io_secondary_5p0` (`ppolyf_u` `W=40 µm, L=10 µm`, approximately `91 Ω` at `TT 27 °C`, `74 Ω` at `FF −40 °C`, and `108 Ω` at `SS 125 °C`). On `vref`, peak capacitive digital-to-analog converter (CDAC) switching current produces transient droop behind the ESD resistor, causing a positive code offset (`+1` to `+2 LSB` at `TT 27 °C`, `+2` to `+4 LSB` at `FF −40 °C` `hrhc`) that should be characterized across sampling rates (`1–10 MS/s`).

Internal probe nets (`vhold`, `vdac`, `vin_int`, `vref_int`, `sample_en`, `comp_done`) have no external bond pads and are not accessible on silicon.

---

## 2. Asynchronous Timing Protocol

The converter uses an internal self-timed domino loop and does not require an external bit clock. One conversion cycle consists of three phases controlled by `start` (`W14`) and `done` (`W15`):

1. **Track and Reset Phase (`start = 3.3 V`):**
   - `start` asserts `sample_en` to close the full-rail transmission-gate sample-and-hold switch and clear the SAR registers, shift register, and CDAC bottom plates (`dac_rst`).
   - Required `start` pulse width ($T_{\text{samp}}$): `15.0 ns` nominal ($\ge 10\text{ ns}$ minimum) to propagate through `async_start_delay` and settle `vhold` through the `io_secondary_5p0` input resistor.
2. **Asynchronous Conversion Phase (`start = 0 V`, triggered on the `start` falling edge):**
   - The falling edge of `start` opens the S/H switch, releases internal reset, and starts the full-rail StrongARM comparator for MSB (`dout[7]`) evaluation.
   - Each comparator completion pulse (`comp_done`) advances the shift register from `dout[7]` down to `dout[0]`.
   - Simulated post-layout conversion time ($t_{\text{conv}}$, `start` 50% falling edge to `done` 50% rising edge):
     - `TT 27 °C / 3.30 V` (`5095affbcfe1`, flat-RC `typ`): `59.78–61.33 ns` (`18.67 ns` margin vs. `80 ns` window at `10 MS/s`).
     - `FF −40 °C / 3.63 V` (`5095affbcfe1`, flat-RC `hrhc`): `40.55–41.55 ns` (`38.45 ns` margin vs. `80 ns` at `10 MS/s`).
     - `SS 125 °C / 2.97 V` (previous layout `6e467e528960`, local-RC `hrhc`): `101.07–104.05 ns` with `50 fF` pad load (`100.94–103.90 ns` with `0 fF`; `0.95 ns` margin vs. `105 ns` window at `8 MS/s`; derate $f_s \le 8\text{ MS/s}$ or `5 MS/s` with margin).
3. **Data Readout Phase (`done = 3.3 V`):**
   - When the LSB latches, `done` rises to `3.3 V` and `dout[7:0]` remain latched until the next rising edge of `start`.
   - Capture `dout[7:0]` on the rising edge of `done` (edge-triggered, not level-polled).

```text
          |<-- Tsamp = 15 ns -->|<------------ Thold = 85 ns (at 10 MS/s) ------------>|
          +---------------------+                                                      +---
start     |  Track & Reset      |                  Conversion Phase                    |
      ----+                     +------------------------------------------------------+
                                |<-- t_conv = 59.78..61.33 ns -->|
                                                                 +---------------------+
done                            |                                |   Data Valid        |
      --------------------------+--------------------------------+                     +---
                                                                 |====== dout[7:0] ====|
```

---

## 3. Bench Stimulus, Off-Chip Filtering, and Output Load

1. **Power Supply (`vdd` at `W13`, `vss` at `W12`):**
   - Apply a regulated `3.30 V` DC supply with a `20 mA` current limit during initial bring-up.
   - Place a `100 nF` NP0/C0G (0402) capacitor in parallel with a `10 µF` X5R ceramic capacitor within `3 mm` of pins `W13` and `W12`.
2. **Reference Voltage (`vref` at `N02`):**
   - Apply a low-noise `3.30 V` DC reference (for example, REF3033 or an OPA350 buffer) bypassed at pin `N02` with `100 nF` NP0 + `10 µF` X5R capacitors to supply dynamic CDAC reference current ($I_{\text{vref,avg}} \approx 0.33\text{ mA}$ at `10 MS/s`).
3. **Analog Input (`vin` at `N03`):**
   - Full-rail input range: `0 V` to `3.30 V` ($1\text{ LSB}_{3.3\text{V}} = 12.89\text{ mV}$); use `99%` full-scale (`3.267 Vpp` centered at `1.65 V`) for dynamic FFT tests to avoid rail clipping.
   - Drive `vin` through a low-distortion op-amp buffer followed by a passive RC anti-kickback filter ($R_s = 22\ \Omega\text{ to }50\ \Omega$, $C_{\text{shunt}} = 47\text{ pF to }100\text{ pF}$ NP0 to ground at pin `N03`) to absorb S/H charge injection.
4. **Digital Stimulus (`start` at `W14`) and Output Load (`done` at `W15`, `dout[7:0]` at `W16–W22`, `N01`):**
   - Drive `start` with a `3.3 V` CMOS pulse ($V_{\text{IH}} = 3.3\text{ V}$, $V_{\text{IL}} = 0\text{ V}$, $T_{\text{samp}} = 15\text{ ns}$).
   - Because all 9 output pads are hard-wired to `16 mA` fast slew (`PDRV = 11`, `SL = 0`) and share the single `vdd`/`vss` pad pair with the analog core, place `47 Ω` to `100 Ω` series damping resistors at pins `W15–W22` and `N01` and keep probe/FPGA input capacitance $\le 10\text{ pF}$ per pin.

---

## 4. Required Test Equipment

All measurements use standard benchtop instruments at the Institut Teknologi Bandung (ITB) IC characterization laboratory:

- Dual-channel linear DC power supply (`3.30 V` for `vdd` and `vref`, with mA current measurement).
- 6.5-digit digital multimeter (DMM) for continuity, ESD diode verification, and static/active current measurement ($I_{\text{VDD}}$, $I_{\text{VREF}}$).
- Low-distortion arbitrary waveform / function generator (`0 V` to `3.3 V` sine and ramp source, `100 kHz` to `5 MHz`) with passive bandpass filters.
- FPGA or high-speed microcontroller capture board to generate the `start` pulse ($f_s = 1, 2.5, 5, 8, 10\text{ MS/s}$) and latch `dout[7:0]` on the rising edge of `done`.
- 4-channel mixed-signal oscilloscope ($\ge 100\text{ MHz}$ bandwidth) to probe `start`, `done`, `vin`, `dout[0]`, and `dout[7]`.

---

## 5. Measurement Procedure and Pass Criteria

Reference values combine flat-RC extracted rail simulations on the final layout (`5095affbcfe1`, steps T2 and 5.1) with local-RC parasitic-extraction (PEX) dynamic, power, and slow-corner simulations from the previous layout (`6e467e528960`, steps T4, T5, and T6). Full dynamic, power, and slow-corner simulations have not yet been rerun on `5095affbcfe1`.

| Step | Test | Stimulus and Condition | Measurement Method | Post-Layout Simulation Reference | Silicon Pass Criterion |
| :---: | :--- | :--- | :--- | :--- | :--- |
| T0 | Continuity and ESD Diode Check | Unpowered chip; DMM in diode mode | Measure forward voltage from `vss` to each pad and from each pad to `vdd` | Valid primary + secondary ESD diode paths on `vin`/`vref`, primary ESD on digital pads | No `vdd`-to-`vss` short; forward diode drop `0.45 V` to `0.85 V` on all 14 pads |
| T1 | Power-Up and Static Current | `vdd = 3.30 V`, `vref = 3.30 V` (`20 mA` limit), `start = 3.30 V` (held in track/reset) | Measure quiescent $I_{\text{VDD,static}}$ and $I_{\text{VREF,static}}$ with DMM | Quiescent leakage in nA range with `start = 3.30 V` | No latch-up; $I_{\text{VDD,static}} < 100\ \mu\text{A}$ with `start = 3.30 V` |
| T2 | DC Point Check, Handshake, & `dout[0]` Settling | $f_s = 1\text{ MS/s}$ and `10 MS/s` ($T_{\text{samp}} = 15\text{ ns}$); DC `vin` across `0.1 V` to `3.2 V` (including codes `128, 129, 192`) | Measure `start`-to-`done` delay; capture `dout[7:0]` at `done` rising edge and `+2 ns` later | `5095affbcfe1` flat-RC (`TT 27 °C`): $t_{\text{conv}} = 59.78\text{–}61.33\text{ ns}$, `dout[0]` margin `278–385 mV` (`10%/90%`), code error `+1 / +1 / +2 LSB` | `done` asserts every cycle ($t_{\text{conv}} < 80\text{ ns}$ at `27 °C / 3.3 V`); `dout[0]` agrees at `done` and `+2 ns`; monotonic within $\pm 4\text{ LSB}$ |
| T3 | Full-Rail Static Linearity (DNL & INL) | Slow linear ramp or histogram sweep across `0 V` to `3.30 V` at $f_s = 1, 5, 10\text{ MS/s}$ | Compute endpoint and best-fit differential nonlinearity (DNL), integral nonlinearity (INL), and code coverage across all 256 codes | Full 256-code static sweep not simulated on `5095affbcfe1`; spot checks show `+1` to `+4 LSB` offset from `vref` ESD resistor droop | Monotonic transfer curve with no internal missing codes; characterize offset and gain vs. $f_s$ |
| T4 | Dynamic Coherent FFT (99% FS) | Coherent sine wave ($V_{\text{cm}} = 1.65\text{ V}$, `3.267 Vpp` = 99% full scale, $f_{\text{in}} = 1.875\text{ MHz}$ or `2.1875 MHz`) at $f_s = 10\text{ MS/s}$ | Capture $N = 64\text{ to }1024$ coherent samples on `done` rising edge; compute Fast Fourier Transform (FFT) | Previous layout `6e467e528960` local-RC PEX (`TT 27 °C`, $M/N = 3/16$, $f_{\text{in}} = 1.875\text{ MHz}$): ENOB `7.508 bits`, SNDR `46.96 dB`, SFDR `51.17 dBc`, THD `-47.18 dB` | Effective number of bits (ENOB) $\ge 7.0\text{ bits}$, signal-to-noise-and-distortion ratio (SNDR) $\ge 44.0\text{ dB}$, spurious-free dynamic range (SFDR) $\ge 46.0\text{ dBc}$ at `99%` FS (`10 MS/s`) |
| T5 | Sampling Rate & Corner Sweep | Sweep $f_s = 1, 2.5, 5, 8, 10\text{ MS/s}$ and $V_{\text{DD}}$ from `2.97 V` to `3.63 V` | Record `done` completion rate, $t_{\text{conv}}$, and ENOB vs. $f_s$ and $V_{\text{DD}}$ | `TT`/`FF` complete at `10 MS/s` (`5095affbcfe1`); `SS 125 °C / 2.97 V` (`6e467e528960`, `50 fF` load) takes `101.07–104.05 ns` (`8 MS/s` max) | Continuous conversion `1–10 MS/s` at nominal supply; clean operation at $\le 8\text{ MS/s}$ at `2.97 V` |
| T6 | Active Power & Walden FoM | Continuous conversion at $f_s = 10\text{ MS/s}$, $V_{\text{DD}} = V_{\text{REF}} = 3.30\text{ V}$ | Measure average $I_{\text{VDD}}$ and $I_{\text{VREF}}$; compute $\text{FoM}_W = P / (2^{\text{ENOB}} \cdot f_s)$ | Previous layout `6e467e528960` local-RC PEX (`99%` FS): `3.333 mW` (`vdd` `2.262 mW` + `vref` `1.071 mW`, $\text{FoM}_W = 1{,}831\text{ fJ/conv-step}$) | Total active power within $\pm 35\%$ of PEX reference; record power vs. $f_s$ |

### 5.1 Targeted Bench Checks for Known Post-Layout Sensitivities

Repeat T2 and T3 at `1 MS/s`, `5 MS/s`, and `10 MS/s` to separate static gain or offset error from dynamic `vref` droop across `io_secondary_5p0`'s `ppolyf_u` resistor (`~91 Ω` at `TT 27 °C`, `~74 Ω` at `FF −40 °C`).

Capture `dout[0]` on both the rising edge of `done` and `+2 ns` later at `3.30 V` and `3.63 V` to confirm that the isolated FO4 buffer maintains the full `10%/90%` margin (`274–385 mV` simulated).

At `3.63 V`, monitor $I_{\text{VDD}}$ and code repeatability across upper-range inputs (`codes 127, 191, 223, 239`). Flat-RC `FF −40 °C` simulation on `5095affbcfe1` recorded peak reset stress of $V_{\text{gox}} = 3.807\text{ V}$ and $V_{\text{DS}} = 4.397\text{ V}$ at code `222` (Trial 1) and $V_{\text{gox}} = 3.719\text{ V}$ and $V_{\text{DS}} = 4.314\text{ V}$ at code `223` (Trial 2), with `0 ps > 3.90 V` during reset and a `3.927 V` (`123 ps > 3.90 V`) conversion peak on `bot7_a`.

---

## 6. Troubleshooting Fallbacks

| Symptom | Corrective Action |
| :--- | :--- |
| `done` does not assert | Confirm `start` reaches `3.3 V` and stays high for at least `15 ns`. Near `2.97 V` or elevated temperature, reduce $f_s$ from `10 MS/s` to `8 MS/s` or `5 MS/s` so the conversion window exceeds `105 ns`. |
| Static current reads mA during T1 | Confirm `start` is held high at `3.30 V`; holding `start = 0 V` enables internal self-timed conversion activity. |
| FPGA misses narrow `done` strobes | Configure capture as rising-edge triggered rather than level-polled. |
| Output driver switching degrades ENOB at `10 MS/s` | Reduce $f_s$ to `5 MS/s` or `2.5 MS/s` and increase series damping resistors on `dout[7:0]` (`W16–W22`, `N01`) from `47 Ω` to `100 Ω`. |
