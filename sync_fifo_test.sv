class sync_fifo_test extends uvm_test;
    `uvm_component_utils(sync_fifo_test)

    sync_fifo_env env;
    sync_fifo_basic_seq seq;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase);
        super.build_phase(phase);
        env = sync_fifo_env::type_id::create("env");

    endfunction

endclass