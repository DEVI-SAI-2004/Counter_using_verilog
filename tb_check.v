`timescale 1ns/1ps
module tb_check;
  reg clk = 0;
  reg rst = 1;
  wire [3:0] count;
  reg [3:0] expected;
  integer errors = 0;

  counter dut (clk, rst, count);
  always #5 clk = ~clk;

  // reference model: what the counter SHOULD do
  always @(posedge clk) begin
    if (rst) expected <= 4'd0;
    else     expected <= expected + 4'd1;
  end

  // checker: compare design output to the model
  always @(negedge clk) begin
    if (count !== expected) begin
      $display("FAIL t=%0t count=%d expected=%d", $time, count, expected);
      errors = errors + 1;
    end
  end

  initial begin
    #22 rst = 0;
    #300;
    if (errors == 0) $display("PASS: all checks matched");
    else $display("FAIL: %0d errors", errors);
    $finish;
  end
endmodule
