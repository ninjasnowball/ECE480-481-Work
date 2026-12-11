`timescale 1ns/1ps
module tb_stored_cpu;
    logic clk = 1'b0;
    always #5 clk = ~clk;
    logic rst = 1'b1;

    logic [7:0] test_r0, test_r1, test_r2, test_r3;
    logic [3:0] test_pc;
    logic [15:0] test_ir;
    logic [2:0] test_state;
    logic test_halted;
    logic test_illegal;
    logic [7:0] test_sel;
    logic test_rx_done = 0;
    logic test_tx_done = 1;
    logic [7:0] test_rx_data = 0;
    logic test_rx_await;
    logic test_tx_await;
    logic [7:0] test_tx_data;
    
    logic [7:0] add_r0, add_r1, add_r2, add_r3;
    logic [3:0] add_pc;
    logic [15:0] add_ir;
    logic [2:0] add_state;
    logic add_halted;
    logic add_illegal;
    logic [7:0] add_sel;
    logic add_rx_done;
    logic add_tx_done = 1;
    logic [7:0] add_rx_data = 8'hF0;
    logic add_rx_await;
    logic add_tx_await;
    logic [7:0] add_tx_data;

    stored_cpu #(.MEM_FILE("program_test.mem")) u_dut_test (
        .clk(clk), .rst(rst), .debug_sel(2'd0),.rx_done(test_rx_done), .tx_done(test_tx_done), .rx_data(test_rx_data), .debug_reg(test_sel),
        .rx_await(test_rx_await), .tx_await(test_tx_await), .tx_data(test_tx_data), .debug_pc(test_pc), .debug_ir(test_ir), .debug_state(test_state),
        .halted(test_halted), .illegal_instr(test_illegal),
        .debug_r0(test_r0), .debug_r1(test_r1),
        .debug_r2(test_r2), .debug_r3(test_r3)
    );
    
    stored_cpu #(.MEM_FILE("program_sub.mem")) u_dut_add (
        .clk(clk), .rst(rst), .debug_sel(2'd0),.rx_done(add_rx_done), .tx_done(add_tx_done), .rx_data(add_rx_data), .debug_reg(add_sel),
        .rx_await(add_rx_await), .tx_await(add_tx_await), .tx_data(add_tx_data), .debug_pc(add_pc), .debug_ir(add_ir), .debug_state(add_state),
        .halted(add_halted), .illegal_instr(add_illegal),
        .debug_r0(add_r0), .debug_r1(add_r1),
        .debug_r2(add_r2), .debug_r3(add_r3)
    );
   
    int errors = 0;
    int test_retire = 0;
    logic [3:0] previous_test_pc = 0;
    int test_jumps = 0;
    
    int add_retire = 0;
    logic [3:0] previous_add_pc = 0;
    int add_jumps = 0;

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
           8: check(test_r0 == 8'h3A && test_r1 == 8'h0D, "test: IOR R1,R2");
           9: check(test_r0 == 8'h37 && test_r1 == 8'h0D, "test: XOR R0,R1");
          10: check(test_r0 == 8'h37 && test_r1 == 8'h0D, "test: COPY R2,R0");
          11: check(test_r0 == 8'h37 && test_r1 == 8'h00, "test: RSHIFT R1,R3");
          12: check(test_r0 == 8'h37 && test_r1 == 8'h00, "test: LSHIFT R3,R1");
          13: check(test_r0 == 8'h2A && test_r1 == 8'h00, "test: RX R0");
          14: check(test_r0 == 8'h2A && test_r1 == 8'h00, "test: JUMP R0,R1");
          15: check(test_r0 == 8'h2A && test_r1 == 8'h00, "test: RSHIFT R1,R3");
          16: check(test_r0 == 8'h2A && test_r1 == 8'h00, "test: LSHIFT R3,R1");
          17: check(test_r0 == 8'h2F && test_r1 == 8'h00, "test: RX R0");
          18: check(test_r0 == 8'h2F && test_r1 == 8'h00, "test: JUMP R0,R1");
          default: begin $error("unexpected test-program retirement %0d",index); errors++; end
        endcase
    endtask
    
    task automatic check_add_snapshot(input int index);
        case (index)
           1: check(add_r0 == 8'h01 && add_r1 == 0, "add: LDI R0");
           2: check(add_r0 == 8'h01 && add_r1 == 8'h03, "add: LDI R1");
           3: check(add_r0 == 8'h01 && add_r2 == 8'hF0, "add: RX R2");
           4: check(add_r0 == 8'h01 && add_r2 == 8'hF1, "add: ADD R2, R0");
           5: check(add_r0 == 8'h01 && add_r2 == 8'hF1, "add: JUMP R1, R2");
           6: check(add_r0 == 8'h01 && add_r2 == 8'hF2, "add: ADD R2, R0");
           7: check(add_r0 == 8'h01 && add_r2 == 8'hF2, "add: JUMP R1, R2");
           8: check(add_r0 == 8'h01 && add_r2 == 8'hF3, "add: ADD R2, R0");
           9: check(add_r0 == 8'h01 && add_r2 == 8'hF3, "add: JUMP R1, R2");
           10: check(add_r0 == 8'h01 && add_r2 == 8'hF4, "add: ADD R2, R0");
           11: check(add_r0 == 8'h01 && add_r2 == 8'hF4, "add: JUMP R1, R2");
           12: check(add_r0 == 8'h01 && add_r2 == 8'hF5, "add: ADD R2, R0");
           13: check(add_r0 == 8'h01 && add_r2 == 8'hF5, "add: JUMP R1, R2");
           14: check(add_r0 == 8'h01 && add_r2 == 8'hF6, "add: ADD R2, R0");
           15: check(add_r0 == 8'h01 && add_r2 == 8'hF6, "add: JUMP R1, R2");
           16: check(add_r0 == 8'h01 && add_r2 == 8'hF7, "add: ADD R2, R0");
           17: check(add_r0 == 8'h01 && add_r2 == 8'hF7, "add: JUMP R1, R2");
           18: check(add_r0 == 8'h01 && add_r2 == 8'hF8, "add: ADD R2, R0");
           19: check(add_r0 == 8'h01 && add_r2 == 8'hF8, "add: JUMP R1, R2");
           20: check(add_r0 == 8'h01 && add_r2 == 8'hF9, "add: ADD R2, R0");
           21: check(add_r0 == 8'h01 && add_r2 == 8'hF9, "add: JUMP R1, R2");
           22: check(add_r0 == 8'h01 && add_r2 == 8'hFA, "add: ADD R2, R0");
           23: check(add_r0 == 8'h01 && add_r2 == 8'hFA, "add: JUMP R1, R2");
           24: check(add_r0 == 8'h01 && add_r2 == 8'hFB, "add: ADD R2, R0");
           25: check(add_r0 == 8'h01 && add_r2 == 8'hFB, "add: JUMP R1, R2");
           26: check(add_r0 == 8'h01 && add_r2 == 8'hFC, "add: ADD R2, R0");
           27: check(add_r0 == 8'h01 && add_r2 == 8'hFC, "add: JUMP R1, R2");
           28: check(add_r0 == 8'h01 && add_r2 == 8'hFD, "add: ADD R2, R0");
           29: check(add_r0 == 8'h01 && add_r2 == 8'hFD, "add: JUMP R1, R2");
           30: check(add_r0 == 8'h01 && add_r2 == 8'hFE, "add: ADD R2, R0");
           31: check(add_r0 == 8'h01 && add_r2 == 8'hFE, "add: JUMP R1, R2");
           32: check(add_r0 == 8'h01 && add_r2 == 8'hFF, "add: ADD R2, R0");
           33: check(add_r0 == 8'h01 && add_r2 == 8'hFF, "add: JUMP R1, R2");
           34: check(add_r0 == 8'h01 && add_r2 == 8'h00, "add: ADD R2, R0");
           35: check(add_r0 == 8'h01 && add_r2 == 8'h00, "add: JUMP R1, R2");
          default: begin $error("unexpected add-program retirement %0d",index); errors++; end
        endcase
    endtask

    // Sample after NBA updates; each PC change corresponds to an INC. Also simulates RX behavior on request.
    always @(negedge clk) begin
        if (rst) begin
            previous_test_pc = 0;
            test_retire = 0;
            previous_add_pc = 0;
            add_retire = 0;
        end else begin
            if (test_pc !== previous_test_pc) begin
                if(test_pc !== previous_test_pc + 1) test_jumps++;
                test_retire++;
                if (!test_rx_await) test_rx_done = 1'b0;
                case(test_jumps) 
                    0: begin
                        check(test_pc == test_retire, "test: PC advanced incorrectly");
                    end
                    1: begin
                        check(test_pc + 4 == test_retire, "test: PC advanced incorrectly");                   
                    end
                    2: begin
                        check(test_pc + 3 == test_retire, "test: PC advanced incorrectly");                   
                    end
                endcase
                check_test_snapshot(test_retire);
                previous_test_pc = test_pc;
            end
            case(test_jumps) 
                0: begin
                    if(test_rx_await) begin
                        test_rx_data = 8'h2A;
                        test_rx_done = 1'b1;
                    end
                end
                1: begin
                    if(test_rx_await) begin
                        test_rx_data = 8'h2F;
                        test_rx_done = 1'b1;
                    end
                end
            endcase
            if (add_pc !== previous_add_pc) begin
                if(add_pc !== previous_add_pc + 1) add_jumps++;
                add_retire++;
                if (!add_rx_await) add_rx_done = 1'b0;
                case(add_jumps) 
                    0: begin
                        check(add_pc == add_retire, "add: PC advanced incorrectly: 0 jumps");
                        if(add_rx_await) begin
                            add_rx_data = 8'hF0;
                            add_rx_done = 1'b1;
                        end
                    end
                    1: begin
                        check(add_pc + 2 == add_retire, "add: PC advanced incorrectly: 1 jump");                   
                    end
                    15: begin
                        check(add_pc + 30 == add_retire, "add: PC advanced incorrectly: 15 jumps");                   
                    end
                    default: begin
                    
                    end
                endcase
                check_add_snapshot(add_retire);
                previous_add_pc = add_pc;
            end
            case(add_jumps) 
                0: begin
                    if(add_rx_await) begin
                        add_rx_data = 8'hF0;
                        add_rx_done = 1'b1;
                    end
                end
                default: begin end
                endcase
        end
    end

    initial begin
        // At least two edges with synchronous reset asserted.
        repeat (3) @(negedge clk);
        check(test_pc == 0 && add_r0 == 0, "PCs reset to zero");
        check(test_r0 == 0 && add_r0 == 0, "register file resets to zero");
        
        rst = 1'b0;

        // Explicit timeout for two independent programs.
        begin : wait_for_completion
            int c;
            c = 0;
            while (c < 600 && (!test_halted || !add_halted)) begin
                @(negedge clk);
                c++;
            end
        end

        check(test_halted && add_halted,
               "all CPUs halted within timeout");
        check(test_pc == 15 && test_ir == 16'hD000, "test: HALT address/IR");
        check(test_r0 == 8'h2F && test_r1 == 8'h00 &&
               test_r2 == 8'h37 && test_r3 == 8'h0A, "test: final register state");
        check(test_retire == 18 && test_illegal, "test: retirement/illegal");
        check(test_sel == test_r0, "test: debug register selector");
        
        check(add_pc == 5 && add_ir == 16'hF000, "add: HALT address/IR");
        check(add_r0 == 8'd1 && add_r1 == 8'd3 &&
               add_r2 == 8'd00 && add_r3 == 8'd00, "add: final register state");
        check(add_retire == 35 && !add_illegal, "add: retirement/illegal");
        check(add_sel == add_r0, "add: debug register selector");

        // All architectural state must remain stable after halting.
        repeat (10) @(negedge clk);
        check(test_pc == 4'hF && test_r0 == 8'h2F && add_pc == 5 && add_r2 == 0,
               "registers/PC must hold while halted");

        if (errors == 0) $display("PASS: stored_cpu -- 2 programs and all retirement checks");
        else $fatal(1, "FAIL: stored_cpu (%0d errors)",errors);
        $finish;
    end
    
    
endmodule