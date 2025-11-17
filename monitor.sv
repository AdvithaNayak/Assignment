// Monitor

class add_mon #(parameter int N = 4);

  virtual add_if #(N) mon_if; 
  add_trans #(N) data2scb;
  mailbox mon2scb;

  function new(virtual add_if #(N) mon_if, mailbox mon2scb);
    this.mon_if  = mon_if;
    this.mon2scb = mon2scb;
    this.data2scb = new();
  endfunction

  virtual task monitor_once();
    // Wait until we are aligned to the clock and 'start' is high
    do @(mon_if.mon_cb);
    while (mon_if.mon_cb.start !== 1'b1);
    
    // 'start' is high. Sample 'A' on THIS clock edge.
    data2scb.start = 1'b1;
    data2scb.in_data_1 = mon_if.mon_cb.in_data;
    
    // Wait for the next clock edge to sample 'B'
    @(mon_if.mon_cb);
    data2scb.in_data_2 = mon_if.mon_cb.in_data;
    
    // Wait for the operation to complete
    do @(mon_if.mon_cb);
    while (mon_if.mon_cb.done == 0);  

    // 'done' is high. Sample the result.
    data2scb.done     = 1'b1;
    data2scb.out_data = mon_if.mon_cb.out_data;
  endtask

  virtual task start();
    fork
      forever begin
        monitor_once();
        mon2scb.put(data2scb);
      end
    join_none
  endtask

endclass

