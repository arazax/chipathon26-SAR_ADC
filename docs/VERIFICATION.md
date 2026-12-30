# DRC, DEF Interface, and LVS Verification Guide: Chipathon 2026

Physical verification covers Design Rule Checking (DRC), `A49_BV` Design Exchange Format (DEF) interface alignment, and Layout Versus Schematic (LVS) on the top-level 8-bit asynchronous successive-approximation register (SAR) analog-to-digital converter (ADC) macro (`sar_adc_top`) in GlobalFoundries GF180MCU Variant D (`3.3 V`, 5-layer metal [5LM], metal-insulator-metal capacitor option B [MIM-B]).

---

## 1. Execution Environment

Physical verification runs inside the IIC-OSIC-Tools Docker container:
- Image: `hpretl/iic-osic-tools:chipathon26`
- Target PDK: GlobalFoundries GF180MCU Variant D (`3.3 V`, `5LM`, `MIM-B`)
- Software tools: KLayout (DRC, antenna, DEF interface, KLayout LVS), Magic VLSI (layout extraction), and Netgen (LVS)

---

## 2. Verification Procedure

### A. Enter the Container Shell

```bash
docker run --rm -it \
  -v $(pwd):/foss/designs/chipathon26-SAR_ADC \
  -w /foss/designs/chipathon26-SAR_ADC \
  hpretl/iic-osic-tools:chipathon26 --skip bash
```

### B. Top-Level DRC and Antenna (`layout/sar_adc/sar_adc_top.gds`)

1. Installed GF180MCU DRC (`flat`, `offgrid=true`, `5LM`, `MIM-B`):
   ```bash
   python3 /foss/pdks/gf180mcuD/libs.tech/klayout/tech/drc/run_drc.py \
     --path=layout/sar_adc/sar_adc_top.gds \
     --variant=D \
     --thr=8 \
     --run_dir=reports/drc_sar_adc_top
   ```

2. Antenna DRC:
   ```bash
   python3 /foss/pdks/gf180mcuD/libs.tech/klayout/tech/drc/run_drc.py \
     --path=layout/sar_adc/sar_adc_top.gds \
     --variant=D \
     --antenna_only \
     --thr=8 \
     --run_dir=reports/antenna_sar_adc_top
   ```

3. Density note: `layout/sar_adc/sar_adc_top.gds` intentionally excludes local `*/4` dummy metal fill. Dummy fill and density sign-off are performed at chip integration per the committee [A49 fill instruction](https://github.com/sscs-ose/sscs-chipathon-2026/issues/113#issuecomment-7306032180).

### C. `A49_BV` DEF Interface Alignment (`605 × 1110 µm`, 97 Ports)

Verify `info.yaml`, the top GDS, the Xschem symbol, both LVS references and both top simulation netlists against the official `A49_BV.def` archive (`DIEAREA ( 0 0 ) ( 121000 222000 )`, `UNITS DISTANCE MICRONS 200`, 14 functional pads, 97 logical ports, 121 Metal2 pin rectangles):

```bash
klayout -b -zz -r verification/check_def_interface.py -rd archive=/path/to/A49.def.tgz
```

The checker compares the symbol pin order with the SPICE stub and all 97 pin directions with the interface specification. The verified DEF alignment summary is recorded in [`reports/def_alignment.json`](../reports/def_alignment.json) (`PASS_DEF_ALIGNED`, `97` pins, `121/121` shapes covered, `85` West / `12` North).

### D. Top-Level LVS (Magic + Netgen and KLayout)

1. **Magic + Netgen LVS** (matches `lvs_config.json` and committee integrated LVS):
   ```bash
   ./scripts/run_netgen_lvs.sh \
     layout/sar_adc/sar_adc_top.gds \
     sar_adc_top \
     cdl/sar_adc_top.spice
   ```
   Expected result in `lvs/reports/sar_adc_top_comp.out`: `Final result: Circuits match uniquely.` (`874/874` top-level instances / `878` flattened primitives, `451/451` nets, `97/97` pins, `0` property errors). Both [`lvs/gf180mcuD_setup.tcl`](../lvs/gf180mcuD_setup.tcl) and the stock PDK `/foss/pdks/gf180mcuD/libs.tech/netgen/gf180mcuD_setup.tcl` pass uniquely.

2. **KLayout native LVS** (optional cross-check):
   Compare `layout/sar_adc/sar_adc_top.gds` against [`netlist/sar_adc_top_klayout_lvs.spice`](../netlist/sar_adc_top_klayout_lvs.spice) with `lvs_sub=vss` and `combine=true`. See [`docs/LVS_GUIDE.md`](LVS_GUIDE.md) for the `ppolyf_u` bulk terminal difference between Magic (`VDD` N-well ring) and KLayout (`vss` substrate).

3. **Ground continuity check:** Because both Netgen and KLayout can accept a layout with missing substrate taps when substrate extraction is empty, top-level connectivity was also verified by flat metal+FEOL graph traversal (`0` shorts, `0` contact/via orphans, exact 97-pin partition).

---

## 3. Configuration Files and Reference Netlists

| File / Directory | Function |
| :--- | :--- |
| [`info.yaml`](../info.yaml) | Chipathon 2026 project manifest, 14-pin `A49_BV` pad mapping, and DEF/DRC/LVS readiness flags (`gf_def_ready`, `ws_def_ready`, `drc_ready`, `lvs_ready` all `true`) |
| [`lvs_config.json`](../lvs_config.json) | Automated LVS configuration (`TOP_SOURCE: sar_adc_top`, `layout/sar_adc/sar_adc_top.gds` vs. `cdl/sar_adc_top.spice`) |
| [`layout/sar_adc/sar_adc_top.gds`](../layout/sar_adc/sar_adc_top.gds) | Final top-level full-rail GDSII (`605 × 1110 µm`, SHA-256 `5095affbcfe186346727c0cc7ac08b8b2d72bf87b0aba99faee62bdbb3a85487`) |
| [`cdl/sar_adc_top.spice`](../cdl/sar_adc_top.spice) | Golden 97-port SPICE netlist for Magic + Netgen LVS (SHA-256 `7b82cff67cbc7b5a31023b8384f88b7f78ca5d28bd814c2acc8416645211c826`) |
| [`netlist/sar_adc_top_klayout_lvs.spice`](../netlist/sar_adc_top_klayout_lvs.spice) | Golden 97-port SPICE netlist for KLayout LVS (SHA-256 `c56440e8fa1a333bd26a2e326ceec2d820fee92841e674f6f8e104bdaefc8559`) |
| [`reports/def_alignment.json`](../reports/def_alignment.json) | Verified `A49_BV` DEF alignment report (`PASS_DEF_ALIGNED`) |
| [`verification/check_def_interface.py`](../verification/check_def_interface.py) | KLayout DEF, `info.yaml`, and 97-port netlist verification script |
| [Simulation include](../netlist/sar_adc_top.spice) and [golden copy](../netlist/sar_adc_top_golden.spice) | Both use the Magic reference circuit, including the `VDD` resistor bulk. They omit the final `.end` so the testbench can add sources and analyses. |
| [Block layouts](../layout/sar_adc/blocks/) and [CDLs](../cdl/) | Standalone views of the integrated layout and electrical hierarchy |
| `lvs/reports/` | Extracted SPICE netlists and Netgen comparison reports (`*_comp.out`) |

---

## 4. Verification Sign-Off Summary

### Top-Level Macro (`sar_adc_top`, SHA-256 `5095affbcfe1…`)

| Check | Tool / Reference | Status |
| :--- | :--- | :---: |
| Installed GF180MCU DRC (`5LM`, `MIM-B`, `offgrid=true`) | KLayout (`651` categories) | **0 violations** |
| Installed Antenna DRC | KLayout (`12` categories) | **0 violations** |
| Committee Issue #78 DRC (`all,-density`, deep & flat) | KLayout (`766` categories) | **0 violations** |
| `A49_BV` DEF alignment (`605 × 1110 µm`, 97 pins, 121 shapes) | `verification/check_def_interface.py` / `reports/def_alignment.json` | **PASS** |
| Netgen LVS (`lvs/gf180mcuD_setup.tcl` & stock PDK setup) | Magic 8.3.486 + Netgen 1.5.272 vs. `cdl/sar_adc_top.spice` | **Unique match (0 prop errors)** |
| KLayout LVS (`deep`, `lvs_sub=vss`, `combine=true`) | KLayout vs. `netlist/sar_adc_top_klayout_lvs.spice` | **Match (0 warnings)** |

Chip-level fill, foundry Calibre DRC and committee confirmation of the `ppolyf_u` bulk convention remain open.

### Standalone blocks

The [top GDS](../layout/sar_adc/sar_adc_top.gds) contains the physical hierarchy. The [top CDL](../cdl/sar_adc_top.spice) defines the electrical hierarchy. The two use different cell boundaries.

- 37 names appear in both sets. For example, `async_sar.gds` contains the physical cell `cand_as2__async_sar`. The file keeps the original cell name so KLayout can compare the export directly with the integrated layout.
- Two cells appear only in the layout: `async_sar_logic` and `cdac_cap_mim`.
- Ten electrical blocks have no separate physical cell, including `bit_reg`, `shift_reg_8bit`, and `strongarm_comp_core`. Inspect the enclosing physical block to see their devices.

Each of the 47 standalone CDLs contains its child definitions. Include only the block under test to avoid duplicate definitions. Each of the 39 standalone GDS files contains its physical dependencies. The six dummy metal reference files are separate.

Run these read-only checks from the repository root.

```bash
python3 scripts/sync_block_cdl.py --check
python3 verification/sync_sim_netlists.py
klayout -b -zz -r verification/sync_block_gds.py
```

To regenerate the corresponding files, omit `--check` from the first command, add `--write` to the second, or add `-rd action=export` to the third. Save any manual edits first. The layout comparison uses zero tolerance. It checks the geometry against the integrated design. Previous standalone DRC and LVS results apply only to the archived blocks.

The SPICE references beside the layouts are relative links into `cdl/`. Keep both directories together. Files use functional names such as `async_start_delay.gds` and `async_nand2_double_finger.spice`. Internal names in the reference netlists and GDS stay unchanged. When calling a standalone SPICE block, use its final `.subckt` name.

### Xschem

Run the following commands from the repository root with Xschem on your path. The first command opens the design. The second exports the circuit in a temporary directory and compares it with the top CDL.

```bash
xschem --rcfile xschem/xschemrc xschem/sar_adc/sar_adc_top.sch
python3 verification/sync_xschem.py --netlist
```

The [top schematic](../xschem/sar_adc/sar_adc_top.sch) groups the signal path and the two sets of pad control connections. Open a block symbol to inspect its components. Each terminal connects to the net printed beside it. The 48 schematic and symbol pairs include the top and 47 blocks. Xschem uses the file names for subcircuits. The comparison maps these names back to the original CDL names before it checks the pins, connections and device parameters of all 739 instances across the 48 definitions. Use `python3 verification/sync_xschem.py --write` only when you intend to replace the drawings from the CDL. Save manual edits first.

### Nominal simulation checks

Run `python3 verification/sync_sim_netlists.py --smoke` on a host with Docker and the local-only `chipathon-lite:gf180mcu-lvs` image (hardcoded inside the script). The smoke check uses ngspice at 27 °C with 3.3 V supplies and verifies four DC node voltages within a ±33 mV tolerance.

Inside the standard `hpretl/iic-osic-tools:chipathon26` container (with GF180MCU D models under `/foss/pdks`), run a nominal transient conversion directly from the repository root:

```bash
(cd xschem/sar_adc && ngspice -b tb_sar_adc_top.spice)
```

At 1.65 V, expect code 128. Check the printed code even if ngspice exits successfully. The old `tb_sar_adc_top_pex.spice` fixture has 14 pins and the historical extraction has 12. Neither represents the 97-port macro.

Two additional transient checks of the schematic circuit returned code 128 at 1.6500 V and code 224 at 2.8875 V. The PDK emitted two `IKK too small` warnings. These two points do not establish full-range accuracy. The post-layout reference-voltage drop and the pending 256-code sweep remain separate issues.
