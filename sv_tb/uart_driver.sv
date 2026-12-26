
class uart_driver;

    virtual uart_interface vif;

    mailbox #(uart_transaction) gen2drv;

    function new(
        virtual uart_interface vif,
        mailbox #(uart_transaction) gen2drv
    );
        this.vif = vif;
        this.gen2drv = gen2drv;
    endfunction

    task run();
        uart_transaction tr;

        forever begin
           gen2drv.get(tr);

@(posedge vif.baud_tick);
@(negedge vif.clk);

vif.tx_data  = tr.tx_data;
vif.tx_start = 1'b1;

            @(negedge vif.clk);
            vif.tx_start = 1'b0;

            wait(vif.tx_done == 1'b1);

            $display("Driver: Data transmitted = %h", tr.tx_data);
        end
    endtask

endclass
