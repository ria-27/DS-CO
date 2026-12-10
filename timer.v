module reaction_timer(
    input clk,
    input reset,
    input stop,
    output reg [7:0] timer
);
  always @(posedge clk or posedge reset) begin
  if(reset)
        timer <= 0;
    else if(!stop)
        timer <= timer + 1;
end
endmodule
