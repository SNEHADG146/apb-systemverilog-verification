class apb_write_read_zw_test extends apb_generator;

 function new(mailbox gdmbx);
  super.new(gdmbx);
 endfunction
 
 task run();
  repeat(10) begin
   tr=new();
   tr.randomize() with{tr.pwrite==1;};
   tr.display("GEN");
   gdmbx.put(tr);
   @(e1);
  end
  repeat(10) begin
   tr=new();
   tr.randomize() with{tr.pwrite==0;};
   tr.display("GEN");
   gdmbx.put(tr);
   @(e1);
  end
 endtask
endclass
