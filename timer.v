//Timer: Mod-60 downcounter with synchronous load
module timer(
    input clk,
    input rst,
    input en,               //Enables or Disables clock
    input load,             //If load=1, load the counter with "load_value"
    input [5:0] load_value, //Value to load into counter register. Counter will then start counting from this value
    output [5:0] state     //6-bits to represent the highest number 59
);
    wire zero;
    wire [5:0] D;
    reg [5:0] next; 
   
    assign zero = ~state[0] & ~state[1] & ~state[2] & ~state[3] & ~state[4] & ~state[5];  
   
    //I extrapolated the down counter from Appendix 2
    assign D[0] = ~state[0];
    assign D[1] = state[1] ^ ~state[0];
    assign D[2] = state[2] ^ (~state[1] & ~state[0]);
    assign D[3] = state[3] ^ (~state[2] & ~state[1] & ~state[0]);
    assign D[4] = state[4] ^ (~state[3] & ~state[2] & ~state[1] & ~state[0]);
    assign D[5] = state[5] ^ (~state[4] & ~state[3] & ~state[2] & ~state[1] & ~state[0]);

    //I know there is a more concise way to write this but this is the clearest and easiest way in my opinion
    always@(*) begin
        if(load == 1'b1) begin //Set the timer value
            next = load_value;
        end
        else if (en == 1'b0) begin //Hold the state
            next = state;
        end
        else if (zero == 1'b1) begin //Stay at 0 (Don't wrap around)
            next = state;
        end
        else begin //Count down 1
            next = D;
        end
    end
    
    d_ff d1(.D(next[0]), .clk(clk), .reset(rst), .Q(state[0])); 
    d_ff d2(.D(next[1]), .clk(clk), .reset(rst), .Q(state[1]));
    d_ff d3(.D(next[2]), .clk(clk), .reset(rst), .Q(state[2]));
    d_ff d4(.D(next[3]), .clk(clk), .reset(rst), .Q(state[3]));
    d_ff d5(.D(next[4]), .clk(clk), .reset(rst), .Q(state[4]));
    d_ff d6(.D(next[5]), .clk(clk), .reset(rst), .Q(state[5]));

endmodule