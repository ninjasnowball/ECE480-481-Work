module eqN #(
    parameter int N = 8
)(
    input  logic [N-1:0] a,
    input  logic [N-1:0] b,
    output logic         eq
);

    logic [N-1:0] bit_eq;

    // TODO: instantiate N copies of eq1 using generate
    for (genvar i = 0; i < N; i++) begin : g_eq
        eq1 u_eq (.a(a[i]),.b(b[i]),.eq(bit_eq[i]));
    end
    // TODO: combine bit_eq into the final equality result
    assign eq = &bit_eq;
endmodule