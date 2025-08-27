
// Simple instruction memory (word-addressed, 32-bit words)
module InstrMem(
    input  [31:0] addr,
    output [31:0] instr
);
    reg [31:0] mem [0:255]; // 256 words = 1KB
    initial begin
        integer i;
        for (i=0; i<256; i=i+1) mem[i] = 32'b0;
        $readmemh("asm/program.hex", mem);
    end
    assign instr = mem[addr[9:2]]; // word aligned
endmodule
