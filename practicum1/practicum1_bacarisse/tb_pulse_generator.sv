`timescale 1ns/1ps

module tb_pulse_generator;

    logic       clk;
    logic       rst;
    logic       start;
    logic [3:0] num_pulses;
    logic [7:0] period;

    logic       pulse;
    logic       busy;
    logic       done;

    int errors = 0;

    pulse_generator dut (
        .clk        (clk),
        .rst        (rst),
        .start      (start),
        .num_pulses (num_pulses),
        .period     (period),
        .pulse      (pulse),
        .busy       (busy),
        .done       (done)
    );


    // ------------------------------------------------------------
    // 100 MHz clock
    // ------------------------------------------------------------

    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end


    // ------------------------------------------------------------
    // Testbench helpers
    // ------------------------------------------------------------

    task automatic check(
        input logic condition,
        input string message
    );
        if (condition !== 1'b1) begin
            $error("%s", message);
            errors++;
        end
    endtask


    task automatic reset_dut;
        begin
            start      = 1'b0;
            num_pulses = '0;
            period     = '0;
            rst        = 1'b1;

            repeat (2) @(posedge clk);
            #1;

            check(pulse === 1'b0, "pulse must be low after reset");
            check(busy  === 1'b0, "busy must be low after reset");
            check(done  === 1'b0, "done must be low after reset");

            @(negedge clk);
            rst = 1'b0;
        end
    endtask


    // Assert start so that it is sampled on the next rising edge.
    // The task returns just after that rising edge. According to the
    // specification, the first pulse should be active at that point.
    task automatic start_operation(
        input logic [3:0] n,
        input logic [7:0] p
    );
        begin
            @(negedge clk);
            num_pulses = n;
            period     = p;
            start      = 1'b1;

            @(posedge clk);
            #1;
            start = 1'b0;
        end
    endtask


    // ------------------------------------------------------------
    // Tests
    // ------------------------------------------------------------

    initial begin

        rst        = 1'b0;
        start      = 1'b0;
        num_pulses = '0;
        period     = '0;

        reset_dut();


        // ========================================================
        // SANITY TEST -- provided
        //
        // One pulse. The period value does not affect spacing
        // because there is no second pulse.
        // ========================================================

        $display("SANITY TEST: one pulse");

        start_operation(4'd1, 8'd3);

        check(busy  === 1'b1, "busy should be high during the pulse");
        check(pulse === 1'b1, "first pulse should begin immediately");
        check(done  === 1'b0, "done should not overlap the pulse");

        @(posedge clk);
        #1;

        check(pulse === 1'b0, "pulse must be one clock cycle wide");
        check(busy  === 1'b0, "busy should be low in DONE");
        check(done  === 1'b1, "done should assert after the final pulse");

        @(posedge clk);
        #1;

        check(done === 1'b0, "done must be exactly one clock cycle");


        // ========================================================
        // TODO TEST 1
        //
        // Verify:
        //   num_pulses = 3
        //   period     = 4
        //
        // Expected pulse pattern beginning with the first cycle
        // after start is accepted:
        //
        //   1 0 0 0 1 0 0 0 1
        //
        // Automatically check both the number of pulses and their
        // exact spacing.
        // ========================================================

        // TODO: add self-checking code here.
        reset_dut();
        
        start_operation(4'd3, 8'd4);

        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b1, "first pulse should begin immediately");
        check(done  === 1'b0, "done should not overlap the pulse");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b0, "no pulse should begin");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b0, "no pulse should begin");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b0, "no pulse should begin");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b1, "second pulse should begin here");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b0, "no pulse should begin");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b0, "no pulse should begin");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b0, "no pulse should begin");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b1, "third pulse should begin here");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(pulse === 1'b0, "pulses should be done");
        check(busy  === 1'b0, "busy should be low in DONE");
        check(done  === 1'b1, "done should assert after the final pulse");

        @(posedge clk);
        #1;

        check(done === 1'b0, "done must be exactly one clock cycle");

        // ========================================================
        // TODO TEST 2
        //
        // Without resetting the DUT, start another operation using
        // different legal values of num_pulses and period.
        //
        // Automatically verify that the second operation works.
        // ========================================================

        // TODO: add self-checking code here.

        start_operation(4'd4, 8'd5);

        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b1, "first pulse should begin immediately");
        check(done  === 1'b0, "done should not overlap the pulse");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b0, "no pulse should begin");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b0, "no pulse should begin");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b0, "no pulse should begin");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b0, "no pulse should begin");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b1, "second pulse should begin here");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b0, "no pulse should begin");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b0, "no pulse should begin");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b0, "no pulse should begin");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b0, "no pulse should begin");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b1, "third pulse should begin here");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b0, "no pulse should begin");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b0, "no pulse should begin");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b0, "no pulse should begin");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b0, "no pulse should begin");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b1, "fourth pulse should begin here");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(pulse === 1'b0, "pulses should be done");
        check(busy  === 1'b0, "busy should be low in DONE");
        check(done  === 1'b1, "done should assert after the final pulse");

        @(posedge clk);
        #1;

        check(done === 1'b0, "done must be exactly one clock cycle");

        // ========================================================
        // TODO TEST 3
        //
        // Begin a multi-pulse operation.
        //
        // While busy=1:
        //   * change the external num_pulses input,
        //   * change the external period input, and
        //   * assert start again.
        //
        // Verify that the active operation continues using the
        // configuration captured at its original start.
        // ========================================================

        // TODO: add self-checking code here.

        reset_dut();
        
        start_operation(4'd3, 8'd6);

        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b1, "first pulse should begin immediately");
        check(done  === 1'b0, "done should not overlap the pulse");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b0, "no pulse should begin");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b0, "no pulse should begin");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b0, "no pulse should begin");
        check(done  === 1'b0, "done should not overlap the pulses");
        
        //CHANGING INPUTS
        num_pulses = 1'b1;
        period = 'b10;
        start = 1'b1;

        @(posedge clk);
        #1;
        
        start = 1'b0;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b0, "no pulse should begin");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b0, "no pulse should begin");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b1, "second pulse should begin here");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b0, "no pulse should begin");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b0, "no pulse should begin");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b0, "no pulse should begin");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b0, "no pulse should begin");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b0, "no pulse should begin");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b1, "third pulse should begin here");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(pulse === 1'b0, "pulses should be done");
        check(busy  === 1'b0, "busy should be low in DONE");
        check(done  === 1'b1, "done should assert after the final pulse");

        @(posedge clk);
        #1;

        check(done === 1'b0, "done must be exactly one clock cycle");

        // ========================================================
        // TODO TEST 4
        //
        // Explicitly verify that done is high for exactly one clock
        // cycle at the completion of an operation.
        // ========================================================

        // TODO: add self-checking code here.

        //This is already done by the other tests, but I'll run another operation to show it

        reset_dut();
        
        start_operation(4'd5, 8'd2);
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b1, "first pulse should begin immediately");
        check(done  === 1'b0, "done should not overlap the pulse");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b0, "no pulse should begin");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b1, "second pulse should begin here");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b0, "no pulse should begin");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b1, "third pulse should begin here");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b0, "no pulse should begin");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b1, "fourth pulse should begin here");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b0, "no pulse should begin");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(busy  === 1'b1, "busy should be high during the pulses");
        check(pulse === 1'b1, "fith pulse should begin here");
        check(done  === 1'b0, "done should not overlap the pulses");

        @(posedge clk);
        #1;
        
        check(pulse === 1'b0, "pulses should be done");
        check(busy  === 1'b0, "busy should be low in DONE");
        check(done  === 1'b1, "done should assert after the final pulse");

        @(posedge clk);
        #1;

        check(done === 1'b0, "done must be exactly one clock cycle");
        
        //I would also check what happens if the the period is 1 or 0, or the number of pulses is 0, but we are explicitly told that that will not happen.
        

        // --------------------------------------------------------
        // Summary
        // --------------------------------------------------------

        if (errors == 0)
            $display("PASS: all implemented tests completed with no errors.");
        else
            $display("FAIL: %0d error(s) detected.", errors);

        $finish;

    end

endmodule