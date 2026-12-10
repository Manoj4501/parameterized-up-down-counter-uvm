class my_config #(parameter int N = DEFAULT_N) extends uvm_object;
  `uvm_object_param_utils(my_config #(N))
  
  uvm_active_passive_enum is_active;
  
  virtual intf #(N).intf_drv vif_drv;
  virtual intf #(N).intf_mon vif_mon;
  
  function new(string name = "my_config");
    super.new(name);
  endfunction
  
endclass
