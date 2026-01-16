class sync_fifo_seq_base extends uvm_sequence #(sync_fifo_pkt)
    `uvm_object_utils(sync_fifo_seq_base)
    

    function new(string name);
        super.new(name);
    endfunction

    virtual task body();
        req = sync_fifo_pkt::type_id::create("pkt");
        forever begin
            start_item(req);
            assert(req.randomize())
            finish_item(req);
        end
    endtask

endclass