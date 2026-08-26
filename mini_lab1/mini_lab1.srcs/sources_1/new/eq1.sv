`timescale 1ns / 1ps

module eq1(
    input i0, i1,
    output eq
    );
    
    assign eq = (i0 & i1) | (~i0 & ~i1);
endmodule