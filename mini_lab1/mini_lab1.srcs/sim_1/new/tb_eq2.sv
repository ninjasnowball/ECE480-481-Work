`timescale 1ns / 1ps

module tb_eq2(
	);
	logic [1:0] a, b;
	logic aeqb;
	eq2 dut (.a(a), .b(b), .aeqb(aeqb));
	
	initial begin
		for (int ai = 0; ai < 4; ai++)begin
		  for (int bi = 0; bi <4; bi++)begin
		      a=ai; b=bi; #10;
		  end
		end
		$finish;
	end
	initial begin
        $display(" t a b | aeqb");
        $monitor("%3t %b %b | %b",
                $time, a, b, aeqb);
    end
	
endmodule
