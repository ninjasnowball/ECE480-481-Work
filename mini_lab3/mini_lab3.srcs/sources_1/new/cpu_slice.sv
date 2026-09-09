`timescale 1ns / 1ps

module cpu_slice(
    input logic [3:0] a, b,
    input logic [1:0] branch_mode,
    input logic op_sel,
    output logic [3:0] result,
    output logic take_branch
    );
    
    logic eq, any;
    CombOp u_op (
        .a(a),
        .b(b),
        .sel(op_sel),
        .y(result),
        .eq(eq),
        .any(any)
    );
    
    branch_decision u_branch(
        .mode(branch_mode),
        .eq(eq),
        .any(any),
        .take(take_branch)
    );

endmodule