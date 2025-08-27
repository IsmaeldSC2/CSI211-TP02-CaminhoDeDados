
// 32x32 register file with x0 hard-wired to zero
module RegFile(
    input clk,
    input we,
    input [4:0] rs1,
    input [4:0] rs2,
    input [4:0] rd,
    input [31:0] wd,
    output [31:0] rd1,
    output [31:0] rd2
);
    reg [31:0] regs [0:31];

    // Initialize from file if present
    initial begin
        integer i;
        for (i=0; i<32; i=i+1) regs[i] = 32'b0;
        $readmemh("data/reg_init.hex", regs);
        regs[0] = 32'b0; // enforce x0 = 0
    end

    assign rd1 = (rs1 == 0) ? 32'b0 : regs[rs1];
    assign rd2 = (rs2 == 0) ? 32'b0 : regs[rs2];

    always @(posedge clk) begin
        if (we && rd != 0) begin
            regs[rd] <= wd;
        end
    end

    // task to dump registers
    task dump;
        integer i;
        begin
            for (i=0; i<32; i=i+1) begin
                $display("x%0d = 0x%08x", i, regs[i]);
            end
        end
    endtask
endmodule
