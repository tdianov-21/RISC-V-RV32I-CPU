`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/30/2026 08:22:34 PM
// Design Name: 
// Module Name: control_tb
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


module control_tb;
    logic [6:0] opcode;
    logic RegWrite;
    logic ALUSrc;
    logic MemWrite;
    logic MemtoReg;
    logic Branch;
    logic [2:0] imm_src;
    logic [1:0] ALUOp;
    int errors = 0;
    logic [9:0] out;
    control dut (.opcode(opcode), .RegWrite(RegWrite), .ALUSrc(ALUSrc), .MemWrite(MemWrite), .MemtoReg(MemtoReg), .Branch(Branch), .imm_src(imm_src), .ALUOp(ALUOp));
    assign out = {RegWrite, ALUSrc, MemWrite, MemtoReg, Branch, imm_src, ALUOp};
    logic [9:0] exp [7] = '{10'b1000000010, 10'b1100000011, 10'b1101000000, 10'b0110000100, 10'b0000101001, 10'b0000000000, 10'b0000000000}; //test 7 is for jal which is not supported yet but is expected. 
    logic [6:0] opcode_vec [7] = '{7'b0110011, 7'b0010011, 7'b0000011, 7'b0100011, 7'b1100011, 7'b0000000, 7'b1101111};
    initial begin
    for (int i = 0; i < 7; i++) begin
      opcode = opcode_vec[i];
      #1;   
                         
      if (out !== exp[i]) begin
        $display("FAIL i=%0d: got %b exp %b", i, out, exp[i]);
        errors++;
      end
    end
    if (errors == 0) $display("All tests passed!");
    else             $display("FAILED: %0d errors", errors);
    $finish;
  end
endmodule
