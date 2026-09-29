`timescale 1ns / 1ps

module fsm(
    input logic clk, rst, start, pulse_done,
    output logic busy, done, store
    );
    
    typedef enum logic [1:0] {
        IDLE,
        PULSE,
        DONE
    } state_t;
    
    state_t state = IDLE;
    state_t next_state;
    
    always_ff @(posedge clk) begin
        if(rst)
            state <= IDLE;
        else
            state <= next_state;
    end
    
    always_comb begin
        next_state = state;
        case(state)
            IDLE: begin
                if(start)next_state = PULSE;
            end
            PULSE: begin
                if(pulse_done) next_state = DONE;
            end
            DONE: begin
                next_state = IDLE;
            end
        endcase
    end
    
    always_comb begin
        busy = 1'b0;
        done = 1'b0;
        store = 1'b0;
        
        case(state)
            IDLE: begin
                if(start) store = 1'b1;
            end
            PULSE: begin
                busy = 1'b1;
            end
            DONE: begin
                done = 1'b1;
            end
        endcase
    end
    
endmodule

