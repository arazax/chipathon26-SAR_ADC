v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
L 4 0 -30 600 -30 {}
T {sar_inv_16_8_6f} 0 0 0 0 0.6 0.6 {}
T {GF180MCU D   /   4 ports   /   10 instances} 0 60 0 0 0.32 0.32 {layer=7}
C {iopin.sym} 160 160 0 0 {name=p0 lab=vdd}
C {ipin.sym} 160 200 0 0 {name=p1 lab=input}
C {opin.sym} 160 240 0 0 {name=p2 lab=out}
C {iopin.sym} 160 280 0 0 {name=p3 lab=vss}
T {PMOS} 0 380 0 0 0.4 0.4 {layer=7}
L 4 0 420 1200 420 {}
C {sar_adc/devices/pfet_03v3.sym} 200 600 0 0 {name=X_M_XMp_f0 w=2.665u l=0.28u}
C {lab_wire.sym} 240 640 2 0 {name=l1 lab=out}
C {lab_wire.sym} 160 600 0 0 {name=l2 lab=input}
C {lab_wire.sym} 240 560 2 0 {name=l3 lab=vdd}
C {lab_wire.sym} 240 600 2 0 {name=l4 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 600 600 0 0 {name=X_M_XMp_f1 w=2.665u l=0.28u}
C {lab_wire.sym} 640 640 2 0 {name=l5 lab=out}
C {lab_wire.sym} 560 600 0 0 {name=l6 lab=input}
C {lab_wire.sym} 640 560 2 0 {name=l7 lab=vdd}
C {lab_wire.sym} 640 600 2 0 {name=l8 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 1000 600 0 0 {name=X_M_XMp_f2 w=2.665u l=0.28u}
C {lab_wire.sym} 1040 640 2 0 {name=l9 lab=out}
C {lab_wire.sym} 960 600 0 0 {name=l10 lab=input}
C {lab_wire.sym} 1040 560 2 0 {name=l11 lab=vdd}
C {lab_wire.sym} 1040 600 2 0 {name=l12 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 200 880 0 0 {name=X_M_XMp_f3 w=2.665u l=0.28u}
C {lab_wire.sym} 240 920 2 0 {name=l13 lab=out}
C {lab_wire.sym} 160 880 0 0 {name=l14 lab=input}
C {lab_wire.sym} 240 840 2 0 {name=l15 lab=vdd}
C {lab_wire.sym} 240 880 2 0 {name=l16 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 600 880 0 0 {name=X_M_XMp_f4 w=2.665u l=0.28u}
C {lab_wire.sym} 640 920 2 0 {name=l17 lab=out}
C {lab_wire.sym} 560 880 0 0 {name=l18 lab=input}
C {lab_wire.sym} 640 840 2 0 {name=l19 lab=vdd}
C {lab_wire.sym} 640 880 2 0 {name=l20 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 1000 880 0 0 {name=X_M_XMp_f5 w=2.665u l=0.28u}
C {lab_wire.sym} 1040 920 2 0 {name=l21 lab=out}
C {lab_wire.sym} 960 880 0 0 {name=l22 lab=input}
C {lab_wire.sym} 1040 840 2 0 {name=l23 lab=vdd}
C {lab_wire.sym} 1040 880 2 0 {name=l24 lab=vdd}
T {NMOS} 0 1060 0 0 0.4 0.4 {layer=7}
L 4 0 1100 800 1100 {}
C {sar_adc/devices/nfet_03v3.sym} 200 1280 0 0 {name=X_M_XMn_f0 w=2u l=0.28u}
C {lab_wire.sym} 240 1240 2 0 {name=l25 lab=out}
C {lab_wire.sym} 160 1280 0 0 {name=l26 lab=input}
C {lab_wire.sym} 240 1320 2 0 {name=l27 lab=vss}
C {lab_wire.sym} 240 1280 2 0 {name=l28 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 600 1280 0 0 {name=X_M_XMn_f1 w=2u l=0.28u}
C {lab_wire.sym} 640 1240 2 0 {name=l29 lab=out}
C {lab_wire.sym} 560 1280 0 0 {name=l30 lab=input}
C {lab_wire.sym} 640 1320 2 0 {name=l31 lab=vss}
C {lab_wire.sym} 640 1280 2 0 {name=l32 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 200 1560 0 0 {name=X_M_XMn_f2 w=2u l=0.28u}
C {lab_wire.sym} 240 1520 2 0 {name=l33 lab=out}
C {lab_wire.sym} 160 1560 0 0 {name=l34 lab=input}
C {lab_wire.sym} 240 1600 2 0 {name=l35 lab=vss}
C {lab_wire.sym} 240 1560 2 0 {name=l36 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 600 1560 0 0 {name=X_M_XMn_f3 w=2u l=0.28u}
C {lab_wire.sym} 640 1520 2 0 {name=l37 lab=out}
C {lab_wire.sym} 560 1560 0 0 {name=l38 lab=input}
C {lab_wire.sym} 640 1600 2 0 {name=l39 lab=vss}
C {lab_wire.sym} 640 1560 2 0 {name=l40 lab=vss}
L 4 0 1740 400 1740 {}
