class sync_fifo_test_base extends uvm_test;
    `uvm_component_utils(sync_fifo_test)

    sync_fifo_env env;
    sync_fifo_basic_seq seq;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase);
        super.build_phase(phase);
        env = sync_fifo_env::type_id::create("env");
        //uvm_config_wrapper::set(this, "env.agent.sequencer.main_phase", "default_sequence", sync_fifo_basic_seq::get_type()); // without using start
        seq = sync_fifo_basic_seq::type_id::create("seq");
    endfunction

    task run_phase(uvm_phase phase);
        fork
            phase.raise_objection(this);
            uvm_objection obj = get_objection();
            obj.set_drain_time(this, 100ns);
            seq.start(env.agent.sequencer);
            phase.drop_objection(this);
        join
    endtask

endclass