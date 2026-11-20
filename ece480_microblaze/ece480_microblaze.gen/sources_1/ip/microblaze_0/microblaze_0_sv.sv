// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// -------------------------------------------------------------------------------
// This file contains confidential and proprietary information
// of AMD and is protected under U.S. and international copyright
// and other intellectual property laws.
//
// DISCLAIMER
// This disclaimer is not a license and does not grant any
// rights to the materials distributed herewith. Except as
// otherwise provided in a valid license issued to you by
// AMD, and to the maximum extent permitted by applicable
// law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
// WITH ALL FAULTS, AND AMD HEREBY DISCLAIMS ALL WARRANTIES
// AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
// BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
// INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
// (2) AMD shall not be liable (whether in contract or tort,
// including negligence, or under any other theory of
// liability) for any loss or damage of any kind or nature
// related to, arising under or in connection with these
// materials, including for any direct, or any indirect,
// special, incidental, or consequential loss or damage
// (including loss of data, profits, goodwill, or any type of
// loss or damage suffered as a result of any action brought
// by a third party) even if such damage or loss was
// reasonably foreseeable or AMD had been advised of the
// possibility of the same.
//
// CRITICAL APPLICATIONS
// AMD products are not designed or intended to be fail-
// safe, or for use in any application requiring fail-safe
// performance, such as life-support or safety devices or
// systems, Class III medical devices, nuclear facilities,
// applications related to the deployment of airbags, or any
// other applications that could lead to death, personal
// injury, or severe property or environmental damage
// (individually and collectively, "Critical
// Applications"). Customer assumes the sole risk and
// liability of any use of AMD products in Critical
// Applications, subject only to applicable laws and
// regulations governing limitations on product liability.
//
// THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
// PART OF THIS FILE AT ALL TIMES.
//
// DO NOT MODIFY THIS FILE.

// MODULE VLNV: xilinx.com:ip:microblaze:11.0

`timescale 1ps / 1ps

`include "vivado_interfaces.svh"

module microblaze_0_sv (
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXI_DP" *)
  (* X_INTERFACE_MODE = "master M_AXI_DP" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M_AXI_DP, ID_WIDTH 0, READ_WRITE_MODE READ_WRITE, SUPPORTS_NARROW_BURST 0, HAS_BURST 0, HAS_LOCK 0, DATA_WIDTH 32, ADDR_WIDTH 32, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, MAX_BURST_LENGTH 1, PROTOCOL AXI4LITE, FREQ_HZ 100000000, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, PHASE 0.0, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *)
  vivado_axi4_lite_v1_0.master M_AXI_DP,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire Clk,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire Reset,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire Interrupt,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [0:31] Interrupt_Address,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:1] Interrupt_Ack,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:31] Instr_Addr,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [0:31] Instr,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire IFetch,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire I_AS,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire IReady,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire IWAIT,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire ICE,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire IUE,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:31] Data_Addr,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [0:31] Data_Read,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:31] Data_Write,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire D_AS,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire Read_Strobe,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire Write_Strobe,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire DReady,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire DWait,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire DCE,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire DUE,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:3] Byte_Enable,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire Dbg_Clk,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire Dbg_TDI,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire Dbg_TDO,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [0:7] Dbg_Reg_En,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire Dbg_Shift,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire Dbg_Capture,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire Dbg_Update,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire Debug_Rst,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire Dbg_Disable
);

  microblaze_0 inst (
    .Clk(Clk),
    .Reset(Reset),
    .Interrupt(Interrupt),
    .Interrupt_Address(Interrupt_Address),
    .Interrupt_Ack(Interrupt_Ack),
    .Instr_Addr(Instr_Addr),
    .Instr(Instr),
    .IFetch(IFetch),
    .I_AS(I_AS),
    .IReady(IReady),
    .IWAIT(IWAIT),
    .ICE(ICE),
    .IUE(IUE),
    .Data_Addr(Data_Addr),
    .Data_Read(Data_Read),
    .Data_Write(Data_Write),
    .D_AS(D_AS),
    .Read_Strobe(Read_Strobe),
    .Write_Strobe(Write_Strobe),
    .DReady(DReady),
    .DWait(DWait),
    .DCE(DCE),
    .DUE(DUE),
    .Byte_Enable(Byte_Enable),
    .M_AXI_DP_AWADDR(M_AXI_DP.AWADDR),
    .M_AXI_DP_AWPROT(M_AXI_DP.AWPROT),
    .M_AXI_DP_AWVALID(M_AXI_DP.AWVALID),
    .M_AXI_DP_AWREADY(M_AXI_DP.AWREADY),
    .M_AXI_DP_WDATA(M_AXI_DP.WDATA),
    .M_AXI_DP_WSTRB(M_AXI_DP.WSTRB),
    .M_AXI_DP_WVALID(M_AXI_DP.WVALID),
    .M_AXI_DP_WREADY(M_AXI_DP.WREADY),
    .M_AXI_DP_BRESP(M_AXI_DP.BRESP),
    .M_AXI_DP_BVALID(M_AXI_DP.BVALID),
    .M_AXI_DP_BREADY(M_AXI_DP.BREADY),
    .M_AXI_DP_ARADDR(M_AXI_DP.ARADDR),
    .M_AXI_DP_ARPROT(M_AXI_DP.ARPROT),
    .M_AXI_DP_ARVALID(M_AXI_DP.ARVALID),
    .M_AXI_DP_ARREADY(M_AXI_DP.ARREADY),
    .M_AXI_DP_RDATA(M_AXI_DP.RDATA),
    .M_AXI_DP_RRESP(M_AXI_DP.RRESP),
    .M_AXI_DP_RVALID(M_AXI_DP.RVALID),
    .M_AXI_DP_RREADY(M_AXI_DP.RREADY),
    .Dbg_Clk(Dbg_Clk),
    .Dbg_TDI(Dbg_TDI),
    .Dbg_TDO(Dbg_TDO),
    .Dbg_Reg_En(Dbg_Reg_En),
    .Dbg_Shift(Dbg_Shift),
    .Dbg_Capture(Dbg_Capture),
    .Dbg_Update(Dbg_Update),
    .Debug_Rst(Debug_Rst),
    .Dbg_Disable(Dbg_Disable)
  );

endmodule
