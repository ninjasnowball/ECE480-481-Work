module Bac_Final_Top #(parameter MEM_FILE = "program_sub.mem")(
	input logic clk,
	input logic rx,
	input logic rst,
	output logic tx,
	output logic input_req,
	output logic halted,
	output logic illegal_instr
);
    logic rx_done, tx_done, tx_await,tx_delay, tx_start;
    logic [7:0] rx_data, tx_data;
    
    stored_cpu #(.MEM_FILE(MEM_FILE)) u_cpu (
        .clk(clk), .rst(rst), .rx_done(rx_done), .rx_data(rx_data), .tx_done(tx_done),
        .rx_await(input_req), .tx_await(tx_await), .tx_data(tx_data),.halted(halted),
        .illegal_instr(illegal_instr) 
    );
    
    uart_tx u_tx(
        .clk(clk), .rst(rst), .start(tx_await), .done(tx_done), .data(tx_data), .tx(tx)
    );
    
    uart_rx u_rx(
        .clk(clk), .rst(rst), .start(input_req), .rx(rx), .data(rx_data), .done(rx_done)
    );

endmodule