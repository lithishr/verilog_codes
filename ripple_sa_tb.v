module ripple_sa_tb;

  reg [3:0] a, b;
  reg ctrl;
  wire [3:0] sum;
  wire carry;

  // Instantiate the DUT (Device Under Test)
  ripple_sa uut (
    .a(a),
    .b(b),
    .ctrl(ctrl),
    .sum(sum),
    .carry(carry)
  );

  initial begin
    // Monitor inputs and outputs
    $monitor("Time=%0t | ctrl=%b | a=%b | b=%b | sum=%b | carry=%b", $time, ctrl, a, b, sum, carry);

    // Test addition
    ctrl = 0;
    a = 4'b0001; b = 4'b0010; #10;
    a = 4'b1001; b = 4'b0110; #10;
    a = 4'b1111; b = 4'b0001; #10;
    a = 4'b0100; b = 4'b1010; #10;

    // Test subtraction
    ctrl = 1;
    a = 4'b0101; b = 4'b0011; #10;
    a = 4'b1100; b = 4'b0111; #10;
    a = 4'b1000; b = 4'b1000; #10;
    a = 4'b0011; b = 4'b0100; #10;

    $finish;
  end

endmodule

