class apb_scoreboard;
 apb_transaction tr;
 virtual apb_interface vif;
 mailbox msmbx;
 bit [31:0] mem [0:256];
 bit [31:0] expected;
 function new(mailbox msmbx,virtual apb_interface vif);
  this.msmbx=msmbx;
  this.vif=vif;
  apb_cov1=new();
 endfunction
covergroup apb_cov1;
   CP1:coverpoint tr.paddr  {bins b1={[0:127]};bins b2={32'hFFFF_FFFF};}
   CP2:coverpoint tr.pwdata {bins b3={[0:255]};}
   CP3:coverpoint tr.prdata {bins b3={[0:255]};}
   CP4:coverpoint tr.psel   {bins psel_one={1}; ignore_bins psel_zero={0};}
   CP5:coverpoint tr.pwrite {bins pwrite_1={1}; bins pwrite_0={0};}
   CP6:coverpoint tr.pslverr{bins pslverr_1={1}; bins pslverr_0={0};}
   CP2_X_CP5: cross CP2,CP5;
   CP3_X_CP5: cross CP3,CP5;
endgroup:apb_cov1
 
 task run();
  forever begin 
   if(!vif.presetn)begin  foreach(mem[i]) mem[i]=i;
   @(posedge vif.pclk) continue;end
   else begin
   msmbx.get(tr);
   apb_cov1.sample();
   tr.display("SCO");
   $display("=======================================================================");
   ->e1;
   if(tr.pwrite) mem[tr.paddr]=tr.pwdata;
   else begin
     expected = mem[tr.paddr];
   compare();
   end 
   end
   end
 endtask

 task compare();
  if(expected==tr.prdata) $display("PASS %0h =%0h",expected,tr.prdata);
  else                  $display("FAIL %0h !=%0h",expected,tr.prdata);
 endtask
endclass
