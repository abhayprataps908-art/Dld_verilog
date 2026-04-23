module tb9();
reg clk,d;
wire q;
d_flipflop uut(d,clk,q);
initial
begin
clk=0;
forever #5 clk=~clk;
end
initial
begin
    $monitor("time=%0t | clk=%b d=%b q=%b",
            $time, clk, d, q);
    $dumpfile("d_flipflop.vcd");
    $dumpvars(0, tb9);
d=0;#10
d=1;#10
d=0;#10
d=1;#10
d=1;#10
d=0;#10
$finish;
end
endmodule