// Scoreboard

class add_scb #(parameter int N = 4);

  add_trans #(N) data2scb;
  mailbox mon2scb;
  int no_of_trans;

  function new(mailbox mon2scb);
    this.mon2scb = mon2scb;
  endfunction

  virtual task check();
    logic [N-1:0] expected = data2scb.in_data_1 + data2scb.in_data_2;
    $display("Applied Inputs  : %0d + %0d", data2scb.in_data_1, data2scb.in_data_2);
    $display("Expected Result : %0d", expected);
    $display("Obtained Result : %0d", data2scb.out_data);
    if (expected == data2scb.out_data)
      $display("Test Pass");
    else
      $display("Test Fail");
    $display("-------------------------------------------------");
  endtask

  virtual task start();
    fork
      forever begin
        mon2scb.get(data2scb);
        check();
        no_of_trans++;
      end
    join_none
  endtask

endclass

