module tb_counter;
  logic       clk = 0;
  logic       rst = 1;
  logic [3:0] count;

  counter dut (.*);

  always #5 clk = ~clk;

  initial begin
    $dumpfile("counter.vcd");
    $dumpvars(0, tb_counter);
    #22 rst = 0;
    #200 $finish;
  end
endmodule
