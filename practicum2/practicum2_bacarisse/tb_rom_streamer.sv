`timescale 1ns / 1ps

module tb_rom_streamer();
    logic clk = 1'b0;
    always #5 clk = ~clk;
    logic rst = 1'b1;
    
    logic start;
    logic [3:0] start_addr;
    logic [4:0] length;
    logic [7:0] data_out;
    logic valid;
    logic busy;
    logic done;
    
    rom_streamer dut (
        .clk(clk),
        .rst(rst),
        .start(start),
        .start_addr(start_addr),
        .length(length),
        .data_out(data_out),
        .valid(valid),
        .busy(busy),
        .done(done)
    );
    
    task automatic run (input logic [3:0] addr, input logic [4:0] l);
        start_addr = addr;
        length = l;
        rst = 1'b0;
        #10;
        start = 1'b1;
        #10;
        start = 1'b0;
    endtask
    
    logic [2:0] test = 1;
    initial begin
        #20;
        run(4'd2, 5'd3);
        #200;
        rst = 1'd1;
        #10;
        run(4'd15,5'd3);
        test = 2;
        #200;
        run(4'd4,5'd1);
        test = 3;
        #100;
        $finish();
    end
    
    logic [2:0] valids;
    logic [7:0] seen [7:0];
    
    always @(posedge start) begin
        valids <= 0;
        seen = {0,0,0,0,0,0,0,0};
    end
    
    always @(posedge valid) begin
        valids <= valids + 1;
        seen[valids] = data_out;
    end
    
    always @(posedge done) begin
        case(test)
            1: begin
                if(valids != 3) $error("Test 1: incorrect number of valids: %0d", valids);
                
                if(seen[0] != 8'hF0) $error("Test 1: expecting F0, got %0h", seen[0]);
                if(seen[1] != 8'h0F) $error("Test 1: expecting 0F, got %0h", seen[1]);
                if(seen[2] != 8'h81) $error("Test 1: expecting 81, got %0h", seen[2]);

            end
            2: begin
                if(valids != 3) $error("Test 2: incorrect number of valids: %0d", valids);
                
                if(seen[0] != 8'hFF) $error("Test 2: expecting F0, got %0h", seen[0]);
                if(seen[1] != 8'hA5) $error("Test 2: expecting A5, got %0h", seen[1]);
                if(seen[2] != 8'h3C) $error("Test 2: expecting 3C, got %0h", seen[2]);
                
            end
            3: begin
                if(valids != 1) $error("Test 3: incorrect number of valids: %0d", valids);
                
                if(seen[0] != 8'h81) $error("Test 3: expecting 81, got %0h", seen[0]);
                
            end
        endcase
    end
    
    logic [7:0] done_count;
    always @(posedge clk) begin
        if (rst) done_count <= 0;
        if (done) done_count <= done_count + 1;
        if (done_count > 2) $error("Done is greater than one cycle"); //There should be two posedges seen
    end
    
endmodule
