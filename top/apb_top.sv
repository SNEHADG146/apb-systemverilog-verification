import apb_pack :: *;
module apb_top;
 logic pclk;
 logic presetn;
 apb_interface vif();
 apb_test test_h;
 apb_slave DUT(.dif(vif));
 
 always #10 vif.pclk = ~vif.pclk;

  initial begin
   vif.pclk=0;

  test_h=new(vif);
  test_h.run();
  #2000 $finish;
 end

endmodule

