`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/15/2024 07:59:54 AM
// Design Name: 
// Module Name: ForwardingUnit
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


module ForwardingUnit(
    Rt_EX,
    Rs_EX,
    Write_MEM,
    Write_WB,
    RegWrite_MEM,
    RegWrite_WB,
    ForwardA,
    ForwardB
);

    input [4:0] Rt_EX, Rs_EX, Write_MEM, Write_WB;
    input RegWrite_MEM, RegWrite_WB;
    output reg [1:0] ForwardA, ForwardB;
    
    always @(*) begin
        ForwardA <= 2'b00;
        ForwardB <= 2'b00;

    // Forwarding for Rs (ForwardA)
    if (RegWrite_MEM && (Write_MEM != 0) && (Write_MEM == Rs_EX)) begin
        ForwardA <= 2'b01; 
    end else if (RegWrite_WB && (Write_WB != 0) && (Write_WB == Rs_EX)) begin
        ForwardA <= 2'b10; 
    end

    // Forwarding for Rt (ForwardB)
    if (RegWrite_MEM && (Write_MEM != 0) && (Write_MEM == Rt_EX)) begin
       ForwardB <= 2'b01; 
    end else if (RegWrite_WB && (Write_WB != 0) && (Write_WB == Rt_EX)) begin
       ForwardB <= 2'b10; 
    end
    end
endmodule
