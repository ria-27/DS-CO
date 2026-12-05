//Displaying floor number on a seven-segment display.
module elevator(
    input [1:0] floor,
    output reg [6:0] seg
);
always @(*)
begin
    case(floor)
        2'd0: seg = 7'b1111110;
        2'd1: seg = 7'b0110000;
        2'd2: seg = 7'b1101101;
        2'd3: seg = 7'b1111001;
    endcase
end
endmodule
