`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/30/2026 05:02:00 PM
// Design Name: 
// Module Name: dmem_tb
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


module dmem_tb;
    logic clk =0;
    logic we;
    logic [31:0] addr;
    logic [31:0] wd;
    logic [31:0] rd;
    int errors = 0;

  dmem dut (.clk(clk), .we(we), .addr(addr), .wd(wd), .rd(rd));
  
  always #5 clk = ~clk;

logic [31:0] addr_vec [5] = '{32'd4, 32'd4, 32'd0, 32'd16, 32'd0};
logic [31:0] wd_vec [5] = '{32'hDEADBEEF, 32'h12345678, 32'hAAAAAAAA, 32'hBBBBBBBB, 32'h0};
logic [31:0] exp [5] = '{32'hDEADBEEF, 32'hDEADBEEF, 32'hAAAAAAAA, 32'hBBBBBBBB, 32'hAAAAAAAA};
logic  we_vec [5] = '{1,0,1,1,0};

  initial begin
    for (int i = 0; i < 5; i++) begin
      addr = addr_vec[i];
      wd = wd_vec[i];
      we = we_vec[i];
      @(posedge clk) #1;                       
      if (rd !== exp[i]) begin
        $display("FAIL i=%0d: got %h exp %h", i, rd, exp[i]);
        errors++;
      end
    end
    if (dut.mem[1] !== 32'hDEADBEEF) begin
        $display("FAIL: indexing - mem[1]=%h", dut.mem[1]); errors++;
end
    if (errors == 0) $display("All tests passed!");
    else             $display("FAILED: %0d errors", errors);
    $finish;
  end
endmodule

