module mux(input x0,x1,sel,output y);
assign y=sel?x0:x1;
endmodule
