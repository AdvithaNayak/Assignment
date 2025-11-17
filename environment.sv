// Environment

class add_env #(parameter int N = 4);
  virtual add_if #(N) drv_if;
  virtual add_if #(N) mon_if;

  mailbox gen2drv = new();
  mailbox mon2scb = new();

  add_gen #(N) gen;
  add_drv #(N) drv;
  add_mon #(N) mon;
  add_scb #(N) scb;

  int no_of_trans;

  function new(virtual add_if #(N) drv_if,
               virtual add_if #(N) mon_if,
               int no_of_trans);
    this.drv_if      = drv_if;
    this.mon_if      = mon_if;
    this.no_of_trans = no_of_trans;
  endfunction

  task build();
    gen = new(gen2drv, no_of_trans);
    drv = new(drv_if, gen2drv);
    mon = new(mon_if, mon2scb);
    scb = new(mon2scb);
  endtask

  task start();
    gen.start();
    drv.start();
    mon.start();
    scb.start();
  endtask

  task stop();
    wait (scb.no_of_trans == gen.no_of_trans);
  endtask

  task run();
    start();
    stop();
    $finish;
  endtask

endclass

