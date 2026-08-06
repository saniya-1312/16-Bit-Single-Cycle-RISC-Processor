`timescale 1ns/1ps

module alu16_tb;

reg [15:0] A;
reg [15:0] B;
reg [3:0] opcode;

wire [15:0] Result;
wire Zero;
wire Carry;
wire Overflow;

alu16 uut(
    .A(A),
    .B(B),
    .opcode(opcode),
    .Result(Result),
    .Zero(Zero),
    .Carry(Carry),
    .Overflow(Overflow)
);

initial begin

    $dumpfile("alu16.vcd");
    $dumpvars(0,alu16_tb);

    $display("Time\tOpcode\tA\tB\tResult\tCarry\tOverflow\tZero");
    $monitor("%0t\t%b\t%d\t%d\t%d\t%b\t%b\t%b",
            $time,opcode,A,B,Result,Carry,Overflow,Zero);

    // ADD
    A = 16'd10;
    B = 16'd5;
    opcode = 4'b0000;
    #10;

    // SUB
    opcode = 4'b0001;
    #10;

    // AND
    opcode = 4'b0010;
    #10;

    // OR
    opcode = 4'b0011;
    #10;

    // XOR
    opcode = 4'b0100;
    #10;

    // NOT
    opcode = 4'b0101;
    #10;

    // LEFT SHIFT
    opcode = 4'b0110;
    #10;

    // RIGHT SHIFT
    opcode = 4'b0111;
    #10;

    // EQUAL
    A = 16'd10;
    B = 16'd10;
    opcode = 4'b1000;
    #10;

    // GREATER
    A = 16'd15;
    B = 16'd10;
    opcode = 4'b1001;
    #10;

    // LESS
    A = 16'd8;
    B = 16'd12;
    opcode = 4'b1010;
    #10;

    $finish;

end

endmodule