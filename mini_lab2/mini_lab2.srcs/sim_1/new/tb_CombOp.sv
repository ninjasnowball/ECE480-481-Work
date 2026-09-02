`timescale 1ns / 1ps


module tb_CombOp;

    logic [3:0]  a,b;
    logic        sel;
    logic [3:0]  y;
    logic        eq,any;
    
    CombOp dut (
        .a(a),
        .b(b),
        .sel(sel),
        .y(y),
        .eq(eq),
        .any(any)
    );
    
    initial begin
        a = 4'b1010; b = 4'b1100; sel = 0;
        #20;
        if (y !== 4'b1000)
            $error("AND case failed");
            
        sel = 1;
        #20;
        if (y !== 4'b1110)
            $error("OR case failed");
            
        a = 4'b0101; b = 4'b0101;
        #20;
        if (eq !== 1'b1)
            $error("Equality case failed");
            
        $display("Tests complete.");
        $finish;
    end

endmodule
