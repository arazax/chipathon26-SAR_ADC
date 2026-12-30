# LVS Guide: Layout Versus Schematic (GF180MCU Variant D)

Layout Versus Schematic (LVS) verification compares the top-level 8-bit asynchronous SAR ADC macro (`sar_adc_top`) against its golden SPICE netlist in GlobalFoundries GF180MCU Variant D (`5LM`, `MIM-B`).

---

## 1. Verification Flow and Reference Netlists

Top-level LVS compares the layout [`layout/sar_adc/sar_adc_top.gds`](../layout/sar_adc/sar_adc_top.gds) (`97` `A49_BV` DEF ports, including secondary ESD `io_secondary_5p0` on `vin` and `vref`, buffered `dout[0]`, and `83` `rm2` pad-control tie-offs) against its tool-matched golden SPICE reference:

| Flow | Golden Netlist | Notes |
| :--- | :--- | :--- |
| **Magic + Netgen (primary / `lvs_config.json`)** | [`cdl/sar_adc_top.spice`](../cdl/sar_adc_top.spice) | Uses `D` diode primitives (`diode_nd2ps_06v0`, `diode_pd2nw_06v0`) and `VDD` bulk on `ppolyf_u` (matching Magic 8.3.486 extraction and the physical N-well guard ring). |
| **KLayout native LVS (cross-check)** | [`netlist/sar_adc_top_klayout_lvs.spice`](../netlist/sar_adc_top_klayout_lvs.spice) | Uses `vss` (`sub`) bulk on `ppolyf_u` and combined diode/resistor syntax matching KLayout `gf180mcu.lvs` (`lvs_sub=vss`, `combine=true`). |

Configuration files:
- Chipathon automated LVS configuration: [`lvs_config.json`](../lvs_config.json) (`TOP_SOURCE: sar_adc_top`, `LVS_SPICE_FILES: ["$UPRJ_ROOT/cdl/sar_adc_top.spice"]`, `LAYOUT_FILE: "$UPRJ_ROOT/layout/sar_adc/sar_adc_top.gds"`)
- Netgen setup deck: [`lvs/gf180mcuD_setup.tcl`](../lvs/gf180mcuD_setup.tcl) (stock PDK `/foss/pdks/gf180mcuD/libs.tech/netgen/gf180mcuD_setup.tcl` also matches uniquely with zero errors)
- Runner script: [`scripts/run_netgen_lvs.sh`](../scripts/run_netgen_lvs.sh)

---

## 2. Running Magic + Netgen LVS

### A. Using the Runner Script

```bash
# Top-level SAR ADC macro (defaults to layout/sar_adc/sar_adc_top.gds and cdl/sar_adc_top.spice)
./scripts/run_netgen_lvs.sh

# Explicit arguments
./scripts/run_netgen_lvs.sh layout/sar_adc/sar_adc_top.gds sar_adc_top cdl/sar_adc_top.spice
```

### B. Manual Steps Inside the IIC-OSIC-Tools Container

Run Magic inside a scratch subdirectory so temporary `.ext` files stay out of the repository root (`extract do local` matches the committee flat/local extraction flow; `./scripts/run_netgen_lvs.sh` runs inside `lvs/reports/magic_ext_sar_adc_top` with default Magic extraction):

```bash
# Step 1: Extract the LVS netlist from GDS using Magic
mkdir -p lvs/reports/magic_ext_sar_adc_top
(
  cd lvs/reports/magic_ext_sar_adc_top
  magic -dnull -noconsole -rcfile /foss/pdks/gf180mcuD/libs.tech/magic/gf180mcuD.magicrc << 'MAG_EOF'
gds read ../../../layout/sar_adc/sar_adc_top.gds
load sar_adc_top
select top cell
extract do local
extract all
ext2spice lvs
ext2spice format ngspice
ext2spice -o ../sar_adc_top_extracted.spice
quit -noprompt
MAG_EOF
)

# Step 2: Compare netlists using Netgen (stock PDK setup or lvs/gf180mcuD_setup.tcl)
netgen -batch lvs \
  "lvs/reports/sar_adc_top_extracted.spice sar_adc_top" \
  "cdl/sar_adc_top.spice sar_adc_top" \
  "/foss/pdks/gf180mcuD/libs.tech/netgen/gf180mcuD_setup.tcl" \
  "lvs/reports/sar_adc_top_comp.out"
```

---

## 3. Interpreting LVS Output (`*_comp.out`)

### Clean Result (Circuits Match)

The comparison summary in `lvs/reports/sar_adc_top_comp.out` reports `874` top-level instances (`393` `pfet_03v3`, `385` `nfet_03v3`, `10` `cap_mim_2f0_m4m5_noshield`, `83` `rm2`, `2` `io_secondary_5p0`, `1` `dec_vref`; equivalent to `878` flattened merged primitives across the hierarchy) and `451` nets, ending with:

```text
Cell pin lists are equivalent.
Device classes sar_adc_top and sar_adc_top are equivalent.

Final result: Circuits match uniquely.
```

Always check that there are **zero property errors** (`Property errors were found` must not appear) in addition to `Circuits match uniquely.`, because Netgen can report a unique topology match even when a device dimension or area property mismatches. Note also that `lvs/gf180mcuD_setup.tcl` ignores diode `pj`; all 16 secondary ESD diodes in `layout/sar_adc/sar_adc_top.gds` were separately verified in the Magic-extracted netlist (`area=99.99999p`, `pj=40u`).

### Tool Bulk Convention (`ppolyf_u`) and Substrate Checks

Magic 8.3.486 extracts the `io_secondary_5p0` `ppolyf_u` resistor with its physical N-well guard ring (`VDD`), whereas KLayout `gf180mcu.lvs` (`res_extraction.lvs`) hardcodes `sub` (`vss`). Always pair Magic + Netgen with `cdl/sar_adc_top.spice` and KLayout LVS with `netlist/sar_adc_top_klayout_lvs.spice`.

Because open-PDK LVS decks model substrate implicitly, verify physical ground and tap continuity independently alongside LVS (`0` shorts, `0` contact/via orphans, exact 97-pin connectivity verified on `layout/sar_adc/sar_adc_top.gds`).

### Handling Pin Mismatch

If internal devices and nets match but top-level port names differ, Netgen reports:

```text
Final result: Top level cell failed pin matching.
```

Verify all 97 top-level ports against `A49_BV.def` (`14` functional pins listed in [`info.yaml`](../info.yaml) plus `83` digital pad-control pins) using [`verification/check_def_interface.py`](../verification/check_def_interface.py).

---

## 4. Output Files

| File | Description |
| :--- | :--- |
| `lvs/reports/<cell>_extracted.spice` | SPICE netlist extracted from GDS by Magic |
| `lvs/reports/<cell>_comp.out` | Device, net, property, and pin comparison report from Netgen |
| `lvs/reports/<cell>_lvs.log` | Netgen execution log |
