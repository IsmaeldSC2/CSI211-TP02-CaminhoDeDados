
`timescale 1ns/1ps
module tb;
    reg clk=0, reset=1;
    CPU dut(.clk(clk), .reset(reset));

    // Clock
    always #5 clk = ~clk; // 100 MHz

    initial begin
        $display("Starting simulation...");
        #20 reset = 0;
        // run for some cycles
        repeat (50) @(posedge clk);
        // dump registers
        $display("--- REGISTERS ---");
        dut.rf.dump();
        // dump first 32 bytes of DMEM
        $display("--- DMEM (first 32 bytes) ---");
        dut.dmem.dump32();
        $finish;
    end
endmodule
