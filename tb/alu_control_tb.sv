`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/31/2026 03:11:00 PM
// Design Name: 
// Module Name: alu_control_tb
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


module alu_control_tb;
    logic [1:0] ALUOp;
    logic [2:0] funct3;
    logic funct7_5;
    logic [3:0] alu_ctrl;
    int errors = 0;
    
  alu_control dut(.ALUOp(ALUOp), .funct3(funct3), .funct7_5(funct7_5), .alu_ctrl(alu_ctrl));

  logic [1:0] ALUOp_vec [12] = '{2'b00, 2'b01, 2'b10, 2'b10, 2'b10, 2'b10, 2'b11, 2'b11, 2'b11, 2'b11, 2'b11, 2'b11}; 
  logic [2:0] funct3_vec [12] = '{3'b111, 3'b111, 3'b000, 3'b000, 3'b101, 3'b111, 3'b000, 3'b000, 3'b101, 3'b101, 3'b111, 3'b010}; 
  logic funct7_5_vec [12] = '{1,1,0,1,1,0,0,1,0,1,1,1}; 
  logic [3:0] alu_ctrl_vec [12] = '{4'b0000, 4'b1000, 4'b0000, 4'b1000, 4'b1101, 4'b0111, 4'b0000, 4'b0000, 4'b0101, 4'b1101, 4'b0111, 4'b0010}; 
  initial begin
    for (int i = 0; i < 12; i++) begin
      ALUOp = ALUOp_vec[i]; 
      funct3 = funct3_vec[i];
      funct7_5 = funct7_5_vec[i];
      #1;                       // or: @(posedge clk); #1;
      if (alu_ctrl !== alu_ctrl_vec[i]) begin
        $display("FAIL i=%0d: got %b exp %b", i, alu_ctrl, alu_ctrl_vec[i]);
        errors++;
      end
    end
    if (errors == 0) $display("All tests passed!");
    else             $display("FAILED: %0d errors", errors);
    $finish;
  end
endmodule
