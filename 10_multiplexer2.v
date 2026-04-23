module tb1( );
reg a,b,s; wire out;
x1_mux uut(a,b,s,out);
initial
begin
$monitor("a=%b b=%b s=%b out=%b", a,b,s,out);
$dumpfile("mux.vcd");
$dumpvars(0,tb1);
a=0;b=1; s=0; #10
a=0;b=1; s=1; #10
a=1;b=0; s=0; #10
a=1;b=0; s=1; #10
$finish;
end
endmodule