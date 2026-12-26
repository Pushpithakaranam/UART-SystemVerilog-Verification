
class uart_scoreboard;

    mailbox #(uart_transaction) expected_mb;
    mailbox #(uart_transaction) actual_mb;

    int pass_count = 0;
    int fail_count = 0;

    function new(
        mailbox #(uart_transaction) expected_mb,
        mailbox #(uart_transaction) actual_mb
    );
        this.expected_mb = expected_mb;
        this.actual_mb = actual_mb;
    endfunction

    task run();
        uart_transaction expected;
        uart_transaction actual;

        forever begin
            expected_mb.get(expected);
            actual_mb.get(actual);

            if (expected.tx_data == actual.tx_data) begin
                pass_count++;
                $display("PASS: Expected = %h, Actual = %h",
                         expected.tx_data, actual.tx_data);
            end
            else begin
                fail_count++;
                $display("FAIL: Expected = %h, Actual = %h",
                         expected.tx_data, actual.tx_data);
            end
        end
    endtask

endclass
