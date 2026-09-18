module cpu_input_registers #(
    parameter int WIDTH = 4
)(
    input  logic             clk,
    input  logic             rst,
    input  logic             load,

    input  logic [WIDTH-1:0] a_in,
    input  logic [WIDTH-1:0] b_in,
    input  logic             op_sel_in,
    input  logic [1:0]       branch_mode_in,
    input  logic [WIDTH-1:0] branch_target_in,

    output logic [WIDTH-1:0] a_reg,
    output logic [WIDTH-1:0] b_reg,
    output logic             op_sel_reg,
    output logic [1:0]       branch_mode_reg,
    output logic [WIDTH-1:0] branch_target_reg
);

    always_ff @(posedge clk) begin
        if (rst) begin
            a_reg             <= '0;
            b_reg             <= '0;
            op_sel_reg        <= '0;
            branch_mode_reg   <= '0;
            branch_target_reg <= '0;
        end
        else if (load) begin
            a_reg <= a_in;
            b_reg <= b_in;
            op_sel_reg <= op_sel_in;
            branch_mode_reg <= branch_mode_in;
            branch_target_reg <= branch_target_in;
            // TODO: capture all five inputs for this CPU operation.
        end
    end

endmodule