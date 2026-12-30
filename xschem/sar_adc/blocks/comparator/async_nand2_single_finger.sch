v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
L 4 0 -30 600 -30 {}
T {async_nand2_single_finger} 0 0 0 0 0.6 0.6 {}
T {GF180MCU D   /   5 ports   /   4 instances} 0 60 0 0 0.32 0.32 {layer=7}
C {iopin.sym} 160 160 0 0 {name=p0 lab=vdd}
C {iopin.sym} 160 200 0 0 {name=p1 lab=vss}
C {ipin.sym} 160 240 0 0 {name=p2 lab=input_A}
C {opin.sym} 160 280 0 0 {name=p3 lab=output}
C {ipin.sym} 160 320 0 0 {name=p4 lab=input_B}
T {PMOS} 0 420 0 0 0.4 0.4 {layer=7}
L 4 0 460 800 460 {}
C {sar_adc/devices/pfet_03v3.sym} 200 640 0 0 {name=X_M_XM3 w=2u l=0.28u}
C {lab_wire.sym} 240 680 2 0 {name=l1 lab=output}
C {lab_wire.sym} 160 640 0 0 {name=l2 lab=input_A}
C {lab_wire.sym} 240 600 2 0 {name=l3 lab=vdd}
C {lab_wire.sym} 240 640 2 0 {name=l4 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 600 640 0 0 {name=X_M_XM1 w=2u l=0.28u}
C {lab_wire.sym} 640 680 2 0 {name=l5 lab=output}
C {lab_wire.sym} 560 640 0 0 {name=l6 lab=input_B}
C {lab_wire.sym} 640 600 2 0 {name=l7 lab=vdd}
C {lab_wire.sym} 640 640 2 0 {name=l8 lab=vdd}
T {NMOS} 0 820 0 0 0.4 0.4 {layer=7}
L 4 0 860 800 860 {}
C {sar_adc/devices/nfet_03v3.sym} 200 1040 0 0 {name=X_M_XM2 w=1u l=0.28u}
C {lab_wire.sym} 240 1000 2 0 {name=l9 lab=net1}
C {lab_wire.sym} 160 1040 0 0 {name=l10 lab=input_B}
C {lab_wire.sym} 240 1080 2 0 {name=l11 lab=vss}
C {lab_wire.sym} 240 1040 2 0 {name=l12 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 600 1040 0 0 {name=X_M_XM4 w=1u l=0.28u}
C {lab_wire.sym} 640 1000 2 0 {name=l13 lab=output}
C {lab_wire.sym} 560 1040 0 0 {name=l14 lab=input_A}
C {lab_wire.sym} 640 1080 2 0 {name=l15 lab=net1}
C {lab_wire.sym} 640 1040 2 0 {name=l16 lab=vss}
L 4 0 1220 400 1220 {}
