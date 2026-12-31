`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/29/2026 06:09:37 PM
// Design Name: 
// Module Name: imem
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


module imem(
    input [31:0] addr,
    output [31:0] instr
    );
    logic [31:0] mem[256];
    initial $readmemh("C:/Users/timur/RISC_V CPU 32I/imem/program.hex",mem);
    assign instr = mem[addr[9:2]];
endmodule
