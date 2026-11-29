`default_nettype none

module spi_flash (
    input  wire        clk,
    input  wire        rst_n,

    // Optional external jump (pulse jump_req with 24-bit byte address)
    input  wire        jump_req,
    input  wire [23:0] jump_addr,

    //metadata (latched from flash address 0x000000 on boot)
    output reg  [7:0]  meta_chip_size,
    output reg  [7:0]  meta_addr_map,
    output reg         meta_valid,

    //shit's like neuralink
    //straight to brains
    output reg  [3:0]  cmd,
    output reg  [3:0]  param_0,
    output reg  [3:0]  param_1,
    output reg  [3:0]  param_2,
    output reg         cmd_valid,
    input  wire        cmd_done,

    // Standard 4-wire SPI Flash pins (Mode 0: CPOL=0, CPHA=0)
    output reg         spi_cs_n,
    output reg         spi_sclk,
    output wire        spi_mosi,
    input  wire        spi_miso
);

    localparam [2:0]
        S_INIT_META  = 3'd0, // Start 0x03 read at 24'h000000
        S_SEND_CMD   = 3'd1, // Shift out 32-bit {8'h03, addr[23:0]}
        S_READ_META  = 3'd2, // Read 6 metadata bytes
        S_JUMP_CS_HI = 3'd3, // Brief CS# high between metadata & code jump
        S_READ_INST  = 3'd4, // Read 2 instruction bytes (cmd, p0, p1, p2)
        S_WAIT_EXEC  = 3'd5; // Hold instruction steady until cmd_done

    reg [2:0]  state;
    reg        reading_meta;     // 1 = booting metadata, 0 = fetching code
    reg [31:0] tx_shift;         // {8'h03, 24-bit address}
    reg [7:0]  rx_shift;         // Incoming byte shift register
    reg [5:0]  bit_cnt;          // 0..31 for TX, 0..7 for RX
    reg [2:0]  byte_cnt;         // 0..5 for metadata, 0..1 for instruction
    reg [23:0] target_addr;      // Next SPI read address (starts at 0, then code base)

    assign spi_mosi = tx_shift[31];

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state          <= S_INIT_META;
            reading_meta   <= 1'b1;
            tx_shift       <= 32'd0;
            rx_shift       <= 8'd0;
            bit_cnt        <= 6'd0;
            byte_cnt       <= 3'd0;
            target_addr    <= 24'h000000;
            meta_chip_size <= 8'd0;
            meta_addr_map  <= 8'd0;
            meta_valid     <= 1'b0;
            cmd            <= 4'd0;
            param_0        <= 4'd0;
            param_1        <= 4'd0;
            param_2        <= 4'd0;
            cmd_valid      <= 1'b0;
            spi_cs_n       <= 1'b1;
            spi_sclk       <= 1'b0;
        end else begin
            case (state)
                // -------------------------------------------------------------
                // Launch a new SPI 0x03 Read at target_addr
                // -------------------------------------------------------------
                S_INIT_META: begin
                    spi_cs_n <= 1'b0;
                    spi_sclk <= 1'b0;
                    tx_shift <= {8'h03, target_addr};
                    bit_cnt  <= 6'd0;
                    byte_cnt <= 3'd0;
                    state    <= S_SEND_CMD;
                end

                // -------------------------------------------------------------
                // Shift out 32 bits (0x03 + 24-bit address) at clk/2
                // -------------------------------------------------------------
                S_SEND_CMD: begin
                    if (!spi_sclk) begin
                        spi_sclk <= 1'b1; // Flash samples MOSI on rising edge
                    end else begin
                        spi_sclk <= 1'b0;
                        tx_shift <= {tx_shift[30:0], 1'b0};
                        if (bit_cnt == 6'd31) begin
                            bit_cnt <= 6'd0;
                            state   <= reading_meta ? S_READ_META : S_READ_INST;
                        end else begin
                            bit_cnt <= bit_cnt + 6'd1;
                        end
                    end
                end

                // -------------------------------------------------------------
                // Read 6-byte metadata header from 0x000000
                // [0]=size, [1]=addr_map, [2..4]=code_start_addr, [5]=reserved
                // -------------------------------------------------------------
                S_READ_META: begin
                    if (!spi_sclk) begin
                        spi_sclk <= 1'b1;
                        rx_shift <= {rx_shift[6:0], spi_miso};
                    end else begin
                        spi_sclk <= 1'b0;
                        if (bit_cnt == 6'd7) begin
                            bit_cnt <= 6'd0;
                            case (byte_cnt)
                                3'd0: meta_chip_size     <= rx_shift;
                                3'd1: meta_addr_map      <= rx_shift;
                                3'd2: target_addr[23:16] <= rx_shift;
                                3'd3: target_addr[15:8]  <= rx_shift;
                                3'd4: target_addr[7:0]   <= rx_shift;
                                3'd5: begin
                                    meta_valid   <= 1'b1;
                                    reading_meta <= 1'b0;
                                    spi_cs_n     <= 1'b1; // End header read
                                    state        <= S_JUMP_CS_HI;
                                end
                                default: ;
                            endcase
                            byte_cnt <= byte_cnt + 3'd1;
                        end else begin
                            bit_cnt <= bit_cnt + 6'd1;
                        end
                    end
                end

                // -------------------------------------------------------------
                // Keep CS# high for 1+ cycle before starting read at target_addr
                // -------------------------------------------------------------
                S_JUMP_CS_HI: begin
                    spi_cs_n <= 1'b1;
                    spi_sclk <= 1'b0;
                    state    <= S_INIT_META;
                end

                // -------------------------------------------------------------
                // Stream 2 bytes per instruction:
                // Byte 0 -> {cmd, param_0}, Byte 1 -> {param_1, param_2}
                // -------------------------------------------------------------
                S_READ_INST: begin
                    if (!spi_sclk) begin
                        spi_sclk <= 1'b1;
                        rx_shift <= {rx_shift[6:0], spi_miso};
                    end else begin
                        spi_sclk <= 1'b0;
                        if (bit_cnt == 6'd7) begin
                            bit_cnt <= 6'd0;
                            if (byte_cnt == 3'd0) begin
                                cmd      <= rx_shift[7:4];
                                param_0  <= rx_shift[3:0];
                                byte_cnt <= 3'd1;
                            end else begin
                                param_1   <= rx_shift[7:4];
                                param_2   <= rx_shift[3:0];
                                byte_cnt  <= 3'd0;
                                cmd_valid <= 1'b1;
                                state     <= S_WAIT_EXEC;
                            end
                        end else begin
                            bit_cnt <= bit_cnt + 6'd1;
                        end
                    end
                end

                // -------------------------------------------------------------
                // Hold cmd/param_0..2 steady until brains pulses cmd_done
                // -------------------------------------------------------------
                S_WAIT_EXEC: begin
                    spi_sclk <= 1'b0; // Pause SPI clock; CS# stays low
                    if (jump_req) begin
                        cmd_valid   <= 1'b0;
                        spi_cs_n    <= 1'b1;
                        target_addr <= jump_addr;
                        state       <= S_JUMP_CS_HI;
                    end else if (cmd_done) begin
                        cmd_valid <= 1'b0;
                        state     <= S_READ_INST; // Fetch next sequential 2 bytes
                    end
                end

                default: state <= S_INIT_META;
            endcase
        end
    end

endmodule