v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
C {vsource.sym} -1120 -200 0 0 {name=V_VDD value=3.3}
C {lab_wire.sym} -1120 -230 0 0 {name=l_vdd lab=vdd}
C {lab_wire.sym} -1120 -170 2 0 {name=l_gnd1 lab=0}
C {vsource.sym} -1120 -80 0 0 {name=V_VREF value=3.3}
C {lab_wire.sym} -1120 -110 0 0 {name=l_vref lab=vref}
C {lab_wire.sym} -1120 -50 2 0 {name=l_gnd2 lab=0}
C {vsource.sym} -1120 40 0 0 {name=V_BIT value="pulse(0 3.3 1n 0.1n 0.1n 5n 10n)"}
C {lab_wire.sym} -1120 10 0 0 {name=l_bit lab=bit}
C {lab_wire.sym} -1120 70 2 0 {name=l_gnd3 lab=0}
C {sar_adc/blocks/cdac/cdac_switch_1b.sym} 0 0 0 0 {name=x1}
C {lab_wire.sym} -160 -20 0 0 {name=l_dut_0 lab=bit}
C {lab_wire.sym} -160 20 0 0 {name=l_dut_1 lab=vref}
C {lab_wire.sym} 160 -40 2 0 {name=l_dut_2 lab=vdd}
C {lab_wire.sym} 160 0 2 0 {name=l_dut_3 lab=vss}
C {lab_wire.sym} 160 40 2 0 {name=l_dut_4 lab=bot}
C {capa.sym} 380 30 0 0 {name=Cload value=10f}
C {lab_wire.sym} 380 0 2 0 {name=l_cl_p lab=bot}
C {lab_wire.sym} 380 60 0 0 {name=l_cl_m lab=0}
C {code_shown.sym} 540 -150 0 0 {name=MODELS value="
.include /foss/pdks/gf180mcuD/libs.tech/ngspice/design.ngspice
.lib /foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice typical
.GLOBAL vdd vss
V_VSS vss 0 0
.control
tran 10p 30n
set filetype=ascii
write tb_cdac_switch_1b.raw
quit
.endc"}
C {title.sym} 0 250 0 0 {name=l_title author="Berkah Saluyu"}
