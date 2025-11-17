// Interface (parameterized), with drv/mon clocking blocks

interface add_if #(
  parameter int N = 4
)(
  input bit clock,
  input bit reset 
);

  logic           start;
  logic [N-1:0]   in_data;
  logic [N-1:0]   out_data;
  logic           done;

  clocking drv_cb @(posedge clock);
    default input #1 output #1;
    input  done;
    output start;
    output in_data;
  endclocking

  clocking mon_cb @(posedge clock);
    default input #1 output #1;
    input  start;
    input  in_data;
    input  done;
    input  out_data;
  endclocking

endinterface

