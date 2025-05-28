module testbench();

    reg clk = 1'b0;

    main main(.clk(clk));

    always begin
        clk <= ~clk; #5;
    end


    initial begin
        $dumpvars;
        $display("Test started...");
        #20000
        $finish;
    end


endmodule