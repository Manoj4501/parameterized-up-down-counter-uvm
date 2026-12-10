class env #(parameter int N = DEFAULT_N) extends uvm_env;
  `uvm_component_param_utils(env #(N))
  
  agent #(N) ag;
  scoreboard #(N) sb;
  
  
  function new(string name = "env", uvm_component parent);
    super.new(name, parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    ag = agent#(N)::type_id::create("ag", this);
    sb = scoreboard#(N)::type_id::create("sb", this);
  endfunction
  
  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    ag.mon.ap.connect(sb.ai);
  endfunction
  
endclass
