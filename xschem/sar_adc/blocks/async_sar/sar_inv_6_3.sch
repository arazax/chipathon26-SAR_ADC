v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
L 4 0 -30 600 -30 {}
T {sar_inv_6_3} 0 0 0 0 0.6 0.6 {}
T {GF180MCU D   /   4 ports   /   4 instances} 0 60 0 0 0.32 0.32 {layer=7}
C {iopin.sym} 160 160 0 0 {name=p0 lab=vdd}
C {ipin.sym} 160 200 0 0 {name=p1 lab=input}
C {opin.sym} 160 240 0 0 {name=p2 lab=out}
C {iopin.sym} 160 280 0 0 {name=p3 lab=vss}
T {PMOS} 0 380 0 0 0.4 0.4 {layer=7}
L 4 0 420 800 420 {}
C {sar_adc/devices/pfet_03v3.sym} 200 600 0 0 {name=X_M_XMp_f0 w=3u l=0.28u}
C {lab_wire.sym} 240 640 2 0 {name=l1 lab=out}
C {lab_wire.sym} 160 600 0 0 {name=l2 lab=input}
C {lab_wire.sym} 240 560 2 0 {name=l3 lab=vdd}
C {lab_wire.sym} 240 600 2 0 {name=l4 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 600 600 0 0 {name=X_M_XMp_f1 w=3u l=0.28u}
C {lab_wire.sym} 640 640 2 0 {name=l5 lab=out}
C {lab_wire.sym} 560 600 0 0 {name=l6 lab=input}
C {lab_wire.sym} 640 560 2 0 {name=l7 lab=vdd}
C {lab_wire.sym} 640 600 2 0 {name=l8 lab=vdd}
T {NMOS} 0 780 0 0 0.4 0.4 {layer=7}
L 4 0 820 800 820 {}
C {sar_adc/devices/nfet_03v3.sym} 200 1000 0 0 {name=X_M_XMn_f0 w=1.5u l=0.28u}
C {lab_wire.sym} 240 960 2 0 {name=l9 lab=out}
C {lab_wire.sym} 160 1000 0 0 {name=l10 lab=input}
C {lab_wire.sym} 240 1040 2 0 {name=l11 lab=vss}
C {lab_wire.sym} 240 1000 2 0 {name=l12 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 600 1000 0 0 {name=X_M_XMn_f1 w=1.5u l=0.28u}
C {lab_wire.sym} 640 960 2 0 {name=l13 lab=out}
C {lab_wire.sym} 560 1000 0 0 {name=l14 lab=input}
C {lab_wire.sym} 640 1040 2 0 {name=l15 lab=vss}
C {lab_wire.sym} 640 1000 2 0 {name=l16 lab=vss}
L 4 0 1180 400 1180 {}
