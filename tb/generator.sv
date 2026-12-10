class generator #(parameter int N = DEFAULT_N) extends uvm_sequence #(transaction #(N));
  `uvm_object_utils(generator#(N))
  
  transaction #(N) t1;
  
  function new(string name = "generator");
    super.new(name);
  endfunction
  
  virtual task body();
    req = transaction#(N)::type_id::create("req");
    
    repeat(5) begin
      start_item(req);
      if(!req.randomize()) 
        `uvm_error("gen", "randomization failed");
    
      finish_item(req);
    end
  endtask
endclass
