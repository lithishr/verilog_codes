module mux_4(
input x0,x1,x2,x3,
input[1:0]sel,
output reg y);

always @(*)begin
case(sel)
2'h0: y=x0;
2'h1: y=x1;
2'h2: y=x2;
2'h3: y=x3;
	default:$dispaly("input is invalid");
endcase
end  
endmodule
