v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
L 4 0 -30 600 -30 {}
T {dff_cell_set_mrst} 0 0 0 0 0.6 0.6 {}
T {GF180MCU D   /   6 ports   /   25 instances} 0 60 0 0 0.32 0.32 {layer=7}
C {iopin.sym} 160 160 0 0 {name=p0 lab=vdd}
C {iopin.sym} 160 200 0 0 {name=p1 lab=vss}
C {opin.sym} 160 240 0 0 {name=p2 lab=Q}
C {ipin.sym} 160 280 0 0 {name=p3 lab=D}
C {ipin.sym} 160 320 0 0 {name=p4 lab=clk}
C {ipin.sym} 160 360 0 0 {name=p5 lab=rst_n}
T {Logic} 0 460 0 0 0.4 0.4 {layer=7}
L 4 0 500 1280 500 {}
C {sar_adc/blocks/async_sar/async_inverter.sym} 320 680 0 0 {name=x_inv_d}
C {lab_wire.sym} 480 640 2 0 {name=l1 lab=vdd}
C {lab_wire.sym} 160 680 0 0 {name=l2 lab=D}
C {lab_wire.sym} 480 680 2 0 {name=l3 lab=D_b}
C {lab_wire.sym} 480 720 2 0 {name=l4 lab=vss}
C {sar_adc/blocks/async_sar/sar_inv_8_4_3f.sym} 960 680 0 0 {name=x_inv_q}
C {lab_wire.sym} 1120 640 2 0 {name=l5 lab=vdd}
C {lab_wire.sym} 800 680 0 0 {name=l6 lab=net1}
C {lab_wire.sym} 1120 680 2 0 {name=l7 lab=Q}
C {lab_wire.sym} 1120 720 2 0 {name=l8 lab=vss}
T {PMOS} 0 860 0 0 0.4 0.4 {layer=7}
L 4 0 900 1600 900 {}
C {sar_adc/devices/pfet_03v3.sym} 200 1080 0 0 {name=X_M_XM1 w=3u l=0.28u}
C {lab_wire.sym} 240 1120 2 0 {name=l9 lab=clk_n}
C {lab_wire.sym} 160 1080 0 0 {name=l10 lab=clk}
C {lab_wire.sym} 240 1040 2 0 {name=l11 lab=vdd}
C {lab_wire.sym} 240 1080 2 0 {name=l12 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 600 1080 0 0 {name=X_M_XM3 w=1u l=0.28u}
C {lab_wire.sym} 640 1120 2 0 {name=l13 lab=M}
C {lab_wire.sym} 560 1080 0 0 {name=l14 lab=clk_n}
C {lab_wire.sym} 640 1040 2 0 {name=l15 lab=D_int}
C {lab_wire.sym} 640 1080 2 0 {name=l16 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 1000 1080 0 0 {name=X_M_XM5 w=1u l=0.28u}
C {lab_wire.sym} 1040 1120 2 0 {name=l17 lab=M_bar}
C {lab_wire.sym} 960 1080 0 0 {name=l18 lab=M}
C {lab_wire.sym} 1040 1040 2 0 {name=l19 lab=vdd}
C {lab_wire.sym} 1040 1080 2 0 {name=l20 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 1400 1080 0 0 {name=X_M_XM7 w=0.42u l=2u}
C {lab_wire.sym} 1440 1120 2 0 {name=l21 lab=M}
C {lab_wire.sym} 1360 1080 0 0 {name=l22 lab=M_bar}
C {lab_wire.sym} 1440 1040 2 0 {name=l23 lab=vdd}
C {lab_wire.sym} 1440 1080 2 0 {name=l24 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 200 1360 0 0 {name=X_M_XM9 w=3u l=0.28u}
C {lab_wire.sym} 240 1400 2 0 {name=l25 lab=S}
C {lab_wire.sym} 160 1360 0 0 {name=l26 lab=clk}
C {lab_wire.sym} 240 1320 2 0 {name=l27 lab=M_bar}
C {lab_wire.sym} 240 1360 2 0 {name=l28 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 600 1360 0 0 {name=X_M_XM11_f0 w=2u l=0.28u}
C {lab_wire.sym} 640 1400 2 0 {name=l29 lab=Q_bar}
C {lab_wire.sym} 560 1360 0 0 {name=l30 lab=S}
C {lab_wire.sym} 640 1320 2 0 {name=l31 lab=vdd}
C {lab_wire.sym} 640 1360 2 0 {name=l32 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 1000 1360 0 0 {name=X_M_XM11_f1 w=2u l=0.28u}
C {lab_wire.sym} 1040 1400 2 0 {name=l33 lab=Q_bar}
C {lab_wire.sym} 960 1360 0 0 {name=l34 lab=S}
C {lab_wire.sym} 1040 1320 2 0 {name=l35 lab=vdd}
C {lab_wire.sym} 1040 1360 2 0 {name=l36 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 1400 1360 0 0 {name=X_M_XM12 w=1u l=0.28u}
C {lab_wire.sym} 1440 1400 2 0 {name=l37 lab=Q_bar}
C {lab_wire.sym} 1360 1360 0 0 {name=l38 lab=rst_n}
C {lab_wire.sym} 1440 1320 2 0 {name=l39 lab=vdd}
C {lab_wire.sym} 1440 1360 2 0 {name=l40 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 200 1640 0 0 {name=X_M_XM15_f0 w=2u l=0.28u}
C {lab_wire.sym} 240 1680 2 0 {name=l41 lab=net1}
C {lab_wire.sym} 160 1640 0 0 {name=l42 lab=Q_bar}
C {lab_wire.sym} 240 1600 2 0 {name=l43 lab=vdd}
C {lab_wire.sym} 240 1640 2 0 {name=l44 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 600 1640 0 0 {name=X_M_XM15_f1 w=2u l=0.28u}
C {lab_wire.sym} 640 1680 2 0 {name=l45 lab=net1}
C {lab_wire.sym} 560 1640 0 0 {name=l46 lab=Q_bar}
C {lab_wire.sym} 640 1600 2 0 {name=l47 lab=vdd}
C {lab_wire.sym} 640 1640 2 0 {name=l48 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 1000 1640 0 0 {name=X_M_XM17 w=0.42u l=2u}
C {lab_wire.sym} 1040 1680 2 0 {name=l49 lab=S}
C {lab_wire.sym} 960 1640 0 0 {name=l50 lab=Q_bar}
C {lab_wire.sym} 1040 1600 2 0 {name=l51 lab=vdd}
C {lab_wire.sym} 1040 1640 2 0 {name=l52 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 1400 1640 0 0 {name=X_M_XM19 w=1u l=0.28u}
C {lab_wire.sym} 1440 1680 2 0 {name=l53 lab=D_int}
C {lab_wire.sym} 1360 1640 0 0 {name=l54 lab=D_b}
C {lab_wire.sym} 1440 1600 2 0 {name=l55 lab=vdd}
C {lab_wire.sym} 1440 1640 2 0 {name=l56 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 200 1920 0 0 {name=X_M_XM_mrst w=1u l=0.28u}
C {lab_wire.sym} 240 1960 2 0 {name=l57 lab=M}
C {lab_wire.sym} 160 1920 0 0 {name=l58 lab=rst_n}
C {lab_wire.sym} 240 1880 2 0 {name=l59 lab=vdd}
C {lab_wire.sym} 240 1920 2 0 {name=l60 lab=vdd}
T {NMOS} 0 2100 0 0 0.4 0.4 {layer=7}
L 4 0 2140 1600 2140 {}
C {sar_adc/devices/nfet_03v3.sym} 200 2320 0 0 {name=X_M_XM2 w=1.5u l=0.28u}
C {lab_wire.sym} 240 2280 2 0 {name=l61 lab=clk_n}
C {lab_wire.sym} 160 2320 0 0 {name=l62 lab=clk}
C {lab_wire.sym} 240 2360 2 0 {name=l63 lab=vss}
C {lab_wire.sym} 240 2320 2 0 {name=l64 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 600 2320 0 0 {name=X_M_XM4 w=0.5u l=0.28u}
C {lab_wire.sym} 640 2280 2 0 {name=l65 lab=D_int}
C {lab_wire.sym} 560 2320 0 0 {name=l66 lab=clk}
C {lab_wire.sym} 640 2360 2 0 {name=l67 lab=M}
C {lab_wire.sym} 640 2320 2 0 {name=l68 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 1000 2320 0 0 {name=X_M_XM6 w=0.5u l=0.28u}
C {lab_wire.sym} 1040 2280 2 0 {name=l69 lab=M_bar}
C {lab_wire.sym} 960 2320 0 0 {name=l70 lab=M}
C {lab_wire.sym} 1040 2360 2 0 {name=l71 lab=vss}
C {lab_wire.sym} 1040 2320 2 0 {name=l72 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 1400 2320 0 0 {name=X_M_XM8 w=0.42u l=2.4u}
C {lab_wire.sym} 1440 2280 2 0 {name=l73 lab=M}
C {lab_wire.sym} 1360 2320 0 0 {name=l74 lab=M_bar}
C {lab_wire.sym} 1440 2360 2 0 {name=l75 lab=vss}
C {lab_wire.sym} 1440 2320 2 0 {name=l76 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 200 2600 0 0 {name=X_M_XM10 w=1.5u l=0.28u}
C {lab_wire.sym} 240 2560 2 0 {name=l77 lab=M_bar}
C {lab_wire.sym} 160 2600 0 0 {name=l78 lab=clk_n}
C {lab_wire.sym} 240 2640 2 0 {name=l79 lab=S}
C {lab_wire.sym} 240 2600 2 0 {name=l80 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 600 2600 0 0 {name=X_M_XM13 w=2u l=0.28u}
C {lab_wire.sym} 640 2560 2 0 {name=l81 lab=Q_bar}
C {lab_wire.sym} 560 2600 0 0 {name=l82 lab=S}
C {lab_wire.sym} 640 2640 2 0 {name=l83 lab=nmid}
C {lab_wire.sym} 640 2600 2 0 {name=l84 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 1000 2600 0 0 {name=X_M_XM14 w=0.5u l=0.28u}
C {lab_wire.sym} 1040 2560 2 0 {name=l85 lab=nmid}
C {lab_wire.sym} 960 2600 0 0 {name=l86 lab=rst_n}
C {lab_wire.sym} 1040 2640 2 0 {name=l87 lab=vss}
C {lab_wire.sym} 1040 2600 2 0 {name=l88 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 1400 2600 0 0 {name=X_M_XM16 w=2u l=0.28u}
C {lab_wire.sym} 1440 2560 2 0 {name=l89 lab=net1}
C {lab_wire.sym} 1360 2600 0 0 {name=l90 lab=Q_bar}
C {lab_wire.sym} 1440 2640 2 0 {name=l91 lab=vss}
C {lab_wire.sym} 1440 2600 2 0 {name=l92 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 200 2880 0 0 {name=X_M_XM18 w=0.42u l=2.4u}
C {lab_wire.sym} 240 2840 2 0 {name=l93 lab=S}
C {lab_wire.sym} 160 2880 0 0 {name=l94 lab=Q_bar}
C {lab_wire.sym} 240 2920 2 0 {name=l95 lab=vss}
C {lab_wire.sym} 240 2880 2 0 {name=l96 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 600 2880 0 0 {name=X_M_XM20 w=0.5u l=0.28u}
C {lab_wire.sym} 640 2840 2 0 {name=l97 lab=D_int}
C {lab_wire.sym} 560 2880 0 0 {name=l98 lab=D_b}
C {lab_wire.sym} 640 2920 2 0 {name=l99 lab=vss}
C {lab_wire.sym} 640 2880 2 0 {name=l100 lab=vss}
L 4 0 3060 400 3060 {}
