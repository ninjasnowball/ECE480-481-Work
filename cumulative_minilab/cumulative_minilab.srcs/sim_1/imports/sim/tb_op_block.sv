`timescale 1ns / 1ps

module tb_op_block;

  logic [3:0] a;
  logic [3:0] b;
  logic [3:0] y;
  logic       sel;
  logic       eq;
  logic       any;

  op_block dut (
    .a(a),
    .b(b),
    .sel(sel),
    .y(y),
    .eq(eq),
    .any(any)
  );

  initial begin
    a = 4'b1010;
    b = 4'b1100;
    sel = 1'b0;
    #20;
    if (y !== 4'b1000)
      $error("AND case failed");

    sel = 1'b1;
    #20;
    if (y !== 4'b1110)
      $error("OR case failed");

    a = 4'b0101;
    b = 4'b0101;
    #20;
    if (eq !== 1'b1)
      $error("Equality case failed");

    $display("Tests completed.");
    $finish;
  end

endmodule
