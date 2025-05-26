module controllUnit (input wire[6:0] op,     output wire[1:0] ResultSrc,
                     input wire[2:0] funct3, output wire MemWrite,
                     input wire funct7b5,    output wire ALUSrc,
                                             output wire RegWrite,
                                             output wire Jump,
                                             output wire Branch,
                                             output wire[1:0] ImmSrc,
                                             output wire[2:0] ALUControl,
                                             output wire PCTargetUseReg
);
    wire[1:0] ALUOp;

    mainDecoder md(.op(op),
                   .ResultSrc(ResultSrc),
                   .MemWrite(MemWrite),
                   .Branch(Branch),
                   .ALUSrc(ALUSrc),
                   .RegWrite(RegWrite),
                   .Jump(Jump),
                   .ImmSrc(ImmSrc),
                   .ALUOp(ALUOp),
                   .PCTargetUseReg(PCTargetUseReg)
    );

    aluDecoder ad(.opb5(op[5]), .funct3(funct3), .funct7b5(funct7b5), 
                  .ALUOp(ALUOp), .ALUControl(ALUControl));

endmodule

//--------------------------------------------------------------------------------------------

module mainDecoder (input wire[6:0] op, output wire[1:0] ResultSrc,
                                        output wire MemWrite,
                                        output wire Branch,
                                        output wire ALUSrc,
                                        output wire RegWrite,
                                        output wire Jump,
                                        output wire[1:0] ImmSrc,
                                        output wire[1:0] ALUOp,
                                        output wire PCTargetUseReg);

    reg[11:0] controls;
    assign {RegWrite, ImmSrc, ALUSrc, MemWrite, ResultSrc, Branch, ALUOp, Jump, PCTargetUseReg} = controls;

    always @(*) begin
        case(op)
            // RegWrite_ImmSrc_ALUSrc_MemWrite_ResultSrc_Branch_ALUOp_Jump_PCTargetUseReg
            7'b0000011: controls = 12'b1_00_1_0_01_0_00_0_0; // lw
            7'b0100011: controls = 12'b0_01_1_1_00_0_00_0_0; // sw
            7'b0110011: controls = 12'b1_xx_0_0_00_0_10_0_0; // R–type
            7'b1100011: controls = 12'b0_10_0_0_00_1_01_0_0; // beq | blt
            7'b0010011: controls = 12'b1_00_1_0_00_0_10_0_0; // I–type ALU
            7'b1101111: controls = 12'b1_11_0_0_10_0_00_1_0; // jal
            7'b1100111: controls = 12'b1_00_1_0_10_0_11_1_1; // jalr
            default:    controls = 12'bx_xx_x_x_xx_x_xx_x_x; // ???
        endcase
    end
endmodule

//--------------------------------------------------------------------------------------------

module aluDecoder(input wire opb5,         output reg[2:0] ALUControl,
                  input wire[2:0] funct3,
                  input wire funct7b5,
                  input wire[1:0] ALUOp
);
    wire RtypeSub;
    assign RtypeSub = funct7b5 & opb5;        // TRUE for R–type subtract

    always @(*) begin
        case(ALUOp)
            2'b00: ALUControl = 3'b000;       // addition on lw, sw
            2'b01: case(funct3)
                3'b000: ALUControl = 3'b001;  // subtraction on check a == b
                3'b100: ALUControl = 3'b101;  // check a < b for blt
            endcase
            2'b11: ALUControl = 3'b100;       // jalr operation
            2'b10: case(funct3)               // R–type or I–type ALU
                3'b000: if (RtypeSub)
                    ALUControl = 3'b001;      // sub
                else
                    ALUControl = 3'b000;      // add, addi
                3'b010:  ALUControl = 3'b101; // slt, slti
                3'b110:  ALUControl = 3'b011; // or, ori
                3'b111:  ALUControl = 3'b010; // and, andi
                default: ALUControl = 3'bxxx; // ???
            endcase
        endcase
    end
endmodule
