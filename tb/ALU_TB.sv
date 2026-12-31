`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/29/2026 03:40:14 PM
// Design Name: 
// Module Name: ALU_TB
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


module ALU_TB;
    logic [31:0] a;
    logic [31:0] b;
    logic [3:0] alu_ctrl;
    logic [31:0] result;
    logic zero;
    int errors = 0;
    
    ALU dut (.a(a), .b(b), .alu_ctrl(alu_ctrl), .result(result), .zero(zero));

    logic [31:0] a_vec    [14] = '{32'd5, 32'hFFFFFFFF, 32'd3, 32'd7, 32'hFFFFFFFF, 32'hFFFFFFFF, 32'h80000000, 32'h80000000 , 32'd1, 32'd1, 32'hF0F0F0F0, 32'hF0F0F0F0, 32'hF0F0F0F0, 32'hF0F0F0F0 };
    logic [31:0] b_vec    [14] = '{32'd3, 32'd1, 32'd5, 32'd7, 32'd1, 32'd1, 32'd4, 32'd4, 32'd31, 32'd32,32'hFF00FF00, 32'hFF00FF00, 32'hFF00FF00, 32'hFF00FF00};
    logic [3:0]  ctrl_vec [14] = '{4'b0000 , 4'b0000, 4'b1000, 4'b1000, 4'b0010, 4'b0011, 4'b0101, 4'b1101, 4'b0001, 4'b0001, 4'b0111, 4'b0110, 4'b0100, 4'b1111};
    logic [31:0] exp_vec  [14] = '{32'd8, 32'd0, 32'hFFFFFFFE, 32'd0, 1, 0, 32'h08000000, 32'hF8000000, 32'h80000000, 32'h00000001, 32'hF000F000, 32'hFFF0FFF0, 32'h0FF00FF0, 0};

initial begin
    for (int i = 0; i < 14; i++) begin       
        a = a_vec[i]; b = b_vec[i]; alu_ctrl = ctrl_vec[i];   
        #1;                                                 
        if (result !== exp_vec[i] || zero !== (exp_vec[i] == 32'd0)) begin  
            $display("Test %0d FAILED: result=%h (exp %h) zero=%b", i+1, result, exp_vec[i], zero);
            errors++;
        end
    end
    if(errors == 0)
       $display("All test passed!");
    else
        $display("Test Failed, error count: errors=%0d", errors);
    $finish;
    end
endmodule
