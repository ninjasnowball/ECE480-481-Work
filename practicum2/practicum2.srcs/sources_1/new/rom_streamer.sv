module rom_streamer (
    input logic clk,
    input logic rst,
    input logic start,
    input logic [3:0] start_addr,
    input logic [4:0] length,
    output logic [7:0] data_out,
    output logic valid,
    output logic busy,
    output logic done
);
    logic [3:0] addr_to_read;
    logic [3:0] store_addr;
    logic [5:0] store_length, count = 'd0;
    logic [7:0] data_to_out;
    logic length_reached, capture, inc, display;

    practicum_rom ROM (
        .clka(clk),
        .addra(addr_to_read),
        .douta(data_to_out)
    );
    
    rom_streamer_controller CONTROLLER (
        .clk(clk),
        .rst(rst),
        .start(start),
        .length_reached(length_reached),
        .capture(capture),
        .inc(inc),
        .display(display),
        .valid(valid),
        .busy(busy),
        .done(done)
    );
    
    assign length_reached = count == length;
    
    always_ff @(posedge clk) begin
        if (rst) begin
            addr_to_read <= 4'b0;
            store_addr <= 4'b0;
            store_length <= 6'b0;
            data_out <= 7'b0;
            valid <= 1'b0;
            count <= 'd0;
        end else begin
            if (capture) begin
                store_addr <= start_addr + 1;
                store_length <= length;
                addr_to_read <= start_addr;
                count <= 0;
            end
            if (inc) begin
                addr_to_read <= store_addr + count;
                count <= count +1;
            end
            if(display) begin
                data_out <= data_to_out;
            end else begin
                data_out <= 7'b0;
            end
        end
    end

endmodule