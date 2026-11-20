module rom_streamer_controller (
    input logic clk,
    input logic rst,
    input logic start,
    input logic length_reached,
    
    output logic capture,
    output logic inc,
    output logic display,
    output logic valid,
    output logic done,
    output logic busy
);
    localparam logic [2:0]
        S_IDLE = 3'd0,
        S_CAPTURE = 3'd1,
        S_GRAB =3'd2,
        S_GRAB2 = 3'd3,
        S_DISPLAY = 3'd4,
        S_DISPLAY2 = 3'd5,
        S_DONE = 3'd6;

    logic [2:0] state, next_state;

    always_ff @(posedge clk) begin
        if (rst) begin
            state <= S_IDLE;
        end else begin
            state <= next_state;
        end
    end

    // Next-state logic.
    always_comb begin
        next_state = state;
        case (state)
            S_IDLE: if(start) next_state <= S_CAPTURE;
            S_CAPTURE: next_state <= S_GRAB;
            S_GRAB: next_state <= S_GRAB2;
            S_GRAB2: next_state <= S_DISPLAY;
            S_DISPLAY: next_state <= S_DISPLAY2;
            S_DISPLAY2: begin
                if(length_reached) next_state <= S_DONE;
                else next_state <= S_GRAB;
            end
            S_DONE: next_state <= S_IDLE;
        endcase
    end

    always_comb begin
        capture = 1'b0;
        inc = 1'b0;
        display = 1'b0;
        done = 1'b0;
        busy = 1'b0;
        valid = 1'b0;
        case (state)
            S_IDLE: ;
            S_CAPTURE: begin
                capture = 1'b1;
                busy = 1'b1;
            end
            S_GRAB: begin
                inc = 1'b1;
                busy = 1'b1;
            end
            S_GRAB2: busy =1'b1;
            S_DISPLAY: begin
                display = 1'b1;
                busy = 1'b1;
            end
            S_DISPLAY2: begin
                valid = 1'b1;
                busy= 1'b1;
            end
            S_DONE: done = 1'b1; 
        endcase
    end
endmodule