module tb7( );
reg clk,s,r;wire q,qo;
sr_flipflop uut(clk,s,r,q,qo);
initial
begin
clk=0;
forever #5 clk=~clk;
end
initial
begin
    $monitor("time=%0t | clk=%b s=%b r=%b q=%b qo=%b",
            $time, clk, s, r, q, qo);
    $dumpfile("sr_flipflop.vcd");
    $dumpvars(0, tb7);
 s=0; r=0; #10
 s=0; r=1; #10
 s=1; r=0; #10
 s=1; r=1; #10
 s=0; r=0; #10
 s=0; r=1; #10
 s=1; r=0; #10
$finish;
