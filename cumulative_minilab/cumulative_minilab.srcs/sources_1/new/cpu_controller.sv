module cpu_controller (
    input  logic clk,
    input  logic rst,
    input  logic start,

    output logic busy,
    output logic pc_en,
    output logic done
);

    typedef enum logic [1:0] {
        IDLE,
        EXECUTE,
        COMMIT,
        DONE
    } state_t;

    state_t state, next_state;


    // ------------------------------------------------------------
    // State register
    // ------------------------------------------------------------

    always_ff @(posedge clk) begin
        if (rst)
            state <= IDLE;
        else
            state <= next_state;
    end


    // ------------------------------------------------------------
    // Next-state logic
    // ------------------------------------------------------------

    always_comb begin
        next_state = state;

        case (state)

            IDLE: begin
                if (start)
                    next_state = EXECUTE;
            end

            EXECUTE: begin
                // TODO:
                // What state always follows EXECUTE?
                next_state = COMMIT;
            end

            COMMIT: begin
                // TODO:
                // What state always follows COMMIT?
                next_state = DONE;
            end

            DONE: begin
                // TODO:
                // What state always follows DONE?
                next_state = IDLE;
            end

            default:
                next_state = IDLE;

        endcase
    end


    // ------------------------------------------------------------
    // Moore output logic
    // ------------------------------------------------------------

    always_comb begin

        busy  = 1'b0;
        pc_en = 1'b0;
        done  = 1'b0;

        case (state)

            EXECUTE: begin
                // TODO
                busy = 1'b1;
            end

            COMMIT: begin
                // TODO
                busy = 1'b1;
                pc_en = 1'b1;
            end

            DONE: begin
                // TODO
                done = 1'b1;
            end

            default: begin
                // Defaults above are sufficient.
            end

        endcase
    end

endmodule