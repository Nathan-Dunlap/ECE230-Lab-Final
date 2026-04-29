//StopWatch: Modulo-60 Counter
module stopwatch(
    input clk,
    input rst,
    input en,
    output [5:0] state     //6-bits to represent the highest number 59
);
    wire [5:0] c;
    wire [5:0] sum;
    
    wire max;
    wire dReset;
    
    assign max = state[5] & state[3] & state[4] & state[2] & ~state[1] & ~state[0]; //111100 = 60
    assign dReset = max | rst; //If the state = 60 or reset is toggled set the stopwatch back to 0
    
    full_adder fa1(.A(state[0]), .B(1'b0), .Cin(en),   .Y(sum[0]), .Cout(c[0]));
    full_adder fa2(.A(state[1]), .B(1'b0), .Cin(c[0]), .Y(sum[1]), .Cout(c[1]));
    full_adder fa3(.A(state[2]), .B(1'b0), .Cin(c[1]), .Y(sum[2]), .Cout(c[2]));
    full_adder fa4(.A(state[3]), .B(1'b0), .Cin(c[2]), .Y(sum[3]), .Cout(c[3]));
    full_adder fa5(.A(state[4]), .B(1'b0), .Cin(c[3]), .Y(sum[4]), .Cout(c[4]));
    full_adder fa6(.A(state[5]), .B(1'b0), .Cin(c[4]), .Y(sum[5]), .Cout(c[5]));
    
    d_ff d1(.D(sum[0]), .clk(clk), .reset(dReset), .Q(state[0])); 
    d_ff d2(.D(sum[1]), .clk(clk), .reset(dReset), .Q(state[1]));
    d_ff d3(.D(sum[2]), .clk(clk), .reset(dReset), .Q(state[2]));
    d_ff d4(.D(sum[3]), .clk(clk), .reset(dReset), .Q(state[3]));
    d_ff d5(.D(sum[4]), .clk(clk), .reset(dReset), .Q(state[4]));
    d_ff d6(.D(sum[5]), .clk(clk), .reset(dReset), .Q(state[5]));
    
endmodule




