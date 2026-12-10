class coverage #(parameter int N = DEFAULT_N);
  transaction #(N) t1;
  localparam bit [N-1:0] MAX_VAL = {N{1'b1}};
  
  covergroup cg_counter;
    option.per_instance = 0;
    option.comment = "functional coverage for up/down counter";
    
    cp_resetn : coverpoint t1.resetn;
    cp_en : coverpoint t1.en;
    cp_up_down : coverpoint t1.up_down;
    cp_load : coverpoint t1.load;
    cp_tc : coverpoint t1.tc;
    
    cx_cntrl : cross cp_resetn, cp_en, cp_load, cp_up_down;
    
    cx_tc_dir: cross cp_up_down, cp_tc;
    
    cp_count : coverpoint t1.count {
      bins zero_val = {'0};
      bins max_val = { MAX_VAL };
      bins mid_val = {[1: MAX_VAL - 1]};
      bins wrap_underflow = ('0 => MAX_VAL);
      bins wrap_overflow = (MAX_VAL => '0);
    }
    
    cp_load_val : coverpoint t1.load iff (t1.resetn && t1.load) {
      bins load_zero = {'0};
      bins load_max = {MAX_VAL};
      bins load_mid = {[1: MAX_VAL - 1]};
    }
  endgroup
  
  function new();
    cg_counter = new();
  endfunction
  
  function void sample(transaction #(N) t1);
    this.t1 = t1;
    cg_counter.sample();
  endfunction
  
  function void report();
    $display("==================================================");
    $display("OVERALL COVERAGE (N=%0d) : %0.2f%%", N, $get_coverage());
    $display("  - Control Cross        : %0.2f%%", cg_counter.cx_cntrl.get_coverage());
    $display("  - TC x Direction Cross : %0.2f%%", cg_counter.cx_tc_dir.get_coverage());
    $display("  - Count & Wrap Bins    : %0.2f%%", cg_counter.cp_count.get_coverage());
    $display("  - Load Values          : %0.2f%%", cg_counter.cp_load_val.get_coverage());
    $display("==================================================");
  endfunction

  
endclass
