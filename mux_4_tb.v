module mux_4_tb;
  reg x0 , x1, x2 , x3;
  reg[1:0]sel;
  wire y;

mux_4 m1(x0,x1,x2,x3,sel,y);
initial begin
   

{x3,x2,x1,x0}=4'hA;
	repeat(11)begin
    sel=$random;#10;
  $display("sel=%b, x0=%b, x1=%b, x2=%b, x3=%b, y=%b", sel, x0, x1, x2, x3, y);
   end 
end
endmodule

