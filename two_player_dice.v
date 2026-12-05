//dice generator
module two_player_dice(
    input clk,
    input roll1,
    input roll2,

    output reg p1_win,
    output reg p2_win,
    output reg draw
);
reg [2:0] dice = 1;
//storing player rolls
reg [2:0] p1_score;
reg [2:0] p2_score;
always @(posedge clk)
begin
    if(dice == 6)
        dice <= 1;
    else
        dice <= dice + 1;
end
//roll logic
always @(posedge roll1)
begin
    p1_score <= dice;
end

always @(posedge roll2)
begin
    p2_score <= dice;
end
//comparing scores
always @(*)
begin
    if(p1_score > p2_score)
    begin
        p1_win = 1;
        p2_win = 0;
        draw = 0;
    end

    else if(p2_score > p1_score)
    begin
        p1_win = 0;
        p2_win = 1;
        draw = 0;
    end

    else
    begin
        p1_win = 0;
        p2_win = 0;
        draw = 1;
    end
end
endmodule
