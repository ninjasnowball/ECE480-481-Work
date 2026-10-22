`timescale 1ns/1ps

module tb_mini_cpu_controlled;

    localparam int WIDTH = 4;

    logic clk;
    logic rst;
    logic start;

    logic [WIDTH-1:0] a;
    logic [WIDTH-1:0] b;
    logic             op_sel;
    logic [1:0]       branch_mode;
    logic [WIDTH-1:0] branch_target;

    logic [WIDTH-1:0] result;
    logic             take_branch;
    logic [WIDTH-1:0] pc;
    logic             busy;
    logic             done;

    int errors = 0;


    mini_cpu_controlled #(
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
    // Helper tasks
    // ------------------------------------------------------------

    task automatic check_pc(
        input logic [WIDTH-1:0] expected
    );
        if (pc !== expected) begin
            $error("PC ERROR: expected=%h actual=%h",
                   expected, pc);
            errors++;
        end
    endtask


    task automatic check_control(
        input logic expected_busy,
        input logic expected_done
    );
        if (busy !== expected_busy) begin
            $error("BUSY ERROR: expected=%b actual=%b",
                   expected_busy, busy);
            errors++;
        end

        if (done !== expected_done) begin
            $error("DONE ERROR: expected=%b actual=%b",
                   expected_done, done);
            errors++;
        end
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


        // --------------------------------------------------------
        // Reset
        // --------------------------------------------------------

        repeat (2) @(posedge clk);
        #1;

        check_pc('0);
        check_control(1'b0, 1'b0);

        @(negedge clk);
        rst = 1'b0;


        // --------------------------------------------------------
        // Test 1: normal PC increment
        // --------------------------------------------------------

        $display("TEST 1: Normal CPU step");

        @(negedge clk);
        start = 1'b1;

        // IDLE -> EXECUTE
        @(posedge clk);
        #1;

        start = 1'b0;

        check_pc(4'h0);
        check_control(1'b1, 1'b0);


        // EXECUTE -> COMMIT
        @(posedge clk);
        #1;

        check_pc(4'h0);
        check_control(1'b1, 1'b0);

        if (dut.pc_en !== 1'b1) begin
            $error("pc_en should be high in COMMIT");
            errors++;
        end


        // COMMIT -> DONE
        // pc_en was high before this edge, so PC updates here.
        @(posedge clk);
        #1;

        check_pc(4'h1);
        check_control(1'b0, 1'b1);


        // DONE -> IDLE
        @(posedge clk);
        #1;

        check_pc(4'h1);
        check_control(1'b0, 1'b0);


        // --------------------------------------------------------
        // Test 2: unconditional branch
        // --------------------------------------------------------

        $display("TEST 2: Unconditional branch");

        branch_mode   = 2'b11;
        branch_target = 4'hA;

        @(negedge clk);
        start = 1'b1;

        // IDLE -> EXECUTE
        @(posedge clk);
        #1;
        start = 1'b0;

        check_pc(4'h1);

        // EXECUTE -> COMMIT
        @(posedge clk);
        #1;

        check_pc(4'h1);

        // COMMIT -> DONE
        @(posedge clk);
        #1;

        check_pc(4'hA);
        check_control(1'b0, 1'b1);

        // DONE -> IDLE
        @(posedge clk);
        #1;

        check_control(1'b0, 1'b0);


        // --------------------------------------------------------
        // Test 3: start while busy is ignored
        // --------------------------------------------------------

        $display("TEST 3: Ignore start while busy");

        branch_mode = 2'b00;

        @(negedge clk);
        start = 1'b1;

        // IDLE -> EXECUTE
        @(posedge clk);
        #1;

        start = 1'b0;

        check_control(1'b1, 1'b0);


        // Assert start again while already busy.
        @(negedge clk);
        start = 1'b1;

        // EXECUTE -> COMMIT regardless of start
        @(posedge clk);
        #1;

        check_control(1'b1, 1'b0);

        @(negedge clk);
        start = 1'b0;


        // COMMIT -> DONE
        @(posedge clk);
        #1;

        check_pc(4'hB);
        check_control(1'b0, 1'b1);


        // DONE -> IDLE
        @(posedge clk);
        #1;

        check_control(1'b0, 1'b0);


        // Make sure the extra start did not cause another operation.
        @(posedge clk);
        #1;

        check_pc(4'hB);
        check_control(1'b0, 1'b0);


        // --------------------------------------------------------
        // Summary
        // --------------------------------------------------------

        if (errors == 0)
            $display("PASS: all tests completed successfully.");
        else
            $display("FAIL: %0d error(s) detected.", errors);

        $finish;

    end

endmodule
