`timescale 1ns / 1ps

module MultData(
    input logic clk, store, en, rst,
    input logic [3:0] a, b,
    output logic [7:0] product,
    output logic count_b
    );
    
    logic [3:0] store_a, store_b, count;
    
    //Store values of a, b
    always @( store) begin
        if (store) begin
            store_a <= a;
            store_b <= b;
            count <= 0;
            product <= 0;
        end
    end
    
    always_ff @(posedge clk) begin
        count_b <= 1'b0;
        if (rst) begin
            store_a <= 0;
            store_b <= 0;
            count <= 0;
            product <= 0;
        end else if (en) begin
            if (store_b != 0) product <= product + store_a;
            count ++;
        end
        if (store_b == 0) count_b <=1'b1;
        else if (store_b-1 == count) count_b <= 1'b1;
    end
    
endmodule

