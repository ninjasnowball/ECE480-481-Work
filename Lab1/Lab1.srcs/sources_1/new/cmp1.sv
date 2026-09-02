`timescale 1ns/1ps

module cmp1(
	input logic a, b,
	output logic gt, eq, lt
);
    //Determine greater than
	assign gt = a & ~b;
	
	//Determine equality
	assign eq = (a & b) | (~a & ~b);
	
	//Determine less than
	assign lt = ~a & b;
	 
endmodule