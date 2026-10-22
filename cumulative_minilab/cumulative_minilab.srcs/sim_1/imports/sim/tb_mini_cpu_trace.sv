`timescale 1ns/1ps

module tb_mini_cpu_trace;

    localparam int WIDTH = 4;
    localparam int TRACE_W = 2 * WIDTH;

    logic clk;
    logic rst;
    logic start;

    logic [WIDTH-1:0] a;
    logic [WIDTH-1:0] b;
    logic             op_sel;
    logic [1:0]       branch_mode;
    logic [WIDTH-1:0] branch_target;

    logic [1:0]       trace_rd_addr;
    logic [TRACE_W-1:0] trace_rd_data;
    logic [1:0]       trace_wr_addr;

    logic [WIDTH-1:0] result;
    logic             take_branch;
    logic [WIDTH-1:0] pc;
    logic             busy;
    logic             done;

    int errors = 0;


    mini_cpu_trace #(
        .WIDTH(WIDTH)
    ) dut (
        .clk           (clk),
        .rst           (rst),
        .start         (start),

        .a             (a),
        .b             (b),
        .op_sel        (op_sel),
        .branch_mode   (branch_mode),
        .branch_target (branch_target),

        .trace_rd_addr (trace_rd_addr),
        .trace_rd_data (trace_rd_data),
        .trace_wr_addr (trace_wr_addr),

        .result        (result),
        .take_branch   (take_branch),
        .pc            (pc),
        .busy          (busy),
        .done          (done)
    );


    // ------------------------------------------------------------
    // 100 MHz clock
    // ------------------------------------------------------------

    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end


    // ------------------------------------------------------------
    // Helpers
    // ------------------------------------------------------------

    task automatic check_trace_ptr(
        input logic [1:0] expected
    );
        if (trace_wr_addr !== expected) begin
            $error("TRACE POINTER ERROR: expected=%0d actual=%0d",
                   expected, trace_wr_addr);
            errors++;
        end
    endtask


    task automatic check_trace_entry(
        input logic [1:0] addr,
        input logic [WIDTH-1:0] expected_pc,
        input logic [WIDTH-1:0] expected_result
    );
        logic [TRACE_W-1:0] expected;

        expected = {expected_pc, expected_result};

        trace_rd_addr = addr;
        #1;

        if (trace_rd_data !== expected) begin
            $error("TRACE DATA ERROR at addr %0d: expected=%h actual=%h",
                   addr, expected, trace_rd_data);
            errors++;
        end
    endtask


    task automatic run_operation(
        input logic [WIDTH-1:0] op_a,
        input logic [WIDTH-1:0] op_b,
        input logic             op,
        input logic [1:0]       mode,
        input logic [WIDTH-1:0] target
    );
        @(negedge clk);
        a             = op_a;
        b             = op_b;
        op_sel        = op;
        branch_mode   = mode;
        branch_target = target;
        start         = 1'b1;

        @(negedge clk);
        start = 1'b0;

        // Wait until the CPU reaches DONE.
        wait (done === 1'b1);

        // The trace write occurs on the rising edge while DONE is high.
        @(posedge clk);
        #1;
    endtask


    // ------------------------------------------------------------
    // Test sequence
    // ------------------------------------------------------------

    initial begin

        rst           = 1'b1;
        start         = 1'b0;
        a             = '0;
        b             = '0;
        op_sel        = 1'b0;
        branch_mode   = 2'b00;
        branch_target = '0;
        trace_rd_addr = '0;

        repeat (2) @(posedge clk);
        #1;

        check_trace_ptr(2'd0);

        @(negedge clk);
        rst = 1'b0;


        // --------------------------------------------------------
        // Operation 1
        // AND: 3 & 5 = 1
        // No branch: PC 0 -> 1
        // Trace[0] = {1,1}
        // --------------------------------------------------------

        $display("OPERATION 1");
        run_operation(4'h3, 4'h5, 1'b0, 2'b00, 4'h0);
        check_trace_ptr(2'd1);
        check_trace_entry(2'd0, 4'h1, 4'h1);


        // --------------------------------------------------------
        // Operation 2
        // OR: A | 5 = F
        // No branch: PC 1 -> 2
        // Trace[1] = {2,F}
        // --------------------------------------------------------

        $display("OPERATION 2");
        run_operation(4'hA, 4'h5, 1'b1, 2'b00, 4'h0);
        check_trace_ptr(2'd2);
        check_trace_entry(2'd1, 4'h2, 4'hF);


        // --------------------------------------------------------
        // Operation 3
        // AND: F & 3 = 3
        // Unconditional branch to A
        // Trace[2] = {A,3}
        // --------------------------------------------------------

        $display("OPERATION 3");
        run_operation(4'hF, 4'h3, 1'b0, 2'b11, 4'hA);
        check_trace_ptr(2'd3);
        check_trace_entry(2'd2, 4'hA, 4'h3);


        // --------------------------------------------------------
        // Operation 4
        // OR: C | 3 = F
        // No branch: PC A -> B
        // Trace[3] = {B,F}
        // Pointer wraps 3 -> 0
        // --------------------------------------------------------

        $display("OPERATION 4");
        run_operation(4'hC, 4'h3, 1'b1, 2'b00, 4'h0);
        check_trace_ptr(2'd0);
        check_trace_entry(2'd3, 4'hB, 4'hF);


        // --------------------------------------------------------
        // Operation 5
        // OR: 8 | 1 = 9
        // No branch: PC B -> C
        // Trace[0] is overwritten with {C,9}
        // --------------------------------------------------------

        $display("OPERATION 5 -- VERIFY WRAPAROUND");
        run_operation(4'h8, 4'h1, 1'b1, 2'b00, 4'h0);
        check_trace_ptr(2'd1);

        check_trace_entry(2'd0, 4'hC, 4'h9);
        check_trace_entry(2'd1, 4'h2, 4'hF);
        check_trace_entry(2'd2, 4'hA, 4'h3);
        check_trace_entry(2'd3, 4'hB, 4'hF);


        // --------------------------------------------------------
        // Summary
        // --------------------------------------------------------

        if (errors == 0)
            $display("PASS: trace-memory mini-lab completed successfully.");
        else
            $display("FAIL: %0d error(s) detected.", errors);

        $finish;

    end

endmodule
