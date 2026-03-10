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

module Jump(Instruction, PCPlus4, Rs, JR, JumpTarget);
    input [31:0] Instruction;
    input [31:0] PCPlus4;
    input [31:0] Rs;
    input JR;
    output reg [31:0] JumpTarget;
    always @(Instruction) begin
        if (JR) 
            JumpTarget = Rs;  
        else 
            JumpTarget = {PCPlus4[31:28], Instruction[25:0], 2'b00};  
    end

endmodule
