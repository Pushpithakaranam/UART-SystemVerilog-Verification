
class uart_monitor;

    virtual uart_interface vif;

    mailbox #(uart_transaction) mon2scb;

    function new(
        virtual uart_interface vif,
        mailbox #(uart_transaction) mon2scb
    );
        this.vif = vif;
        this.mon2scb = mon2scb;
    endfunction

    task run();
        uart_transaction tr;

        forever begin
            @(posedge vif.rx_done);

            tr = new();
            tr.tx_data = vif.rx_data;

            mon2scb.put(tr);

            $display("Monitor: Received data = %h", vif.rx_data);
        end
    endtask

endclass
