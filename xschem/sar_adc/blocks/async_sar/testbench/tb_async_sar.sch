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
C {vsource.sym} -780 -10 0 0 {name=V2 value="PULSE(0 3.3 0.1n 0.1n 0.1n 5n 1000n)"}
C {lab_wire.sym} -780 -40 0 0 {name=lp2 lab=start}
C {lab_wire.sym} -780 20 0 0 {name=lm2 lab=0}
C {vsource.sym} -780 100 0 0 {name=V3 value="3.3"}
C {lab_wire.sym} -780 70 0 0 {name=lp3 lab=comp_out_p}
C {lab_wire.sym} -780 130 0 0 {name=lm3 lab=0}
C {sar_adc/blocks/async_sar/async_sar.sym} 0 0 0 0 {name=x1}
C {lab_wire.sym} -160 -40 0 0 {name=l_dut_0 lab=start}
C {lab_wire.sym} -160 0 0 0 {name=l_dut_1 lab=comp_out_p}
C {lab_wire.sym} -160 40 0 0 {name=l_dut_2 lab=comp_done}
C {lab_wire.sym} 160 -400 2 0 {name=l_dut_3 lab=vdd}
C {lab_wire.sym} 160 -360 2 0 {name=l_dut_4 lab=0}
C {lab_wire.sym} 160 -320 2 0 {name=l_dut_5 lab=sample_en}
C {lab_wire.sym} 160 -280 2 0 {name=l_dut_6 lab=rst_latch}
C {lab_wire.sym} 160 -240 2 0 {name=l_dut_7 lab=done}
C {lab_wire.sym} 160 -200 2 0 {name=l_dut_8 lab=dout[7]}
C {lab_wire.sym} 160 -160 2 0 {name=l_dut_9 lab=dout[6]}
C {lab_wire.sym} 160 -120 2 0 {name=l_dut_10 lab=dout[5]}
C {lab_wire.sym} 160 -80 2 0 {name=l_dut_11 lab=dout[4]}
C {lab_wire.sym} 160 -40 2 0 {name=l_dut_12 lab=dout[3]}
C {lab_wire.sym} 160 0 2 0 {name=l_dut_13 lab=dout[2]}
C {lab_wire.sym} 160 40 2 0 {name=l_dut_14 lab=dout[1]}
C {lab_wire.sym} 160 80 2 0 {name=l_dut_15 lab=dout[0]}
C {lab_wire.sym} 160 120 2 0 {name=l_dut_16 lab=dac_in[7]}
C {lab_wire.sym} 160 160 2 0 {name=l_dut_17 lab=dac_in[6]}
C {lab_wire.sym} 160 200 2 0 {name=l_dut_18 lab=dac_in[5]}
C {lab_wire.sym} 160 240 2 0 {name=l_dut_19 lab=dac_in[4]}
C {lab_wire.sym} 160 280 2 0 {name=l_dut_20 lab=dac_in[3]}
C {lab_wire.sym} 160 320 2 0 {name=l_dut_21 lab=dac_in[2]}
C {lab_wire.sym} 160 360 2 0 {name=l_dut_22 lab=dac_in[1]}
C {lab_wire.sym} 160 400 2 0 {name=l_dut_23 lab=dac_in[0]}
C {ammeter.sym} -780 210 0 0 {name=Vmock}
C {lab_wire.sym} -780 180 0 0 {name=lm_in lab=mock_out}
C {lab_wire.sym} -780 240 0 0 {name=lm_out lab=comp_done}
C {code_shown.sym} 440 -200 0 0 {name=MODELS value="
.include /foss/pdks/gf180mcuD/libs.tech/ngspice/design.ngspice
.param fnoicor=0 sw_stat_global=0
.param sw_stat_mismatch=0
.lib /foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice typical
* Four-stage comparator delay from the original standalone bench
X_mock_comp mock_out rst_latch vdd delay_line
.subckt delay_line out in VDD
*.ipin in
*.opin out
XM1 net1 in VDD VDD pfet_03v3 L=0.50u W=1.0u nf=1 ad='int((nf+1)/2) * W/nf * 0.18u' as='int((nf+2)/2) * W/nf * 0.18u' pd='2*int((nf+1)/2) * (W/nf + 0.18u)'
+ ps='2*int((nf+2)/2) * (W/nf + 0.18u)' nrd='0.18u / W' nrs='0.18u / W' sa=0 sb=0 sd=0
XM5 net1 in 0 0 nfet_03v3 L=0.50u W=0.50u nf=1 ad='int((nf+1)/2) * W/nf * 0.18u' as='int((nf+2)/2) * W/nf * 0.18u' pd='2*int((nf+1)/2) * (W/nf + 0.18u)'
+ ps='2*int((nf+2)/2) * (W/nf + 0.18u)' nrd='0.18u / W' nrs='0.18u / W' sa=0 sb=0 sd=0
XM2 net2 net1 VDD VDD pfet_03v3 L=0.50u W=1.0u nf=1 ad='int((nf+1)/2) * W/nf * 0.18u' as='int((nf+2)/2) * W/nf * 0.18u' pd='2*int((nf+1)/2) * (W/nf + 0.18u)'
+ ps='2*int((nf+2)/2) * (W/nf + 0.18u)' nrd='0.18u / W' nrs='0.18u / W' sa=0 sb=0 sd=0
XM6 net2 net1 0 0 nfet_03v3 L=0.50u W=0.50u nf=1 ad='int((nf+1)/2) * W/nf * 0.18u' as='int((nf+2)/2) * W/nf * 0.18u' pd='2*int((nf+1)/2) * (W/nf + 0.18u)'
+ ps='2*int((nf+2)/2) * (W/nf + 0.18u)' nrd='0.18u / W' nrs='0.18u / W' sa=0 sb=0 sd=0
XM3 net3 net2 VDD VDD pfet_03v3 L=0.50u W=1.0u nf=1 ad='int((nf+1)/2) * W/nf * 0.18u' as='int((nf+2)/2) * W/nf * 0.18u' pd='2*int((nf+1)/2) * (W/nf + 0.18u)'
+ ps='2*int((nf+2)/2) * (W/nf + 0.18u)' nrd='0.18u / W' nrs='0.18u / W' sa=0 sb=0 sd=0
XM7 net3 net2 0 0 nfet_03v3 L=0.50u W=0.50u nf=1 ad='int((nf+1)/2) * W/nf * 0.18u' as='int((nf+2)/2) * W/nf * 0.18u' pd='2*int((nf+1)/2) * (W/nf + 0.18u)'
+ ps='2*int((nf+2)/2) * (W/nf + 0.18u)' nrd='0.18u / W' nrs='0.18u / W' sa=0 sb=0 sd=0
XM4 out net3 VDD VDD pfet_03v3 L=0.50u W=1.0u nf=1 ad='int((nf+1)/2) * W/nf * 0.18u' as='int((nf+2)/2) * W/nf * 0.18u' pd='2*int((nf+1)/2) * (W/nf + 0.18u)'
+ ps='2*int((nf+2)/2) * (W/nf + 0.18u)' nrd='0.18u / W' nrs='0.18u / W' sa=0 sb=0 sd=0
XM8 out net3 0 0 nfet_03v3 L=0.50u W=0.50u nf=1 ad='int((nf+1)/2) * W/nf * 0.18u' as='int((nf+2)/2) * W/nf * 0.18u' pd='2*int((nf+1)/2) * (W/nf + 0.18u)'
+ ps='2*int((nf+2)/2) * (W/nf + 0.18u)' nrd='0.18u / W' nrs='0.18u / W' sa=0 sb=0 sd=0
.ends
.options method=gear reltol=1e-3
.save all
.tran 0.1n 250n
.control
run
write tb_async_sar.raw

.endc"}
C {title.sym} 0 540 0 0 {name=l_title author="Berkah Saluyu"}
