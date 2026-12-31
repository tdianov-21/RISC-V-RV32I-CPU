`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/29/2026 06:25:28 PM
// Design Name: 
// Module Name: imem_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module imem_tb;

 logic [31:0] addr;
 logic [31:0] instr;
 int errors = 0;
 
 imem dut (.addr(addr), .instr(instr));
 logic [31:0] expected [4] = '{32'hFFC00293, 32'h0080A303, 32'h0070A423, 32'hFE208CE3};
 
 initial begin 
 for(int i = 0; i < 4; i++)begin 
     addr = (i*4);
     #1;
     if(instr !== expected[i])begin
        $display("Test i=%0d failed! Expected:expected=%0h , Actual instr=%0h", i, expected[i] ,instr);
        errors++;
        end
 end
  if(errors == 0)
    $display("All test passed!");
 else
    $display("Test failled, error count errors=%0d", errors);
 $finish;
 end
endmodule
