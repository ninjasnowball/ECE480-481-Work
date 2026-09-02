`timescale 1ns / 1ps


module cmp2(
	input logic [1:0] a, b,
	output logic agtb, aeqb, altb
);
	logic [1:0] gt, eq, lt;
	//Compare less significant bits
	cmp1 u0(.a(a[0]), .b(b[0]), .gt(gt[0]), .eq(eq[0]), .lt(lt[0]));
	
	//compare more significant bits
	cmp1 u1(.a(a[1]), .b(b[1]), .gt(gt[1]), .eq(eq[1]), .lt(lt[1]));
	
	//determine if a > b
	assign agtb = gt[1] | (eq[1] & gt[0]);
	
	//determine if a = b
	assign aeqb = eq[0] & eq[1];
	
	//determine if a < b
	assign altb = lt[1] | (eq[1] & lt[0]);
	
endmodule
