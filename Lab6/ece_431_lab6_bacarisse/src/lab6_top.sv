module lab6_top (
    input logic clk,
    input logic [7:0] data,
    output logic tx
);
    logic rst = 1'b1, start, busy, done;

    uart_tx uart_tx (.clk(clk), 
                     .rst(rst), 
                     .start(start), 
                     .data(data), 
                     .tx(tx), 
                     .busy(busy), 
                     .done(done)
    );

    always_ff @(posedge clk) begin
        if (!busy) begin
            start <= 1'b1;
            rst <= 1'b0;
        end else begin
            start <= 1'b0;
            rst <= 1'b0;
        end
    end 

endmodule