`timescale 1ns/1ps

module branch_decision (
  input  logic [1:0] mode,
  input  logic       eq,
  input  logic       any,
  output logic       take
);

  always_comb begin
    case (mode)
      2'b00: take = 1'b0;
      2'b01: take = eq;
      2'b10: take = any;
      2'b11: take = 1'b1;
    endcase
  end

endmodule
