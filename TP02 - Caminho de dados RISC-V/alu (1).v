
module ALU(
    input  [31:0] A,
    input  [31:0] B,
    input  [3:0]  ALUCtrl,   // 0000:add, 0001:or, 0010:sll, 0011:and, 1111:passB
    output reg [31:0] Y,
    output Zero
);
    always @(*) begin
        case(ALUCtrl)
            4'b0000: Y = A + B;            // ADD / address calc
            4'b0001: Y = A | B;            // OR
            4'b0010: Y = A << B[4:0];      // SLL
            4'b0011: Y = A & B;            // AND
            4'b1111: Y = B;                // pass-through
            default: Y = 32'hDEAD_BEEF;
        endcase
    end
    assign Zero = (Y == 32'b0);
endmodule
