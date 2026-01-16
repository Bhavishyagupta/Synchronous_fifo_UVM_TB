class sync_fifo_monitor extends uvm_monitor #(sync_fifo_pkt);
    `uvm_component_utils(sync_fifo_monitor)

    virtual sync_fifo_intf vif;

    uvm_analysis_port #(sync_fifo_pkt) ap;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if(!uvm_config_db#(virtual sync_fifo_intf)::get(this, "", "vif", vif))
            `uvm_fatal("MON", "Interface handle not obtained")
    endfunction

    task monitor(sync_fifo_pkt req);
        while(!vif.cb.reset) @(vif.cb);
        if(vif.cb.wr_en) begin
            req.wr_en <= vif.cb.wr_en;
            //req.dout <= vif.cb.dout;
            req.din <= vif.cb.din;
        end
        if(vif.cb.rd_en) begin
            req.rd_en <= vif.cb.rd_en;
            req.dout <= vif.cb.dout;
        end
        req.empty <= vif.cb.empty;
        req.full <= vif.cb.full;
    endtask

    task run_phase(uvm_phase phase);
        sync_fifo_pkt req;
        forever begin
            req = sync_fifo_pkt::type_id::create("req");
            monitor(req);
            ap.write(req);
        end
    endtask
endclass