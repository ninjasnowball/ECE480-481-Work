`timescale 1ns / 1ps

module top_level(
    input logic clk,
    input logic rst, wr_en168, wr_en10248, rd_en168, rd_en10248, empty168, empty10248, full168, full10248,
    input logic [7:0] wr_data168, wr_data10248,
    output logic [7:0] rd_data168, rd_data10248
);

    
    //FIFO #(.DEPTH(16), .WIDTH(8)) dut168 (.clk(clk), .rst(rst), .wr_en(wr_en168), .rd_en(rd_en168), .empty(empty168), .full(full168), .wr_data(wr_data168), .rd_data(rd_data168));
    FIFO #(.DEPTH(1024), .WIDTH(8)) dut10248 (.clk(clk), .rst(rst), .wr_en(wr_en10248), .rd_en(rd_en10248), .empty(empty10248), .full(full10248), .wr_data(wr_data10248), .rd_data(rd_data10248));


endmodule
