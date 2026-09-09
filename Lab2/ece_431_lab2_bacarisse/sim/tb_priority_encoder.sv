`timescale 1ns / 1ps


module tb_priority_encoder();
   logic [3:0] req;
   logic [1:0] code;
   logic valid;
    
    priority_encoder dut (.req(req), .code(code),.valid(valid));
    
    initial begin
		for (int reqi = 0; reqi < 16; reqi++)begin
            req = reqi;
            #20;
            if ((valid && (req === 0))|| (~valid && req))
	           $error("Error in valid: %0d with req: %0d and code: %0d", valid, req, code);
		    if((req > 7) && (code !== 3)) 
		       $error("Incorrect ouput 3: req: %0d, code: %0d, valid: %0d", req, code, valid);
		    else if((req > 3) && (req < 8)&& (code !== 2))
		       $error("Incorrect ouput 2: req: %0d, code: %0d, valid: %0d", req, code, valid);
		    else if((req > 1)&& (req < 4) && (code !== 1))
		       $error("Incorrect ouput 1: req: %0d, code: %0d, valid: %0d", req, code, valid);
		    else if((req > 0) && (req < 2) && (code !== 0))
		       $error("Incorrect ouput 0: req: %0d, code: %0d, valid: %0d", req, code, valid);
        end
        $display("All tests have finished");
		$finish;
	end
endmodule
