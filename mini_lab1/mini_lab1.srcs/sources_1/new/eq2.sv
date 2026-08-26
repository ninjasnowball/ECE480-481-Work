
module eq2 (
    input logic [1:0] a, b,
    output logic aeqb
);
    logic e0, e1;
    // instance 0: compare LSBs
    eq1 u0 (.i0(a[0]), .i1(b[0]), .eq(e0));
    // instance 1: compare MSBs
    eq1 u1 (.i0(a[1]), .i1(b[1]), .eq(e1));
    assign aeqb = e0 & e1;
endmodule
