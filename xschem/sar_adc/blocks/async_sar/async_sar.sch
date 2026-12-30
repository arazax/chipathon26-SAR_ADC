v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
L 4 0 -30 600 -30 {}
T {async_sar} 0 0 0 0 0.6 0.6 {}
T {GF180MCU D   /   24 ports   /   44 instances} 0 60 0 0 0.32 0.32 {layer=7}
C {ipin.sym} 160 160 0 0 {name=p0 lab=start}
C {ipin.sym} 160 200 0 0 {name=p1 lab=comp_out_p}
C {ipin.sym} 160 240 0 0 {name=p2 lab=comp_done}
C {iopin.sym} 160 280 0 0 {name=p3 lab=vdd}
C {iopin.sym} 160 320 0 0 {name=p4 lab=vss}
C {opin.sym} 160 360 0 0 {name=p5 lab=sample_en}
C {opin.sym} 160 400 0 0 {name=p6 lab=rst_latch}
C {opin.sym} 160 440 0 0 {name=p7 lab=done}
C {opin.sym} 160 480 0 0 {name=p8 lab=dout[7]}
C {opin.sym} 160 520 0 0 {name=p9 lab=dout[6]}
C {opin.sym} 480 160 0 0 {name=p10 lab=dout[5]}
C {opin.sym} 480 200 0 0 {name=p11 lab=dout[4]}
C {opin.sym} 480 240 0 0 {name=p12 lab=dout[3]}
C {opin.sym} 480 280 0 0 {name=p13 lab=dout[2]}
C {opin.sym} 480 320 0 0 {name=p14 lab=dout[1]}
C {opin.sym} 480 360 0 0 {name=p15 lab=dout[0]}
C {opin.sym} 480 400 0 0 {name=p16 lab=dac_in[7]}
C {opin.sym} 480 440 0 0 {name=p17 lab=dac_in[6]}
C {opin.sym} 480 480 0 0 {name=p18 lab=dac_in[5]}
C {opin.sym} 480 520 0 0 {name=p19 lab=dac_in[4]}
C {opin.sym} 800 160 0 0 {name=p20 lab=dac_in[3]}
C {opin.sym} 800 200 0 0 {name=p21 lab=dac_in[2]}
C {opin.sym} 800 240 0 0 {name=p22 lab=dac_in[1]}
C {opin.sym} 800 280 0 0 {name=p23 lab=dac_in[0]}
T {Clock, reset, timing and output drivers} 0 620 0 0 0.4 0.4 {layer=7}
L 4 0 660 3200 660 {}
C {sar_adc/blocks/async_sar/sar_inv_2_1p2.sym} 320 1000 0 0 {name=x_srclk_b1}
C {lab_wire.sym} 480 960 2 0 {name=l1 lab=vdd}
C {lab_wire.sym} 160 1000 0 0 {name=l2 lab=comp_done}
C {lab_wire.sym} 480 1000 2 0 {name=l3 lab=cd_buf_b}
C {lab_wire.sym} 480 1040 2 0 {name=l4 lab=vss}
C {sar_adc/blocks/async_sar/sar_inv_16_8_6f.sym} 960 1000 0 0 {name=x_srclk_b2}
C {lab_wire.sym} 1120 960 2 0 {name=l5 lab=vdd}
C {lab_wire.sym} 800 1000 0 0 {name=l6 lab=cd_buf_b}
C {lab_wire.sym} 1120 1000 2 0 {name=l7 lab=comp_done_buf}
C {lab_wire.sym} 1120 1040 2 0 {name=l8 lab=vss}
C {sar_adc/blocks/async_sar/shift_reg_8bit.sym} 1600 1000 0 0 {name=x_sr8}
C {lab_wire.sym} 1760 800 2 0 {name=l9 lab=vdd}
C {lab_wire.sym} 1760 840 2 0 {name=l10 lab=vss}
C {lab_wire.sym} 1760 880 2 0 {name=l11 lab=Q0}
C {lab_wire.sym} 1760 920 2 0 {name=l12 lab=Q1}
C {lab_wire.sym} 1760 960 2 0 {name=l13 lab=Q2}
C {lab_wire.sym} 1760 1000 2 0 {name=l14 lab=Q3}
C {lab_wire.sym} 1760 1040 2 0 {name=l15 lab=Q4}
C {lab_wire.sym} 1760 1080 2 0 {name=l16 lab=Q5}
C {lab_wire.sym} 1760 1120 2 0 {name=l17 lab=Q6}
C {lab_wire.sym} 1760 1160 2 0 {name=l18 lab=Q7}
C {lab_wire.sym} 1760 1200 2 0 {name=l19 lab=sr_done}
C {lab_wire.sym} 1440 960 0 0 {name=l20 lab=vss}
C {lab_wire.sym} 1440 1000 0 0 {name=l21 lab=comp_done_buf}
C {lab_wire.sym} 1440 1040 0 0 {name=l22 lab=rst_n_int}
C {sar_adc/blocks/async_sar/sar_inv_2x.sym} 2240 1000 0 0 {name=x_inv_se1}
C {lab_wire.sym} 2400 960 2 0 {name=l23 lab=vdd}
C {lab_wire.sym} 2080 1000 0 0 {name=l24 lab=start}
C {lab_wire.sym} 2400 1000 2 0 {name=l25 lab=start_inv}
C {lab_wire.sym} 2400 1040 2 0 {name=l26 lab=vss}
C {sar_adc/blocks/async_sar/sar_inv_8x.sym} 2880 1000 0 0 {name=x_inv_se2}
C {lab_wire.sym} 3040 960 2 0 {name=l27 lab=vdd}
C {lab_wire.sym} 2720 1000 0 0 {name=l28 lab=start_inv}
C {lab_wire.sym} 3040 1000 2 0 {name=l29 lab=sample_en}
C {lab_wire.sym} 3040 1040 2 0 {name=l30 lab=vss}
C {sar_adc/blocks/async_sar/sar_inv_2x.sym} 320 1440 0 0 {name=x_inv_rst_n_int}
C {lab_wire.sym} 480 1400 2 0 {name=l31 lab=vdd}
C {lab_wire.sym} 160 1440 0 0 {name=l32 lab=start}
C {lab_wire.sym} 480 1440 2 0 {name=l33 lab=rst_n_int}
C {lab_wire.sym} 480 1480 2 0 {name=l34 lab=vss}
C {sar_adc/blocks/async_sar/sar_nor2.sym} 960 1440 0 0 {name=x_dac_blk_nor}
C {lab_wire.sym} 800 1420 0 0 {name=l35 lab=sample_en}
C {lab_wire.sym} 800 1460 0 0 {name=l36 lab=start}
C {lab_wire.sym} 1120 1400 2 0 {name=l37 lab=dac_blk_b}
C {lab_wire.sym} 1120 1440 2 0 {name=l38 lab=vdd}
C {lab_wire.sym} 1120 1480 2 0 {name=l39 lab=vss}
C {sar_adc/blocks/async_sar/sar_inv_4_2.sym} 1600 1440 0 0 {name=x_dac_blk_inv}
C {lab_wire.sym} 1760 1400 2 0 {name=l40 lab=vdd}
C {lab_wire.sym} 1440 1440 0 0 {name=l41 lab=dac_blk_b}
C {lab_wire.sym} 1760 1440 2 0 {name=l42 lab=dac_blk}
C {lab_wire.sym} 1760 1480 2 0 {name=l43 lab=vss}
C {sar_adc/blocks/async_sar/sar_inv_4_2.sym} 2240 1440 0 0 {name=x_dout0_buf1}
C {lab_wire.sym} 2400 1400 2 0 {name=l44 lab=vdd}
C {lab_wire.sym} 2080 1440 0 0 {name=l45 lab=dout0_int}
C {lab_wire.sym} 2400 1440 2 0 {name=l46 lab=dout0_buf_b}
C {lab_wire.sym} 2400 1480 2 0 {name=l47 lab=vss}
C {sar_adc/blocks/async_sar/sar_inv_16_8_6f.sym} 2880 1440 0 0 {name=x_dout0_buf2}
C {lab_wire.sym} 3040 1400 2 0 {name=l48 lab=vdd}
C {lab_wire.sym} 2720 1440 0 0 {name=l49 lab=dout0_buf_b}
C {lab_wire.sym} 3040 1440 2 0 {name=l50 lab=dout[0]}
C {lab_wire.sym} 3040 1480 2 0 {name=l51 lab=vss}
C {sar_adc/blocks/async_sar/async_pulse_settle.sym} 320 1740 0 0 {name=x_psettle}
C {lab_wire.sym} 480 1680 2 0 {name=l52 lab=vdd}
C {lab_wire.sym} 480 1720 2 0 {name=l53 lab=vss}
C {lab_wire.sym} 160 1720 0 0 {name=l54 lab=comp_done}
C {lab_wire.sym} 160 1760 0 0 {name=l55 lab=start}
C {lab_wire.sym} 480 1760 2 0 {name=l56 lab=gate_settle}
C {lab_wire.sym} 480 1800 2 0 {name=l57 lab=gate_settle_b}
C {sar_adc/blocks/async_sar/async_start_delay.sym} 960 1740 0 0 {name=x_start_del}
C {lab_wire.sym} 1120 1700 2 0 {name=l58 lab=vdd}
C {lab_wire.sym} 1120 1740 2 0 {name=l59 lab=vss}
C {lab_wire.sym} 800 1740 0 0 {name=l60 lab=start}
C {lab_wire.sym} 1120 1780 2 0 {name=l61 lab=start_n}
C {sar_adc/blocks/async_sar/sar_nor2_2_1p2.sym} 1600 1740 0 0 {name=x_done_nor_qb}
C {lab_wire.sym} 1440 1720 0 0 {name=l62 lab=sr_done}
C {lab_wire.sym} 1440 1760 0 0 {name=l63 lab=done_lat}
C {lab_wire.sym} 1760 1700 2 0 {name=l64 lab=done_lat_b}
C {lab_wire.sym} 1760 1740 2 0 {name=l65 lab=vdd}
C {lab_wire.sym} 1760 1780 2 0 {name=l66 lab=vss}
C {sar_adc/blocks/async_sar/sar_nor2_4_1p2.sym} 2240 1740 0 0 {name=x_done_nor_q}
C {lab_wire.sym} 2080 1720 0 0 {name=l67 lab=start}
C {lab_wire.sym} 2080 1760 0 0 {name=l68 lab=done_lat_b}
C {lab_wire.sym} 2400 1700 2 0 {name=l69 lab=done_lat}
C {lab_wire.sym} 2400 1740 2 0 {name=l70 lab=vdd}
C {lab_wire.sym} 2400 1780 2 0 {name=l71 lab=vss}
C {sar_adc/blocks/async_sar/sar_inv_2_1p2.sym} 2880 1740 0 0 {name=x_done_buf1}
C {lab_wire.sym} 3040 1700 2 0 {name=l72 lab=vdd}
C {lab_wire.sym} 2720 1740 0 0 {name=l73 lab=done_lat}
C {lab_wire.sym} 3040 1740 2 0 {name=l74 lab=done_buf_b}
C {lab_wire.sym} 3040 1780 2 0 {name=l75 lab=vss}
C {sar_adc/blocks/async_sar/sar_inv_4_2.sym} 320 2040 0 0 {name=x_done_buf2}
C {lab_wire.sym} 480 2000 2 0 {name=l76 lab=vdd}
C {lab_wire.sym} 160 2040 0 0 {name=l77 lab=done_buf_b}
C {lab_wire.sym} 480 2040 2 0 {name=l78 lab=done}
C {lab_wire.sym} 480 2080 2 0 {name=l79 lab=vss}
C {sar_adc/blocks/async_sar/nand2_2_1p2.sym} 960 2040 0 0 {name=x_nand_ctrl}
C {lab_wire.sym} 1120 2000 2 0 {name=l80 lab=vdd}
C {lab_wire.sym} 1120 2040 2 0 {name=l81 lab=vss}
C {lab_wire.sym} 800 2020 0 0 {name=l82 lab=start_n}
C {lab_wire.sym} 1120 2080 2 0 {name=l83 lab=gate_ctrl}
C {lab_wire.sym} 800 2060 0 0 {name=l84 lab=done_lat_b}
C {sar_adc/blocks/async_sar/sar_nor2_8_2.sym} 1600 2040 0 0 {name=x_nor_rstl}
C {lab_wire.sym} 1440 2020 0 0 {name=l85 lab=gate_settle}
C {lab_wire.sym} 1440 2060 0 0 {name=l86 lab=gate_ctrl}
C {lab_wire.sym} 1760 2000 2 0 {name=l87 lab=rst_pre}
C {lab_wire.sym} 1760 2040 2 0 {name=l88 lab=vdd}
C {lab_wire.sym} 1760 2080 2 0 {name=l89 lab=vss}
C {sar_adc/blocks/async_sar/sar_inv_8_4_3f.sym} 2240 2040 0 0 {name=x_rstl_inv1}
C {lab_wire.sym} 2400 2000 2 0 {name=l90 lab=vdd}
C {lab_wire.sym} 2080 2040 0 0 {name=l91 lab=rst_pre}
C {lab_wire.sym} 2400 2040 2 0 {name=l92 lab=rst_pre_b}
C {lab_wire.sym} 2400 2080 2 0 {name=l93 lab=vss}
C {sar_adc/blocks/async_sar/sar_inv_16_8_6f.sym} 2880 2040 0 0 {name=x_rstl_inv2}
C {lab_wire.sym} 3040 2000 2 0 {name=l94 lab=vdd}
C {lab_wire.sym} 2720 2040 0 0 {name=l95 lab=rst_pre_b}
C {lab_wire.sym} 3040 2040 2 0 {name=l96 lab=rst_latch}
C {lab_wire.sym} 3040 2080 2 0 {name=l97 lab=vss}
T {Bit registers and DAC control} 0 2220 0 0 0.4 0.4 {layer=7}
L 4 0 2260 3840 2260 {}
C {sar_adc/blocks/async_sar/bit_reg.sym} 320 2440 0 0 {name=x_bit0}
C {lab_wire.sym} 480 2400 2 0 {name=l98 lab=vdd}
C {lab_wire.sym} 480 2440 2 0 {name=l99 lab=vss}
C {lab_wire.sym} 480 2480 2 0 {name=l100 lab=dout0_int}
C {lab_wire.sym} 160 2400 0 0 {name=l101 lab=comp_out_p}
C {lab_wire.sym} 160 2440 0 0 {name=l102 lab=Q7}
C {lab_wire.sym} 160 2480 0 0 {name=l103 lab=rst_n_int}
C {sar_adc/blocks/async_sar/async_nor2_dq.sym} 960 2440 0 0 {name=x_nor_dq0}
C {lab_wire.sym} 800 2420 0 0 {name=l104 lab=dout0_int}
C {lab_wire.sym} 800 2460 0 0 {name=l105 lab=Q7}
C {lab_wire.sym} 1120 2400 2 0 {name=l106 lab=dac_n0}
C {lab_wire.sym} 1120 2440 2 0 {name=l107 lab=vdd}
C {lab_wire.sym} 1120 2480 2 0 {name=l108 lab=vss}
C {sar_adc/blocks/async_sar/async_nor2_st.sym} 1600 2440 0 0 {name=x_nor_st0}
C {lab_wire.sym} 1440 2420 0 0 {name=l109 lab=dac_n0}
C {lab_wire.sym} 1440 2460 0 0 {name=l110 lab=dac_blk}
C {lab_wire.sym} 1760 2400 2 0 {name=l111 lab=dac_in[0]}
C {lab_wire.sym} 1760 2440 2 0 {name=l112 lab=vdd}
C {lab_wire.sym} 1760 2480 2 0 {name=l113 lab=vss}
C {sar_adc/blocks/async_sar/bit_reg.sym} 2240 2440 0 0 {name=x_bit1}
C {lab_wire.sym} 2400 2400 2 0 {name=l114 lab=vdd}
C {lab_wire.sym} 2400 2440 2 0 {name=l115 lab=vss}
C {lab_wire.sym} 2400 2480 2 0 {name=l116 lab=dout[1]}
C {lab_wire.sym} 2080 2400 0 0 {name=l117 lab=comp_out_p}
C {lab_wire.sym} 2080 2440 0 0 {name=l118 lab=Q6}
C {lab_wire.sym} 2080 2480 0 0 {name=l119 lab=rst_n_int}
C {sar_adc/blocks/async_sar/async_nor2_dq.sym} 2880 2440 0 0 {name=x_nor_dq1}
C {lab_wire.sym} 2720 2420 0 0 {name=l120 lab=dout[1]}
C {lab_wire.sym} 2720 2460 0 0 {name=l121 lab=Q6}
C {lab_wire.sym} 3040 2400 2 0 {name=l122 lab=dac_n1}
C {lab_wire.sym} 3040 2440 2 0 {name=l123 lab=vdd}
C {lab_wire.sym} 3040 2480 2 0 {name=l124 lab=vss}
C {sar_adc/blocks/async_sar/async_nor2_st.sym} 3520 2440 0 0 {name=x_nor_st1}
C {lab_wire.sym} 3360 2420 0 0 {name=l125 lab=dac_n1}
C {lab_wire.sym} 3360 2460 0 0 {name=l126 lab=dac_blk}
C {lab_wire.sym} 3680 2400 2 0 {name=l127 lab=dac_in[1]}
C {lab_wire.sym} 3680 2440 2 0 {name=l128 lab=vdd}
C {lab_wire.sym} 3680 2480 2 0 {name=l129 lab=vss}
C {sar_adc/blocks/async_sar/bit_reg.sym} 320 2720 0 0 {name=x_bit2}
C {lab_wire.sym} 480 2680 2 0 {name=l130 lab=vdd}
C {lab_wire.sym} 480 2720 2 0 {name=l131 lab=vss}
C {lab_wire.sym} 480 2760 2 0 {name=l132 lab=dout[2]}
C {lab_wire.sym} 160 2680 0 0 {name=l133 lab=comp_out_p}
C {lab_wire.sym} 160 2720 0 0 {name=l134 lab=Q5}
C {lab_wire.sym} 160 2760 0 0 {name=l135 lab=rst_n_int}
C {sar_adc/blocks/async_sar/async_nor2_dq.sym} 960 2720 0 0 {name=x_nor_dq2}
C {lab_wire.sym} 800 2700 0 0 {name=l136 lab=dout[2]}
C {lab_wire.sym} 800 2740 0 0 {name=l137 lab=Q5}
C {lab_wire.sym} 1120 2680 2 0 {name=l138 lab=dac_n2}
C {lab_wire.sym} 1120 2720 2 0 {name=l139 lab=vdd}
C {lab_wire.sym} 1120 2760 2 0 {name=l140 lab=vss}
C {sar_adc/blocks/async_sar/async_nor2_st.sym} 1600 2720 0 0 {name=x_nor_st2}
C {lab_wire.sym} 1440 2700 0 0 {name=l141 lab=dac_n2}
C {lab_wire.sym} 1440 2740 0 0 {name=l142 lab=dac_blk}
C {lab_wire.sym} 1760 2680 2 0 {name=l143 lab=dac_in[2]}
C {lab_wire.sym} 1760 2720 2 0 {name=l144 lab=vdd}
C {lab_wire.sym} 1760 2760 2 0 {name=l145 lab=vss}
C {sar_adc/blocks/async_sar/bit_reg.sym} 2240 2720 0 0 {name=x_bit3}
C {lab_wire.sym} 2400 2680 2 0 {name=l146 lab=vdd}
C {lab_wire.sym} 2400 2720 2 0 {name=l147 lab=vss}
C {lab_wire.sym} 2400 2760 2 0 {name=l148 lab=dout[3]}
C {lab_wire.sym} 2080 2680 0 0 {name=l149 lab=comp_out_p}
C {lab_wire.sym} 2080 2720 0 0 {name=l150 lab=Q4}
C {lab_wire.sym} 2080 2760 0 0 {name=l151 lab=rst_n_int}
C {sar_adc/blocks/async_sar/async_nor2_dq.sym} 2880 2720 0 0 {name=x_nor_dq3}
C {lab_wire.sym} 2720 2700 0 0 {name=l152 lab=dout[3]}
C {lab_wire.sym} 2720 2740 0 0 {name=l153 lab=Q4}
C {lab_wire.sym} 3040 2680 2 0 {name=l154 lab=dac_n3}
C {lab_wire.sym} 3040 2720 2 0 {name=l155 lab=vdd}
C {lab_wire.sym} 3040 2760 2 0 {name=l156 lab=vss}
C {sar_adc/blocks/async_sar/async_nor2_st.sym} 3520 2720 0 0 {name=x_nor_st3}
C {lab_wire.sym} 3360 2700 0 0 {name=l157 lab=dac_n3}
C {lab_wire.sym} 3360 2740 0 0 {name=l158 lab=dac_blk}
C {lab_wire.sym} 3680 2680 2 0 {name=l159 lab=dac_in[3]}
C {lab_wire.sym} 3680 2720 2 0 {name=l160 lab=vdd}
C {lab_wire.sym} 3680 2760 2 0 {name=l161 lab=vss}
C {sar_adc/blocks/async_sar/bit_reg.sym} 320 3000 0 0 {name=x_bit4}
C {lab_wire.sym} 480 2960 2 0 {name=l162 lab=vdd}
C {lab_wire.sym} 480 3000 2 0 {name=l163 lab=vss}
C {lab_wire.sym} 480 3040 2 0 {name=l164 lab=dout[4]}
C {lab_wire.sym} 160 2960 0 0 {name=l165 lab=comp_out_p}
C {lab_wire.sym} 160 3000 0 0 {name=l166 lab=Q3}
C {lab_wire.sym} 160 3040 0 0 {name=l167 lab=rst_n_int}
C {sar_adc/blocks/async_sar/async_nor2_dq.sym} 960 3000 0 0 {name=x_nor_dq4}
C {lab_wire.sym} 800 2980 0 0 {name=l168 lab=dout[4]}
C {lab_wire.sym} 800 3020 0 0 {name=l169 lab=Q3}
C {lab_wire.sym} 1120 2960 2 0 {name=l170 lab=dac_n4}
C {lab_wire.sym} 1120 3000 2 0 {name=l171 lab=vdd}
C {lab_wire.sym} 1120 3040 2 0 {name=l172 lab=vss}
C {sar_adc/blocks/async_sar/async_nor2_st.sym} 1600 3000 0 0 {name=x_nor_st4}
C {lab_wire.sym} 1440 2980 0 0 {name=l173 lab=dac_n4}
C {lab_wire.sym} 1440 3020 0 0 {name=l174 lab=dac_blk}
C {lab_wire.sym} 1760 2960 2 0 {name=l175 lab=dac_in[4]}
C {lab_wire.sym} 1760 3000 2 0 {name=l176 lab=vdd}
C {lab_wire.sym} 1760 3040 2 0 {name=l177 lab=vss}
C {sar_adc/blocks/async_sar/bit_reg.sym} 2240 3000 0 0 {name=x_bit5}
C {lab_wire.sym} 2400 2960 2 0 {name=l178 lab=vdd}
C {lab_wire.sym} 2400 3000 2 0 {name=l179 lab=vss}
C {lab_wire.sym} 2400 3040 2 0 {name=l180 lab=dout[5]}
C {lab_wire.sym} 2080 2960 0 0 {name=l181 lab=comp_out_p}
C {lab_wire.sym} 2080 3000 0 0 {name=l182 lab=Q2}
C {lab_wire.sym} 2080 3040 0 0 {name=l183 lab=rst_n_int}
C {sar_adc/blocks/async_sar/async_nor2_dq.sym} 2880 3000 0 0 {name=x_nor_dq5}
C {lab_wire.sym} 2720 2980 0 0 {name=l184 lab=dout[5]}
C {lab_wire.sym} 2720 3020 0 0 {name=l185 lab=Q2}
C {lab_wire.sym} 3040 2960 2 0 {name=l186 lab=dac_n5}
C {lab_wire.sym} 3040 3000 2 0 {name=l187 lab=vdd}
C {lab_wire.sym} 3040 3040 2 0 {name=l188 lab=vss}
C {sar_adc/blocks/async_sar/async_nor2_st.sym} 3520 3000 0 0 {name=x_nor_st5}
C {lab_wire.sym} 3360 2980 0 0 {name=l189 lab=dac_n5}
C {lab_wire.sym} 3360 3020 0 0 {name=l190 lab=dac_blk}
C {lab_wire.sym} 3680 2960 2 0 {name=l191 lab=dac_in[5]}
C {lab_wire.sym} 3680 3000 2 0 {name=l192 lab=vdd}
C {lab_wire.sym} 3680 3040 2 0 {name=l193 lab=vss}
C {sar_adc/blocks/async_sar/bit_reg.sym} 320 3280 0 0 {name=x_bit6}
C {lab_wire.sym} 480 3240 2 0 {name=l194 lab=vdd}
C {lab_wire.sym} 480 3280 2 0 {name=l195 lab=vss}
C {lab_wire.sym} 480 3320 2 0 {name=l196 lab=dout[6]}
C {lab_wire.sym} 160 3240 0 0 {name=l197 lab=comp_out_p}
C {lab_wire.sym} 160 3280 0 0 {name=l198 lab=Q1}
C {lab_wire.sym} 160 3320 0 0 {name=l199 lab=rst_n_int}
C {sar_adc/blocks/async_sar/async_nor2_dq.sym} 960 3280 0 0 {name=x_nor_dq6}
C {lab_wire.sym} 800 3260 0 0 {name=l200 lab=dout[6]}
C {lab_wire.sym} 800 3300 0 0 {name=l201 lab=Q1}
C {lab_wire.sym} 1120 3240 2 0 {name=l202 lab=dac_n6}
C {lab_wire.sym} 1120 3280 2 0 {name=l203 lab=vdd}
C {lab_wire.sym} 1120 3320 2 0 {name=l204 lab=vss}
C {sar_adc/blocks/async_sar/async_nor2_st.sym} 1600 3280 0 0 {name=x_nor_st6}
C {lab_wire.sym} 1440 3260 0 0 {name=l205 lab=dac_n6}
C {lab_wire.sym} 1440 3300 0 0 {name=l206 lab=dac_blk}
C {lab_wire.sym} 1760 3240 2 0 {name=l207 lab=dac_in[6]}
C {lab_wire.sym} 1760 3280 2 0 {name=l208 lab=vdd}
C {lab_wire.sym} 1760 3320 2 0 {name=l209 lab=vss}
C {sar_adc/blocks/async_sar/bit_reg.sym} 2240 3280 0 0 {name=x_bit7}
C {lab_wire.sym} 2400 3240 2 0 {name=l210 lab=vdd}
C {lab_wire.sym} 2400 3280 2 0 {name=l211 lab=vss}
C {lab_wire.sym} 2400 3320 2 0 {name=l212 lab=dout[7]}
C {lab_wire.sym} 2080 3240 0 0 {name=l213 lab=comp_out_p}
C {lab_wire.sym} 2080 3280 0 0 {name=l214 lab=Q0}
C {lab_wire.sym} 2080 3320 0 0 {name=l215 lab=rst_n_int}
C {sar_adc/blocks/async_sar/async_nor2_dq.sym} 2880 3280 0 0 {name=x_nor_dq7}
C {lab_wire.sym} 2720 3260 0 0 {name=l216 lab=dout[7]}
C {lab_wire.sym} 2720 3300 0 0 {name=l217 lab=Q0}
C {lab_wire.sym} 3040 3240 2 0 {name=l218 lab=dac_n7}
C {lab_wire.sym} 3040 3280 2 0 {name=l219 lab=vdd}
C {lab_wire.sym} 3040 3320 2 0 {name=l220 lab=vss}
C {sar_adc/blocks/async_sar/async_nor2_st.sym} 3520 3280 0 0 {name=x_nor_st7}
C {lab_wire.sym} 3360 3260 0 0 {name=l221 lab=dac_n7}
C {lab_wire.sym} 3360 3300 0 0 {name=l222 lab=dac_blk}
C {lab_wire.sym} 3680 3240 2 0 {name=l223 lab=dac_in[7]}
C {lab_wire.sym} 3680 3280 2 0 {name=l224 lab=vdd}
C {lab_wire.sym} 3680 3320 2 0 {name=l225 lab=vss}
L 4 0 3460 400 3460 {}
