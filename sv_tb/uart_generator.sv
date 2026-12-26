

class uart_generator;

    mailbox #(uart_transaction) gen2drv;
    mailbox #(uart_transaction) gen2scb;

    function new(
        mailbox #(uart_transaction) gen2drv,
        mailbox #(uart_transaction) gen2scb
    );
        this.gen2drv = gen2drv;
        this.gen2scb = gen2scb;
    endfunction

    task run();
        uart_transaction tr;

        repeat (10) begin
            tr = new();

            if (!tr.randomize())
                $fatal(1, "Transaction randomization failed");

            gen2drv.put(tr);
            gen2scb.put(tr);

            $display("Generator: Data = %h", tr.tx_data);
        end
    endtask

endclass
