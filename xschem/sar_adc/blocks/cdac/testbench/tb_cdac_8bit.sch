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
C {vsource.sym} -1120 40 0 0 {name=V_VSS value=0}
C {lab_wire.sym} -1120 10 0 0 {name=l_vss lab=vss}
C {lab_wire.sym} -1120 70 2 0 {name=l_gnd3 lab=0}
C {vsource.sym} -1120 160 0 0 {name=V_D7 value="PULSE(0 3.3 0 1n 1n 2u 4u)"}
C {lab_wire.sym} -1120 130 0 0 {name=l_vd7 lab=dac_in7}
C {lab_wire.sym} -1120 190 0 0 {name=l_gnd4 lab=0}
C {vsource.sym} -1120 280 0 0 {name=V_D6 value=0}
C {lab_wire.sym} -1120 250 0 0 {name=l_vd6 lab=dac_in6}
C {lab_wire.sym} -1120 310 2 0 {name=l_gnd_d6 lab=0}
C {vsource.sym} -1120 380 0 0 {name=V_D5 value=0}
C {lab_wire.sym} -1120 350 0 0 {name=l_vd5 lab=dac_in5}
C {lab_wire.sym} -1120 410 2 0 {name=l_gnd_d5 lab=0}
C {vsource.sym} -1120 480 0 0 {name=V_D4 value=0}
C {lab_wire.sym} -1120 450 0 0 {name=l_vd4 lab=dac_in4}
C {lab_wire.sym} -1120 510 2 0 {name=l_gnd_d4 lab=0}
C {vsource.sym} -1120 580 0 0 {name=V_D3 value=0}
C {lab_wire.sym} -1120 550 0 0 {name=l_vd3 lab=dac_in3}
C {lab_wire.sym} -1120 610 2 0 {name=l_gnd_d3 lab=0}
C {vsource.sym} -1120 680 0 0 {name=V_D2 value=0}
C {lab_wire.sym} -1120 650 0 0 {name=l_vd2 lab=dac_in2}
C {lab_wire.sym} -1120 710 2 0 {name=l_gnd_d2 lab=0}
C {vsource.sym} -1120 780 0 0 {name=V_D1 value=0}
C {lab_wire.sym} -1120 750 0 0 {name=l_vd1 lab=dac_in1}
C {lab_wire.sym} -1120 810 2 0 {name=l_gnd_d1 lab=0}
C {vsource.sym} -1120 880 0 0 {name=V_D0 value=0}
C {lab_wire.sym} -1120 850 0 0 {name=l_vd0 lab=dac_in0}
C {lab_wire.sym} -1120 910 2 0 {name=l_gnd_d0 lab=0}
C {sar_adc/blocks/cdac/cdac_8bit.sym} 100 0 0 0 {name=x1}
C {lab_wire.sym} -60 -160 0 0 {name=l_dut_0 lab=vref}
C {lab_wire.sym} -60 -120 0 0 {name=l_dut_1 lab=dac_in7}
C {lab_wire.sym} -60 -80 0 0 {name=l_dut_2 lab=dac_in6}
C {lab_wire.sym} -60 -40 0 0 {name=l_dut_3 lab=dac_in5}
C {lab_wire.sym} -60 0 0 0 {name=l_dut_4 lab=dac_in4}
C {lab_wire.sym} -60 40 0 0 {name=l_dut_5 lab=dac_in3}
C {lab_wire.sym} -60 80 0 0 {name=l_dut_6 lab=dac_in2}
C {lab_wire.sym} -60 120 0 0 {name=l_dut_7 lab=dac_in1}
C {lab_wire.sym} -60 160 0 0 {name=l_dut_8 lab=dac_in0}
C {lab_wire.sym} 260 -40 2 0 {name=l_dut_9 lab=vdac}
C {lab_wire.sym} 260 0 2 0 {name=l_dut_10 lab=vdd}
C {lab_wire.sym} 260 40 2 0 {name=l_dut_11 lab=vss}
C {res.sym} 500 -100 0 0 {name=R_load value=1G}
C {lab_wire.sym} 500 -130 0 0 {name=l_rl_p lab=vdac}
C {lab_wire.sym} 500 -70 2 0 {name=l_rl_m lab=0}
C {code_shown.sym} 700 -200 0 0 {name=MODELS value="
.include /foss/pdks/gf180mcuD/libs.tech/ngspice/design.ngspice
.lib /foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice typical
.lib /foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice mimcap_typical
.lib /foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice cap_mim
.lib /foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice res_typical
.control
tran 10n 10u
set filetype=ascii
write tb_cdac_8bit.raw
quit
.endc"}
C {title.sym} 100 600 0 0 {name=l_title author="Berkah Saluyu"}
