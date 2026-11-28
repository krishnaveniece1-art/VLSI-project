1. Design Code (alu_4bit.v)

module alu_4bit (
    input [3:0] A,
    input [3:0] B,
    input [2:0] sel,
    output reg [3:0] Y,
    output reg carry
);

always @(*) begin

    Y = 4'b0000;
    carry = 1'b0;

    case(sel)

        3'b000: {carry, Y} = A + B;

        3'b001: begin
            Y = A - B;
            carry = (A >= B);
        end

        3'b010: Y = A & B;

        3'b011: Y = A | B;

        3'b100: Y = A ^ B;

        3'b101: Y = ~A;

        3'b110: Y = ~(A & B);

        3'b111: Y = ~(A | B);

        default: begin
            Y = 4'b0000;
            carry = 1'b0;
        end

    endcase
end

endmodule
2. Testbench Code (alu_4bit_tb.v)

module alu_4bit_tb;

reg [3:0] A;
reg [3:0] B;
reg [2:0] sel;

wire [3:0] Y;
wire carry;

alu_4bit uut (
    .A(A),
    .B(B),
    .sel(sel),
    .Y(Y),
    .carry(carry)
);

initial begin
  $dumpfile("dump.vcd");
  $dumpvars(0,alu_4bit_tb);

    $monitor("Time=%0t A=%b B=%b sel=%b Y=%b carry=%b",
              $time, A, B, sel, Y, carry);

    A = 4'b0101;
    B = 4'b0011;

    sel = 3'b000; #10; 

    sel = 3'b001; #10;  

    sel = 3'b010; #10;  

    sel = 3'b011; #10;  

    sel = 3'b100; #10; 

    sel = 3'b101; #10;  

    sel = 3'b110; #10;  
    sel = 3'b111; #10;  
    $finish;

end

endmodule


