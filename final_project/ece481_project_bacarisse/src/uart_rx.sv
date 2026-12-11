
module uart_rx #(
    parameter int CLK_FREQ = 100_000_000,
    parameter int BAUD     = 115_200
)(
    input  logic       clk,
    input  logic       rst,
    input  logic       start,
    input  logic       rx,
    output logic [7:0] data,
    output logic       busy,
    output logic       done
);

    localparam int CLKS_PER_BIT = CLK_FREQ / BAUD;
    localparam int HALF_BIT_CLKS = CLKS_PER_BIT / 2;
    localparam int COUNT_W = $clog2(CLKS_PER_BIT + 1);

    logic sample, data_clear, capture;
    logic baud_en, half_bit;
    logic bit_clear, bit_inc;
    logic bit_tick, last_bit;

    logic [COUNT_W-1:0] baud_count;
    logic [3:0] bit_count;

    logic rx_meta, rx_sync;

    logic [7:0] data_shift;
    logic [7:0] data_latched;

    // Synchronize asynchronous RX input
    always_ff @(posedge clk) begin
        if (rst) begin
            rx_meta <= 1'b1;
            rx_sync <= 1'b1;
        end
        else begin
            rx_meta <= rx;
            rx_sync <= rx_meta;
        end
    end

    // Baud timing counter
    always_ff @(posedge clk) begin
        if (rst) begin
            baud_count <= '0;
            bit_tick   <= 1'b0;
        end
        else if (!baud_en) begin
            baud_count <= '0;
            bit_tick   <= 1'b0;
        end
        else if (bit_tick) begin
            baud_count <= '0;
            bit_tick   <= 1'b0;
        end
        else begin
            if (baud_count ==
                (half_bit ? HALF_BIT_CLKS - 1 :
                            CLKS_PER_BIT - 1)) begin

                baud_count <= '0;
                bit_tick   <= 1'b1;

            end
            else begin
                baud_count <= baud_count + 1'b1;
                bit_tick   <= 1'b0;
            end
        end
    end

    // Data bit counter
    always_ff @(posedge clk) begin
        if (rst)
            bit_count <= '0;
        else if (bit_clear)
            bit_count <= '0;
        else if (bit_inc)
            bit_count <= bit_count + 1'b1;
    end

    assign last_bit = (bit_count == 4'd7);

    // Received data shift register
    uart_rx_shift u_frame (
        .clk(clk),
        .rst(rst),
        .clear(data_clear),
        .shift(sample),
        .rx(rx_sync),
        .data(data_shift)
    );

    // Latch completed byte
    always_ff @(posedge clk) begin
        if (rst)
            data_latched <= '0;
        else if (capture)
            data_latched <= data_shift;
    end

    assign data = data_latched;

    // Receiver controller
    uart_rx_controller u_ctrl (
        .clk(clk),
        .rst(rst),
        .start(start),
        .rx_sync(rx_sync),
        .bit_tick(bit_tick),
        .last_bit(last_bit),
        .sample(sample),
        .data_clear(data_clear),
        .capture(capture),
        .baud_en(baud_en),
        .half_bit(half_bit),
        .bit_clear(bit_clear),
        .bit_inc(bit_inc),
        .busy(busy),
        .done(done)
    );

endmodule
