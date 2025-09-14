module halfadder(input a,b, output sum,carry);
  assign sum = a ^ b;
  assign carry = a & b;
endmodule

module fulladder(input a,b,cin ,output sum,carry);
  assign sum = a ^ b ^ cin;
  assign carry = (a & b) | (b & cin) | (a & cin);
endmodule

module array_multiplyer(input [3:0] a, b, output [7:0] z);
  wire [15:0] p;          // partial products
  wire [10:0] c;          // carries
  wire [5:0] s;           // sums
  genvar g, i;

  generate
    for (g = 0; g < 4; g = g + 1) begin: row
      for (i = 0; i < 4; i = i + 1) begin: col
        assign p[g * 4 + i] = a[g] & b[i];
      end
    end
  endgenerate

  assign z[0] = p[0];    // least significant bit

  // Row 0 adders
  halfadder h0(p[1], p[4], z[1], c[0]);
  halfadder h1(p[5], p[8], s[0], c[1]);
  halfadder h2(p[9], p[12], s[1], c[2]);

  // Row 1 adders
  fulladder f0(p[2], c[0], s[0], z[2], c[3]);
  fulladder f1(p[6], c[1], s[1], s[2], c[4]);
  fulladder f2(p[10], c[2], p[13], s[3], c[5]);

  // Row 2 adders
  fulladder f3(p[3], c[3], s[2], z[3], c[6]);
  fulladder f4(p[7], c[4], s[3], s[4], c[7]);
  fulladder f5(p[11], c[5], p[14], s[5], c[8]);

  // Row 3 adders
  halfadder h3(c[6], s[4], z[4], c[9]);
  fulladder f6(c[9], c[7], s[5], z[5], c[10]);
  fulladder f7(c[10], c[8], p[15], z[6], z[7]);

endmodule