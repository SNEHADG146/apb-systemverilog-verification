//`include "apb_transaction.sv"

class apb_driver;
 apb_transaction tr;
 mailbox gdmbx;
 virtual apb_interface vif;

 function new(mailbox gdmbx,virtual apb_interface vif);
  this.gdmbx=gdmbx;
  this.vif=vif; 
 endfunction
 
 task run();
 initial_reset();
  forever begin;
   gdmbx.get(tr);
   tr.display("DRV");
   @(vif.dr_cb);
    vif.psel    <= 0; //IDLE Phase
    vif.penable <= 0;

   @(vif.dr_cb);
    vif.psel    <= 1; //SETUP Phase
    vif.penable <= 0;
    vif.pwrite  <= tr.pwrite;
    vif.pwdata  <= tr.pwdata;
    vif.paddr   <= tr.paddr;

   @(vif.dr_cb);
    vif.psel    <= 1; //ACCESS Phase
    vif.penable <= 1;

   if($test$plusargs("zerowaitstate")) continue;
   else  wait(vif.pready);

  end
 endtask


 task initial_reset();
   vif.presetn=0;
  #40 vif.presetn=1;
 endtask

 task reset_test();
  fork
  #1000 vif.presetn=1'b0;
  #1050 vif.presetn=1'b1;
  join
 endtask

endclass
