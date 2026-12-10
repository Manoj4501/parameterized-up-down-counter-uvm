class test #(parameter int N = DEFAULT_N) extends uvm_test;
  `uvm_component_param_utils(test #(N))
  
  generator #(N) gen;
  my_config #(N) cfg;
  env #(N) e;
  
  function new(string name = "test", uvm_component parent);
    super.new(name, parent);
  endfunction
  
  virtual function void build_phase(uvm_phase phase);
    virtual intf #(N) vif_tmp;
    super.build_phase(phase);
    
    cfg = my_config#(N)::type_id::create("cfg");
    gen = generator #(N)::type_id::create("gen");
    
    if(!uvm_config_db#(virtual intf #(N))::get(this, "", "intf", vif_tmp))
      `uvm_error("test", "unable to get interface configuration")
      
    cfg.vif_drv = vif_tmp;
    cfg.vif_mon = vif_tmp;
      
    cfg.is_active = UVM_ACTIVE;
    
    uvm_config_db #(my_config#(N))::set(this, "*", "my_config", cfg);
    e = env#(N)::type_id::create("e", this);
  endfunction
  
  virtual function void end_of_elaboration_phase(uvm_phase phase);
    uvm_top.print_topology();
  endfunction
  
  
  virtual task run_phase(uvm_phase phase);
    super.run_phase(phase);
    
    phase.raise_objection(this);
    gen.start(e.ag.seq);
    #50;
    
    phase.drop_objection(this);
  endtask
  
endclass
