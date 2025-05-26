module fetchToDecode(input clk,
                     input wire[31:0] InstrF,     output wire[31:0] InstrD,
                     input wire[31:0] PCF,        output wire[31:0] PCD,
                     input wire[31:0] PCPlus4F,   output wire[31:0] PCPlus4D,
                     input wire en,
                     input wire clr
);

    // NOP
    reg[127:0] q = 128'h13;

    assign {PCD, PCPlus4D, InstrD} = q;

    always @(posedge clk) begin
        if (clr)
            q <= 128'h13;
        else if (en)
            q <= {PCF, PCPlus4F, InstrF};
    end

endmodule
