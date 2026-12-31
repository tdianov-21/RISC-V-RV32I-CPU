`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/31/2026 02:42:21 PM
// Design Name: 
// Module Name: alu_control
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


module alu_control(
    input [1:0] ALUOp,
    input [2:0] funct3,
    input funct7_5,
    output logic [3:0] alu_ctrl
    );
    
    always_comb begin
    case(ALUOp)
        2'b00: alu_ctrl = 4'b0000;
        2'b01: alu_ctrl = 4'b1000;
        2'b10: alu_ctrl = {funct7_5, funct3};
        2'b11: alu_ctrl = (funct3 == 3'b101) ? {funct7_5, funct3} : {1'b0, funct3};
        default: alu_ctrl = 4'b0000;
    endcase
    end
endmodule
