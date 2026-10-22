module baud_tick #(
    parameter int CLK_FREQ = 100_000_000,
    parameter int BAUD     = 115_200
)(
    input  logic clk,
    input  logic rst,
    input  logic en,
    output logic tick
);

    // TODO 1: integer number of system-clock cycles per UART bit
    localparam int CLKS_PER_BIT = CLK_FREQ/BAUD;

    // TODO 2: counter width sufficient for 0 through CLKS_PER_BIT-1
    localparam int COUNT_W = $clog2(CLKS_PER_BIT-1);

    logic [COUNT_W-1:0] count;

    always_ff @(posedge clk) begin
        if (rst) begin
            count <= '0;
            tick  <= 1'b0;
        end
        else if (!en) begin
            // Restart timing whenever the transmitter is inactive.
            count <= '0;
            tick  <= 1'b0;
        end
        else begin
            // TODO 3:
            // Generate a one-clock-cycle tick after CLKS_PER_BIT
            // enabled clocks, then restart the count.
            if(count == CLKS_PER_BIT-1) begin
                count <= '0;
                tick <= 1'b1;
            end else begin
                count <= count + 1'b1;
                tick <=1'b0;
            end
        end
    end

endmodule