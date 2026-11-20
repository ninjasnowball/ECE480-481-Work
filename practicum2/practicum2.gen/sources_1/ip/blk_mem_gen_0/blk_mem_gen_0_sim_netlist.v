// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
// Date        : Thu Nov 19 10:23:56 2026
// Host        : msiarch running 64-bit Arch Linux
// Command     : write_verilog -force -mode funcsim
//               /home/ninjasnowball/CodeRepositories/ECE480-481-Work/practicum2/practicum2.gen/sources_1/ip/blk_mem_gen_0/blk_mem_gen_0_sim_netlist.v
// Design      : blk_mem_gen_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "blk_mem_gen_0,blk_mem_gen_v8_4_12,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_12,Vivado 2025.2" *) 
(* NotValidForBitStream *)
module blk_mem_gen_0
   (clka,
    ena,
    addra,
    douta);
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK" *) (* x_interface_mode = "slave BRAM_PORTA" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTA, MEM_ADDRESS_MODE BYTE_ADDRESS, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clka;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA EN" *) input ena;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [3:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DOUT" *) output [7:0]douta;

  wire [3:0]addra;
  wire clka;
  wire [7:0]douta;
  wire ena;
  wire NLW_U0_dbiterr_UNCONNECTED;
  wire NLW_U0_rsta_busy_UNCONNECTED;
  wire NLW_U0_rstb_busy_UNCONNECTED;
  wire NLW_U0_s_axi_arready_UNCONNECTED;
  wire NLW_U0_s_axi_awready_UNCONNECTED;
  wire NLW_U0_s_axi_bvalid_UNCONNECTED;
  wire NLW_U0_s_axi_dbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_rlast_UNCONNECTED;
  wire NLW_U0_s_axi_rvalid_UNCONNECTED;
  wire NLW_U0_s_axi_sbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_wready_UNCONNECTED;
  wire NLW_U0_sbiterr_UNCONNECTED;
  wire [7:0]NLW_U0_doutb_UNCONNECTED;
  wire [3:0]NLW_U0_rdaddrecc_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_rdaddrecc_UNCONNECTED;
  wire [7:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;

  (* C_ADDRA_WIDTH = "4" *) 
  (* C_ADDRB_WIDTH = "4" *) 
  (* C_ALGORITHM = "1" *) 
  (* C_AXI_ID_WIDTH = "4" *) 
  (* C_AXI_SLAVE_TYPE = "0" *) 
  (* C_AXI_TYPE = "1" *) 
  (* C_BYTE_SIZE = "9" *) 
  (* C_COMMON_CLK = "0" *) 
  (* C_COUNT_18K_BRAM = "1" *) 
  (* C_COUNT_36K_BRAM = "0" *) 
  (* C_CTRL_ECC_ALGO = "NONE" *) 
  (* C_DEFAULT_DATA = "0" *) 
  (* C_DISABLE_WARN_BHV_COLL = "0" *) 
  (* C_DISABLE_WARN_BHV_RANGE = "0" *) 
  (* C_ELABORATION_DIR = "./" *) 
  (* C_ENABLE_32BIT_ADDRESS = "0" *) 
  (* C_EN_DEEPSLEEP_PIN = "0" *) 
  (* C_EN_ECC_PIPE = "0" *) 
  (* C_EN_RDADDRA_CHG = "0" *) 
  (* C_EN_RDADDRB_CHG = "0" *) 
  (* C_EN_SAFETY_CKT = "0" *) 
  (* C_EN_SHUTDOWN_PIN = "0" *) 
  (* C_EN_SLEEP_PIN = "0" *) 
  (* C_EST_POWER_SUMMARY = "Estimated Power for IP     :     2.3768 mW" *) 
  (* C_FAMILY = "artix7" *) 
  (* C_HAS_AXI_ID = "0" *) 
  (* C_HAS_ENA = "1" *) 
  (* C_HAS_ENB = "0" *) 
  (* C_HAS_INJECTERR = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_A = "1" *) 
  (* C_HAS_MEM_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_REGCEA = "0" *) 
  (* C_HAS_REGCEB = "0" *) 
  (* C_HAS_RSTA = "0" *) 
  (* C_HAS_RSTB = "0" *) 
  (* C_HAS_SOFTECC_INPUT_REGS_A = "0" *) 
  (* C_HAS_SOFTECC_OUTPUT_REGS_B = "0" *) 
  (* C_INITA_VAL = "0" *) 
  (* C_INITB_VAL = "0" *) 
  (* C_INIT_FILE = "blk_mem_gen_0.mem" *) 
  (* C_INIT_FILE_NAME = "blk_mem_gen_0.mif" *) 
  (* C_INTERFACE_TYPE = "0" *) 
  (* C_LOAD_INIT_FILE = "1" *) 
  (* C_MEM_TYPE = "3" *) 
  (* C_MUX_PIPELINE_STAGES = "0" *) 
  (* C_PRIM_TYPE = "1" *) 
  (* C_READ_DEPTH_A = "16" *) 
  (* C_READ_DEPTH_B = "16" *) 
  (* C_READ_LATENCY_A = "1" *) 
  (* C_READ_LATENCY_B = "1" *) 
  (* C_READ_WIDTH_A = "8" *) 
  (* C_READ_WIDTH_B = "8" *) 
  (* C_RSTRAM_A = "0" *) 
  (* C_RSTRAM_B = "0" *) 
  (* C_RST_PRIORITY_A = "CE" *) 
  (* C_RST_PRIORITY_B = "CE" *) 
  (* C_SIM_COLLISION_CHECK = "ALL" *) 
  (* C_USE_BRAM_BLOCK = "0" *) 
  (* C_USE_BYTE_WEA = "0" *) 
  (* C_USE_BYTE_WEB = "0" *) 
  (* C_USE_DEFAULT_DATA = "0" *) 
  (* C_USE_ECC = "0" *) 
  (* C_USE_SOFTECC = "0" *) 
  (* C_USE_URAM = "0" *) 
  (* C_WEA_WIDTH = "1" *) 
  (* C_WEB_WIDTH = "1" *) 
  (* C_WRITE_DEPTH_A = "16" *) 
  (* C_WRITE_DEPTH_B = "16" *) 
  (* C_WRITE_MODE_A = "WRITE_FIRST" *) 
  (* C_WRITE_MODE_B = "WRITE_FIRST" *) 
  (* C_WRITE_WIDTH_A = "8" *) 
  (* C_WRITE_WIDTH_B = "8" *) 
  (* C_XDEVICEFAMILY = "artix7" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  blk_mem_gen_0_blk_mem_gen_v8_4_12 U0
       (.addra(addra),
        .addrb({1'b0,1'b0,1'b0,1'b0}),
        .clka(clka),
        .clkb(1'b0),
        .dbiterr(NLW_U0_dbiterr_UNCONNECTED),
        .deepsleep(1'b0),
        .dina({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .dinb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .douta(douta),
        .doutb(NLW_U0_doutb_UNCONNECTED[7:0]),
        .eccpipece(1'b0),
        .ena(ena),
        .enb(1'b0),
        .injectdbiterr(1'b0),
        .injectsbiterr(1'b0),
        .rdaddrecc(NLW_U0_rdaddrecc_UNCONNECTED[3:0]),
        .regcea(1'b1),
        .regceb(1'b1),
        .rsta(1'b0),
        .rsta_busy(NLW_U0_rsta_busy_UNCONNECTED),
        .rstb(1'b0),
        .rstb_busy(NLW_U0_rstb_busy_UNCONNECTED),
        .s_aclk(1'b0),
        .s_aresetn(1'b0),
        .s_axi_araddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arburst({1'b0,1'b0}),
        .s_axi_arid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arready(NLW_U0_s_axi_arready_UNCONNECTED),
        .s_axi_arsize({1'b0,1'b0,1'b0}),
        .s_axi_arvalid(1'b0),
        .s_axi_awaddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awburst({1'b0,1'b0}),
        .s_axi_awid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awready(NLW_U0_s_axi_awready_UNCONNECTED),
        .s_axi_awsize({1'b0,1'b0,1'b0}),
        .s_axi_awvalid(1'b0),
        .s_axi_bid(NLW_U0_s_axi_bid_UNCONNECTED[3:0]),
        .s_axi_bready(1'b0),
        .s_axi_bresp(NLW_U0_s_axi_bresp_UNCONNECTED[1:0]),
        .s_axi_bvalid(NLW_U0_s_axi_bvalid_UNCONNECTED),
        .s_axi_dbiterr(NLW_U0_s_axi_dbiterr_UNCONNECTED),
        .s_axi_injectdbiterr(1'b0),
        .s_axi_injectsbiterr(1'b0),
        .s_axi_rdaddrecc(NLW_U0_s_axi_rdaddrecc_UNCONNECTED[3:0]),
        .s_axi_rdata(NLW_U0_s_axi_rdata_UNCONNECTED[7:0]),
        .s_axi_rid(NLW_U0_s_axi_rid_UNCONNECTED[3:0]),
        .s_axi_rlast(NLW_U0_s_axi_rlast_UNCONNECTED),
        .s_axi_rready(1'b0),
        .s_axi_rresp(NLW_U0_s_axi_rresp_UNCONNECTED[1:0]),
        .s_axi_rvalid(NLW_U0_s_axi_rvalid_UNCONNECTED),
        .s_axi_sbiterr(NLW_U0_s_axi_sbiterr_UNCONNECTED),
        .s_axi_wdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wlast(1'b0),
        .s_axi_wready(NLW_U0_s_axi_wready_UNCONNECTED),
        .s_axi_wstrb(1'b0),
        .s_axi_wvalid(1'b0),
        .sbiterr(NLW_U0_sbiterr_UNCONNECTED),
        .shutdown(1'b0),
        .sleep(1'b0),
        .wea(1'b0),
        .web(1'b0));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2025.2"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
YqH9kwIC39+qbZg4PSfFsXuB9k9wnuxNryS/CfnEri6Ci9fSC6fsrQ/T/hnt3u/yolbJ8DJa1Qu6
Qnm24A9jLbA+fu3Nsmm6/rM6a4vU6OfVl/gTFd/CiWDutv6Dhn6Lim4uUNPahoOR/A2Yc4Zo2tdI
kMLO9gn9WlH2l3O2oXs=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
XJYO2VHd/cnMxQd3i7/2qRhl57dl+doEKuhAunQyv3vpGRG/jlNxj8PqrgLoF0HMdqE3qJUVE/oq
kBSapqjVjLDMOrNGQ+Tc6VGsKMZH8FE/TXHQJ/IM5Iuiu2eozEwwVUomF+7cfqn+9OsVsqCONQ1M
g0oRlangiqasJDhhMfnlGGqwAwmgWRGQA6dmhTuua1s8zdvIv540zY6p5au8cAKVhqyyKK7wbxEE
SGuFqX+NYoyRV+rfWCcWM+hJEmnWS8LNAKkd13YE2+17sPYzUdZ23DmTxXK6KlAxKFW27CBySUfg
qdNXp2DSs2KAQYih27pBNMuHfGbM/ATFPWFvxg==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
lYoEi/e8HsDTz6N11EDe/B/iitERmeYndlCklmCluwgb0N4W80JUGVlkd7NlRZHRNhxaNBJPkcjC
n61nO0tb17NwsMwjbY5TF8JWRYTNw1JXCFacvQYrdKv4/7QNQEtwVGiCLxFhOA8aHlWMZIrc2fri
VRMVWaEBcPwCGorlVIM=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
QEw9fEsWFbdX0OQLvYs/gl+zyEOW3ak9TdQVaq+0AXXOT3LIqF7wDxJ6ZBnlf9mNbdsUVH5tAz1o
H8u7ihJl1L3THEvugW+TS8hkvVbEA9rKO2vV15KAj4Lla7UdFT/xDfe79RFarlLI7yGrubjgdoRi
QWy//UKsffG7IWNwmoSuppWiWB4ZHJtkunNyIkm70JPGyZF62VxJg1MTT+5LUbZG5vZjjuHZud9w
xJaKv1tFP/x8RVqLU5gPOqGqTW7/nKO2S+450Vo4D9vAmBVVcXpaL1EbSmCvQ+qJmcQKtf9qYFRV
Zko08hbpHjPxstqvTDro01jRzB8592m4xU2TWA==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
TC7q853CWBPPJgbRfgDV1lmjUwSAtliljShAyNFg8sfRfwDzchthzoSPH1UCHV++E2JXacEKq1lB
UWsNP92U4Xh0/Gu+6esOI0pJb8I+TRTxyBN1I4cRQEfQHcwfhbSdeH3yX9OV3opLEqYmT37hWU+J
zCawYnxVESI0FtRzEXve9gdEWlrKKckrT/hp4mvxxOjvOkOSQBvy0elgUOqh6mEOZl+JnUbsR+Wm
CoZLE1eefMZy3FnVmyDNPv3JPXi88aLXMyimal0MYFkTiS4XJiGT3eAIMIbksehXY+eYi/KFpZWQ
GHpX+lG3UmiWWLwyPakFwKEHbrBc70AlJ2eV9g==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2025.1-2029.x", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
j9nmCKgjPWNChPbpSW6EWLrMA6oCG2JGPoum8px09v0PEAh0DRXZi0J8HPzXUsZgOEMcKpA7X54u
YFcDDCLAQ+urha/eSPbQYHQh4yGCursxAQ1C6LEyNQ2wJ0eLlO2bJeAl/gof06zqsYVM2lLJVNv5
wao1k2bmgPdfpfY3c9vPD0fSMuZPS41EoRS0cQhO5GTZnKdjxm6tEUL3GnTjB8ynSCIbCJUsMtAX
4FRHNa52gudx5B5fagR+lXgFhE7e++rWTJELr7SYB+r5Es8qZLTpCH8TrQxEkV0rY/+e4sAjNE2D
gHw8GD7VcUtc15B8y1BbVmh29qc8Nd3V2i/miA==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
UkCD6I/Vye4qNoNoa3hIexBXG3xyKUJPAHAjIo7UcNVCDXpMQiYEtPDqExZMfiPlJn2nswCYIfIJ
FYWqMCloKSQyyI/7yZ2EtbyWEklb/P5IyZyvGi6hhFUo/JFTb12b4bK0gZPr+bCDdlVQKTx5GVHz
wptdUJO2omSj8axVMPbLRRtVzlJIZ29dTJ2ATXVXAcBxPnFfHRAMnYYKLeeLExX61vQvpqrkLQHm
XG7hpVzJi56gYKAzxa2BLq072OCVpVS70bfWlhlSTVcSlCrUf+EcarEk4FD8+Ih2NCvrqremG6yn
TtcBn8Xr8M/6zhOYvLi6AD6eArDMKA8n+Ccv8A==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
A5y5QVZU8yjPexRVPioSiAGohCHD5DX5FVobuMyhcgQRExLUhPvnnS8HOtxTj/2IapEcz68gFMGG
Hpi+m725u85/om/Vze9pGIW9Mn328Kz2FIg3W5EvGstfGwY+48LiAGAmTR269JS4lJGVYWYOz7Xk
S8cEsFd2m7j8iyKtARJzD90+UdXq/cIIh725jC9i8nbgxB364zddvm1Z/DF3JRw1qFp6GGcuRai1
KNcJ1j8c9wtIgktpsteU3e5+bxHEw8NT3gWXUFYjm00NDq97Jals8Jjktmum2nQxoF7ivPacfEey
gnSF6jRMkTsZObzc30hAhs0CEtc33hZLhPLHSn8pQ0WyvKJLHdd5s2yckgTZtqxC1Sbwe7WEgNXe
ZMX3pIkz+aoXsAL7GBLyVBMVQcyMoF0w8QGAaTe8sqatABwPqXidYRqNROTf62IYcMpV89XYgaTv
EwIn/oni9KOFd2BFVxRZbFGGC4IjvigsTBUijI+Dk6kVnDh240clGcc4

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Omtp+lCaqUx7Z4qdFj2zrN8LpCkit2eX4hlMtig+ielGm/x4FSZkpjoFmiqdKFPi2eg0pg09MSai
XyGH68UzAR7Xrj8f1jlIoUmMKp4GcxfdqfTeuu7kWGOJEP6cvgTjSJFj2gawDv7f4yZcltnK2x0L
e4GW/rBTmGvZtKWb2ahjINLxPuh3dDaSaWdb+zVgbtyrI5FrjxBkq+aOxSjyNsqnCx1L0uWbxnkl
88NbXN3dTaECXHNm/fsleayM5hKis7kTv9BFajJMGy+BhQlmIYpE+F5zchnTTFUFJZCz1sX9Fc8e
HcY7irB8mR3ajdzjUZLBQEMktp096Nheq3U75A==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
hpeBLwN9x2ZFDwroYLlUe5GjjDepHik2l0c2s3/6S7JPCRkzQSyt2V1Ad/JewAs/QNp5SXSbYYB4
rQl0My1LDMF3xw43r0g2IbcyHVpPhGp0W5msuQdF67afnsRv90iJYWLMI3QkYGCTWAzl4HrLxFSg
3z8XZRK670IcxznOrlvgHmIKsvubZrBkuc1EynrVb9Nw16QnIx2rc4WgcEXeFf+4i1RoYLDd3gXK
NFCNMdtaRYUThunFP6Z4ViZ5UnDmKq+IMhd31jTaqIlWOBDxPI1+v5RJYxIyTbn4rxlKR2fNbl5/
z4OUjBTd+1GH3I2OXlqmAOvIhpe2Z2HH7nZu/A==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Mt2RhTSUwEIEWeNARbyL+EdfS1UF6nPaL/fKl/7oO2gina93egwCWDLl1fbBtkfaPco0cu4MJ9K3
OraAsyHRlY+MNShmJ1LzAIA1LjZx4y55lu9dlQqSUXR7AW7wVbkg1864mK+hM/1XygU0jvebKNW9
B7xSER+asLO6pxi0mt7uC2PHxLPAYEszFhmnap82TtbDGdQ2qtyekY+ngs+N2fAdsblxVwJruiMl
e6XJ127M8N1mYwhWU2HtRpBOSnnKoHgD9fG51XK/rhk8DxT66QnX9uLPB+H25eDupBJGi1Y5o6x8
hOwZiSUVlBLh7brfzevh7+eRn+7es6wBas0+3w==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 19952)
`pragma protect data_block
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
oG0=
`pragma protect end_protected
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
