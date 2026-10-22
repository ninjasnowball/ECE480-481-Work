`timescale 1ns/1ps

module tb_mini_cpu_fsmd;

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

    mini_cpu_fsmd #(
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

    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    task automatic check_pc(input logic [WIDTH-1:0] expected);
        if (pc !== expected) begin
            $error("PC ERROR: expected=%h actual=%h", expected, pc);
            errors++;
        end
    endtask

    task automatic check_control(
        input logic expected_busy,
        input logic expected_done
    );
        if (busy !== expected_busy) begin
            $error("BUSY ERROR: expected=%b actual=%b", expected_busy, busy);
            errors++;
        end
        if (done !== expected_done) begin
            $error("DONE ERROR: expected=%b actual=%b", expected_done, done);
            errors++;
        end
    endtask

    task automatic check_captured_inputs(
        input logic [WIDTH-1:0] expected_a,
        input logic [WIDTH-1:0] expected_b,
        input logic             expected_op_sel,
        input logic [1:0]       expected_branch_mode,
        input logic [WIDTH-1:0] expected_branch_target
    );
        if (dut.a_reg !== expected_a) begin
            $error("A_REG ERROR: expected=%h actual=%h", expected_a, dut.a_reg);
            errors++;
        end
        if (dut.b_reg !== expected_b) begin
            $error("B_REG ERROR: expected=%h actual=%h", expected_b, dut.b_reg);
            errors++;
        end
        if (dut.op_sel_reg !== expected_op_sel) begin
            $error("OP_SEL_REG ERROR: expected=%b actual=%b", expected_op_sel, dut.op_sel_reg);
            errors++;
        end
        if (dut.branch_mode_reg !== expected_branch_mode) begin
            $error("BRANCH_MODE_REG ERROR: expected=%b actual=%b", expected_branch_mode, dut.branch_mode_reg);
            errors++;
        end
        if (dut.branch_target_reg !== expected_branch_target) begin
            $error("BRANCH_TARGET_REG ERROR: expected=%h actual=%h", expected_branch_target, dut.branch_target_reg);
            errors++;
        end
    endtask

    initial begin
        rst           = 1'b1;
        start         = 1'b0;
        a             = '0;
        b             = '0;
        op_sel        = 1'b0;
        branch_mode   = 2'b00;
        branch_target = '0;

        // Reset
        repeat (2) @(posedge clk);
        #1;
        check_pc('0);
        check_control(1'b0, 1'b0);
        check_captured_inputs('0, '0, 1'b0, 2'b00, '0);

        @(negedge clk);
        rst = 1'b0;

        // --------------------------------------------------------
        // Test 1: normal PC increment
        // --------------------------------------------------------
        $display("TEST 1: Normal CPU step");

        a             = 4'h2;
        b             = 4'h1;
        op_sel        = 1'b0;
        branch_mode   = 2'b00;
        branch_target = 4'h9;
        start         = 1'b1;

        // IDLE -> LOAD
        @(posedge clk);
        #1;
        check_pc(4'h0);
        check_control(1'b1, 1'b0);

        @(negedge clk);
        start = 1'b0;

        // LOAD -> EXECUTE; inputs captured here
        @(posedge clk);
        #1;
        check_pc(4'h0);
        check_control(1'b1, 1'b0);
        check_captured_inputs(4'h2, 4'h1, 1'b0, 2'b00, 4'h9);

        // EXECUTE -> COMMIT
        @(posedge clk);
        #1;
        check_pc(4'h0);
        check_control(1'b1, 1'b0);

        // COMMIT -> DONE; PC updates here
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
        // Test 2: captured inputs survive external changes
        // --------------------------------------------------------
        $display("TEST 2: Captured inputs remain stable");

        @(negedge clk);
        a             = 4'h3;
        b             = 4'h3;
        op_sel        = 1'b0;
        branch_mode   = 2'b01;
        branch_target = 4'hA;
        start         = 1'b1;

        // IDLE -> LOAD
        @(posedge clk);
        #1;
        check_pc(4'h1);
        check_control(1'b1, 1'b0);

        @(negedge clk);
        start = 1'b0;

        // LOAD -> EXECUTE; 3,3,equality,A captured here
        @(posedge clk);
        #1;
        check_captured_inputs(4'h3, 4'h3, 1'b0, 2'b01, 4'hA);

        // Deliberately change external inputs after capture
        @(negedge clk);
        a             = 4'h3;
        b             = 4'h7;
        branch_mode   = 2'b00;
        branch_target = 4'hE;

        #1;
        check_captured_inputs(4'h3, 4'h3, 1'b0, 2'b01, 4'hA);

        // EXECUTE -> COMMIT
        @(posedge clk);
        #1;
        check_pc(4'h1);

        if (take_branch !== 1'b1) begin
            $error("BRANCH ERROR: captured equality inputs should take branch");
            errors++;
        end

        // COMMIT -> DONE; must use captured target A, not E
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

        @(negedge clk);
        a             = 4'h1;
        b             = 4'h2;
        branch_mode   = 2'b00;
        branch_target = 4'h0;
        start         = 1'b1;

        // IDLE -> LOAD
        @(posedge clk);
        #1;

        @(negedge clk);
        start = 1'b0;

        // LOAD -> EXECUTE
        @(posedge clk);
        #1;
        check_captured_inputs(4'h1, 4'h2, 1'b0, 2'b00, 4'h0);

        // Try to start another operation while busy
        @(negedge clk);
        a             = 4'hF;
        b             = 4'hF;
        branch_target = 4'h5;
        start         = 1'b1;

        // EXECUTE -> COMMIT
        @(posedge clk);
        #1;
        check_captured_inputs(4'h1, 4'h2, 1'b0, 2'b00, 4'h0);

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

        // Ensure no second operation began
        @(posedge clk);
        #1;
        check_pc(4'hB);
        check_control(1'b0, 1'b0);

        if (errors == 0)
            $display("PASS: all tests completed successfully.");
        else
            $display("FAIL: %0d error(s) detected.", errors);

        $finish;
    end

endmodule
