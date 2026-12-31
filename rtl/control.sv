`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/30/2026 07:51:34 PM
// Design Name: 
// Module Name: control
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


module control(
    input [6:0] opcode,
    output logic RegWrite,
    output logic ALUSrc,
    output logic MemWrite,
    output logic MemtoReg,
    output logic Branch,
    output logic [2:0] imm_src,
    output logic [1:0] ALUOp
    );
    
    always_comb begin 
    
    RegWrite = 0; ALUSrc=0; MemWrite=0; MemtoReg =0; Branch = 0; imm_src = 3'd0; ALUOp = 2'd0;
    
    case(opcode)
    //R-Type
    7'b0110011: begin 
    RegWrite = 1; ALUSrc=0; MemWrite=0; MemtoReg = 0; Branch = 0; imm_src = 3'b000; ALUOp = 2'b10;
    end
    //I-ALU
    7'b0010011: begin 
    RegWrite = 1; ALUSrc =1;  MemWrite=0; MemtoReg =0; Branch = 0; imm_src = 3'b000; ALUOp = 2'b11;
    end
    //load 
    7'b0000011: begin 
    RegWrite = 1; ALUSrc =1;  MemWrite=0; MemtoReg =1; Branch = 0; imm_src = 3'b000; ALUOp = 2'b00;
    end
    //store 
    7'b0100011: begin 
    RegWrite = 0; ALUSrc =1;  MemWrite=1; MemtoReg =0; Branch = 0; imm_src = 3'b001; ALUOp = 2'b00;
    end
    //branch
    7'b1100011: begin 
    RegWrite = 0; ALUSrc =0;  MemWrite=0; MemtoReg =0; Branch = 1; imm_src = 3'b010; ALUOp = 2'b01;
    end
    
    default: ; 
    
    endcase
    end
endmodule
