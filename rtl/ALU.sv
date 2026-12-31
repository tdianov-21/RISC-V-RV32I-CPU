`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/29/2026 03:28:39 PM
// Design Name: 
// Module Name: ALU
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


module ALU(
    input [31:0] a,
    input [31:0] b,
    input [3:0] alu_ctrl,
    output logic [31:0] result,
    output zero
    );
    
    always_comb begin 
        case(alu_ctrl)
        4'b0000: result = a + b;
        4'b1000: result = a - b;
        4'b0001: result = a<<b[4:0];
        4'b0010: result = $signed(a) < $signed(b) ? 1 : 0;
        4'b0011: result = a < b ? 1 : 0;
        4'b0100: result = a ^ b;
        4'b0101: result = a >> b[4:0];
        4'b1101: result = $signed(a) >>> b[4:0];
        4'b0110: result = a | b;
        4'b0111: result = a & b;
        default: result = '0;
        endcase
     end
     assign zero = (result == 0);
endmodule
