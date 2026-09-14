module mini_cpu_tick_demo #(
    parameter int WIDTH       = 4,
    parameter int TICK_CYCLES = 4
)(
    input  logic             clk,
    input  logic             rst,
    input  logic             run,

    input  logic [WIDTH-1:0] a,
    input  logic [WIDTH-1:0] b,
    input  logic             op_sel,
    input  logic [1:0]       branch_mode,
    input  logic [WIDTH-1:0] branch_target,

    output logic [WIDTH-1:0] result,
    output logic             take_branch,
    output logic [WIDTH-1:0] pc,

    output logic             tick
);

    logic cpu_en;


    // --------------------------------------------------------
    // Tick generator
    // --------------------------------------------------------

    tick_generator #(
        .CYCLES(TICK_CYCLES)
    ) u_tick (
        .clk  (clk),
        .rst  (rst),
        .tick (tick)
    );


    // --------------------------------------------------------
    // CPU clock enable
    // --------------------------------------------------------

    // TODO:
    // CPU should update only when:
    //   run = 1
    //   AND
    //   tick = 1
    
    assign cpu_en = run & tick;


    // --------------------------------------------------------
    // Existing Mini CPU
    // --------------------------------------------------------

    mini_cpu #(
        .WIDTH(WIDTH)
    ) u_cpu (
        .clk           (clk),
        .rst           (rst),
        .en            (cpu_en),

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