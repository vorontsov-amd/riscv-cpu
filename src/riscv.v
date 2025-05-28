`include "stageRegisters/fetchToDecode.v"
`include "stageRegisters/decodeToExecute.v"
`include "stageRegisters/executeToMemory.v"
`include "stageRegisters/memoryToWriteback.v"

module riscv (input  wire clk,              
              input  wire[31:0] InstrF,
              output wire[31:0] PCF,
              input  wire[31:0] ReadDataM,
              output wire[31:0] ALUResultM,
              output wire[31:0] WriteDataM,
              output wire MemWriteM
);
    
    // CONTROLL UNIT
    wire[1:0] ResultSrcD;
    wire[2:0] ALUControlD;
    wire[1:0] ImmSrcD;
    wire RegWriteD;
    wire MemWriteD;
    wire JumpD;
    wire BranchD;
    wire ALUSrcD;
    wire PCTargetUseRegD;

    controllUnit controll(.op(InstrD[6:0]), .funct3(InstrD[14:12]), .funct7b5(InstrD[30]),
                          .ResultSrc(ResultSrcD),
                          .MemWrite(MemWriteD),
                          .ALUSrc(ALUSrcD),
                          .RegWrite(RegWriteD),
                          .Jump(JumpD),
                          .Branch(BranchD),
                          .ImmSrc(ImmSrcD),
                          .ALUControl(ALUControlD),
                          .PCTargetUseReg(PCTargetUseRegD)
    );

    wire PCSrcE = BranchE & ZeroE | JumpE;


    // FETCH
    wire[31:0] PCFIn;
    wire[31:0] PCPlus4F;
    wire[31:0] PCTargetE;
    wire[31:0] PCTargetRes;
    wire[31:0] ALUResultE;
    wire PCTargetUseRegE;
    wire StallF;

    mux2  pctarget(.s0(PCTargetE), .s1(ALUResultE), .s(PCTargetUseRegE), .sig(PCTargetRes));
    mux2  pcmux(.s0(PCPlus4F), .s1(PCTargetRes), .s(PCSrcE), .sig(PCFIn));
    pcreg pcreg(.clk(clk), .en(~StallF), .PCIn(PCFIn), .PCOut(PCF));
    adder pcadd4(.a(PCF), .b(32'd4), .res(PCPlus4F));

    wire[31:0] InstrD;
    wire[31:0] PCD;
    wire[31:0] PCPlus4D;
    wire StallD;
    wire FlushD;

    fetchToDecode rdec(.clk(clk),           .InstrD(InstrD),
                       .InstrF(InstrF),     .PCD(PCD),
                       .PCF(PCF),           .PCPlus4D(PCPlus4D),
                       .PCPlus4F(PCPlus4F),
                       .en(~StallD),
                       .clr(FlushD)
    );


    // DECODE
    wire[31:0] rd1D;
    wire[31:0] rd2D;
    wire[31:0] ResultW;
    wire[31:0] ImmExtD;
    wire[4:0]  RdW;
    wire       RegWriteW;
    
    regfile rf(.clk(clk),           .rd1(rd1D),
               .we(RegWriteW),      .rd2(rd2D),
               .a1(InstrD[19:15]),
               .a2(InstrD[24:20]),
               .a3(RdW),
               .wd3(ResultW));

    extend ext(.instr(InstrD[31:7]), .immsrc(ImmSrcD),
               .immext(ImmExtD));

    wire[1:0] ResultSrcE;
    wire[2:0] ALUControlE;
    wire RegWriteE;
    wire MemWriteE;
    wire JumpE;
    wire BranchE;
    wire ALUSrcE;

    wire[31:0] rd1E;
    wire[31:0] rd2E;
    wire[31:0] PCE;
    wire[31:0] ImmExtE; 
    wire[31:0] PCPlus4E;
    wire[4:0]  Rs1E;
    wire[4:0]  Rs2E;
    wire[4:0]  RdE;
    wire FlushE;

    decodeToExecute rexe(.clk(clk),                 .RegWriteE(RegWriteE),
                         .RegWriteD(RegWriteD),     .ResultSrcE(ResultSrcE),
                         .ResultSrcD(ResultSrcD),   .MemWriteE(MemWriteE),
                         .MemWriteD(MemWriteD),     .JumpE(JumpE),
                         .JumpD(JumpD),             .BranchE(BranchE),
                         .BranchD(BranchD),         .ALUControlE(ALUControlE),
                         .ALUControlD(ALUControlD), .ALUSrcE(ALUSrcE),
                         .ALUSrcD(ALUSrcD),         .rd1E(rd1E),
                         .rd1(rd1D),                .rd2E(rd2E),
                         .rd2(rd2D),                .PCE(PCE),
                         .PCD(PCD),                 .Rs1E(Rs1E),
                         .Rs1D(InstrD[19:15]),      .Rs2E(Rs2E),
                         .Rs2D(InstrD[24:20]),      .RdE(RdE),
                         .RdD(InstrD[11:7]),        .ImmExtE(ImmExtE),
                         .ImmExtD(ImmExtD),         .PCPlus4E(PCPlus4E),
                         .PCPlus4D(PCPlus4D),       .PCTargetUseRegE(PCTargetUseRegE),
                         .PCTargetUseRegD(PCTargetUseRegD),
                         .clr(FlushE)
    );


    // EXCECUTE
    wire[31:0] srcAE;
    wire[31:0] srcBE;
    wire[31:0] WriteDataE;
    wire[1:0] ForwardAE;
    wire[1:0] ForwardBE;
    wire ZeroE;

    mux3 fwdAmux(.s0(rd1E),       .s(ForwardAE),
                 .s1(ResultW),    .sig(srcAE),
                 .s2(ALUResultM));

    mux3 fwdBmux(.s0(rd2E),       .s(ForwardBE),
                 .s1(ResultW),    .sig(WriteDataE),
                 .s2(ALUResultM));

    mux2 srcbmux(.s0(WriteDataE), .s1(ImmExtE), .s(ALUSrcE), .sig(srcBE));
    
    alu alu(.a(srcAE), .b(srcBE), .ALUop(ALUControlE), .res(ALUResultE), .zero(ZeroE));
    adder pcaddbranch(.a(PCE), .b(ImmExtE), .res(PCTargetE));

    wire[31:0] PCPlus4M;
    wire[4:0] RdM;
    wire[1:0] ResultSrcM;
    wire RegWriteM;

    executeToMemory rmem(.clk(clk),               .RegWriteM(RegWriteM),
                         .RegWriteE(RegWriteE),   .ResultSrcM(ResultSrcM),
                         .ResultSrcE(ResultSrcE), .WriteDataM(WriteDataM),
                         .WriteDataE(WriteDataE), .MemWriteM(MemWriteM),
                         .MemWriteE(MemWriteE),   .ALUResultM(ALUResultM),
                         .ALUResultE(ALUResultE), .RdM(RdM),
                         .RdE(RdE),               .PCPlus4M(PCPlus4M),
                         .PCPlus4E(PCPlus4E)
    );


    // MEMORY
    wire[31:0] ALUResultW;
    wire[31:0] ReadDataW;
    wire[31:0] PCPlus4W;
    wire[1:0] ResultSrcW;

    memoryToWriteback rwb(.clk(clk),               .RegWriteW(RegWriteW),
                          .RegWriteM(RegWriteM),   .RdW(RdW),
                          .ResultSrcM(ResultSrcM), .ALUResultW(ALUResultW),
                          .ALUResultM(ALUResultM), .ReadDataW(ReadDataW),
                          .ReadDataM(ReadDataM),   .PCPlus4W(PCPlus4W),
                          .RdM(RdM),               .ResultSrcW(ResultSrcW),
                          .PCPlus4M(PCPlus4M)
    );


    // WRITE BACK
    mux3 muxsel(.s0(ALUResultW), .s(ResultSrcW),
                .s1(ReadDataW),  .sig(ResultW),
                .s2(PCPlus4W)
    );


    // HAZARD UNIT
    hazardUnit hazard(.Rs1E(Rs1E),                  .ForwardAE(ForwardAE),
                      .Rs2E(Rs2E),                  .ForwardBE(ForwardBE),
                      .RdE(RdE),                    .StallF(StallF),
                      .Rs1D(InstrD[19:15]),         .FlushE(FlushE),
                      .Rs2D(InstrD[24:20]),         .StallD(StallD),
                      .RegWriteW(RegWriteW),        .FlushD(FlushD),
                      .RegWriteM(RegWriteM),        
                      .ResultSrcE(ResultSrcE),
                      .RdM(RdM),
                      .RdW(RdW),
                      .PCSrcE(PCSrcE));

    // Cosimulation
    reg [31:0] num = 0;
    always @(posedge clk) begin
        num <= num + 1;
        $display("-----------------------");
        $display("NUM=%0d", num);
        $display("INST=0x%h", InstrF);
    end

endmodule