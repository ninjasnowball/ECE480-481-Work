`timescale 1ns / 1ps

module fsm(
    input logic clk, rst, side_req, timer_done,
    output logic main_green, main_yellow, main_red, side_green, side_yellow, side_red
    );
    
    typedef enum logic [1:0] {
        MAIN_GREEN,
        M_TO_S,
        SIDE_GREEN,
        S_TO_M
    } state_t;
    
    state_t state = MAIN_GREEN;
    state_t next_state;
    
    always_ff @(posedge clk) begin
        if(rst)
            state <= MAIN_GREEN;
        else
            state <= next_state;
    end
    
    always_comb begin
        next_state = state;
        case(state)
            MAIN_GREEN: begin
                if(side_req)next_state = M_TO_S;
            end
            M_TO_S: begin
                if(timer_done) next_state = SIDE_GREEN;
            end
            SIDE_GREEN: begin
                if(timer_done) next_state = S_TO_M;
            end
            S_TO_M: begin
                if(timer_done) next_state = MAIN_GREEN;
            end
        endcase
    end
    
    always_comb begin
        main_green = 1'b0;
        main_yellow = 1'b0;
        main_red = 1'b0;
        side_green = 1'b0;
        side_yellow = 1'b0;
        side_red = 1'b0;
        
        case(state)
            MAIN_GREEN: begin
                main_green = 1'b1;
                side_red = 1'b1;
            end
            M_TO_S: begin
                main_yellow = 1'b1;
                side_red = 1'b1;
            end
            SIDE_GREEN: begin
                main_red = 1'b1;
                side_green = 1'b1;
            end
            S_TO_M: begin
                main_red = 1'b1;
                side_yellow = 1'b1;
            end
        endcase
    end
    
endmodule
