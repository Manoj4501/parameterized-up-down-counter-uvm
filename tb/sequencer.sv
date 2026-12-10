class seqr #(parameter int N = DEFAULT_N) extends uvm_sequencer #(transaction#(N));
  `uvm_component_param_utils(seqr#(N))
  
  function new(string name = "seqr", uvm_component parent);
    super.new(name, parent);
  endfunction
  
endclass
