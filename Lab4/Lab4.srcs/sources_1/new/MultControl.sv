`timescale 1ns / 1ps

module MultControl(
    input logic clk, rst, start, count_b,
    input logic [3:0] b,
    output logic busy, done, store
    );
    
    typedef enum logic [1:0] {
        IDLE,
        LOAD,
        ADDING,
        DONE
    } state_t;
    
    logic [3:0] store_b;
    
    state_t state;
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
                if (start) begin
                    next_state = LOAD;
                end
            end
            LOAD: begin
                next_state = ADDING;
            end
            ADDING: begin
                if (count_b) next_state = DONE;
            end
            DONE: begin
                next_state = IDLE;
            end
        endcase
    end
    
    always_comb begin
        done = 1'b0;
        busy = 1'b0;
        store = 1'b0;
        case(state)
            IDLE: begin
            
            end
            LOAD: begin
                store = 1'b1;
            end
            ADDING: begin
                busy = 1'b1;
            end
            DONE: begin
                done = 1'b1;
            end
        endcase
    end
    
endmodule
