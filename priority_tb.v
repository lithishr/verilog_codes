module priority_tb;
reg[7:0]d;
wire[2:0]y;

parioriy p1(d,y);
initial begin
$monitor("d=%b:y=%b",d,y);
repeat(5)begin
d=$random;#10;
  end
end
endmodule
