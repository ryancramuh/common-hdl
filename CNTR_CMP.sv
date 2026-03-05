/*
    Module: N-bit Counter with Comparator reset

    Instantiation Template: 

    CNTR_CMP
    #(.N(4)) 
    counter_compare(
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
    it reaches a count of N
    If count = N-1,
    then ripple carry out (RCO) 
    will be high

    If "INCR" is asserted
    and the count is equal to N - 1:
    at the next rising edge of the clock,
    count will be assigned to zero

*/ 

`timescale 1ns/1ps 

module CNTR_CMP
#(
    parameter N = 32
)(
    input CLK,
    input RST,
    input INCR,
    output RCO,
    output logic [$clog2(N):0] CNT
);

    logic greater_than;

    assign greater_than = (CNT >= N-1);

    always_ff@(posedge CLK)
        if(RST || greater_than)
            CNT <= 0;
        else if(INCR)
            CNT <= CNT + 1;

    assign RCO = (CNT == N-1);

endmodule