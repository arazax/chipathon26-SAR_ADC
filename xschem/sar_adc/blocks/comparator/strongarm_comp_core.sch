v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
L 4 0 -30 600 -30 {}
T {strongarm_comp_core} 0 0 0 0 0.6 0.6 {}
T {GF180MCU D   /   7 ports   /   35 instances} 0 60 0 0 0.32 0.32 {layer=7}
C {ipin.sym} 160 160 0 0 {name=p0 lab=vin_p}
C {ipin.sym} 160 200 0 0 {name=p1 lab=vin_n}
C {ipin.sym} 160 240 0 0 {name=p2 lab=rst_latch}
C {iopin.sym} 160 280 0 0 {name=p3 lab=vdd}
C {iopin.sym} 160 320 0 0 {name=p4 lab=vss}
C {opin.sym} 160 360 0 0 {name=p5 lab=out_p}
C {opin.sym} 160 400 0 0 {name=p6 lab=out_n}
T {PMOS} 0 500 0 0 0.4 0.4 {layer=7}
L 4 0 540 2000 540 {}
C {sar_adc/devices/pfet_03v3.sym} 200 720 0 0 {name=X_M_XMclk_p w=2u l=0.28u}
C {lab_wire.sym} 240 760 2 0 {name=l1 lab=rst_b}
C {lab_wire.sym} 160 720 0 0 {name=l2 lab=rst_latch}
C {lab_wire.sym} 240 680 2 0 {name=l3 lab=vdd}
C {lab_wire.sym} 240 720 2 0 {name=l4 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 600 720 0 0 {name=X_M_XM5_f0 w=3u l=0.4u}
C {lab_wire.sym} 640 760 2 0 {name=l5 lab=out_p}
C {lab_wire.sym} 560 720 0 0 {name=l6 lab=out_n}
C {lab_wire.sym} 640 680 2 0 {name=l7 lab=vdd}
C {lab_wire.sym} 640 720 2 0 {name=l8 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 1000 720 0 0 {name=X_M_XM5_f1 w=3u l=0.4u}
C {lab_wire.sym} 1040 760 2 0 {name=l9 lab=out_p}
C {lab_wire.sym} 960 720 0 0 {name=l10 lab=out_n}
C {lab_wire.sym} 1040 680 2 0 {name=l11 lab=vdd}
C {lab_wire.sym} 1040 720 2 0 {name=l12 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 1400 720 0 0 {name=X_M_XM6_f0 w=3u l=0.4u}
C {lab_wire.sym} 1440 760 2 0 {name=l13 lab=out_n}
C {lab_wire.sym} 1360 720 0 0 {name=l14 lab=out_p}
C {lab_wire.sym} 1440 680 2 0 {name=l15 lab=vdd}
C {lab_wire.sym} 1440 720 2 0 {name=l16 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 1800 720 0 0 {name=X_M_XM6_f1 w=3u l=0.4u}
C {lab_wire.sym} 1840 760 2 0 {name=l17 lab=out_n}
C {lab_wire.sym} 1760 720 0 0 {name=l18 lab=out_p}
C {lab_wire.sym} 1840 680 2 0 {name=l19 lab=vdd}
C {lab_wire.sym} 1840 720 2 0 {name=l20 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 200 1000 0 0 {name=X_M_XM7 w=2u l=0.28u}
C {lab_wire.sym} 240 1040 2 0 {name=l21 lab=out_p}
C {lab_wire.sym} 160 1000 0 0 {name=l22 lab=rst_latch}
C {lab_wire.sym} 240 960 2 0 {name=l23 lab=vdd}
C {lab_wire.sym} 240 1000 2 0 {name=l24 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 600 1000 0 0 {name=X_M_XM8 w=2u l=0.28u}
C {lab_wire.sym} 640 1040 2 0 {name=l25 lab=out_n}
C {lab_wire.sym} 560 1000 0 0 {name=l26 lab=rst_latch}
C {lab_wire.sym} 640 960 2 0 {name=l27 lab=vdd}
C {lab_wire.sym} 640 1000 2 0 {name=l28 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 1000 1000 0 0 {name=X_M_XM9 w=2u l=0.28u}
C {lab_wire.sym} 1040 1040 2 0 {name=l29 lab=fn_p}
C {lab_wire.sym} 960 1000 0 0 {name=l30 lab=rst_latch}
C {lab_wire.sym} 1040 960 2 0 {name=l31 lab=vdd}
C {lab_wire.sym} 1040 1000 2 0 {name=l32 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 1400 1000 0 0 {name=X_M_XM10 w=2u l=0.28u}
C {lab_wire.sym} 1440 1040 2 0 {name=l33 lab=fn_n}
C {lab_wire.sym} 1360 1000 0 0 {name=l34 lab=rst_latch}
C {lab_wire.sym} 1440 960 2 0 {name=l35 lab=vdd}
C {lab_wire.sym} 1440 1000 2 0 {name=l36 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 1800 1000 0 0 {name=X_M_XMtail_p_f0 w=2.5u l=0.28u}
C {lab_wire.sym} 1840 1040 2 0 {name=l37 lab=net_tail_p}
C {lab_wire.sym} 1760 1000 0 0 {name=l38 lab=rst_b}
C {lab_wire.sym} 1840 960 2 0 {name=l39 lab=vdd}
C {lab_wire.sym} 1840 1000 2 0 {name=l40 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 200 1280 0 0 {name=X_M_XMtail_p_f1 w=2.5u l=0.28u}
C {lab_wire.sym} 240 1320 2 0 {name=l41 lab=net_tail_p}
C {lab_wire.sym} 160 1280 0 0 {name=l42 lab=rst_b}
C {lab_wire.sym} 240 1240 2 0 {name=l43 lab=vdd}
C {lab_wire.sym} 240 1280 2 0 {name=l44 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 600 1280 0 0 {name=X_M_XM1_p_f0 w=1.865u l=0.4u}
C {lab_wire.sym} 640 1320 2 0 {name=l45 lab=mp_p}
C {lab_wire.sym} 560 1280 0 0 {name=l46 lab=vin_p}
C {lab_wire.sym} 640 1240 2 0 {name=l47 lab=net_tail_p}
C {lab_wire.sym} 640 1280 2 0 {name=l48 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 1000 1280 0 0 {name=X_M_XM1_p_f1 w=1.865u l=0.4u}
C {lab_wire.sym} 1040 1320 2 0 {name=l49 lab=mp_p}
C {lab_wire.sym} 960 1280 0 0 {name=l50 lab=vin_p}
C {lab_wire.sym} 1040 1240 2 0 {name=l51 lab=net_tail_p}
C {lab_wire.sym} 1040 1280 2 0 {name=l52 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 1400 1280 0 0 {name=X_M_XM2_p_f0 w=1.865u l=0.4u}
C {lab_wire.sym} 1440 1320 2 0 {name=l53 lab=mp_n}
C {lab_wire.sym} 1360 1280 0 0 {name=l54 lab=vin_n}
C {lab_wire.sym} 1440 1240 2 0 {name=l55 lab=net_tail_p}
C {lab_wire.sym} 1440 1280 2 0 {name=l56 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 1800 1280 0 0 {name=X_M_XM2_p_f1 w=1.865u l=0.4u}
C {lab_wire.sym} 1840 1320 2 0 {name=l57 lab=mp_n}
C {lab_wire.sym} 1760 1280 0 0 {name=l58 lab=vin_n}
C {lab_wire.sym} 1840 1240 2 0 {name=l59 lab=net_tail_p}
C {lab_wire.sym} 1840 1280 2 0 {name=l60 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 200 1560 0 0 {name=X_M_XM_cp_p w=1.68u l=0.4u}
C {lab_wire.sym} 240 1600 2 0 {name=l61 lab=rst_b}
C {lab_wire.sym} 160 1560 0 0 {name=l62 lab=vin_p}
C {lab_wire.sym} 240 1520 2 0 {name=l63 lab=rst_b}
C {lab_wire.sym} 240 1560 2 0 {name=l64 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 600 1560 0 0 {name=X_M_XM_cp_n w=1.68u l=0.4u}
C {lab_wire.sym} 640 1600 2 0 {name=l65 lab=rst_b}
C {lab_wire.sym} 560 1560 0 0 {name=l66 lab=vin_n}
C {lab_wire.sym} 640 1520 2 0 {name=l67 lab=rst_b}
C {lab_wire.sym} 640 1560 2 0 {name=l68 lab=vdd}
T {NMOS} 0 1740 0 0 0.4 0.4 {layer=7}
L 4 0 1780 2000 1780 {}
C {sar_adc/devices/nfet_03v3.sym} 200 1960 0 0 {name=X_M_XMclk_n w=1u l=0.28u}
C {lab_wire.sym} 240 1920 2 0 {name=l69 lab=rst_b}
C {lab_wire.sym} 160 1960 0 0 {name=l70 lab=rst_latch}
C {lab_wire.sym} 240 2000 2 0 {name=l71 lab=vss}
C {lab_wire.sym} 240 1960 2 0 {name=l72 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 600 1960 0 0 {name=X_M_XMtail_n w=2u l=0.4u}
C {lab_wire.sym} 640 1920 2 0 {name=l73 lab=net_tail_n}
C {lab_wire.sym} 560 1960 0 0 {name=l74 lab=rst_latch}
C {lab_wire.sym} 640 2000 2 0 {name=l75 lab=vss}
C {lab_wire.sym} 640 1960 2 0 {name=l76 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 1000 1960 0 0 {name=X_M_XM1_n_f0 w=1.65u l=0.4u}
C {lab_wire.sym} 1040 1920 2 0 {name=l77 lab=fn_p}
C {lab_wire.sym} 960 1960 0 0 {name=l78 lab=vin_p}
C {lab_wire.sym} 1040 2000 2 0 {name=l79 lab=net_tail_n}
C {lab_wire.sym} 1040 1960 2 0 {name=l80 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 1400 1960 0 0 {name=X_M_XM1_n_f1 w=1.65u l=0.4u}
C {lab_wire.sym} 1440 1920 2 0 {name=l81 lab=fn_p}
C {lab_wire.sym} 1360 1960 0 0 {name=l82 lab=vin_p}
C {lab_wire.sym} 1440 2000 2 0 {name=l83 lab=net_tail_n}
C {lab_wire.sym} 1440 1960 2 0 {name=l84 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 1800 1960 0 0 {name=X_M_XM2_n_f0 w=1.65u l=0.4u}
C {lab_wire.sym} 1840 1920 2 0 {name=l85 lab=fn_n}
C {lab_wire.sym} 1760 1960 0 0 {name=l86 lab=vin_n}
C {lab_wire.sym} 1840 2000 2 0 {name=l87 lab=net_tail_n}
C {lab_wire.sym} 1840 1960 2 0 {name=l88 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 200 2240 0 0 {name=X_M_XM2_n_f1 w=1.65u l=0.4u}
C {lab_wire.sym} 240 2200 2 0 {name=l89 lab=fn_n}
C {lab_wire.sym} 160 2240 0 0 {name=l90 lab=vin_n}
C {lab_wire.sym} 240 2280 2 0 {name=l91 lab=net_tail_n}
C {lab_wire.sym} 240 2240 2 0 {name=l92 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 600 2240 0 0 {name=X_M_XM3_f0 w=3.75u l=0.48u}
C {lab_wire.sym} 640 2200 2 0 {name=l93 lab=out_p}
C {lab_wire.sym} 560 2240 0 0 {name=l94 lab=out_n}
C {lab_wire.sym} 640 2280 2 0 {name=l95 lab=fn_p}
C {lab_wire.sym} 640 2240 2 0 {name=l96 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 1000 2240 0 0 {name=X_M_XM3_f1 w=3.75u l=0.48u}
C {lab_wire.sym} 1040 2200 2 0 {name=l97 lab=out_p}
C {lab_wire.sym} 960 2240 0 0 {name=l98 lab=out_n}
C {lab_wire.sym} 1040 2280 2 0 {name=l99 lab=fn_p}
C {lab_wire.sym} 1040 2240 2 0 {name=l100 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 1400 2240 0 0 {name=X_M_XM4_f0 w=3.75u l=0.48u}
C {lab_wire.sym} 1440 2200 2 0 {name=l101 lab=out_n}
C {lab_wire.sym} 1360 2240 0 0 {name=l102 lab=out_p}
C {lab_wire.sym} 1440 2280 2 0 {name=l103 lab=fn_n}
C {lab_wire.sym} 1440 2240 2 0 {name=l104 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 1800 2240 0 0 {name=X_M_XM4_f1 w=3.75u l=0.48u}
C {lab_wire.sym} 1840 2200 2 0 {name=l105 lab=out_n}
C {lab_wire.sym} 1760 2240 0 0 {name=l106 lab=out_p}
C {lab_wire.sym} 1840 2280 2 0 {name=l107 lab=fn_n}
C {lab_wire.sym} 1840 2240 2 0 {name=l108 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 200 2520 0 0 {name=X_M_XM_rp w=1.2u l=0.28u}
C {lab_wire.sym} 240 2480 2 0 {name=l109 lab=mp_p}
C {lab_wire.sym} 160 2520 0 0 {name=l110 lab=rst_b}
C {lab_wire.sym} 240 2560 2 0 {name=l111 lab=vss}
C {lab_wire.sym} 240 2520 2 0 {name=l112 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 600 2520 0 0 {name=X_M_XM_rn w=1.2u l=0.28u}
C {lab_wire.sym} 640 2480 2 0 {name=l113 lab=mp_n}
C {lab_wire.sym} 560 2520 0 0 {name=l114 lab=rst_b}
C {lab_wire.sym} 640 2560 2 0 {name=l115 lab=vss}
C {lab_wire.sym} 640 2520 2 0 {name=l116 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 1000 2520 0 0 {name=X_M_XMm_p_f0 w=3.425u l=0.48u}
C {lab_wire.sym} 1040 2480 2 0 {name=l117 lab=fn_p}
C {lab_wire.sym} 960 2520 0 0 {name=l118 lab=mp_n}
C {lab_wire.sym} 1040 2560 2 0 {name=l119 lab=vss}
C {lab_wire.sym} 1040 2520 2 0 {name=l120 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 1400 2520 0 0 {name=X_M_XMm_p_f1 w=3.425u l=0.48u}
C {lab_wire.sym} 1440 2480 2 0 {name=l121 lab=fn_p}
C {lab_wire.sym} 1360 2520 0 0 {name=l122 lab=mp_n}
C {lab_wire.sym} 1440 2560 2 0 {name=l123 lab=vss}
C {lab_wire.sym} 1440 2520 2 0 {name=l124 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 1800 2520 0 0 {name=X_M_XMm_n_f0 w=3.425u l=0.48u}
C {lab_wire.sym} 1840 2480 2 0 {name=l125 lab=fn_n}
C {lab_wire.sym} 1760 2520 0 0 {name=l126 lab=mp_p}
C {lab_wire.sym} 1840 2560 2 0 {name=l127 lab=vss}
C {lab_wire.sym} 1840 2520 2 0 {name=l128 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 200 2800 0 0 {name=X_M_XMm_n_f1 w=3.425u l=0.48u}
C {lab_wire.sym} 240 2760 2 0 {name=l129 lab=fn_n}
C {lab_wire.sym} 160 2800 0 0 {name=l130 lab=mp_p}
C {lab_wire.sym} 240 2840 2 0 {name=l131 lab=vss}
C {lab_wire.sym} 240 2800 2 0 {name=l132 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 600 2800 0 0 {name=X_M_XM_cn_p w=1.2u l=0.4u}
C {lab_wire.sym} 640 2760 2 0 {name=l133 lab=rst_latch}
C {lab_wire.sym} 560 2800 0 0 {name=l134 lab=vin_p}
C {lab_wire.sym} 640 2840 2 0 {name=l135 lab=rst_latch}
C {lab_wire.sym} 640 2800 2 0 {name=l136 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 1000 2800 0 0 {name=X_M_XM_cn_n w=1.2u l=0.4u}
C {lab_wire.sym} 1040 2760 2 0 {name=l137 lab=rst_latch}
C {lab_wire.sym} 960 2800 0 0 {name=l138 lab=vin_n}
C {lab_wire.sym} 1040 2840 2 0 {name=l139 lab=rst_latch}
C {lab_wire.sym} 1040 2800 2 0 {name=l140 lab=vss}
L 4 0 2980 400 2980 {}
