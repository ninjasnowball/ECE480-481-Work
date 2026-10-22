// Day 13 mini-lab: instruction decoder
module cpu_decode (
    input  logic [7:0] instr,
    output logic [2:0] opcode,
    output logic [1:0] rd,
    output logic [1:0] rs,
    output logic [2:0] imm3,
    output logic       is_rtype,
    output logic       is_ldi,
    output logic       is_halt,
    output logic       is_valid,
    output logic [1:0] alu_op
);

    assign opcode = instr[7:5];
    assign rd     = instr[4:3];
    assign rs     = instr[2:1];
    assign imm3   = instr[2:0];

    always_comb begin
        is_rtype = 1'b0;
        is_ldi   = 1'b0;
        is_halt  = 1'b0;

        case (opcode)
            3'b000,3'b001,3'b010,3'b011: is_rtype = 1'b1;
            3'b110: is_ldi = 1'b1;
            3'b111: is_halt = 1'b1;
            default: ;
        endcase
    end

    assign is_valid = is_rtype | is_ldi | is_halt;

    assign alu_op = is_rtype ? opcode[1:0] : 2'b00;
endmodule