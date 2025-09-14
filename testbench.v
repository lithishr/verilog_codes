module encoder_tb;
  reg [7:0] d;
  wire [2:0] y;

  // instantiate DUT (Device Under Test)
  binaryencoder b1(.d(d), .y(y));

  initial begin
    d = 8'h01; #10;
    d = 8'h02; #10;
    d = 8'h04; #10;
    d = 8'h08; #10;
    d = 8'h10; #10;
    d = 8'h20; #10;
    d = 8'h40; #10;
    d = 8'h80; #10;
    d = 8'h00; #10;   // invalid case
    d = 8'h03; #10;   // another invalid case
    $finish;
  end
endmodule



