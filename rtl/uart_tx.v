module uart_tx(
    input clk,
    input reset,
    input baud_tick,
    input tx_start,
    input [7:0] tx_data,
    output reg tx,
    output reg tx_done
);

localparam IDLE      = 3'd0,
           START_BIT = 3'd1,
           DATA_BITS = 3'd2,
           STOP_BIT  = 3'd3,
           DONE      = 3'd4;

reg [2:0] state;
reg [7:0] shift_reg;
reg [2:0] bit_count;

always @(posedge clk or posedge reset) begin
    if (reset) begin
        state <= IDLE;
        tx <= 1'b1;
        tx_done <= 1'b0;
        shift_reg <= 8'd0;
        bit_count <= 3'd0;
    end
    else begin
        case (state)

            IDLE: begin
                tx <= 1'b1;
                tx_done <= 1'b0;

                if (tx_start) begin
                    shift_reg <= tx_data;
                    bit_count <= 3'd0;
                    state <= START_BIT;
                end
            end

            START_BIT: begin
                tx <= 1'b0;

                if (baud_tick) begin
                    tx <= shift_reg[0];
                    shift_reg <= shift_reg >> 1;
                    bit_count <= 3'd1;
                    state <= DATA_BITS;
                end
            end

            DATA_BITS: begin
                if (baud_tick) begin
                    tx <= shift_reg[0];
                    shift_reg <= shift_reg >> 1;

                    if (bit_count == 3'd7) begin
                        bit_count <= 3'd0;
                        state <= STOP_BIT;
                    end
                    else begin
                        bit_count <= bit_count + 1'b1;
                    end
                end
            end

            STOP_BIT: begin
    if (baud_tick) begin
        tx <= 1'b1;
        state <= DONE;
    end
end
            DONE: begin
                tx <= 1'b1;
                tx_done <= 1'b1;
                state <= IDLE;
            end

            default: state <= IDLE;

        endcase
    end
end

endmodule