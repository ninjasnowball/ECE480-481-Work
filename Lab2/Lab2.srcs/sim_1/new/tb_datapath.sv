`timescale 1ns / 1ps


module tb_datapath();
    logic [3:0] a, b, result;
    logic [1:0] op;
    logic zero;
    
    datapath dut(.a(a),.b(b),.op(op),.result(result),.zero(zero));

    initial begin
        logic [3:0] plus;
		for (int ai = 0; ai < 16; ai++)begin
            for (int bi = 0; bi < 16; bi++)begin
                for (int opi = 0; opi < 4; opi++)begin
                    a = ai;
                    b = bi;
                    op = opi;
                    #20;
                    if (op == 0) begin
	                   plus = a + b;
	                   if (plus != result) $error("Addition error: a=%0d, b=%0d, op=%0d, result=%0d",a,b,op,result);
	               end else if (op == 1) begin
	                   if ((a-b) != result) $error("Subtraction error: a=%0d, b=%0d, op=%0d, result=%0d",a,b,op,result);
	               end else if (op == 2) begin
	                   if ((a&b) != result) $error("And error: a=%0d, b=%0d, op=%0d, result=%0d",a,b,op,result);
	               end else if (op == 3) begin
	                   if ((a|b) != result) $error("Or error: a=%0d, b=%0d, op=%0d, result=%0d",a,b,op,result);
	               end
	               if (result == 0 && ~zero) $error("Zero error: a=%0d, b=%0d, op=%0d, result=%0d, zero=%0d",a,b,op,result,zero);
                end
            end
		  end
		$display("All tests have finished");
		$finish;
	end
endmodule