`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/16/2024 04:05:00 PM
// Design Name: 
// Module Name: ALUMUX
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


module ALUMUX(out, A, B, C, sel);
output reg [31:0] out;
    
    input [31:0] A;
    input [31:0] B;
    input [31:0] C;
    input [1:0] sel;

    always @(*) begin
    
        if (sel == 0)
            out = A;
        else if (sel == 1)
            out = B;
        else 
            out = C;
    end

endmodule
