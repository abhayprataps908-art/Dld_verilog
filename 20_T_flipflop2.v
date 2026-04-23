module tb10();
reg clk,t,rst;
wire q;
t_ff uut(t,rst,clk,q);
initial
begin
clk=0;
forever #5 clk=~clk;
end
initial
begin
       $monitor("Time=%0t | rst=%b | t=%b | q=%b", $time, rst, t, q);
       $dumpfile("t_flipflop.vcd");
       $dumpvars(0, tb10);
rst =0;#7
rst=1;t=0; #10
t=1; #10
t=1; #10
rst=0;t=0; #10
rst=1;t=1; #10
t=0; #10
$finish;
end
endmodule