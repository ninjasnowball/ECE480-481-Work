// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
// Date        : Thu Nov 19 10:26:46 2026
// Host        : msiarch running 64-bit Arch Linux
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ practicum_rom_sim_netlist.v
// Design      : practicum_rom
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "practicum_rom,blk_mem_gen_v8_4_12,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_12,Vivado 2025.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 19696)
`pragma protect data_block
a7IMnjrERNxIYbOjs2oXTu2CjaE2U5vSnV8Iu076+kJ0uBy8ZlRuldZrXWYuR0oy91KIse3OE8pl
nGJc3Vr6ZDf8TztWL0keE/1o8Ajra8gCGd+YTmnMtcTpTGSWnBL/Yn0PVdc441veeXvCtdFtKPxu
Z6dra4u+Wu8G/zuIKSwjHduP3VSSi4sDxnLMicLjLQo+W87MIKeV+/YEHi+KngvKUyyikCw4+aSc
bgk/jg9N1np1qLnX8xfunfD8jQ65cZTi3cQJlk1r4JaFezZ5Y3x4cS7JWlT6JiarxXwv4keuQ/6m
2zjSatbMCyfd/1QQQbu9cGG8zevYAg2Mxu69gPUdfiad+ZzA8xq8ZEIpwSbFB0Nn9fi9zqgBHLFd
+mRvl28Yt4dchCESu5ht+h9TM0uHnOMUpHTxTb2yq26Wy2gyKnNf22QpXUCnkqXbEORan+3ELHKk
uJ3CPl7JF99uDYHvtBXLy3pqfJvr4YzUg3aq+40FBcdythlUvGJBCe6s1z2CPyfgebz9YGSBOUN0
iL3HdsfNtQ3c8c9o+v7hM2v4nJ94AiGi5CJvqzottgMZq2YKKyo92RR0egZ0coKqiHBkVQHrmGDG
ogQ3EfUnHymM7YTBIvriWFvLRKhRC1jMASBeM6GpZbOdfwzrbnDyxz/etf8CAUs1bKTgvRpqI2EA
V+t6nyfBXp/ensyoY2bKJgsqcmH1KauAGJNyidZN9JmUWPjsY35dQ+RS80owDa/Y7rPdInd5cjdF
BRivqtdZuc/2nD4PimVIbPwkvKRqYbf3oHJ356y0gMIcCYCgQzLJAmLSf9InBz0UQ1I8jGrcR4RO
bPm9v8icMC0PtdiB/0tgFYH6psKQBZYPjLVUeQn6zkvtv09EkDscgzMAhTrb8gOkQKEq69IRzL3V
Jq83k30ne9d45BbB+brhmqqzrqQ+pRxQli4Rd7A3BGqG0V86bdd2d06JP9FaDUTpggcVmc+IixWY
OzbyNt0V8TuyT2qfzoTcvgrjwQLHBtWm1Kk4w3u6RXxEhvDPnNmfrUyqsFeDISmcE+g4bbc2qcdJ
caeESxMFR0u4YEERO3ebh4UBiKsytoF5s7OmeZnw4OKc4/8FNAhc4uDO/gFxlODmZmnf9xeS2lvs
TsMHbqyQX+AvjrCIxQMWudNbsoeyHyUi9icXtY9AbaMFAS7ih4XROKpwL9eNfPLQXZG1OkS4YRua
vJR108kjH432R5aHqkpu+ac0g8MSDPiJ+wlxJHkdedJ0rxCwtMD8Ll/DPfFYyTiXVK0xvDLzmdbq
xvNynHPsoIfNAa8TKBSNjSLkTQKBnbVLp3HVYNFYxyWHunCS/HvqueXPyY+R+pgNnM9KSfyyUKLq
B88a575GhPN3jJEtJzIh69G22zKTx8sZ1vdQmAHhwma7Ih+qK7tWAmdnGgfnWJInJsWY0GG2w+es
+7P5DFIn10Fici9eHx14G5gYnGskHj7/5mwRPCp04mllw32K6oH9fgFxiFd9iurKZyQ9UaIMlSfm
pSdNH7pifT7jcqHTDgbktLsthrxrgzThJq1sG3taZtMnbkkym7zgor9gev9pgdZ8e5ZOuUQrzVwT
lEcOnPiNIwM0jfd73ofbaSfT6YBO/HDxAvIry76vWX1Kg/d40rg05heriOzEfQxzurh47b2onTLo
rVffIkmvhRroP3m2rZjBRevUqljDve97lvHA3yN+jE6kGmlKKaF0JTBlKqVvnVXSe8RfHiB2qzDC
Bad1NSs2+FUzX3sgzC7Q+jlJej+bQWCsVjPnCw0Nz81Fr4H0SSGC+Tr7cmpp88vBTrA4QS7QjA9F
dA5+NNcRJXIEkbmc8pIZ9WTWNjW4h8YxiBZVhUMsSlGt/TgVyb5z+L1XHxivGir+jH71AyiYmAtk
gfSucKXXVV1hRqIBHcoUNcLh0/JuPvgalF0KnIfGdRQpSSFw1LRjbxWsWwcTlCV5ouSGghFzGvXC
Kh4PLZMO3g0yeDys5WPj5C9ATEUUtTE5AZkYUQkVT5zNhrwJeK5OE2uSvSn9FZo9Qqv/GURFy2Z9
z4fnn5wDGuY0YaamjCXUsb+SsrryjupsuEN3+ujpFH/2bmwOq+Vbao/TNuqPYnQiXERxbZb7EGsr
eFoVgnY5wDesKXqIsNuM5yivVcq1BgaFBu56dJClctqIykGB1s4PgF3kC52BupxZxpxMUJNBpPQj
W0OWYif+AGpkLNbjUnogXx0C2hhMDiX8t4VYKYrHkhrWPGCIE1Te8qxV2yYitsHY8NyiIcoBQSvj
BNUA4x2nETankvFlKYdX2kjPeGxnBhflEUnwpNmdArK341MleGDOmkCd0E0qvTVI0NSC/PLj9PHo
kWjjZWsYWYVUcFydZkk0V02H108thrZ6IIGlNTpWqLwv7pG3XssVd0h5S+/duWWZ+GsnKLMHhvUa
bhuQmqkqNvJMyI79HT5dWqxMaMJFx86LI/msVG3i38EBHWNx6POy41kNkmoMJw6n4IeTb//qX1J6
RsvOXBFVxfw/BD2EPHNFSg+gxfyxUKAAbwP0kUm6QW9YBDur5K+ASHXOuOWKc88jqialaF6odahs
7NDXkdG5Pe42M8tB+JQGqbORKhmgTVMdOQXx4oehRXO6Zfgm0GJ3ohmhQtEocNDRIKZLwV11AwA7
flCZkYEH5+dDyjDtc2qOw3gwd+AmQDc9/Gn0TtDVCwCm3nYFgeiGzHIz9IhqlfwjD5uV+XFMI6g9
dqG+O0lMqaqhoVS/ww4tUo+Kppkh92Pp0AwINwHg1mh/rl2ru+zcIbf7hwzXClb2k6Aebd8jeTaY
0PShiq+fRIWGNzoBnFuJEf81jkQvP27K+PAW6GAQu8387RiLXPhxavKeBXbQaMH1bseR9wK5Yz59
Sd0vYCJ/blLo1tR89bX2/yRhQ1zIPIeIyz05S0WAhiCyUKZqn36RvgXVYuf7tBEiFfv+gZ2Qf+/I
dY3YcHCQLo16//juLEmwX3Ry5vVxbg3WuMwRSFYYb6S9i/h2jFfQn9AroZkGBGUdBuu3kNbHUAND
KRcpZr7/sDxmw+pEKXOrYxkXkaKG4kIm51vMZnpQ08MCNtXhwb6iMuXZ8+IZp4hBQIPSTOVuaTJF
qAo3AyhM7vuxgW0K0LTCekwCPQ/Dme0EFBaVKRg52xxcfOYJ8zzKwZX3PqrRf8A12OumW3mME8gk
i03M3Cr74lKX2Hq2yacG3xVYVvKIIwj3ZtOPLuk2uFSkHlQ6OD14X9J9xffE/Abn0P2rp4VxDCK6
0rlFQvb3wxHPX4YwPSC6DBump0mH21kLkI3Trf3erCky/JEgGO4SHDqTAqHbhp/JeiC0qXYJTuc0
UYoxBij1D5qfGbJh4M6rUePVHmhYOSAkYzeZaaOiu5bANbCmLhkM956g6ubGf2lbl5JZMycxnI9l
5sJzBX8eENKX0CabBlsPddoDweVn9MsrttmcczJWtaee2mg1XUtzSAxUxziv7erqqUpoZ1x+DzlX
fH+2cK9OYzcbm1XSpZFxg4r/BoytgrIifKenLkN2axcqqOsW+rkztPjSBzTgh7JOAvqBx78JhmvR
Q3dOVgusnfnoQVKhlsnUXxjoKgZZuRiHSoksRrN9TvePLnHg7SVvudkMOn4BdKA4QYTAHiEifL80
LrQvgLOLEGA3UsOSHBJhy5tYQwwrvPZZsFfnB3ySbLO/5+Ev//RJsIdjav5ceLaAqu76bM+YDBmK
XFkb/92JKuzAmaTx6G5OMMU7SOjZ5t8DCA47gDM3a3CF7Yy1ZUBPUdmH+e0aiJBKyniPvEFU9yjd
ZHm7b3Y9uOaF3xrDHX3Z5WH1G49QQ9pabJnSzOXHxnXaqYdWRNp4pmiVeX1SxfKWuUwHtjgWFKKB
tbygfDivbqAKMVc+gOy77uLO2rTkYgOlKF7GXCutsAn4u1G22E0xb+vYkQ3Z1B0XX5VkrOVfXRIB
ri0iKg6sp6hIc7xk+Ye8V9dRT4uI7tf7ctehWTTrxElHNGUUwsuhC1GNAKlFydbbdMOteZtsShnP
KquQrigZzAOAaeBNs5w09MsMVQP4vS5DCjbxxGKlCBFfeFNTSPzhwnm+sWDSszO5Wcmm1T9bnGPR
xBgiQXmZ6KqBu5uEudV0T5bJJQlk84sI1zJqVKAx0wHA0X2+ubUnQripWB/wPgWsLwmw2wStNPi+
FEK84hR9vBbCujoM6XXhUO59XhBuSVOgUp/sxJsovq8XrV3rRZhAX7O1UkUUCwWpP3KY2sstj6+1
kO1iLqpIrrvaAbrcI1ewqNSsaOoUxCZjQZOZ8UwJFMutRe1+liSId9GCvxRi8qI4Ju2qxJ1EAxpZ
uFrua0zQv41pO3Gt2ubMYQU/3+43dshzu8JZdVK3NGLJTk3t/0Kjv921QVRDj4nK+oLfo0RI3zIL
Z1Hy/L25jk4++gXPZA099YhWz64i1LWWwClxjJh9EiIp3qCeHMr2h4B6EK/3XE2ih/murJXBEOIo
YtJ9gwqI9hiyfh7qwSwrXo8Jet44kWj4pjCz6akKTdt9P56PFTyXaMQH6lpgkm/dE8xcYSxqo9XD
RqPwaxNTwpeAqavc6KB0O5JngpyKIKczPcBKxdxhYHF/agJC7UR5xR+KlGT6dAB4IEnW+W0R+Ms0
JwvuoiZw+6nMvYWODoQyycwT45ekULVeVALyT41VYTLz/nLvpymU2qqf/qcFv+NWqkU9XsD528I8
ISbwLgY2WvpiGImXV/iykAKqbiMWnGvEYAOTFyIvdLNwcOeoj50ygIfEMJTLSC8MXg1XzNbocYdV
0I5+ouk8sNjEEDcam0IyyPlqtYnGOhVgO0lM03+d9mM1yJrdXEvPQE5at5D/kS1cLixZowCqp7Dt
N71mIm10NmJzEj1CC7tBzEyHTr17lwHMds3MnpzwTzBKYYx1acZWuUNC2LI7S63/MHWaU8Z60X4/
5PYheI/4wjabzkUrsZ06jvH5bzA9zVNkqnEE+nN5HzN7xWhEdGXoF9KV5VDv65HJzyv+09jrB1kO
E5a0ox+Xp+KK/j3v9G5FioirDiM3GtkenlY2TCISPP1WK0YZSX68HE0UQ1r6uy2HoHI59A1resG2
0Oz0rqXbLMfuzIyZcv6Y9BVis8LRtLPcY+FS4bb5L38loAexd8+jGMTnQlXhCbRR9GNVDs8TSElt
9wXC2KFQRD1BMO8ulE8ywsxCaVrYW28xFzxHQklQBkQohKmp6gGGBDmPKLHov+1egweszJoITJs2
nfJt8gRxD6CZ7guCTfExpTASK5RgrGT8dkfKAwvrar5Y9Zsy0yULIlfcsiqPJvDAr8bjS9bSxcNO
+binkj+gObGv77a3p9UV5Zj4cbiITZWJnkLIpnhEME2biTPYCiZPytaHMIA+TNMc22tDUg1b3QDk
saof45nhaAP8ww9l/Ox5Tf0fC/l6WbfcujTWOR91Yr+7D3qYqTJAsiXaZQb59BpV0v4DcMG0iFKg
tjUeE28MT9ud4XqS8L2P18PXtyB5k00wpZ2gZ+m97fXhiDJMQalh7v4uFCvEB8nb/tC3GcQrE7tx
Q/7a4ZQybBuXAliRVUiXWp87uRvUmDrnC/q1sCPMjKHs1kOsd7cdFBIIL1O11B2TVhGbajXo1du/
4+0c7w2nVAfAQyP5OgrnUPRNssp1I5qyijHV+zcpbpVkkLwKyKZ2rChqMNOMuiM7XWqEphBub339
eNwHWhSHx735sFSjV8DN+I5oZkuzdBMbFKgi2mZhbRA8hrtiTN29LH8vdu8ZYYNpAztO+Wdk1aAc
10Ao7OyvKs3HFXhwU0yeaJN2ACxZtHtAINYoBau27a9x4Y9Zj84ngJO6rxbCIbEf/rLs8HfihjQd
r3BCXSgMgvc2QIsSTjgDaVB+iIpjfwPBLz6LXHalJXg+hJDLoohkt04NIgD5Z7nSUBv1oR/ebAhj
6X7aqGCn5N89RDls4JcBFfaqkFk0hvJhWBpHBGwLi6OceYgQWpalV+9PiG3iP5WpI9hiXbcCfT0q
BuCxZvwCmVE4BbxBuVnAsEXuvvOsooW5CUkguHb+GOTluIDpeYN0HxkP6bemiUSdJM3cPTfEeVQb
PAOX1vST+GRAHXExHT0rLAAGcUpfucF58GkWCHm7KYzL/rs+pRmNrBJ2/lwKx1t8OjoyHcPpi71I
nAsjTHN7gWOHAN4l8ov4K4EYWi7zObyT56u1X87Nq/Tb7yeDew+mAtuabd4BsFtVtNg+AMsamQ2y
/6Uzd1q18o6fTu7Bi5YmJvyBvq0ylSYLPWeI++1Ng4vqr8WfE4T/pROHWmfmY0Z/9nYuPf+wt1NC
YJNXU2gne6uiF1JGzmWhpEIcqjTfOd/XFuSkn5toody/qYGfiUQWOkAgqjv1M7SpmIhMJ2ESV0ro
XisXXAx434qR4F8BU3kb8uRmmcy8EgctVkfchKbGKVVEbdiFZolTz2ARJmUgp2hUl5mB6Y0S/yoJ
ZWIVTiBM4/BNd8SFLSV9yJz7Ngj2Hs2S3DNKYZvLFnpDA3qBrLuOibBaLV1Hp8GdDbkAHsoUQpuZ
aHcvEaR5o37HMZtU+GWE3jJo6iqYWjFNOCv5+JKjTXreubv0AwrjcuS4Rb6ytQYnAb7Nr13ea+0Q
kO57pJVR3G0cQjJYLhJY63HsZfXqMoFCffxUE1j5fAfbHP0lc9LzjBdUJr4yhBhzBS5C9tBnxu1f
SN6Lu7SyG545BQ+BlJ2cnJNJ2JWiiYDORQ+/w/+f+/8Mhf9PCnkXFyfvrbA0+M70orM6IYD2oT0m
PAZhvMQjKWCnFr+vfyPW1t2oLmwq82sJ62Dr8EPt+bV73v2hsSncR9vXynuXwoWXI99+SVGK6hF+
053kPMC6nPHzE3JMcaHi8SeNvQSZYNC0IKhPjxfLKlt2dtOJGkY0CcTkIR3UkvNegTXhAkpDXjep
rmnUsnY/I+qhxQON6Fv6SASkoWj2afP5asNRY9hLZx6Zc4iRYSpAN/IHpmVOwZvSevYHoBtKH0Vc
6ls0NXikKHW5TpIX/BAGKERUNruVzdl7kCegX1mzuBMOk0k0oAGbJWU2RcxzXdwhVEQ3D5ME0++t
cib3uOQ2GHuqXnzk75QK7KiP54peiw2pF1+IVg0Dth+Hwo3frvpWzVd/lNJjrEhqcCjogthnOwGd
xUkjF3QGpmVTtTkiSORJrr6M+rUxqJ4jldbJGeLKjHxOPDP/9xjPBTBbXI2VGDQbvUIKuyCKI+cy
PDkqcWBICn0f9KUjDIh4YCv0AKlnu+RwjaXIDz8S2x9RDLj/hnDlAgfcgU8Lbsi8dHuufaOtRUNq
zJKnjL33iW42iPOdIlv8EmE8OXZZn2+fBcC9u1KoQKyg6WQnAjNp5i7ONhQkM3Au8QWgnPyWybFD
bxv3q0MPrwlfr96g2QudOWLA5bQ6JrAH2Fp2lMo7KBbuuh5oue831GO6B582X/kVWn3ynzWDEPJz
9FxIr0QqHh8mwY/jYoUltLGw9t78JEOXyvjdCp2tarsnAM6bLWsL1uVTqeRMCy87n8Fzq9hETzwe
0TsS/SYgz5bGG8QquNwe6PCmyzhnTzH9F79Hmv3d3qWTjVe/QxWhcHOaFtvqxBuf3Vj7vAM0euQ9
fY6i5pJuwzu9WjS7Bxqbrwlqdq/7nOWslVvA4+scb5JOkAmsQeH/p4mjPTKxK42wt1TyYTwDVdfq
fazWTrSBtq657Xc86p0FWKlC8WKh4FFAnUTCdchu4kW8ImZ5Qlc7iQN9NQ4klHqYOmeU/iIGO1j6
s6zQDgaprdVREoMnXVnJRjBrmz/K+0wMAzpiG7rC3nz1HyJgctUfm4/7GcXmk8sFel2MmOQUBhS7
mPpDRo3u8yb9Xjdg1uv8ibpJ05wC5EezzKY29b+qH4qKi2SAMSw0LPOjIQ5GXS6G3SdXpIE9D25G
loJHyBhqGEgAZATCMeYPeMEAwqmtcj2Wl6oZwZuSQ9MXUgv3A7jZ4tMIszdzdqLN1ASZy5G9N4eK
oJWqe+s016LPuUFNSwbQkpzPU1M3DB4iUfxwurI+MXNUgdyiDYlAWgo2T/daQyEjgTbJ9qM4111t
dTkLWHfbtM3GQEz8q3RbwxmiszwyugZKNN78Ei1ZUp3d+Cv9NcLbj7zAEZ3g5zKIMqyal1xszk/k
VF2gmNDZR/5pZet9MUK422ZeG+oKA6mvOBvRLhgWy5/UDxm2oWUGMUWwNxrQ6cc44tEcaGOu97pU
9R6SqnIbXrjeZxyCh6TXUrCGKG/fS88VLvBgIQULsE6YRjxErH7sajHuFdEgoLqVay7POXt1TVrg
VdA4pYlHDDnO3/4b2Wl3e2l6f+qwvmVgWnNjzjfk6D9Qj4nMzQKhXyptVrzbVUANLbSsjy9PkCRD
KIm2TsL1A3FnZQAcILEWA4MdYkwkR6K789IAzWBzlk+CvqUIDKK7q5rW9YTK3I38iEPpRYXIPihV
hSlFrdh5+AqR9fAxdjWFPHfrsdSXO+bxyqDXE2fICmhuoLvN4jcjP7SschPz906qO0EyjBbJD3Hn
CWDpAfst4NDtTdDgUemIBS6xKCxTgifEgioQU29CXZlxwTFWFXNcwCGb3NAHGrpux9XANuBnkaGB
oyuQX+tbfxe3HsMMs7wSnfOJJYOOZSujIB4PiQzJacT75wvZqNg+PrY1wG3W+/XY2EOE9/H4rga8
HjtnpPdN/V5+4LWNms297GUbR33+d8KwrdQ+HQEzodjf7EW8Tk3MfaHABlCglHjU4shJpw+HMYdu
7Xl1n8XxjkAVQYt4BDMUc3oJxJSYJPA71Q7GTMBkB/1kmRc0H8EvivQMbUy7Wlc9Y0Rz9UTzn5Tr
ro4pXNQdFLQR5kPX8+z3GRvYdCIrv6oZy7jP9GPLftNv0eDbSOUgbcHCSA2PpdgipWMaU59BMfJe
cuEskikoKZluOpU8zt/KCOYmbhXSt4v81tn/2zIt0sKtf4tuSHA9Y0U9NXeuQA6kIq+9p/mZTABD
RciEwBHYXn81/Ym4puZhlJnFopQ6yxMNNO+heDQveCAbjA5LZrG9F7rKoyEitMDh8WWjUrPCzllP
yQlMblgM1OykMLpXw4Iwt5AF0KE+PBU+LPOtorbJCg9QdOeDHWmPqvfNlGpvisJhjGWmQnMngkDe
iJlKbRCwWuE4DkmnhHrMuXJAKIRQiJj1i0df89TuXPdyqeKYzVdjbi9w0Y1EC/wl8vv1Adr0XMPI
EqbgCJQKE3OD3en4ZM1bJobV7jvXqNdoDBb6jBQAI4kZKFBeJRskzDCRnysrXRGaByeHs1XEbwm+
fPpmQ72VTXGHy6F7RIT2vvPSpjbJ11BQbvn3Vzj8Hck5udUpXHptRtfMs+hJHW044zG0dkhtOQL1
qIbTQMukk+YodtyXnhgDkFrlbL3ikmV3+dGbnQoa/sv2GX4mVYucmnym5Z5zlX/yXDFSuV3K3vTU
n8DdpdPxNpfpjSDGnLyMT6mZPmiTuYPeXES42ccrqLMlnQJXoJgxAoyKyUgUp48vxgu8HvaRjKi6
4brqTgNqfwUbIZMW12ZW/2XPiz0mhQkkGUhBJ2olymNenbVhWkLw9UiUzoNDEB3CwPkvTP34KdUw
tvVx84fGcUZhD4oSZKIIO8FGUgKsYAqp/CYcn2dbPX0J1AlMzMUQPZ12ASmAMNx9CfU+B+P2HDC9
pdgSTILlFNwNqDzfWDkbIeBt/lD+rwgVKjIcT5zmUGtb4j2L6/YBO+QVtbStXtIgHIDPDZAJaPHS
Z40nRhPIHY93Ux7iihWsO7nE7X5ysy4zui9jVMoDhalux7oU7+yAuDkxfLKDouObKTu98ppi+WWV
99Fz9Hhu9mnu3yyItAPpmc7w9rc+f5SbrQtrU/KPCn8/tTSULc0gm5xEh19TE21mHO/O0+mXfEOF
melGdCs4b82TgCMQ7yLRqbzkBNgK27dxASy7SDWHxgw0f9Jsd8DA9DCwQoNZ074WccgR3SooPCug
eBYCZs/pzqa/pOnw/AldP2uY6v++mH6Edb6Vxkti2s3DEUzBkXJqkumnnldhw1oX4BO1YJm79tK1
6MB3p82gEVPlPwmsvmMHpwyIk1z+87AjBHzwjU5P8q7CxyjEkMYf90QW4TcxYY8rZKrGDsNmn3co
17+bC1cUwCLygAaQNR1HsufyUga9sjaUJ3w30NM6/6ivGyTO8p5o9SnEFSTsWqVay9UcfcJb7DQF
BvXom/kYPCu3OJ1q8Qhd8f3QKOZmkUuavEfkh4734GJ6g0qk+ihvVUyf3GehItZpEf5LHIpD528p
BMGJvfBFKOLG13uI9OswFGrJ63ElLTNkDWOl4fMOo2o9H5aIh21X134I/I6TlYYyztEOaaJ1guZg
cxbM0K/mdEvI6xhgqKDH7WZqQUy5NY24pmhQ5cckX+96RG3wiH5wppnK+bY4NL1W5G2smkhfi+1C
mP9b5x/wPbkfnpWzQEbVrS2EQObkCS17ojwaxu3IwghVC8WeXRGF0wX6qo9XEtWcVaUsCzt44BNc
00tv8R4gyAmg+u+9RrX4Wv9lhBv8mjPbQYdAu13QYCq6XqgOh8qXtDG7FNFN1y8PpjT9LvlAlIub
C9XaKk/7HYhUO1xwUEcX3784I87F/gx10wpyzCssEjrkj0Qog1p++M7Oy/Z+q3D/baaQJzNK2ZFy
Kemw8DEB9sH+hlr4BBnqp72JzViNzLVFhXXz8Su8eKYkB+hzlaopt/QrWVxbCk7Wx9XuJH9A/UJ6
cqGqXI2FzyIWC3evTzR8FkQgnFGVfYnJ5hVdVrMOgwzjJSF+zdj94G0zRpS1YKV/LxvtbcM/LY9U
c+qTvnSR64vuG+Wy3bLhz9fIax2YlOGRzwVm7PVU7WUKVwfu676r71Uty5H5z5Vk5cY3Ii3kPx5k
9fN8kpE/X+AoFjEDDck4HDo3DLL2VtYhV5hr19hkngxd14el80s/Ud6xWN5tCGDmRd1jjPB9P9tA
OxuA2uuXlrB1Vb2Jtj97uNRA9SrtIwthqgsAqePelKJYrJjFkOswNm7Y9VGxcFfga5U5c80AmYQq
zda+d4c6aDWhY3y46/CltTiluWPxaTlff3XaFlGN8eg2baxDm8K13a45fpsLeeQ952ENyGFKxP7x
wbD/puUpWPQwkeqnW0TLWVI3tiF+orffX4TmmTYhBgviEHbTuWDIYpFHLY3fFyBpg9Zj51jLmtE2
VBYUuSN8CwiFn6mPt6GFubDOvyCM6pEg/JUlIIX/oDfR64Jff2FxTtOot6xlxHOnm0ILbUuycLIh
NAFbDyvhnk4T93tSKKlOM9kwh8b4cRTKS9Svo5KpMEb4FcdLMuvqVCxDWxAMW0uFTp/xSk2M+e+t
wRinolhBQj3YSHpFbl3ta/pu+eXiaje3iF5SEnmsaVoLP2B/k/nfh6Qlm2TzU+oE/iQtS5Tw5V3U
qBW73aPApYh3zfgJdHnfyQWPuiAttBCO0FlvpFKsBqVElQy0hikn+o3cifL1Pq37pO+rpVt/iC+T
0uuEksP6jSfARqjsEZDXIE2EisvL32fI/VG0kv32hcuXf2qqIRKvBKnKxA72cxL6Y+hz/vP5dGrh
fMIbvxYmPHYpj3VhkgWFsHcxQCAHxpmS3hUuLyyzL1XDXULYuwjssSgUoy4VdGJqhYnI2bjrFItj
/HiLD2Qe7HmbYFWIpJSXTrGOiJYkX8+9fSidJbX3RtR6z4MuzERoRnYvpeguFRCPzQig8piNUAvD
8Is0r09+chSKqtS04PUwIsRYgKFJL5B6L039qD++3pcrQAtbPMV5FDE8O19au9jDmYMoj1eX/oKM
KkssB2DOuSdVnFnKbVwgsR97EoNimilsiV6v1ILq0ERgvIVHOITx1BuqgoJzWSbqvMKvkwLXiLk0
1dRir7CNDsfG2rg8DxmBitmwFH+XUtG8CFXV6v+OdlbJgfQ3PMxx3VvFrI8Xw8atEI++cTrk1PVK
REFmBlkidLPFsXLfSL/AZRAYi9BpAnf8jGmhQLafjJ67paDaFUon5XsgAxA6yDC9le7g/8n7ua4n
qBRwQk3yqXtmgf7mVCxirwMJ4+RLQIsONS6qMaNpVVB1d3Y6llK1R3Lbc/mZFjdhUB/auRghXhaz
D6WSL6+7NIMOXairKC75oXFCw5lcCIA9iqmLSMydtteDDLX3xLT5Pf3GOPoWSsVHTs5jLDSZu5yA
2I7yFYhP7A1B7h0/IeDk6sA7SA8LCjudjtzzLYA0CJnSrUVpxa067TtDZ+aBOT3Ku+d/tbWC2Hh2
qJIuLVLZsXPCEhXen8nr/bskGA9kXbAg5AQigIbzbRvEwzZEHId/ErX8a7Z+2LKuhvvR3WjWwmeZ
Tcw6hJSdrijPMUod++QV0ti8EN1Kzb9if62uJLJS3oZ5rSuwEbWD9NobHFb8F1kWlxMz/RG5PXIk
7mzt0A2Huuc7CutAH5Vz6Eg4LHRyQjJFm3+FJ3DHZg+3A3nIsjH8rQTebqkv0/oFGMEyqJ40wUMx
FyK3B21G18CayC2Kv8dDoWXuOgXIvKF/9Ldnkctn3KwTpImQvnforNtCacOORHTteBfU0BcFL49y
U/ZULL0TkrbpM9ZnZ6n0qJlAZm+CS4b2b8iSoQeDu4IZvbu0IRoiWMc8Bo8EI4NZvzyxwLd18MOo
93IRglnFyDMuL/StlzWJYno1uxH759ONShJfc6Dt+t22amNwJFOmvBfnjor7tBreRUIA9lPHK2KU
mE5bZ/32PsKFQgAJqvfi7RyUzPvu53oYdt9AjEAnBSqEWSUFmLqEnBvXxVp2ETHi1gzJZDdizGUD
ttsQbaWMEl4BGa8HwaKkv1nso/niFQY9NXjUeK1+QCcWqUzRh+uxyt3mC2Wllu6E299fxiCMb8bO
XJ1s37XEc4I8SpZqN+EnvDbuE9ImnR5WS22lw/doTmfCAROvUitdcwknRPRUFPhSRQTsLuqUTjZ6
TgOVEdS4NDmKOh9NgvcUHNuF3ClgBC6JNKhqhFvm8HqO+kWuwTSE7wvYY3CRM6L++gguLf7DMCAq
4wKcCWLjxV46GeucEMVFfXBrCeI4J+lUyMlqveipRhEFMoPkiEeok74VMhBqg0SnMt7nu5aARVhg
7AtiNqsQvXKcdgwXsQS3mBbzEonX3LgyHsxqzBcvEe8M5Nobb+FiERQF6GNCpeZszzOXrwvtY7IS
BcuUhUAHO+pT32iYGo/M7Nee32VbajYizCRKkvOjgGfEkg3JtiVGZUOV9YTwkiJub5ladIXljQJV
gNZ4Nqn0QKoF82J7kVkPz7IqBxV+isC7De71KhS3+Np5DV/na56KsB7jDxUVNRH06I60FZkloGuC
61vRM5rmlo7YTx0jjtSRdEPGzkNKB5v0YgFTnC9loBQJmkoBungzCD2r30WhnNhsLjTOWkIbCH0N
NbF85uYJb9SDxdQ6bLjvXj6DS/TebCBR9XRPZlCFImF0aVb82v2blOBugdamKOFzslMuW0IQnjjl
9sdAGODGlF7MoDr5OE8UW2eteWv3kXiOjdpcn/T4DyXsrULTPlEWGzJXu815TB2WM+afLfl4mFwk
narz1+SmfqSjOU4dJ4mFQ936qkJeXCHuPrj6SooImz5YQw2NMOFItzyoXHoVuEpIoAd+R5ncx6fH
IWJ/8jLvnMstxkU0IB+kDf/7+I5coNcUCxJqk0VhJ3DI6xX6p5PNcHFRS8KqKRcYRXF9/bmWlzHG
vwbE6bPZ5usctgr5nSAD45qVFjZ+80xtw1JScYLHuTvdTHrGmBUCiGOyCRl8/WE9/IuBFBngylDa
pJ9aAl/HeCvhh2kCs8baNeIm1h127/dT5BwL8JxfeNPcyc14png+XljhqS7QA7Jy+pIAcC8BiAUx
u9L+LcRgFuiVkiALN1GcE6Ql8RJD3ffwbW7wlYhsVDxjcayBvbVNL8hy0QEcdrOm6744FqWkzA5g
5Cu0gJpOGES9L8q8G074VWhjrl+sc8VIiPmrFORO2eBrCAbMrVUgrWa60xJWyiNdNhmQ+l0gjoNL
YsOvRRyL150b0q0b3Dw+dpb57oi7GLCksCr7OBvk+o7RArkOpZrp9GtLz2U0s4qlwK6TI0h4BwkZ
XOqLIhm73IjJ1jbNSieC/J9E9qPHB5R0xTE7AObxK65KLW1CHIZl4z9JoxUMZwi6DVzs9B4UAwRZ
VpLZgywmfRDw3eo04jYJussbGGHo43EWuIid8t9fayzN3JPllOXOclXN7pGxovhoFAJRluHkGgRa
ub1wlO8/JB07oS/wDxYVhSyUtlkCZuvG8KJ52UEsZChCMWtP5/MpS5c8dMKB2sWs6zjYTcDnnG9B
VjpKTqKkmlbF258MLPgScvfC7EqX3rKUWpNfCfEX336vnPcdyn3D4w5LMReaqSM0gZn70o5KgIKh
Su9ZTePwwEvA7XsVDddD+qYgSDTb5UGNwtO5QYaLBZH3GmYPcxpCgTNVY4MXE5GlrpCSabGoX9n7
qWWDPvBQ1nlkZVswF68IOCx5wT+7A5McH+JVLueEa/3Qbd4abUJ5WLZOF/gf/1BB8Y9M4l5C1t+g
dH2oGum5ki1gZ1qndH8xJoL7AkHQzrXldL+S1gzVbP3Ik9bb1qb/9vgmVD/bDm0ut/fTssT7IqzD
I8IAnEKZs9H3P5+sV6ln9YavJCItRyTuXUxcmUf6199Jqkd0MHTtSxdiARm+Mgux2k7cED3zYVa2
J/YYfIj57D2Rxc6I7MYM8WAgjppa7eOl6tfXUkmz5scUbu7+bic5piQUFK8kkAYZmPc9QejEpFTK
TmrgUXKegrssuhSTMEWXxvhY+TLAdbUuKc7IiaPauJP8WWTC6j09FJTkios/CRGjKKDzvHHBk1Yx
tL7BJRcas6TVT02GxncwlYeQdkV5OgXYL6V5w6RO9f4QO86IAVO9m4SRQ5sbRcBUPTqtB2yRS+VE
jMxy75UBWQAgkudO9BPV4Gq+SUchE0mrqxlARdZA19u418GVFwcK6C0XEngvijdRSjqCiGcm4lz4
HQJByocrIYGqw6rSeXtmMblnY1fWcQELSGS0WvOXOy4kWEnacLh3LmDVox5H3oeZafg/EwacppjB
ie99ZjYa7kkMgigNYti8vc//bP5cRt6VV37XlnbySpr7ljpE3oqnzSMNgAwnLi4Y1aJ9xBsk3BI/
7r1rdDajotTeWh7VTCmx7I49kYllmsBS4hgqWjRpgG3occaw07gcUwvHP5Xi+88n9vZnrMSQhnIL
E1fRnCyrcw584ECW4p6vUM3BTZJeWW3RJ7amW4Ly98UczHFri466o88QgtiehAgqrhNwklfEtSHa
0iS9S7cZ3jo9dZYHayu2PFLQucUjfE1nheMQQ3k4y2Sk53M1ZT7WDMeycUrBGa5JP+CW/infLq6g
JZIWEmVVolWIwxZqa6Qof1s5/DZAliNQtwtpJIUaXZlyhQ0u2dGHxVusp/I++P7ewl+zAYq344nh
83PFA39sONfUbMwmddmQoe1zMWzWU9OBy8k8iqFp/aGM0FFr+7POmSju9i9V18TIvE4MxY35YFst
vOb4VMCopPeWiAMKPM2u/pw0eE/hyL3niI1pCMgr8CFZZzw6cgfq8E2027wmrM6ASMrAa8pki2Bp
ViLLEbWG8ajj46WRsVir3VYA3X9+TYKK7suzdzqBG6+52WwVCKvDiBXcddEQi62C7uZg9jDcpLXZ
WMX+Jd2DaP07XewxT5cPoale0payP0PHqrut8MvmgQbBzjWNqwFhE4UqDRPppBPJFbtaWDsEGvFy
VJjr4QTxRf7PegCWKQyUfajuqBeQ++7uai4wYYJsuJM3K2ZQxCbo1V8F0A0t+DyKgB7mBuw8tHKx
nCkN5DKLsKUF+n1rBpCx3U57AM1bgp90XhRbkOa/90E2bGyRHx8jPsZ467q+gybE1fFe+DwFHicW
h+DqhCE2zVibFBYt85Lan4UIHv76xLZdyu2v43z+lz6uhgAzOp7MEdOLFd4+VhD+EghkdCk12f47
N0lg+JwPB1Ns0kQKjiq30cDDBm4iEIEF5TsqAT2IPA10EZ4Vwa2nWv34xlnBDX1AIMqLN2p3yby+
fmA8FcfMcGhmgs3Hgr8XT7Ic8e2KjCI9smskDoQwKb0Kx7HWZri3oSnOBYkwApmvOqOwvcwEdSpy
3oKLjn5lNom8/OjYtTvDEC1QaBQzvIyYDbSwz+u7dXYvyZsmbEtfgdMTPTz4LJ/M77ApmtwmlqNF
cpdWgbSXeRjlHKZIw5SaU6vwHzaT+9oJxuMWVPJv4UoLgfs18lVuohXcIUAewZ3eBP731P0SMcjQ
6boNNcwbIn2fYbBiZApXXSJ649jQ8b7UKyzmz/YMR08SrbYe1QwARShUuc3j2Xqp9FE6csYhSn5e
4c15cCDHwLafzLhutNPoiQEwJGHuptxmhw+2/oEl0dIhem2PyAitV66bJENBeDpSKC0YiU2Hrtk8
Ss5HMwv7n+z0zjiFtmQL0QFcJEHPx3C2goKO/fA9YSt39rbbOmUqpdXhIokuKAMNELP8fN3DB6Sb
iButgk6qkccDwmo66KiCvkETQj1gQBNpWijZHD6d1DvR/xO5PDAHE9EH8RSdkJHhp2k0ihPTyzrK
m0+8U5H8kfZAbatDtRl/7CV/tEariv9/+aSAbtvNnxGO+kO2HBNenLVaHTYkzX5T9fQGRPFHuI8F
6vxNbfvuvicMk0fYVMrXkzTeBIV7AyAUzGtWgzZnNyVGqpSBwTPJD616S/dQtV7Ey7eUbO9JYwTe
+W7KJEdLmm2CdT1w8mlB/3oL3dPzEAuZbSTr8796MnzZQOnMJOrSRmhoEQbZ5wXk7CjBc8mO6pRP
bXCSaafc/SBjNpw6/NZ8d0WJ4nqVaV1FwqDH0CCZNeY9kOMObCwB+u9eyazTGrPVedEqCcGW9zcf
1YokJSnwM/LMyoH6ftnyiy87Npp55N5YOXa/MCuNaS/v+d4IKlcggDiAM96/LCV/j3QUZasHdpOG
jHUTkjZObE9/UBRZbxPI6CtCt9jLjVTJSAiNOW1dDHLvuJyQkyg121AwU0MkbTe/JPswtM9UK8TX
YH84/2zuraIKvgupO14PRbb+W/miR3KYYBJcrvSx7WNkR49YDHA9kt5Y6fIqnrh7Lpvq85bvgWVb
l8lLf8qE8aVQNd+FQICIF0NY8NnwJri3Wg2KOMjZaH4yeHmCExggjt5HkWeB/97LwpIRCRojAQYV
WIcemauKM5Af37VqC8jg9yt9owF1jkCstW+2A+ccXHhm5imua5B0A1r3Dm5S9tvwClhM+ksaKCLF
ZW1jmxnmzBQElKVAfODMMvCqRzWWGSbgdBxYFdB/0p3vBZmuK2U9Bks4MmlI3HmpScOsnzEs36zr
2foiNu695DimmpJxWU7zdXjdXPzY9fzbIiajm5xRuvo00RJJXdyayYjUYe7BzYp1z8/K3Qsbp3W4
0qkdhk0NsF6KxasbDCfs3vK8JW9+RAoyfbDJgoUXDwCbNEYW4+nd4LucCLtM5ZJPhwu9M8HMNbFU
eQej655qHoo7YQfaihEgDwL4UzHMbsUYjIOlbtinJYamkmdNW/khsiPbJ7o+ioeyW6qAIuI3aO9u
757hidEqFkfXvKMXb5BBGnuiZeJ8Xc7kzqgrQQa7JylFdEKNDHFOhqcZSdGBDpL6pEU941a6mdWt
hTBZpgN4c+oi3QtKYTHNPzgtlPPX1jREE/G52NnnCjG486spaZ9gz+FOGk4A07Dfa4xomHrneXfv
PoyeOFuJJQlOU+Zd6v7rkVHof37b4UzOWQtn9loE6rFAVzPqOnPyLKR6s0Rt+hx+l4al/Rlx0NQX
4aUB8XAqZBTVmoDmVv1iMwSTdw+qG44zHGCRgLE788L2g8ZnelfMaW4H6DGyADrYq4NsoQekYRfI
XZ6E7DBxgJsAP3r+UOpFZCfi3XlHwTfsbVkET0L/HX2NaAm13eAs2t5F8yACT1eH750kQ2vUdFwm
FcvVdzPT2lPWiK2LnkrKnJd1dFZZvvYkHHCUvGw7kBgF3heI9U95EbbiqkLVJeZxO+C/op8tOmkc
K74mT7N3NE+sZOcQnS0fmScFaRQIx5LHfRTkYm5XFGvBKG77Ba4pyDhvNZaUPW9+jGqrNpXABIsO
ktei+WgwiwWRYEXk0iBLM0hCNkKjhskpoGId0OgOq81CikAn5n9v3Tss0G9hfFdhVs7M/0ULjq0C
ra0rTtDtl2/kKi42EUJHnu88djLG9jX78ZMtL8rOweLK5Q6y4LkwixrMBZUBA3OxtJMM8qd8pO6L
dVg0p1nsZArFf9+/BpFGJEKs3juYv43g9k6cCUNOaJUiBTnqB+tHTInA/bNPsx0YEfhq7EtJAyc9
WkXpvIFCWURPqZVn9VlRIB5FmPGu85NXWlH5YlBoU6xqZZ3wBHLImPTMNdsCa7fD+tKsH1MTxyt4
YoF9mCGvHBLi+ynsedSNgNPM/rfjTGmQf1MQO1Y9gR7yYzOqKhWJ2bzVnALTNYftRJOHvNC9ZLC5
/VQwa2CxtUC1ISkBPikmlb4ctcClyjohN0R5JaaNPg5Kkw0CglQpLQCruYr/E+W2uyvxCJx6z/US
MWGdzEr55n3+g7S3Na3gg8z38nfM62AvyX4gCZQ6BWuNsBbbAY7lyzpMRilDZvsveZQ+CRmExwHE
S7lVR78lP3EzixOwcyN55CInsHqB0nur7pDfQXNCjW9YNEWITdC/mDO2q0w7fFxAK+21mqT2hIff
AscIOFLMzhOVxsAEts1ZV9xW07NCCqMCXKdxBKLQrsnwpZ0T+CSwAg4y712plIrJqnaLOlurdRJd
slhUmlr1+Xsq5dp3Qrbv+HHwxy5EQ2JMno02TgcyJGblrmsL9N2jWv2ugVXJyaxvDcY9QurD8Dnv
gcq3BoJLsQxXXkp9+sOb+nO7kYs3MCwe39+iG21vPOKt3XvdgsJZTk2U0ankrCIMUF0VWG17VIqs
yIf1UjRB18J0igL6rqNKlpp6hDwkJLakLN2P4ue80XUUtpK/woYYoZbF6SnDZwbqrp98f6F1Hb+u
jtDRqBqf4mHPGkkbF0Ujlv33wi8FJa1A6YlKejnP8+SpJKxZkUvrz3XQoPLN7P0CeLJZSc6bvwAI
LCzAix41BQzTtcwJmJGDcd9w8dRxKxsFUX6PvzEIlSfoBsZp3xLYTNyQhhkzHpGfnmv56Mnk5tHH
O1xgKOsYWbYG3J4Q0ueIcJFHUxGzt5cQVtjJzb3sM93I+5RKX5pv61cls0XRyiku9sml14DAhB6b
/9rfXNzqOztbIxm/IQGejJQ+/aZNJPe2t6lCN5rGxBygMhucH/z27UWS6i6Qo8ojxWDUJjRM5/YK
tybw6Pw3BiXktZzGLqmrBEXidfyHYaa84ERd4zNmQWPp2CIlVABBwHv3UUAAqY2Kk1w6BQJu9aBA
Gl+sHHCSDESGQl2uiU7BKI9bbeH590eDqQW7mGzfh9SU9Hq1DjWkTr6KYq/hgrEFXIS5WMNmt2a8
i2I/pbKJFQciY3poQtFNcFr2pTtmmytHbSM2F4D+9dmv/knqy2IlZYAcMC06g1BRSSN+p/HzauFZ
gegZXrZWW/tm7u9qIEipJ6fMd/pxxJbfhiWYp8OIgx81hQpiaHxrMGJBymqsm9pdiqEjWJB75MBO
O6i2KYJ956jMEpvgBXMikO5uml9pYgGzh0ewUH8Vix9emUMjDReapR8Tu6oJWLNHWOWokkLp5138
A8e/k8IZVkegP8IIsPmZmNOudKiJhZgPxaJLWNHOq95pg5jhVHCArfmeyYbQdW7mp/cQggndI4or
6mYoaR4CnhRPFm1T7FUrE8sr8A/0RXpJgu1gHLzqHUOs9P+00chA8CAVI6lejXGco1SLX/1L9gJ0
JCHvEwcpa/o4lewYcyoy1QMGfbAahmyTdUWzYWrAnnYbgngYTKiXzH+e3nMz/UpjV9SSyCqCjtpN
f6Jq9lGZ2z3WjBARJvkcwWfU19qHG3M0ehZ+GnxrvT4t1lhC0dX/35FyVqHm7ZT/pc2G/u3XcDj/
raCBGEs46LMolgvuHRQHVpEyDnSF03pgm57hQ6LUZXRe1VG8wKXTm4OoXEX4ukrHnw3S4/M8g+y2
xur7iFKd6v/F3hXekbjyjCZ/ex51cZz5AnDYIPJOTBXXKdcTL3HXB6sPsTGExhdVAgUTZbDooBUY
4tZVTPRaJiy47Na0aq/MdtSMyv64O61WTDsmaSEiEZmvFSwH+Ki3fTdMD+Schn5dPa0baR7c+Bx1
em/T1NwKLpChkanlj/8G42TAbV2bujY/tjC2wvkCXBEfU52FbHsShe5Gwc0SeKOJAQ8pwT8EDuu0
sbAWvZMzsCp7neyrY7z6qM6UJIJ/pl1ZPuT+uo4eSWQE+DSTcSILvnK11gZRbyo1FSR1CICZbE/l
QbtUCh1Fbw35yY4RjvYzyOm1diPNZsT9K+JPMQSVNJvSYbZJfG6k5YFWadpTb22UcT+km/JXVkjp
g2QAqhMXmZ253hXuYlYiHfLSdPdT5kH4fkl42niWwK0Lb1QfZoHGqsVWdDdATbRXe/Ucs+BPrvpV
vsN9g+wsGQ+Hv6y6Khu8taL0SCYe86WIWRdoslbyYf78ZoIXr8c5vMvrUWsY8JyCVAipwjhyWui3
xzMICeW4ml8QwrDmDnN69JNHOlqC+9d66Ft6ZO9rvkK080oc3wZp9/wVpwk4citoCPQ1PoQPKmlp
ZCzu6kMMa6P5yToCB1d+6SWErB3D3/TZfkEN/gGkEmSeootP0dVhfsvl3bpELvWEKZ+UyT9kqrdP
dMK/fp48JVJvgC8PInSpH8HdflwPEUQYf7+CZLfjs1rKv+tqAulsNQu94C9cVYtLmHgxE0xxFtuY
0bzv6YwCQrj3t4rONtJ0MV2PTHahAmyI9Zcok80qLbAyFPL05SyA+JkVeuR2KefHbzyt7serx4te
DrPMZgQRlIswNg1iI6A5usjZwMby3W1OkjtJU82UKdtTuTPQ+99QTsrfQlN9oSEX6wzu1U5vrqQl
gqCAeh4MP9Bkb4swmHsaSA2xotLHNr7mfgVTCHA1Rr71QlzTUQ1CGyVDP14iLSxcX2sX1RrDJjJD
HO2q8ZjM2fdBVX1HyXqSj2MAy6JeXW2AbV4sYFksLxATvGxyKnAIq26cAgkozta2PB9PmEIE393L
WzFhDPm2rAPDHNyYv44fFhdPsiYN2/ezjFXchpvWODsdJoVVJ7LnC9rsFjHnhyN56gPWgHMsirW1
SlEXM9cvSFxPiIIKM3ET2ogfVzxITn159Al6jfGKVDWgDyqImoOII8f2Am0bG2X7Amz728h3sZ0Q
2fkcTXEnTmN/9AoT57qp06vzA0PQzz+brbOWvIS5Lem7jdTtgfw5/bKFOuZZkTWuziQGKRvNc+hd
1skAo+vvevXu2ml26b1mc9Q4ce5/YMrM+SCP2XkaGvl7RSBrpoC2abgUatwL/HYCNXXmpNP3mg3Y
Yj9uSPEeXf4SX29H3TV1hAt6emfK/59773dtl/e2nAIKuN3tFUFd13PkYuYdKOkmUN4X5ogIRJSp
g6Hjcq0Wm+sXv73lEv814g9dhGDkAAhaN9rZByRJZw5MvdKB6tyEIDPtt1VmwMmF6Pjdmu+CgPjB
k6V2qk7FOP/TUdW0rjqx3COfiGE2MKayxxc44KmhRrWzBHqRwautkLQrdVBSHrd4CX/B8thOZgiE
i7dLmueSKP5svrh6HkVOXu4jbnZmdihCt6Og4DbgAtPpSsB8bxZ/xl/AWNxncPU2rboniqLMy09f
b2AISej7SP1fEcGZRnvDQTk5iJ6wtBEdL70AGrcpuol8yRbgqs6TSQVTUfIhXx1TimcTMy1Bh/CV
hN4Ju/5J6lRYyJ2WNupzwbnZeieF0m5sTV/Zj117wdRP74mlr1CkYgve/2yKhdRa81PtI4pnYFP0
jVR4UzOYvrMvzRTRn9AehcaV9ABn5kO+ln/fQGZLjWV2jEl/z7lWdFmUKiI2GmXwxNxQP4Y6HxAD
7kVjrFgwpGkuc6atR6OttgtBzX9Jjs1NvJ3K4e4cSEXs3fUYsKom//pFpZ8kGVMdHJZFBTOPCye1
YiuctAL3YjFER8pxSdadQtN20efwmyj4SPgYu/IfsNIn/mCsSz20f+ARn56QTT/qgre6Nonrnjwd
UC1lS86OvTHlbolBB7VOlbcZCoXNKkIUU9GKBizBI3Vizl+nyoJacb5hs5jHATtv1eZiPWKZJS/u
PmjaGOHgTT6qiqC+rk6f3W2B1swWySD/4f4ZT4LPLY2SxU0BbCQDP1WsfBviYR09uNIHS3Zes+nS
v+1gz14Hopng3/c6Lc6ndwm5PegUFHx5U3RnUeE7w4W3vZk9ealcTfrObv9wo9VqKcQVckxK8RUZ
LucRN101Qx1zCXA4qOZMGcYAoOZznK9LkYmRttMmQ/V/xGonBNHIbDsaCgoN4eYxvlh4cmpYb2Ev
2PKNAB7RYpUmyUGnssGcGoIGmFJALLot4zKwT3d5Z2F+I6WEzGnYs9wh/pakNJkq5wRQbBhM4DGN
hdJ2ddJucwh7K2wvxHSplepiovGpdaVmKsgdzc2Tr4o8hFbWXQG4rCgDGVGKbkkZ3yG9HLvtiS85
tw+9AA9vKX1VK5+rgEEcqjPf57ui6s28a0NgqDYkJnu9dsJXutC49awZ76BNgKWQ+kAvkziJOp1v
Pv6YITVdzCkD1utfMEL6gaYQuFhEhgKVaRZrRweie//2CSpqIBYHyR5kt6TjsyVkMg2JAY7IziMQ
o0oWDb2IhcGxcdgCmwRNnYf3dxafWftDLvBXf7ICasshlzUMXVct5HamiP6X2QOug7/K+UdMbvVp
VQGInbglUo7iqzzLmz6yE+G0pnlmnaKE39k0jnce9uy12H2naSPQb5nsGiyNM36q2x55lHyrOc8x
AF3meSyP+XgQGvQWW9fCzQa7UKVEicgGpQz/azIeduh1DOvQXFAKrCfUrlXqQIFuLNKXIgjkhP4H
UBZ2PpdGQwHWNaKGNHS6SHVn/ayJUaM7um2+07p41SaZ+BoQ+LBPp1zMzRFFrzSHdy/SjW7LTcbT
T2T6ccv0J+YRxQ40Jy0yG1+NvaDDZ1D4luzKpNzY5IKvPHjUBOACMCiFhonZoXevNC6vMXVAwlK6
62t/awh7eKRxOtITiOrkYzZDywHnE2E/IwY4tZIH7ZETkokh0x7G2tOhqeW9p6x3+0LOwc+bQUER
3732u7lDpXSO5jFinrSQ1nTpTgin2rVfrHuvacqUiTUsWdhFJJYXHIFT9ph9ALSucuZ3hhnf2Na8
pAfskSybK5uv6/nbna3pum5q6u9L28oQ0NWjIzslYZTg3u8tgBfrrKwi5JxOveY0XAmwg4BePmNf
A1r4EdGcC2ctVXyT+fLrU77ATiC7C/bYQ2vSDmvdIRV1q+hNxw/E5IuT7QN6K2YLgIEcpWht8XZY
M0mTnk2mgAjXTvHEaNyWCtSmcyiqO25iHQBYDZFLFI6RnTTheii0Z/gWZ0C4Utl+RGKHAAhs8hNX
r6S4iFOm3uFCSBYJf55IYzhOY8TVBzrvXPDByIhGDutiK5cYLBgqdDgi00PwnYE11pERPiAhFbOu
N0/rkpOq8VS7q/+tKr9KaRfndfebRtPUY6GPBoi12rM95u401esQXQsSy1wgR3X3ujjC9oFJsvyW
IVXwWU1vBsIc+8hW/TyrwGUShoYvSHY+lth/+O3OlawpgmM1vj03fTSTOOoq3Edzro3zMTydjtLX
WtyEMgZ4Gl5JIe19PnKzACJCewXPzZx/OJdWC2LL7UDHwSoTOL97a897j0IgOgYW6hUcfZsyRkx6
yKY/enenD2qdUAmrcXESDYK1GOfhS86crIOaA6/KURgRaUIbXRSWA+dRDv/iZyB3cnD0q+laJ13P
lIC6s7KxtEtwU2SQ84Ah+mM1HDXCxyH+zBjKIasLXGQOPWNl7MsZGCZwIqT5f/3/oZvUf7vtEmr9
fPAA9RmvA70b/wewzlCwDwzVzPtfB1C3njj8omAA2ioO723H5QbHfUelQqi27doWCLVOefPv7zms
oBKx8v2lTKsVrM5j4235VEQKWcysXoo4/U80SRBNs+v13677dsiP5AK5FUiGl7uFWG9MZFtXY4uu
PbgNZe0XV+fh79nAgHCpmbtSpGrtpFnFUfrLog8CdxCMbCEYdcyzEfgPxfyHe5MiyGXVqlfDfOB4
FyBeNyyYSp6OLK6psYPTwpfSWsB5Vdq4jwcoEsZp5juuSRSLKJmfyZA2qKFM9YPIdglLE/NZYSnv
SQxh7U464Xm9pW851O12RsARy2ZVZU82Li7wR5l5DmjlHHnD1Ncsdl6Tas5jdY4t1+VIBveEpRtq
IGJXVK8lZTFva3V8U3XN0fK+ik/eT3kNM7Za7it8pVQiUATDLesYL6v5+a6DvgdRqs3ItSuYMiMK
UalhY7R6LUa7n/3fS8C+8J667+feyhDyHGkK/4esCR79N1UoDWIFShLrt/DPhCG0rC4n58SG++vf
LYAAARCk7y9TrjAjxePvt8HYhEB4pULrxpFYg3K7PeXApCIesNGO+OJuSM/i2UqKmNfwdo5WwAsS
EypJ8xiwLkkCtOJRCeh4wReelmWEXT9sApVDS5I2O3dx1cFdferbIQKMOqOam74BzlReQKtvMjDU
91kdYTnr7zHE3u6Pt7g2Tn3qiA+BPY+AEKSnzfkhwt+JWKES5CnNssxG9UPDwv8gvE6MJ10Jvg3F
BdB+++Fsy5eAGJ2H7p6E8fzltq7NmX3cpL6fRVcSNYgKQVJMoR+CDjg+wGQdmlRkGRvhVHLLsNz2
i710dOmhIHfliAadM/SEf5yQcRNZzFPkNW3IJ+xgHr57C87aRTZI2MRZNIld1r6D58/PgmH9aJ0f
iSIQV35VI9Uvvj+ZkHXRR9PdeeeApGrju9gJETxogMkfTUE4kHWHGe4GnXDcY+K9IMAih32ivIti
HK5Aw+H3XzTDUAihWzWTv2bKbqgjuIqoZ6dd92gxIVt7WxPnL0wGKtDeVFicnRcBy2V/JAqYTOMt
/lNKXClkNWM7GR9z77RBE0iMjhJyUoqBXq1w2svl1dWLswzZO4Y1Akjks9T4RHq/wtOl4ZCWmq61
Q9EfINK1BY+0J/cX3PsNRgxYUWhOWPmynvQohvV8x3q2uVEOJNFImc8ZjwY5DE4tzTRyj6/5GY9Z
vJ+wMwZqIa3K+vsxeDYVhyYj/DOiUCx0ABSnJ1h4OVjv0L/VZRY01szikDB5gZdCnh6/XWCxr704
+Z1pwrB92dhOEoohNi5ngPELKHHJ4ZTM2ADmlb/QURbU9iNkq595mhjgjNdtU7yFbgiqxlqyWFdS
yN3YWPiaSINQIM2hOkgNcZIMxVF8deWWVd8sSMWonbnJyWgCLO5OmD53NQ8AL48+LynkMSd7xTEN
nEe320+2FMiqiiHbeso5Y4hFQ4LHCGhedJIYQnfHe0ODyRNXWhL/B2Y5365Ks2G5w45+Yy34R0yx
j6kGsg6pHrUVmop6v1Rbbho6yJrUB0KncPP+an49yyGZvhHzwO/+Ay3jDyzdxFKPrpmI9HrcARwK
U/I8WLgyGljryArWC3jYDPsopLGX2AltBKX5N4zxVy2E0BNuCfN5OOql1gBqEeStxdy5WoMpFzWZ
yyLgVApM4I+s1sQMLCkBknQWbgCH6n38KB13yvhifDE2g4dSE+e7g271an/PaeSluOTnnT/wE84g
nFkShxRO4WLlBPctZ9KHVsO0896LEDJeMX75bA+6lt3dTAuNcaoaI7AjtQIX0ulxuR0ZMD4/E6lA
evQqrG/BA2XPQkROMJgBEgGOJFD+xr4WDsT0dyEEu6G56p6lDelFPNC/7Q9YlQqG0uxSiuSf9Hhk
vUkn6piQ/URsfEZIp7aEYxlTOPwf7W3/oBtwzgYkBGE/CPNJeWQphX9yGifLXGrumKFoOdS9EDXB
aRQCmI/2Vc848BU6VSF7SiZEBaI0maet/hGzine605lmu6NMdtHO5ZlSnoKzU9yrCfkiXRLEbuoN
aLCD+F/f7yMREztZlfdfYSn4KmxtoXjISa4zCBqFghkJjzT+uJUeAlyFUgj7nmnNtd0EnCM26/BO
H2C67mZ911bUS9OsSvZiAip5gMREjUZI43y9pH8aSDKT8SJ/EepxyhCn443WzQcLyvSwqtY4q47B
gFgr0w2EUQiyQw42fYdqoSsNzfijOzXnmAwUbQ4lNkaTgi0qYCIxrxe6PRHE8iqz4mycrAxHvA1f
aQDKUVlnAIj+XFgTCM5+42DhkiYQFb8NPMszB35FcQ==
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
