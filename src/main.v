module main (input wire clk);

    wire[31:0] PCF;
    wire[31:0] InstrF;

    wire[31:0] ReadDataM;
    wire[31:0] ALUResultM;
    wire[31:0] WriteDataM;
    wire MemWriteM;
    
    riscv riscv (.clk(clk), .PCF(PCF), .InstrF(InstrF), 
                 .ReadDataM(ReadDataM), .ALUResultM(ALUResultM), 
                 .WriteDataM(WriteDataM), .MemWriteM(MemWriteM));

    imem imem(.a(PCF), .rd(InstrF));

    dmem dmem(.clk(clk), .we(MemWriteM), .a(ALUResultM),
              .wd(WriteDataM), .rd(ReadDataM));

endmodule