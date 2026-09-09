module datapath(
	input logic [3:0] a,b,
	input logic [1:0] op,
	output logic [3:0] result,
	output logic zero
);
    logic [3:0] plus, minus, aandb, aorb;
	always_comb begin
        plus = a + b; //this could output 5 bits, just throw away the carry
        minus = a - b;
        aandb = a & b;
        aorb = a | b;
		zero = (result == 4'b0000) ? 1'b1 : 1'b0;
	end
	
	mux4_case mux(.d0(plus),.d1(minus),.d2(aandb),.d3(aorb),.sel(op),.y(result));
endmodule