// DATAPATH

module datapath #(
  parameter N = 4
)(
  input  logic           clock,
  input  logic [N-1:0]   in_data,
  input  logic           clrA, clrB, clrOut,
  input  logic           loadA, loadB, loadOut,
  input  logic           en_add,
  output logic [N-1:0]   out_data
);
  logic [N-1:0] A, B, sum;

  always_ff @(posedge clock) begin
    if(clrA)        A <= '0;
    else if(loadA)  A <= in_data;
  end

  always_ff @(posedge clock) begin
    if(clrB)        B <= '0;
    else if(loadB)  B <= in_data;
  end

  always_comb begin
    sum = A + B;
  end

  always_ff @(posedge clock) begin
    if(clrOut)         out_data <= '0;
    else if(loadOut)   out_data <= sum;
  end

endmodule

