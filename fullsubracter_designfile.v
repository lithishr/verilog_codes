module fullsubtractor(input a,b,bin,output d,B);
assign d =a^b^bin;
assign B =(~a&b)|(~(a^b)&bin);
endmodule
