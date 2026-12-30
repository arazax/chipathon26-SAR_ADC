v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
L 4 0 -30 600 -30 {}
T {dac_rst} 0 0 0 0 0.6 0.6 {}
T {GF180MCU D   /   4 ports   /   10 instances} 0 60 0 0 0.32 0.32 {layer=7}
C {iopin.sym} 160 160 0 0 {name=p0 lab=vdac}
C {ipin.sym} 160 200 0 0 {name=p1 lab=sample_en}
C {iopin.sym} 160 240 0 0 {name=p2 lab=vdd}
C {iopin.sym} 160 280 0 0 {name=p3 lab=vss}
T {Logic} 0 380 0 0 0.4 0.4 {layer=7}
L 4 0 420 1280 420 {}
C {sar_adc/blocks/dac_rst/dr_async_inverter.sym} 320 600 0 0 {name=x_se_inv}
C {lab_wire.sym} 480 560 2 0 {name=l1 lab=vdd}
C {lab_wire.sym} 160 600 0 0 {name=l2 lab=sample_en}
C {lab_wire.sym} 480 600 2 0 {name=l3 lab=se_b}
C {lab_wire.sym} 480 640 2 0 {name=l4 lab=vss}
C {sar_adc/blocks/dac_rst/dr_sar_nor2.sym} 960 600 0 0 {name=x_en_nor}
C {lab_wire.sym} 800 580 0 0 {name=l5 lab=se_b}
C {lab_wire.sym} 800 620 0 0 {name=l6 lab=se_dly_b}
C {lab_wire.sym} 1120 560 2 0 {name=l7 lab=rst_dac_en}
C {lab_wire.sym} 1120 600 2 0 {name=l8 lab=vdd}
C {lab_wire.sym} 1120 640 2 0 {name=l9 lab=vss}
T {PMOS} 0 780 0 0 0.4 0.4 {layer=7}
L 4 0 820 800 820 {}
C {sar_adc/devices/pfet_03v3.sym} 200 1000 0 0 {name=X_M_XM_dp1 w=0.42u l=1.5u}
C {lab_wire.sym} 240 1040 2 0 {name=l10 lab=d1}
C {lab_wire.sym} 160 1000 0 0 {name=l11 lab=sample_en}
C {lab_wire.sym} 240 960 2 0 {name=l12 lab=vdd}
C {lab_wire.sym} 240 1000 2 0 {name=l13 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 600 1000 0 0 {name=X_M_XM_dp2 w=0.42u l=1.5u}
C {lab_wire.sym} 640 1040 2 0 {name=l14 lab=d2}
C {lab_wire.sym} 560 1000 0 0 {name=l15 lab=d1}
C {lab_wire.sym} 640 960 2 0 {name=l16 lab=vdd}
C {lab_wire.sym} 640 1000 2 0 {name=l17 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 200 1280 0 0 {name=X_M_XM_dp3 w=0.42u l=1.5u}
C {lab_wire.sym} 240 1320 2 0 {name=l18 lab=se_dly_b}
C {lab_wire.sym} 160 1280 0 0 {name=l19 lab=d2}
C {lab_wire.sym} 240 1240 2 0 {name=l20 lab=vdd}
C {lab_wire.sym} 240 1280 2 0 {name=l21 lab=vdd}
T {NMOS} 0 1460 0 0 0.4 0.4 {layer=7}
L 4 0 1500 1200 1500 {}
C {sar_adc/devices/nfet_03v3.sym} 200 1680 0 0 {name=X_M_XM_dn1 w=0.42u l=1.5u}
C {lab_wire.sym} 240 1640 2 0 {name=l22 lab=d1}
C {lab_wire.sym} 160 1680 0 0 {name=l23 lab=sample_en}
C {lab_wire.sym} 240 1720 2 0 {name=l24 lab=vss}
C {lab_wire.sym} 240 1680 2 0 {name=l25 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 600 1680 0 0 {name=X_M_XM_dn2 w=0.42u l=1.5u}
C {lab_wire.sym} 640 1640 2 0 {name=l26 lab=d2}
C {lab_wire.sym} 560 1680 0 0 {name=l27 lab=d1}
C {lab_wire.sym} 640 1720 2 0 {name=l28 lab=vss}
C {lab_wire.sym} 640 1680 2 0 {name=l29 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 1000 1680 0 0 {name=X_M_XM_dn3 w=0.42u l=1.5u}
C {lab_wire.sym} 1040 1640 2 0 {name=l30 lab=se_dly_b}
C {lab_wire.sym} 960 1680 0 0 {name=l31 lab=d2}
C {lab_wire.sym} 1040 1720 2 0 {name=l32 lab=vss}
C {lab_wire.sym} 1040 1680 2 0 {name=l33 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 200 1960 0 0 {name=X_M_XM1_f0 w=3u l=0.28u}
C {lab_wire.sym} 240 1920 2 0 {name=l34 lab=vdac}
C {lab_wire.sym} 160 1960 0 0 {name=l35 lab=rst_dac_en}
C {lab_wire.sym} 240 2000 2 0 {name=l36 lab=vss}
C {lab_wire.sym} 240 1960 2 0 {name=l37 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 600 1960 0 0 {name=X_M_XM1_f1 w=3u l=0.28u}
C {lab_wire.sym} 640 1920 2 0 {name=l38 lab=vdac}
C {lab_wire.sym} 560 1960 0 0 {name=l39 lab=rst_dac_en}
C {lab_wire.sym} 640 2000 2 0 {name=l40 lab=vss}
C {lab_wire.sym} 640 1960 2 0 {name=l41 lab=vss}
L 4 0 2140 400 2140 {}
