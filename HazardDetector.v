`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/15/2024 10:32:58 AM
// Design Name: 
// Module Name: HazardDetector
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


module HazardDetector(Rs_ID, Rt_ID, Rt_EX, MemRead_EX, ControlMux, IFID_Write, PCWrite, pcSrc_MEM, Flush, RegWrite_WB, WriteRegister_WB);
    input [4:0] Rs_ID, Rt_ID, Rt_EX, WriteRegister_WB;
    input MemRead_EX, RegWrite_WB;
    input [1:0] pcSrc_MEM;
    output reg ControlMux, IFID_Write, PCWrite, Flush;
    initial begin 
        ControlMux <= 0;
        Flush <= 0;
        IFID_Write <= 1;
        PCWrite <= 1;
    end 
    always @(*) begin
        if (MemRead_EX && (Rs_ID == Rt_EX || Rt_ID == Rt_EX)) begin
            ControlMux <= 1;
            IFID_Write <= 0;
            PCWrite <= 0;
            Flush <= 0; 
        end else if (pcSrc_MEM == 0 && RegWrite_WB && (WriteRegister_WB != 0) && (WriteRegister_WB == Rs_ID || WriteRegister_WB == Rt_ID)) begin
            ControlMux <= 1;
            IFID_Write <= 0;
            PCWrite <= 0;
            Flush <= 0;
        end else begin
            ControlMux <= 0;
            IFID_Write <= 1;
            PCWrite <= 1;
            Flush <= 0;
        end
        if (pcSrc_MEM != 0) begin
            Flush <= 1;
            IFID_Write <= 0;
            end
    end
endmodule
