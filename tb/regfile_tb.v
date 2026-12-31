`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/28/2026 05:22:36 PM
// Design Name: 
// Module Name: regfile_tb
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


module regfile_tb;

logic [4:0] rs1;
logic [4:0] rs2;
logic [4:0] rd;
logic [31:0] wd;
logic we;
logic clk=0;
logic rst;
logic [31:0] rd1;
logic [31:0] rd2;
int errors =0;

regfile dut (.rs1(rs1), .rs2(rs2), .rd(rd), .wd(wd), .we(we), .clk(clk), .rst(rst), .rd1(rd1), .rd2(rd2));
  
always #5
    clk = ~clk;

task write_reg(input logic [4:0] r, input logic [31:0] val);
  rd = r; wd = val; we = 1;
  @(posedge clk); #1;
  we = 0;
endtask

task check(input logic [4:0] r, input logic [31:0] exp);
  rs1 = r; #1;
  if (rd1 !== exp) begin
    $display("FAIL: x%0d = %h (exp %h)", r, rd1, exp);
    errors++;
  end
endtask

initial begin
    we=0; rd=0; wd=0; rs1=0; rs2=0; 
    rst =1; @(posedge clk); #1; rst =0;
    //test 1
    for(int i=0; i<32; i++)
        check(i,0);
        
    //test 2 
    write_reg(5,32'hDEADBEEF);
    check(5,32'hDEADBEEF); 
    //test 3 
  rd = 6; wd = 32'h12345678; we = 0;
  @(posedge clk); #1;
    check(6,32'd0); 
    //test 4
    write_reg(0,32'd55);
    check(0,32'd0);
    //test 5
    write_reg(7,32'd66);
    check(5,32'hDEADBEEF);
    check(7,32'd66);
    //test 6
    rs1=5; rs2 = 7; #1;
    if(rd1 !== 32'hDEADBEEF || rd2 !== 32'd66)begin
        $display("Failed test 6: rd1=%h rd2=%h", rd1, rd2);
        errors++;
    end
    //test 7
    rst =1; @(posedge clk); #1; rst =0;
     for(int i=0; i<32; i++)
        check(i,0);
    if(errors==0)
        $display("All Tests Passed!");
     else
        $display("Tests Failed with errors=%d errors", errors);
     $finish; 
    end
endmodule
