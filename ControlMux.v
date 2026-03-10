`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/15/2024 11:32:14 PM
// Design Name: 
// Module Name: ControlMux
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


module ControlMux(RegWrite, RegDst, ALUSrc, MemWrite, MemRead, MemToReg, Branch, ALUOp, JalSignal, ControlMux, 
                    RegWrite_out, RegDst_out, ALUSrc_out, MemWrite_out, MemRead_out, MemToReg_out, Branch_out, ALUOp_out, JalSignal_out, MemSize, MemSize_out);
    input RegWrite;
    input RegDst;
    input ALUSrc;
    input MemWrite;
    input MemRead;
    input MemToReg;
    input [1:0] MemSize;
    input [1:0] Branch;
    input [3:0] ALUOp;
    input JalSignal;
    input ControlMux;
    
    output reg RegWrite_out;
    output reg RegDst_out;
    output reg ALUSrc_out;
    output reg MemWrite_out;
    output reg MemRead_out;
    output reg MemToReg_out;
    output reg [1:0] Branch_out;
    output reg [1:0] MemSize_out;
    output reg [3:0] ALUOp_out;
    output reg JalSignal_out;
    
    always @(*) begin
        if (ControlMux == 1) begin
            RegWrite_out <= 0;
            RegDst_out <= 0;
            ALUSrc_out <= 0;
            MemWrite_out <= 0;
            MemRead_out <= 0;
            MemToReg_out <= 0;
            Branch_out <= 0;
            ALUOp_out <= 0;
            JalSignal_out <= 0;
            MemSize_out <= 0;
            end
        else begin
             RegWrite_out <= RegWrite;
             RegDst_out <= RegDst;
             ALUSrc_out <= ALUSrc;
             MemWrite_out <= MemWrite;
             MemRead_out <= MemRead; 
             MemToReg_out <= MemToReg;
             Branch_out <= Branch;
             ALUOp_out <= ALUOp;
             JalSignal_out <= JalSignal;
             MemSize_out <= MemSize;
        end
     end
endmodule
