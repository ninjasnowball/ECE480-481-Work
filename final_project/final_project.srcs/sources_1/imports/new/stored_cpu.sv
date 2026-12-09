module stored_cpu #(
    parameter MEM_FILE = "program_test.mem"
)(
    input  logic       clk,
    input  logic       rst,
    input  logic [1:0] debug_sel,
    input  logic       rx_done,
    input  logic [7:0] rx_data,
    input  logic       tx_done,
    
    output logic       rx_await,
    output logic       tx_await,
    output logic [7:0] tx_data,
    output logic [7:0] debug_reg,
    output logic [3:0] debug_pc,
    output logic [15:0] debug_ir,
    output logic [2:0] debug_state,
    output logic       halted,
    output logic       illegal_instr,
    output logic [7:0] debug_r0,
    output logic [7:0] debug_r1,
    output logic [7:0] debug_r2,
    output logic [7:0] debug_r3
);
    logic rom_en, ir_en, alu_result_en, reg_wr_en, pc_en, wb_sel_imm;

    logic is_rtype, is_ldi, is_rx, is_jump, is_halt, is_valid;

    logic [15:0] rom_data; 
    logic [7:0] operand_a, operand_b, alu_y, alu_q, wb_data, rx_store;
    logic [3:0] opcode;
    logic [5:0] imm3;
    logic [2:0] rd, rs, alu_op;

    cpu_datapath #(.MEM_FILE(MEM_FILE)) u_datapath (
        .clk(clk), .rst(rst),
        .rom_en(rom_en), .ir_en(ir_en),
        .alu_result_en(alu_result_en),
        .reg_wr_en(reg_wr_en), .pc_en(pc_en),
        .wb_sel_imm(wb_sel_imm),
        .pc(debug_pc), .rom_data(rom_data), .ir(debug_ir),
        .opcode(opcode), .rd(rd), .rs(rs), .imm6(imm6), .rx_data(rx_store),
        .is_rtype(is_rtype), .is_ldi(is_ldi),
        .is_halt(is_halt), .is_valid(is_valid),
        .is_uart(is_uart), .is_jump(is_jump),
        .alu_op(alu_op), .operand_a(operand_a), .operand_b(operand_b),
        .alu_y(alu_y), .alu_q(alu_q), .wb_data(wb_data),
        .r0(debug_r0), .r1(debug_r1),
        .r2(debug_r2), .r3(debug_r3)
    );

    stored_cpu_controller u_controller (
        .clk(clk),
        .rst(rst),
        .is_rtype(is_rtype),
        .is_ldi(is_ldi),
        .is_halt(is_halt),
        .is_valid(is_valid),
        .is_jump(is_jump),
        .is_uart(is_uart),
        .rx_done(rx_done),
        .tx_done(tx_done),
        .rom_en(rom_en),
        .ir_en(ir_en),
        .alu_result_en(alu_result_en),
        .reg_wr_en(reg_wr_en),
        .pc_en(pc_en),
        .wb_sel_imm(wb_sel_imm),
        .halted(halted),
        .illegal_instr(illegal_instr),
        .take_branch(take_branch),
        .tx_await(tx_await),
        .rx_await(rx_await),
        .dbg_state(debug_state)
        );


    always_comb begin
        case (debug_sel)
            2'd0: debug_reg = debug_r0;
            2'd1: debug_reg = debug_r1;
            2'd2: debug_reg = debug_r2;
            2'd3: debug_reg = debug_r3;
            default: debug_reg = 8'h00;
        endcase
    end
    
    //Determine when to save the RX
    always_ff @(posedge clk) begin
        if (rst) begin
            rx_store <= 0;
            tx_data <= 0;
        end else begin
            if (rx_done) rx_store <= rx_data;
            if (tx_await) tx_data <= wb_data;
        end
    end
    
endmodule