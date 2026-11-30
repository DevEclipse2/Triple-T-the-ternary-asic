`default_nettype none

module spi0_flash_ctrl (
    input  wire        clk,             // 50 MHz master clock (SCLK = 25 MHz)
    input  wire        rst_n,           // Synchronous active-low reset
    input  wire        enable,          // 1 = Standalone Flash mode, 0 = Pure IF (parked)

    //control from bridge
    input  wire        jump_req,        // 1-cycle pulse to jump to jump_addr
    input  wire [23:0] jump_addr,       // 24-bit byte address from clock_addr_wall
    input  wire        byte_req,        // 1-cycle pulse to clock in next sequential byte
    output wire [7:0]  byte_data,       // Valid when byte_valid pulses
    output reg         byte_valid,      // 1-cycle pulse
    output wire        busy,            // 1 = booting, jumping, or clocking a byte

    //meta data(latched from 0x000000)
    output reg  [2:0]  meta_stride,     // Byte 1[2:0] -> flash_stride in clock_addr_wall
    output reg         meta_valid,      // High once 6-byte header + initial jump complete

    //the actual pins(Mode 0: CPOL=0, CPHA=0)
    //these guys cannot be muxed cause why would you want to remove your own bios?
    output reg         spi_cs_n,
    output reg         spi_sclk,
    output wire        spi_mosi,
    input  wire        spi_miso
);

    localparam [2:0]
        S_PARKED      = 3'd0,
        S_CS_LOW      = 3'd1,
        S_SEND_CMD    = 3'd2,
        S_READ_META   = 3'd3,
        S_JUMP_CS_HI  = 3'd4,
        S_IDLE_STREAM = 3'd5,
        S_READ_BYTE   = 3'd6;

    reg [2:0]  state;
    reg [23:0] shift_reg;    //Shared: TX addr, boot jump addr, and RX byte
    reg [4:0]  bit_cnt;      //0..31 for CMD+ADDR, 0..7 for RX bytes
    reg [2:0]  byte_cnt;     //0..5 for 6-byte boot metadata header
    reg        reading_meta;

    // 8'h03 = 8'b0000_0011 -> high only on bit_cnt 6 & 7 (zero opcode FFs)
    assign spi_mosi  = (state == S_SEND_CMD) ?
                       ((bit_cnt < 5'd8) ? (bit_cnt[2:0] >= 3'd6) : shift_reg[23]) : 1'b0;
    assign byte_data = shift_reg[7:0];
    assign busy      = (state != S_IDLE_STREAM);

    always @(posedge clk) begin
        if (!rst_n) begin
            state        <= S_PARKED;
            shift_reg    <= 24'h000000;
            bit_cnt      <= 5'd0;
            byte_cnt     <= 3'd0;
            reading_meta <= 1'b1;
            meta_stride  <= 3'd0;
            meta_valid   <= 1'b0;
            byte_valid   <= 1'b0;
            spi_cs_n     <= 1'b1;
            spi_sclk     <= 1'b0;
        end else begin
            byte_valid <= 1'b0;

            if (!enable) begin
                state    <= S_PARKED;
                spi_cs_n <= 1'b1;
                spi_sclk <= 1'b0;
            end else begin
                case (state)
                    // Start boot read from 0x000000 once enabled
                    S_PARKED: begin
                        shift_reg    <= 24'h000000;
                        reading_meta <= 1'b1;
                        meta_valid   <= 1'b0;
                        spi_cs_n     <= 1'b1;
                        spi_sclk     <= 1'b0;
                        state        <= S_CS_LOW;
                    end
                    //assert CS# low (20 ns setup before first SCLK rise)
                    S_CS_LOW: begin
                        spi_cs_n <= 1'b0;
                        spi_sclk <= 1'b0;
                        bit_cnt  <= 5'd0;
                        byte_cnt <= 3'd0;
                        state    <= S_SEND_CMD;
                    end
                    //shift out {8'h03, shift_reg[23:0]} at 25 MHz
                    S_SEND_CMD: begin
                        if (!spi_sclk) begin
                            spi_sclk <= 1'b1;
                        end else begin
                            spi_sclk <= 1'b0;
                            if (bit_cnt >= 5'd8)
                                shift_reg <= {shift_reg[22:0], 1'b0};
                            if (bit_cnt == 5'd31) begin
                                bit_cnt <= 5'd0;
                                state   <= reading_meta ? S_READ_META : S_IDLE_STREAM;
                            end else begin
                                bit_cnt <= bit_cnt + 5'd1;
                            end
                        end
                    end

                    // Read 6-byte header: [0]=size(skip), [1]=stride, [2..4]=start_addr, [5]=rsvd
                    S_READ_META: begin
                        if (!spi_sclk) begin
                            spi_sclk <= 1'b1;
                            // Preserve shift_reg[23:0] (start_addr) during reserved Byte 5
                            if (byte_cnt != 3'd5)
                                shift_reg <= {shift_reg[22:0], spi_miso};
                        end else begin
                            spi_sclk <= 1'b0;
                            if (bit_cnt[2:0] == 3'd7) begin
                                bit_cnt <= 5'd0;
                                if (byte_cnt == 3'd1)
                                    meta_stride <= shift_reg[2:0];
                                if (byte_cnt == 3'd5) begin
                                    reading_meta <= 1'b0;
                                    meta_valid   <= 1'b1;
                                    spi_cs_n     <= 1'b1; //end header read
                                    state        <= S_JUMP_CS_HI;
                                end else begin
                                    byte_cnt <= byte_cnt + 3'd1;
                                end
                            end else begin
                                bit_cnt <= bit_cnt + 5'd1;
                            end
                        end
                    end

                    // 1-cycle CS# high gap (40 ns total with S_CS_LOW) before jump
                    S_JUMP_CS_HI: begin
                        spi_cs_n <= 1'b1;
                        spi_sclk <= 1'b0;
                        state    <= S_CS_LOW;
                    end

                    // Streaming idle: CS# stays low, SCLK paused
                    S_IDLE_STREAM: begin
                        spi_sclk <= 1'b0;
                        if (jump_req) begin
                            spi_cs_n  <= 1'b1;
                            shift_reg <= jump_addr;
                            state     <= S_JUMP_CS_HI;
                        end else if (byte_req) begin
                            bit_cnt <= 5'd0;
                            state   <= S_READ_BYTE;
                        end
                    end

                    // Clock in 1 sequential byte at 25 MHz
                    S_READ_BYTE: begin
                        if (!spi_sclk) begin
                            spi_sclk  <= 1'b1;
                            shift_reg <= {shift_reg[22:0], spi_miso};
                        end else begin
                            spi_sclk <= 1'b0;
                            if (bit_cnt[2:0] == 3'd7) begin
                                byte_valid <= 1'b1;
                                state      <= S_IDLE_STREAM;
                            end else begin
                                bit_cnt <= bit_cnt + 5'd1;
                            end
                        end
                    end

                    default: state <= S_PARKED;
                endcase
            end
        end
    end

endmodule