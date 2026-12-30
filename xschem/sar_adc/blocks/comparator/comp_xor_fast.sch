v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
L 4 0 -30 600 -30 {}
T {comp_xor_fast} 0 0 0 0 0.6 0.6 {}
T {GF180MCU D   /   5 ports   /   4 instances} 0 60 0 0 0.32 0.32 {layer=7}
C {ipin.sym} 160 160 0 0 {name=p0 lab=a}
C {ipin.sym} 160 200 0 0 {name=p1 lab=b}
C {opin.sym} 160 240 0 0 {name=p2 lab=y}
C {iopin.sym} 160 280 0 0 {name=p3 lab=vdd}
C {iopin.sym} 160 320 0 0 {name=p4 lab=vss}
T {Logic} 0 420 0 0 0.4 0.4 {layer=7}
L 4 0 460 1280 460 {}
C {sar_adc/blocks/comparator/comp_async_nand2.sym} 320 640 0 0 {name=x1}
C {lab_wire.sym} 480 600 2 0 {name=l1 lab=vdd}
C {lab_wire.sym} 480 640 2 0 {name=l2 lab=vss}
C {lab_wire.sym} 160 620 0 0 {name=l3 lab=a}
C {lab_wire.sym} 480 680 2 0 {name=l4 lab=nab}
C {lab_wire.sym} 160 660 0 0 {name=l5 lab=b}
C {sar_adc/blocks/comparator/async_nand2_single_finger.sym} 960 640 0 0 {name=x2}
C {lab_wire.sym} 1120 600 2 0 {name=l6 lab=vdd}
C {lab_wire.sym} 1120 640 2 0 {name=l7 lab=vss}
C {lab_wire.sym} 800 620 0 0 {name=l8 lab=a}
C {lab_wire.sym} 1120 680 2 0 {name=l9 lab=a_nab}
C {lab_wire.sym} 800 660 0 0 {name=l10 lab=nab}
C {sar_adc/blocks/comparator/async_nand2_single_finger.sym} 320 920 0 0 {name=x3}
C {lab_wire.sym} 480 880 2 0 {name=l11 lab=vdd}
C {lab_wire.sym} 480 920 2 0 {name=l12 lab=vss}
C {lab_wire.sym} 160 900 0 0 {name=l13 lab=b}
C {lab_wire.sym} 480 960 2 0 {name=l14 lab=b_nab}
C {lab_wire.sym} 160 940 0 0 {name=l15 lab=nab}
C {sar_adc/blocks/comparator/async_nand2_double_finger.sym} 960 920 0 0 {name=x4}
C {lab_wire.sym} 1120 880 2 0 {name=l16 lab=vdd}
C {lab_wire.sym} 1120 920 2 0 {name=l17 lab=vss}
C {lab_wire.sym} 800 900 0 0 {name=l18 lab=a_nab}
C {lab_wire.sym} 1120 960 2 0 {name=l19 lab=y}
C {lab_wire.sym} 800 940 0 0 {name=l20 lab=b_nab}
L 4 0 1100 400 1100 {}
