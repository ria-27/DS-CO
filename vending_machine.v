module vending_machine(
    input clk,
    input rst,
    input coin5,
    input coin10,
    output reg dispense
);
reg [4:0] amount;
always @(posedge clk or posedge rst) begin
    if(rst) begin
        amount <= 0;
        dispense <= 0;
    end
    else begin
        dispense <= 0;
        if(coin5)
            amount <= amount + 5;
        else if(coin10)
            amount <= amount + 10;
        if(amount >= 15) begin
            dispense <= 1;
            amount <= 0;
        end
    end
end
endmodule
