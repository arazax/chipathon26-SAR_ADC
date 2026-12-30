# EDA Tools Guide: IIC-OSIC-Tools

Target PDK: GlobalFoundries 180 nm MCU (GF180MCU Variant D, 3.3 V, 5LM)  
Container Image: `hpretl/iic-osic-tools:chipathon26`

Host configuration and container commands for schematics, SPICE simulation, layout, and physical verification in `chipathon26-SAR_ADC`.

---

## 1. Design and Verification Flow

```mermaid
graph TD
    A["Schematic Capture (Xschem)"] --> B["SPICE Netlist (cdl/ & xschem/)"]
    B --> C["Transient & PEX Simulation (Ngspice)"]
    C --> D["Post-Processing (Python FFT / DNL / INL)"]
    A --> E["Physical Layout (KLayout / Magic)"]
    E --> F["Design Rule Check (KLayout DRC)"]
    B --> G["Layout vs. Schematic (Magic + Netgen)"]
    E --> G
    E --> H["Final GDSII Sign-Off (sar_adc_top.gds)"]
```

- Schematic capture: Xschem (`xschem/sar_adc/sar_adc_top.sch`)
- Circuit simulation: Ngspice
- Layout and DRC: KLayout and Magic VLSI (`layout/sar_adc/sar_adc_top.gds`)
- LVS: Magic (`ext2spice lvs`) and Netgen (`lvs/gf180mcuD_setup.tcl`)

---

## 2. Linux Host Configuration

### A. Docker Group Membership
To run Docker without `sudo`:
```bash
sudo usermod -aG docker $USER
newgrp docker
```

### B. GUI Access (X11 Forwarding)
To enable GUI windows for Xschem or KLayout from the container:
```bash
xhost +local:
export DISPLAY=:0
```

---

## 3. Running the `iic-osic-tools` Container

### Method 1: Using the Wrapper Script (`scripts/run_docker_iic.sh`)
```bash
cd <path-to-chipathon26-SAR_ADC>
./scripts/run_docker_iic.sh
```
To run batch commands non-interactively:
```bash
./scripts/run_docker_iic.sh bash -c "cd xschem/sar_adc && ngspice -b tb_sar_adc_dynamic.spice"
./scripts/run_docker_iic.sh xschem --rcfile xschem/xschemrc xschem/sar_adc/sar_adc_top.sch
```

### Method 2: Using `docker exec`
If the container started by `scripts/run_docker_iic.sh` (`chipathon-2026-iic`) is already running:
```bash
docker exec -it chipathon-2026-iic bash
```

---

## 4. Primary Tool Commands

### A. Schematics and Simulation (Xschem + Ngspice)
- Open top-level schematic from the repository root:
  ```bash
  xschem --rcfile xschem/xschemrc xschem/sar_adc/sar_adc_top.sch
  ```
- Run batch transient simulation (run inside `xschem/sar_adc/` so `.include "sar_adc_top.spice"` resolves):
  ```bash
  (cd xschem/sar_adc && ngspice -b tb_sar_adc_dynamic.spice)
  ```

### B. Layout and Physical Verification (KLayout + Magic + Netgen)
- Open top-level layout (`605 µm × 1110 µm`):
  ```bash
  klayout layout/sar_adc/sar_adc_top.gds
  ```
- Run top-level DRC:
  ```bash
  python3 /foss/pdks/gf180mcuD/libs.tech/klayout/tech/drc/run_drc.py \
    --path=layout/sar_adc/sar_adc_top.gds --variant=D --thr=8 --run_dir=reports/drc_sar_adc_top
  ```
- Run top-level LVS:
  ```bash
  ./scripts/run_netgen_lvs.sh layout/sar_adc/sar_adc_top.gds sar_adc_top cdl/sar_adc_top.spice
  ```

---

## 5. Practical Ngspice Simulation Notes

- Run the container with the local user UID/GID (`--user $(id -u):$(id -g)`) to ensure output files have local write permissions.
- For long transient runs, replace `.save all` (used in `tb_sar_adc_dynamic.spice` for short previews) with an explicit `.save` directive for only the analyzed nodes to keep `.raw` file sizes manageable:
  ```spice
  .save v(vin) v(vref) v(start) v(done) "v(dout[7])" "v(dout[6])" "v(dout[5])" "v(dout[4])" "v(dout[3])" "v(dout[2])" "v(dout[1])" "v(dout[0])"
  ```

---

## 6. Common Troubleshooting

| Symptom | Cause | Solution |
| :--- | :--- | :--- |
| `Cannot open display :0` | Host X11 access not granted | Run `xhost +local:` in the host terminal before opening GUI tools. |
| `Permission denied` on writing files | Files created as `root` inside the container | Run `sudo chown -R $USER:$USER .` on the host and use `--user $(id -u):$(id -g)`. |
| Out of memory during Ngspice simulation | Excessive node saving with `.save all` | Replace `.save all` with explicit `.save` directives for needed nodes. |
