class apb_environment;

 apb_generator gen;
 apb_driver drv;
 apb_monitor mon;
 //apb_predictor pre;
 apb_scoreboard sb;
 mailbox gdmbx;
 //mailbox mpmbx;
 mailbox msmbx;
 //mailbox psmbx;

 virtual apb_interface vif;
 function new(virtual apb_interface vif);
  this.vif=vif;
 endfunction

 task build();
 gdmbx=new();
 msmbx=new();
  gen = new(gdmbx);
  drv = new(gdmbx,vif);
  mon = new(msmbx,vif);
  //pre = new(mpmbx,psmbx);
  sb  = new(msmbx,vif);
 endtask

 task run();
  fork
   gen.run();
   drv.run();
   mon.run();
   //pre.run();
   sb.run();
  join_none
 endtask
endclass
