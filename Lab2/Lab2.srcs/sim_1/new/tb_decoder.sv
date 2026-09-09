`timescale 1ns / 1ps

module tb_decoder ();
   logic [1:0] a24;
   logic [3:0] y24;
   logic [2:0] a38;
   logic [7:0] y38;
    
    decoder #(.N(2)) dut24 (.a(a24),.y(y24));
    decoder #(.N(3)) dut38 (.a(a38),.y(y38));
    
    initial begin
		for (int ai = 0; ai < 4; ai++)begin
            a24 = ai;
            #20;
            if (~y24[a24]) $error("Incorrect output in 2-4 y=%0d, a=%0d",y24,a24);
        end
        for (int ai = 0; ai < 8; ai++)begin
            a38 = ai;
            #20;
            if (~y38[a38]) $error("Incorrect output in 3-8 y=%0d, a=%0d",y38,a38);
        end
        $display("All tests have finished");
		$finish;
	end
endmodule
