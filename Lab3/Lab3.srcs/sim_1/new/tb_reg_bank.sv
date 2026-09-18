`timescale 1ns / 1ps

module tb_reg_bank;
	logic clk, rst, wr_en48, wr_en84;
	logic [7:0] wr_addr8;
	logic [3:0] wr_addr4;
	logic [7:0] wr_data8;
	logic [3:0] wr_data4;
	logic [7:0] rd_addr8 = 5;
	logic [3:0] rd_addr4 = 2;
	logic [7:0] rd_data8;
	logic [3:0] rd_data4;
	
	reg_bank #(.W(4),.M(8)) dut84 (.clk(clk),.rst(rst),.wr_en(wr_en84),.wr_addr(wr_addr8),.wr_data(wr_data4),.rd_addr(rd_addr8),.rd_data(rd_data4));
	reg_bank #(.W(8),.M(4)) dut48 (.clk(clk),.rst(rst),.wr_en(wr_en48),.wr_addr(wr_addr4),.wr_data(wr_data8),.rd_addr(rd_addr4),.rd_data(rd_data8));
	
	initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end
    
    //TODO: Run through all of the tests
    initial begin
        rst = 1'b0;
        wr_en48 = 1'b1;
        for(int i = 0; i<4; i++)begin
           wr_data8 = i+5;
           wr_addr4 = i;
           #20; //waiting this long to make sure it hits a clock cycle.
        end
        wr_en48 = 1'b0;
        
        wr_en84 = 1'b1;
        for(int i =0; i <8; i++) begin
            wr_data4 = i % 4;
            wr_addr8 = i;
            #20;
        end
        wr_en84 = 1'b0;
        #50;
        
        for(int i = 3; i >= 0; i--)begin
            rd_addr4 = i;
            #7;
            if(rd_data8 != i+5) $error("4 reg 8 read wrong: addr: %0d, data: %0d, expected: %0d", rd_addr4, rd_data8, i+5);
        end
        for(int i = 7; i >= 0; i--)begin
            rd_addr8 = i;
            #7;
            if (rd_data4 != i % 4) $error("8 reg 4 read wrong: addr: %0d, data: %0d, expected: %0d", rd_addr8, rd_data4, i%4);
        end
        wr_addr4 = 2;
        wr_data8 = 16;
        wr_en48 = 1'b1;
        #6;
        rd_addr4 = 2;
        #8;
        if(rd_data8 != 16) $error("4 reg 8 read wrong: addr: %0d, data: %0d, expected: 16", rd_addr4, rd_data8);
        #10;
        rst = 1'b1;
        #10;
        for(int i = 3; i >= 0; i--)begin
            rd_addr4 = i;
            #7; //waiting an amount of time not on the clock to show asynch
            if(rd_data8 != 0) $error("4 reg 8 read wrong: addr: %0d, data: %0d, expected: 0", rd_addr4, rd_data8);
        end
        for(int i = 7; i >= 0; i--)begin
            rd_addr8 = i;
            #7; //waiting an amount of time not on the clock to show asynch
            if (rd_data4 != 0) $error("8 reg 4 read wrong: addr: %0d, data: %0d, expected: 0", rd_addr8, rd_data4);
        end
        $finish();
    end
    //TODO: Selfchecking
endmodule
