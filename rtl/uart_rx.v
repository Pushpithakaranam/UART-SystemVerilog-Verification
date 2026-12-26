module uart_rx(
    input clk,
    input reset,
    input rx,

    output reg [7:0] rx_data,
    output reg rx_done
);

parameter CLKS_PER_BIT = 434;

reg [2:0] state;
reg [7:0] shift_reg;
reg [2:0] bit_count;
reg [15:0] clk_count;

localparam IDLE      = 3'd0,
           START_BIT = 3'd1,
           DATA_BITS = 3'd2,
           STOP_BIT  = 3'd3,
           DONE      = 3'd4;

always @(posedge clk or posedge reset) begin

    if(reset) begin
        state     <= IDLE;
        shift_reg <= 8'd0;
        bit_count <= 3'd0;
        clk_count <= 16'd0;
        rx_data   <= 8'd0;
        rx_done   <= 1'b0;
    end

    else begin

        case(state)

        IDLE: begin
            rx_done   <= 1'b0;
            clk_count <= 16'd0;
            bit_count <= 3'd0;

            if(rx == 1'b0)
                state <= START_BIT;
        end

        START_BIT: begin

            if(clk_count == (CLKS_PER_BIT/2)-1) begin

                clk_count <= 16'd0;

                if(rx == 1'b0)
                    state <= DATA_BITS;
                else
                    state <= IDLE;

            end
            else begin
                clk_count <= clk_count + 1'b1;
            end

        end

        DATA_BITS: begin

            if(clk_count == CLKS_PER_BIT-1) begin

                clk_count <= 16'd0;

                shift_reg[bit_count] <= rx;

                if(bit_count == 3'd7) begin
                    bit_count <= 3'd0;
                    state <= STOP_BIT;
                end
                else begin
                    bit_count <= bit_count + 1'b1;
                end

            end
            else begin
                clk_count <= clk_count + 1'b1;
            end

        end

        STOP_BIT: begin

            if(clk_count == CLKS_PER_BIT-1) begin

                clk_count <= 16'd0;

                if(rx == 1'b1)
                    state <= DONE;
                else
                    state <= IDLE;

            end
            else begin
                clk_count <= clk_count + 1'b1;
            end

        end

        DONE: begin

            rx_data <= shift_reg;
            rx_done <= 1'b1;

            state <= IDLE;

        end

        default: begin
            state <= IDLE;
        end

        endcase

    end

end

endmodule