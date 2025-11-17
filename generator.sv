// Generator

class add_gen #(parameter int N = 4);

  add_trans #(N) gen_trans;   
  add_trans #(N) data2send;
  mailbox gen2drv;
  int no_of_trans;

  function new(mailbox gen2drv, int no_of_trans);
    this.gen2drv     = gen2drv;
    this.no_of_trans = no_of_trans;
    this.gen_trans   = new();
  endfunction

  virtual task start();
    fork
      begin
        for (int i = 0; i < no_of_trans; i++) begin
          if (!gen_trans.randomize()) $fatal("Randomization failed");
          data2send = new gen_trans;         
          gen2drv.put(data2send);
        end
      end
    join_none
  endtask

endclass

