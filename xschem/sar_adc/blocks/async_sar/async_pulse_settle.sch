v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
L 4 0 -30 600 -30 {}
T {async_pulse_settle} 0 0 0 0 0.6 0.6 {}
T {GF180MCU D   /   6 ports   /   11 instances} 0 60 0 0 0.32 0.32 {layer=7}
C {iopin.sym} 160 160 0 0 {name=p0 lab=vdd}
C {iopin.sym} 160 200 0 0 {name=p1 lab=vss}
C {ipin.sym} 160 240 0 0 {name=p2 lab=in}
C {ipin.sym} 160 280 0 0 {name=p3 lab=start}
C {opin.sym} 160 320 0 0 {name=p4 lab=out}
C {opin.sym} 160 360 0 0 {name=p5 lab=out_b}
T {Logic} 0 460 0 0 0.4 0.4 {layer=7}
L 4 0 500 2560 500 {}
C {sar_adc/blocks/async_sar/sar_nor2_2_1p2.sym} 320 680 0 0 {name=x_sr_qb}
C {lab_wire.sym} 160 660 0 0 {name=l1 lab=in}
C {lab_wire.sym} 160 700 0 0 {name=l2 lab=out}
C {lab_wire.sym} 480 640 2 0 {name=l3 lab=out_b}
C {lab_wire.sym} 480 680 2 0 {name=l4 lab=vdd}
C {lab_wire.sym} 480 720 2 0 {name=l5 lab=vss}
C {sar_adc/blocks/async_sar/sar_nor3_6_1p2.sym} 960 680 0 0 {name=x_sr_q}
C {lab_wire.sym} 800 640 0 0 {name=l6 lab=t_done}
C {lab_wire.sym} 800 680 0 0 {name=l7 lab=start}
C {lab_wire.sym} 800 720 0 0 {name=l8 lab=out_b}
C {lab_wire.sym} 1120 640 2 0 {name=l9 lab=out}
C {lab_wire.sym} 1120 680 2 0 {name=l10 lab=vdd}
C {lab_wire.sym} 1120 720 2 0 {name=l11 lab=vss}
C {sar_adc/blocks/async_sar/sar_nor3_rstn.sym} 1600 680 0 0 {name=x_rst_n}
C {lab_wire.sym} 1440 640 0 0 {name=l12 lab=in}
C {lab_wire.sym} 1440 680 0 0 {name=l13 lab=start}
C {lab_wire.sym} 1440 720 0 0 {name=l14 lab=out_b}
C {lab_wire.sym} 1760 640 2 0 {name=l15 lab=rst_cb}
C {lab_wire.sym} 1760 680 2 0 {name=l16 lab=vdd}
C {lab_wire.sym} 1760 720 2 0 {name=l17 lab=vss}
C {sar_adc/blocks/async_sar/sar_inv_8x.sym} 2240 680 0 0 {name=x_rst_i}
C {lab_wire.sym} 2400 640 2 0 {name=l18 lab=vdd}
C {lab_wire.sym} 2080 680 0 0 {name=l19 lab=rst_cb}
C {lab_wire.sym} 2400 680 2 0 {name=l20 lab=rst_c}
C {lab_wire.sym} 2400 720 2 0 {name=l21 lab=vss}
C {sar_adc/blocks/async_sar/dly_nor.sym} 320 960 0 0 {name=x_n1}
C {lab_wire.sym} 160 940 0 0 {name=l22 lab=rst_c}
C {lab_wire.sym} 160 980 0 0 {name=l23 lab=vss}
C {lab_wire.sym} 480 920 2 0 {name=l24 lab=n1}
C {lab_wire.sym} 480 960 2 0 {name=l25 lab=vdd}
C {lab_wire.sym} 480 1000 2 0 {name=l26 lab=vss}
C {sar_adc/blocks/async_sar/dly_inv.sym} 960 960 0 0 {name=x_i1}
C {lab_wire.sym} 1120 920 2 0 {name=l27 lab=vdd}
C {lab_wire.sym} 800 960 0 0 {name=l28 lab=n1}
C {lab_wire.sym} 1120 960 2 0 {name=l29 lab=i1}
C {lab_wire.sym} 1120 1000 2 0 {name=l30 lab=vss}
C {sar_adc/blocks/async_sar/dly_nor.sym} 1600 960 0 0 {name=x_n2}
C {lab_wire.sym} 1440 940 0 0 {name=l31 lab=rst_c}
C {lab_wire.sym} 1440 980 0 0 {name=l32 lab=i1}
C {lab_wire.sym} 1760 920 2 0 {name=l33 lab=n2}
C {lab_wire.sym} 1760 960 2 0 {name=l34 lab=vdd}
C {lab_wire.sym} 1760 1000 2 0 {name=l35 lab=vss}
C {sar_adc/blocks/async_sar/dly_inv.sym} 2240 960 0 0 {name=x_i2}
C {lab_wire.sym} 2400 920 2 0 {name=l36 lab=vdd}
C {lab_wire.sym} 2080 960 0 0 {name=l37 lab=n2}
C {lab_wire.sym} 2400 960 2 0 {name=l38 lab=i2}
C {lab_wire.sym} 2400 1000 2 0 {name=l39 lab=vss}
C {sar_adc/blocks/async_sar/dly_nor.sym} 320 1240 0 0 {name=x_n3}
C {lab_wire.sym} 160 1220 0 0 {name=l40 lab=rst_c}
C {lab_wire.sym} 160 1260 0 0 {name=l41 lab=i2}
C {lab_wire.sym} 480 1200 2 0 {name=l42 lab=n3}
C {lab_wire.sym} 480 1240 2 0 {name=l43 lab=vdd}
C {lab_wire.sym} 480 1280 2 0 {name=l44 lab=vss}
C {sar_adc/blocks/async_sar/dly_inv.sym} 960 1240 0 0 {name=x_i3}
C {lab_wire.sym} 1120 1200 2 0 {name=l45 lab=vdd}
C {lab_wire.sym} 800 1240 0 0 {name=l46 lab=n3}
C {lab_wire.sym} 1120 1240 2 0 {name=l47 lab=i3}
C {lab_wire.sym} 1120 1280 2 0 {name=l48 lab=vss}
C {sar_adc/blocks/async_sar/dly_nor.sym} 1600 1240 0 0 {name=x_n4}
C {lab_wire.sym} 1440 1220 0 0 {name=l49 lab=rst_c}
C {lab_wire.sym} 1440 1260 0 0 {name=l50 lab=i3}
C {lab_wire.sym} 1760 1200 2 0 {name=l51 lab=t_done}
C {lab_wire.sym} 1760 1240 2 0 {name=l52 lab=vdd}
C {lab_wire.sym} 1760 1280 2 0 {name=l53 lab=vss}
L 4 0 1420 400 1420 {}
