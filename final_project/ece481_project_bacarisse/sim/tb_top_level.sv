`timescale 1ns / 1ps

module tb_top_level();
    logic clk = 1'b0, test_rx, test_tx, rst = 1'b1, test_input_req, test_halted, test_sim_rx_done;
    logic [7:0] test_sim_tx_data = 8'h07;
    logic [7:0] test_sim_rx_data = 8'h00;
    int test_reqs = 0;
    
    logic add_rx, add_tx, add_input_req, add_halted, add_sim_rx_done;
    logic [7:0] add_sim_tx_data = 8'hF0;
    logic [7:0] add_sim_rx_data = 8'h00;
    
    int errors = 0;
    
    always #5 clk = ~clk;
    
    //initial reset and arbitrary later reset
    initial begin
        #20;
        rst = 1'b0;
        #500000;
        rst = 1'b1;
        #20;
        rst = 1'b0;
    end
    
    always_comb begin
        if(rst) test_reqs = 0;
        if(test_input_req) test_reqs ++;
        case(test_reqs)
            1: test_sim_tx_data = 8'h2A;
            2: test_sim_tx_data = 8'h2F;
        endcase
        if (test_halted && add_halted) begin
            if(errors == 0) begin
                $display("All tests passed with no errors");
                $finish();
            end else begin
                $fatal(1, "FAIL: Bac_Final_Top (%0d errors)",errors);
            end
        end
    end
    
    
    Bac_Final_Top #(.MEM_FILE("program_test.mem")) dut_test (.clk(clk), .rx(test_rx), .tx(test_tx), .rst(rst), .input_req(test_input_req), .halted(test_halted));
    
    uart_tx test_computer_sim_tx (.clk(clk),.rst(rst),.start(test_input_req), .tx(test_rx), .data(test_sim_tx_data));
    
    uart_rx test_computer_sim_rx (.clk(clk), .rst(rst), .start(1'b1), .rx(test_tx), .data(test_sim_rx_data), .done(test_sim_rx_done));
    
    Bac_Final_Top #(.MEM_FILE("program_sub.mem")) dut_add (.clk(clk), .rx(add_rx), .tx(add_tx), .rst(rst), .input_req(add_input_req), .halted(add_halted));
    
    uart_tx add_computer_sim_tx (.clk(clk),.rst(rst),.start(add_input_req), .tx(add_rx), .data(add_sim_tx_data));
    
    uart_rx add_computer_sim_rx (.clk(clk), .rst(rst), .start(1'b1), .rx(add_tx), .data(add_sim_rx_data), .done(add_sim_rx_done));


    task automatic check(input logic condition, input string msg);
        if (condition !== 1'b1) begin
            $error("%s", msg);
            errors++;
        end
    endtask

    //logic to determine if correct info is being transmitted
    int add_recieves = 0, test_recieves = 0;
    
    always_comb begin
        if (rst) begin
            add_recieves = 0;
            test_recieves = 0;
        end else begin
            if (add_sim_rx_done) add_recieves++;
            if (test_sim_rx_done) test_recieves++;
        end
        case(add_recieves)
            1: check(add_sim_rx_data == 8'h01, "add: LDI R0, 01");
            2: check(add_sim_rx_data == 8'h03, "add: LDI R1, 03");
            3: check(add_sim_rx_data == 8'hF0, "add: RX R2");
            4: check(add_sim_rx_data == 8'hF1, "add: ADD R2, R0");
            5: check(add_sim_rx_data == 8'hF2, "add: ADD R2, R0");
            6: check(add_sim_rx_data == 8'hF3, "add: ADD R2, R0");
            7: check(add_sim_rx_data == 8'hF4, "add: ADD R2, R0");
            8: check(add_sim_rx_data == 8'hF5, "add: ADD R2, R0");
            9: check(add_sim_rx_data == 8'hF6, "add: ADD R2, R0");
            10: check(add_sim_rx_data == 8'hF7, "add: ADD R2, R0");
            11: check(add_sim_rx_data == 8'hF8, "add: ADD R2, R0");
            12: check(add_sim_rx_data == 8'hF9, "add: ADD R2, R0");
            13: check(add_sim_rx_data == 8'hFA, "add: ADD R2, R0");
            14: check(add_sim_rx_data == 8'hFB, "add: ADD R2, R0");
            15: check(add_sim_rx_data == 8'hFC, "add: ADD R2, R0");
            16: check(add_sim_rx_data == 8'hFD, "add: ADD R2, R0");
            17: check(add_sim_rx_data == 8'hFE, "add: ADD R2, R0");
            18: check(add_sim_rx_data == 8'hFF, "add: ADD R2, R0");
            19: check(add_sim_rx_data == 8'h00, "add: ADD R2, R0");
            default: begin
            end
        endcase
        
        case(test_recieves)
            1: check(test_sim_rx_data == 8'h32, "test: LDI R0, 50");
            2: check(test_sim_rx_data == 8'h08, "test: LDI R1, 08");
            3: check(test_sim_rx_data == 8'h1B, "test: LDI R2, 27");
            4: check(test_sim_rx_data == 8'h0E, "test: LDI R3, 14");
            5: check(test_sim_rx_data == 8'h3A, "test: ADD R0, R1");
            6: check(test_sim_rx_data == 8'h0D, "test: SUB R2, R3");
            7: check(test_sim_rx_data == 8'h0A, "test: AND R3, R0");
            8: check(test_sim_rx_data == 8'h0D, "test: IOR R1, R2");
            9: check(test_sim_rx_data == 8'h37, "test: XOR R0, R1");
            10: check(test_sim_rx_data == 8'h37, "test: COPY R2, R0");
            11: check(test_sim_rx_data == 8'h00, "test: RSHIFT R1, R3");
            12: check(test_sim_rx_data == 8'h0A, "test: LSHIFT R3, R2");
            13: check(test_sim_rx_data == 8'h2A, "test: RX R0");
            14: check(test_sim_rx_data == 8'h00, "test: RSHIFT R1, R3");
            15: check(test_sim_rx_data == 8'h0A, "test: LSHIFT R3, R2");
            16: check(test_sim_rx_data == 8'h2F, "test: RX R0");
            default: begin
            end
        endcase
    end

endmodule
