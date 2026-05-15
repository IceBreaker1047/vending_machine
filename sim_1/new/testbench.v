`timescale 1ns / 1ps

module vending_machine_tb();

reg clk;
reg rst;
reg [1:0] in;
reg sel;

wire out;
wire [7:0] change;

vending_machine dut (
    .clk(clk),
    .rst(rst),
    .in(in),
    .sel(sel),
    .out(out),
    .change(change)
);

always #5 clk = ~clk;

initial
begin
    clk = 0;
    rst = 1;
    in  = 2'b00;
    sel = 0;

    #10 rst = 0;

    sel = 0;

    #10 in = 2'b01;
    #10 in = 2'b01;
    #10 in = 2'b00;

    #20;

    sel = 0;

    #10 in = 2'b10;
    #10 in = 2'b01;
    #10 in = 2'b00;

    #20;

    sel = 1;

    #10 in = 2'b10;
    #10 in = 2'b01;
    #10 in = 2'b00;

    #20;

    sel = 1;

    #10 in = 2'b10;
    #10 in = 2'b10;
    #10 in = 2'b00;

    #50;
    $finish;

end

endmodule