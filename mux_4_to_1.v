module mux_4_to_1(w0,w1,w2,w3,f);
  input w0,w1,w2,w3;
  input [1:0]s;
  output reg f;
  always @(w0 or w1 or w2 or w3 or s)
    if(s==2'b00)
      f=w0;
    else if(s==2'b01)
      f=w1;
    else if(s==2'b10)
      f=w2;
    else
      f=w3;
endmodule
  
