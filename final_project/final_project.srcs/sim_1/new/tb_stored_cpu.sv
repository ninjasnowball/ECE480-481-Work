`timescale 1ns/1ps
module tb_stored_cpu;
    logic clk = 1'b0;
    always #5 clk = ~clk;
    logic rst = 1'b1;

    logic [7:0] test_r0, test_r1, test_r2, test_r3;
    logic [3:0] test_pc;
    logic [7:0] test_ir;
    logic [2:0] test_state;
    logic test_halted;
    logic test_illegal;
    logic [7:0] test_sel;
    logic test_rx_done = 0;
    logic test_tx_done = 0;
    logic [7:0] test_rx_data = 0;
    logic test_rx_await;
    logic test_tx_await;
    logic [7:0] text_tx_data;

    stored_cpu #(.MEM_FILE("program_test.mem")) u_dut (
        .clk(clk), .rst(rst), .debug_sel(2'd0),.rx_done(test_rx_done), .tx_done(test_tx_done), .rx_data(test_rx_data), .debug_reg(test_sel),
        .rx_await(test_rx_await), .tx_await(test_tx_await), .tx_data(test_tx_data), .debug_pc(test_pc), .debug_ir(test_ir), .debug_state(test_state),
        .halted(test_halted), .illegal_instr(test_illegal),
        .debug_r0(test_r0), .debug_r1(test_r1),
        .debug_r2(test_r2), .debug_r3(test_r3)
    );
   
    int errors = 0;
    int test_retire = 0;
    logic [3:0] previous_test_pc = 0;
    int jumps = 0;

    task automatic check(input logic condition, input string msg);
        if (condition !== 1'b1) begin
            $error("%s", msg);
            errors++;
        end
    endtask

    task automatic check_test_snapshot(input int index);
        case (index)
           1: check(test_r0 == 8'h32 && test_r1 == 0, "test: LDI R0");
           2: check(test_r0 == 8'h32 && test_r1 == 8'h08, "test: LDI R1");
           3: check(test_r0 == 8'h32 && test_r1 == 8'h08, "test: LDI R2");
           4: check(test_r0 == 8'h32 && test_r1 == 8'h08, "test: LDI R3");
           5: check(test_r0 == 8'h3A && test_r1 == 8'h08, "test: ADD R0,R1");
           6: check(test_r0 == 8'h3A && test_r1 == 8'h08, "test: SUB R2,R3");
           7: check(test_r0 == 8'h3A && test_r1 == 8'h08, "test: AND R3,R0");
           8: check(test_r0 == 8'h3A && test_r1 == 8'h0E, "test: IOR R1,R2");
           9: check(test_r0 == 8'h34 && test_r1 == 8'h0E, "test: XOR R0,R1");
          10: check(test_r0 == 8'h34 && test_r1 == 8'h0E, "test: COPY R2,R0");
          11: check(test_r0 == 8'h34 && test_r1 == 8'h38, "test: RSHIFT R1,R3");
          12: check(test_r0 == 8'h34 && test_r1 == 8'h38, "test: LSHIFT R3,R1");
          13: check(test_r0 == 8'h10 && test_r1 == 8'h38, "test: RX R0");
          14: check(test_r0 == 8'h10 && test_r1 == 8'h38, "test: JUMP R0,R1");
          15: check(test_r0 == 8'h63 && test_r1 == 8'h38, "test: LDI R0");
          16: check(test_r0 == 8'h63 && test_r1 == 8'h38, "test: LDI R0");
          17: check(test_r0 == 8'h63 && test_r1 == 8'h38, "test: LDI R0");
          18: check(test_r0 == 8'h63 && test_r1 == 8'h38, "test: LDI R0");
          default: begin $error("unexpected test-program retirement %0d",index); errors++; end
        endcase
    endtask

    // Sample after NBA updates; each PC change corresponds to an INC. Also simulates RX behavior on request.
    always @(negedge clk) begin
        if (rst) begin
            previous_test_pc = 0;
            test_retire = 0;
        end else begin
            if (test_pc !== previous_test_pc) begin
                test_retire++;
                if (!test_rx_await) test_rx_done = 1'b0;
                case(jumps) 
                    0: begin
                        check(test_pc == test_retire, "test: PC advanced incorrectly");
                        if(test_rx_await) begin
                            test_rx_data = 10;
                            test_rx_done = 1'b1;
                        end
                    end
                    1: begin
                        check(test_pc + 4 == test_retire, "test: PC advanced incorrectly");                   
                        if(test_rx_await) begin
                            test_rx_data = 15;
                            test_rx_done = 1'b1;
                        end
                    end
                    2: begin
                        check(test_pc + 3 == test_retire, "test: PC advanced incorrectly");                   
                    end
                endcase
                check_test_snapshot(test_retire);
                previous_test_pc = test_pc;
            end
        end
    end

    initial begin
        // At least two edges with synchronous reset asserted.
        repeat (3) @(negedge clk);
        check(test_pc == 0, "PCs reset to zero");
        check(test_r0 == 0, "register file resets to zero");
        rst = 1'b0;

        // Explicit timeout for four independent programs.
        begin : wait_for_completion
            int c;
            c = 0;
            while (c < 300 && !test_halted) begin
                @(negedge clk);
                c++;
            end
        end

        check(test_halted,
               "all CPUs halted within timeout");
        check(test_pc == 15 && test_ir == 8'hE0, "test: HALT address/IR");
        check(test_r0 == 8'd1 && test_r1 == 8'd3 &&
               test_r2 == 0 && test_r3 == 0, "test: final register state");
        check(test_retire == 4 && !test_illegal, "test: retirement/illegal");
        check(test_sel == test_r0, "test: debug register selector");

        // All architectural state must remain stable after halting.
        repeat (10) @(negedge clk);
        check(test_pc == 4 && test_r0 == 1,
               "registers/PC must hold while halted");

        if (errors == 0) $display("PASS: stored_cpu -- 5 programs and all retirement checks");
        else $fatal(1, "FAIL: stored_cpu (%0d errors)",errors);
        $finish;
    end
    
    
endmodule