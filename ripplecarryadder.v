module fulladder(input a,b,cin,output sum,carry);
assign sum = a^b^cin;
assign carry= a&b|b&cin|a&cin;
endmodule

module ripple_carry_adder #(parameter size=4)(
input[size-1:0]a,b,
input cin,
output[size-1:0]sum,carry);

genvar g;

fulladder fa0(a[0],b[0],cin,sum[0],carry[0]);
generate
for(g = 1; g<size; g=g+1) begin
  fulladder fa(a[g], b[g], carry[g-1], sum[g], carry[g]);
    end
  endgenerate
endmodule

