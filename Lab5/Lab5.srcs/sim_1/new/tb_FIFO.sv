`timescale 1ns / 1ps

module tb_FIFO();
    logic clk, rst, wr_en48, wr_en54, rd_en48, rd_en54, empty48, empty54, full48, full54;
    logic [7:0] wr_data48, rd_data48;
    logic [3:0] wr_data54, rd_data54;

    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end
    
    FIFO #(.DEPTH(4), .WIDTH(8)) dut48 (.clk(clk), .rst(rst), .wr_en(wr_en48), .rd_en(rd_en48), .empty(empty48), .full(full48), .wr_data(wr_data48), .rd_data(rd_data48));
    FIFO #(.DEPTH(5), .WIDTH(4)) dut54 (.clk(clk), .rst(rst), .wr_en(wr_en54), .rd_en(rd_en54), .empty(empty54), .full(full54), .wr_data(wr_data54), .rd_data(rd_data54));


    initial begin
        rst = 1'b1;
        if (~empty48 || full48) $error("Initial empty and full for 4-8 wrong");
        if (~empty54 || full54) $error("Initial empty and full for 5-4 wrong");
        
        #10;
        
        rst = 1'b0;
        rd_en48 = 1'b1;
        rd_en54 = 1'b1;
        
        #10;
        
        
        #10;
        
        if(rd_data48 != 0) $error("4-8 reading value: %0d when empty",rd_data48);
        if(rd_data54 != 0) $error("5-4 reading value: %0d when empty",rd_data54);
        
        rd_en48 = 1'b0;
        rd_en54 = 1'b0;
        
        wr_data48 = 3;
        wr_data54 = 3;
        wr_en48 = 1'b1;
        wr_en54 = 1'b1;
        
        #10;
        
        wr_en48 = 1'b0;
        wr_en54 = 1'b0;
        rd_en48 = 1'b1;
        rd_en54 = 1'b1;
        
        if(empty48)$error("4-8 empty but shouldn't be");
        if(empty54)$error("5-4 empty but shouldn't be");
        
        #10;
        
        
        if(~empty48)$error("4-8 not empty but should be");
        if(~empty54)$error("5-4 not empty but should be");
        
        #10;
        
        if(rd_data48 != 3) $error("4-8 reading value: %0d when expecting: 3",rd_data48);
        if(rd_data54 != 3) $error("5-4 reading value: %0d when expecting: 3",rd_data54);
        
        wr_en48 = 1'b1;
        wr_en54 = 1'b1;
        rd_en48 = 1'b1;
        rd_en54 = 1'b1;
        wr_data48 = 5;
        wr_data54 = 5;
        
        #10;
        
        
        wr_en48 = 1'b0;
        wr_en54 = 1'b0;
        rd_en48 = 1'b0;
        rd_en54 = 1'b0;
        
        #10;
        
        if(rd_data48 != 3) $error("4-8 reading value: %0d when expecting: 3",rd_data48);
        if(rd_data54 != 3) $error("5-4 reading value: %0d when expecting: 3",rd_data54);
        
        
        for(int i = 0; i<5; i++) begin
            wr_en48 = 1'b1;
            wr_data48 = i;
            #10;
        end
        wr_en48 = 1'b0;
        
        for(int i = 0; i<6; i++) begin
            wr_en54 = 1'b1;
            wr_data54 = i;
            #10;
        end
        wr_en54 = 1'b0;
        
        #10;
        
        wr_data48 = 1;
        wr_data54 = 1;
        wr_en48 = 1'b1;
        wr_en54 = 1'b1;
        rd_en48 = 1'b1;
        rd_en54 = 1'b1;
        
        #10;
        wr_en48 = 1'b0;
        wr_en54 = 1'b0;
        rd_en48 = 1'b1;
        rd_en54 = 1'b1;
        
        if(rd_data48 != 5) $error("4-8 full read+write reading value: %0d when expecting: 5",rd_data48);
        if(rd_data54 != 5) $error("5-4 full read+write reading value: %0d when expecting: 5",rd_data54);
        
        #10;
        
        if(rd_data48 != 0) $error("4-8 continuous read reading value: %0d when expecting: 0",rd_data48);
        if(rd_data54 != 0) $error("5-4 continuous read reading value: %0d when expecting: 0",rd_data54);
        
        #10;
        
        if(rd_data48 != 1) $error("4-8 continuous read reading value: %0d when expecting: 1",rd_data48);
        if(rd_data54 != 1) $error("5-4 continuous reading value: %0d when expecting: 1",rd_data54);
        
        wr_data48 = 3;
        wr_data54 = 3;
        wr_en48 = 1'b1;
        wr_en54 = 1'b1;
        rd_en48 = 1'b1;
        rd_en54 = 1'b1;
        #10;
        
        if(rd_data48 != 2) $error("4-8 continuous read reading value: %0d when expecting: 2",rd_data48);
        if(rd_data54 != 2) $error("5-4 continuous reading value: %0d when expecting: 2",rd_data54);
        wr_en48 = 1'b0;
        wr_en54 = 1'b0;
        
        #10
        
        if(rd_data48 != 3) $error("4-8 simultaneous read+write reading value: %0d when expecting: 3",rd_data48);
        if(rd_data54 != 3) $error("5-4 simultaneous read+write reading value: %0d when expecting: 3",rd_data54);
        
        
        $finish();
    end
endmodule