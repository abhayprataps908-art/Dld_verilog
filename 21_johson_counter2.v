module tb8();
reg clk,rst;
wire[3:0]q;
johnson_counter uut(clk,rst,q);
initial
begin
clk=0;
forever #5 clk=~clk;
end
initial
begin
     $dumpfile("johnson_counter.vcd");
    $dumpvars(0, tb8);
    $monitor("Time=%0t | rst=%b | q(bin)=%b | q(dec)=%d", $time, rst, q, q);
rst=1; #5
rst=0;#5
rst=1; #90
$finish;
end
endmodule