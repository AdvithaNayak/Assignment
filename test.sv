// Test case program

program add_test_case #(
  parameter int N = 4
)(
  add_if drv_if, 
  add_if mon_if
);

  add_env         #(N) env;
  add_extnd_trans #(N) trans;

  initial begin
    trans = new();
    env   = new(drv_if, mon_if, 8); // 8 transactions
    env.build();

    $display("-------------------------------------------------");
    $display("---------- Parameterized Sequential Adder --------");
    $display("-------------------------------------------------");
   
    env.gen.gen_trans = trans;

    env.run();
  end

endprogram

