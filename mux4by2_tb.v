module tb_mux4;
reg x0,x1,x2,x3;
reg sel0,sel1;
wire y;

mux4 m1(x0,x1,x2,x3,sel0,sel1,y);
initial begin 
{x3,x2,x1,x0}=4'hA;

repeat(11)begin
{sel0,sel1}=$random;#20;
     $display("sel0=%b, sel1=%b -> x3 = %0b, x2 = %0b ,x1 = %0b, x0 = %0b -> y = %0b", sel0,sel1,x3,x2,x1,x0, y);
    end
  end 
endmodule

