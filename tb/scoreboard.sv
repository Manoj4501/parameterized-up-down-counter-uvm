class scoreboard #(parameter int N = DEFAULT_N) extends uvm_scoreboard;
  `uvm_component_param_utils(scoreboard #(N))
  
  uvm_analysis_imp #(transaction #(N), scoreboard #(N)) ai;
  
  coverage #(N) cov;
//   transaction #(N) t1;
  bit [N-1:0] exp_cnt = '0;
  bit exp_tc;
  int pass_cnt = 0, fail_cnt = 0;
  
  
  function new(string name = "scoreboard", uvm_component parent);
    super.new(name, parent);
    ai = new("ai", this);
    cov = new();
  endfunction
  
  function void write(transaction #(N) t1);
    cov.sample(t1);
    
    if(t1.resetn)
      exp_tc = t1.up_down ? (exp_cnt == {N{1'b1}}) : (exp_cnt == '0);
    
    if(t1.count == exp_cnt && t1.tc == exp_tc)
      pass_cnt++;
    else begin
      fail_cnt++;
      `uvm_error("SB", $sformatf("MISMATCH: exp_count=%0h got=%0h | exp_tc=%0b got=%0b", exp_cnt, t1.count, exp_tc, t1.tc))
    end
    
    if(!t1.resetn)
      exp_cnt = '0;
    else if(t1.load)
      exp_cnt = t1.load_val;
    else if(t1.en)
      exp_cnt = t1.up_down ? (exp_cnt + 1'b1) : (exp_cnt - 1'b1);
    
  endfunction
  
  function void report_phase(uvm_phase phase);
    super.report_phase(phase);
    
    `uvm_info("SB", $sformatf("SCB RESULT (N=%0d): PASS=%0d FAIL=%0d  -> %s", N, pass_cnt, fail_cnt, (fail_cnt == 0) ? "TEST PASSED" : "TEST FAILED"), UVM_LOW)
    
    cov.report();
    
  endfunction
  
endclass
