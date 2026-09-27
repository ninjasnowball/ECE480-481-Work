`timescale 1ns / 1ps

module MultTop(
    input logic clk, rst, start,
    input logic [3:0] a, b, 
    output logic busy, done,
    output logic [7:0] product
    );
    
    logic [3:0] count;
    logic en, count_b;
    
    MultControl control (.clk(clk), .rst(rst), .start(start), .count_b(count_b), .busy(busy), .done(done), .store(store), .b(b));
    MultData datapath (.clk(clk), .a(a), .b(b), .store(store), .product(product), .en(busy),.count_b(count_b), .rst(rst));
endmodule
