
module Control(
    input  [6:0] opcode,
    input  [2:0] funct3,
    input  [6:0] funct7,
    output       RegWrite,
    output       MemRead,
    output       MemWrite,
    output [1:0] MemSize,   // 01=halfword
    output       ALUSrc,    // 1=imm, 0=rs2
    output [3:0] ALUCtrl,
    output       Branch
);
    reg regwrite, memread, memwrite, alusrc, branch;
    reg [1:0] memsize;
    reg [3:0] aluctrl;

    assign RegWrite = regwrite;
    assign MemRead  = memread;
    assign MemWrite = memwrite;
    assign MemSize  = memsize;
    assign ALUSrc   = alusrc;
    assign ALUCtrl  = aluctrl;
    assign Branch   = branch;

    always @(*) begin
        // defaults
        regwrite = 0; memread = 0; memwrite = 0; alusrc = 0; branch = 0;
        memsize = 2'b01; aluctrl = 4'b0000;

        case (opcode)
            7'b0110011: begin // R-type: add/or/sll
                regwrite = 1; alusrc = 0;
                case (funct3)
                    3'b000: aluctrl = 4'b0000; // ADD
                    3'b110: aluctrl = 4'b0001; // OR
                    3'b001: aluctrl = 4'b0010; // SLL
                    default: aluctrl = 4'b1111;
                endcase
            end
            7'b0010011: begin // I-type: ANDI
                regwrite = 1; alusrc = 1; aluctrl = 4'b0011; // AND
            end
            7'b0000011: begin // LOAD (LH)
                regwrite = 1; alusrc = 1; memread = 1; memsize = 2'b01; aluctrl = 4'b0000;
            end
            7'b0100011: begin // STORE (SH)
                regwrite = 0; alusrc = 1; memwrite = 1; memsize = 2'b01; aluctrl = 4'b0000;
            end
            7'b1100011: begin // BRANCH (BNE)
                regwrite = 0; alusrc = 0; branch = 1; aluctrl = 4'b0011; // use ALU AND on (rs1^rs2)? We'll compute compare externally.
            end
            default: begin end
        endcase
    end
endmodule
