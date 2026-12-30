v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
C {vsource.sym} -920 100 0 0 {name=V1 value=3.3}
C {lab_wire.sym} -920 70 0 0 {name=l_vdd lab=vdd}
C {lab_wire.sym} -920 130 0 0 {name=l_gnd1 lab=vss}
C {vsource.sym} -920 200 0 0 {name=V2 value=3.3}
C {lab_wire.sym} -920 170 0 0 {name=l_vref lab=vref}
C {lab_wire.sym} -920 230 0 0 {name=l_gnd2 lab=vss}
C {vsource.sym} -920 300 0 0 {name=V3 value=1.65}
C {lab_wire.sym} -920 270 0 0 {name=l_vp lab=vin}
C {lab_wire.sym} -920 330 0 0 {name=l_gnd3 lab=vss}
C {vsource.sym} -920 400 0 0 {name=V4 value="PULSE(3.3 0 5n 0.1n 0.1n 95n 100n)"}
C {lab_wire.sym} -920 370 0 0 {name=l_start lab=start}
C {lab_wire.sym} -920 430 0 0 {name=l_gnd4 lab=vss}
C {sar_adc/sar_adc_top.sym} 100 300 0 0 {name=x1}
C {lab_wire.sym} -120 -660 0 0 {name=l_dut_0 lab=done}
C {lab_wire.sym} -120 -620 0 0 {name=l_dut_1 lab=done_CS}
C {lab_wire.sym} -120 -580 0 0 {name=l_dut_2 lab=done_IE}
C {lab_wire.sym} -120 -540 0 0 {name=l_dut_3 lab=done_IN}
C {lab_wire.sym} -550 -540 2 0 {name=l_nc_3 lab=done_IN}
C {noconn.sym} -550 -540 0 0 {name=nc_3}
C {lab_wire.sym} -120 -500 0 0 {name=l_dut_4 lab=done_OE}
C {lab_wire.sym} -120 -460 0 0 {name=l_dut_5 lab=done_PD}
C {lab_wire.sym} -120 -420 0 0 {name=l_dut_6 lab=done_PDRV0}
C {lab_wire.sym} -120 -380 0 0 {name=l_dut_7 lab=done_PDRV1}
C {lab_wire.sym} -120 -340 0 0 {name=l_dut_8 lab=done_PU}
C {lab_wire.sym} -120 -300 0 0 {name=l_dut_9 lab=done_SL}
C {lab_wire.sym} -120 -260 0 0 {name=l_dut_10 lab=dout[7]}
C {lab_wire.sym} -120 -220 0 0 {name=l_dut_11 lab=dout[6]}
C {lab_wire.sym} -120 -180 0 0 {name=l_dut_12 lab=dout[5]}
C {lab_wire.sym} -120 -140 0 0 {name=l_dut_13 lab=dout[4]}
C {lab_wire.sym} -120 -100 0 0 {name=l_dut_14 lab=dout[3]}
C {lab_wire.sym} -120 -60 0 0 {name=l_dut_15 lab=dout[2]}
C {lab_wire.sym} -120 -20 0 0 {name=l_dut_16 lab=dout[1]}
C {lab_wire.sym} -120 20 0 0 {name=l_dut_17 lab=dout[0]}
C {lab_wire.sym} -120 60 0 0 {name=l_dut_18 lab=dout_CS[7]}
C {lab_wire.sym} -120 100 0 0 {name=l_dut_19 lab=dout_CS[6]}
C {lab_wire.sym} -120 140 0 0 {name=l_dut_20 lab=dout_CS[5]}
C {lab_wire.sym} -120 180 0 0 {name=l_dut_21 lab=dout_CS[4]}
C {lab_wire.sym} -120 220 0 0 {name=l_dut_22 lab=dout_CS[3]}
C {lab_wire.sym} -120 260 0 0 {name=l_dut_23 lab=dout_CS[2]}
C {lab_wire.sym} -120 300 0 0 {name=l_dut_24 lab=dout_CS[1]}
C {lab_wire.sym} -120 340 0 0 {name=l_dut_25 lab=dout_CS[0]}
C {lab_wire.sym} -120 380 0 0 {name=l_dut_26 lab=dout_IE[7]}
C {lab_wire.sym} -120 420 0 0 {name=l_dut_27 lab=dout_IE[6]}
C {lab_wire.sym} -120 460 0 0 {name=l_dut_28 lab=dout_IE[5]}
C {lab_wire.sym} -120 500 0 0 {name=l_dut_29 lab=dout_IE[4]}
C {lab_wire.sym} -120 540 0 0 {name=l_dut_30 lab=dout_IE[3]}
C {lab_wire.sym} -120 580 0 0 {name=l_dut_31 lab=dout_IE[2]}
C {lab_wire.sym} -120 620 0 0 {name=l_dut_32 lab=dout_IE[1]}
C {lab_wire.sym} -120 660 0 0 {name=l_dut_33 lab=dout_IE[0]}
C {lab_wire.sym} -120 700 0 0 {name=l_dut_34 lab=dout_IN[7]}
C {lab_wire.sym} -550 700 2 0 {name=l_nc_34 lab=dout_IN[7]}
C {noconn.sym} -550 700 0 0 {name=nc_34}
C {lab_wire.sym} -120 740 0 0 {name=l_dut_35 lab=dout_IN[6]}
C {lab_wire.sym} -550 740 2 0 {name=l_nc_35 lab=dout_IN[6]}
C {noconn.sym} -550 740 0 0 {name=nc_35}
C {lab_wire.sym} -120 780 0 0 {name=l_dut_36 lab=dout_IN[5]}
C {lab_wire.sym} -550 780 2 0 {name=l_nc_36 lab=dout_IN[5]}
C {noconn.sym} -550 780 0 0 {name=nc_36}
C {lab_wire.sym} -120 820 0 0 {name=l_dut_37 lab=dout_IN[4]}
C {lab_wire.sym} -550 820 2 0 {name=l_nc_37 lab=dout_IN[4]}
C {noconn.sym} -550 820 0 0 {name=nc_37}
C {lab_wire.sym} -120 860 0 0 {name=l_dut_38 lab=dout_IN[3]}
C {lab_wire.sym} -550 860 2 0 {name=l_nc_38 lab=dout_IN[3]}
C {noconn.sym} -550 860 0 0 {name=nc_38}
C {lab_wire.sym} -120 900 0 0 {name=l_dut_39 lab=dout_IN[2]}
C {lab_wire.sym} -550 900 2 0 {name=l_nc_39 lab=dout_IN[2]}
C {noconn.sym} -550 900 0 0 {name=nc_39}
C {lab_wire.sym} -120 940 0 0 {name=l_dut_40 lab=dout_IN[1]}
C {lab_wire.sym} -550 940 2 0 {name=l_nc_40 lab=dout_IN[1]}
C {noconn.sym} -550 940 0 0 {name=nc_40}
C {lab_wire.sym} -120 980 0 0 {name=l_dut_41 lab=dout_IN[0]}
C {lab_wire.sym} -550 980 2 0 {name=l_nc_41 lab=dout_IN[0]}
C {noconn.sym} -550 980 0 0 {name=nc_41}
C {lab_wire.sym} -120 1020 0 0 {name=l_dut_42 lab=dout_OE[7]}
C {lab_wire.sym} -120 1060 0 0 {name=l_dut_43 lab=dout_OE[6]}
C {lab_wire.sym} -120 1100 0 0 {name=l_dut_44 lab=dout_OE[5]}
C {lab_wire.sym} -120 1140 0 0 {name=l_dut_45 lab=dout_OE[4]}
C {lab_wire.sym} -120 1180 0 0 {name=l_dut_46 lab=dout_OE[3]}
C {lab_wire.sym} -120 1220 0 0 {name=l_dut_47 lab=dout_OE[2]}
C {lab_wire.sym} -120 1260 0 0 {name=l_dut_48 lab=dout_OE[1]}
C {lab_wire.sym} 320 -640 2 0 {name=l_dut_49 lab=dout_OE[0]}
C {lab_wire.sym} 320 -600 2 0 {name=l_dut_50 lab=dout_PD[7]}
C {lab_wire.sym} 320 -560 2 0 {name=l_dut_51 lab=dout_PD[6]}
C {lab_wire.sym} 320 -520 2 0 {name=l_dut_52 lab=dout_PD[5]}
C {lab_wire.sym} 320 -480 2 0 {name=l_dut_53 lab=dout_PD[4]}
C {lab_wire.sym} 320 -440 2 0 {name=l_dut_54 lab=dout_PD[3]}
C {lab_wire.sym} 320 -400 2 0 {name=l_dut_55 lab=dout_PD[2]}
C {lab_wire.sym} 320 -360 2 0 {name=l_dut_56 lab=dout_PD[1]}
C {lab_wire.sym} 320 -320 2 0 {name=l_dut_57 lab=dout_PD[0]}
C {lab_wire.sym} 320 -280 2 0 {name=l_dut_58 lab=dout_PDRV0[7]}
C {lab_wire.sym} 320 -240 2 0 {name=l_dut_59 lab=dout_PDRV0[6]}
C {lab_wire.sym} 320 -200 2 0 {name=l_dut_60 lab=dout_PDRV0[5]}
C {lab_wire.sym} 320 -160 2 0 {name=l_dut_61 lab=dout_PDRV0[4]}
C {lab_wire.sym} 320 -120 2 0 {name=l_dut_62 lab=dout_PDRV0[3]}
C {lab_wire.sym} 320 -80 2 0 {name=l_dut_63 lab=dout_PDRV0[2]}
C {lab_wire.sym} 320 -40 2 0 {name=l_dut_64 lab=dout_PDRV0[1]}
C {lab_wire.sym} 320 0 2 0 {name=l_dut_65 lab=dout_PDRV0[0]}
C {lab_wire.sym} 320 40 2 0 {name=l_dut_66 lab=dout_PDRV1[7]}
C {lab_wire.sym} 320 80 2 0 {name=l_dut_67 lab=dout_PDRV1[6]}
C {lab_wire.sym} 320 120 2 0 {name=l_dut_68 lab=dout_PDRV1[5]}
C {lab_wire.sym} 320 160 2 0 {name=l_dut_69 lab=dout_PDRV1[4]}
C {lab_wire.sym} 320 200 2 0 {name=l_dut_70 lab=dout_PDRV1[3]}
C {lab_wire.sym} 320 240 2 0 {name=l_dut_71 lab=dout_PDRV1[2]}
C {lab_wire.sym} 320 280 2 0 {name=l_dut_72 lab=dout_PDRV1[1]}
C {lab_wire.sym} 320 320 2 0 {name=l_dut_73 lab=dout_PDRV1[0]}
C {lab_wire.sym} 320 360 2 0 {name=l_dut_74 lab=dout_PU[7]}
C {lab_wire.sym} 320 400 2 0 {name=l_dut_75 lab=dout_PU[6]}
C {lab_wire.sym} 320 440 2 0 {name=l_dut_76 lab=dout_PU[5]}
C {lab_wire.sym} 320 480 2 0 {name=l_dut_77 lab=dout_PU[4]}
C {lab_wire.sym} 320 520 2 0 {name=l_dut_78 lab=dout_PU[3]}
C {lab_wire.sym} 320 560 2 0 {name=l_dut_79 lab=dout_PU[2]}
C {lab_wire.sym} 320 600 2 0 {name=l_dut_80 lab=dout_PU[1]}
C {lab_wire.sym} 320 640 2 0 {name=l_dut_81 lab=dout_PU[0]}
C {lab_wire.sym} 320 680 2 0 {name=l_dut_82 lab=dout_SL[7]}
C {lab_wire.sym} 320 720 2 0 {name=l_dut_83 lab=dout_SL[6]}
C {lab_wire.sym} 320 760 2 0 {name=l_dut_84 lab=dout_SL[5]}
C {lab_wire.sym} 320 800 2 0 {name=l_dut_85 lab=dout_SL[4]}
C {lab_wire.sym} 320 840 2 0 {name=l_dut_86 lab=dout_SL[3]}
C {lab_wire.sym} 320 880 2 0 {name=l_dut_87 lab=dout_SL[2]}
C {lab_wire.sym} 320 920 2 0 {name=l_dut_88 lab=dout_SL[1]}
C {lab_wire.sym} 320 960 2 0 {name=l_dut_89 lab=dout_SL[0]}
C {lab_wire.sym} 320 1000 2 0 {name=l_dut_90 lab=start}
C {lab_wire.sym} 320 1040 2 0 {name=l_dut_91 lab=start_PD}
C {lab_wire.sym} 320 1080 2 0 {name=l_dut_92 lab=start_PU}
C {lab_wire.sym} 320 1120 2 0 {name=l_dut_93 lab=vdd}
C {lab_wire.sym} 320 1160 2 0 {name=l_dut_94 lab=vin}
C {lab_wire.sym} 320 1200 2 0 {name=l_dut_95 lab=vref}
C {lab_wire.sym} 320 1240 2 0 {name=l_dut_96 lab=vss}
C {netlist_at_end.sym} 680 -480 0 0 {name=s1 value="
.include /foss/pdks/gf180mcuD/libs.tech/ngspice/design.ngspice
.param fnoicor=0 sw_stat_global=0
.param sw_stat_mismatch=0
.lib /foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice typical
.lib /foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice mimcap_typical
.lib /foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice res_typical
.lib /foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice diode_typical
.lib /foss/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice cap_mim
C_Ldone done 0 10f
C_L0 dout[0] 0 10f
C_L1 dout[1] 0 10f
C_L2 dout[2] 0 10f
C_L3 dout[3] 0 10f
C_L4 dout[4] 0 10f
C_L5 dout[5] 0 10f
C_L6 dout[6] 0 10f
C_L7 dout[7] 0 10f
.GLOBAL vdd vss
V_VSS vss 0 0
.options method=gear reltol=1e-3 vntol=1e-4 abstol=1e-12
.control
set filetype=ascii
tran 0.1n 80n
meas tran t_done WHEN v(done)=1.65 RISE=1
meas tran v_d7 FIND v(dout[7]) AT=70n
meas tran v_d6 FIND v(dout[6]) AT=70n
meas tran v_d5 FIND v(dout[5]) AT=70n
meas tran v_d4 FIND v(dout[4]) AT=70n
meas tran v_d3 FIND v(dout[3]) AT=70n
meas tran v_d2 FIND v(dout[2]) AT=70n
meas tran v_d1 FIND v(dout[1]) AT=70n
meas tran v_d0 FIND v(dout[0]) AT=70n
meas tran v_sh FIND v(x1.vhold) AT=4.5n
meas tran v_dac_rst FIND v(x1.vdac) AT=4.5n
print t_done v_d7 v_d6 v_d5 v_d4 v_d3 v_d2 v_d1 v_d0 v_sh v_dac_rst
write tb_sar_adc_top.raw
quit
.endc"}
C {title.sym} 100 1460 0 0 {name=l_title author="Berkah Saluyu"}
