module d_ff(
    input D, clk, reset,
    output reg Q,
    output NotQ
    );
    
    initial begin
        Q = 0;
    end
    
    always @(posedge clk or posedge reset) begin
        if(reset)
            Q = 1'b0;
        else
            Q <= D;
    end
    
    assign NotQ = ~Q;
    
endmodule
