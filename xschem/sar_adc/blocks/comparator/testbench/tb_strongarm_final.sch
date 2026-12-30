v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
C {vsource.sym} -1120 -200 0 0 {name=V_VDD value=3.3}
C {lab_wire.sym} -1120 -230 0 0 {name=l_vdd lab=vdd}
C {lab_wire.sym} -1120 -170 0 0 {name=l_gnd1 lab=0}
C {vsource.sym} -1120 -80 0 0 {name=V_VP value="pwl(0 1.6525 10n 1.6525 10.1n 1.6475 20n 1.6475)"}
C {lab_wire.sym} -1120 -110 0 0 {name=l_vp lab=vin_p}
C {lab_wire.sym} -1120 -50 0 0 {name=l_gnd2 lab=0}
C {vsource.sym} -1120 40 0 0 {name=V_VN value=1.65}
C {lab_wire.sym} -1120 10 0 0 {name=l_vn lab=vin_n}
C {lab_wire.sym} -1120 70 0 0 {name=l_gnd3 lab=0}
C {vsource.sym} -1120 160 0 0 {name=V_RST value="pulse(0 3.3 1n 100p 100p 4n 10n)"}
C {lab_wire.sym} -1120 130 0 0 {name=l_rst lab=rst_latch}
C {lab_wire.sym} -1120 190 0 0 {name=l_gnd4 lab=0}
C {sar_adc/blocks/comparator/strongarm_comp.sym} 0 0 0 0 {name=x1}
C {lab_wire.sym} -160 -40 0 0 {name=l_dut_0 lab=vin_p}
C {lab_wire.sym} -160 0 0 0 {name=l_dut_1 lab=vin_n}
C {lab_wire.sym} -160 40 0 0 {name=l_dut_2 lab=rst_latch}
C {lab_wire.sym} 160 -80 2 0 {name=l_dut_3 lab=vdd}
C {lab_wire.sym} 160 -40 2 0 {name=l_dut_4 lab=0}
C {lab_wire.sym} 160 0 2 0 {name=l_dut_5 lab=out_p}
C {lab_wire.sym} 160 40 2 0 {name=l_dut_6 lab=out_n}
C {lab_wire.sym} 160 80 2 0 {name=l_dut_7 lab=comp_done}
C {code_shown.sym} 540 -150 0 0 {name=MODELS value="
.include /foss/pdks/gf180mcuD/libs.tech/ngspice/design.ngspice
.lib /foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice typical
.control
save v(vin_p) v(vin_n) v(rst_latch) v(out_p) v(out_n) v(comp_done)
tran 10p 30n
set filetype=ascii
write tb_strongarm_final.raw
quit
.endc"}
C {title.sym} 0 300 0 0 {name=l_title author="Berkah Saluyu"}
