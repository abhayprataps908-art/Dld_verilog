module tb8();
reg clk,j,k;
wire q;
jk_flipflop uut(j,k,clk,q);
initial
begin
clk=0;
forever #5 clk=~clk;
end
initial
begin
    $monitor("time=%0t | clk=%b j=%b k=%b q=%b",
            $time, clk, j, k, q);
    $dumpfile("jk_flipflop.vcd");
    $dumpvars(0, tb8);
j=0; k=0; #10
j=0; k=1; #10
j=1; k=0; #10
j=1; k=1; #10
j=0; k=0; #10
$finish;
end
endmodule