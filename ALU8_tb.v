module tb_ALU_8bit;

reg [7:0] A, B;
reg [2:0] ALU_Sel;
wire [7:0] ALU_Out;
wire CarryOut, Zero;

// Instantiate ALU
ALU_8bit uut (
    .A(A),
    .B(B),
    .ALU_Sel(ALU_Sel),
    .ALU_Out(ALU_Out),
    .CarryOut(CarryOut),
    .Zero(Zero)
);

initial begin
    // Monitor signals
    $monitor("Time=%0t | A=%b B=%b ALU_Sel=%b | ALU_Out=%b CarryOut=%b Zero=%b", 
             $time, A, B, ALU_Sel, ALU_Out, CarryOut, Zero);

    // Test vectors
    A = 8'b00001111; B = 8'b00000001; ALU_Sel = 3'b000; #10; // Add
    ALU_Sel = 3'b001; #10; // Subtract
    ALU_Sel = 3'b010; #10; // AND
    ALU_Sel = 3'b011; #10; // OR
    ALU_Sel = 3'b100; #10; // XOR
    ALU_Sel = 3'b101; #10; // NOT
    ALU_Sel = 3'b110; #10; // Pass B
    ALU_Sel = 3'b111; #10; // Pass A

    $stop;
end

endmodule
`timescale 1ns / 1ps

