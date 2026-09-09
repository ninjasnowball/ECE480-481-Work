module mini_cpu #(
  parameter int WIDTH = 4
)(
  input  logic             clk,
  input  logic             rst,
  input  logic             en,
  input  logic [WIDTH-1:0] a,
  input  logic [WIDTH-1:0] b,
  input  logic             op_sel,
  input  logic [1:0]       branch_mode,
  input  logic [WIDTH-1:0] branch_target,
  output logic [WIDTH-1:0] result,
  output logic             take_branch,
  output logic [WIDTH-1:0] pc
);

  // --------------------------------------------------------
  // Existing combinational CPU slice
  // --------------------------------------------------------

  cpu_slice #(
    .WIDTH(WIDTH)
  ) u_cpu_slice (
    .a           (a),
    .b           (b),
    .op_sel      (op_sel),
    .branch_mode (branch_mode),
    .result      (result),
    .take_branch (take_branch)
  );

  // --------------------------------------------------------
  // TODO: Add the program counter
  // --------------------------------------------------------
  
  program_counter #(
    .WIDTH(WIDTH)
  ) u_pc (
    .clk(clk),
    .rst(rst),
    .en(en),
    .take_branch(take_branch),
    .pc(pc)
  );

endmodule