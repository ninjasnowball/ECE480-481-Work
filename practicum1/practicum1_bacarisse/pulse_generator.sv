module pulse_generator (
    input logic clk,
    input logic rst,
    input logic start,
    input logic [3:0] num_pulses,
    input logic [7:0] period,
    output logic pulse,
    output logic busy,
    output logic done
);
logic pulse_done, store;

fsm controller(.clk(clk), .rst(rst),.start(start), .pulse_done(pulse_done), .store(store), .busy(busy), .done(done));

datapath generator(.clk(clk), .rst(rst), .store(store), .busy(busy), .num_pulses(num_pulses),.period(period), .pulse(pulse), .pulse_done(pulse_done));

endmodule