module excode_tb();
reg a,b;
wire c;

excode uut (a,b,c);
initial begin
a=0;b=0;
#200
a=0;b=1;
#200
a=1;b=0;
#200
a=1;b=1;
#200
$finish();
end

endmodule
