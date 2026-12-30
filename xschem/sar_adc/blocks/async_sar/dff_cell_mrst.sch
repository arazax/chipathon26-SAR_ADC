v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
L 4 0 -30 600 -30 {}
T {dff_cell_mrst} 0 0 0 0 0.6 0.6 {}
T {GF180MCU D   /   6 ports   /   25 instances} 0 60 0 0 0.32 0.32 {layer=7}
C {ipin.sym} 160 160 0 0 {name=p0 lab=D}
C {ipin.sym} 160 200 0 0 {name=p1 lab=clk}
C {iopin.sym} 160 240 0 0 {name=p2 lab=vdd}
C {iopin.sym} 160 280 0 0 {name=p3 lab=vss}
C {ipin.sym} 160 320 0 0 {name=p4 lab=rst_n}
C {opin.sym} 160 360 0 0 {name=p5 lab=Q}
T {PMOS} 0 460 0 0 0.4 0.4 {layer=7}
L 4 0 500 1600 500 {}
C {sar_adc/devices/pfet_03v3.sym} 200 680 0 0 {name=X_M_XM1 w=3u l=0.28u}
C {lab_wire.sym} 240 720 2 0 {name=l1 lab=clk_n}
C {lab_wire.sym} 160 680 0 0 {name=l2 lab=clk}
C {lab_wire.sym} 240 640 2 0 {name=l3 lab=vdd}
C {lab_wire.sym} 240 680 2 0 {name=l4 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 600 680 0 0 {name=X_M_XM3 w=1u l=0.28u}
C {lab_wire.sym} 640 720 2 0 {name=l5 lab=M}
C {lab_wire.sym} 560 680 0 0 {name=l6 lab=clk_n}
C {lab_wire.sym} 640 640 2 0 {name=l7 lab=D_int}
C {lab_wire.sym} 640 680 2 0 {name=l8 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 1000 680 0 0 {name=X_M_XM5 w=1u l=0.28u}
C {lab_wire.sym} 1040 720 2 0 {name=l9 lab=M_bar}
C {lab_wire.sym} 960 680 0 0 {name=l10 lab=M}
C {lab_wire.sym} 1040 640 2 0 {name=l11 lab=vdd}
C {lab_wire.sym} 1040 680 2 0 {name=l12 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 1400 680 0 0 {name=X_M_XM7 w=0.42u l=2u}
C {lab_wire.sym} 1440 720 2 0 {name=l13 lab=M}
C {lab_wire.sym} 1360 680 0 0 {name=l14 lab=M_bar}
C {lab_wire.sym} 1440 640 2 0 {name=l15 lab=vdd}
C {lab_wire.sym} 1440 680 2 0 {name=l16 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 200 960 0 0 {name=X_M_XM9 w=3u l=0.28u}
C {lab_wire.sym} 240 1000 2 0 {name=l17 lab=S}
C {lab_wire.sym} 160 960 0 0 {name=l18 lab=clk}
C {lab_wire.sym} 240 920 2 0 {name=l19 lab=M_bar}
C {lab_wire.sym} 240 960 2 0 {name=l20 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 600 960 0 0 {name=X_M_XM11_f0 w=2u l=0.28u}
C {lab_wire.sym} 640 1000 2 0 {name=l21 lab=Q_bar}
C {lab_wire.sym} 560 960 0 0 {name=l22 lab=S}
C {lab_wire.sym} 640 920 2 0 {name=l23 lab=vdd}
C {lab_wire.sym} 640 960 2 0 {name=l24 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 1000 960 0 0 {name=X_M_XM11_f1 w=2u l=0.28u}
C {lab_wire.sym} 1040 1000 2 0 {name=l25 lab=Q_bar}
C {lab_wire.sym} 960 960 0 0 {name=l26 lab=S}
C {lab_wire.sym} 1040 920 2 0 {name=l27 lab=vdd}
C {lab_wire.sym} 1040 960 2 0 {name=l28 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 1400 960 0 0 {name=X_M_XM12 w=1u l=0.28u}
C {lab_wire.sym} 1440 1000 2 0 {name=l29 lab=Q_bar}
C {lab_wire.sym} 1360 960 0 0 {name=l30 lab=rst_n}
C {lab_wire.sym} 1440 920 2 0 {name=l31 lab=vdd}
C {lab_wire.sym} 1440 960 2 0 {name=l32 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 200 1240 0 0 {name=X_M_XM15_f0 w=2.665u l=0.28u}
C {lab_wire.sym} 240 1280 2 0 {name=l33 lab=Q}
C {lab_wire.sym} 160 1240 0 0 {name=l34 lab=Q_bar}
C {lab_wire.sym} 240 1200 2 0 {name=l35 lab=vdd}
C {lab_wire.sym} 240 1240 2 0 {name=l36 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 600 1240 0 0 {name=X_M_XM15_f1 w=2.665u l=0.28u}
C {lab_wire.sym} 640 1280 2 0 {name=l37 lab=Q}
C {lab_wire.sym} 560 1240 0 0 {name=l38 lab=Q_bar}
C {lab_wire.sym} 640 1200 2 0 {name=l39 lab=vdd}
C {lab_wire.sym} 640 1240 2 0 {name=l40 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 1000 1240 0 0 {name=X_M_XM15_f2 w=2.665u l=0.28u}
C {lab_wire.sym} 1040 1280 2 0 {name=l41 lab=Q}
C {lab_wire.sym} 960 1240 0 0 {name=l42 lab=Q_bar}
C {lab_wire.sym} 1040 1200 2 0 {name=l43 lab=vdd}
C {lab_wire.sym} 1040 1240 2 0 {name=l44 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 1400 1240 0 0 {name=X_M_XM17 w=0.42u l=2u}
C {lab_wire.sym} 1440 1280 2 0 {name=l45 lab=S}
C {lab_wire.sym} 1360 1240 0 0 {name=l46 lab=Q_bar}
C {lab_wire.sym} 1440 1200 2 0 {name=l47 lab=vdd}
C {lab_wire.sym} 1440 1240 2 0 {name=l48 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 200 1520 0 0 {name=X_M_XM19 w=1u l=0.28u}
C {lab_wire.sym} 240 1560 2 0 {name=l49 lab=D_int}
C {lab_wire.sym} 160 1520 0 0 {name=l50 lab=D}
C {lab_wire.sym} 240 1480 2 0 {name=l51 lab=vdd}
C {lab_wire.sym} 240 1520 2 0 {name=l52 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 600 1520 0 0 {name=X_M_XM_mrst w=1u l=0.28u}
C {lab_wire.sym} 640 1560 2 0 {name=l53 lab=M}
C {lab_wire.sym} 560 1520 0 0 {name=l54 lab=rst_n}
C {lab_wire.sym} 640 1480 2 0 {name=l55 lab=vdd}
C {lab_wire.sym} 640 1520 2 0 {name=l56 lab=vdd}
T {NMOS} 0 1700 0 0 0.4 0.4 {layer=7}
L 4 0 1740 1600 1740 {}
C {sar_adc/devices/nfet_03v3.sym} 200 1920 0 0 {name=X_M_XM2 w=1.5u l=0.28u}
C {lab_wire.sym} 240 1880 2 0 {name=l57 lab=clk_n}
C {lab_wire.sym} 160 1920 0 0 {name=l58 lab=clk}
C {lab_wire.sym} 240 1960 2 0 {name=l59 lab=vss}
C {lab_wire.sym} 240 1920 2 0 {name=l60 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 600 1920 0 0 {name=X_M_XM4 w=0.5u l=0.28u}
C {lab_wire.sym} 640 1880 2 0 {name=l61 lab=D_int}
C {lab_wire.sym} 560 1920 0 0 {name=l62 lab=clk}
C {lab_wire.sym} 640 1960 2 0 {name=l63 lab=M}
C {lab_wire.sym} 640 1920 2 0 {name=l64 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 1000 1920 0 0 {name=X_M_XM6 w=0.5u l=0.28u}
C {lab_wire.sym} 1040 1880 2 0 {name=l65 lab=M_bar}
C {lab_wire.sym} 960 1920 0 0 {name=l66 lab=M}
C {lab_wire.sym} 1040 1960 2 0 {name=l67 lab=vss}
C {lab_wire.sym} 1040 1920 2 0 {name=l68 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 1400 1920 0 0 {name=X_M_XM8 w=0.42u l=2.4u}
C {lab_wire.sym} 1440 1880 2 0 {name=l69 lab=M}
C {lab_wire.sym} 1360 1920 0 0 {name=l70 lab=M_bar}
C {lab_wire.sym} 1440 1960 2 0 {name=l71 lab=vss}
C {lab_wire.sym} 1440 1920 2 0 {name=l72 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 200 2200 0 0 {name=X_M_XM10 w=1.5u l=0.28u}
C {lab_wire.sym} 240 2160 2 0 {name=l73 lab=M_bar}
C {lab_wire.sym} 160 2200 0 0 {name=l74 lab=clk_n}
C {lab_wire.sym} 240 2240 2 0 {name=l75 lab=S}
C {lab_wire.sym} 240 2200 2 0 {name=l76 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 600 2200 0 0 {name=X_M_XM13 w=2u l=0.28u}
C {lab_wire.sym} 640 2160 2 0 {name=l77 lab=Q_bar}
C {lab_wire.sym} 560 2200 0 0 {name=l78 lab=S}
C {lab_wire.sym} 640 2240 2 0 {name=l79 lab=nmid}
C {lab_wire.sym} 640 2200 2 0 {name=l80 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 1000 2200 0 0 {name=X_M_XM14 w=2u l=0.28u}
C {lab_wire.sym} 1040 2160 2 0 {name=l81 lab=nmid}
C {lab_wire.sym} 960 2200 0 0 {name=l82 lab=rst_n}
C {lab_wire.sym} 1040 2240 2 0 {name=l83 lab=vss}
C {lab_wire.sym} 1040 2200 2 0 {name=l84 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 1400 2200 0 0 {name=X_M_XM16_f0 w=2u l=0.28u}
C {lab_wire.sym} 1440 2160 2 0 {name=l85 lab=Q}
C {lab_wire.sym} 1360 2200 0 0 {name=l86 lab=Q_bar}
C {lab_wire.sym} 1440 2240 2 0 {name=l87 lab=vss}
C {lab_wire.sym} 1440 2200 2 0 {name=l88 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 200 2480 0 0 {name=X_M_XM16_f1 w=2u l=0.28u}
C {lab_wire.sym} 240 2440 2 0 {name=l89 lab=Q}
C {lab_wire.sym} 160 2480 0 0 {name=l90 lab=Q_bar}
C {lab_wire.sym} 240 2520 2 0 {name=l91 lab=vss}
C {lab_wire.sym} 240 2480 2 0 {name=l92 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 600 2480 0 0 {name=X_M_XM18 w=0.42u l=2.4u}
C {lab_wire.sym} 640 2440 2 0 {name=l93 lab=S}
C {lab_wire.sym} 560 2480 0 0 {name=l94 lab=Q_bar}
C {lab_wire.sym} 640 2520 2 0 {name=l95 lab=vss}
C {lab_wire.sym} 640 2480 2 0 {name=l96 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 1000 2480 0 0 {name=X_M_XM20 w=0.5u l=0.28u}
C {lab_wire.sym} 1040 2440 2 0 {name=l97 lab=D_int}
C {lab_wire.sym} 960 2480 0 0 {name=l98 lab=D}
C {lab_wire.sym} 1040 2520 2 0 {name=l99 lab=vss}
C {lab_wire.sym} 1040 2480 2 0 {name=l100 lab=vss}
L 4 0 2660 400 2660 {}
