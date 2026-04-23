module tb11( );
reg d,en;
wire q;
d_latch uut(d,en,q);
initial
begin
       $dumpfile("latch_sim.vcd");
       $dumpvars(0, tb11);
       $monitor("Time=%0t | en=%b | d=%b | q=%b", $time, en, d, q);
d=0; en=0; #5
d=1; en=1; #10
d=0; #5
d=1;#5
en=0; d=0;#5
d=1;#5
en=1; d=0; #5
d=1;#5
$finish;
end
endmodule
