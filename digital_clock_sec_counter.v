// counting 0-59s
module sec_counter(
    input clk,
  output reg [5:0] sec = 0 // 6 bits to be able to store 60 seconds
);
always @(posedge clk)
begin
    if(sec == 59)
        sec <= 0;
    else
        sec <= sec + 1;
end
endmodule
