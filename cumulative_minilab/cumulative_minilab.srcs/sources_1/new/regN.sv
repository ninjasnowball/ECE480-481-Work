`timescale 1ns / 1ps

module regN #(parameter int WIDTH = 8)(
	input logic clk, rst, en,
	input logic [WIDTH-1:0] d,
	output logic [WIDTH-1:0] q
);
	always_ff @(posedge clk) begin
		if (rst) q <= '0;
		else if (en) q <= d;
	end
endmodule
