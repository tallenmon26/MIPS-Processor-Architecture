`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/01/2024 10:42:12 AM
// Design Name: 
// Module Name: Real_Top_Level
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
//Percent contributed Tallen 33%, William 33%, Matthew 33%

module Real_Top_Level(Reset, Clk, out7, en_out);
    input Reset, Clk;  
    wire ClkOut;
    output wire [6:0] out7;
    output wire [7:0] en_out;
    wire [31:0] WriteData;
    wire [31:0] ProgramCounter;
    wire [31:0] v0;
    wire [31:0] v1;
    
    Extra_Top_Level TOP(ClkOut, Reset, WriteData, ProgramCounter, v0, v1);
    ClkDiv clk(Clk, 0, ClkOut);
    Two4DigitDisplay Two4(Clk, v1[15:0], v0[15:0], out7, en_out);
endmodule
