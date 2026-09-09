`timescale 1ns / 1ps


module tb_mux4();
    logic [3:0] d0, d1, d2, d3, yIF, yCASE;
    logic [1:0] sel;
    
    mux4_if dut_if (.d0(d0),.d1(d1),.d2(d2),.d3(d3),.sel(sel),.y(yIF));
    mux4_case dut_case (.d0(d0),.d1(d1),.d2(d2),.d3(d3),.sel(sel),.y(yCASE));
    
    initial begin
		for (int d0i = 0; d0i < 16; d0i++)begin
            for (int d1i = 0; d1i < 16; d1i++)begin
                for (int d2i = 0; d2i < 16; d2i++)begin
                    for (int d3i = 0; d3i < 16; d3i++)begin
                        for (int seli = 0; seli < 4; seli++)begin
                            d0 <= d0i;
                            d1 <= d1i;
                            d2 <= d2i;
                            d3 <= d3i;
                            sel <= seli;
                            #30;
                            case(sel)
		                      2'b00: if ((yIF !== yCASE) || (yIF !== d0) || (yCASE !==d0)) $error("Incorrect output for sel=%0d, yIF=%0d, yCASE=%0d, d0=%0d, d1=%0d, d2=%0d, d3=%0d", sel, yIF, yCASE,d0,d1,d2,d3);
		                      2'b01: if ((yIF !== yCASE) || (yIF !== d1) || (yCASE !==d1)) $error("Incorrect output for sel=%0d, yIF=%0d, yCASE=%0d, d0=%0d, d1=%0d, d2=%0d, d3=%0d", sel, yIF, yCASE,d0,d1,d2,d3);
		                      2'b10: if ((yIF !== yCASE) || (yIF !== d2) || (yCASE !==d2)) $error("Incorrect output for sel=%0d, yIF=%0d, yCASE=%0d, d0=%0d, d1=%0d, d2=%0d, d3=%0d", sel, yIF, yCASE,d0,d1,d2,d3);
		                      2'b11: if ((yIF !== yCASE) || (yIF !== d3) || (yCASE !==d3)) $error("Incorrect output for sel=%0d, yIF=%0d, yCASE=%0d, d0=%0d, d1=%0d, d2=%0d, d3=%0d", sel, yIF, yCASE,d0,d1,d2,d3);
		                    endcase 
                        end
                    end
                end
            end
		  end
		$display("All tests have finished");
		$finish;
	end
endmodule