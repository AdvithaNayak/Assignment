// PARAMETERIZED SEQUENTIAL ADDER TOP

module adder_duv #(
  parameter int N = 4
)(
  add_if intf
);

  logic clrA, clrB, clrOut;
  logic loadA, loadB, loadOut;
  logic en_add;

  // Datapath
  datapath #(.N(N)) u_dp (
    .clock    (intf.clock),
    .in_data  (intf.in_data),
    .clrA     (clrA),
    .clrB     (clrB),
    .clrOut   (clrOut),
    .loadA    (loadA),
    .loadB    (loadB),
    .loadOut  (loadOut),
    .en_add   (en_add), 
    .out_data (intf.out_data)
  );

  // Controlpath
  controlpath u_cp (
    .clock   (intf.clock),
    .reset   (intf.reset),
    .start   (intf.start),
    .clrA    (clrA),
    .clrB    (clrB),
    .clrOut  (clrOut),
    .loadA   (loadA),
    .loadB   (loadB),
    .loadOut (loadOut),
    .en_add  (en_add),
    .done    (intf.done)
  );
endmodule

