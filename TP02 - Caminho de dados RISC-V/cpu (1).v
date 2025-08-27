
// Single-cycle CPU (subset)
module CPU(
    input clk,
    input reset
);
    reg [31:0] pc;
    wire [31:0] instr;
    wire [4:0] rs1 = instr[19:15];
    wire [4:0] rs2 = instr[24:20];
    wire [4:0] rd  = instr[11:7];
    wire [6:0] opcode = instr[6:0];
    wire [2:0] funct3 = instr[14:12];
    wire [6:0] funct7 = instr[31:25];

    wire [31:0] imm;
    ImmGen immgen(.instr(instr), .imm(imm));

    // Control
    wire RegWrite, MemRead, MemWrite, ALUSrc, Branch;
    wire [1:0] MemSize;
    wire [3:0] ALUCtrl;
    Control ctrl(.opcode(opcode), .funct3(funct3), .funct7(funct7),
                 .RegWrite(RegWrite), .MemRead(MemRead), .MemWrite(MemWrite),
                 .MemSize(MemSize), .ALUSrc(ALUSrc), .ALUCtrl(ALUCtrl), .Branch(Branch));

    // RegFile
    wire [31:0] rd1, rd2;
    wire [31:0] wbData;
    RegFile rf(.clk(clk), .we(RegWrite), .rs1(rs1), .rs2(rs2), .rd(rd), .wd(wbData), .rd1(rd1), .rd2(rd2));

    // ALU input B mux
    wire [31:0] aluB = ALUSrc ? imm : rd2;

    // For BNE, we need comparison rd1 != rd2
    wire notEqual = (rd1 ^ rd2) != 32'b0;

    // ALU
    wire [31:0] aluY;
    wire aluZero;
    ALU alu(.A(rd1), .B(aluB), .ALUCtrl(ALUCtrl), .Y(aluY), .Zero(aluZero));

    // Memories
    InstrMem imem(.addr(pc), .instr(instr));

    wire [31:0] dmem_rd;
    DataMem dmem(.clk(clk), .mem_read(MemRead), .mem_write(MemWrite), .mem_size(MemSize),
                 .addr(aluY), .wd(rd2), .rd(dmem_rd));

    // Write-back mux: if MemRead, use memory data, else ALU result
    assign wbData = MemRead ? dmem_rd : aluY;

    // Next PC
    wire [31:0] pc_plus4 = pc + 4;
    wire [31:0] pc_branch = pc + imm;
    wire take_branch = Branch && notEqual;
    wire [31:0] pc_next = take_branch ? pc_branch : pc_plus4;

    // PC register
    always @(posedge clk or posedge reset) begin
        if (reset) pc <= 0;
        else pc <= pc_next;
    end
endmodule
