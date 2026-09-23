module mini_cpu_trace #(
    parameter int WIDTH = 4
)(
    input  logic             clk,
    input  logic             rst,
    input  logic             start,

    input  logic [WIDTH-1:0] a,
    input  logic [WIDTH-1:0] b,
    input  logic             op_sel,
    input  logic [1:0]       branch_mode,
    input  logic [WIDTH-1:0] branch_target,

    input  logic [1:0]       trace_rd_addr,
    output logic [(2*WIDTH)-1:0] trace_rd_data,
    output logic [1:0]       trace_wr_addr,

    output logic [WIDTH-1:0] result,
    output logic             take_branch,
    output logic [WIDTH-1:0] pc,
    output logic             busy,
    output logic             done
);

    logic [(2*WIDTH)-1:0] trace_mem [0:3];

    mini_cpu_fsmd #(
        .WIDTH(WIDTH)
    ) u_cpu (
        .clk           (clk),
        .rst           (rst),
        .start         (start),
        .a             (a),
        .b             (b),
        .op_sel        (op_sel),
        .branch_mode   (branch_mode),
        .branch_target (branch_target),
        .result        (result),
        .take_branch   (take_branch),
        .pc            (pc),
        .busy          (busy),
        .done          (done)
    );

    // Asynchronous observation port for the trace memory.
    // TODO 1: select the entry addressed by trace_rd_addr.
    assign trace_rd_data = trace_mem[trace_rd_addr];

    always_ff @(posedge clk) begin
        if (rst) begin
            trace_wr_addr <= '0;
        end
        else if (done) begin
            // TODO 2: store {pc, result} in the current trace entry.
            trace_mem[trace_wr_addr] <= {pc,result};
            
            // TODO 3: advance the two-bit write pointer.
            // Natural overflow should wrap 3 -> 0.
            trace_wr_addr <= trace_wr_addr + 1'b1;
        end
    end

endmodule