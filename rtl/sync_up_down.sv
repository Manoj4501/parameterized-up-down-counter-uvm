module sync_up_down #(parameter int N = 8) (
  input logic clk, resetn, up_down, load, en,
  input logic [N-1:0] load_val,
  output logic [N-1:0] count,
  output logic tc
);
  
  assign tc = up_down ? (&count) : (~|count);
  
  always_ff@(posedge clk) begin
    if(!resetn)
      count <= {N{1'b0}};
    else if(load)
      count <= load_val;
    else if(en) begin
      if(up_down)
        count <= count + {{(N-1){1'b0}}, 1'b1};
      else
        count <= count - {{(N-1){1'b0}}, 1'b1};
    end
  end
  
endmodule
