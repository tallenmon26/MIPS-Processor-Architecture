`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/16/2024 08:01:28 AM
// Design Name: 
// Module Name: Controller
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


module Controller(Instruction, RegWrite, RegDst, ALUSrc, MemWrite, MemRead, MemToReg, Branch, ALUOp, JalSignal, MemSize);
    
    input [31:0] Instruction; 
    
    output reg RegWrite;
    output reg RegDst;
    output reg ALUSrc;
    output reg MemWrite;
    output reg MemRead;
    output reg MemToReg;
    output reg [1:0] Branch;
    output reg [3:0] ALUOp;
    output reg JalSignal;
    output reg [1:0] MemSize;
    
    initial begin 
       RegWrite <= 0;
       RegDst <= 0;
       ALUSrc <= 0;
       Branch <= 0; 
       MemWrite<= 0; 
       MemRead<= 0; 
       MemToReg<= 0; 
       JalSignal<= 0;
       MemSize <= 0;
     end
    always @(Instruction) begin
    RegWrite <= 0;
    RegDst <= 0;
    ALUSrc <= 0;
    MemWrite <= 0;
    MemRead <= 0;
    MemToReg <= 0;
    Branch <= 0;
    JalSignal<= 0;
    MemSize <= 0;
    ALUOp <= 4'b0000;
    case (Instruction[31:26]) // Main opcode field
        6'b000000: begin // R-type instructions
        if (Instruction == 32'b0) begin
            // nop instruction nothing happens
        end else begin
            RegWrite <= 1;
            RegDst <= 1;
            ALUSrc <= 0;  
            MemWrite <= 0;
            MemRead <= 0;
            MemToReg <= 1;
            Branch <= 0;

            case (Instruction[5:0]) // Function code for specific R-type operations
                6'b100000: ALUOp <= 4'b0010; // add
                6'b100010: ALUOp <= 4'b0110; // sub
                6'b100100: ALUOp <= 4'b0000; // and
                6'b100101: ALUOp <= 4'b0001; // or
                6'b100110: ALUOp <= 4'b0011; // xor
                6'b100111: ALUOp <= 4'b1100; // nor
                6'b101010: ALUOp <= 4'b0111; // slt
                6'b000000: ALUOp <= 4'b0100; // sll 
                6'b000010: ALUOp <= 4'b0101; // srl
                6'b001000: begin // jr
                RegWrite <= 0;
                RegDst <= 0;
                ALUSrc <= 0;  
                MemWrite <= 0;
                MemRead <= 0;
                MemToReg <= 0;
                Branch <= 1;   // Indicates jump
                ALUOp <= 4'b0010;  // Using ADD operation to pass through register value
                end
                default: ALUOp <= 4'bxxxx; 
            endcase
        end
        end
            6'b000001: begin // beqz 
                RegWrite <= 0;
                ALUSrc <= 0; 
                MemWrite <= 0;
                MemRead <= 0;
                Branch <= 3;
                if (Instruction[20:16] == 6'b00001) begin // bgez
                    ALUOp <= 4'b1101;
                end
                else begin
                    ALUOp <= 4'b1010; // bltz
                end
            end
            6'b000010: begin //j
                RegWrite <= 0;
                Branch <= 2;
                ALUSrc <= 2;
                MemWrite <= 0;
                MemRead <= 0;
                ALUOp <= 4'b1110; 
            end
            6'b000011: begin // jal
                RegWrite <= 1;    
                RegDst <= 1;      
                ALUSrc <= 2;      
                MemWrite <= 0;
                MemRead <= 0;
                MemToReg <= 1;
                Branch <= 2;      
                ALUOp <= 4'b1110; 
                JalSignal <= 1;   
            end
            6'b000100: begin //beq
                RegWrite <= 0;
                ALUSrc <= 0; 
                MemWrite <= 0;
                MemRead <= 0;
                Branch <= 3;
                ALUOp <= 4'b0110; //sub
            end
            6'b000101: begin //bne
                RegWrite <= 0;
                ALUSrc <= 0; 
                MemWrite <= 0;
                MemRead <= 0;
                Branch <= 3;
                ALUOp <= 4'b1011; //equals
            end
            6'b000110: begin //blez
                RegWrite <= 0;
                ALUSrc <= 0; 
                MemWrite <= 0;
                MemRead <= 0;
                Branch <= 3;
                ALUOp <= 4'b1000; 
            end
            6'b000111: begin //bgtz
                RegWrite <= 0;
                ALUSrc <= 0; 
                MemWrite <= 0;
                MemRead <= 0;
                Branch <= 3;
                ALUOp <= 4'b1001; 
            end
            6'b001000: begin //addi
                RegWrite <= 1;
                RegDst <= 0;
                ALUSrc <= 1;
                MemWrite <= 0;
                MemRead <= 0;
                MemToReg <= 1;
                Branch <= 0;
                ALUOp <= 4'b0010;
            end
            6'b001010: begin //slti
                RegWrite <= 1;
                RegDst <= 0;
                ALUSrc <= 1;
                MemWrite <= 0;
                MemRead <= 0;
                MemToReg <= 1;
                Branch <= 0;
                ALUOp <= 4'b0111;
            end
            6'b001100: begin //andi
                RegWrite <= 1;
                RegDst <= 0;
                ALUSrc <= 1;
                MemWrite <= 0;
                MemRead <= 0;
                MemToReg <= 1;
                Branch <= 0;
                ALUOp <= 4'b0000;
            end
            6'b001101: begin //ori
                RegWrite <= 1;
                RegDst <= 0;
                ALUSrc <= 1;
                MemWrite <= 0;
                MemRead <= 0;
                MemToReg <= 1;
                Branch <= 0;
                ALUOp <= 4'b0001;
            end
            6'b001110: begin //xori
                RegWrite <= 1;
                RegDst <= 0;
                ALUSrc <= 1;
                MemWrite <= 0;
                MemRead <= 0;
                MemToReg <= 1;
                Branch <= 0;
                ALUOp <= 4'b0011;
            end
            6'b011100: begin // Mul
                RegWrite <= 1;
                RegDst <= 1;
                ALUSrc <= 0;
                MemWrite <= 0;
                MemRead <= 0;
                MemToReg <= 1;
                Branch <= 0;
                ALUOp <= 4'b1111;
            end
            6'b100000: begin // lb
                RegWrite <= 1;
                RegDst <= 0;
                ALUSrc <= 1;
                MemWrite <= 0;
                MemRead <= 1;
                MemToReg <= 0;
                Branch <= 0;
                MemSize <= 2;
                ALUOp <= 4'b0010;
            end
            6'b100001: begin // lh
                RegWrite <= 1;
                RegDst <= 0;
                ALUSrc <= 1;
                MemWrite <= 0;
                MemRead <= 1;
                MemToReg <= 0;
                Branch <= 0;
                MemSize <= 1;
                ALUOp <= 4'b0010;
            end
            6'b100011: begin // lw
                RegWrite <= 1;
                RegDst <= 0;
                ALUSrc <= 1;
                MemWrite <= 0;
                MemRead <= 1;
                MemToReg <= 0;
                Branch <= 0;
                MemSize <= 0;
                ALUOp <= 4'b0010;
            end
            6'b101000: begin // sb
                RegWrite <= 0;
                ALUSrc <= 1;
                MemWrite <= 1;
                MemRead <= 0;
                Branch <= 0;
                MemSize <= 2;
                ALUOp <= 4'b0010;
            end 
            6'b101001: begin // sh
                RegWrite <= 0;
                ALUSrc <= 1;
                MemWrite <= 1;
                MemRead <= 0;
                Branch <= 0;
                MemSize <= 1;
                ALUOp <= 4'b0010;
            end 
            6'b101011: begin // sw
                RegWrite <= 0;
                ALUSrc <= 1;
                MemWrite <= 1;
                MemToReg <= 0;
                MemRead <= 0;
                Branch <= 0;
                MemSize <= 0;
                ALUOp <= 4'b0010;
            end  
        endcase
    
    end

endmodule
