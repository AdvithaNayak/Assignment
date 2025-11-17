// Driver

class add_drv #(parameter int N = 4);

  virtual add_if #(N) drv_if; 
  add_trans #(N) data2duv;
  mailbox gen2drv;

  function new(virtual add_if #(N) drv_if, mailbox gen2drv);
    this.drv_if  = drv_if;
    this.gen2drv = gen2drv;
  endfunction

  virtual task drive_one();
    @(drv_if.drv_cb);
    drv_if.drv_cb.start   <= 1'b1;
    drv_if.drv_cb.in_data <= data2duv.in_data_1;

    @(drv_if.drv_cb);
    drv_if.drv_cb.start   <= 1'b0; 
    drv_if.drv_cb.in_data <= data2duv.in_data_2;

    @(drv_if.drv_cb);
    drv_if.drv_cb.in_data <= '0;

    do @(drv_if.drv_cb);
    while (drv_if.drv_cb.done == 0);

    @(drv_if.drv_cb);
  endtask

  virtual task start();
    fork
      forever begin
        gen2drv.get(data2duv);
        drive_one();
      end
    join_none
  endtask

endclass

