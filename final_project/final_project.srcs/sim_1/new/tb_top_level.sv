`timescale 1ns / 1ps

module tb_top_level();
    logic clk = 1'b0, rx, tx, rst = 1'b1, input_req, halted;
    logic [7:0] sim_data = 8'h07;
    
    always #5 clk = ~clk;
    
    initial begin
        #20;
        rst = 1'b0;
    end
    
    Bac_Final_Top dut (.clk(clk), .rx(rx), .tx(tx), .rst(rst), .input_req(input_req), .halted(halted));
    
    uart_tx computer_sim (.clk(clk),.rst(rst),.start(input_req), .tx(rx), .data(sim_data));
endmodule
