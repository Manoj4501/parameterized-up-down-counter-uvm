class monitor #(parameter int N = DEFAULT_N) extends uvm_monitor;
  `uvm_component_param_utils(monitor#(N))
  
  virtual intf #(N).intf_mon vif;
  uvm_analysis_port #(transaction #(N)) ap;
  transaction #(N) t1;
  my_config #(N) cfg;
  
  
  function new(string name = "monitor", uvm_component parent);
    super.new(name, parent);
    ap = new("ap", this);
  endfunction
  
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    
    if(!uvm_config_db #(my_config #(N))::get(this, "", "my_config", cfg))
      `uvm_fatal("monitor", "unable to get configuration")
  endfunction
      
      
  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    vif = cfg.vif_mon;
  endfunction
  
  
  task run_phase(uvm_phase phase);
    super.run_phase(phase);
    
    forever begin
      @(vif.mon_cb);
      
      t1 = transaction #(N)::type_id::create("t1", this);
      
      t1.resetn = vif.mon_cb.resetn;
      t1.en = vif.mon_cb.en;
      t1.up_down = vif.mon_cb.up_down;
      t1.load = vif.mon_cb.load;
      t1.load_val = vif.mon_cb.load_val;
      t1.tc = vif.mon_cb.tc;
      t1.count = vif.mon_cb.count;
      
      ap.write(t1);
      
    end
  endtask
  
endclass
