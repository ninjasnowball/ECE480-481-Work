`timescale 1ns / 1ps

module tb_RAM();
    logic clk, rst, wr_en88, rd_en88, wr_en164, rd_en164;
    logic [3:0] wr_addr88, rd_addr88;
    logic [7:0] wr_data88, rd_data88;
    logic [4:0] wr_addr164, rd_addr164;
    logic [2:0] wr_data164, rd_data164;
    
    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    RAM #(.DEPTH(8),.WIDTH(8)) dut88(.clk(clk), .rst(rst), .wr_en(wr_en88), .rd_en(rd_en88), .wr_addr(wr_addr88), .rd_addr(rd_addr88), .wr_data(wr_data88), .rd_data(rd_data88));
    RAM #(.DEPTH(16), .WIDTH(4)) dut164(.clk(clk), .rst(rst), .wr_en(wr_en164), .rd_en(rd_en164), .wr_addr(wr_addr164), .rd_addr(rd_addr164), .wr_data(wr_data164), .rd_data(rd_data164));


    initial begin
        rst = 0;
        wr_en88 = 1;
        for(int i = 0; i<8; i++)begin
           wr_data88 = i+5;
           wr_addr88 = i;
           #20; //waiting this long to make sure it hits a clock cycle.
        end
        wr_en88 = 1'b0;
        
        wr_en164 = 1'b1;
        for(int i =0; i <16; i++) begin
            wr_data164 = i % 4;
            wr_addr164 = i;
            #20;
        end
        wr_en164 = 1'b0;
        
        rd_en88 = 1'b1;
        for(int i = 7; i >= 0; i--)begin
            rd_addr88 = i;
            #10;
            if(rd_data88 != i+5) $error("RAM 8-8 read wrong: addr: %0d, data: %0d, expected: %0d", rd_addr88, rd_data88, i+5);
        end
        rd_en88 = 1'b0;
        
        rd_en164 = 1'b1;
        for(int i = 15; i >= 0; i--)begin
            rd_addr164 = i;
            #10;
            if (rd_data164 != i % 4) $error("RAM 16-4 read wrong: addr: %0d, data: %0d, expected: %0d", rd_addr164, rd_data164, i%4);
        end
        rd_en164 = 1'b0;
        
        #10;
        
        if (rd_data88 != 5) $error("RAM 8-8 read retention not working; expecting: 5, got: %0d", rd_data88);
        if (rd_data164 != 0) $error("RAM 16-4 read retention not working; expecting: 0, got: %0d", rd_data164);
    
        rst = 1;
        #15;
        
        if (rd_data88 != 0) $error("RAM 8-8 read retention not working; expecting: 0, got: %0d", rd_data88);
        if (rd_data164 != 0) $error("RAM 16-4 read retention not working; expecting: 0, got: %0d", rd_data164);
        
        rst = 0;
        
        #12;
        
        wr_en88 = 1'b1;
        wr_en164 = 1'b1;
        
        rd_en88 = 1'b1;
        rd_en164 = 1'b1;
        
        wr_addr88 = 5;
        wr_addr164 = 11;
        
        wr_data88 = 3;
        wr_data164 = 2;
        
        rd_addr88 = 4;
        rd_addr164 = 10;
        
        #10;
        
        wr_en88 = 1'b0;
        wr_en164 = 1'b0;
        
        if (rd_data88 != 9) $error("RAM 8-8 read and write at the same time not working; expecting: 9, got: %0d", rd_data88);
        if (rd_data164 != 2) $error("RAM 16-4 read and write at the same time not working; expecting: 2, got: %0d", rd_data164);
        
        #10;
        
        rd_addr88 = 5;
        rd_addr164 = 11;
        
        #10;
        
        if (rd_data88 != 3) $error("RAM 8-8 read and write at the same time not working; expecting: 3, got: %0d", rd_data88);
        if (rd_data164 != 2) $error("RAM 16-4 read and write at the same time not working; expecting: 2, got: %0d", rd_data164);
        
        #10;
        
        wr_en88 = 1'b1;
        wr_en164 = 1'b1;
        
        rd_en88 = 1'b1;
        rd_en164 = 1'b1;
        
        wr_addr88 = 4;
        wr_addr164 = 10;
        
        wr_data88 = 6;
        wr_data164 = 8;
        
        rd_addr88 = 4;
        rd_addr164 = 10;
        
        #11;
        
        if (rd_data88 != 9) $error("RAM 8-8 read and write to same register not working; expecting: 9, got: %0d", rd_data88);
        if (rd_data164 != 2) $error("RAM 16-4 read and write to same register not working; expecting: 2, got: %0d", rd_data164);
        
        $finish();
    end
endmodule
