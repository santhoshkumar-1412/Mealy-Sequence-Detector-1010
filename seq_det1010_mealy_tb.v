`timescale 1ns/1ps
module seq_det_1010_mealy_tb;
wire y;
reg clk,rst,x;
seq_det_1010_mealy dut (.y(y),.clk(clk),.rst(rst),.x(x));
always #5 clk = ~clk;
initial begin
clk = 0;
rst = 1;
x = 0;
#10 rst = 0;
#10 x = 1;
#10 x = 0;
#10 x = 1;
#10 x = 0;
#10 x = 1;
#10 x = 0;
#10 x = 0;
#10 x = 1;
#10 x = 0;
#10 x = 1;
#10 x = 0;
#20 $finish;
end
initial begin
    $monitor("Time=%0t | rst=%b | x=%b | state=%h | next_state=%h | y=%b",$time, rst, x, dut.state, dut.next_state, y);
    $dumpfile("seq_det_1010_mealy.vcd");
    $dumpvars(0,seq_det_1010_mealy_tb);
end
endmodule
