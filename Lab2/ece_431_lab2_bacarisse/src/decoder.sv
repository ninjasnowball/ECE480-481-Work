module decoder #(parameter N = 2)(
    input logic [N-1:0] a,
    output logic [2**N:0] y
);
    always_comb begin
        y = 'b0;
        y[a] = 1'b1;
    end
endmodule