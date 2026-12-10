// Code your testbench here
// or browse Examples
`timescale 1ns/1ns

`include "count_if.sv"
`include "tb_pkg.sv"

import tb_pkg::*;

class base_test extends test#(DEFAULT_N);
  `uvm_component_utils(base_test)
  
  function new(string name = "base_test", uvm_component parent);
    super.new(name, parent);
  endfunction
endclass


module top;
  logic clk = 0;
  always #5 clk = ~clk;
  
  intf #(.N(DEFAULT_N)) cintf (.clk(clk));
  
  sync_up_down #(.N(DEFAULT_N)) dut 
  (.clk(clk), .resetn(cintf.resetn), .up_down(cintf.up_down), 
   .load(cintf.load), .en(cintf.en), .tc(cintf.tc), 
   .load_val(cintf.load_val), .count(cintf.count)
  );
  
  base_test force_reg;
  
  initial begin
    uvm_config_db #(virtual intf #(DEFAULT_N))::set(null, "*", "intf", cintf);
    run_test("base_test");
  end
  
endmodule
