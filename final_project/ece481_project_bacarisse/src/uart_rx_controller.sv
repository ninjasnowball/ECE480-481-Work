
module uart_rx_controller (
    input  logic clk,
    input  logic rst,
    input  logic start,
    input  logic rx_sync,
    input  logic bit_tick,
    input  logic last_bit,

    output logic sample,
    output logic data_clear,
    output logic capture,
    output logic baud_en,
    output logic half_bit,
    output logic bit_clear,
    output logic bit_inc,
    output logic busy,
    output logic done
);

    typedef enum logic [2:0] {
        IDLE,
        WAIT_START,
        START,
        RECEIVE,
        STOP,
        DONE
    } state_t;

    state_t state, next_state;

    always_ff @(posedge clk) begin
        if (rst)
            state <= IDLE;
        else
            state <= next_state;
    end

    // Next-state logic
    always_comb begin
        next_state = state;

        case (state)
            IDLE: begin
                if (start)
                    next_state = WAIT_START;
            end

            WAIT_START: begin
                if (!rx_sync)
                    next_state = START;
            end

            START: begin
                if (bit_tick) begin
                    if (!rx_sync)
                        next_state = RECEIVE;
                    else
                        next_state = IDLE;
                end
            end

            RECEIVE: begin
                if (bit_tick && last_bit)
                    next_state = STOP;
            end

            STOP: begin
                if (bit_tick) begin
                    if (rx_sync)
                        next_state = DONE;
                    else
                        next_state = IDLE;
                end
            end

            DONE: begin
                next_state = IDLE;
            end

            default: next_state = IDLE;
        endcase
    end

    // Control outputs
    always_comb begin
        sample     = 1'b0;
        data_clear = 1'b0;
        capture    = 1'b0;
        baud_en    = 1'b0;
        half_bit   = 1'b0;
        bit_clear  = 1'b0;
        bit_inc    = 1'b0;
        busy       = 1'b0;
        done       = 1'b0;

        case (state)

            IDLE: begin
                if (start) begin
                    data_clear = 1'b1;
                    bit_clear  = 1'b1;
                end
            end

            WAIT_START: begin
                busy = 1'b1;
            end

            START: begin
                busy     = 1'b1;
                baud_en  = 1'b1;
                half_bit = 1'b1;
            end

            RECEIVE: begin
                busy    = 1'b1;
                baud_en = 1'b1;

                if (bit_tick) begin
                    sample   = 1'b1;
                    bit_inc  = 1'b1;
                end
            end

            STOP: begin
                busy    = 1'b1;
                baud_en = 1'b1;

                if (bit_tick && rx_sync)
                    capture = 1'b1;
            end

            DONE: begin
                done = 1'b1;
            end

            default: begin
            end

        endcase
    end

endmodule
