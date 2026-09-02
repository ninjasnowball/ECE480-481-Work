`timescale 1ns / 1ps

module tb_cmp2();
	logic [1:0] a, b;
	logic agtb, aeqb, altb;
	cmp2 dut (.a(a), .b(b), .agtb(agtb), .aeqb(aeqb), .altb(altb));
	
	//Go through all possible inputs
	initial begin
		for (int ai = 0; ai < 4; ai++)begin
		  for (int bi = 0; bi <4; bi++)begin
		      a=ai; b=bi; #10;
		  end
		end
		$display("All tests finished");
		$finish;
	end
	
	//Any time a, b, agtb, aeqb, and altb change, check if the results are consistent with what we want
	always_comb begin 
		if (agtb !== (a > b))  
			$error("agtb failed for a=%0d b=%0d", a, b);  
		if (aeqb !== (a == b))  
			$error("aeqb failed for a=%0d b=%0d", a, b);  
		if (altb !== (a < b))  
			$error("altb failed for a=%0d b=%0d", a, b);  
	end
	
endmodule
