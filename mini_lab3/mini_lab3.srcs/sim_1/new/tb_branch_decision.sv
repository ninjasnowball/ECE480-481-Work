`timescale 1ns / 1ps

module tb_branch_decision;
    logic [1:0] mode;
    logic eq, any, take, expected;
    branch_decision dut (.mode(mode), .eq(eq), .any(any), .take(take));
    
    initial begin
        for (int m = 0; m < 4; m++)begin
            for (int e = 0; e < 2; e++) begin
                for (int a = 0; a <2; a++)begin
                    //Change inputs
                    mode = m;
                    eq = e;
                    any = a;
                    #25; //Wait for propagation
                    
                    //Determine expected values:
                    if (mode == 2'b00)
                        expected = 1'b0;
                    else if (mode == 2'b01)
                        expected = eq;
                    else if (mode == 2'b10)
                        expected = any;
                    else
                        expected = 1'b1;
                        
                    //Compare expected to take:
                    if (take !== expected)
                        $error("mode=%b eq=%b any=%b: expected=%b, but take=%b", mode, eq, any, expected, take);
                end
            end
        end
        $display("All test completed");
        $finish;
    end
endmodule
