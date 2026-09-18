`timescale 1ns / 1ps

module tb_counter;
    logic clk;
    logic rst;
    logic en;
    logic up;
    logic [3:0] q4;
    logic [7:0] q8;
    
    logic[3:0] prev_q4;
    logic[7:0] prev_q8;
    logic changed;
    
    counter #(.WIDTH(4)) dut4 (.clk(clk), .rst(rst), .en(en), .up(up), .q(q4));
    counter #(.WIDTH(8)) dut8 (.clk(clk), .rst(rst), .en(en), .up(up), .q(q8));

    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end
    
    //Finite state machine control logic
    typedef enum logic [2:0] {
        START,
        UP,
        OFF,
        UP2,
        DOWN,
        STOP
    } state_t;
    
    state_t state = START;
    
    int OFF_count = 0;
    int RST_count = 0;
    logic d4_reach = 1'b0;
    logic d8_reach = 1'b0;
    
    always_ff @(negedge clk) begin
        case(state)
            START: begin
               rst <= 1'b1;
               en <= 1'b0;
               up <= 1'b1; 
               state <= UP;
            end
            UP: begin
               rst <= 1'b0;
               en <= 1'b1;
               if((q4 > 4'b1000)&&(q8>8'b11110000)) state <= OFF;
            end
            OFF: begin
                en <= 1'b0;
                OFF_count += 1;
                if (OFF_count > 5) state <= UP2;
            end
            UP2: begin
                en <= 1'b1;
                if((q4 < 4'b1000)&&(q8<8'b11110000)) state <= DOWN;
            end
            DOWN: begin
                up <= 1'b0;
                if((q4 > 4'b1000)&&(q4 < 4'b1100)) d4_reach <= 1'b1;
                if((q8>8'b11110000)&&(q8 < 8'b11111000)) d8_reach <= 1'b1;
                if(d4_reach && d8_reach) state <= STOP;
            end
            STOP: begin
                rst <= 1'b1;
                RST_count += 1;
                if (RST_count > 5) $finish();
            end
        endcase
    end
    
    always_ff @(posedge clk) begin
        //if(changed) changed <= 0;
        //else begin
            if(rst) begin
                if((q4 != 0)||(q8 != 0)) $error("Reset not functional: q4: %0d, q8: %0d", q4, q8);
            end else if (en) begin
                if (up)begin
                    if(((q4 != prev_q4 + 1)||(q8 != prev_q8 + 1)) && (!((prev_q4 == 15)||(prev_q8 == 255)))) $error("Up count not functional: prev_q4: %0d, q4: %0d, prev_q8: %0d, q8: %0d", prev_q4, q4, prev_q8, q8);
                end else begin
                    if(((q4 != prev_q4 - 1)||(q8 != prev_q8 - 1)) && (!((prev_q4 == 0)||(prev_q8 == 0)))) $error("Down count not functional: prev_q4: %0d, q4: %0d, prev_q8: %0d, q8: %0d", prev_q4, q4, prev_q8, q8);
                end
            end else begin
                if((q4 != prev_q4)||(q8 != prev_q8)) $error("Hold not functional: prev_q4: %0d, q4: %0d, prev_q8: %0d, q8: %0d", prev_q4, q4, prev_q8, q8);
            end
            prev_q4 <= q4;
            prev_q8 <= q8;
        //end
    end
    
    //Below are remnants of an attempt to stop the erroneous errors from being reported
    //always @(rst, en, up)begin
    //    changed <= 1'b1;
    //end
endmodule
