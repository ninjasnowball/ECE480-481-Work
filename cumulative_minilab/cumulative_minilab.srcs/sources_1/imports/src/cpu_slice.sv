`timescale 1ns/1ps

module cpu_slice #(parameter int WIDTH = 4) (
  input  logic [WIDTH-1:0] a,
  input  logic [WIDTH-1:0] b,
  input  logic [1:0] branch_mode,
  input  logic       op_sel,
  output logic [WIDTH-1:0] result,
  output logic       take_branch
);

  logic eq;
  logic any;

  op_block #(.WIDTH(WIDTH)) u_op (
    .a(a),
    .b(b),
    .sel(op_sel),
    .y(result),
    .eq(eq),
    .any(any)
  );

  branch_decision u_branch (
    .mode(branch_mode),
    .eq(eq),
    .any(any),
    .take(take_branch)
  );
  
endmodule
