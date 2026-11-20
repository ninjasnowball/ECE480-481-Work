`timescale 1ns / 1ps
module top_level(
    input logic [1:0] display_addr,
    output logic [7:0] display,
    output logic [3:0] pc,
    output logic halt, illegal, running,
    input logic rst, clk
    );
    logic rst_meta, rst_stable;
    logic  [7:0] r0, r1, r2, r3;
    logic [1:0] debug_sel;
    logic [7:0] debug_reg;
    logic [7:0] debug_ir;
    logic [2:0] debug_state;
    
    assign running = ~halt;
    
    always_ff @(posedge clk) begin
        rst_meta <= rst;
        rst_stable <= rst_meta;
        
        case(display_addr) 
            2'b00: display <= r0;
            2'b01: display <= r1;
            2'b10: display <= r2;
            2'b11: display <= r3;
        endcase
    end
    
    stored_cpu #(.MEM_FILE("program_long.mem")) cpu (
        .clk(clk), .rst(rst_stable),
        .debug_pc(pc),
        .halted(halt), .illegal_instr(illegal),
        .debug_r0(r0), .debug_r1(r1),
        .debug_r2(r2), .debug_r3(r3),
        .debug_sel(debug_sel), .debug_reg(debug_reg), .debug_ir(debug_ir), .debug_state(debug_state)
    );
    
endmodule
