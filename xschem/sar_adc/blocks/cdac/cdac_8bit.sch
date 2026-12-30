v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
L 4 0 -30 600 -30 {}
T {cdac_8bit} 0 0 0 0 0.6 0.6 {}
T {GF180MCU D   /   12 ports   /   266 instances} 0 60 0 0 0.32 0.32 {layer=7}
C {ipin.sym} 160 160 0 0 {name=p0 lab=vref}
C {ipin.sym} 160 200 0 0 {name=p1 lab=dac_in[7]}
C {ipin.sym} 160 240 0 0 {name=p2 lab=dac_in[6]}
C {ipin.sym} 160 280 0 0 {name=p3 lab=dac_in[5]}
C {ipin.sym} 160 320 0 0 {name=p4 lab=dac_in[4]}
C {ipin.sym} 160 360 0 0 {name=p5 lab=dac_in[3]}
C {ipin.sym} 160 400 0 0 {name=p6 lab=dac_in[2]}
C {ipin.sym} 160 440 0 0 {name=p7 lab=dac_in[1]}
C {ipin.sym} 160 480 0 0 {name=p8 lab=dac_in[0]}
C {opin.sym} 160 520 0 0 {name=p9 lab=vdac}
C {iopin.sym} 480 160 0 0 {name=p10 lab=vdd}
C {iopin.sym} 480 200 0 0 {name=p11 lab=vss}
T {Bottom plate switches} 0 620 0 0 0.4 0.4 {layer=7}
L 4 0 660 3200 660 {}
C {sar_adc/blocks/cdac/cdac_switch_1b.sym} 320 840 0 0 {name=X0}
C {lab_wire.sym} 160 820 0 0 {name=l1 lab=dac_in[0]}
C {lab_wire.sym} 160 860 0 0 {name=l2 lab=vref}
C {lab_wire.sym} 480 800 2 0 {name=l3 lab=vdd}
C {lab_wire.sym} 480 840 2 0 {name=l4 lab=vss}
C {lab_wire.sym} 480 880 2 0 {name=l5 lab=bot0}
C {sar_adc/blocks/cdac/cdac_switch_1b.sym} 960 840 0 0 {name=X1}
C {lab_wire.sym} 800 820 0 0 {name=l6 lab=dac_in[1]}
C {lab_wire.sym} 800 860 0 0 {name=l7 lab=vref}
C {lab_wire.sym} 1120 800 2 0 {name=l8 lab=vdd}
C {lab_wire.sym} 1120 840 2 0 {name=l9 lab=vss}
C {lab_wire.sym} 1120 880 2 0 {name=l10 lab=bot1}
C {sar_adc/blocks/cdac/cdac_switch_1b.sym} 1600 840 0 0 {name=X2}
C {lab_wire.sym} 1440 820 0 0 {name=l11 lab=dac_in[2]}
C {lab_wire.sym} 1440 860 0 0 {name=l12 lab=vref}
C {lab_wire.sym} 1760 800 2 0 {name=l13 lab=vdd}
C {lab_wire.sym} 1760 840 2 0 {name=l14 lab=vss}
C {lab_wire.sym} 1760 880 2 0 {name=l15 lab=bot2}
C {sar_adc/blocks/cdac/cdac_switch_1b.sym} 2240 840 0 0 {name=X3}
C {lab_wire.sym} 2080 820 0 0 {name=l16 lab=dac_in[3]}
C {lab_wire.sym} 2080 860 0 0 {name=l17 lab=vref}
C {lab_wire.sym} 2400 800 2 0 {name=l18 lab=vdd}
C {lab_wire.sym} 2400 840 2 0 {name=l19 lab=vss}
C {lab_wire.sym} 2400 880 2 0 {name=l20 lab=bot3}
C {sar_adc/blocks/cdac/cdac_switch_1b.sym} 2880 840 0 0 {name=X4}
C {lab_wire.sym} 2720 820 0 0 {name=l21 lab=dac_in[4]}
C {lab_wire.sym} 2720 860 0 0 {name=l22 lab=vref}
C {lab_wire.sym} 3040 800 2 0 {name=l23 lab=vdd}
C {lab_wire.sym} 3040 840 2 0 {name=l24 lab=vss}
C {lab_wire.sym} 3040 880 2 0 {name=l25 lab=bot4}
C {sar_adc/blocks/cdac/cdac_switch_1b.sym} 320 1120 0 0 {name=X5}
C {lab_wire.sym} 160 1100 0 0 {name=l26 lab=dac_in[5]}
C {lab_wire.sym} 160 1140 0 0 {name=l27 lab=vref}
C {lab_wire.sym} 480 1080 2 0 {name=l28 lab=vdd}
C {lab_wire.sym} 480 1120 2 0 {name=l29 lab=vss}
C {lab_wire.sym} 480 1160 2 0 {name=l30 lab=bot5}
C {sar_adc/blocks/cdac/cdac_switch_1b.sym} 960 1120 0 0 {name=X6}
C {lab_wire.sym} 800 1100 0 0 {name=l31 lab=dac_in[6]}
C {lab_wire.sym} 800 1140 0 0 {name=l32 lab=vref}
C {lab_wire.sym} 1120 1080 2 0 {name=l33 lab=vdd}
C {lab_wire.sym} 1120 1120 2 0 {name=l34 lab=vss}
C {lab_wire.sym} 1120 1160 2 0 {name=l35 lab=bot6}
C {sar_adc/blocks/cdac/cdac_switch_1b.sym} 1600 1120 0 0 {name=X6b}
C {lab_wire.sym} 1440 1100 0 0 {name=l36 lab=dac_in[6]}
C {lab_wire.sym} 1440 1140 0 0 {name=l37 lab=vref}
C {lab_wire.sym} 1760 1080 2 0 {name=l38 lab=vdd}
C {lab_wire.sym} 1760 1120 2 0 {name=l39 lab=vss}
C {lab_wire.sym} 1760 1160 2 0 {name=l40 lab=bot6}
C {sar_adc/blocks/cdac/cdac_switch_1b.sym} 2240 1120 0 0 {name=X7}
C {lab_wire.sym} 2080 1100 0 0 {name=l41 lab=dac_in[7]}
C {lab_wire.sym} 2080 1140 0 0 {name=l42 lab=vref}
C {lab_wire.sym} 2400 1080 2 0 {name=l43 lab=vdd}
C {lab_wire.sym} 2400 1120 2 0 {name=l44 lab=vss}
C {lab_wire.sym} 2400 1160 2 0 {name=l45 lab=bot7}
C {sar_adc/blocks/cdac/cdac_switch_1b.sym} 2880 1120 0 0 {name=X7b}
C {lab_wire.sym} 2720 1100 0 0 {name=l46 lab=dac_in[7]}
C {lab_wire.sym} 2720 1140 0 0 {name=l47 lab=vref}
C {lab_wire.sym} 3040 1080 2 0 {name=l48 lab=vdd}
C {lab_wire.sym} 3040 1120 2 0 {name=l49 lab=vss}
C {lab_wire.sym} 3040 1160 2 0 {name=l50 lab=bot7}
T {Unit capacitors ordered by bit} 0 1300 0 0 0.4 0.4 {layer=7}
L 4 0 1340 6400 1340 {}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 200 1480 0 0 {name=X_C_XC0 c_width=5u c_length=5u}
C {lab_wire.sym} 150 1480 0 0 {name=l51 lab=vdac}
C {lab_wire.sym} 250 1480 2 0 {name=l52 lab=bot0}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 600 1480 0 0 {name=X_C_XC1_m0 c_width=5u c_length=5u}
C {lab_wire.sym} 550 1480 0 0 {name=l53 lab=vdac}
C {lab_wire.sym} 650 1480 2 0 {name=l54 lab=bot1}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1000 1480 0 0 {name=X_C_XC1_m1 c_width=5u c_length=5u}
C {lab_wire.sym} 950 1480 0 0 {name=l55 lab=vdac}
C {lab_wire.sym} 1050 1480 2 0 {name=l56 lab=bot1}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1400 1480 0 0 {name=X_C_XC2_m0 c_width=5u c_length=5u}
C {lab_wire.sym} 1350 1480 0 0 {name=l57 lab=vdac}
C {lab_wire.sym} 1450 1480 2 0 {name=l58 lab=bot2}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1800 1480 0 0 {name=X_C_XC2_m1 c_width=5u c_length=5u}
C {lab_wire.sym} 1750 1480 0 0 {name=l59 lab=vdac}
C {lab_wire.sym} 1850 1480 2 0 {name=l60 lab=bot2}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 2200 1480 0 0 {name=X_C_XC2_m2 c_width=5u c_length=5u}
C {lab_wire.sym} 2150 1480 0 0 {name=l61 lab=vdac}
C {lab_wire.sym} 2250 1480 2 0 {name=l62 lab=bot2}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 2600 1480 0 0 {name=X_C_XC2_m3 c_width=5u c_length=5u}
C {lab_wire.sym} 2550 1480 0 0 {name=l63 lab=vdac}
C {lab_wire.sym} 2650 1480 2 0 {name=l64 lab=bot2}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3000 1480 0 0 {name=X_C_XC3_m0 c_width=5u c_length=5u}
C {lab_wire.sym} 2950 1480 0 0 {name=l65 lab=vdac}
C {lab_wire.sym} 3050 1480 2 0 {name=l66 lab=bot3}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3400 1480 0 0 {name=X_C_XC3_m1 c_width=5u c_length=5u}
C {lab_wire.sym} 3350 1480 0 0 {name=l67 lab=vdac}
C {lab_wire.sym} 3450 1480 2 0 {name=l68 lab=bot3}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3800 1480 0 0 {name=X_C_XC3_m2 c_width=5u c_length=5u}
C {lab_wire.sym} 3750 1480 0 0 {name=l69 lab=vdac}
C {lab_wire.sym} 3850 1480 2 0 {name=l70 lab=bot3}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 4200 1480 0 0 {name=X_C_XC3_m3 c_width=5u c_length=5u}
C {lab_wire.sym} 4150 1480 0 0 {name=l71 lab=vdac}
C {lab_wire.sym} 4250 1480 2 0 {name=l72 lab=bot3}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 4600 1480 0 0 {name=X_C_XC3_m4 c_width=5u c_length=5u}
C {lab_wire.sym} 4550 1480 0 0 {name=l73 lab=vdac}
C {lab_wire.sym} 4650 1480 2 0 {name=l74 lab=bot3}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5000 1480 0 0 {name=X_C_XC3_m5 c_width=5u c_length=5u}
C {lab_wire.sym} 4950 1480 0 0 {name=l75 lab=vdac}
C {lab_wire.sym} 5050 1480 2 0 {name=l76 lab=bot3}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5400 1480 0 0 {name=X_C_XC3_m6 c_width=5u c_length=5u}
C {lab_wire.sym} 5350 1480 0 0 {name=l77 lab=vdac}
C {lab_wire.sym} 5450 1480 2 0 {name=l78 lab=bot3}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5800 1480 0 0 {name=X_C_XC3_m7 c_width=5u c_length=5u}
C {lab_wire.sym} 5750 1480 0 0 {name=l79 lab=vdac}
C {lab_wire.sym} 5850 1480 2 0 {name=l80 lab=bot3}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 6200 1480 0 0 {name=X_C_XC4_m0 c_width=5u c_length=5u}
C {lab_wire.sym} 6150 1480 0 0 {name=l81 lab=vdac}
C {lab_wire.sym} 6250 1480 2 0 {name=l82 lab=bot4}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 200 1680 0 0 {name=X_C_XC4_m1 c_width=5u c_length=5u}
C {lab_wire.sym} 150 1680 0 0 {name=l83 lab=vdac}
C {lab_wire.sym} 250 1680 2 0 {name=l84 lab=bot4}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 600 1680 0 0 {name=X_C_XC4_m2 c_width=5u c_length=5u}
C {lab_wire.sym} 550 1680 0 0 {name=l85 lab=vdac}
C {lab_wire.sym} 650 1680 2 0 {name=l86 lab=bot4}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1000 1680 0 0 {name=X_C_XC4_m3 c_width=5u c_length=5u}
C {lab_wire.sym} 950 1680 0 0 {name=l87 lab=vdac}
C {lab_wire.sym} 1050 1680 2 0 {name=l88 lab=bot4}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1400 1680 0 0 {name=X_C_XC4_m4 c_width=5u c_length=5u}
C {lab_wire.sym} 1350 1680 0 0 {name=l89 lab=vdac}
C {lab_wire.sym} 1450 1680 2 0 {name=l90 lab=bot4}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1800 1680 0 0 {name=X_C_XC4_m5 c_width=5u c_length=5u}
C {lab_wire.sym} 1750 1680 0 0 {name=l91 lab=vdac}
C {lab_wire.sym} 1850 1680 2 0 {name=l92 lab=bot4}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 2200 1680 0 0 {name=X_C_XC4_m6 c_width=5u c_length=5u}
C {lab_wire.sym} 2150 1680 0 0 {name=l93 lab=vdac}
C {lab_wire.sym} 2250 1680 2 0 {name=l94 lab=bot4}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 2600 1680 0 0 {name=X_C_XC4_m7 c_width=5u c_length=5u}
C {lab_wire.sym} 2550 1680 0 0 {name=l95 lab=vdac}
C {lab_wire.sym} 2650 1680 2 0 {name=l96 lab=bot4}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3000 1680 0 0 {name=X_C_XC4_m8 c_width=5u c_length=5u}
C {lab_wire.sym} 2950 1680 0 0 {name=l97 lab=vdac}
C {lab_wire.sym} 3050 1680 2 0 {name=l98 lab=bot4}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3400 1680 0 0 {name=X_C_XC4_m9 c_width=5u c_length=5u}
C {lab_wire.sym} 3350 1680 0 0 {name=l99 lab=vdac}
C {lab_wire.sym} 3450 1680 2 0 {name=l100 lab=bot4}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3800 1680 0 0 {name=X_C_XC4_m10 c_width=5u c_length=5u}
C {lab_wire.sym} 3750 1680 0 0 {name=l101 lab=vdac}
C {lab_wire.sym} 3850 1680 2 0 {name=l102 lab=bot4}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 4200 1680 0 0 {name=X_C_XC4_m11 c_width=5u c_length=5u}
C {lab_wire.sym} 4150 1680 0 0 {name=l103 lab=vdac}
C {lab_wire.sym} 4250 1680 2 0 {name=l104 lab=bot4}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 4600 1680 0 0 {name=X_C_XC4_m12 c_width=5u c_length=5u}
C {lab_wire.sym} 4550 1680 0 0 {name=l105 lab=vdac}
C {lab_wire.sym} 4650 1680 2 0 {name=l106 lab=bot4}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5000 1680 0 0 {name=X_C_XC4_m13 c_width=5u c_length=5u}
C {lab_wire.sym} 4950 1680 0 0 {name=l107 lab=vdac}
C {lab_wire.sym} 5050 1680 2 0 {name=l108 lab=bot4}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5400 1680 0 0 {name=X_C_XC4_m14 c_width=5u c_length=5u}
C {lab_wire.sym} 5350 1680 0 0 {name=l109 lab=vdac}
C {lab_wire.sym} 5450 1680 2 0 {name=l110 lab=bot4}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5800 1680 0 0 {name=X_C_XC4_m15 c_width=5u c_length=5u}
C {lab_wire.sym} 5750 1680 0 0 {name=l111 lab=vdac}
C {lab_wire.sym} 5850 1680 2 0 {name=l112 lab=bot4}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 6200 1680 0 0 {name=X_C_XC5_m0 c_width=5u c_length=5u}
C {lab_wire.sym} 6150 1680 0 0 {name=l113 lab=vdac}
C {lab_wire.sym} 6250 1680 2 0 {name=l114 lab=bot5}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 200 1880 0 0 {name=X_C_XC5_m1 c_width=5u c_length=5u}
C {lab_wire.sym} 150 1880 0 0 {name=l115 lab=vdac}
C {lab_wire.sym} 250 1880 2 0 {name=l116 lab=bot5}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 600 1880 0 0 {name=X_C_XC5_m2 c_width=5u c_length=5u}
C {lab_wire.sym} 550 1880 0 0 {name=l117 lab=vdac}
C {lab_wire.sym} 650 1880 2 0 {name=l118 lab=bot5}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1000 1880 0 0 {name=X_C_XC5_m3 c_width=5u c_length=5u}
C {lab_wire.sym} 950 1880 0 0 {name=l119 lab=vdac}
C {lab_wire.sym} 1050 1880 2 0 {name=l120 lab=bot5}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1400 1880 0 0 {name=X_C_XC5_m4 c_width=5u c_length=5u}
C {lab_wire.sym} 1350 1880 0 0 {name=l121 lab=vdac}
C {lab_wire.sym} 1450 1880 2 0 {name=l122 lab=bot5}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1800 1880 0 0 {name=X_C_XC5_m5 c_width=5u c_length=5u}
C {lab_wire.sym} 1750 1880 0 0 {name=l123 lab=vdac}
C {lab_wire.sym} 1850 1880 2 0 {name=l124 lab=bot5}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 2200 1880 0 0 {name=X_C_XC5_m6 c_width=5u c_length=5u}
C {lab_wire.sym} 2150 1880 0 0 {name=l125 lab=vdac}
C {lab_wire.sym} 2250 1880 2 0 {name=l126 lab=bot5}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 2600 1880 0 0 {name=X_C_XC5_m7 c_width=5u c_length=5u}
C {lab_wire.sym} 2550 1880 0 0 {name=l127 lab=vdac}
C {lab_wire.sym} 2650 1880 2 0 {name=l128 lab=bot5}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3000 1880 0 0 {name=X_C_XC5_m8 c_width=5u c_length=5u}
C {lab_wire.sym} 2950 1880 0 0 {name=l129 lab=vdac}
C {lab_wire.sym} 3050 1880 2 0 {name=l130 lab=bot5}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3400 1880 0 0 {name=X_C_XC5_m9 c_width=5u c_length=5u}
C {lab_wire.sym} 3350 1880 0 0 {name=l131 lab=vdac}
C {lab_wire.sym} 3450 1880 2 0 {name=l132 lab=bot5}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3800 1880 0 0 {name=X_C_XC5_m10 c_width=5u c_length=5u}
C {lab_wire.sym} 3750 1880 0 0 {name=l133 lab=vdac}
C {lab_wire.sym} 3850 1880 2 0 {name=l134 lab=bot5}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 4200 1880 0 0 {name=X_C_XC5_m11 c_width=5u c_length=5u}
C {lab_wire.sym} 4150 1880 0 0 {name=l135 lab=vdac}
C {lab_wire.sym} 4250 1880 2 0 {name=l136 lab=bot5}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 4600 1880 0 0 {name=X_C_XC5_m12 c_width=5u c_length=5u}
C {lab_wire.sym} 4550 1880 0 0 {name=l137 lab=vdac}
C {lab_wire.sym} 4650 1880 2 0 {name=l138 lab=bot5}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5000 1880 0 0 {name=X_C_XC5_m13 c_width=5u c_length=5u}
C {lab_wire.sym} 4950 1880 0 0 {name=l139 lab=vdac}
C {lab_wire.sym} 5050 1880 2 0 {name=l140 lab=bot5}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5400 1880 0 0 {name=X_C_XC5_m14 c_width=5u c_length=5u}
C {lab_wire.sym} 5350 1880 0 0 {name=l141 lab=vdac}
C {lab_wire.sym} 5450 1880 2 0 {name=l142 lab=bot5}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5800 1880 0 0 {name=X_C_XC5_m15 c_width=5u c_length=5u}
C {lab_wire.sym} 5750 1880 0 0 {name=l143 lab=vdac}
C {lab_wire.sym} 5850 1880 2 0 {name=l144 lab=bot5}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 6200 1880 0 0 {name=X_C_XC5_m16 c_width=5u c_length=5u}
C {lab_wire.sym} 6150 1880 0 0 {name=l145 lab=vdac}
C {lab_wire.sym} 6250 1880 2 0 {name=l146 lab=bot5}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 200 2080 0 0 {name=X_C_XC5_m17 c_width=5u c_length=5u}
C {lab_wire.sym} 150 2080 0 0 {name=l147 lab=vdac}
C {lab_wire.sym} 250 2080 2 0 {name=l148 lab=bot5}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 600 2080 0 0 {name=X_C_XC5_m18 c_width=5u c_length=5u}
C {lab_wire.sym} 550 2080 0 0 {name=l149 lab=vdac}
C {lab_wire.sym} 650 2080 2 0 {name=l150 lab=bot5}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1000 2080 0 0 {name=X_C_XC5_m19 c_width=5u c_length=5u}
C {lab_wire.sym} 950 2080 0 0 {name=l151 lab=vdac}
C {lab_wire.sym} 1050 2080 2 0 {name=l152 lab=bot5}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1400 2080 0 0 {name=X_C_XC5_m20 c_width=5u c_length=5u}
C {lab_wire.sym} 1350 2080 0 0 {name=l153 lab=vdac}
C {lab_wire.sym} 1450 2080 2 0 {name=l154 lab=bot5}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1800 2080 0 0 {name=X_C_XC5_m21 c_width=5u c_length=5u}
C {lab_wire.sym} 1750 2080 0 0 {name=l155 lab=vdac}
C {lab_wire.sym} 1850 2080 2 0 {name=l156 lab=bot5}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 2200 2080 0 0 {name=X_C_XC5_m22 c_width=5u c_length=5u}
C {lab_wire.sym} 2150 2080 0 0 {name=l157 lab=vdac}
C {lab_wire.sym} 2250 2080 2 0 {name=l158 lab=bot5}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 2600 2080 0 0 {name=X_C_XC5_m23 c_width=5u c_length=5u}
C {lab_wire.sym} 2550 2080 0 0 {name=l159 lab=vdac}
C {lab_wire.sym} 2650 2080 2 0 {name=l160 lab=bot5}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3000 2080 0 0 {name=X_C_XC5_m24 c_width=5u c_length=5u}
C {lab_wire.sym} 2950 2080 0 0 {name=l161 lab=vdac}
C {lab_wire.sym} 3050 2080 2 0 {name=l162 lab=bot5}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3400 2080 0 0 {name=X_C_XC5_m25 c_width=5u c_length=5u}
C {lab_wire.sym} 3350 2080 0 0 {name=l163 lab=vdac}
C {lab_wire.sym} 3450 2080 2 0 {name=l164 lab=bot5}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3800 2080 0 0 {name=X_C_XC5_m26 c_width=5u c_length=5u}
C {lab_wire.sym} 3750 2080 0 0 {name=l165 lab=vdac}
C {lab_wire.sym} 3850 2080 2 0 {name=l166 lab=bot5}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 4200 2080 0 0 {name=X_C_XC5_m27 c_width=5u c_length=5u}
C {lab_wire.sym} 4150 2080 0 0 {name=l167 lab=vdac}
C {lab_wire.sym} 4250 2080 2 0 {name=l168 lab=bot5}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 4600 2080 0 0 {name=X_C_XC5_m28 c_width=5u c_length=5u}
C {lab_wire.sym} 4550 2080 0 0 {name=l169 lab=vdac}
C {lab_wire.sym} 4650 2080 2 0 {name=l170 lab=bot5}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5000 2080 0 0 {name=X_C_XC5_m29 c_width=5u c_length=5u}
C {lab_wire.sym} 4950 2080 0 0 {name=l171 lab=vdac}
C {lab_wire.sym} 5050 2080 2 0 {name=l172 lab=bot5}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5400 2080 0 0 {name=X_C_XC5_m30 c_width=5u c_length=5u}
C {lab_wire.sym} 5350 2080 0 0 {name=l173 lab=vdac}
C {lab_wire.sym} 5450 2080 2 0 {name=l174 lab=bot5}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5800 2080 0 0 {name=X_C_XC5_m31 c_width=5u c_length=5u}
C {lab_wire.sym} 5750 2080 0 0 {name=l175 lab=vdac}
C {lab_wire.sym} 5850 2080 2 0 {name=l176 lab=bot5}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 6200 2080 0 0 {name=X_C_XC6_m0 c_width=5u c_length=5u}
C {lab_wire.sym} 6150 2080 0 0 {name=l177 lab=vdac}
C {lab_wire.sym} 6250 2080 2 0 {name=l178 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 200 2280 0 0 {name=X_C_XC6_m1 c_width=5u c_length=5u}
C {lab_wire.sym} 150 2280 0 0 {name=l179 lab=vdac}
C {lab_wire.sym} 250 2280 2 0 {name=l180 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 600 2280 0 0 {name=X_C_XC6_m2 c_width=5u c_length=5u}
C {lab_wire.sym} 550 2280 0 0 {name=l181 lab=vdac}
C {lab_wire.sym} 650 2280 2 0 {name=l182 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1000 2280 0 0 {name=X_C_XC6_m3 c_width=5u c_length=5u}
C {lab_wire.sym} 950 2280 0 0 {name=l183 lab=vdac}
C {lab_wire.sym} 1050 2280 2 0 {name=l184 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1400 2280 0 0 {name=X_C_XC6_m4 c_width=5u c_length=5u}
C {lab_wire.sym} 1350 2280 0 0 {name=l185 lab=vdac}
C {lab_wire.sym} 1450 2280 2 0 {name=l186 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1800 2280 0 0 {name=X_C_XC6_m5 c_width=5u c_length=5u}
C {lab_wire.sym} 1750 2280 0 0 {name=l187 lab=vdac}
C {lab_wire.sym} 1850 2280 2 0 {name=l188 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 2200 2280 0 0 {name=X_C_XC6_m6 c_width=5u c_length=5u}
C {lab_wire.sym} 2150 2280 0 0 {name=l189 lab=vdac}
C {lab_wire.sym} 2250 2280 2 0 {name=l190 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 2600 2280 0 0 {name=X_C_XC6_m7 c_width=5u c_length=5u}
C {lab_wire.sym} 2550 2280 0 0 {name=l191 lab=vdac}
C {lab_wire.sym} 2650 2280 2 0 {name=l192 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3000 2280 0 0 {name=X_C_XC6_m8 c_width=5u c_length=5u}
C {lab_wire.sym} 2950 2280 0 0 {name=l193 lab=vdac}
C {lab_wire.sym} 3050 2280 2 0 {name=l194 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3400 2280 0 0 {name=X_C_XC6_m9 c_width=5u c_length=5u}
C {lab_wire.sym} 3350 2280 0 0 {name=l195 lab=vdac}
C {lab_wire.sym} 3450 2280 2 0 {name=l196 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3800 2280 0 0 {name=X_C_XC6_m10 c_width=5u c_length=5u}
C {lab_wire.sym} 3750 2280 0 0 {name=l197 lab=vdac}
C {lab_wire.sym} 3850 2280 2 0 {name=l198 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 4200 2280 0 0 {name=X_C_XC6_m11 c_width=5u c_length=5u}
C {lab_wire.sym} 4150 2280 0 0 {name=l199 lab=vdac}
C {lab_wire.sym} 4250 2280 2 0 {name=l200 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 4600 2280 0 0 {name=X_C_XC6_m12 c_width=5u c_length=5u}
C {lab_wire.sym} 4550 2280 0 0 {name=l201 lab=vdac}
C {lab_wire.sym} 4650 2280 2 0 {name=l202 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5000 2280 0 0 {name=X_C_XC6_m13 c_width=5u c_length=5u}
C {lab_wire.sym} 4950 2280 0 0 {name=l203 lab=vdac}
C {lab_wire.sym} 5050 2280 2 0 {name=l204 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5400 2280 0 0 {name=X_C_XC6_m14 c_width=5u c_length=5u}
C {lab_wire.sym} 5350 2280 0 0 {name=l205 lab=vdac}
C {lab_wire.sym} 5450 2280 2 0 {name=l206 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5800 2280 0 0 {name=X_C_XC6_m15 c_width=5u c_length=5u}
C {lab_wire.sym} 5750 2280 0 0 {name=l207 lab=vdac}
C {lab_wire.sym} 5850 2280 2 0 {name=l208 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 6200 2280 0 0 {name=X_C_XC6_m16 c_width=5u c_length=5u}
C {lab_wire.sym} 6150 2280 0 0 {name=l209 lab=vdac}
C {lab_wire.sym} 6250 2280 2 0 {name=l210 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 200 2480 0 0 {name=X_C_XC6_m17 c_width=5u c_length=5u}
C {lab_wire.sym} 150 2480 0 0 {name=l211 lab=vdac}
C {lab_wire.sym} 250 2480 2 0 {name=l212 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 600 2480 0 0 {name=X_C_XC6_m18 c_width=5u c_length=5u}
C {lab_wire.sym} 550 2480 0 0 {name=l213 lab=vdac}
C {lab_wire.sym} 650 2480 2 0 {name=l214 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1000 2480 0 0 {name=X_C_XC6_m19 c_width=5u c_length=5u}
C {lab_wire.sym} 950 2480 0 0 {name=l215 lab=vdac}
C {lab_wire.sym} 1050 2480 2 0 {name=l216 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1400 2480 0 0 {name=X_C_XC6_m20 c_width=5u c_length=5u}
C {lab_wire.sym} 1350 2480 0 0 {name=l217 lab=vdac}
C {lab_wire.sym} 1450 2480 2 0 {name=l218 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1800 2480 0 0 {name=X_C_XC6_m21 c_width=5u c_length=5u}
C {lab_wire.sym} 1750 2480 0 0 {name=l219 lab=vdac}
C {lab_wire.sym} 1850 2480 2 0 {name=l220 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 2200 2480 0 0 {name=X_C_XC6_m22 c_width=5u c_length=5u}
C {lab_wire.sym} 2150 2480 0 0 {name=l221 lab=vdac}
C {lab_wire.sym} 2250 2480 2 0 {name=l222 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 2600 2480 0 0 {name=X_C_XC6_m23 c_width=5u c_length=5u}
C {lab_wire.sym} 2550 2480 0 0 {name=l223 lab=vdac}
C {lab_wire.sym} 2650 2480 2 0 {name=l224 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3000 2480 0 0 {name=X_C_XC6_m24 c_width=5u c_length=5u}
C {lab_wire.sym} 2950 2480 0 0 {name=l225 lab=vdac}
C {lab_wire.sym} 3050 2480 2 0 {name=l226 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3400 2480 0 0 {name=X_C_XC6_m25 c_width=5u c_length=5u}
C {lab_wire.sym} 3350 2480 0 0 {name=l227 lab=vdac}
C {lab_wire.sym} 3450 2480 2 0 {name=l228 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3800 2480 0 0 {name=X_C_XC6_m26 c_width=5u c_length=5u}
C {lab_wire.sym} 3750 2480 0 0 {name=l229 lab=vdac}
C {lab_wire.sym} 3850 2480 2 0 {name=l230 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 4200 2480 0 0 {name=X_C_XC6_m27 c_width=5u c_length=5u}
C {lab_wire.sym} 4150 2480 0 0 {name=l231 lab=vdac}
C {lab_wire.sym} 4250 2480 2 0 {name=l232 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 4600 2480 0 0 {name=X_C_XC6_m28 c_width=5u c_length=5u}
C {lab_wire.sym} 4550 2480 0 0 {name=l233 lab=vdac}
C {lab_wire.sym} 4650 2480 2 0 {name=l234 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5000 2480 0 0 {name=X_C_XC6_m29 c_width=5u c_length=5u}
C {lab_wire.sym} 4950 2480 0 0 {name=l235 lab=vdac}
C {lab_wire.sym} 5050 2480 2 0 {name=l236 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5400 2480 0 0 {name=X_C_XC6_m30 c_width=5u c_length=5u}
C {lab_wire.sym} 5350 2480 0 0 {name=l237 lab=vdac}
C {lab_wire.sym} 5450 2480 2 0 {name=l238 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5800 2480 0 0 {name=X_C_XC6_m31 c_width=5u c_length=5u}
C {lab_wire.sym} 5750 2480 0 0 {name=l239 lab=vdac}
C {lab_wire.sym} 5850 2480 2 0 {name=l240 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 6200 2480 0 0 {name=X_C_XC6_m32 c_width=5u c_length=5u}
C {lab_wire.sym} 6150 2480 0 0 {name=l241 lab=vdac}
C {lab_wire.sym} 6250 2480 2 0 {name=l242 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 200 2680 0 0 {name=X_C_XC6_m33 c_width=5u c_length=5u}
C {lab_wire.sym} 150 2680 0 0 {name=l243 lab=vdac}
C {lab_wire.sym} 250 2680 2 0 {name=l244 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 600 2680 0 0 {name=X_C_XC6_m34 c_width=5u c_length=5u}
C {lab_wire.sym} 550 2680 0 0 {name=l245 lab=vdac}
C {lab_wire.sym} 650 2680 2 0 {name=l246 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1000 2680 0 0 {name=X_C_XC6_m35 c_width=5u c_length=5u}
C {lab_wire.sym} 950 2680 0 0 {name=l247 lab=vdac}
C {lab_wire.sym} 1050 2680 2 0 {name=l248 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1400 2680 0 0 {name=X_C_XC6_m36 c_width=5u c_length=5u}
C {lab_wire.sym} 1350 2680 0 0 {name=l249 lab=vdac}
C {lab_wire.sym} 1450 2680 2 0 {name=l250 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1800 2680 0 0 {name=X_C_XC6_m37 c_width=5u c_length=5u}
C {lab_wire.sym} 1750 2680 0 0 {name=l251 lab=vdac}
C {lab_wire.sym} 1850 2680 2 0 {name=l252 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 2200 2680 0 0 {name=X_C_XC6_m38 c_width=5u c_length=5u}
C {lab_wire.sym} 2150 2680 0 0 {name=l253 lab=vdac}
C {lab_wire.sym} 2250 2680 2 0 {name=l254 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 2600 2680 0 0 {name=X_C_XC6_m39 c_width=5u c_length=5u}
C {lab_wire.sym} 2550 2680 0 0 {name=l255 lab=vdac}
C {lab_wire.sym} 2650 2680 2 0 {name=l256 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3000 2680 0 0 {name=X_C_XC6_m40 c_width=5u c_length=5u}
C {lab_wire.sym} 2950 2680 0 0 {name=l257 lab=vdac}
C {lab_wire.sym} 3050 2680 2 0 {name=l258 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3400 2680 0 0 {name=X_C_XC6_m41 c_width=5u c_length=5u}
C {lab_wire.sym} 3350 2680 0 0 {name=l259 lab=vdac}
C {lab_wire.sym} 3450 2680 2 0 {name=l260 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3800 2680 0 0 {name=X_C_XC6_m42 c_width=5u c_length=5u}
C {lab_wire.sym} 3750 2680 0 0 {name=l261 lab=vdac}
C {lab_wire.sym} 3850 2680 2 0 {name=l262 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 4200 2680 0 0 {name=X_C_XC6_m43 c_width=5u c_length=5u}
C {lab_wire.sym} 4150 2680 0 0 {name=l263 lab=vdac}
C {lab_wire.sym} 4250 2680 2 0 {name=l264 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 4600 2680 0 0 {name=X_C_XC6_m44 c_width=5u c_length=5u}
C {lab_wire.sym} 4550 2680 0 0 {name=l265 lab=vdac}
C {lab_wire.sym} 4650 2680 2 0 {name=l266 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5000 2680 0 0 {name=X_C_XC6_m45 c_width=5u c_length=5u}
C {lab_wire.sym} 4950 2680 0 0 {name=l267 lab=vdac}
C {lab_wire.sym} 5050 2680 2 0 {name=l268 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5400 2680 0 0 {name=X_C_XC6_m46 c_width=5u c_length=5u}
C {lab_wire.sym} 5350 2680 0 0 {name=l269 lab=vdac}
C {lab_wire.sym} 5450 2680 2 0 {name=l270 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5800 2680 0 0 {name=X_C_XC6_m47 c_width=5u c_length=5u}
C {lab_wire.sym} 5750 2680 0 0 {name=l271 lab=vdac}
C {lab_wire.sym} 5850 2680 2 0 {name=l272 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 6200 2680 0 0 {name=X_C_XC6_m48 c_width=5u c_length=5u}
C {lab_wire.sym} 6150 2680 0 0 {name=l273 lab=vdac}
C {lab_wire.sym} 6250 2680 2 0 {name=l274 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 200 2880 0 0 {name=X_C_XC6_m49 c_width=5u c_length=5u}
C {lab_wire.sym} 150 2880 0 0 {name=l275 lab=vdac}
C {lab_wire.sym} 250 2880 2 0 {name=l276 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 600 2880 0 0 {name=X_C_XC6_m50 c_width=5u c_length=5u}
C {lab_wire.sym} 550 2880 0 0 {name=l277 lab=vdac}
C {lab_wire.sym} 650 2880 2 0 {name=l278 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1000 2880 0 0 {name=X_C_XC6_m51 c_width=5u c_length=5u}
C {lab_wire.sym} 950 2880 0 0 {name=l279 lab=vdac}
C {lab_wire.sym} 1050 2880 2 0 {name=l280 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1400 2880 0 0 {name=X_C_XC6_m52 c_width=5u c_length=5u}
C {lab_wire.sym} 1350 2880 0 0 {name=l281 lab=vdac}
C {lab_wire.sym} 1450 2880 2 0 {name=l282 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1800 2880 0 0 {name=X_C_XC6_m53 c_width=5u c_length=5u}
C {lab_wire.sym} 1750 2880 0 0 {name=l283 lab=vdac}
C {lab_wire.sym} 1850 2880 2 0 {name=l284 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 2200 2880 0 0 {name=X_C_XC6_m54 c_width=5u c_length=5u}
C {lab_wire.sym} 2150 2880 0 0 {name=l285 lab=vdac}
C {lab_wire.sym} 2250 2880 2 0 {name=l286 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 2600 2880 0 0 {name=X_C_XC6_m55 c_width=5u c_length=5u}
C {lab_wire.sym} 2550 2880 0 0 {name=l287 lab=vdac}
C {lab_wire.sym} 2650 2880 2 0 {name=l288 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3000 2880 0 0 {name=X_C_XC6_m56 c_width=5u c_length=5u}
C {lab_wire.sym} 2950 2880 0 0 {name=l289 lab=vdac}
C {lab_wire.sym} 3050 2880 2 0 {name=l290 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3400 2880 0 0 {name=X_C_XC6_m57 c_width=5u c_length=5u}
C {lab_wire.sym} 3350 2880 0 0 {name=l291 lab=vdac}
C {lab_wire.sym} 3450 2880 2 0 {name=l292 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3800 2880 0 0 {name=X_C_XC6_m58 c_width=5u c_length=5u}
C {lab_wire.sym} 3750 2880 0 0 {name=l293 lab=vdac}
C {lab_wire.sym} 3850 2880 2 0 {name=l294 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 4200 2880 0 0 {name=X_C_XC6_m59 c_width=5u c_length=5u}
C {lab_wire.sym} 4150 2880 0 0 {name=l295 lab=vdac}
C {lab_wire.sym} 4250 2880 2 0 {name=l296 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 4600 2880 0 0 {name=X_C_XC6_m60 c_width=5u c_length=5u}
C {lab_wire.sym} 4550 2880 0 0 {name=l297 lab=vdac}
C {lab_wire.sym} 4650 2880 2 0 {name=l298 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5000 2880 0 0 {name=X_C_XC6_m61 c_width=5u c_length=5u}
C {lab_wire.sym} 4950 2880 0 0 {name=l299 lab=vdac}
C {lab_wire.sym} 5050 2880 2 0 {name=l300 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5400 2880 0 0 {name=X_C_XC6_m62 c_width=5u c_length=5u}
C {lab_wire.sym} 5350 2880 0 0 {name=l301 lab=vdac}
C {lab_wire.sym} 5450 2880 2 0 {name=l302 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5800 2880 0 0 {name=X_C_XC6_m63 c_width=5u c_length=5u}
C {lab_wire.sym} 5750 2880 0 0 {name=l303 lab=vdac}
C {lab_wire.sym} 5850 2880 2 0 {name=l304 lab=bot6}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 6200 2880 0 0 {name=X_C_XC7_m0 c_width=5u c_length=5u}
C {lab_wire.sym} 6150 2880 0 0 {name=l305 lab=vdac}
C {lab_wire.sym} 6250 2880 2 0 {name=l306 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 200 3080 0 0 {name=X_C_XC7_m1 c_width=5u c_length=5u}
C {lab_wire.sym} 150 3080 0 0 {name=l307 lab=vdac}
C {lab_wire.sym} 250 3080 2 0 {name=l308 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 600 3080 0 0 {name=X_C_XC7_m2 c_width=5u c_length=5u}
C {lab_wire.sym} 550 3080 0 0 {name=l309 lab=vdac}
C {lab_wire.sym} 650 3080 2 0 {name=l310 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1000 3080 0 0 {name=X_C_XC7_m3 c_width=5u c_length=5u}
C {lab_wire.sym} 950 3080 0 0 {name=l311 lab=vdac}
C {lab_wire.sym} 1050 3080 2 0 {name=l312 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1400 3080 0 0 {name=X_C_XC7_m4 c_width=5u c_length=5u}
C {lab_wire.sym} 1350 3080 0 0 {name=l313 lab=vdac}
C {lab_wire.sym} 1450 3080 2 0 {name=l314 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1800 3080 0 0 {name=X_C_XC7_m5 c_width=5u c_length=5u}
C {lab_wire.sym} 1750 3080 0 0 {name=l315 lab=vdac}
C {lab_wire.sym} 1850 3080 2 0 {name=l316 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 2200 3080 0 0 {name=X_C_XC7_m6 c_width=5u c_length=5u}
C {lab_wire.sym} 2150 3080 0 0 {name=l317 lab=vdac}
C {lab_wire.sym} 2250 3080 2 0 {name=l318 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 2600 3080 0 0 {name=X_C_XC7_m7 c_width=5u c_length=5u}
C {lab_wire.sym} 2550 3080 0 0 {name=l319 lab=vdac}
C {lab_wire.sym} 2650 3080 2 0 {name=l320 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3000 3080 0 0 {name=X_C_XC7_m8 c_width=5u c_length=5u}
C {lab_wire.sym} 2950 3080 0 0 {name=l321 lab=vdac}
C {lab_wire.sym} 3050 3080 2 0 {name=l322 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3400 3080 0 0 {name=X_C_XC7_m9 c_width=5u c_length=5u}
C {lab_wire.sym} 3350 3080 0 0 {name=l323 lab=vdac}
C {lab_wire.sym} 3450 3080 2 0 {name=l324 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3800 3080 0 0 {name=X_C_XC7_m10 c_width=5u c_length=5u}
C {lab_wire.sym} 3750 3080 0 0 {name=l325 lab=vdac}
C {lab_wire.sym} 3850 3080 2 0 {name=l326 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 4200 3080 0 0 {name=X_C_XC7_m11 c_width=5u c_length=5u}
C {lab_wire.sym} 4150 3080 0 0 {name=l327 lab=vdac}
C {lab_wire.sym} 4250 3080 2 0 {name=l328 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 4600 3080 0 0 {name=X_C_XC7_m12 c_width=5u c_length=5u}
C {lab_wire.sym} 4550 3080 0 0 {name=l329 lab=vdac}
C {lab_wire.sym} 4650 3080 2 0 {name=l330 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5000 3080 0 0 {name=X_C_XC7_m13 c_width=5u c_length=5u}
C {lab_wire.sym} 4950 3080 0 0 {name=l331 lab=vdac}
C {lab_wire.sym} 5050 3080 2 0 {name=l332 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5400 3080 0 0 {name=X_C_XC7_m14 c_width=5u c_length=5u}
C {lab_wire.sym} 5350 3080 0 0 {name=l333 lab=vdac}
C {lab_wire.sym} 5450 3080 2 0 {name=l334 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5800 3080 0 0 {name=X_C_XC7_m15 c_width=5u c_length=5u}
C {lab_wire.sym} 5750 3080 0 0 {name=l335 lab=vdac}
C {lab_wire.sym} 5850 3080 2 0 {name=l336 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 6200 3080 0 0 {name=X_C_XC7_m16 c_width=5u c_length=5u}
C {lab_wire.sym} 6150 3080 0 0 {name=l337 lab=vdac}
C {lab_wire.sym} 6250 3080 2 0 {name=l338 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 200 3280 0 0 {name=X_C_XC7_m17 c_width=5u c_length=5u}
C {lab_wire.sym} 150 3280 0 0 {name=l339 lab=vdac}
C {lab_wire.sym} 250 3280 2 0 {name=l340 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 600 3280 0 0 {name=X_C_XC7_m18 c_width=5u c_length=5u}
C {lab_wire.sym} 550 3280 0 0 {name=l341 lab=vdac}
C {lab_wire.sym} 650 3280 2 0 {name=l342 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1000 3280 0 0 {name=X_C_XC7_m19 c_width=5u c_length=5u}
C {lab_wire.sym} 950 3280 0 0 {name=l343 lab=vdac}
C {lab_wire.sym} 1050 3280 2 0 {name=l344 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1400 3280 0 0 {name=X_C_XC7_m20 c_width=5u c_length=5u}
C {lab_wire.sym} 1350 3280 0 0 {name=l345 lab=vdac}
C {lab_wire.sym} 1450 3280 2 0 {name=l346 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1800 3280 0 0 {name=X_C_XC7_m21 c_width=5u c_length=5u}
C {lab_wire.sym} 1750 3280 0 0 {name=l347 lab=vdac}
C {lab_wire.sym} 1850 3280 2 0 {name=l348 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 2200 3280 0 0 {name=X_C_XC7_m22 c_width=5u c_length=5u}
C {lab_wire.sym} 2150 3280 0 0 {name=l349 lab=vdac}
C {lab_wire.sym} 2250 3280 2 0 {name=l350 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 2600 3280 0 0 {name=X_C_XC7_m23 c_width=5u c_length=5u}
C {lab_wire.sym} 2550 3280 0 0 {name=l351 lab=vdac}
C {lab_wire.sym} 2650 3280 2 0 {name=l352 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3000 3280 0 0 {name=X_C_XC7_m24 c_width=5u c_length=5u}
C {lab_wire.sym} 2950 3280 0 0 {name=l353 lab=vdac}
C {lab_wire.sym} 3050 3280 2 0 {name=l354 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3400 3280 0 0 {name=X_C_XC7_m25 c_width=5u c_length=5u}
C {lab_wire.sym} 3350 3280 0 0 {name=l355 lab=vdac}
C {lab_wire.sym} 3450 3280 2 0 {name=l356 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3800 3280 0 0 {name=X_C_XC7_m26 c_width=5u c_length=5u}
C {lab_wire.sym} 3750 3280 0 0 {name=l357 lab=vdac}
C {lab_wire.sym} 3850 3280 2 0 {name=l358 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 4200 3280 0 0 {name=X_C_XC7_m27 c_width=5u c_length=5u}
C {lab_wire.sym} 4150 3280 0 0 {name=l359 lab=vdac}
C {lab_wire.sym} 4250 3280 2 0 {name=l360 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 4600 3280 0 0 {name=X_C_XC7_m28 c_width=5u c_length=5u}
C {lab_wire.sym} 4550 3280 0 0 {name=l361 lab=vdac}
C {lab_wire.sym} 4650 3280 2 0 {name=l362 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5000 3280 0 0 {name=X_C_XC7_m29 c_width=5u c_length=5u}
C {lab_wire.sym} 4950 3280 0 0 {name=l363 lab=vdac}
C {lab_wire.sym} 5050 3280 2 0 {name=l364 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5400 3280 0 0 {name=X_C_XC7_m30 c_width=5u c_length=5u}
C {lab_wire.sym} 5350 3280 0 0 {name=l365 lab=vdac}
C {lab_wire.sym} 5450 3280 2 0 {name=l366 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5800 3280 0 0 {name=X_C_XC7_m31 c_width=5u c_length=5u}
C {lab_wire.sym} 5750 3280 0 0 {name=l367 lab=vdac}
C {lab_wire.sym} 5850 3280 2 0 {name=l368 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 6200 3280 0 0 {name=X_C_XC7_m32 c_width=5u c_length=5u}
C {lab_wire.sym} 6150 3280 0 0 {name=l369 lab=vdac}
C {lab_wire.sym} 6250 3280 2 0 {name=l370 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 200 3480 0 0 {name=X_C_XC7_m33 c_width=5u c_length=5u}
C {lab_wire.sym} 150 3480 0 0 {name=l371 lab=vdac}
C {lab_wire.sym} 250 3480 2 0 {name=l372 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 600 3480 0 0 {name=X_C_XC7_m34 c_width=5u c_length=5u}
C {lab_wire.sym} 550 3480 0 0 {name=l373 lab=vdac}
C {lab_wire.sym} 650 3480 2 0 {name=l374 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1000 3480 0 0 {name=X_C_XC7_m35 c_width=5u c_length=5u}
C {lab_wire.sym} 950 3480 0 0 {name=l375 lab=vdac}
C {lab_wire.sym} 1050 3480 2 0 {name=l376 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1400 3480 0 0 {name=X_C_XC7_m36 c_width=5u c_length=5u}
C {lab_wire.sym} 1350 3480 0 0 {name=l377 lab=vdac}
C {lab_wire.sym} 1450 3480 2 0 {name=l378 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1800 3480 0 0 {name=X_C_XC7_m37 c_width=5u c_length=5u}
C {lab_wire.sym} 1750 3480 0 0 {name=l379 lab=vdac}
C {lab_wire.sym} 1850 3480 2 0 {name=l380 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 2200 3480 0 0 {name=X_C_XC7_m38 c_width=5u c_length=5u}
C {lab_wire.sym} 2150 3480 0 0 {name=l381 lab=vdac}
C {lab_wire.sym} 2250 3480 2 0 {name=l382 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 2600 3480 0 0 {name=X_C_XC7_m39 c_width=5u c_length=5u}
C {lab_wire.sym} 2550 3480 0 0 {name=l383 lab=vdac}
C {lab_wire.sym} 2650 3480 2 0 {name=l384 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3000 3480 0 0 {name=X_C_XC7_m40 c_width=5u c_length=5u}
C {lab_wire.sym} 2950 3480 0 0 {name=l385 lab=vdac}
C {lab_wire.sym} 3050 3480 2 0 {name=l386 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3400 3480 0 0 {name=X_C_XC7_m41 c_width=5u c_length=5u}
C {lab_wire.sym} 3350 3480 0 0 {name=l387 lab=vdac}
C {lab_wire.sym} 3450 3480 2 0 {name=l388 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3800 3480 0 0 {name=X_C_XC7_m42 c_width=5u c_length=5u}
C {lab_wire.sym} 3750 3480 0 0 {name=l389 lab=vdac}
C {lab_wire.sym} 3850 3480 2 0 {name=l390 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 4200 3480 0 0 {name=X_C_XC7_m43 c_width=5u c_length=5u}
C {lab_wire.sym} 4150 3480 0 0 {name=l391 lab=vdac}
C {lab_wire.sym} 4250 3480 2 0 {name=l392 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 4600 3480 0 0 {name=X_C_XC7_m44 c_width=5u c_length=5u}
C {lab_wire.sym} 4550 3480 0 0 {name=l393 lab=vdac}
C {lab_wire.sym} 4650 3480 2 0 {name=l394 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5000 3480 0 0 {name=X_C_XC7_m45 c_width=5u c_length=5u}
C {lab_wire.sym} 4950 3480 0 0 {name=l395 lab=vdac}
C {lab_wire.sym} 5050 3480 2 0 {name=l396 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5400 3480 0 0 {name=X_C_XC7_m46 c_width=5u c_length=5u}
C {lab_wire.sym} 5350 3480 0 0 {name=l397 lab=vdac}
C {lab_wire.sym} 5450 3480 2 0 {name=l398 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5800 3480 0 0 {name=X_C_XC7_m47 c_width=5u c_length=5u}
C {lab_wire.sym} 5750 3480 0 0 {name=l399 lab=vdac}
C {lab_wire.sym} 5850 3480 2 0 {name=l400 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 6200 3480 0 0 {name=X_C_XC7_m48 c_width=5u c_length=5u}
C {lab_wire.sym} 6150 3480 0 0 {name=l401 lab=vdac}
C {lab_wire.sym} 6250 3480 2 0 {name=l402 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 200 3680 0 0 {name=X_C_XC7_m49 c_width=5u c_length=5u}
C {lab_wire.sym} 150 3680 0 0 {name=l403 lab=vdac}
C {lab_wire.sym} 250 3680 2 0 {name=l404 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 600 3680 0 0 {name=X_C_XC7_m50 c_width=5u c_length=5u}
C {lab_wire.sym} 550 3680 0 0 {name=l405 lab=vdac}
C {lab_wire.sym} 650 3680 2 0 {name=l406 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1000 3680 0 0 {name=X_C_XC7_m51 c_width=5u c_length=5u}
C {lab_wire.sym} 950 3680 0 0 {name=l407 lab=vdac}
C {lab_wire.sym} 1050 3680 2 0 {name=l408 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1400 3680 0 0 {name=X_C_XC7_m52 c_width=5u c_length=5u}
C {lab_wire.sym} 1350 3680 0 0 {name=l409 lab=vdac}
C {lab_wire.sym} 1450 3680 2 0 {name=l410 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1800 3680 0 0 {name=X_C_XC7_m53 c_width=5u c_length=5u}
C {lab_wire.sym} 1750 3680 0 0 {name=l411 lab=vdac}
C {lab_wire.sym} 1850 3680 2 0 {name=l412 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 2200 3680 0 0 {name=X_C_XC7_m54 c_width=5u c_length=5u}
C {lab_wire.sym} 2150 3680 0 0 {name=l413 lab=vdac}
C {lab_wire.sym} 2250 3680 2 0 {name=l414 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 2600 3680 0 0 {name=X_C_XC7_m55 c_width=5u c_length=5u}
C {lab_wire.sym} 2550 3680 0 0 {name=l415 lab=vdac}
C {lab_wire.sym} 2650 3680 2 0 {name=l416 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3000 3680 0 0 {name=X_C_XC7_m56 c_width=5u c_length=5u}
C {lab_wire.sym} 2950 3680 0 0 {name=l417 lab=vdac}
C {lab_wire.sym} 3050 3680 2 0 {name=l418 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3400 3680 0 0 {name=X_C_XC7_m57 c_width=5u c_length=5u}
C {lab_wire.sym} 3350 3680 0 0 {name=l419 lab=vdac}
C {lab_wire.sym} 3450 3680 2 0 {name=l420 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3800 3680 0 0 {name=X_C_XC7_m58 c_width=5u c_length=5u}
C {lab_wire.sym} 3750 3680 0 0 {name=l421 lab=vdac}
C {lab_wire.sym} 3850 3680 2 0 {name=l422 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 4200 3680 0 0 {name=X_C_XC7_m59 c_width=5u c_length=5u}
C {lab_wire.sym} 4150 3680 0 0 {name=l423 lab=vdac}
C {lab_wire.sym} 4250 3680 2 0 {name=l424 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 4600 3680 0 0 {name=X_C_XC7_m60 c_width=5u c_length=5u}
C {lab_wire.sym} 4550 3680 0 0 {name=l425 lab=vdac}
C {lab_wire.sym} 4650 3680 2 0 {name=l426 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5000 3680 0 0 {name=X_C_XC7_m61 c_width=5u c_length=5u}
C {lab_wire.sym} 4950 3680 0 0 {name=l427 lab=vdac}
C {lab_wire.sym} 5050 3680 2 0 {name=l428 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5400 3680 0 0 {name=X_C_XC7_m62 c_width=5u c_length=5u}
C {lab_wire.sym} 5350 3680 0 0 {name=l429 lab=vdac}
C {lab_wire.sym} 5450 3680 2 0 {name=l430 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5800 3680 0 0 {name=X_C_XC7_m63 c_width=5u c_length=5u}
C {lab_wire.sym} 5750 3680 0 0 {name=l431 lab=vdac}
C {lab_wire.sym} 5850 3680 2 0 {name=l432 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 6200 3680 0 0 {name=X_C_XC7_m64 c_width=5u c_length=5u}
C {lab_wire.sym} 6150 3680 0 0 {name=l433 lab=vdac}
C {lab_wire.sym} 6250 3680 2 0 {name=l434 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 200 3880 0 0 {name=X_C_XC7_m65 c_width=5u c_length=5u}
C {lab_wire.sym} 150 3880 0 0 {name=l435 lab=vdac}
C {lab_wire.sym} 250 3880 2 0 {name=l436 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 600 3880 0 0 {name=X_C_XC7_m66 c_width=5u c_length=5u}
C {lab_wire.sym} 550 3880 0 0 {name=l437 lab=vdac}
C {lab_wire.sym} 650 3880 2 0 {name=l438 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1000 3880 0 0 {name=X_C_XC7_m67 c_width=5u c_length=5u}
C {lab_wire.sym} 950 3880 0 0 {name=l439 lab=vdac}
C {lab_wire.sym} 1050 3880 2 0 {name=l440 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1400 3880 0 0 {name=X_C_XC7_m68 c_width=5u c_length=5u}
C {lab_wire.sym} 1350 3880 0 0 {name=l441 lab=vdac}
C {lab_wire.sym} 1450 3880 2 0 {name=l442 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1800 3880 0 0 {name=X_C_XC7_m69 c_width=5u c_length=5u}
C {lab_wire.sym} 1750 3880 0 0 {name=l443 lab=vdac}
C {lab_wire.sym} 1850 3880 2 0 {name=l444 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 2200 3880 0 0 {name=X_C_XC7_m70 c_width=5u c_length=5u}
C {lab_wire.sym} 2150 3880 0 0 {name=l445 lab=vdac}
C {lab_wire.sym} 2250 3880 2 0 {name=l446 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 2600 3880 0 0 {name=X_C_XC7_m71 c_width=5u c_length=5u}
C {lab_wire.sym} 2550 3880 0 0 {name=l447 lab=vdac}
C {lab_wire.sym} 2650 3880 2 0 {name=l448 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3000 3880 0 0 {name=X_C_XC7_m72 c_width=5u c_length=5u}
C {lab_wire.sym} 2950 3880 0 0 {name=l449 lab=vdac}
C {lab_wire.sym} 3050 3880 2 0 {name=l450 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3400 3880 0 0 {name=X_C_XC7_m73 c_width=5u c_length=5u}
C {lab_wire.sym} 3350 3880 0 0 {name=l451 lab=vdac}
C {lab_wire.sym} 3450 3880 2 0 {name=l452 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3800 3880 0 0 {name=X_C_XC7_m74 c_width=5u c_length=5u}
C {lab_wire.sym} 3750 3880 0 0 {name=l453 lab=vdac}
C {lab_wire.sym} 3850 3880 2 0 {name=l454 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 4200 3880 0 0 {name=X_C_XC7_m75 c_width=5u c_length=5u}
C {lab_wire.sym} 4150 3880 0 0 {name=l455 lab=vdac}
C {lab_wire.sym} 4250 3880 2 0 {name=l456 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 4600 3880 0 0 {name=X_C_XC7_m76 c_width=5u c_length=5u}
C {lab_wire.sym} 4550 3880 0 0 {name=l457 lab=vdac}
C {lab_wire.sym} 4650 3880 2 0 {name=l458 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5000 3880 0 0 {name=X_C_XC7_m77 c_width=5u c_length=5u}
C {lab_wire.sym} 4950 3880 0 0 {name=l459 lab=vdac}
C {lab_wire.sym} 5050 3880 2 0 {name=l460 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5400 3880 0 0 {name=X_C_XC7_m78 c_width=5u c_length=5u}
C {lab_wire.sym} 5350 3880 0 0 {name=l461 lab=vdac}
C {lab_wire.sym} 5450 3880 2 0 {name=l462 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5800 3880 0 0 {name=X_C_XC7_m79 c_width=5u c_length=5u}
C {lab_wire.sym} 5750 3880 0 0 {name=l463 lab=vdac}
C {lab_wire.sym} 5850 3880 2 0 {name=l464 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 6200 3880 0 0 {name=X_C_XC7_m80 c_width=5u c_length=5u}
C {lab_wire.sym} 6150 3880 0 0 {name=l465 lab=vdac}
C {lab_wire.sym} 6250 3880 2 0 {name=l466 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 200 4080 0 0 {name=X_C_XC7_m81 c_width=5u c_length=5u}
C {lab_wire.sym} 150 4080 0 0 {name=l467 lab=vdac}
C {lab_wire.sym} 250 4080 2 0 {name=l468 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 600 4080 0 0 {name=X_C_XC7_m82 c_width=5u c_length=5u}
C {lab_wire.sym} 550 4080 0 0 {name=l469 lab=vdac}
C {lab_wire.sym} 650 4080 2 0 {name=l470 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1000 4080 0 0 {name=X_C_XC7_m83 c_width=5u c_length=5u}
C {lab_wire.sym} 950 4080 0 0 {name=l471 lab=vdac}
C {lab_wire.sym} 1050 4080 2 0 {name=l472 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1400 4080 0 0 {name=X_C_XC7_m84 c_width=5u c_length=5u}
C {lab_wire.sym} 1350 4080 0 0 {name=l473 lab=vdac}
C {lab_wire.sym} 1450 4080 2 0 {name=l474 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1800 4080 0 0 {name=X_C_XC7_m85 c_width=5u c_length=5u}
C {lab_wire.sym} 1750 4080 0 0 {name=l475 lab=vdac}
C {lab_wire.sym} 1850 4080 2 0 {name=l476 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 2200 4080 0 0 {name=X_C_XC7_m86 c_width=5u c_length=5u}
C {lab_wire.sym} 2150 4080 0 0 {name=l477 lab=vdac}
C {lab_wire.sym} 2250 4080 2 0 {name=l478 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 2600 4080 0 0 {name=X_C_XC7_m87 c_width=5u c_length=5u}
C {lab_wire.sym} 2550 4080 0 0 {name=l479 lab=vdac}
C {lab_wire.sym} 2650 4080 2 0 {name=l480 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3000 4080 0 0 {name=X_C_XC7_m88 c_width=5u c_length=5u}
C {lab_wire.sym} 2950 4080 0 0 {name=l481 lab=vdac}
C {lab_wire.sym} 3050 4080 2 0 {name=l482 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3400 4080 0 0 {name=X_C_XC7_m89 c_width=5u c_length=5u}
C {lab_wire.sym} 3350 4080 0 0 {name=l483 lab=vdac}
C {lab_wire.sym} 3450 4080 2 0 {name=l484 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3800 4080 0 0 {name=X_C_XC7_m90 c_width=5u c_length=5u}
C {lab_wire.sym} 3750 4080 0 0 {name=l485 lab=vdac}
C {lab_wire.sym} 3850 4080 2 0 {name=l486 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 4200 4080 0 0 {name=X_C_XC7_m91 c_width=5u c_length=5u}
C {lab_wire.sym} 4150 4080 0 0 {name=l487 lab=vdac}
C {lab_wire.sym} 4250 4080 2 0 {name=l488 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 4600 4080 0 0 {name=X_C_XC7_m92 c_width=5u c_length=5u}
C {lab_wire.sym} 4550 4080 0 0 {name=l489 lab=vdac}
C {lab_wire.sym} 4650 4080 2 0 {name=l490 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5000 4080 0 0 {name=X_C_XC7_m93 c_width=5u c_length=5u}
C {lab_wire.sym} 4950 4080 0 0 {name=l491 lab=vdac}
C {lab_wire.sym} 5050 4080 2 0 {name=l492 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5400 4080 0 0 {name=X_C_XC7_m94 c_width=5u c_length=5u}
C {lab_wire.sym} 5350 4080 0 0 {name=l493 lab=vdac}
C {lab_wire.sym} 5450 4080 2 0 {name=l494 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5800 4080 0 0 {name=X_C_XC7_m95 c_width=5u c_length=5u}
C {lab_wire.sym} 5750 4080 0 0 {name=l495 lab=vdac}
C {lab_wire.sym} 5850 4080 2 0 {name=l496 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 6200 4080 0 0 {name=X_C_XC7_m96 c_width=5u c_length=5u}
C {lab_wire.sym} 6150 4080 0 0 {name=l497 lab=vdac}
C {lab_wire.sym} 6250 4080 2 0 {name=l498 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 200 4280 0 0 {name=X_C_XC7_m97 c_width=5u c_length=5u}
C {lab_wire.sym} 150 4280 0 0 {name=l499 lab=vdac}
C {lab_wire.sym} 250 4280 2 0 {name=l500 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 600 4280 0 0 {name=X_C_XC7_m98 c_width=5u c_length=5u}
C {lab_wire.sym} 550 4280 0 0 {name=l501 lab=vdac}
C {lab_wire.sym} 650 4280 2 0 {name=l502 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1000 4280 0 0 {name=X_C_XC7_m99 c_width=5u c_length=5u}
C {lab_wire.sym} 950 4280 0 0 {name=l503 lab=vdac}
C {lab_wire.sym} 1050 4280 2 0 {name=l504 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1400 4280 0 0 {name=X_C_XC7_m100 c_width=5u c_length=5u}
C {lab_wire.sym} 1350 4280 0 0 {name=l505 lab=vdac}
C {lab_wire.sym} 1450 4280 2 0 {name=l506 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1800 4280 0 0 {name=X_C_XC7_m101 c_width=5u c_length=5u}
C {lab_wire.sym} 1750 4280 0 0 {name=l507 lab=vdac}
C {lab_wire.sym} 1850 4280 2 0 {name=l508 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 2200 4280 0 0 {name=X_C_XC7_m102 c_width=5u c_length=5u}
C {lab_wire.sym} 2150 4280 0 0 {name=l509 lab=vdac}
C {lab_wire.sym} 2250 4280 2 0 {name=l510 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 2600 4280 0 0 {name=X_C_XC7_m103 c_width=5u c_length=5u}
C {lab_wire.sym} 2550 4280 0 0 {name=l511 lab=vdac}
C {lab_wire.sym} 2650 4280 2 0 {name=l512 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3000 4280 0 0 {name=X_C_XC7_m104 c_width=5u c_length=5u}
C {lab_wire.sym} 2950 4280 0 0 {name=l513 lab=vdac}
C {lab_wire.sym} 3050 4280 2 0 {name=l514 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3400 4280 0 0 {name=X_C_XC7_m105 c_width=5u c_length=5u}
C {lab_wire.sym} 3350 4280 0 0 {name=l515 lab=vdac}
C {lab_wire.sym} 3450 4280 2 0 {name=l516 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3800 4280 0 0 {name=X_C_XC7_m106 c_width=5u c_length=5u}
C {lab_wire.sym} 3750 4280 0 0 {name=l517 lab=vdac}
C {lab_wire.sym} 3850 4280 2 0 {name=l518 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 4200 4280 0 0 {name=X_C_XC7_m107 c_width=5u c_length=5u}
C {lab_wire.sym} 4150 4280 0 0 {name=l519 lab=vdac}
C {lab_wire.sym} 4250 4280 2 0 {name=l520 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 4600 4280 0 0 {name=X_C_XC7_m108 c_width=5u c_length=5u}
C {lab_wire.sym} 4550 4280 0 0 {name=l521 lab=vdac}
C {lab_wire.sym} 4650 4280 2 0 {name=l522 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5000 4280 0 0 {name=X_C_XC7_m109 c_width=5u c_length=5u}
C {lab_wire.sym} 4950 4280 0 0 {name=l523 lab=vdac}
C {lab_wire.sym} 5050 4280 2 0 {name=l524 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5400 4280 0 0 {name=X_C_XC7_m110 c_width=5u c_length=5u}
C {lab_wire.sym} 5350 4280 0 0 {name=l525 lab=vdac}
C {lab_wire.sym} 5450 4280 2 0 {name=l526 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5800 4280 0 0 {name=X_C_XC7_m111 c_width=5u c_length=5u}
C {lab_wire.sym} 5750 4280 0 0 {name=l527 lab=vdac}
C {lab_wire.sym} 5850 4280 2 0 {name=l528 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 6200 4280 0 0 {name=X_C_XC7_m112 c_width=5u c_length=5u}
C {lab_wire.sym} 6150 4280 0 0 {name=l529 lab=vdac}
C {lab_wire.sym} 6250 4280 2 0 {name=l530 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 200 4480 0 0 {name=X_C_XC7_m113 c_width=5u c_length=5u}
C {lab_wire.sym} 150 4480 0 0 {name=l531 lab=vdac}
C {lab_wire.sym} 250 4480 2 0 {name=l532 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 600 4480 0 0 {name=X_C_XC7_m114 c_width=5u c_length=5u}
C {lab_wire.sym} 550 4480 0 0 {name=l533 lab=vdac}
C {lab_wire.sym} 650 4480 2 0 {name=l534 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1000 4480 0 0 {name=X_C_XC7_m115 c_width=5u c_length=5u}
C {lab_wire.sym} 950 4480 0 0 {name=l535 lab=vdac}
C {lab_wire.sym} 1050 4480 2 0 {name=l536 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1400 4480 0 0 {name=X_C_XC7_m116 c_width=5u c_length=5u}
C {lab_wire.sym} 1350 4480 0 0 {name=l537 lab=vdac}
C {lab_wire.sym} 1450 4480 2 0 {name=l538 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 1800 4480 0 0 {name=X_C_XC7_m117 c_width=5u c_length=5u}
C {lab_wire.sym} 1750 4480 0 0 {name=l539 lab=vdac}
C {lab_wire.sym} 1850 4480 2 0 {name=l540 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 2200 4480 0 0 {name=X_C_XC7_m118 c_width=5u c_length=5u}
C {lab_wire.sym} 2150 4480 0 0 {name=l541 lab=vdac}
C {lab_wire.sym} 2250 4480 2 0 {name=l542 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 2600 4480 0 0 {name=X_C_XC7_m119 c_width=5u c_length=5u}
C {lab_wire.sym} 2550 4480 0 0 {name=l543 lab=vdac}
C {lab_wire.sym} 2650 4480 2 0 {name=l544 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3000 4480 0 0 {name=X_C_XC7_m120 c_width=5u c_length=5u}
C {lab_wire.sym} 2950 4480 0 0 {name=l545 lab=vdac}
C {lab_wire.sym} 3050 4480 2 0 {name=l546 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3400 4480 0 0 {name=X_C_XC7_m121 c_width=5u c_length=5u}
C {lab_wire.sym} 3350 4480 0 0 {name=l547 lab=vdac}
C {lab_wire.sym} 3450 4480 2 0 {name=l548 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 3800 4480 0 0 {name=X_C_XC7_m122 c_width=5u c_length=5u}
C {lab_wire.sym} 3750 4480 0 0 {name=l549 lab=vdac}
C {lab_wire.sym} 3850 4480 2 0 {name=l550 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 4200 4480 0 0 {name=X_C_XC7_m123 c_width=5u c_length=5u}
C {lab_wire.sym} 4150 4480 0 0 {name=l551 lab=vdac}
C {lab_wire.sym} 4250 4480 2 0 {name=l552 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 4600 4480 0 0 {name=X_C_XC7_m124 c_width=5u c_length=5u}
C {lab_wire.sym} 4550 4480 0 0 {name=l553 lab=vdac}
C {lab_wire.sym} 4650 4480 2 0 {name=l554 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5000 4480 0 0 {name=X_C_XC7_m125 c_width=5u c_length=5u}
C {lab_wire.sym} 4950 4480 0 0 {name=l555 lab=vdac}
C {lab_wire.sym} 5050 4480 2 0 {name=l556 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5400 4480 0 0 {name=X_C_XC7_m126 c_width=5u c_length=5u}
C {lab_wire.sym} 5350 4480 0 0 {name=l557 lab=vdac}
C {lab_wire.sym} 5450 4480 2 0 {name=l558 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 5800 4480 0 0 {name=X_C_XC7_m127 c_width=5u c_length=5u}
C {lab_wire.sym} 5750 4480 0 0 {name=l559 lab=vdac}
C {lab_wire.sym} 5850 4480 2 0 {name=l560 lab=bot7}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 6200 4480 0 0 {name=X_C_XC8 c_width=5u c_length=5u}
C {lab_wire.sym} 6150 4480 0 0 {name=l561 lab=vss}
C {lab_wire.sym} 6250 4480 2 0 {name=l562 lab=vss}
L 4 0 4620 400 4620 {}
