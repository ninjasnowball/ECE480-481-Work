// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
// Date        : Sat Sep 26 22:35:58 2026
// Host        : msiarch running 64-bit Arch Linux
// Command     : write_verilog -mode timesim -nolib -sdf_anno true -force -file
//               /home/ninjasnowball/CodeRepositories/ECE480-481-Work/Lab4/Lab4.sim/sim_1/impl/timing/xsim/tb_mult_time_impl.v
// Design      : MultTop
// Purpose     : This verilog netlist is a timing simulation representation of the design and should not be modified or
//               synthesized. Please ensure that this netlist is used with the corresponding SDF file.
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps
`define XIL_TIMING

module MultControl
   (D,
    start_IBUF,
    SR,
    CLK);
  output [1:0]D;
  input start_IBUF;
  input [0:0]SR;
  input CLK;

  wire CLK;
  wire [1:0]D;
  wire \FSM_onehot_state_reg_n_0_[0] ;
  wire [0:0]SR;
  wire next_state_n_0;
  wire start_IBUF;
  wire store;

  (* FSM_ENCODED_STATES = "IDLE:0001,LOAD:0010,ADDING:0100,DONE:1000" *) 
  FDSE #(
    .INIT(1'b1)) 
    \FSM_onehot_state_reg[0] 
       (.C(CLK),
        .CE(next_state_n_0),
        .D(D[0]),
        .Q(\FSM_onehot_state_reg_n_0_[0] ),
        .S(SR));
  (* FSM_ENCODED_STATES = "IDLE:0001,LOAD:0010,ADDING:0100,DONE:1000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[1] 
       (.C(CLK),
        .CE(next_state_n_0),
        .D(\FSM_onehot_state_reg_n_0_[0] ),
        .Q(store),
        .R(SR));
  (* FSM_ENCODED_STATES = "IDLE:0001,LOAD:0010,ADDING:0100,DONE:1000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[2] 
       (.C(CLK),
        .CE(next_state_n_0),
        .D(store),
        .Q(D[1]),
        .R(SR));
  (* FSM_ENCODED_STATES = "IDLE:0001,LOAD:0010,ADDING:0100,DONE:1000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[3] 
       (.C(CLK),
        .CE(next_state_n_0),
        .D(D[1]),
        .Q(D[0]),
        .R(SR));
  LUT5 #(
    .INIT(32'hFFFFFEEE)) 
    next_state
       (.I0(store),
        .I1(D[0]),
        .I2(\FSM_onehot_state_reg_n_0_[0] ),
        .I3(start_IBUF),
        .I4(D[1]),
        .O(next_state_n_0));
endmodule

(* ECO_CHECKSUM = "ade7d214" *) 
(* NotValidForBitStream *)
(* \DesignAttr:ENABLE_NOC_NETLIST_VIEW  *) 
(* \DesignAttr:ENABLE_AIE_NETLIST_VIEW  *) 
module MultTop
   (clk,
    rst,
    start,
    a,
    b,
    busy,
    done,
    product);
  input clk;
  input rst;
  input start;
  input [3:0]a;
  input [3:0]b;
  output busy;
  output done;
  output [7:0]product;

  wire busy;
  wire busy_OBUF;
  wire clk;
  wire clk_IBUF;
  wire clk_IBUF_BUFG;
  wire done;
  wire done_OBUF;
  wire [7:0]product;
  wire rst;
  wire rst_IBUF;
  wire start;
  wire start_IBUF;

initial begin
 $sdf_annotate("tb_mult_time_impl.sdf",,,,"tool_control");
end
  OBUF busy_OBUF_inst
       (.I(busy_OBUF),
        .O(busy));
  BUFG clk_IBUF_BUFG_inst
       (.I(clk_IBUF),
        .O(clk_IBUF_BUFG));
  IBUF clk_IBUF_inst
       (.I(clk),
        .O(clk_IBUF));
  MultControl control
       (.CLK(clk_IBUF_BUFG),
        .D({busy_OBUF,done_OBUF}),
        .SR(rst_IBUF),
        .start_IBUF(start_IBUF));
  OBUF done_OBUF_inst
       (.I(done_OBUF),
        .O(done));
  OBUF \product_OBUF[0]_inst 
       (.I(1'b0),
        .O(product[0]));
  OBUF \product_OBUF[1]_inst 
       (.I(1'b0),
        .O(product[1]));
  OBUF \product_OBUF[2]_inst 
       (.I(1'b0),
        .O(product[2]));
  OBUF \product_OBUF[3]_inst 
       (.I(1'b0),
        .O(product[3]));
  OBUF \product_OBUF[4]_inst 
       (.I(1'b0),
        .O(product[4]));
  OBUF \product_OBUF[5]_inst 
       (.I(1'b0),
        .O(product[5]));
  OBUF \product_OBUF[6]_inst 
       (.I(1'b0),
        .O(product[6]));
  OBUF \product_OBUF[7]_inst 
       (.I(1'b0),
        .O(product[7]));
  IBUF rst_IBUF_inst
       (.I(rst),
        .O(rst_IBUF));
  IBUF start_IBUF_inst
       (.I(start),
        .O(start_IBUF));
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
