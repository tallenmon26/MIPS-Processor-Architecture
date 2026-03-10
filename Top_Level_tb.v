`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/28/2024 12:42:16 PM
// Design Name: 
// Module Name: Top_Level_tb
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
//Percent contributed Tallen 33%, William 33%, Matthew %33. 

module Top_Level_tb();

    reg Clk, Rst;
    wire [31:0] WriteData, ProgramCounter, v0, v1; 
    //reg[31:0] Instruction;
    
    Extra_Top_Level TP(Clk, Rst, WriteData, ProgramCounter, v0, v1);
    
    initial begin
		Clk <= 1'b0;
		forever #10 Clk <= ~Clk;
	end
    
    initial begin
    
   // Instruction = 'h20090006;
    Rst = 1;
    
    #20
    Rst = 0;
    

    end

endmodule
