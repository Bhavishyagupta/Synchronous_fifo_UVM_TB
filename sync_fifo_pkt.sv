class sync_fifo_pkt extends uvm_sequence_item;
    `uvm_object_utils(fifo_pkt)

    rand bit rd_en;
    rand bit wr_en;
    rand bit [7:0] din;
    bit [7:0] dout;
    bit empty, full;

    function new(string name="fifo_pkt");
        super.new(name);
    endfunction

    constraint data {din inside {[0:50]};}

endclass