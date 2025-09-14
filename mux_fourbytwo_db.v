module mux2(input x0,x1,sel,output y);
assign y=sel?x1:x0;
endmodule

module mux4(input x0,x1,x2,x3,sel0,sel1,output y);
wire y0,y1;

mux2 m1(x0,x1,sel1,y0);
mux2 m2(x2,x3,sel1,y1);
mux2 m3(y0,y1,sel0,y);
endmodule
