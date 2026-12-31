`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/27/2026 06:45:23 PM
// Design Name: 
// Module Name: immgen_tb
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


module immgen_tb;

logic [31:0] instr;
logic [2:0] imm_src;
logic [31:0] imm_ext;

immgen dut (.instr(instr), .imm_src(imm_src), .imm_ext(imm_ext));

logic [31:0] instr_vec[4] = '{32'hFFC00293, 32'h0080A303, 32'h0070A423, 32'hFE208CE3};
logic [2:0] imm_src_vec[4] = '{3'b000, 3'b000, 3'b001, 3'b010};
logic [31:0] exp_vec[4] = '{32'hFFFFFFFC, 32'h00000008, 32'h00000008, 32'hFFFFFFF8};
int errors = 0; 
initial begin 
    for(int i=0; i<4; i++) begin
        instr = instr_vec[i];
        imm_src = imm_src_vec[i];
        #1;
        if(imm_ext !== exp_vec[i])begin
            $display("FAIL i=%0d: got %h, exp %h", i , imm_ext, exp_vec[i]);
            errors++;
        end
    end
    if(errors==0)
        $display("All tests passed!");
    else
        $display("Failed: %0d errors", errors);
    $finish;
end
endmodule
