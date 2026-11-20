// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
// Date        : Thu Nov 19 10:23:56 2026
// Host        : msiarch running 64-bit Arch Linux
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ blk_mem_gen_0_sim_netlist.v
// Design      : blk_mem_gen_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "blk_mem_gen_0,blk_mem_gen_v8_4_12,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_12,Vivado 2025.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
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
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_blk_mem_gen_v8_4_12 U0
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 19968)
`pragma protect data_block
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
U4mI4v+Zz04cxGNBtroeXuvw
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
