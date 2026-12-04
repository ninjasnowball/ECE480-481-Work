module cpu_decode (
    input  logic [15:0] instr,
    input  logic [5:0]  copy_data,
    
    output logic [3:0] opcode,
    output logic [2:0] rd,
    output logic [2:0] rs,
    output logic [5:0] imm6,
    output logic       is_rtype,
    output logic       is_ldi,
    output logic       is_uart,
    output logic       is_halt,
    output logic       is_jump,
    output logic       is_valid,
    output logic [3:0] alu_op
);

    assign opcode = instr[15:12];
    assign rd     = instr[11:9];
    assign rs     = instr[8:6];
    assign imm6   = opcode == 4'b0101  ?  copy_data : instr[5:0];

    always_comb begin
        is_rtype = 1'b0;
        is_ldi   = 1'b0;
        is_halt  = 1'b0;
        is_uart  = 1'b0;
        is_jump  = 1'b0;

        case (opcode)
            4'b0000, 4'b0001,4'b0010, 4'b0011, 4'b0100, 4'b0111, 4'b1000: is_rtype = 1'b1;
            4'b0101, 4'b0110: is_ldi = 1'b1;
            4'b1111: is_halt = 1'b1;
            4'b1011: is_uart = 1'b1;
            4'b1100: is_jump = 1'b1;
            default: ;
        endcase
    end

    assign is_valid = is_rtype | is_ldi | is_halt | is_uart | is_jump;

    assign alu_op = is_rtype ? opcode : 4'b0000;
endmodule
