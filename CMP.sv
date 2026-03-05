/*
    module: N bit Comparator with signed/unsigned

    Instantiation Template:

    // START: CMP
    CMP #(.N(32)) 
    comparator(
        .A(),
        .B(),
        .EQ(),
        .LT(),
        .LTU()
    );
    // END: CMP

    Author: Ryan Cramer
    Date: March 4th, 2026

    Description:
    
    CMP outputs eq, lt, and ltu
    EQ is asserted if A and B are equal
    LT is asserted if A is less than B (signed)
    LTU is asserted if A is less than B (unsigned)

    You may derive GT and GTU using 

    EQ & ~LT 
       or 
    EQ & ~LTU

*/ 

module CMP
#(
    parameter N = 32
)
(
    input [N-1:0] A,
    input [N-1:0] B,
    output EQ,
    output LT,
    output LTU
);

    assign EQ = (A == B);
    assign LT = ($signed(A) < $signed(B));
    assign LTU = ($unsigned(A) < $unsigned(B));

endmodule
