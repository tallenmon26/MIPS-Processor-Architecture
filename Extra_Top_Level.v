//Percent contributed Tallen 33%, William 33%, Matthew 33%

module Extra_Top_Level(clk, rst, WriteData, ProgramCounter, v0, v1);
    //, instruction, ALUOp_EX, Rs, Rt, regRd
    input clk, rst;

    output wire [31:0] WriteData;
    output wire [31:0] ProgramCounter;
    output wire [31:0] v0, v1;
    wire [31:0] MuxResult;
    wire [31:0] instruction; 
    wire [31:0] instruction_out, pcresult_plus4_ID, pcresult_plus4_EX, pcresult_plus4_MEM, pcresult_plus4_out, pcresult_plus4_WB;   
    wire [31:0] B, signExtended_shift;  
    wire [3:0] ALUOp_ID; 
    wire [3:0] ALUOp_EX;
    wire regWrite_WB; 
    wire [4:0] Rs, Rt, regRd, regRs_EX;
    wire [15:0] immediate;
    wire jalSignal_ID, jalSignal_EX, jalSignal_MEM, jalSignal_WB;
    wire regWrite_ID, regDst_ID, aluSrc_ID,  memWrite_ID, memRead_ID, memToReg_ID;
    wire regWrite_EX, regDst_EX, aluSrc_EX, memWrite_EX, memRead_EX, memToReg_EX;
    wire regWrite_MEM, memToReg_MEM, memWrite_MEM, memRead_MEM; 
    wire [1:0] branch_MEM, branch_EX, branch_ID, pcSrc_MEM, MemSize, MemSize_ID, MemSize_EX, MemSize_MEM;  
    wire memToReg_WB, zero_EX, zero_MEM;
    wire [4:0] writeReg_EX, writeReg_MEM, writeReg_WB, destinationReg_EX, regRt_EX;
    wire [31:0] aluResult_EX, aluResult_MEM, aluResult_WB;
    wire [31:0] immediate_ID, immediate_EX, readData1_ID, readData2_ID, pc_plus4;
    wire [31:0] readData1_EX, readData2_EX,readData2_MEM, readMemData_MEM, readMemData_WB;   
    wire [31:0] jump_result, jump_result_EX, jump_result_MEM, Branch_result, Branch_result_EX, Branch_result_MEM;
    wire regWrite, regDst, aluSrc, memWrite, memRead, memToReg, jalSignal;
    wire [1:0] Branch; 
    wire [3:0] ALUOp;
    wire PCWrite, IFID_Write, ControlMux, Flush;
    wire [31:0] MuxA, MuxB;
    wire [1:0] ForwardA, ForwardB;
    // Instruction Fetch
    Mux3to1 muxIF(MuxResult, pc_plus4, aluResult_MEM, jump_result_MEM, Branch_result_MEM, pcSrc_MEM);
    PCAdder pcadder(ProgramCounter, pc_plus4);
    ProgramCounter PC(MuxResult, ProgramCounter, rst, clk, PCWrite);

    InstructionMemory instMemr(ProgramCounter, instruction);
    
    IF_ID_RegisterFile IfId(clk, rst, pc_plus4, instruction, instruction_out, pcresult_plus4_out, IFID_Write, Flush);
    
    
    assign Rs = instruction_out[25:21];
    assign Rt = instruction_out[20:16];
    assign regRd = instruction_out[15:11];
    assign immediate = instruction_out[15:0]; 
    
    // Instruction Decode 
    HazardDetector Hazard(Rs, Rt, regRt_EX, memRead_EX, ControlMux, IFID_Write, PCWrite, pcSrc_MEM, Flush, regWrite_WB, writeReg_WB);
    Controller control(instruction_out, regWrite, regDst, aluSrc, memWrite, memRead, memToReg, Branch, ALUOp, jalSignal, MemSize);
    ControlMux Stall(regWrite, regDst, aluSrc, memWrite, memRead, memToReg, Branch, ALUOp, jalSignal, ControlMux, 
                    regWrite_ID, regDst_ID, aluSrc_ID, memWrite_ID, memRead_ID, memToReg_ID, branch_ID, ALUOp_ID, jalSignal_ID, MemSize, MemSize_ID);
    Jump jumpTracker(instruction_out, pcresult_plus4_out, readData1_ID, instruction_out[31:26] == 6'b000000 && instruction_out[5:0] == 6'b001000, jump_result);
    Branch BranchTracker(instruction_out, pcresult_plus4_out, Branch_result);
    
    SignExtension signEx(immediate, immediate_ID);
    RegisterFile regFile(Rs, Rt, writeReg_WB, WriteData, regWrite_WB, clk, readData1_ID, readData2_ID, v0, v1); 
    
    ID_EX_RegisterFile IdEx(clk, rst, regWrite_ID, regWrite_EX, regDst_ID, regDst_EX, aluSrc_ID, aluSrc_EX, memWrite_ID, memWrite_EX, 
                    memRead_ID, memRead_EX, memToReg_ID, memToReg_EX, branch_ID, branch_EX, ALUOp_ID, ALUOp_EX, pcresult_plus4_out, pcresult_plus4_ID,
                     readData1_ID, readData1_EX, readData2_ID, readData2_EX, immediate_ID, immediate_EX, Rt, regRt_EX, regRd, destinationReg_EX, Branch_result, Branch_result_EX, jump_result, jump_result_EX, jalSignal_ID, jalSignal_EX,
                     Rs, regRs_EX, Flush, MemSize_ID, MemSize_EX);
                    
    // Execute              
    
    Mux5Bit2To1 destinationRegister(writeReg_EX, regRt_EX, jalSignal_EX ? 5'd31 : destinationReg_EX, regDst_EX);
    ALUMUX ForwardMuxA(MuxA, readData1_EX, aluResult_MEM, WriteData, ForwardA);
    ALUMUX ForwardMuxB(MuxB, readData2_EX, aluResult_MEM, WriteData, ForwardB);
    Mux32Bit2To1 aluInputB(B, MuxB, immediate_EX, aluSrc_EX); 
    ForwardingUnit Forwarding(regRt_EX, regRs_EX, writeReg_MEM, writeReg_WB, regWrite_MEM, regWrite_WB, ForwardA, ForwardB);
    ALU32Bit alu(ALUOp_EX, MuxA, B, immediate_EX[10:6], aluResult_EX, zero_EX); 
    ShiftLeft2 shifter(immediate_EX, signExtended_shift);
    Adder add(pcresult_plus4_ID, signExtended_shift, pcresult_plus4_EX, jalSignal_EX);
    
    EX_MEM_RegisterFile ExMem(clk, rst, regWrite_EX, regWrite_MEM, memWrite_EX, memWrite_MEM, memRead_EX, memRead_MEM, memToReg_EX, memToReg_MEM, branch_EX, branch_MEM, 
                     aluResult_EX, aluResult_MEM, zero_EX, zero_MEM, pcresult_plus4_EX, pcresult_plus4_MEM, MuxB, readData2_MEM, writeReg_EX, writeReg_MEM, Branch_result_EX, Branch_result_MEM, jump_result_EX, jump_result_MEM, jalSignal_EX, jalSignal_MEM, Flush, MemSize_EX, MemSize_MEM);
    
    // Memory 
    assign pcSrc_MEM = 
    (branch_MEM == 3) ? (zero_MEM ? 3 : 0) : // If branch_MEM is 3, pcSrc_MEM is 3 only if zero_MEM is 1, else 0
    (branch_MEM == 2) ? 2 :                  // If branch_MEM is 2, pcSrc_MEM is 2
    (branch_MEM == 1) ? 1 :                  // If branch_MEM is 1, pcSrc_MEM is 1
    0;                                       // If branch_MEM is 0, pcSrc_MEM is 0
    DataMemory datamem(aluResult_MEM, readData2_MEM, clk, memWrite_MEM, memRead_MEM, readMemData_MEM, MemSize_MEM);

    MEM_WB_RegisterFile MemWb(clk, rst, regWrite_MEM, regWrite_WB, memToReg_MEM, memToReg_WB, readMemData_MEM, readMemData_WB, aluResult_MEM, aluResult_WB, writeReg_MEM, 
                     writeReg_WB, jalSignal_MEM, jalSignal_WB, pcresult_plus4_MEM, pcresult_plus4_WB);
    
    // Write Back 
    Mux32Bit2To1 mux64(WriteData, readMemData_WB, jalSignal_WB ? pcresult_plus4_WB : aluResult_WB, memToReg_WB);
    
endmodule
