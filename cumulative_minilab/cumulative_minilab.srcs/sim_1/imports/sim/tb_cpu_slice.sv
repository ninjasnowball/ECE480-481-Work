`timescale 1ns/1ps

module tb_cpu_slice;

    localparam int WIDTH = 16;

    // DUT inputs
    logic [WIDTH-1:0] a;
    logic [WIDTH-1:0] b;
    logic             op_sel;
    logic [1:0]       branch_mode;

    // DUT outputs
    logic [WIDTH-1:0] result;
    logic             take_branch;

    // Expected values
    logic [WIDTH-1:0] expected_result;
    logic             expected_eq;
    logic             expected_any;
    logic             expected_take;

    int tests;
    int errors;


    // --------------------------------------------------------
    // Device under test
    // --------------------------------------------------------
    cpu_slice #(
        .WIDTH(WIDTH)
    ) dut (
        .a           (a),
        .b           (b),
        .op_sel      (op_sel),
        .branch_mode (branch_mode),
        .result      (result),
        .take_branch (take_branch)
    );


    // --------------------------------------------------------
    // Check one input combination
    // --------------------------------------------------------
    task automatic check_case(
        input logic [WIDTH-1:0] test_a,
        input logic [WIDTH-1:0] test_b,
        input logic             test_op_sel,
        input logic [1:0]       test_branch_mode
    );
        begin
            // Apply stimulus
            a           = test_a;
            b           = test_b;
            op_sel      = test_op_sel;
            branch_mode = test_branch_mode;
            #20;

            // -----------------------------------------------
            // Independent expected-value model
            // -----------------------------------------------
            // op_sel = 0 -> AND
            // op_sel = 1 -> OR
            if (test_op_sel == 1'b0)
                expected_result = test_a & test_b;
            else
                expected_result = test_a | test_b;
            expected_eq  = (test_a == test_b);
            expected_any = |expected_result;
            case (test_branch_mode)
                2'b00: expected_take = 1'b0;       // never
                2'b01: expected_take = expected_eq;
                2'b10: expected_take = expected_any;
                2'b11: expected_take = 1'b1;       // always
                default: expected_take = 1'bx;
            endcase
            tests++;

            // -----------------------------------------------
            // Check datapath result
            // -----------------------------------------------
            if (result !== expected_result) begin
                $error(
                    "RESULT ERROR: a=%h b=%h op_sel=%b expected=%h actual=%h",
                    test_a, test_b, test_op_sel,
                    expected_result, result
                );
                errors++;
            end

            // -----------------------------------------------
            // Check branch decision
            // -----------------------------------------------
            if (take_branch !== expected_take) begin
                $error(
                    "BRANCH ERROR: a=%h b=%h op_sel=%b mode=%b expected=%b actual=%b",
                    test_a, test_b, test_op_sel,
                    test_branch_mode,
                    expected_take, take_branch
                );
                errors++;
            end
        end
    endtask

    // --------------------------------------------------------
    // Test sequence
    // --------------------------------------------------------
    initial begin
        tests  = 0;
        errors = 0;

        $display("----------------------------------------");
        $display("Testing cpu_slice with WIDTH = %0d", WIDTH);
        $display("----------------------------------------");

        // ----------------------------------------------------
        // Case 1:
        // unequal operands, AND gives a nonzero result
        // ----------------------------------------------------
        for (int mode = 0; mode < 4; mode++) begin
            check_case(
                4'b1010,
                4'b1100,
                1'b0,
                mode
            );
        end

        // ----------------------------------------------------
        // Case 2:
        // equal operands, nonzero result
        // ----------------------------------------------------
        for (int mode = 0; mode < 4; mode++) begin
            check_case(
                4'b0101,
                4'b0101,
                1'b0,
                mode
            );
        end

        // ----------------------------------------------------
        // Case 3:
        // unequal operands, AND gives zero
        // ----------------------------------------------------
        for (int mode = 0; mode < 4; mode++) begin
            check_case(
                4'b0101,
                4'b1010,
                1'b0,
                mode
            );
        end

        // ----------------------------------------------------
        // Case 4:
        // same operands as above, but OR gives nonzero
        // ----------------------------------------------------
        for (int mode = 0; mode < 4; mode++) begin
            check_case(
                4'b0101,
                4'b1010,
                1'b1,
                mode
            );
        end

        // ----------------------------------------------------
        // Summary
        // ----------------------------------------------------
        $display("----------------------------------------");
        if (errors == 0)
            $display("PASS: all %0d cpu_slice tests passed.", tests);
        else
            $display(
                "FAIL: %0d errors found in %0d tests.",
                errors, tests
            );
        $display("----------------------------------------");
        $finish;
    end
endmodule
