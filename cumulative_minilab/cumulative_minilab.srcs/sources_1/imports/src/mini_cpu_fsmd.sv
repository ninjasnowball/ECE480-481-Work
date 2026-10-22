`timescale 1ns/1ps

module mini_cpu_fsmd #(
    parameter int WIDTH = 4
)(
    input  logic             clk,
    input  logic             rst,
    input  logic             start,

    input  logic [WIDTH-1:0] a,
    input  logic [WIDTH-1:0] b,
    input  logic             op_sel,
    input  logic [1:0]       branch_mode,
    input  logic [WIDTH-1:0] branch_target,

    output logic [WIDTH-1:0] result,
    output logic             take_branch,
    output logic [WIDTH-1:0] pc,

    output logic             busy,
    output logic             done
);

    logic load_inputs;
    logic pc_en;

    logic [WIDTH-1:0] a_reg;
    logic [WIDTH-1:0] b_reg;
    logic             op_sel_reg;
    logic [1:0]       branch_mode_reg;
    logic [WIDTH-1:0] branch_target_reg;

    cpu_controller u_ctrl (
        .clk         (clk),
        .rst         (rst),
        .start       (start),
        .busy        (busy),
        .load_inputs (load_inputs),
        .pc_en       (pc_en),
        .done        (done)
    );

    cpu_input_registers #(
        .WIDTH(WIDTH)
    ) u_inputs (
        .clk              (clk),
        .rst              (rst),
        .load             (load_inputs),
        .a_in             (a),
        .b_in             (b),
        .op_sel_in        (op_sel),
        .branch_mode_in   (branch_mode),
        .branch_target_in (branch_target),
        .a_reg             (a_reg),
        .b_reg             (b_reg),
        .op_sel_reg        (op_sel_reg),
        .branch_mode_reg   (branch_mode_reg),
        .branch_target_reg (branch_target_reg)
    );

    mini_cpu #(
        .WIDTH(WIDTH)
    ) u_cpu (
        .clk           (clk),
        .rst           (rst),
        .en            (pc_en),

        .a             (a_reg),
        .b             (b_reg),
        .op_sel        (op_sel_reg),
        .branch_mode   (branch_mode_reg),
        .branch_target (branch_target_reg),

        .result        (result),
        .take_branch   (take_branch),
        .pc            (pc)
    );

endmodule
