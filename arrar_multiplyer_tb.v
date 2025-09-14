module arrary_TB;
  reg [3:0] A, B;
  wire [7:0] P;

  // Correct module name to match the definition
  array_multiplyer am(A, B, P);

  initial begin
    $monitor("A = %b, B = %b --> P = %b, P(dec) = %0d", A, B, P, P);
    A = 1;  B = 0;  #10;
    A = 7;  B = 5;  #10;
    A = 8;  B = 9;  #10;
    A = 4'hf; B = 4'hf; #10;
    //$finish; // to stop simulation after tests
  end
endmodule

