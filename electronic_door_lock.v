module door_lock(
    input [3:0] pass,
    output reg unlock
);
always @(*)
begin
  if(pass == 4'b1010)// pass set to 1010
        unlock = 1;
  else
        unlock = 0;
end
endmodule
