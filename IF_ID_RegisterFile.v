`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/18/2024 03:59:53 PM
// Design Name: 
// Module Name: IF_ID_RegisterFile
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


module IF_ID_RegisterFile(Clk, Rst, PCAddResult_in, Instruction_in, Instruction_out, PCAddResult_out, IFIDWrite, Flush);
    input Clk, Rst, IFIDWrite, Flush;
        input [31:0] Instruction_in, PCAddResult_in;
        output reg [31:0] Instruction_out, PCAddResult_out;
        
        always@(posedge Clk) begin
            if (Rst || Flush) begin
                Instruction_out <= 0;
                PCAddResult_out <= 0;
            end 
            else begin
                if (IFIDWrite == 1) begin
                Instruction_out <= Instruction_in;
                PCAddResult_out <= PCAddResult_in;
                end 
            end
        end
endmodule
