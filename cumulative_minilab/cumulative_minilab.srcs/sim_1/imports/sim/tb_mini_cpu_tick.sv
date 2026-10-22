`timescale 1ns/1ps

module tb_mini_cpu_tick;

    localparam int WIDTH       = 4;
    localparam int TICK_CYCLES = 4;

    logic clk;
    logic rst;
    logic run;

    logic [WIDTH-1:0] a;
    logic [WIDTH-1:0] b;
    logic             op_sel;
    logic [1:0]       branch_mode;
    logic [WIDTH-1:0] branch_target;

    logic [WIDTH-1:0] result;
    logic             take_branch;
    logic [WIDTH-1:0] pc;
    logic             tick;

    int errors;


    // --------------------------------------------------------
    // DUT
    // --------------------------------------------------------

    mini_cpu_tick_demo #(
        .WIDTH       (WIDTH),
        .TICK_CYCLES (TICK_CYCLES)
    ) dut (
        .clk           (clk),
        .rst           (rst),
        .run           (run),

        .a             (a),
        .b             (b),
        .op_sel        (op_sel),
        .branch_mode   (branch_mode),
        .branch_target (branch_target),

        .result        (result),
        .take_branch   (take_branch),
        .pc            (pc),
        .tick          (tick)
    );


    // --------------------------------------------------------
    // 100 MHz-style clock for simulation
    // 10 ns period
    // --------------------------------------------------------

    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end


    // --------------------------------------------------------
    // Helpers
    // --------------------------------------------------------

    task automatic wait_clocks(
        input int n
    );
        repeat (n)
            @(posedge clk);

        #1;
    endtask


    task automatic check_pc(
        input logic [WIDTH-1:0] expected
    );
        if (pc !== expected) begin
            $error(
                "PC ERROR: expected=%h actual=%h",
                expected, pc
            );
            errors++;
        end
    endtask


    // --------------------------------------------------------
    // Test sequence
    // --------------------------------------------------------

    initial begin

        errors = 0;

        rst           = 1'b1;
        run           = 1'b1;

        a             = '0;
        b             = '0;
        op_sel        = 1'b0;

        // Never branch initially
        branch_mode   = 2'b00;
        branch_target = 4'hA;


        // ----------------------------------------------------
        // Reset
        // ----------------------------------------------------

        wait_clocks(2);
        check_pc(4'h0);

        // Deassert between clock edges
        @(negedge clk);
        rst = 1'b0;


        // ----------------------------------------------------
        // PC must NOT update every system clock
        // ----------------------------------------------------

        wait_clocks(3);
        check_pc(4'h0);

        // Fourth clock reaches the enable event
        wait_clocks(1);
        check_pc(4'h1);


        // ----------------------------------------------------
        // Another tick -> another PC update
        // ----------------------------------------------------

        wait_clocks(4);
        check_pc(4'h2);


        // ----------------------------------------------------
        // run = 0
        // Tick generator continues, CPU state holds
        // ----------------------------------------------------

        @(negedge clk);
        run = 1'b0;

        wait_clocks(4);
        check_pc(4'h2);

        wait_clocks(4);
        check_pc(4'h2);


        // ----------------------------------------------------
        // Resume
        // ----------------------------------------------------

        @(negedge clk);
        run = 1'b1;

        wait_clocks(4);
        check_pc(4'h3);


        // ----------------------------------------------------
        // Unconditional branch
        // Branch occurs on the next CPU-enable event
        // ----------------------------------------------------

        @(negedge clk);

        branch_mode   = 2'b11;
        branch_target = 4'hA;

        wait_clocks(4);
        check_pc(4'hA);


        // ----------------------------------------------------
        // Resume normal execution
        // ----------------------------------------------------

        @(negedge clk);
        branch_mode = 2'b00;

        wait_clocks(4);
        check_pc(4'hB);


        // ----------------------------------------------------
        // Summary
        // ----------------------------------------------------

        $display("----------------------------------------");

        if (errors == 0)
            $display(
                "PASS: all clock-enable Mini CPU tests passed."
            );
        else
            $display(
                "FAIL: %0d errors detected.",
                errors
            );

        $display("----------------------------------------");

        $finish;

    end

endmodule
