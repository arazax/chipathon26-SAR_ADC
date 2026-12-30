v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
L 4 0 -30 600 -30 {}
T {bit_reg} 0 0 0 0 0.6 0.6 {}
T {GF180MCU D   /   6 ports   /   5 instances} 0 60 0 0 0.32 0.32 {layer=7}
C {iopin.sym} 160 160 0 0 {name=p0 lab=vdd}
C {iopin.sym} 160 200 0 0 {name=p1 lab=vss}
C {opin.sym} 160 240 0 0 {name=p2 lab=bit_out}
C {ipin.sym} 160 280 0 0 {name=p3 lab=comp_out}
C {ipin.sym} 160 320 0 0 {name=p4 lab=en}
C {ipin.sym} 160 360 0 0 {name=p5 lab=rst_n}
T {Logic} 0 460 0 0 0.4 0.4 {layer=7}
L 4 0 500 1920 500 {}
C {sar_adc/blocks/async_sar/async_nand2.sym} 320 680 0 0 {name=x_nand_set}
C {lab_wire.sym} 480 640 2 0 {name=l1 lab=vdd}
C {lab_wire.sym} 480 680 2 0 {name=l2 lab=vss}
C {lab_wire.sym} 160 660 0 0 {name=l3 lab=comp_out}
C {lab_wire.sym} 480 720 2 0 {name=l4 lab=set_n}
C {lab_wire.sym} 160 700 0 0 {name=l5 lab=en}
C {sar_adc/blocks/async_sar/async_inverter.sym} 960 680 0 0 {name=x_inv_set}
C {lab_wire.sym} 1120 640 2 0 {name=l6 lab=vdd}
C {lab_wire.sym} 800 680 0 0 {name=l7 lab=set_n}
C {lab_wire.sym} 1120 680 2 0 {name=l8 lab=set}
C {lab_wire.sym} 1120 720 2 0 {name=l9 lab=vss}
C {sar_adc/blocks/async_sar/async_inverter.sym} 1600 680 0 0 {name=x_inv_rst}
C {lab_wire.sym} 1760 640 2 0 {name=l10 lab=vdd}
C {lab_wire.sym} 1440 680 0 0 {name=l11 lab=rst_n}
C {lab_wire.sym} 1760 680 2 0 {name=l12 lab=rst}
C {lab_wire.sym} 1760 720 2 0 {name=l13 lab=vss}
C {sar_adc/blocks/async_sar/async_nor2.sym} 320 960 0 0 {name=x_nor_q}
C {lab_wire.sym} 160 940 0 0 {name=l14 lab=rst}
C {lab_wire.sym} 160 980 0 0 {name=l15 lab=bit_out_bar}
C {lab_wire.sym} 480 920 2 0 {name=l16 lab=bit_out}
C {lab_wire.sym} 480 960 2 0 {name=l17 lab=vdd}
C {lab_wire.sym} 480 1000 2 0 {name=l18 lab=vss}
C {sar_adc/blocks/async_sar/async_nor2.sym} 960 960 0 0 {name=x_nor_qb}
C {lab_wire.sym} 800 940 0 0 {name=l19 lab=set}
C {lab_wire.sym} 800 980 0 0 {name=l20 lab=bit_out}
C {lab_wire.sym} 1120 920 2 0 {name=l21 lab=bit_out_bar}
C {lab_wire.sym} 1120 960 2 0 {name=l22 lab=vdd}
C {lab_wire.sym} 1120 1000 2 0 {name=l23 lab=vss}
L 4 0 1140 400 1140 {}
