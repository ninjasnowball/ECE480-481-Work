module datapath(
    input logic clk, rst, store, busy,
    input logic [3:0] num_pulses,
    input logic [7:0] period,
    output pulse, pulse_done
);
    logic [3:0] s_num_pulses, n_count;
    logic [7:0] s_period, p_count;
    logic s_pulse, s_pulse_done;
    
    assign pulse = s_pulse;
    assign pulse_done = s_pulse_done;

    always_ff @(posedge clk) begin
        s_pulse <= 1'b0;
        s_pulse_done <= 1'b0;
        if (rst) begin
            s_num_pulses <= '0;
            s_period <= '0;
            n_count <= '0;
            p_count <= '0;
        end else if(store) begin
            s_num_pulses <= num_pulses;
            s_period <= period-1;
            n_count <= 4'b0001;
            p_count <= '0;
            s_pulse <= '1;
        end else if(busy) begin
            p_count <= p_count + 1;
            if (p_count == s_period) begin
                p_count <= '0;
                n_count <= n_count + 1;
                s_pulse <= 1'b1;
            end
        end
    end
    
    always_comb begin
        if (n_count == s_num_pulses) s_pulse_done <= 1'b1;
    end

endmodule