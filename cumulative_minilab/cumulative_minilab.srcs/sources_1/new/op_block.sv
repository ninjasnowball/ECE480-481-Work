`timescale 1ns / 1ps

module op_block#(parameter int WIDTH = 4)(
    input logic [WIDTH-1:0]  a,b,
    input logic        sel,
    output logic [WIDTH-1:0] y,
    output logic       eq,any
    );
    
    assign y = sel ? (a|b) : (a&b);
    //assign eq = a == b; //Will use generate for loop instead just cause
    assign any = |(y);
    eqN #(.N(WIDTH))u_eq(.a(a),.b(b),.eq(eq));

endmodule

