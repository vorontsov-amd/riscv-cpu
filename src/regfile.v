module regfile(input wire clk,       output wire[31:0] rd1,
               input wire[31:0] wd3, output wire[31:0] rd2,
               input wire we,        output wire[31:0] debug,
               input wire[4:0] a1,
               input wire[4:0] a2,
               input wire[4:0] a3);

    reg[31:0] REG[31:0];

    initial begin
        for (integer i = 0; i < 32; i = i + 1) begin
            REG[i] = 32'b0;
        end
        REG[2] = 32'd512;
    end

    assign rd1 = (we && a3 == a1) ? ((a3 == 0) ? 0 : wd3) : REG[a1];
    assign rd2 = (we && a3 == a2) ? ((a3 == 0) ? 0 : wd3) : REG[a2];

    always @(posedge clk) begin
        if (we && a3 != 0)
            REG[a3] <= wd3;
        $display("Print REG file");
        for (integer i = 0; i < 32; i = i + 1) begin
            $display("REG[%2d] = 0x%h", i, REG[i]);
        end
        $display("End");
    end
    
endmodule

//-------------------------------------------------------------------------

module pcreg (input wire clk,     output reg[31:0] PCOut = 0,
              input wire en,
              input wire[31:0] PCIn
);

    always @(posedge clk) begin
        if (en)
            PCOut <= PCIn;
    end

endmodule


