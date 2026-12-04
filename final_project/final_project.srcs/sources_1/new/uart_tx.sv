
module uart_tx #(
    parameter int CLK_FREQ = 100_000_000,
    parameter int BAUD     = 115_200
)(
    input  logic       clk,
    input  logic       rst,
    input  logic       start,
    input  logic [7:0] data,
    output logic       tx,
    output logic       busy,
    output logic       done
);
    logic load, shift, baud_en, bit_clear, bit_inc, preload;
    logic bit_tick, last_bit;
    logic [3:0] bit_count;
    logic [7:0] data_latched;

    always_ff @(posedge clk) begin
        if (rst)
            data_latched <= '0;
        else if (preload)
            data_latched <= data;
    end

    always_ff @(posedge clk) begin
        if (rst)
            bit_count <= '0;
        else if (bit_clear)
            bit_count <= '0;
        else if (bit_inc)
            bit_count <= bit_count + 1;
    end


    assign last_bit = bit_count == 4'd9;

    baud_tick #(
        .CLK_FREQ(CLK_FREQ),
        .BAUD(BAUD)
    ) u_baud (
        .clk(clk),
        .rst(rst),
        .en(baud_en),
        .tick(bit_tick)
    );

    uart_tx_shift u_frame (
        .clk(clk),
        .rst(rst),
        .load(load),
        .shift(shift),
        .data(data_latched),
        .tx(tx)
    );

    uart_tx_controller u_ctrl (
        .clk(clk),
        .rst(rst),
        .start(start),
        .bit_tick(bit_tick),
        .last_bit(last_bit),
        .load(load),
        .shift(shift),
        .baud_en(baud_en),
        .bit_clear(bit_clear),
        .bit_inc(bit_inc),
        .busy(busy),
        .done(done),
        .preload(preload)
    );
endmodule