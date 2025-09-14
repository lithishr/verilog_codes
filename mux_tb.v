module mux_tb;
reg sel,x0,x1;
wire y;

mux m1(x0,x1,sel,y);
initial begin
$monitor("$time=0%t:x=%h,x1=%h,sel=%h,y",$time,x0,x1,sel,y);
 x0 = 0; x1 = 0; sel = 0; #10;
    x0 = 0; x1 = 1; sel = 0; #10;
    sel = 1; #10;
    x0 = 1; x1 = 0; sel = 0; #10;
    sel = 1; #10;
end
endmodule

