module uart_tx_controller (
    input  logic clk,
    input  logic rst,
    input  logic start,
    input  logic bit_tick,
    input  logic last_bit,
    output logic load,
    output logic shift,
    output logic baud_en,
    output logic bit_clear,
    output logic bit_inc,
    output logic busy,
    output logic done
);

    typedef enum logic [1:0] {
        IDLE,
        LOAD,
        TRANSMIT,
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
                if (start) next_state = LOAD;
            end
            LOAD: begin
                next_state = TRANSMIT;
            end
            TRANSMIT: begin
                if(bit_tick && last_bit) next_state = DONE;
            end
            DONE: begin
                next_state = IDLE;
            end
            default: next_state = IDLE;
        endcase
    end

    always_comb begin
        load      = 1'b0;
        shift     = 1'b0;
        baud_en   = 1'b0;
        bit_clear = 1'b0;
        bit_inc   = 1'b0;
        busy      = 1'b0;
        done      = 1'b0;

        case (state)
            IDLE: begin
            end
            LOAD: begin
                busy = 1'b1;
                load = 1'b1;
                bit_clear = 1'b1;
                baud_en = 1'b1;
            end
            TRANSMIT: begin
                busy = 1'b1;
                baud_en = 1'b1;
                if (bit_tick && !last_bit) begin
                    shift = 1'b1;
                    bit_inc = 1'b1;
                end
            end
            DONE: begin
                done = 1'b1;
            end
            default: begin
            end
        endcase
    end
endmodule