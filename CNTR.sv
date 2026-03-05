/*
    Module: N-bit Counter

    Instantiation Template: 

    CNTR 
    #(.N(4)) 
    counter(
        .CLK(),
        .RST(),
        .INCR(),
        .CNT(),
        .RCO()
    );

    Author: Ryan Cramer
    Date: March 4th, 2026

    Description: 

    Module counts up until 
    it reaches a count of 2**N - 1
    If count = 2^N - 1,
    then ripple carry out (RCO) 
    will be high

    If "INCR" is asserted
    and the count is equal to 2^N - 1:
    at the next rising edge of the clock,
    count will be assigned to zero

*/ 

`timescale 1ns/1ps 

module CNTR
#(
    parameter N = 32
)(
    input CLK,
    input RST,
    input INCR,
    output RCO,
    output logic [N-1:0] CNT
);

    always_ff@(posedge CLK)
        if(RST)
            CNT <= 0;
        else if(INCR)
            CNT <= CNT + 1;

    assign RCO = (CNT == (2**N)-1);

endmodule
