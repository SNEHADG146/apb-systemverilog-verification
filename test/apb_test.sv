//import apb_pack :: *;
//`include"/home/dvft1217/apb_sv_project/test/apb_write_read_test.sv"
class apb_test;
 apb_environment env;
 apb_write_read_test wr;
 apb_write_test wt;
 apb_read_test rt;
 apb_slverr_test st;
 apb_write_read_zw_test zw_wr;
 apb_write_zw_test zw_wt;
 apb_read_zw_test zw_rt;
 apb_slverr_zw_test zw_st;
 apb_reset_test rs;
 apb_reset_zw_test zw_rs;

 virtual apb_interface vif;
 function new(virtual apb_interface vif);
  this.vif=vif;
 endfunction
 
 task run();
  $display("INSIDE TEST ");
  env=new(vif);
  env.build();
  if($test$plusargs("apb_write_read_test"))begin
  $display("time %0t inside APB_WRITE_READ_TEST_CASE",$time);
  wr=new(env.gdmbx);
  env.gen=wr;
  env.run();
  end
  else if($test$plusargs("apb_write_test"))begin
  $display("time %0t inside APB_WRITE_TEST_CASE",$time);
  wt=new(env.gdmbx);
  env.gen=wt;
  env.run();
  end
   else if($test$plusargs("apb_read_test"))begin
  $display("time %0t inside APB_READ_TEST_CASE",$time);
  rt=new(env.gdmbx);
  env.gen=rt;
  env.run();
  end
  else if($test$plusargs("apb_slverr_test"))begin
  $display("time %0t inside APB_SLVERR_CASE",$time);
  st=new(env.gdmbx);
  env.gen=st;
  env.run();
  end
  else if($test$plusargs("apb_write_read_zw_test"))begin
  $display("time %0t inside APB_WRITE_READ_ZW_CASE",$time);
  zw_wr=new(env.gdmbx);
  env.gen=zw_wr;
  env.run();
  end
  else if($test$plusargs("apb_write_zw_test"))begin
  $display("time %0t inside APB_WRITE_ZW_CASE",$time);
  zw_wt=new(env.gdmbx);
  env.gen=zw_wt;
  env.run();
  end
   else if($test$plusargs("apb_read_zw_test"))begin
  $display("time %0t inside APB_READ_ZW_CASE",$time);
  zw_rt=new(env.gdmbx);
  env.gen=zw_rt;
  env.run();
  end
   else if($test$plusargs("apb_slverr_zw_test"))begin
  $display("time %0t inside APB_SLVERR_ZW_CASE",$time);
  zw_st=new(env.gdmbx);
  env.gen=zw_st;
  env.run();
  end
  else if($test$plusargs("apb_reset_test"))begin
  $display("time %0t inside APB_RESET_CASE",$time);
  rs=new(env.gdmbx);
  env.gen=rs;
  env.run();
  env.drv.reset_test();
  end

  else if($test$plusargs("apb_reset_zw_test"))begin
  $display("time %0t inside APB_RESET_ZW_CASE",$time);
  zw_rs=new(env.gdmbx);
  env.gen=zw_rs;
  env.run();
  env.drv.reset_test();
  end
 endtask
endclass
