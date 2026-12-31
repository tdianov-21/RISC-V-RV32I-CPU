`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/28/2026 06:52:11 PM
// Design Name: 
// Module Name: pc_tb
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


module pc_tb;

logic clk = 0;
logic rst;
logic [31:0] pc_next;
logic [31:0] pc_current;
int errors = 0;

pc dut(.clk(clk), .rst(rst), .pc_next(pc_next), .pc_current(pc_current));

always #5 clk = ~clk;

initial begin

//test 1
rst=1;
@(posedge clk); #1;
if(pc_current !== 0)begin 
    $display("Test 1 Failed, expected 0 actual: pc_current=%0h" , pc_current);
    errors++;
end
rst = 0;
//test 2
pc_next = 32'd4;
@(posedge clk); #1;
if(pc_current !== 32'd4)begin 
    $display("Test 2 Failed, expected 4 actual: pc_current=%0d" , pc_current);
    errors++;
end
//test 3
pc_next = 32'd8;
@(posedge clk); #1;
if(pc_current !== 32'd8)begin 
    $display("Test 3 Failed, expected 8 actual: pc_current=%0d" , pc_current);
    errors++;
end
//test 4
pc_next = 32'h100;
@(posedge clk); #1;
if(pc_current !== 32'h100)begin 
    $display("Test 4 Failed, expected: pc_next=0%h actual: pc_current=%0h" ,pc_next, pc_current);
    errors++;
end
//test 5
pc_next = 32'hDEADBEEF;
#1;
if(pc_current !== 32'h100)begin 
    $display("Test 5 Failed, expected: pc_next=0%h actual: pc_current=%0h" ,pc_next, pc_current);
    errors++;
end
//test 6
rst=1;
@(posedge clk); #1;
if(pc_current !== 0)begin 
    $display("Test 6 Failed, expected 0 actual: pc_current=%0h" , pc_current);
    errors++;
end

//EXIT VALUES

if(errors == 0)
    $display("All Test Passed!");
else
    $display("Test Failed, error count: errors=0%d", errors);
    
    $finish;
end
endmodule
