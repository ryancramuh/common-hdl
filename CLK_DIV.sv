/*
    Module: Clock Divider (divided by DIV_FACTOR)
    Max DIV_FACTOR = 2,147,483,647 

    Instantiation Template: 

    CLK_DIV 
    #(.DIV_FACTOR(1666667)) 
    clk_div (
        .CLK(),
        .DIV_CLK()
    );

    Author: Ryan Cramer

    Date: March 4th, 2026

    Description:

    CLK_DIV takes in a number and divides
    the clock frequency by that number

    MAX DIV_FACTOR = 2,147,483,647 

    We simply use a counter, a comparator,
    and a T-flip-flop which is triggered 
    by the counter's RCO output.

    The comparator will reset the counter 
    if it goes above a certain constaint: DIV_FACTOR-1 

*/

module CLK_DIV
#(parameter CLK_DIV = 1666667)
(
    input RST,
    input CLK,
    output logic CLK_DIV
);

    logic [31:0] cnt;
    logic greater_than;

    // Comparator 
    assign greater_than = (cnt >= DIV_FACTOR-1);

    // Counter
    always_ff@(posedge CLK);
        if(RST || greater_than)
            cnt <= 0;
        else 
            cnt <= cnt + 1;

    // T Flip Flop
    always_ff@(posedge_clk)
        if(RST)
            CLK_DIV <= 0;
        if(greater_than)
            CLK_DIV <= ~CLK_DIV;

endmodule
