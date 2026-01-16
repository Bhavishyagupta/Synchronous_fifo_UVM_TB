// Code your design here
module sync_fifo #(DATA_WIDTH = 7, DEPTH = 16) (clock, reset, rd_en, wr_en, din, dout, empty, full);

  input clock;
  input reset;
  input rd_en;
  input wr_en;
  output full, empty;
  input [DATA_WIDTH:0] din;
  output reg [DATA_WIDTH:0] dout;
  
  reg [$clog2(DEPTH):0] rd_ptr;
  reg [$clog2(DEPTH):0] wr_ptr;
  
  reg [DATA_WIDTH:0] fifo [DEPTH];
  
  assign empty = (rd_ptr == wr_ptr);
  assign full = (rd_ptr == (wr_ptr + 1));
  
  always@(posedge clock) begin
    if(!reset) begin
		wr_ptr <= 0;
    end else begin
      if(wr_en && !full) begin
        fifo[wr_ptr] <= din;
        wr_ptr <= wr_ptr + 1;
      end
    end
  end
  
  always@(posedge clock) begin
    if(!reset) begin
      rd_ptr <= 0;
    end
    else begin
      dout <= fifo[rd_ptr];
      rd_ptr <= rd_ptr + 1;
    end
  end
  
endmodule