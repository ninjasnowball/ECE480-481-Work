`timescale 1ns / 1ps

module Top_Level(
    input logic sw_en,
    input logic sw_dr,
    input logic rst,
    input logic clk,
    output logic [3:0] count
    );
    logic tick_en;
    logic count_en;
    
    tick_generator #(.CYCLES(40000000)) tick_g (.clk(clk), .tick(tick_en));
    //We never reset outside of the generator, so it is not included so that the imlemented hardware can not use it.
    
    assign count_en = tick_en & sw_en;
    
    counter #(.WIDTH(4)) counter_demo (.clk(clk), .rst(rst), .en(count_en), .up(sw_dr), .q(count));
    
endmodule
