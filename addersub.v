module addersub(x0,x1,x2,x3,y0,y1,y2,y3,s0,s1,s2,s3,addsub,Cout);
input addsub,x0,x1,x2,x3,y0,y1,y2,y3;
output Cout,s0,s1,s2,s3;
assign z0=(y0^addsub);
assign z1=(y1^addsub);
assign z2=(y2^addsub);
assign z3=(y3^addsub);
fulladd f0(x0,z0,addsub,s0,c1);
fulladd f1(c1,x1,z1,s1,c2);
fulladd f2(c2,x2,z2,s2,c3);
fulladd f3(c3,x3,z3,s3,Cout);
endmodule

module fulladd(x,y,z,s,Cout);
input x,y,z;
input s,Cout;
assign s=x^y^z;
assign Cout=(x&y)|(y&z)|(z&x);
endmodule
