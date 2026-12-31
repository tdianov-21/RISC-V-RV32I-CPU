`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/25/2026 02:00:30 PM
// Design Name: 
// Module Name: regfile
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


module regfile(
    input [4:0] rs1,
    input [4:0] rs2,
    input [4:0] rd,
    input [31:0] wd,
    input we,
    input clk,
    output [31:0] rd1,
    output [31:0] rd2,
    input rst
    );

    reg [31:0] regs [31:0];
    
    integer i;
    
    always @(posedge clk)begin
        if(rst) begin 
            for(i=0; i<32; i = i + 1)
            regs[i] <= 32'b0;
        end
        
        else if(we && (rd != 5'b0))
            regs[rd] <= wd;
    end
    
    assign rd1 = regs[rs1];
    assign rd2 = regs[rs2];

endmodule