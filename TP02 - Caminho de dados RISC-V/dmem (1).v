
// Data memory (byte-addressable). Supports LH/SH and word read/write via aligned access.
module DataMem(
    input         clk,
    input         mem_read,
    input         mem_write,
    input  [1:0]  mem_size,   // 01=halfword, 10=word (unused for this subset except debug), 00=byte (unused)
    input  [31:0] addr,
    input  [31:0] wd,
    output reg [31:0] rd
);
    reg [7:0] mem [0:255]; // 256 bytes

    initial begin
        integer i;
        for (i=0; i<256; i=i+1) mem[i] = 8'b0;
        $readmemh("data/dmem_init.hex", mem);
    end

    // Read (combinational)
    always @(*) begin
        rd = 32'b0;
        if (mem_read) begin
            case (mem_size)
                2'b01: begin // halfword
                    // little-endian
                    rd = {{16{mem[addr+1][7]}}, mem[addr], mem[addr+1]}; // sign-extend from bit 15
                end
                2'b10: begin // word (not required, but helpful)
                    rd = {mem[addr+3], mem[addr+2], mem[addr+1], mem[addr]};
                end
                default: begin // byte
                    rd = {{24{mem[addr][7]}}, mem[addr]};
                end
            endcase
        end
    end

    // Write (synchronous)
    always @(posedge clk) begin
        if (mem_write) begin
            case (mem_size)
                2'b01: begin // halfword
                    mem[addr]   <= wd[7:0];
                    mem[addr+1] <= wd[15:8];
                end
                2'b10: begin // word
                    mem[addr]   <= wd[7:0];
                    mem[addr+1] <= wd[15:8];
                    mem[addr+2] <= wd[23:16];
                    mem[addr+3] <= wd[31:24];
                end
                default: begin // byte
                    mem[addr]   <= wd[7:0];
                end
            endcase
        end
    end

    // task to dump first 32 bytes
    task dump32;
        integer i;
        begin
            for (i=0; i<32; i=i+1) begin
                $display("DMEM[%0d] = 0x%02x", i, mem[i]);
            end
        end
    endtask
endmodule
