module imem(input wire[31:0] a,
            output wire[31:0] rd);

    reg[31:0] RAM[63:0];

    initial
        $readmemh("riscvtest.txt", RAM);
    
    assign rd = RAM[a[31:2]]; // word aligned

endmodule

//-------------------------------------------------

module dmem(input clk, output wire[31:0] rd,
            input we,
            input wire[31:0] a,
            input wire[31:0] wd);

    reg[31:0] RAM[1024:0];
    assign rd = RAM[a[31:2]]; // word aligned

    always @(posedge clk) begin
        if (we)
            RAM[a[31:2]] <= wd;
    end

endmodule