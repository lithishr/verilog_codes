module fulladder (input a,b,cin,output sum,carry);
assign sum = a^b^cin;
assign carry = a&b|b&cin|a&cin;
endmodule
module bit_xor(input a,b,output y);
assign y=a^b;
endmodule

module ripple_sa(

input[3:0]a,
input[3:0]b,
input ctrl,
output[3:0]sum,
output carry);

wire[3:0]b_xored;
wire c0,c1,c2,c3;


bit_xor xor0(b[0],ctrl,b_xored[0]);
bit_xor xor1(b[1],ctrl,b_xored[1]);
bit_xor xor2(b[2],ctrl,b_xored[2]);
bit_xor xor3(b[3],ctrl,b_xored[3]);


fulladder fa0(a[0],b_xored[0],ctrl,sum[0],c0);
fulladder fa1(a[1],b_xored[1],c0,sum[1],c1);
fulladder fa2(a[2],b_xored[2],c1,sum[2],c2);
fulladder fa3(a[3],b_xored[3],c2,sum[3],c3);

assign carry=c3;
endmodule
