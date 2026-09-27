`timescale 1ns / 1ps

module tb_fsm();
    logic clk, rst, side_req, timer_done;
    logic main_green, main_yellow, main_red, side_green, side_yellow, side_red;
    
    fsm dut(.clk(clk),.rst(rst),.side_req(side_req), .timer_done(timer_done), .main_green(main_green), .main_yellow(main_yellow), .main_red(main_red), .side_green(side_green), .side_yellow(side_yellow), .side_red(side_red));

    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end
    
    
    //Test bench finite state machine.
    typedef enum logic [2:0] {
        NO_SIDE,
        SIDE_CAR,
        RST
    } state_t;
    
    state_t state = RST;
    state_t next_state = RST;
    
    logic state_rst = 1'b0;
    
    int timer = 0;
    logic [5:0] prev_lights; //[MG, MY, MR, SG, SY, SR]
    
    always_ff @(negedge clk) begin
    
        prev_lights[5] <= main_green;
        prev_lights[4] <= main_yellow;
        prev_lights[3] <= main_red;
        prev_lights[2] <= side_green;
        prev_lights[1] <= side_yellow;
        prev_lights[0] <= side_red;
    
        timer ++;
        if(state_rst)
            state <= NO_SIDE;
        else
            state <= next_state;
    end
    
    //NEXT STATE LOGIC
    always_comb begin
        next_state <= state;
        case(state)
            NO_SIDE: begin
                if ((timer % 2) == 1) next_state <= SIDE_CAR;
            end
            SIDE_CAR: begin
                next_state <= NO_SIDE;
            end
            RST: begin
                next_state <= NO_SIDE;
            end
        endcase
    end
    
    //OUTPUT
    always_comb begin
        rst = 1'b0;
        side_req = 1'b0;
        timer_done = 1'b0;
        if (timer > 5) begin
            timer_done = 1'b1;
            timer = 0;
        end
        case (state)
            NO_SIDE: begin
                
            end
            SIDE_CAR: begin
                side_req = 1'b1;
            end
            RST: begin
                rst = 1'b1;
            end
        endcase
    end
    
    //CHECKING
    //using a sensitivity list so that only the current lights are considered
    always @(main_green or main_yellow or main_red or side_green or side_yellow or side_red) begin
        case(prev_lights)
            6'b100001: begin
                if(!main_yellow && !side_red) $error("Error in transition to main_yellow");
            end
            6'b010001: begin
                if(!main_red && !side_green) $error("Error in transition to side_green"); 
            end
            6'b001100: begin
                if(!main_red && !side_yellow)$error("Error in transition to side_yellow");
            end
            6'b001010: begin
                if(!main_green && !side_red) $error("Error in transition to main_green"); 
            end
        endcase
    end
endmodule
