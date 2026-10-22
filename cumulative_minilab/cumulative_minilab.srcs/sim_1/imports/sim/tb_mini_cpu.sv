`timescale 1ns/1ps

module tb_mini_cpu;

  localparam int WIDTH = 4;
  localparam time TB_CLK_PERIOD = 20ns;

  logic clk;
  logic rst;
  logic en;

  logic [WIDTH-1:0] a;
  logic [WIDTH-1:0] b;
  logic             op_sel;
  logic [1:0]       branch_mode;

  logic [WIDTH-1:0] result;
  logic             take_branch;
  logic [WIDTH-1:0] branch_target;
  logic [WIDTH-1:0] pc;

  int errors;

  // --------------------------------------------------------
  // DUT
  // --------------------------------------------------------

  mini_cpu #(
    .WIDTH(WIDTH)
  ) dut (
    .clk           (clk),
    .rst           (rst),
    .en            (en),
    .a             (a),
    .b             (b),
    .op_sel        (op_sel),
    .branch_mode   (branch_mode),
    .branch_target (branch_target),
    .result        (result),
    .take_branch   (take_branch),
    .pc            (pc)
  );

  // --------------------------------------------------------
  // Clock: 10 ns period
  // --------------------------------------------------------

  initial begin
    clk = 1'b0;
    forever #(TB_CLK_PERIOD/2) clk = ~clk;
  end

  // --------------------------------------------------------
  // Check PC after a rising edge
  // --------------------------------------------------------
  
  task automatic check_outputs (
    input logic [WIDTH-1:0] expected_pc,
    input logic             expected_branch
  );
    begin
      @(posedge clk);
      @(negedge clk);

      if (pc !== expected_pc) begin
        $error("PC ERROR: expected=%h actual=%h", expected_pc, pc);
        errors++;
      end
      
      if (take_branch !== expected_branch) begin
        $error("BRANCH ERROR: expected=%b actual=%b", expected_branch, take_branch);
        errors++;
      end
    end
  endtask

  // --------------------------------------------------------
  // Test sequence
  // --------------------------------------------------------

  initial begin
    errors = 0;

    // Default inputs
    rst          = 1'b1;
    en           = 1'b0;
    a            = '0;
    b            = '0;
    op_sel       = 1'b0;
    // 00 = never branch
    branch_mode   = 2'b00;
    branch_target = 4'hA;

    // Wait for reset
    repeat (12) @(negedge clk);

    // --------------------------------------------------------
    // Test 1: synchronous reset
    // --------------------------------------------------------
    check_outputs(4'h0,1'b0);
    rst = 1'b0;

    // --------------------------------------------------------
    // Test 2: normal sequential execution
    // --------------------------------------------------------
    en = 1'b1;
    check_outputs(4'h1,1'b0);
    check_outputs(4'h2,1'b0);
    check_outputs(4'h3,1'b0);

    // --------------------------------------------------------
    // Test 3: enable = 0 -> hold
    // --------------------------------------------------------
    en = 1'b0;
    check_outputs(4'h3,1'b0);
    check_outputs(4'h3,1'b0);

    // --------------------------------------------------------
    // Test 4: unconditional branch
    // --------------------------------------------------------
    en = 1'b1;
    branch_mode = 2'b11;
    branch_target = 4'hA;
    check_outputs(4'hA,1'b1);

    // --------------------------------------------------------
    // Test 5: return to normal execution
    // --------------------------------------------------------
    branch_mode = 2'b00;
    check_outputs(4'hB,1'b0);
    check_outputs(4'hC,1'b0);

    // --------------------------------------------------------
    // Test 6: conditional branch on equality
    // --------------------------------------------------------
    branch_mode = 2'b01;
    branch_target = 4'h5;
    a = 4'b1010;
    b = 4'b1010;
    check_outputs(4'h5,1'b1);

    // --------------------------------------------------------
    // Test 7: equality condition false
    // --------------------------------------------------------
    a = 4'b1010;
    b = 4'b0101;
    check_outputs(4'h6,1'b0);

    // --------------------------------------------------------
    // Test 8: branch based on nonzero operation result
    // --------------------------------------------------------
    branch_mode = 2'b10;
    branch_target = 4'hE;
    op_sel = 1'b0;
    a = 4'b0101;
    b = 4'b1010;
    check_outputs(4'h7,1'b0);

    // OR of the same operands = 1111
    op_sel = 1'b1;
    check_outputs(4'hE,1'b1);

    // --------------------------------------------------------
    // Summary
    // --------------------------------------------------------
    $display("----------------------------------------");
    if (errors == 0)
      $display("PASS: all Mini CPU tests passed.");
    else
      $display("FAIL: %0d errors detected.", errors);
    $display("----------------------------------------");

    $finish;
  end

endmodule
