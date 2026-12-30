v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
L 4 0 -30 600 -30 {}
T {strongarm_comp} 0 0 0 0 0.6 0.6 {}
T {GF180MCU D   /   8 ports   /   4 instances} 0 60 0 0 0.32 0.32 {layer=7}
C {ipin.sym} 160 160 0 0 {name=p0 lab=vin_p}
C {ipin.sym} 160 200 0 0 {name=p1 lab=vin_n}
C {ipin.sym} 160 240 0 0 {name=p2 lab=rst_latch}
C {iopin.sym} 160 280 0 0 {name=p3 lab=vdd}
C {iopin.sym} 160 320 0 0 {name=p4 lab=vss}
C {opin.sym} 160 360 0 0 {name=p5 lab=out_p}
C {opin.sym} 160 400 0 0 {name=p6 lab=out_n}
C {opin.sym} 160 440 0 0 {name=p7 lab=comp_done}
T {Logic} 0 540 0 0 0.4 0.4 {layer=7}
L 4 0 580 1280 580 {}
C {sar_adc/blocks/comparator/strongarm_comp_core.sym} 320 780 0 0 {name=x_core}
C {lab_wire.sym} 160 740 0 0 {name=l1 lab=vin_p}
C {lab_wire.sym} 160 780 0 0 {name=l2 lab=vin_n}
C {lab_wire.sym} 160 820 0 0 {name=l3 lab=rst_latch}
C {lab_wire.sym} 480 720 2 0 {name=l4 lab=vdd}
C {lab_wire.sym} 480 760 2 0 {name=l5 lab=vss}
C {lab_wire.sym} 480 800 2 0 {name=l6 lab=raw_p}
C {lab_wire.sym} 480 840 2 0 {name=l7 lab=raw_n}
C {sar_adc/blocks/comparator/comp_inv_3v3.sym} 960 780 0 0 {name=x_inv_p}
C {lab_wire.sym} 800 780 0 0 {name=l8 lab=raw_p}
C {lab_wire.sym} 1120 740 2 0 {name=l9 lab=out_p}
C {lab_wire.sym} 1120 780 2 0 {name=l10 lab=vdd}
C {lab_wire.sym} 1120 820 2 0 {name=l11 lab=vss}
C {sar_adc/blocks/comparator/comp_inv_3v3.sym} 320 1080 0 0 {name=x_inv_n}
C {lab_wire.sym} 160 1080 0 0 {name=l12 lab=raw_n}
C {lab_wire.sym} 480 1040 2 0 {name=l13 lab=out_n}
C {lab_wire.sym} 480 1080 2 0 {name=l14 lab=vdd}
C {lab_wire.sym} 480 1120 2 0 {name=l15 lab=vss}
C {sar_adc/blocks/comparator/comp_xor_fast.sym} 960 1080 0 0 {name=x_done_xor}
C {lab_wire.sym} 800 1060 0 0 {name=l16 lab=out_p}
C {lab_wire.sym} 800 1100 0 0 {name=l17 lab=out_n}
C {lab_wire.sym} 1120 1040 2 0 {name=l18 lab=comp_done}
C {lab_wire.sym} 1120 1080 2 0 {name=l19 lab=vdd}
C {lab_wire.sym} 1120 1120 2 0 {name=l20 lab=vss}
L 4 0 1260 400 1260 {}
