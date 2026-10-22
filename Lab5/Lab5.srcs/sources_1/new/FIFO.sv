module FIFO #(parameter int WIDTH = 8, parameter int DEPTH = 8)(
    input logic clk, rst, wr_en, rd_en, 
    input logic [WIDTH-1:0] wr_data,
    output logic empty, full,
    output logic [WIDTH-1:0] rd_data
    );
    logic[$clog2(DEPTH):0] wr_pointer;
    logic[$clog2(DEPTH):0] rd_pointer;
    logic[$clog2(DEPTH+1):0] count = '0;
    logic wr_ram, rd_ram;
    
    RAM #(.DEPTH(DEPTH), .WIDTH(WIDTH)) ram(.clk(clk), .rst(rst), .wr_en(wr_ram), .rd_en(rd_ram),.wr_addr(wr_pointer),.rd_addr(rd_pointer), .wr_data(wr_data), .rd_data(rd_data));
    
    assign full = count == DEPTH;
    assign empty = count == '0;
    
    assign wr_ram = wr_en && ~full;
    assign rd_ram = rd_en && ~empty;
    
    always_ff @(posedge clk) begin
        if (rst) begin
        wr_pointer <= 0;
        rd_pointer <= 0;
        count <= '0;
        end
        
        if (wr_ram) begin
            if(~(rd_ram))count <= count + 1'b1;
            if (wr_pointer == DEPTH -1) wr_pointer <= '0;
            else wr_pointer <= wr_pointer + 1'b1;
        end
        
        if (rd_ram) begin
            if (~(wr_ram)) count <= count - 1'b1;
            if (rd_pointer == DEPTH -1) rd_pointer <= '0;
            else rd_pointer <= rd_pointer + 1'b1;
        end
    end
endmodule