`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/31/2024 08:27:05 PM
// Design Name: 
// Module Name: Branch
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


module Branch(Instruction, PCPlus4,BranchTarget);
    input [31:0] Instruction;
    input [31:0] PCPlus4;
    output [31:0] BranchTarget;
    wire [31:0] SignExtImm;
    wire [31:0] ShiftedImm;
    
    assign SignExtImm = {{16{Instruction[15]}}, Instruction[15:0]};
    
    assign ShiftedImm = SignExtImm << 2;
    
    assign BranchTarget = PCPlus4 + ShiftedImm;

endmodule
