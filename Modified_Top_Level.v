//Percent contributed Tallen 33%, William 33%, Matthew 33%

module Modified_Top_Level(clk, rst, WriteData, ProgramCounter);
    //, instruction, ALUOp_EX, Rs, Rt, regRd
    input clk, rst;

    output wire [31:0] WriteData;
    output wire [31:0] ProgramCounter;
    
//    wire [31:0] MuxResult;
//    wire [31:0] instruction; 
//    wire [31:0] instruction_out, pcresult_plus4_ID, pcresult_plus4_EX, pcresult_plus4_MEM, pcresult_plus4_out, pcresult_plus4_WB;   
//    wire [31:0] A, B, signExtended_shift;  
//    wire [3:0] aluControl, ALUOp_ID; 
//    wire [3:0] ALUOp_EX;
//    wire regWrite_WB; 
//    wire [4:0] Rs_ID, Rt_ID, regRd;
//    wire [15:0] immediate;
//    wire jalSignal_ID, jalSignal_EX, jalSignal_MEM, jalSignal_WB;
//    wire pcSrc_ID, regWrite_ID, regDst_ID, aluSrc_ID,  memWrite_ID, memRead_ID, memToReg_ID;
//    wire pcSrc_EX, regWrite_EX, regDst_EX, aluSrc_EX, memWrite_EX, memRead_EX, memToReg_EX, zeroExt_EX;
//    wire regWrite_MEM, memToReg_MEM, memWrite_MEM, memRead_MEM; 
//    wire [1:0] branch_MEM, branch_EX, branch_ID, pcSrc_MEM;  
//    wire memToReg_WB, zero_EX, zero_MEM;
//    wire [4:0] writeReg_EX, writeReg_MEM, writeReg_WB, destinationReg_EX, regRt_EX;
//    wire [31:0] aluResult_EX, aluResult_MEM, aluResult_WB;
//    wire [31:0] immediate_ID, immediate_EX, readData1_ID, readData2_ID, pc_plus4, nextPc;
//    wire [31:0] readData1_EX, readData2_EX,readData2_MEM, readMemData_MEM, readMemData_WB;   
//    wire [31:0] jump_result, jump_result_EX, jump_result_MEM, Branch_result, Branch_result_EX, Branch_result_MEM;
    
    //Wire Declarations
    wire [31:0] Mux_Result, PC_Plus4, Branch_Result, Jump_Result, ProgramCounter;
    wire [31:0] PC_Plus4_out;
    
    //ReadData
    wire [31:0] ReadData1_ID, ReadData1_EX, ReadData2_ID, ReadData2_EX;
    
    //Instructions
    wire [31:0] Instruction, Instruction_out;
    wire [4:0] Rd_ID, Rs_ID, Rt_ID;
    wire [15:0] Imm;
    
    //Control Signal Declarations
    wire [1:0] PC_Src;

     
    // Instruction Fetch
    Mux4to1 mux1(Mux_Result, PC_Plus4, Branch_Result, ReadData1_ID, Jump_Result, PC_Src);
    //Mux3to1 muxIF(MuxResult, pc_plus4, pcresult_plus4_MEM, branch_EX == 2 ? readData1_EX : jump_result_MEM, Branch_result_MEM, pcSrc_MEM);
 
    ProgramCounter PC(Mux_Result, ProgramCounter, rst, clk);
    
    PCAdder pcadder(ProgramCounter, PC_Plus4);
    InstructionMemory instMemr(ProgramCounter, Instruction);
    
    IF_ID_RegisterFile IfId(clk, rst, PC_Plus4, Instruction, Instruction_out, PC_Plus4_out);
    
    // Instruction Decode
    assign Jump_Result = {PC_Plus4_out[31:28], Instruction_out[25:0], 2'b00};
    
    //Equals
    //Mux
    //Controller 
    //Data Hazard Unit
    //Sign Extend
    //Register
    //
    
    assign Rs_ID = Instruction_out[25:21];
    assign Rt_ID = Instruction_out[20:16];
    assign Rd_ID = Instruction_out[15:11];
    assign Imm = Instruction_out[15:0]; 
    
//    Controller control(instruction_out, regWrite_ID, regDst_ID, aluSrc_ID, memWrite_ID, memRead_ID, memToReg_ID, branch_ID, ALUOp_ID, jalSignal_ID);
//    Jump jumpTracker(instruction_out, pcresult_plus4_out, readData1_ID, instruction_out[31:26] == 6'b000000 && instruction_out[5:0] == 6'b001000, jump_result);
//    Branch BranchTracker(instruction_out, pcresult_plus4_out, Branch_result);
    
//    SignExtension signEx(immediate, immediate_ID);
//    RegisterFile regFile(Rs_ID, Rt_ID, writeReg_WB, WriteData, regWrite_WB, clk, readData1_ID, readData2_ID); 
    
//    ID_EX_RegisterFile IdEx(clk, rst, regWrite_ID, regWrite_EX, regDst_ID, regDst_EX, aluSrc_ID, aluSrc_EX, memWrite_ID, memWrite_EX, 
//                    memRead_ID, memRead_EX, memToReg_ID, memToReg_EX, branch_ID, branch_EX, ALUOp_ID, ALUOp_EX, pcresult_plus4_out, pcresult_plus4_ID,
//                     readData1_ID, readData1_EX, readData2_ID, readData2_EX, immediate_ID, immediate_EX, Rt_ID, regRt_EX, regRd, destinationReg_EX, Branch_result, Branch_result_EX, jump_result, jump_result_EX, jalSignal_ID, jalSignal_EX);
    
//    //TODO: Hazard Detection Unit
                    
//    // Execute              
    
//    Mux5Bit2To1 destinationRegister(writeReg_EX, regRt_EX, jalSignal_EX ? 5'd31 : destinationReg_EX, regDst_EX);
//    Mux32Bit2To1 aluInputB(B, readData2_EX, immediate_EX, aluSrc_EX); 
    
//    ALU32Bit alu(ALUOp_EX, readData1_EX, B, immediate_EX[10:6], aluResult_EX, zero_EX); 
//    ShiftLeft2 shifter(immediate_EX, signExtended_shift);
//    Adder add(pcresult_plus4_ID, signExtended_shift, pcresult_plus4_EX, jalSignal_EX);
    
//    ForwardingUnit(regWrite_MEM, regWrite_WB);
    
//    EX_MEM_RegisterFile ExMem(clk, rst, regWrite_EX, regWrite_MEM, memWrite_EX, memWrite_MEM, memRead_EX, memRead_MEM, memToReg_EX, memToReg_MEM, branch_EX, branch_MEM, 
//                     aluResult_EX, aluResult_MEM, zero_EX, zero_MEM, pcresult_plus4_EX, pcresult_plus4_MEM, readData2_EX, readData2_MEM, writeReg_EX, writeReg_MEM, Branch_result_EX, Branch_result_MEM, jump_result_EX, jump_result_MEM, jalSignal_EX, jalSignal_MEM);
    
//    assign pcSrc_MEM = (branch_MEM == 3 && zero_MEM == 0) ? 0 : {branch_MEM[1], branch_MEM[0] & zero_MEM};
//    // Memory 
    
//    DataMemory datamem(aluResult_MEM, readData2_MEM, clk, memWrite_MEM, memRead_MEM, readMemData_MEM);

//    MEM_WB_RegisterFile MemWb(clk, rst, regWrite_MEM, regWrite_WB, memToReg_MEM, memToReg_WB, readMemData_MEM, readMemData_WB, aluResult_MEM, aluResult_WB, writeReg_MEM, 
//                     writeReg_WB, jalSignal_MEM, jalSignal_WB, pcresult_plus4_MEM, pcresult_plus4_WB);
    
//    // Write Back 
//    Mux32Bit2To1 mux64(WriteData, readMemData_WB, jalSignal_WB ? pcresult_plus4_WB : aluResult_WB, memToReg_WB);
    
endmodule
