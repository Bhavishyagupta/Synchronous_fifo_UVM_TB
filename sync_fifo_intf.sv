interface sync_fifo_intf(input clock, input reset);
  
  logic rd_en;
  logic wr_en;
  logic [7:0] din;
  logic full;
  logic empty;
  logic [7:0] dout;
  
  clocking cb @(posedge clock);
    default input #1step output #0;  // #1step is 1 sim time precision unit
    output rd_en, wr_en, din;
    input full, empty, dout;
  endclocking

  modport tb (clocking cb, input clock, input reset);
  
endinterface