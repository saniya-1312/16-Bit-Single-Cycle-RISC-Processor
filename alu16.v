module alu16(
    input [15:0] A,
    input [15:0] B,
    input [3:0] opcode,
    output reg [15:0] Result,
    output reg Zero,
    output reg Carry,
    output reg Overflow);

reg [16:0] temp;

always @(*) begin

    Result = 16'b0;
    Carry = 0;
    Overflow = 0;

    case(opcode)

        // Addition
        4'b0000:
        begin
            temp = A + B;
            Result = temp[15:0];
            Carry = temp[16];

            Overflow = (A[15]==B[15]) &&
                       (Result[15]!=A[15]);
        end

        // Subtraction
        4'b0001:
        begin
            temp = A - B;
            Result = temp[15:0];
            Carry = temp[16];

            Overflow = (A[15]!=B[15]) &&
                       (Result[15]!=A[15]);
        end

        // AND
        4'b0010:
            Result = A & B;

        // OR
        4'b0011:
            Result = A | B;

        // XOR
        4'b0100:
            Result = A ^ B;

        // NOT
        4'b0101:
            Result = ~A;

        // Left Shift
        4'b0110:
            Result = A << 1;

        // Right Shift
        4'b0111:
            Result = A >> 1;

        // Equal
        4'b1000:
            Result = (A == B) ? 16'd1 : 16'd0;

        // Greater Than
        4'b1001:
            Result = (A > B) ? 16'd1 : 16'd0;

        // Less Than
        4'b1010:
            Result = (A < B) ? 16'd1 : 16'd0;

        default:
            Result = 16'd0;

    endcase

    if(Result == 16'd0)
        Zero = 1;
    else
        Zero = 0;

end

endmodule