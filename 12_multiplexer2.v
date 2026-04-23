module tb2(out);
reg [7:0] in;
reg [2:0] sel;
output out;
x8 dut (in,sel,out);
initial
begin
    $monitor("time=%0t | in=%b sel=%b out=%b", $time, in, sel, out);
    $dumpfile("mux8_tb.vcd");
    $dumpvars(0, tb2);
    
    in=8'b10101010;
    sel=3'b000; #10
    sel=3'b001; #10
    sel=3'b010; #10
    sel=3'b011; #10
    sel=3'b100; #10
    sel=3'b101; #10
    sel=3'b110; #10
    sel=3'b111; #10
    in=8'b11101000;
    sel=3'b000; #10
    sel=3'b010; #10
    sel=3'b001; #10
    sel=3'b011; #10
    sel=3'b100; #10
    sel=3'b101; #10
    sel=3'b110; #10
    sel=3'b111; #10

    $finish;


end
endmodule