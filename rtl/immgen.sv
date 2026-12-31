`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/25/2026 02:32:14 PM
// Design Name: 
// Module Name: immgen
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


module immgen(
    input [31:0] instr,
    input [2:0] imm_src,
    output reg [31:0] imm_ext
    );
    
  always @(*) begin
    case (imm_src)
      3'b000: imm_ext = {{20{instr[31]}}, (instr[31:20]) };
      3'b001: imm_ext = {{20{instr[31]}}, (instr[31:25]), instr[11:7]};
      3'b010: imm_ext = {{19{instr[31]}}, (instr[31]), instr[7], instr[30:25], instr[11:8], 1'b0};
      default: imm_ext = 32'b0;
    endcase
  end
endmodule 
