v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
L 4 0 -30 600 -30 {}
T {shift_reg_8bit} 0 0 0 0 0.6 0.6 {}
T {GF180MCU D   /   14 ports   /   9 instances} 0 60 0 0 0.32 0.32 {layer=7}
C {iopin.sym} 160 160 0 0 {name=p0 lab=vdd}
C {iopin.sym} 160 200 0 0 {name=p1 lab=vss}
C {opin.sym} 160 240 0 0 {name=p2 lab=Q0}
C {opin.sym} 160 280 0 0 {name=p3 lab=Q1}
C {opin.sym} 160 320 0 0 {name=p4 lab=Q2}
C {opin.sym} 160 360 0 0 {name=p5 lab=Q3}
C {opin.sym} 160 400 0 0 {name=p6 lab=Q4}
C {opin.sym} 160 440 0 0 {name=p7 lab=Q5}
C {opin.sym} 160 480 0 0 {name=p8 lab=Q6}
C {opin.sym} 160 520 0 0 {name=p9 lab=Q7}
C {opin.sym} 480 160 0 0 {name=p10 lab=done}
C {ipin.sym} 480 200 0 0 {name=p11 lab=serial_in}
C {ipin.sym} 480 240 0 0 {name=p12 lab=clk}
C {ipin.sym} 480 280 0 0 {name=p13 lab=rst_n}
T {Logic} 0 620 0 0 0.4 0.4 {layer=7}
L 4 0 660 1920 660 {}
C {sar_adc/blocks/async_sar/dff_cell_set_mrst.sym} 320 840 0 0 {name=x1}
C {lab_wire.sym} 480 800 2 0 {name=l1 lab=vdd}
C {lab_wire.sym} 480 840 2 0 {name=l2 lab=vss}
C {lab_wire.sym} 480 880 2 0 {name=l3 lab=Q0}
C {lab_wire.sym} 160 800 0 0 {name=l4 lab=serial_in}
C {lab_wire.sym} 160 840 0 0 {name=l5 lab=clk}
C {lab_wire.sym} 160 880 0 0 {name=l6 lab=rst_n}
C {sar_adc/blocks/async_sar/dff_cell_mrst.sym} 960 840 0 0 {name=x2}
C {lab_wire.sym} 800 800 0 0 {name=l7 lab=Q0}
C {lab_wire.sym} 800 840 0 0 {name=l8 lab=clk}
C {lab_wire.sym} 1120 800 2 0 {name=l9 lab=vdd}
C {lab_wire.sym} 1120 840 2 0 {name=l10 lab=vss}
C {lab_wire.sym} 800 880 0 0 {name=l11 lab=rst_n}
C {lab_wire.sym} 1120 880 2 0 {name=l12 lab=Q1}
C {sar_adc/blocks/async_sar/dff_cell_mrst.sym} 1600 840 0 0 {name=x3}
C {lab_wire.sym} 1440 800 0 0 {name=l13 lab=Q1}
C {lab_wire.sym} 1440 840 0 0 {name=l14 lab=clk}
C {lab_wire.sym} 1760 800 2 0 {name=l15 lab=vdd}
C {lab_wire.sym} 1760 840 2 0 {name=l16 lab=vss}
C {lab_wire.sym} 1440 880 0 0 {name=l17 lab=rst_n}
C {lab_wire.sym} 1760 880 2 0 {name=l18 lab=Q2}
C {sar_adc/blocks/async_sar/dff_cell_mrst.sym} 320 1120 0 0 {name=x4}
C {lab_wire.sym} 160 1080 0 0 {name=l19 lab=Q2}
C {lab_wire.sym} 160 1120 0 0 {name=l20 lab=clk}
C {lab_wire.sym} 480 1080 2 0 {name=l21 lab=vdd}
C {lab_wire.sym} 480 1120 2 0 {name=l22 lab=vss}
C {lab_wire.sym} 160 1160 0 0 {name=l23 lab=rst_n}
C {lab_wire.sym} 480 1160 2 0 {name=l24 lab=Q3}
C {sar_adc/blocks/async_sar/dff_cell_mrst.sym} 960 1120 0 0 {name=x5}
C {lab_wire.sym} 800 1080 0 0 {name=l25 lab=Q3}
C {lab_wire.sym} 800 1120 0 0 {name=l26 lab=clk}
C {lab_wire.sym} 1120 1080 2 0 {name=l27 lab=vdd}
C {lab_wire.sym} 1120 1120 2 0 {name=l28 lab=vss}
C {lab_wire.sym} 800 1160 0 0 {name=l29 lab=rst_n}
C {lab_wire.sym} 1120 1160 2 0 {name=l30 lab=Q4}
C {sar_adc/blocks/async_sar/dff_cell_mrst.sym} 1600 1120 0 0 {name=x6}
C {lab_wire.sym} 1440 1080 0 0 {name=l31 lab=Q4}
C {lab_wire.sym} 1440 1120 0 0 {name=l32 lab=clk}
C {lab_wire.sym} 1760 1080 2 0 {name=l33 lab=vdd}
C {lab_wire.sym} 1760 1120 2 0 {name=l34 lab=vss}
C {lab_wire.sym} 1440 1160 0 0 {name=l35 lab=rst_n}
C {lab_wire.sym} 1760 1160 2 0 {name=l36 lab=Q5}
C {sar_adc/blocks/async_sar/dff_cell_mrst.sym} 320 1400 0 0 {name=x7}
C {lab_wire.sym} 160 1360 0 0 {name=l37 lab=Q5}
C {lab_wire.sym} 160 1400 0 0 {name=l38 lab=clk}
C {lab_wire.sym} 480 1360 2 0 {name=l39 lab=vdd}
C {lab_wire.sym} 480 1400 2 0 {name=l40 lab=vss}
C {lab_wire.sym} 160 1440 0 0 {name=l41 lab=rst_n}
C {lab_wire.sym} 480 1440 2 0 {name=l42 lab=Q6}
C {sar_adc/blocks/async_sar/dff_cell_mrst.sym} 960 1400 0 0 {name=x8}
C {lab_wire.sym} 800 1360 0 0 {name=l43 lab=Q6}
C {lab_wire.sym} 800 1400 0 0 {name=l44 lab=clk}
C {lab_wire.sym} 1120 1360 2 0 {name=l45 lab=vdd}
C {lab_wire.sym} 1120 1400 2 0 {name=l46 lab=vss}
C {lab_wire.sym} 800 1440 0 0 {name=l47 lab=rst_n}
C {lab_wire.sym} 1120 1440 2 0 {name=l48 lab=Q7}
C {sar_adc/blocks/async_sar/dff_cell_mrst.sym} 1600 1400 0 0 {name=x9}
C {lab_wire.sym} 1440 1360 0 0 {name=l49 lab=Q7}
C {lab_wire.sym} 1440 1400 0 0 {name=l50 lab=clk}
C {lab_wire.sym} 1760 1360 2 0 {name=l51 lab=vdd}
C {lab_wire.sym} 1760 1400 2 0 {name=l52 lab=vss}
C {lab_wire.sym} 1440 1440 0 0 {name=l53 lab=rst_n}
C {lab_wire.sym} 1760 1440 2 0 {name=l54 lab=done}
L 4 0 1580 400 1580 {}
