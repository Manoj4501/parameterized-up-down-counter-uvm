class driver #(parameter int N = DEFAULT_N) extends uvm_driver #(transaction #(N));
  `uvm_component_param_utils(driver#(N))

  virtual intf #(N).intf_drv vif;
  my_config #(N) cfg;
  
  function new(string name = "driver", uvm_component parent);
    super.new(name, parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    
    if(!uvm_config_db#(my_config #(N))::get(this, "", "my_config", cfg))
      `uvm_fatal("drver","unable to get configuration")
    
  endfunction
  
  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    
    vif = cfg.vif_drv;
  endfunction
  
  
  task run_phase(uvm_phase phase);
    super.run_phase(phase);
    reset();
    
    forever begin
      seq_item_port.get_next_item(req);
      @(vif.drv_cb);
      
      vif.drv_cb.resetn <= req.resetn;
      vif.drv_cb.up_down <= req.up_down;
      vif.drv_cb.load <= req.load;
      vif.drv_cb.en <= req.en;
      vif.drv_cb.load_val <= req.load_val;
      
      seq_item_port.item_done(req);
    end
  endtask
  
  task reset();
    vif.drv_cb.resetn   <= 0;
    vif.drv_cb.en       <= 0;
    vif.drv_cb.load     <= 0;
    vif.drv_cb.up_down  <= 1;
    vif.drv_cb.load_val <= '0;
    repeat (3) @(vif.drv_cb);
    vif.drv_cb.resetn   <= 1;
  endtask
  
  
endclass
