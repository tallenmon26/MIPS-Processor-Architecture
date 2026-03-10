`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/18/2024 03:59:53 PM
// Design Name: 
// Module Name: EX_MEM_RegisterFile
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


module EX_MEM_RegisterFile(Clk, Rst, RegWrite_in, RegWrite_out, MemWrite_in, MemWrite_out, MemRead_in, MemRead_out,
                           MemToReg_in, MemToReg_out, Branch_in, Branch_out, ALUResult_in, ALUResult_out, Zero_in, Zero_out,
                           AdderResult_in, AdderResult_out, ReadData2_in, ReadData2_out, Mux5bit2by1_in, Mux5bit2by1_out, Branch_Result, Branch_Result_out, jump_result, jump_result_out, jalSignal_in, jalSignal_out, Flush, MemSize, MemSize_out);
    input Clk, Rst;
    input RegWrite_in, MemWrite_in, MemRead_in, MemToReg_in, Zero_in, jalSignal_in, Flush;
    input [1:0] Branch_in, MemSize;
    input [31:0] ALUResult_in, AdderResult_in, ReadData2_in, Branch_Result, jump_result;
    input [4:0] Mux5bit2by1_in;
    
    output reg RegWrite_out, MemWrite_out, MemRead_out, MemToReg_out, Zero_out, jalSignal_out;
    output reg [1:0] Branch_out, MemSize_out;
    output reg [31:0] ALUResult_out, AdderResult_out, ReadData2_out, Branch_Result_out, jump_result_out;
    output reg [4:0] Mux5bit2by1_out;
    
    always@(posedge Clk) begin
            if (Rst || Flush) begin
                RegWrite_out <= 0;
                MemWrite_out <= 0;
                MemRead_out <= 0; 
                MemToReg_out <= 0;
                Branch_out <= 0;
                Zero_out <= 0;
                AdderResult_out <= 0;
                ALUResult_out <= 0;
                Mux5bit2by1_out <= 0;
                ReadData2_out <= 0;
                Branch_Result_out <= 0;
                jump_result_out <= 0;
                jalSignal_out <= 0;
                MemSize_out <= 0;
            end 
            else begin
                RegWrite_out <= RegWrite_in;
                MemWrite_out <= MemWrite_in;
                MemRead_out <= MemRead_in; 
                MemToReg_out <= MemToReg_in;
                Branch_out <= Branch_in;
                Zero_out <= Zero_in;
                AdderResult_out <= AdderResult_in;
                ALUResult_out <= ALUResult_in;
                Mux5bit2by1_out <= Mux5bit2by1_in;
                ReadData2_out <= ReadData2_in;
                Branch_Result_out <= Branch_Result;
                jump_result_out <= jump_result;
                jalSignal_out <= jalSignal_in;
                MemSize_out <= MemSize;
            end
        end
    
endmodule
