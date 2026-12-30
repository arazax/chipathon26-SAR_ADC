v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
L 4 0 -30 600 -30 {}
T {io_secondary_5p0} 0 0 0 0 0.6 0.6 {}
T {GF180MCU D   /   4 ports   /   9 instances} 0 60 0 0 0.32 0.32 {layer=7}
C {iopin.sym} 160 160 0 0 {name=p0 lab=ASIG5V}
C {iopin.sym} 160 200 0 0 {name=p1 lab=to_gate}
C {iopin.sym} 160 240 0 0 {name=p2 lab=VDD}
C {iopin.sym} 160 280 0 0 {name=p3 lab=VSS}
T {Analog input clamps and series resistor} 0 380 0 0 0.4 0.4 {layer=7}
L 4 0 420 1600 420 {}
C {sar_adc/devices/diode_nd2ps_06v0.sym} 200 560 0 0 {name=D1 area=100p pj=40u}
C {lab_wire.sym} 150 560 0 0 {name=l1 lab=VSS}
C {lab_wire.sym} 250 560 2 0 {name=l2 lab=to_gate}
C {sar_adc/devices/diode_nd2ps_06v0.sym} 600 560 0 0 {name=D2 area=100p pj=40u}
C {lab_wire.sym} 550 560 0 0 {name=l3 lab=VSS}
C {lab_wire.sym} 650 560 2 0 {name=l4 lab=to_gate}
C {sar_adc/devices/diode_nd2ps_06v0.sym} 1000 560 0 0 {name=D3 area=100p pj=40u}
C {lab_wire.sym} 950 560 0 0 {name=l5 lab=VSS}
C {lab_wire.sym} 1050 560 2 0 {name=l6 lab=to_gate}
C {sar_adc/devices/diode_nd2ps_06v0.sym} 1400 560 0 0 {name=D4 area=100p pj=40u}
C {lab_wire.sym} 1350 560 0 0 {name=l7 lab=VSS}
C {lab_wire.sym} 1450 560 2 0 {name=l8 lab=to_gate}
C {sar_adc/devices/diode_pd2nw_06v0.sym} 200 760 0 0 {name=D5 area=100p pj=40u}
C {lab_wire.sym} 150 760 0 0 {name=l9 lab=to_gate}
C {lab_wire.sym} 250 760 2 0 {name=l10 lab=VDD}
C {sar_adc/devices/diode_pd2nw_06v0.sym} 600 760 0 0 {name=D6 area=100p pj=40u}
C {lab_wire.sym} 550 760 0 0 {name=l11 lab=to_gate}
C {lab_wire.sym} 650 760 2 0 {name=l12 lab=VDD}
C {sar_adc/devices/diode_pd2nw_06v0.sym} 1000 760 0 0 {name=D7 area=100p pj=40u}
C {lab_wire.sym} 950 760 0 0 {name=l13 lab=to_gate}
C {lab_wire.sym} 1050 760 2 0 {name=l14 lab=VDD}
C {sar_adc/devices/diode_pd2nw_06v0.sym} 1400 760 0 0 {name=D8 area=100p pj=40u}
C {lab_wire.sym} 1350 760 0 0 {name=l15 lab=to_gate}
C {lab_wire.sym} 1450 760 2 0 {name=l16 lab=VDD}
C {sar_adc/devices/ppolyf_u.sym} 200 1000 0 0 {name=XR1 r_width=40u r_length=10u}
C {lab_wire.sym} 150 1000 0 0 {name=l17 lab=to_gate}
C {lab_wire.sym} 250 1000 2 0 {name=l18 lab=ASIG5V}
C {lab_wire.sym} 250 1040 2 0 {name=l19 lab=VDD}
L 4 0 1180 400 1180 {}
