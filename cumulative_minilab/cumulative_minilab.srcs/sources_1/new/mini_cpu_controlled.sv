module mini_cpu_controlled #(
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

    logic pc_en;


    cpu_controller u_ctrl (
        .clk   (clk),
        .rst   (rst),
        .start (start),
        .busy  (busy),
        .pc_en (pc_en),
        .done  (done)
    );


    mini_cpu #(
        .WIDTH(WIDTH)
    ) u_cpu (
        .clk           (clk),
        .rst           (rst),

        // TODO:
        // Which signal from the controller determines when
        // the CPU's PC is allowed to update?
        .en            (pc_en),

        .a             (a),
        .b             (b),
        .op_sel        (op_sel),
        .branch_mode   (branch_mode),
        .branch_target (branch_target),

        .result        (result),
        .take_branch   (take_branch),
        .pc            (pc)
    );

endmodule