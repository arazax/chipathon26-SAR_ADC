v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
C {vsource.sym} -780 -120 0 0 {name=V1 value="3.3"}
C {lab_wire.sym} -780 -150 0 0 {name=lp1 lab=vdd}
C {lab_wire.sym} -780 -90 0 0 {name=lm1 lab=0}
C {vsource.sym} -780 -10 0 0 {name=V2 value="PULSE(0 3.3 2n 0.1n 0.1n 4n 12n)"}
C {lab_wire.sym} -780 -40 0 0 {name=lp2 lab=serial_in}
C {lab_wire.sym} -780 20 0 0 {name=lm2 lab=0}
C {vsource.sym} -780 100 0 0 {name=V3 value="PULSE(0 3.3 1n 0.1n 0.1n 2.5n 5n)"}
C {lab_wire.sym} -780 70 0 0 {name=lp3 lab=clk}
C {lab_wire.sym} -780 130 0 0 {name=lm3 lab=0}
C {vsource.sym} -780 210 0 0 {name=V4 value="PWL(0 0 0.5n 0 0.6n 3.3)"}
C {lab_wire.sym} -780 180 0 0 {name=lp4 lab=rst_n}
C {lab_wire.sym} -780 240 0 0 {name=lm4 lab=0}
C {sar_adc/blocks/async_sar/shift_reg_8bit.sym} 0 0 0 0 {name=x1}
C {lab_wire.sym} 160 -200 2 0 {name=l_dut_0 lab=vdd}
C {lab_wire.sym} 160 -160 2 0 {name=l_dut_1 lab=0}
C {lab_wire.sym} 160 -120 2 0 {name=l_dut_2 lab=Q0}
C {lab_wire.sym} 160 -80 2 0 {name=l_dut_3 lab=Q1}
C {lab_wire.sym} 160 -40 2 0 {name=l_dut_4 lab=Q2}
C {lab_wire.sym} 160 0 2 0 {name=l_dut_5 lab=Q3}
C {lab_wire.sym} 160 40 2 0 {name=l_dut_6 lab=Q4}
C {lab_wire.sym} 160 80 2 0 {name=l_dut_7 lab=Q5}
C {lab_wire.sym} 160 120 2 0 {name=l_dut_8 lab=Q6}
C {lab_wire.sym} 160 160 2 0 {name=l_dut_9 lab=Q7}
C {lab_wire.sym} 160 200 2 0 {name=l_dut_10 lab=done}
C {lab_wire.sym} -160 -40 0 0 {name=l_dut_11 lab=serial_in}
C {lab_wire.sym} -160 0 0 0 {name=l_dut_12 lab=clk}
C {lab_wire.sym} -160 40 0 0 {name=l_dut_13 lab=rst_n}
C {code_shown.sym} 440 -200 0 0 {name=MODELS value="
.include /foss/pdks/gf180mcuD/libs.tech/ngspice/design.ngspice
.param fnoicor=0 sw_stat_global=0
.param sw_stat_mismatch=0
.lib /foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice typical
.options method=gear reltol=1e-3
.save all
.tran 0.01n 50n
.control
run
write tb_shift_reg_8bit.raw

.endc"}
C {title.sym} 0 540 0 0 {name=l_title author="Berkah Saluyu"}
