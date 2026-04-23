module tb6( );
reg [7:0]in;
wire [2:0] out;
encoder dut(in,out);
initial
begin
    $monitor("time=%0t | in=%b out=%b", $time, in, out);
    $dumpfile("encoder.vcd");
    $dumpvars(0, tb6);
in=8'b00000001; #10
in=8'b00000010; #10
in=8'b00000100; #10
in=8'b00001000; #10
in=8'b00010000; #10
in=8'b00100000; #10
in=8'b01000000; #10
in=8'b10000000; #10
$finish;
end
endmodule