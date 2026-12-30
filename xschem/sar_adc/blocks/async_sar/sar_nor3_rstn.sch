v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
L 4 0 -30 600 -30 {}
T {sar_nor3_rstn} 0 0 0 0 0.6 0.6 {}
T {GF180MCU D   /   6 ports   /   6 instances} 0 60 0 0 0.32 0.32 {layer=7}
C {ipin.sym} 160 160 0 0 {name=p0 lab=A}
C {ipin.sym} 160 200 0 0 {name=p1 lab=B}
C {ipin.sym} 160 240 0 0 {name=p2 lab=C}
C {opin.sym} 160 280 0 0 {name=p3 lab=Y}
C {iopin.sym} 160 320 0 0 {name=p4 lab=vdd}
C {iopin.sym} 160 360 0 0 {name=p5 lab=vss}
T {PMOS} 0 460 0 0 0.4 0.4 {layer=7}
L 4 0 500 800 500 {}
C {sar_adc/devices/pfet_03v3.sym} 200 680 0 0 {name=X_M_XMp1 w=1.5u l=0.28u}
C {lab_wire.sym} 240 720 2 0 {name=l1 lab=p1}
C {lab_wire.sym} 160 680 0 0 {name=l2 lab=A}
C {lab_wire.sym} 240 640 2 0 {name=l3 lab=vdd}
C {lab_wire.sym} 240 680 2 0 {name=l4 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 600 680 0 0 {name=X_M_XMp2 w=3u l=0.28u}
C {lab_wire.sym} 640 720 2 0 {name=l5 lab=p2}
C {lab_wire.sym} 560 680 0 0 {name=l6 lab=B}
C {lab_wire.sym} 640 640 2 0 {name=l7 lab=p1}
C {lab_wire.sym} 640 680 2 0 {name=l8 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 200 960 0 0 {name=X_M_XMp3 w=3u l=0.28u}
C {lab_wire.sym} 240 1000 2 0 {name=l9 lab=Y}
C {lab_wire.sym} 160 960 0 0 {name=l10 lab=C}
C {lab_wire.sym} 240 920 2 0 {name=l11 lab=p2}
C {lab_wire.sym} 240 960 2 0 {name=l12 lab=vdd}
T {NMOS} 0 1140 0 0 0.4 0.4 {layer=7}
L 4 0 1180 800 1180 {}
C {sar_adc/devices/nfet_03v3.sym} 200 1360 0 0 {name=X_M_XMn1 w=0.5u l=0.28u}
C {lab_wire.sym} 240 1320 2 0 {name=l13 lab=Y}
C {lab_wire.sym} 160 1360 0 0 {name=l14 lab=A}
C {lab_wire.sym} 240 1400 2 0 {name=l15 lab=vss}
C {lab_wire.sym} 240 1360 2 0 {name=l16 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 600 1360 0 0 {name=X_M_XMn2 w=0.5u l=0.28u}
C {lab_wire.sym} 640 1320 2 0 {name=l17 lab=Y}
C {lab_wire.sym} 560 1360 0 0 {name=l18 lab=B}
C {lab_wire.sym} 640 1400 2 0 {name=l19 lab=vss}
C {lab_wire.sym} 640 1360 2 0 {name=l20 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 200 1640 0 0 {name=X_M_XMn3 w=0.5u l=0.28u}
C {lab_wire.sym} 240 1600 2 0 {name=l21 lab=Y}
C {lab_wire.sym} 160 1640 0 0 {name=l22 lab=C}
C {lab_wire.sym} 240 1680 2 0 {name=l23 lab=vss}
C {lab_wire.sym} 240 1640 2 0 {name=l24 lab=vss}
L 4 0 1820 400 1820 {}
