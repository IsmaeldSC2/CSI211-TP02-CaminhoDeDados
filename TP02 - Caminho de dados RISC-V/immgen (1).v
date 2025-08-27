
// Immediate generator for I, S, B types (LH/ANDI/SH/BNE)
module ImmGen(
    input  [31:0] instr,
    output reg [31:0] imm
);
    wire [6:0] opcode = instr[6:0];
    wire [31:0] Iimm = {{20{instr[31]}}, instr[31:20]};
    wire [31:0] Simm = {{20{instr[31]}}, instr[31:25], instr[11:7]};
    wire [31:0] Bimm = {{19{instr[31]}}, instr[31], instr[7], instr[30:25], instr[11:8], 1'b0};

    always @(*) begin
        case (opcode)
            7'b0010011, // ANDI
            7'b0000011: // LH
                imm = Iimm;
            7'b0100011: // SH
                imm = Simm;
            7'b1100011: // B-type (BNE)
                imm = Bimm;
            default:
                imm = 32'b0;
        endcase
    end
endmodule
