class apb_transaction;

 randc bit [31:0]paddr;
 randc bit [31:0]pwdata;
 bit [31:0]prdata;
 rand bit pwrite;
 bit pready;
 bit pslverr;
 bit penable;
 bit psel;

 constraint paddr_not {!paddr inside {'h0,'h4,'h8,'hc};}
 constraint paddr_yes {soft paddr inside {'h11,'hff,'h55,'hAA,'h5A,'hA5,'hA0,'h05,'hAB,'hBD,'hEF,'hFE,'hFA};}
 constraint pwdata_yes {soft pwdata inside {'hAAAA_AAAA,'h5555_5555,'hAAAA_5555,'h5555_AAAA,'h5A5A_5A5A,'hA5A5_A5A5,'hFFFF_FFFF,'h55,'hAA,'hFF};}
 
 function void display(input string tag);
  $display("[%0s]|pwrite=%0h|pwdata=%0h|paddr=%0h|prdata=%0h|pslverr=%0b|psel=%0h|penable=%0h|pready=%0h",tag,pwrite,pwdata,paddr,prdata,pslverr,psel,penable,pready);
 endfunction
endclass
