module tick_generator #(
    parameter int CYCLES = 4
)(
    input  logic clk,
    input  logic rst,
    output logic tick
);

    localparam int COUNT_W =
        (CYCLES <= 1) ? 1 : $clog2(CYCLES);

    logic [COUNT_W-1:0] count;


    // --------------------------------------------------------
    // Counter
    // --------------------------------------------------------

    always_ff @(posedge clk) begin

        // TODO:
        // - synchronous reset
        // - count from 0 to CYCLES-1
        // - return to zero after CYCLES-1
        if (rst) begin
            count <= '0;
        end else if (count == (CYCLES-1)) begin
            count <= '0;
        end else begin
            count <= count + 1'b1;
        end

    end


    // --------------------------------------------------------
    // One-cycle tick
    // --------------------------------------------------------

    // TODO:
    // tick should be high only while count == CYCLES-1

endmodule