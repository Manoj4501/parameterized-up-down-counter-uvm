class transaction #(parameter int N = DEFAULT_N) extends uvm_sequence_item;
  `uvm_object_param_utils(transaction #(N))
  
  rand bit up_down;
  rand bit load;
  rand bit en;
  rand bit[N-1:0] load_val;
  rand bit resetn;
  
  bit[N-1:0] count;
  bit tc;
  
  constraint c1{
    resetn dist {0:= 5, 1:= 95};
    load dist {1:=1, 0:=9};
    en dist {1:=8, 0:=2};
    up_down dist {0:=5, 1:=5};
  }
  
  function new(string name = "transaction");
    super.new(name);
  endfunction
  
  virtual function string convert2string();
    return $sformatf("rst_n=%0b en=%0b load=%0b up_dn=%0b load_val=%0d | count=%0d tc=%0b", resetn, en, load, up_down, load_val, count, tc);
  endfunction
  
endclass
