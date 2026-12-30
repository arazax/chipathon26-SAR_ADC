v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
L 4 0 -30 600 -30 {}
T {sample_hold} 0 0 0 0 0.6 0.6 {}
T {GF180MCU D   /   5 ports   /   16 instances} 0 60 0 0 0.32 0.32 {layer=7}
C {ipin.sym} 160 160 0 0 {name=p0 lab=vin}
C {ipin.sym} 160 200 0 0 {name=p1 lab=sample_en}
C {opin.sym} 160 240 0 0 {name=p2 lab=vhold}
C {iopin.sym} 160 280 0 0 {name=p3 lab=vdd}
C {iopin.sym} 160 320 0 0 {name=p4 lab=vss}
T {PMOS} 0 420 0 0 0.4 0.4 {layer=7}
L 4 0 460 1200 460 {}
C {sar_adc/devices/pfet_03v3.sym} 200 640 0 0 {name=X_M_XM_i0p w=2u l=0.28u}
C {lab_wire.sym} 240 680 2 0 {name=l1 lab=se_b}
C {lab_wire.sym} 160 640 0 0 {name=l2 lab=sample_en}
C {lab_wire.sym} 240 600 2 0 {name=l3 lab=vdd}
C {lab_wire.sym} 240 640 2 0 {name=l4 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 600 640 0 0 {name=X_M_XM_i1p w=2u l=0.28u}
C {lab_wire.sym} 640 680 2 0 {name=l5 lab=clk_int}
C {lab_wire.sym} 560 640 0 0 {name=l6 lab=se_b}
C {lab_wire.sym} 640 600 2 0 {name=l7 lab=vdd}
C {lab_wire.sym} 640 640 2 0 {name=l8 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 1000 640 0 0 {name=X_M_XM_tgp w=2u l=0.28u}
C {lab_wire.sym} 1040 680 2 0 {name=l9 lab=clkb_int}
C {lab_wire.sym} 960 640 0 0 {name=l10 lab=vss}
C {lab_wire.sym} 1040 600 2 0 {name=l11 lab=se_b}
C {lab_wire.sym} 1040 640 2 0 {name=l12 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 200 920 0 0 {name=X_M_XM2_f0 w=2u l=0.28u}
C {lab_wire.sym} 240 960 2 0 {name=l13 lab=vin}
C {lab_wire.sym} 160 920 0 0 {name=l14 lab=clkb_int}
C {lab_wire.sym} 240 880 2 0 {name=l15 lab=vhold}
C {lab_wire.sym} 240 920 2 0 {name=l16 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 600 920 0 0 {name=X_M_XM2_f1 w=2u l=0.28u}
C {lab_wire.sym} 640 960 2 0 {name=l17 lab=vin}
C {lab_wire.sym} 560 920 0 0 {name=l18 lab=clkb_int}
C {lab_wire.sym} 640 880 2 0 {name=l19 lab=vhold}
C {lab_wire.sym} 640 920 2 0 {name=l20 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 1000 920 0 0 {name=X_M_XM2_f2 w=2u l=0.28u}
C {lab_wire.sym} 1040 960 2 0 {name=l21 lab=vin}
C {lab_wire.sym} 960 920 0 0 {name=l22 lab=clkb_int}
C {lab_wire.sym} 1040 880 2 0 {name=l23 lab=vhold}
C {lab_wire.sym} 1040 920 2 0 {name=l24 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 200 1200 0 0 {name=X_M_XM2_f3 w=2u l=0.28u}
C {lab_wire.sym} 240 1240 2 0 {name=l25 lab=vin}
C {lab_wire.sym} 160 1200 0 0 {name=l26 lab=clkb_int}
C {lab_wire.sym} 240 1160 2 0 {name=l27 lab=vhold}
C {lab_wire.sym} 240 1200 2 0 {name=l28 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 600 1200 0 0 {name=X_M_XM2d_f0 w=2u l=0.28u}
C {lab_wire.sym} 640 1240 2 0 {name=l29 lab=vhold}
C {lab_wire.sym} 560 1200 0 0 {name=l30 lab=clk_int}
C {lab_wire.sym} 640 1160 2 0 {name=l31 lab=vhold}
C {lab_wire.sym} 640 1200 2 0 {name=l32 lab=vdd}
C {sar_adc/devices/pfet_03v3.sym} 1000 1200 0 0 {name=X_M_XM2d_f1 w=2u l=0.28u}
C {lab_wire.sym} 1040 1240 2 0 {name=l33 lab=vhold}
C {lab_wire.sym} 960 1200 0 0 {name=l34 lab=clk_int}
C {lab_wire.sym} 1040 1160 2 0 {name=l35 lab=vhold}
C {lab_wire.sym} 1040 1200 2 0 {name=l36 lab=vdd}
T {NMOS} 0 1380 0 0 0.4 0.4 {layer=7}
L 4 0 1420 1200 1420 {}
C {sar_adc/devices/nfet_03v3.sym} 200 1600 0 0 {name=X_M_XM_i0n w=1u l=0.28u}
C {lab_wire.sym} 240 1560 2 0 {name=l37 lab=se_b}
C {lab_wire.sym} 160 1600 0 0 {name=l38 lab=sample_en}
C {lab_wire.sym} 240 1640 2 0 {name=l39 lab=vss}
C {lab_wire.sym} 240 1600 2 0 {name=l40 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 600 1600 0 0 {name=X_M_XM_i1n w=1.5u l=0.28u}
C {lab_wire.sym} 640 1560 2 0 {name=l41 lab=clk_int}
C {lab_wire.sym} 560 1600 0 0 {name=l42 lab=se_b}
C {lab_wire.sym} 640 1640 2 0 {name=l43 lab=vss}
C {lab_wire.sym} 640 1600 2 0 {name=l44 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 1000 1600 0 0 {name=X_M_XM_tgn w=1u l=0.28u}
C {lab_wire.sym} 1040 1560 2 0 {name=l45 lab=clkb_int}
C {lab_wire.sym} 960 1600 0 0 {name=l46 lab=vdd}
C {lab_wire.sym} 1040 1640 2 0 {name=l47 lab=se_b}
C {lab_wire.sym} 1040 1600 2 0 {name=l48 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 200 1880 0 0 {name=X_M_XM1_f0 w=2u l=0.28u}
C {lab_wire.sym} 240 1840 2 0 {name=l49 lab=vhold}
C {lab_wire.sym} 160 1880 0 0 {name=l50 lab=clk_int}
C {lab_wire.sym} 240 1920 2 0 {name=l51 lab=vin}
C {lab_wire.sym} 240 1880 2 0 {name=l52 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 600 1880 0 0 {name=X_M_XM1_f1 w=2u l=0.28u}
C {lab_wire.sym} 640 1840 2 0 {name=l53 lab=vhold}
C {lab_wire.sym} 560 1880 0 0 {name=l54 lab=clk_int}
C {lab_wire.sym} 640 1920 2 0 {name=l55 lab=vin}
C {lab_wire.sym} 640 1880 2 0 {name=l56 lab=vss}
C {sar_adc/devices/nfet_03v3.sym} 1000 1880 0 0 {name=X_M_XM1d w=2u l=0.28u}
C {lab_wire.sym} 1040 1840 2 0 {name=l57 lab=vhold}
C {lab_wire.sym} 960 1880 0 0 {name=l58 lab=clkb_int}
C {lab_wire.sym} 1040 1920 2 0 {name=l59 lab=vhold}
C {lab_wire.sym} 1040 1880 2 0 {name=l60 lab=vss}
T {Capacitors} 0 2060 0 0 0.4 0.4 {layer=7}
L 4 0 2100 400 2100 {}
C {sar_adc/devices/cap_mim_2f0_m4m5_noshield.sym} 200 2240 0 0 {name=X_C_XC2 c_width=30u c_length=25u}
C {lab_wire.sym} 150 2240 0 0 {name=l61 lab=vhold}
C {lab_wire.sym} 250 2240 2 0 {name=l62 lab=vss}
L 4 0 2380 400 2380 {}
