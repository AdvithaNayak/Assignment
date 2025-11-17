// Extended Transaction

class add_extnd_trans #(parameter int N = 4) extends add_trans #(N);
  constraint valid_start { start == 1; }
endclass

