module ALU_8bit (
    input  [7:0] A, B,           // 8-bit inputs
    input  [2:0] ALU_Sel,        // ALU operation select
    output reg [7:0] ALU_Out,    // 8-bit ALU output
    output reg CarryOut,          // Carry out for addition/subtraction
    output reg Zero               // Zero flag
);

always @(*) begin
    CarryOut = 0;  // default
    case (ALU_Sel)
        3'b000: {CarryOut, ALU_Out} = A + B;      // Addition
        3'b001: {CarryOut, ALU_Out} = A - B;      // Subtraction
        3'b010: ALU_Out = A & B;                  // AND
        3'b011: ALU_Out = A | B;                  // OR
        3'b100: ALU_Out = A ^ B;                  // XOR
        3'b101: ALU_Out = ~A;                     // NOT A
        3'b110: ALU_Out = B;                      // Pass B
        3'b111: ALU_Out = A;                      // Pass A
        default: ALU_Out = 8'b00000000;
    endcase
    Zero = (ALU_Out == 8'b00000000) ? 1'b1 : 1'b0;
end

endmodule
