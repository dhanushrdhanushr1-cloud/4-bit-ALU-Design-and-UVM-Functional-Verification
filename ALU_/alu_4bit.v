
`timescale 1ns / 1ps

module alu_4bit (
    input [3:0] A, B,
    input [3:0] sel,
    input cin,
    output reg [3:0] out,
    output reg cout,
    output reg zero
);

always @(*) begin

    // Default assignments prevent latch inference
    out = 4'b0000;
    cout = 1'b0;

    case (sel)

        4'b0000: out = A & B;          // AND
        4'b0001: out = A | B;          // OR
        4'b0010: out = A ^ B;          // XOR
        4'b0011: out = ~A;             // NOT A

        4'b0100: {cout, out} = A + B + cin; // ADD
        4'b0101: {cout, out} = A - B - cin; // SUB

        4'b0110: out = A << 1;         // Shift Left
        4'b0111: out = A >> 1;         // Shift Right

        4'b1000: out = A + 1'b1;       // INC A
        4'b1001: out = A - 1'b1;       // DEC A

        4'b1010: out = (A < B) ? 4'b0001 : 4'b0000; // SLT
        4'b1011: out = A & ~B;         // AND NOT B
        4'b1100: out = A | ~B;         // OR NOT B
        4'b1101: out = ~(A | B);       // NOR
        4'b1110: out = ~(A & B);       // NAND
        4'b1111: out = ~(A ^ B);       // XNOR

        default: out = 4'b0000;

    endcase

    // Zero flag
    zero = (out == 4'b0000);

end

endmodule

