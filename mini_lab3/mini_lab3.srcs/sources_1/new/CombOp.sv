`timescale 1ns / 1ps

module CombOp(
    input logic [3:0]  a,b,
    input logic        sel,
    output logic [3:0] y,
    output logic       eq,any
    );
    
    assign y = sel ? (a|b) : (a&b);
    assign eq = a == b;
    assign any = |(y);
    
    //always_comb begin
    //    y = sel ? (a|b):(a&b);
    //    eq = a == b;
    //    any = |y;
    //end
endmodule

