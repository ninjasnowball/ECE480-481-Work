
module uart_rx_shift (
    input  logic       clk,
    input  logic       rst,
    input  logic       clear,
    input  logic       shift,
    input  logic       rx,
    output logic [7:0] data
);

    always_ff @(posedge clk) begin
        if (rst)
            data <= '0;
        else if (clear)
            data <= '0;
        else if (shift)
            data <= {rx, data[7:1]};
    end

endmodule
