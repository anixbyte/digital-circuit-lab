// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.2 (win64) Build 4029153 Fri Oct 13 20:14:34 MDT 2023
// Date        : Tue Apr 30 08:17:22 2024
// Host        : aniX running 64-bit major release  (build 9200)
// Command     : write_verilog -mode timesim -nolib -sdf_anno true -force -file {D:/Ung study material/Sem 6/digital
//               circuit lab/lab2/lab2/lab2.sim/sim_1/synth/timing/xsim/mux161_tb_time_synth.v}
// Design      : mux161
// Purpose     : This verilog netlist is a timing simulation representation of the design and should not be modified or
//               synthesized. Please ensure that this netlist is used with the corresponding SDF file.
// Device      : xc7a50tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps
`define XIL_TIMING

(* NotValidForBitStream *)
module mux161
   (d,
    sel,
    y);
  input [15:0]d;
  input [3:0]sel;
  output y;

  wire [15:0]d;
  wire [15:0]d_IBUF;
  wire [3:0]sel;
  wire [3:0]sel_IBUF;
  wire y;
  wire y_OBUF;
  wire y_OBUF_inst_i_2_n_0;
  wire y_OBUF_inst_i_3_n_0;
  wire y_OBUF_inst_i_4_n_0;
  wire y_OBUF_inst_i_5_n_0;
  wire y_OBUF_inst_i_6_n_0;
  wire y_OBUF_inst_i_7_n_0;

initial begin
 $sdf_annotate("mux161_tb_time_synth.sdf",,,,"tool_control");
end
  IBUF \d_IBUF[0]_inst 
       (.I(d[0]),
        .O(d_IBUF[0]));
  IBUF \d_IBUF[10]_inst 
       (.I(d[10]),
        .O(d_IBUF[10]));
  IBUF \d_IBUF[11]_inst 
       (.I(d[11]),
        .O(d_IBUF[11]));
  IBUF \d_IBUF[12]_inst 
       (.I(d[12]),
        .O(d_IBUF[12]));
  IBUF \d_IBUF[13]_inst 
       (.I(d[13]),
        .O(d_IBUF[13]));
  IBUF \d_IBUF[14]_inst 
       (.I(d[14]),
        .O(d_IBUF[14]));
  IBUF \d_IBUF[15]_inst 
       (.I(d[15]),
        .O(d_IBUF[15]));
  IBUF \d_IBUF[1]_inst 
       (.I(d[1]),
        .O(d_IBUF[1]));
  IBUF \d_IBUF[2]_inst 
       (.I(d[2]),
        .O(d_IBUF[2]));
  IBUF \d_IBUF[3]_inst 
       (.I(d[3]),
        .O(d_IBUF[3]));
  IBUF \d_IBUF[4]_inst 
       (.I(d[4]),
        .O(d_IBUF[4]));
  IBUF \d_IBUF[5]_inst 
       (.I(d[5]),
        .O(d_IBUF[5]));
  IBUF \d_IBUF[6]_inst 
       (.I(d[6]),
        .O(d_IBUF[6]));
  IBUF \d_IBUF[7]_inst 
       (.I(d[7]),
        .O(d_IBUF[7]));
  IBUF \d_IBUF[8]_inst 
       (.I(d[8]),
        .O(d_IBUF[8]));
  IBUF \d_IBUF[9]_inst 
       (.I(d[9]),
        .O(d_IBUF[9]));
  IBUF \sel_IBUF[0]_inst 
       (.I(sel[0]),
        .O(sel_IBUF[0]));
  IBUF \sel_IBUF[1]_inst 
       (.I(sel[1]),
        .O(sel_IBUF[1]));
  IBUF \sel_IBUF[2]_inst 
       (.I(sel[2]),
        .O(sel_IBUF[2]));
  IBUF \sel_IBUF[3]_inst 
       (.I(sel[3]),
        .O(sel_IBUF[3]));
  OBUF y_OBUF_inst
       (.I(y_OBUF),
        .O(y));
  MUXF8 y_OBUF_inst_i_1
       (.I0(y_OBUF_inst_i_2_n_0),
        .I1(y_OBUF_inst_i_3_n_0),
        .O(y_OBUF),
        .S(sel_IBUF[3]));
  MUXF7 y_OBUF_inst_i_2
       (.I0(y_OBUF_inst_i_4_n_0),
        .I1(y_OBUF_inst_i_5_n_0),
        .O(y_OBUF_inst_i_2_n_0),
        .S(sel_IBUF[2]));
  MUXF7 y_OBUF_inst_i_3
       (.I0(y_OBUF_inst_i_6_n_0),
        .I1(y_OBUF_inst_i_7_n_0),
        .O(y_OBUF_inst_i_3_n_0),
        .S(sel_IBUF[2]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    y_OBUF_inst_i_4
       (.I0(d_IBUF[3]),
        .I1(d_IBUF[2]),
        .I2(sel_IBUF[1]),
        .I3(d_IBUF[1]),
        .I4(sel_IBUF[0]),
        .I5(d_IBUF[0]),
        .O(y_OBUF_inst_i_4_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    y_OBUF_inst_i_5
       (.I0(d_IBUF[7]),
        .I1(d_IBUF[6]),
        .I2(sel_IBUF[1]),
        .I3(d_IBUF[5]),
        .I4(sel_IBUF[0]),
        .I5(d_IBUF[4]),
        .O(y_OBUF_inst_i_5_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    y_OBUF_inst_i_6
       (.I0(d_IBUF[11]),
        .I1(d_IBUF[10]),
        .I2(sel_IBUF[1]),
        .I3(d_IBUF[9]),
        .I4(sel_IBUF[0]),
        .I5(d_IBUF[8]),
        .O(y_OBUF_inst_i_6_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    y_OBUF_inst_i_7
       (.I0(d_IBUF[15]),
        .I1(d_IBUF[14]),
        .I2(sel_IBUF[1]),
        .I3(d_IBUF[13]),
        .I4(sel_IBUF[0]),
        .I5(d_IBUF[12]),
        .O(y_OBUF_inst_i_7_n_0));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
