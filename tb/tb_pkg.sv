package tb_pkg;

	`include "uvm_macros.svh"
	import uvm_pkg::*;
	
	`ifndef WIDTH
		`define WIDTH 8
	`endif
	parameter int DEFAULT_N = `WIDTH;

	`include "transaction.sv"
	`include "coverage.sv"
	`include "my_config.sv"
	`include "generator.sv"
	`include "driver.sv"
	`include "monitor.sv"
	`include "sequencer.sv"
	`include "agent.sv" 
	`include "scoreboard.sv"
	`include "env.sv"
	`include "test.sv"	

endpackage
