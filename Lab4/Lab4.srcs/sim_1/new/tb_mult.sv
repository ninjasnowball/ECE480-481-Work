`timescale 1ns / 1ps

module tb_mult();
    logic clk, rst, start;
    logic [3:0] a, b;
    logic busy, done;
    logic [7:0] product;
    
    MultTop dut (.clk(clk), .rst(rst), .start(start), .a(a), .b(b), .busy(busy), .done(done), .product(product));

    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end
    
    initial begin
        rst = 1'b1;
        a = 4'b0100;
        b = 4'b0011;
        #20;
        rst = 1'b0;
        start = 1'b1;
        #10;
        start =1'b0;
        a = 4'b1111;
        b = 4'b0000;
        #60;
        if(product !== (4 * 3)) $error("Error in calculating 4 * 3 as: %d", product);
        rst = 1'b1;
        #20;
        rst = 1'b0;
        start = 1'b1;
        #60;
        start = 1'b0;
        if (product !== 0) $error("Error in multiplying by zero: %d", product);
        a = 4'b0000;
        #60;
        start = 1'b1;
        #60;
        if (product !== 0) $error("Error in multiplying zero by zero: %d", product);
        start =1'b0;
        a = 4'b1111;
        b = 4'b1111;
        #10;
        start = 1'b1;
        #100;
        start =1'b0;
        #100
        if(product !== (15 * 15)) $error("Error in calculating 15 * 15 as: %d", product);
        a = 4'b1100;
        b = 4'b0101;
        #10;
        start = 1'b1;
        #100;
        start = 1'b0;
        #70;
        if(product !== (12 *5)) $error("Error in calculating 12 * 5 as: %d", product);
        start =1'b0;
        a = 4'b0011;
        b = 4'b0110;
        #10;
        start = 1'b1;
        #20;
        start = 1'b0;
        #80;
        if(product !== (3 * 6)) $error("Error in calculating 3 * 6 as: %d", product);
        a = 4'b1110;
        b = 4'b0010;
        #10;
        start = 1'b1;
        #200;
        if(product !== (14 * 2)) $error("Error in calculating 14 * 2 as: %d", product);

        
        $finish();
    end
endmodule
