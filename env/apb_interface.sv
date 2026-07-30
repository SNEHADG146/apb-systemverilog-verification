interface apb_interface ;
 logic presetn;
 logic pclk;
 logic penable;
 logic psel;
 logic pready;
 logic pslverr;
 logic pwrite;
 logic [31:0] prdata;
 logic [31:0] pwdata;
 logic [31:0] paddr;

 clocking dr_cb@(posedge pclk);
  input  prdata,pready,pslverr;
  output psel,penable,pwrite,paddr,pwdata;
 endclocking
 
 clocking mo_cb@(posedge pclk);
  input psel,penable,pwrite,paddr,pwdata,prdata,pready,pslverr;
endclocking
endinterface 
