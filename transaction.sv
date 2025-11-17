// Transaction

class add_trans #(parameter int N = 4);

  rand logic           start;
  rand logic [N-1:0]   in_data_1;   // Operand A
  rand logic [N-1:0]   in_data_2;   // Operand B

  logic [N-1:0]        out_data;
  logic                done;
  
  constraint c_limit_range {
    in_data_1 inside {[0:7]};
    in_data_2 inside {[0:7]};
  }

endclass

