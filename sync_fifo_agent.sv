class fifo_sync_agent extends uvm_agent;
    `uvm_component_utils(fifo_sync_agent)

    sync_fifo_driver drv;
    sync_fifo_monitor mon;
    sync_fifo_sequencer sqr;

    uvm_active_passive_enum is_active;

    function new(string name, uvm_component parent);
        super.new(name, parent);
        if(!uvm_config_db#(uvm_active_passive_enum)::get(this, "", "is_active", is_active))
            `uvm_error("AGENT", "is_active not retrieved", UVM_LOW)
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if(is_active == UVM_ACTIVE) begin
            sqr =  sync_fifo_sequencer::type_id::create("sequencer", this);
            drv = sync_fifo_driver::type_id::create("driver", this);
        end
        mon = sync_fifo_monitor::type_id::create("monitor", this);
    endfunction

    function void connect_phase(uvm_phase phase);
        driver.seq_item_port.connect(sequencer.seq_item_export);
    endfunction



endclass