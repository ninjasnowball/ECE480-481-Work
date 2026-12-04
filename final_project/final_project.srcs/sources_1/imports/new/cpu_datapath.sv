module cpu_datapath #(
    parameter MEM_FILE = "program_test.mem"
)(
    input  logic       clk,
    input  logic       rst,
    input  logic       rom_en,
    input  logic       ir_en,
    input  logic       alu_result_en,
    input  logic       reg_wr_en,
    input  logic       pc_en,
    input  logic       wb_sel_imm,
    input  logic [7:0] rx_data,
    
    output logic [3:0] pc,
    output logic [15:0] rom_data,
    output logic [15:0] ir,
    output logic [3:0] opcode,
    output logic [2:0] rd,
    output logic [2:0] rs,
    output logic [5:0] imm6,
    output logic       is_rtype,
    output logic       is_ldi,
    output logic       is_halt,
    output logic       is_jump,
    output logic       is_uart,
    output logic       is_valid,
    output logic [3:0] alu_op,
    output logic [7:0] operand_a,
    output logic [7:0] operand_b,
    output logic [7:0] alu_y,
    output logic [7:0] alu_q,
    output logic [7:0] wb_data,
    output logic [7:0] r0,
    output logic [7:0] r1,
    output logic [7:0] r2,
    output logic [7:0] r3,
    output logic [7:0] tx_data
);

    logic take_branch;
    assign take_branch = is_jump ? operand_b !== 0 : 1'b0;
    logic [3:0] branch_target; 
    assign branch_target = operand_a % 16;

    program_counter #(.WIDTH(4)) u_pc (
        .clk(clk), .rst(rst), .en(pc_en),
        .take_branch(take_branch), .branch_target(branch_target), .pc(pc)
    );

    // The ROM output is registered.
    cpu_rom #(.MEM_FILE(MEM_FILE)) u_rom (
        .clk(clk), .en(rom_en), .addr(pc), .data(rom_data)
    );

    regN #(.WIDTH(16)) u_ir (
        .clk(clk), .rst(rst), .en(ir_en), .d(rom_data), .q(ir)
    );

    cpu_decode u_decode (
        .instr(ir), .opcode(opcode), .rd(rd), .rs(rs), .imm6(imm6),
        .is_rtype(is_rtype), .is_ldi(is_ldi),
        .is_halt(is_halt), .is_valid(is_valid), 
        .is_uart(is_uart), .is_jump(is_jump),
        .alu_op(alu_op),
        .copy_data(operand_b[5:0])
    );

    cpu_register_file u_rf (
        .clk(clk), .rst(rst),
        .wr_en(reg_wr_en), .wr_addr(rd), .wr_data(wb_data),
        .rd_addr_a(rd), .rd_addr_b(rs),
        .rd_data_a(operand_a), .rd_data_b(operand_b),
        .r0(r0), .r1(r1), .r2(r2), .r3(r3)
    );

    cpu_alu u_alu (
        .a(operand_a), .b(operand_b),
        .alu_op(alu_op), .result(alu_y)
    );

    regN #(.WIDTH(8)) u_alu_result (
        .clk(clk), .rst(rst), .en(alu_result_en),
        .d(alu_y), .q(alu_q)
    );

    // LDI bypasses the ALU result register at writeback.
    always_comb begin
        if (is_uart) wb_data = rx_data;
        else if (wb_sel_imm) wb_data = {2'b00,imm6};
        else wb_data = alu_q;
    end
    assign tx_data = wb_data;
    //assign wb_data = (wb_sel_imm) ? ({2'b00,imm6}) : (alu_q);

endmodule
