`include "interface.sv"
`include "transaction.sv"
`include "extended_transaction.sv"
`include "generator.sv"
`include "driver.sv"
`include "monitor.sv"
`include "scoreboard.sv"
`include "environment.sv"
`include "test.sv"
`include "datapath.sv"     
`include "controlpath.sv"   
`include "design.sv"

module adder_top_tb;

  localparam int N = 4; 

  // Clock and Reset signals
  bit clock = 0;
  bit reset = 1;
  always #5 clock = ~clock;

  // Instantiate the interface
  add_if #(.N(N)) intf (.clock(clock),.reset(reset)); 

  // Instantiate the Design Under Test (DUT)
  adder_duv #(.N(N)) dut (.intf(intf));

  // Instantiate the test case program which builds and runs the entire environment
  add_test_case #(.N(N)) test (
    .drv_if(intf),.mon_if(intf));

  initial begin
    
    repeat (2) @(posedge clock);
    reset = 1'b0;
  
  end

endmodule

