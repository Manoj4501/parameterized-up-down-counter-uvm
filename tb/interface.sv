interface intf #(parameter int N = 8)(input logic clk);
  
  logic resetn, up_down, load, en, tc;
  logic [N-1:0] load_val, count;
  
  
  clocking drv_cb @(posedge clk);
    default input #1 output #1;
    output resetn, up_down, load, en, load_val;
  endclocking
  
  clocking mon_cb @(posedge clk);
    default input #1step;
    input resetn, up_down, load, en, load_val, tc, count;
  endclocking
  
  modport intf_drv(clocking drv_cb);
  modport intf_mon(clocking mon_cb); 
  
endinterface
