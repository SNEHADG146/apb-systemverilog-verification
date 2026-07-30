class apb_monitor;
 virtual apb_interface vif;
 mailbox msmbx;
 mailbox mpmbx;
 apb_transaction tr;
 //event e1;

 function new (mailbox msmbx,virtual apb_interface vif);
  this.vif=vif;
  //this.mpmbx=mpmbx;
  this.msmbx=msmbx;
 endfunction
 
 task run();
 //$display("inside monitor");
  tr=new();
  forever begin
   @(vif.mo_cb)
   if((vif.mo_cb.psel) && (!vif.mo_cb.penable))begin
   @(vif.mo_cb); // setup
   if((vif.mo_cb.psel) && (vif.mo_cb.penable))begin
     if($test$plusargs("zerowaitstate"))begin  
    tr.paddr   =vif.paddr;
    tr.pwdata  =vif.pwdata;
    tr.pwrite  =vif.pwrite;
    tr.psel    =vif.psel;
    tr.penable =vif.penable;
    tr.prdata  =vif.prdata;
    tr.pready  =vif.pready;
    tr.pslverr =vif.pslverr;
    end else begin wait(vif.mo_cb.pready);
    tr.paddr   =vif.paddr;
    tr.pwdata  =vif.pwdata;
    tr.pwrite  =vif.pwrite;
    tr.psel    =vif.psel;
    tr.penable =vif.penable;
    tr.prdata  =vif.prdata;
    tr.pready  =vif.pready;
    tr.pslverr =vif.pslverr;
    end
  
   tr.display("MON");
   //->e1;
  // mpmbx.put(tr);
   msmbx.put(tr);
  end
  end
 end
 endtask
endclass

