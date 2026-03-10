`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/18/2024 03:59:53 PM
// Design Name: 
// Module Name: MEM_WB_RegisterFile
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


module MEM_WB_RegisterFile(Clk, Rst, RegWrite_in, RegWrite_out, MemToReg_in, MemToReg_out, ReadData_in, ReadData_out, 
                           ALUResult_in, ALUResult_out, Mux5bit2by1_in, Mux5bit2by1_out, jalSignal_in, jalSignal_out, pcresult_plus4_in, pcresult_plus4_out);
    input Clk, Rst;
    input RegWrite_in, MemToReg_in, jalSignal_in;
    input [31:0] ALUResult_in, ReadData_in, pcresult_plus4_in;
    input [4:0] Mux5bit2by1_in;
    
    output reg RegWrite_out, MemToReg_out, jalSignal_out;
    output reg [31:0] ALUResult_out, ReadData_out, pcresult_plus4_out;
    output reg [4:0] Mux5bit2by1_out;
    
    always@(posedge Clk) begin
            if (Rst) begin
                RegWrite_out <= 0;
                MemToReg_out <= 0;
                ReadData_out <= 0;
                ALUResult_out <= 0;
                Mux5bit2by1_out <= 0;
                jalSignal_out <= 0;
                pcresult_plus4_out <= 0;
            end 
            else begin
                RegWrite_out <= RegWrite_in;
                MemToReg_out <= MemToReg_in;
                ReadData_out <= ReadData_in;
                ALUResult_out <= ALUResult_in;
                Mux5bit2by1_out <= Mux5bit2by1_in;
                jalSignal_out <= jalSignal_in;
                pcresult_plus4_out <= pcresult_plus4_in;
            end
        end
endmodule
