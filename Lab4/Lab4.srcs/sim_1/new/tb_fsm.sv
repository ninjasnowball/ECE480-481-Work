`timescale 1ns / 1ps

module tb_fsm();
    logic clk, rst, side_req, timer_done;
    logic main_green, main_yellow, main_red, side_green, side_yellow, side_red;
    
    fsm dut(.clk(clk),.rst(rst),.side_req(side_req), .timer_done(timer_done), .main_green(main_green), .main_yellow(main_yellow), .main_red(main_red), .side_green(side_green), .side_yellow(side_yellow), .side_red(side_red));

    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end
    
    
endmodule
