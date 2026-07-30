class apb_generator;
 apb_transaction tr;
 mailbox gdmbx;

 function new(mailbox gdmbx);
  this.gdmbx=gdmbx;
 endfunction
 virtual task run();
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
