// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
// Date        : Thu Nov 19 10:26:46 2026
// Host        : msiarch running 64-bit Arch Linux
// Command     : write_verilog -force -mode funcsim
//               /home/ninjasnowball/CodeRepositories/ECE480-481-Work/practicum2/practicum2.gen/sources_1/ip/practicum_rom_1/practicum_rom_sim_netlist.v
// Design      : practicum_rom
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "practicum_rom,blk_mem_gen_v8_4_12,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_12,Vivado 2025.2" *) 
(* NotValidForBitStream *)
module practicum_rom
   (clka,
    addra,
    douta);
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK" *) (* x_interface_mode = "slave BRAM_PORTA" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTA, MEM_ADDRESS_MODE BYTE_ADDRESS, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clka;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [3:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DOUT" *) output [7:0]douta;

  wire [3:0]addra;
  wire clka;
  wire [7:0]douta;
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
  (* C_HAS_ENA = "0" *) 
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
  (* C_INIT_FILE = "practicum_rom.mem" *) 
  (* C_INIT_FILE_NAME = "practicum_rom.mif" *) 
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
  practicum_rom_blk_mem_gen_v8_4_12 U0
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
        .ena(1'b0),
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 19680)
`pragma protect data_block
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
BpXzag6hfWipTynb0GjJ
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
