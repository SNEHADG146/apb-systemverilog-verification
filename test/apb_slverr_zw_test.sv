class apb_slverr_zw_test extends apb_generator;

 function new(mailbox gdmbx);
  super.new(gdmbx);
 endfunction
 
 task run();
  repeat(2) begin
   tr=new();
   tr.randomize() with{tr.pwrite==1;tr.paddr=={32{1'b1}};};
   tr.display("GEN");
   gdmbx.put(tr);
   @(e1);
  end
  repeat(2) begin
   tr=new();
   tr.randomize() with{tr.pwrite==0;tr.paddr=={32{1'b1}};};
   tr.display("GEN");
   gdmbx.put(tr);
   @(e1);
  end
 endtask
endclass
