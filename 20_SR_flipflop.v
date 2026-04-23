module sr_flipflop(clk,s,r,q,qo);
input clk,s,r;
output q,qo;
assign q=~(~(s&clk)&qo);
assign qo=~(~(r&clk)&q);
endmodule
