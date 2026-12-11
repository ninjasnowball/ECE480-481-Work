`timescale 1ns/1ps

module op_block #(parameter int WIDTH = 8) (
  input  logic [WIDTH-1:0] a,
  input  logic [WIDTH-1:0] b,
  input  logic      [1:0] sel,
  output logic [WIDTH-1:0] y,
  output logic       eq,
  output logic       any
);
  
  
  //assign y   = sel ? (a | b) : (a & b);
  
  always_comb begin
    case(sel)
        2'b00: y = a ^ b;
        2'b10: y = a & b;
        2'b11: y = a | b;
        default: y = 0;
    endcase
  end
  
  assign any = |y;
  
  eqN #(.N(WIDTH)) u_eq (
    .a(a),
    .b(b),
    .eq(eq)
  );

endmodule
