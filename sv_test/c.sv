module c(input clk, input rst, output reg q);
always @(posedge clk) q <= rst;
endmodule
