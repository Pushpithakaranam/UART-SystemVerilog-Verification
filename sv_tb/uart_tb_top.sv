`timescale 1ns/1ps

module uart_tb_top;

    // Interface
    uart_interface intf();

    // Mailboxes
    mailbox #(uart_transaction) gen2drv = new();
    mailbox #(uart_transaction) gen2scb = new();
    mailbox #(uart_transaction) mon2scb = new();

    // Verification components
    uart_generator gen;
    uart_driver drv;
    uart_monitor mon;
    uart_scoreboard scb;

    // Clock generation
    initial intf.clk = 0;
    always #10 intf.clk = ~intf.clk;

    // Connect TX output to RX input
    assign intf.rx = intf.tx;

    // Baud generator
    baud_gen #(.CLKS_PER_BIT(10)) baud_inst (
        .clk(intf.clk),
        .rst(intf.reset),
        .baud_tick(intf.baud_tick)
    );

    // UART transmitter
    uart_tx tx_inst (
        .clk(intf.clk),
        .reset(intf.reset),
        .baud_tick(intf.baud_tick),
        .tx_start(intf.tx_start),
        .tx_data(intf.tx_data),
        .tx(intf.tx),
        .tx_done(intf.tx_done)
    );

    // UART receiver
    uart_rx #(.CLKS_PER_BIT(10)) rx_inst (
        .clk(intf.clk),
        .reset(intf.reset),
        .rx(intf.rx),
        .rx_data(intf.rx_data),
        .rx_done(intf.rx_done)
    );

    initial begin

        // Initialize signals
        intf.reset = 1;
        intf.tx_start = 0;
        intf.tx_data = 0;

        // Create verification components
        gen = new(gen2drv, gen2scb);
        drv = new(intf, gen2drv);
        mon = new(intf, mon2scb);
        scb = new(gen2scb, mon2scb);

        // Release reset
        repeat (5) @(negedge intf.clk);
        intf.reset = 0;

        // Start verification
        fork
            gen.run();
            drv.run();
            mon.run();
            scb.run();
        join_none

        // Wait for 10 transactions
        wait(scb.pass_count + scb.fail_count == 10);

        $display("--------------------------------");
        $display("UART VERIFICATION COMPLETED");
        $display("PASS COUNT = %0d", scb.pass_count);
        $display("FAIL COUNT = %0d", scb.fail_count);
        $display("--------------------------------");

        $finish;

    end
    // Simulation watchdog
    initial begin
        #100000;
        $fatal(1, "TIMEOUT: UART verification did not complete");
    end

endmodule