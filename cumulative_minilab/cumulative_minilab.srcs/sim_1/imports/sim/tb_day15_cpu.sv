`timescale 1ns/1ps
module tb_day15_cpu;
    logic clk = 1'b0;
    always #5 clk = ~clk;
    logic rst;

    wire [7:0] r0,r1,r2,r3, ir, selected;
    wire [3:0] pc;
    wire [2:0] state;
    wire halted, illegal_instr;
    integer errors = 0;
    integer pc_updates = 0;
    logic [3:0] previous_pc;

    // Only public debug ports are needed: the CPU is autonomous.
    stored_cpu #(.MEM_FILE("program_5.mem")) dut (
        .clk(clk), .rst(rst), .debug_sel(2'd0),
        .debug_reg(selected), .debug_pc(pc), .debug_ir(ir),
        .debug_state(state), .halted(halted),
        .illegal_instr(illegal_instr),
        .debug_r0(r0), .debug_r1(r1),
        .debug_r2(r2), .debug_r3(r3)
    );

    task automatic check(input logic ok, input string label);
        if (ok !== 1'b1) begin
            $error("%s  (PC=%0d IR=%02h state=%0d R0=%0d R1=%0d)",
                   label, pc, ir, state, r0, r1);
            errors = errors + 1;
        end
    endtask

    initial begin
        rst = 1'b1;
        previous_pc = 4'd0;
        repeat (3) @(negedge clk);
        check(pc == 0 && r0 == 0 && r1 == 0 && r2 == 0 && r3 == 0,
              "Reset clears PC and architectural registers");
        rst = 1'b0;

        // Synchronous ROM -> IR -> DECODE -> EXEC/WB -> PC increments.
        // Observe only AFTER clock edges at the falling edges of clk.
        begin : run_program
            integer cycle;
            for (cycle = 0; cycle < 80; cycle = cycle + 1) begin
                @(negedge clk);
                if (pc !== previous_pc) begin
                    pc_updates = pc_updates + 1;
                    case (pc_updates)
                        1: check(pc == 1 && r0 == 2 && r1 == 0,
                                 "LDI R0,#2 retired");
                        2: check(pc == 2 && r0 == 2 && r1 == 3,
                                 "LDI R1,#3 retired");
                        3: check(pc == 3 && r0 == 5 && r1 == 3,
                                 "ADD R0,R1 retired");
                        4: check(pc == 4 && r0 == 1 && r1 == 3,
                                 "AND R0,R1 retired");
                        default: check(1'b0, "Unexpected extra PC increment");
                    endcase
                    previous_pc = pc;
                end
                if (halted === 1'b1)
                    disable run_program;
            end
        end

        check(halted === 1'b1, "CPU reaches S_HALT within 80 clocks");
        check(state === 3'd6, "HALT state encoding");
        check(illegal_instr === 1'b0, "No illegal opcode");
        check(pc === 4'd4 && ir === 8'hE0, "PC and IR at HALT");
        check(r0 === 8'd1 && r1 === 8'd3 && r2 === 0 && r3 === 0,
              "Final register state");
        check(pc_updates == 4, "Exactly four instructions retired");
        check(selected === r0, "Selected debug register output");

        repeat (5) @(negedge clk);
        check(pc === 4'd4 && r0 === 8'd1 && r1 === 8'd3 &&
              halted === 1'b1, "Architectural state holds after HALT");

        if (errors == 0)
            $display("PASS: Day 15 autonomous CPU -- five-instruction program");
        else
            $fatal(1, "FAIL: Day 15 CPU (%0d errors)", errors);
        $finish;
    end
endmodule
