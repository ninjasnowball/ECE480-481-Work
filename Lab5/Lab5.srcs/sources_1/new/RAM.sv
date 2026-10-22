`timescale 1ns / 1ps

module RAM #(parameter int WIDTH = 8, parameter int DEPTH = 8)(
    input logic clk, rst, wr_en, rd_en,
    input logic [$clog2(DEPTH):0] wr_addr, rd_addr,
    input logic [WIDTH-1:0] wr_data,
    output logic [WIDTH-1:0] rd_data
    );
    
    localparam int ADDR_W = $clog2(DEPTH);
    
    logic [WIDTH-1:0] mem [0:DEPTH-1];
    
    always_ff @(posedge clk) begin
        if (rst) rd_data <= '0;
        else begin
            if (rd_en) rd_data <= mem[rd_addr];
            if (wr_en) mem[wr_addr] <= wr_data;
        end
    end 
endmodule
