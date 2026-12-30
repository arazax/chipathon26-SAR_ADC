v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
L 4 0 -30 600 -30 {}
T {async_start_delay} 0 0 0 0 0.6 0.6 {}
T {GF180MCU D   /   4 ports   /   5 instances} 0 60 0 0 0.32 0.32 {layer=7}
C {iopin.sym} 160 160 0 0 {name=p0 lab=vdd}
C {iopin.sym} 160 200 0 0 {name=p1 lab=vss}
C {ipin.sym} 160 240 0 0 {name=p2 lab=in}
C {opin.sym} 160 280 0 0 {name=p3 lab=out}
T {Logic} 0 380 0 0 0.4 0.4 {layer=7}
L 4 0 420 1920 420 {}
C {sar_adc/blocks/async_sar/dly_inv_asym_odd.sym} 320 600 0 0 {name=x1}
C {lab_wire.sym} 480 560 2 0 {name=l1 lab=vdd}
C {lab_wire.sym} 160 600 0 0 {name=l2 lab=in}
C {lab_wire.sym} 480 600 2 0 {name=l3 lab=sd1}
C {lab_wire.sym} 480 640 2 0 {name=l4 lab=vss}
C {sar_adc/blocks/async_sar/dly_inv_asym_even.sym} 960 600 0 0 {name=x2}
C {lab_wire.sym} 1120 560 2 0 {name=l5 lab=vdd}
C {lab_wire.sym} 800 600 0 0 {name=l6 lab=sd1}
C {lab_wire.sym} 1120 600 2 0 {name=l7 lab=sd2}
C {lab_wire.sym} 1120 640 2 0 {name=l8 lab=vss}
C {sar_adc/blocks/async_sar/dly_inv_asym_odd.sym} 1600 600 0 0 {name=x3}
C {lab_wire.sym} 1760 560 2 0 {name=l9 lab=vdd}
C {lab_wire.sym} 1440 600 0 0 {name=l10 lab=sd2}
C {lab_wire.sym} 1760 600 2 0 {name=l11 lab=sd3}
C {lab_wire.sym} 1760 640 2 0 {name=l12 lab=vss}
C {sar_adc/blocks/async_sar/dly_inv_asym_even.sym} 320 880 0 0 {name=x4}
C {lab_wire.sym} 480 840 2 0 {name=l13 lab=vdd}
C {lab_wire.sym} 160 880 0 0 {name=l14 lab=sd3}
C {lab_wire.sym} 480 880 2 0 {name=l15 lab=sd4}
C {lab_wire.sym} 480 920 2 0 {name=l16 lab=vss}
C {sar_adc/blocks/async_sar/dly_inv_asym_odd.sym} 960 880 0 0 {name=x5}
C {lab_wire.sym} 1120 840 2 0 {name=l17 lab=vdd}
C {lab_wire.sym} 800 880 0 0 {name=l18 lab=sd4}
C {lab_wire.sym} 1120 880 2 0 {name=l19 lab=out}
C {lab_wire.sym} 1120 920 2 0 {name=l20 lab=vss}
L 4 0 1060 400 1060 {}
