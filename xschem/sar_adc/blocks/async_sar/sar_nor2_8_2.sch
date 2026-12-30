v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
L 4 0 -30 600 -30 {}
T {sar_nor2_8_2} 0 0 0 0 0.6 0.6 {}
T {GF180MCU D   /   5 ports   /   8 instances} 0 60 0 0 0.32 0.32 {layer=7}
C {ipin.sym} 160 160 0 0 {name=p0 lab=A}
C {ipin.sym} 160 200 0 0 {name=p1 lab=B}
C {opin.sym} 160 240 0 0 {name=p2 lab=Y}
C {iopin.sym} 160 280 0 0 {name=p3 lab=vdd}
C {iopin.sym} 160 320 0 0 {name=p4 lab=vss}
T {PMOS} 0 420 0 0 0.4 0.4 {layer=7}
L 4 0 460 1200 460 {}
C {sar_adc/devices/pfet_03v3.sym} 200 640 0 0 {name=X_M_XMp1_f0 w=2.665u l=0.28u}
C {lab_wire.sym} 240 680 2 0 {name=l1 lab=mid}
C {lab_wire.sym} 160 640 0 0 {name=l2 lab=A}
C {lab_wire.sym} 240 600 2 0 {name=l3 lab=vdd}
C {lab_wire.sym} 240 640 2 0 {name=l4 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 600 640 0 0 {name=X_M_XMp1_f1 w=2.665u l=0.28u}
C {lab_wire.sym} 640 680 2 0 {name=l5 lab=mid}
C {lab_wire.sym} 560 640 0 0 {name=l6 lab=A}
C {lab_wire.sym} 640 600 2 0 {name=l7 lab=vdd}
C {lab_wire.sym} 640 640 2 0 {name=l8 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 1000 640 0 0 {name=X_M_XMp1_f2 w=2.665u l=0.28u}
C {lab_wire.sym} 1040 680 2 0 {name=l9 lab=mid}
C {lab_wire.sym} 960 640 0 0 {name=l10 lab=A}
C {lab_wire.sym} 1040 600 2 0 {name=l11 lab=vdd}
C {lab_wire.sym} 1040 640 2 0 {name=l12 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 200 920 0 0 {name=X_M_XMp2_f0 w=2.665u l=0.28u}
C {lab_wire.sym} 240 960 2 0 {name=l13 lab=Y}
C {lab_wire.sym} 160 920 0 0 {name=l14 lab=B}
C {lab_wire.sym} 240 880 2 0 {name=l15 lab=mid}
C {lab_wire.sym} 240 920 2 0 {name=l16 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 600 920 0 0 {name=X_M_XMp2_f1 w=2.665u l=0.28u}
C {lab_wire.sym} 640 960 2 0 {name=l17 lab=Y}
C {lab_wire.sym} 560 920 0 0 {name=l18 lab=B}
C {lab_wire.sym} 640 880 2 0 {name=l19 lab=mid}
C {lab_wire.sym} 640 920 2 0 {name=l20 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 1000 920 0 0 {name=X_M_XMp2_f2 w=2.665u l=0.28u}
C {lab_wire.sym} 1040 960 2 0 {name=l21 lab=Y}
C {lab_wire.sym} 960 920 0 0 {name=l22 lab=B}
C {lab_wire.sym} 1040 880 2 0 {name=l23 lab=mid}
C {lab_wire.sym} 1040 920 2 0 {name=l24 lab=vdd}
T {NMOS} 0 1100 0 0 0.4 0.4 {layer=7}
L 4 0 1140 800 1140 {}
C {sar_adc/devices/nfet_03v3.sym} 200 1320 0 0 {name=X_M_XMn1 w=2u l=0.28u}
C {lab_wire.sym} 240 1280 2 0 {name=l25 lab=Y}
C {lab_wire.sym} 160 1320 0 0 {name=l26 lab=A}
C {lab_wire.sym} 240 1360 2 0 {name=l27 lab=vss}
C {lab_wire.sym} 240 1320 2 0 {name=l28 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 600 1320 0 0 {name=X_M_XMn2 w=2u l=0.28u}
C {lab_wire.sym} 640 1280 2 0 {name=l29 lab=Y}
C {lab_wire.sym} 560 1320 0 0 {name=l30 lab=B}
C {lab_wire.sym} 640 1360 2 0 {name=l31 lab=vss}
C {lab_wire.sym} 640 1320 2 0 {name=l32 lab=vss}
L 4 0 1500 400 1500 {}
