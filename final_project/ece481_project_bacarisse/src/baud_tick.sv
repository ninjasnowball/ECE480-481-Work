module baud_tick #(
    parameter int CLK_FREQ = 100_000_000,
    parameter int BAUD     = 115_200
)(
    input  logic clk,
    input  logic rst,
    input  logic en,
    output logic tick
);

    localparam int CLKS_PER_BIT = CLK_FREQ/BAUD;

    localparam int COUNT_W = $clog2(CLKS_PER_BIT-1);

    logic [COUNT_W-1:0] count;

    always_ff @(posedge clk) begin
        if (rst) begin
            count <= '0;
            tick  <= 1'b0;
        end
        else if (!en) begin
            count <= '0;
            tick  <= 1'b0;
        end
        else begin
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