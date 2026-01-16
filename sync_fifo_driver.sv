class sync_fifo_driver extends uvm_driver #(sync_fifo_pkt);
    `uvm_component_utils(sync_fifo_driver)

    virtual sync_fifo_intf vif;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if(!uvm_config_db#(virtual sync_fifo_intf)::get(this, "", "vif", vif))
            `uvm_fatal("DRV", "Interface Handle not obtained")        
    endfunction

    task wait_for_reset();
        while(!vif.reset) @(vif.cb);
        vif.cb.rd_en <= 0;
        vif.cb.wr_en <= 0;
        vif.cb.din <= 0;
    endtask

    task drive_dut(sync_fifo_pkt req);
        @(vif.cb);
        fork
            begin
                if(req.rd_en) begin
                    if(vif.cb.empty) begin
                        do @(vif.cb) while(vif.cb.empty);
                    end
                end
            end
            begin
                if(req.wr_en) begin
                    if(vif.cb.full) begin
                        do @(vif.cb) while(vif.cb.full);
                    end
                end
            end
        join_any
        disable fork;
        vif.cb.rd_en <= req.rd_en;
        vif.cb.wr_en <= req.wr_en;
        vif.cb.din <= req.din;
        @(vif.cb); //buffer cycle
        //de_assert
        vif.cb.rd_en <= 0;
        vif.cb.wr_en <= 0;
        vif.cb.din <= 0;
    endtask

    task run_phase(uvm_phase phase);
        sync_fifo_pkt req, rsp;
        wait_for_reset();
        forever begin
            seq_item_port.get_next_item(req);
            //wait for reset
            drive_dut(req);
            seq_item_port.item_done();
            //Send response
            rsp = sync_fifo_pkt::type_id::create("fifo_rsp");
            rsp.empty = vif.cb.empty;
            rsp.full = vif.cb.full;
            rsp.dout = vif.cb.dout;
            seq_item_port.put_response(rsp);
        end
    endtask

endclass