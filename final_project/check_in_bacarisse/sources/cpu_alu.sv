// 8-bit, modulo-256 ALU with the Day 13 opcode meanings:
// 00 ADD, 01 SUB, 10 AND, 11 IOR.
// Logical ops intentionally reuse the Day 6 op_block (AND/OR).
module cpu_alu (
    input  logic [7:0] a,
    input  logic [7:0] b,
    input  logic [3:0] alu_op,
    output logic [7:0] result
);
    logic [7:0] logical_result;
    logic eq_unused, any_unused;

    op_block #(.WIDTH(8)) u_logic (
        .a(a), .b(b), .sel(alu_op[1:0]),
        .y(logical_result), .eq(eq_unused), .any(any_unused)
    );

    always_comb begin
        case (alu_op)
            4'b0000:   result = a + b;
            4'b0001:   result = a - b;
            4'b0010:   result = logical_result; // AND
            4'b0011:   result = logical_result; // IOR
            4'b0100:   result = logical_result; // XOR
            4'b0111:   result = a << b;//Left Shift
            4'b1000:   result = a >> b; //Right Shift
            default: result = 8'h00;
        endcase
    end
endmodule
