class agent #(parameter int N = DEFAULT_N) extends uvm_agent;
  `uvm_component_param_utils(agent#(N))
  
  seqr #(N) seq;
  driver #(N) drv;
  monitor #(N) mon;
  my_config #(N) cfg;
  
  function new(string name = "agent", uvm_component parent);
    super.new(name, parent);
  endfunction
  
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    
    if(!uvm_config_db#(my_config#(N))::get(this, "", "my_config", cfg))
      `uvm_fatal("agent", "unable to get the configuration")
      
    mon = monitor#(N)::type_id::create("mon", this);
    
    if(cfg.is_active) begin
      drv = driver#(N)::type_id::create("drv", this);
      seq = seqr#(N)::type_id::create("se", this);
    end
    
  endfunction
  
  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    
    if(cfg.is_active == UVM_ACTIVE)
      drv.seq_item_port.connect(seq.seq_item_export);
    
  endfunction
  
endclass
