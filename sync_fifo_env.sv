class sync_fifo_env extends uvm_env;
    `uvm_component_utils(sync_fifo_env)

    sync_fifo_agent agent;
    sync_fifo_cov coverage;
    sync_fifo_scb scoreboard;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        agent = sync_fifo_agent::type_id::create("agent");
        coverage = sync_fifo_cov::type_id::create("coverage");
        scoreboard = sync_fifo_scb::type_id::create("scoreboard");
    endfunction

    function void connect_phase(uvm_phase phase);
        agent.mon.ap.connect(scoreboard.analysis_export);
        agent.mon.ap.connect(coverage.analysis_export);
    endfunction
endclass