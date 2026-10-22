module uart_frame_shift (
    input  logic       clk,
    input  logic       rst,
    input  logic       load,
    input  logic       shift,
    input  logic [7:0] data,
    output logic       tx
);

    logic [9:0] tx_shift;

    always_ff @(posedge clk) begin
        if (rst)
            tx_shift <= '1;
        else if (load)
            // TODO 1: load {stop, data[7:0], start}
            tx_shift <= {1'b1, data[7:0], 1'b0};
        else if (shift)
            // TODO 2: shift to the next UART bit and shift in idle-high
            tx_shift <= {1'b1,tx_shift[9:1]};
    end

    // TODO 3: drive tx from the current frame bit
    assign tx = tx_shift[0];

endmodule