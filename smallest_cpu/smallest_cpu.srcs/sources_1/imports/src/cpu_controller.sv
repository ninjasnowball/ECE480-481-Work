`timescale 1ns/1ps

module cpu_controller (
    input  logic clk,
    input  logic rst,
    input  logic start,

    output logic busy,
    output logic load_inputs,
    output logic pc_en,
    output logic done
);

    typedef enum logic [2:0] {
        IDLE,
        LOAD,
        EXECUTE,
        COMMIT,
        DONE
    } state_t;

    state_t state, next_state;

    always_ff @(posedge clk) begin
        if (rst)
            state <= IDLE;
        else
            state <= next_state;
    end

    always_comb begin
        next_state = state;

        case (state)
            IDLE: begin
                if (start)
                    next_state = LOAD;
            end

            LOAD: begin
                next_state = EXECUTE;
            end

            EXECUTE: begin
                next_state = COMMIT;
            end

            COMMIT: begin
                next_state = DONE;
            end

            DONE: begin
                next_state = IDLE;
            end

            default:
                next_state = IDLE;
        endcase
    end

    always_comb begin
        busy        = 1'b0;
        load_inputs = 1'b0;
        pc_en       = 1'b0;
        done        = 1'b0;

        case (state)
            LOAD: begin
                busy = 1'b1;
                load_inputs = 1'b1;
            end

            EXECUTE: begin
                busy = 1'b1;
            end

            COMMIT: begin
                busy = 1'b1;
                pc_en = 1'b1;
            end

            DONE: begin
                done = 1'b1;
            end
            default: begin
            end
        endcase
    end

endmodule
