`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/22/2024 02:30:07 PM
// Design Name: 
// Module Name: Adder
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

module Adder(PCAddResult, ShiftLeft2, AdderResult, JALSignal);
    input [31:0] PCAddResult, ShiftLeft2;
    input JALSignal;
    output reg [31:0] AdderResult;
    
    initial begin
        AdderResult <= 0;
    end    
    
    always @(*) begin
    if (JALSignal) 
        AdderResult <= PCAddResult;
    else
        AdderResult <= PCAddResult + ShiftLeft2;
    end     
endmodule
