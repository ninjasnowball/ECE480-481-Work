`timescale 1ns / 1ps

module timing_top(
    input logic clk,
    input logic rst, wr_en168, rd_en168,
    output logic empty168, full168,
    input logic [7:0] wr_data168, 
    output logic [7:0] rd_data168
);

    

    
    FIFO #(.DEPTH(16), .WIDTH(8)) dut168 (.clk(clk), .rst(rst), .wr_en(wr_en168), .rd_en(rd_en168), .empty(empty168), .full(full168), .wr_data(wr_data168), .rd_data(rd_data168));

endmodule
