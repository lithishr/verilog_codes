module fullsubtractor_tb;
reg a,b,bin;
wire d,B;

fullsubtractor fs1 (a,b,bin,d,B);
initial begin
$monitor("$time,a=%b,b=%b,bin=%b,d=%b,B=%b",a,b,bin,d,B);
a=0;b=0;bin=0;#10;
a=0;b=0;bin=1;#10;
a=0;b=1;bin=0;#10;
a=0;b=1;bin=1;#10;
a=1;b=0;bin=0;#10;
a=1;b=0;bin=1;#10;
a=1;b=1;bin=0;#10;
a=1;b=1;bin=1;#10;

end
endmodule

