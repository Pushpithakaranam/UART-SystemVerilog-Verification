module baud_gen(
    input clk,
    input rst,
    output reg baud_tick
);

    // clks per bit = 50000000/115200 => 434
    parameter CLKS_PER_BIT = 434;

    // Counter
    reg [15:0] counter;

    always @(posedge clk or posedge rst) begin

        if (rst) begin
            counter <= 16'd0;
            baud_tick <= 1'b0;
        end

        else begin

            if (counter == CLKS_PER_BIT - 1) begin
                counter <= 16'd0;
                baud_tick <= 1'b1;
            end

            else begin
                counter <= counter + 1'b1;
                baud_tick <= 1'b0;
            end

        end

    end

endmodule
