class sync_fifo_pkt extends uvm_sequence_item;
    `uvm_object_utils(fifo_pkt)

    bit rd_en;
    bit wr_en;
    bit [7:0] din;
    bit [7:0] dout;
    bit empty, full;

    function new(string name="fifo_pkt");
        super.new(name);
    endfunction

endclass