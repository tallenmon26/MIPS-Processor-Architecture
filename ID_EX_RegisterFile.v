`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/18/2024 03:59:53 PM
// Design Name: 
// Module Name: ID_EX_RegisterFile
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


module ID_EX_RegisterFile(Clk, Rst, RegWrite_in, RegWrite_out, RegDst_in, RegDst_out, ALUSrc_in, ALUSrc_out,
                          MemWrite_in, MemWrite_out, MemRead_in, MemRead_out, MemToReg_in, MemToReg_out, Branch_in, Branch_out, 
                          ALUOp_in, ALUOp_out, PCAddResult_in, PCAddResult_out, ReadData1_in, ReadData1_out, ReadData2_in, ReadData2_out,
                          SE_in, SE_out, rt_in, rt_out, rd_in, rd_out, Branch_Result, Branch_Result_out, jump_result, jump_result_out, jalSignal_in, jalSignal_out, Rs, Rs_out, Flush, MemSize, MemSize_out);
    input Clk, Rst;
    input RegWrite_in, RegDst_in, ALUSrc_in, MemWrite_in, MemRead_in, MemToReg_in, jalSignal_in, Flush;
    input [1:0] Branch_in, MemSize;
    input [3:0] ALUOp_in;
    input [31:0] PCAddResult_in, ReadData1_in, ReadData2_in, SE_in, Branch_Result, jump_result;
    input [4:0] rt_in, rd_in, Rs; 
    
    output reg RegWrite_out, RegDst_out, ALUSrc_out, MemWrite_out, MemRead_out, MemToReg_out, jalSignal_out; 
    output reg [1:0] Branch_out, MemSize_out;
    output reg [3:0] ALUOp_out;
    output reg [31:0] PCAddResult_out, ReadData1_out, ReadData2_out, SE_out, Branch_Result_out, jump_result_out;
    output reg [4:0] rt_out, rd_out, Rs_out;
    
    always@(posedge Clk) begin
            if (Rst || Flush) begin
                RegWrite_out <= 0;
                RegDst_out <= 0;
                ALUSrc_out <= 0;
                MemWrite_out <= 0;
                MemRead_out <= 0; 
                MemToReg_out <= 0;
                Branch_out <= 0;
                ALUOp_out <= 0;
                PCAddResult_out <= 0;
                ReadData1_out <= 0;
                ReadData2_out <= 0;
                SE_out <= 0;
                rt_out <= 0;
                rd_out <= 0;
                Branch_Result_out <= 0;
                jump_result_out <= 0;
                jalSignal_out <= 0;
                Rs_out <= 0;
                MemSize_out <= 0;
            end 
            else begin
                RegWrite_out <= RegWrite_in;
                RegDst_out <= RegDst_in;
                ALUSrc_out <= ALUSrc_in;
                MemWrite_out <= MemWrite_in;
                MemRead_out <= MemRead_in; 
                MemToReg_out <= MemToReg_in;
                Branch_out <= Branch_in;
                ALUOp_out <= ALUOp_in;
                PCAddResult_out <= PCAddResult_in;
                ReadData1_out <= ReadData1_in;
                ReadData2_out <= ReadData2_in;
                SE_out <= SE_in;
                rt_out <= rt_in;
                rd_out <= rd_in;
                Branch_Result_out <= Branch_Result;
                jump_result_out <= jump_result;
                jalSignal_out <= jalSignal_in;
                Rs_out <= Rs;
                MemSize_out <= MemSize;
            end
        end
    
endmodule
