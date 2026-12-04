module stored_cpu_controller (
    input  logic       clk,
    input  logic       rst,
    input  logic       is_rtype,
    input  logic       is_ldi,
    input  logic       is_halt,
    input  logic       is_uart,
    input  logic       is_jump,
    input  logic       is_valid,
    input  logic       rx_done,
    input  logic       tx_done,

    output logic       rom_en,
    output logic       ir_en,
    output logic       alu_result_en,
    output logic       reg_wr_en,
    output logic       pc_en,
    output logic       wb_sel_imm,
    output logic       halted,
    output logic       illegal_instr,
    output logic       take_branch,
    output logic       rx_await,
    output logic       tx_await,
    output logic [2:0] dbg_state
);
    // Keep these encodings unchanged for the supplied testbenches.
    localparam logic [2:0]
        S_FETCH  = 3'd0,
        S_IR     = 3'd1,
        S_DECODE = 3'd2,
        S_RX     = 3'd3,
        S_EXEC   = 3'd4,
        S_WB     = 3'd5,
        S_INC    = 3'd6,
        S_HALT   = 3'd7;

    logic [2:0] state, next_state;
    logic       illegal_seen;

    // State and illegal-instruction flag registers.
    always_ff @(posedge clk) begin
        if (rst) begin
            state        <= S_FETCH;
            illegal_seen <= 1'b0;
        end else begin
            state <= next_state;
            // TODO 1: illegal_seen?
            if(!is_valid &(state == S_DECODE)) illegal_seen <= 1'b1;
        end
    end

    // Next-state logic.
    always_comb begin
        next_state = state;
        case (state)
            S_FETCH: next_state = S_IR;
            S_IR:    next_state = S_DECODE;

            S_DECODE: begin
                // TODO 2
                if(!is_valid | is_halt)
                    next_state = S_HALT;
                else if (is_ldi)
                    next_state = S_WB;
                else if (is_rtype)
                    next_state = S_EXEC;
                else if (is_uart)
                    next_state = S_RX;
                else if (is_jump)
                    next_state = S_INC;
                else
                    next_state = S_HALT;
            end
            S_RX: begin
                if (rx_done) next_state = S_WB;
            end
            S_EXEC: next_state = S_WB;
            S_WB:   if (tx_done) next_state = S_INC;
            S_INC:  next_state = S_FETCH;
            S_HALT: next_state = S_HALT;
            default: next_state = S_HALT;
        endcase
    end

    // Moore-style controls. Every output gets a default assignment.
    always_comb begin
        rom_en        = 1'b0;
        ir_en         = 1'b0;
        alu_result_en = 1'b0;
        reg_wr_en     = 1'b0;
        pc_en         = 1'b0;
        wb_sel_imm    = 1'b0;
        take_branch   = 1'b0;
        halted        = 1'b0;
        rx_await      = 1'b0;
        tx_await      = 1'b0;

        case (state)
            S_FETCH: begin
                // TODO 3
                rom_en = 1'b1;
            end
            S_IR: begin
                // TODO 4
                ir_en = 1'b1;
            end
            S_RX: begin
                rx_await = 1'b1;
            end
            S_EXEC: begin
                // TODO 5
                alu_result_en = 1'b1;
            end
            S_WB: begin
                // TODO 6
                reg_wr_en = 1'b1;
                wb_sel_imm = is_ldi;
            end
            S_INC: begin
                // TODO 7
                pc_en = 1'b1;
                take_branch = is_jump;
            end
            S_HALT: begin
                // TODO 8
                halted = 1'b1;
            end
            default: ;
        endcase
    end

    assign illegal_instr = illegal_seen;
    assign dbg_state     = state;
endmodule