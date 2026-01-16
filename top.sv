module top;

    input clock;
    input reset;

    sync_fifo_intf intf(.clock(clock), .reset(reset));

    sync_fifo_dut fifo();

    always #5 clk = ~clk;

    initial begin
        reset = 0;
        #50;
        reset = 1;
    end

    initial begin
        uvm_config_db#(virtual intf)::set(this, "";)
        run_test();
    end


endmodule