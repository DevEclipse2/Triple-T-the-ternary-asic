`default_nettype none

//separates clock domains, and does some conversion on the side
//basically blackwall
module clock_addr_wall (
    input  wire        clk,             // 50 MHz master clock
    input  wire        rst_n,

    // External Asynchronous Control Inputs (from ui_in)
    input  wire        ui0_raw,         // Pure Interface Mode switch (1 = Pure IF)
    input  wire        ui1_raw,         // Pure IF Host Handshake
    input  wire        ui5_raw,         // Parallel Bus Data Ready strobe (alternate bank mapping)

    // Clean Synchronized Clocks / Resets / Handshakes
    output wire        sys_rst_n,       // Async-assert, sync-deassert reset
    // output wire        core_ce,         // quartered clock frequency (25% duty cycle)
    output wire        clk_div4,        // 50% duty-cycle 12.5 MHz square wave (uo_0 , for the octalram's benefit)
    output wire        pure_if_mode,    // Synchronized ui_0
    output wire        host_hsk_sync,   // Synchronized ui_1 level (4-phase handshake)
    output wire        bus_rdy_sync,    // Synchronized ui_5 level (alt bank mapping in standalone)
    output wire        bus_rdy_rise,    // 1-cycle rising-edge pulse on ui_5 (part of bank in standalone, which is auto configured)

    // Shared 12-Trit -> 20-Bit Converter (feeds Flash directly & latches PSRAM base)
    input  wire [23:0] base_addr_12t,   // 12-trit register from brains_core (latched)
    input  wire        latch_psram_base,// 1-cycle strobe on core_ce (1-param 1100)
    input  wire [7:0]  offset_addr_4t,  // 4-trit register from brains_core (2-param 1001)
    input  wire [2:0]  flash_stride,    // stride for 12 trit pc read hops (to maximise utils)

    output wire [19:0] bin_addr_20b,    // Raw 12-trit -> 20-bit unsigned binary (0..531440)
    output wire [23:0] psram_addr_24b,  // Linear 16-trit (base*81 + offset)[23:0]
    output reg  [23:0] flash_addr_24b,  // Stride-shifted 24-bit SPI 0 Flash byte address

    output wire core_ce_brains, // quartered clock frequency (25% duty cycle)
    output wire core_ce_bridge, // safetied
    output wire sclk_phase
);

    //local synchronous reset provider
    reg [1:0] rst_sync;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) rst_sync <= 2'b00;
        else        rst_sync <= {rst_sync[0], 1'b1};
    end
    assign sys_rst_n = rst_sync[1];

    //clock divider
    reg [1:0] div_cnt;
    always @(posedge clk) begin
        if (!sys_rst_n) div_cnt <= 2'd0;
        else            div_cnt <= div_cnt + 2'd1;
    end
    assign clk_div4 = div_cnt[1];
    assign sclk_phase = div_cnt[0]; // 25 MHz shared phase for parallel QSPI0/QSPI1/SPI1
    (* keep = "true" *) reg core_ce_brains_r;
    (* keep = "true" *) reg core_ce_bridge_r;

    always @(posedge clk) begin
        if (!sys_rst_n) begin
            core_ce_brains_r <= 1'b0;
            core_ce_bridge_r <= 1'b0;
        end else begin
            core_ce_brains_r <= (div_cnt == 2'd2);
            core_ce_bridge_r <= (div_cnt == 2'd2);
        end
    end

    assign core_ce_brains = core_ce_brains_r;
    assign core_ce_bridge = core_ce_bridge_r;


    //synced samplers
    reg [1:0] sync_ui0;
    reg [1:0] sync_ui1;
    reg [2:0] sync_ui5;

    always @(posedge clk) begin
        if (!sys_rst_n) begin
            sync_ui0 <= 2'b00;
            sync_ui1 <= 2'b00;
            sync_ui5 <= 3'b000;
        end else begin
            sync_ui0 <= {sync_ui0[0], ui0_raw};
            sync_ui1 <= {sync_ui1[0], ui1_raw};
            sync_ui5 <= {sync_ui5[1:0], ui5_raw};
        end
    end

    assign pure_if_mode  = sync_ui0[1];
    assign host_hsk_sync = sync_ui1[1];
    assign bus_rdy_sync  = sync_ui5[1];
    assign bus_rdy_rise  = sync_ui5[1] & ~sync_ui5[2];


    //4 trit to 7 bit binary
    function [6:0] trit4_to_u7;
        input [7:0] t4;
        reg [1:0] u0, u1, u2, u3;
        reg [3:0] t01, t23;
        begin
            u0  = {~t4[1] & t4[0], t4[1]};
            u1  = {~t4[3] & t4[2], t4[3]};
            u2  = {~t4[5] & t4[4], t4[5]};
            u3  = {~t4[7] & t4[6], t4[7]};

            t01 = {2'b00, u0} + {2'b00, u1} + {1'b0, u1, 1'b0};
            t23 = {2'b00, u2} + {2'b00, u3} + {1'b0, u3, 1'b0};

            trit4_to_u7 = {3'b000, t01} + {3'b000, t23} + {t23, 3'b000};
        end
    endfunction

    //12 to 20 bit address thing
    wire [6:0] c0 = trit4_to_u7(base_addr_12t[7:0]);
    wire [6:0] c1 = trit4_to_u7(base_addr_12t[15:8]);
    wire [6:0] c2 = trit4_to_u7(base_addr_12t[23:16]);

    wire [12:0] h_step1 = {c2, 6'b000000}
                        + {2'b00, c2, 4'b0000}
                        + {6'b000000, c2}
                        + {6'b000000, c1};

    assign bin_addr_20b = {1'b0, h_step1, 6'b000000}
                        + {3'b000, h_step1, 4'b0000}
                        + {7'b0000000, h_step1}
                        + {13'b0000000000000, c0};


//latching larger 12 trits means leaner and meaner linear memory read operations
    reg [19:0] psram_base_bin20;
    always @(posedge clk) begin
        if (!sys_rst_n)
            psram_base_bin20 <= 20'd0;
        else if (core_ce_bridge && latch_psram_base)
            psram_base_bin20 <= bin_addr_20b;
    end

    wire [6:0] offset_u7 = trit4_to_u7(offset_addr_4t);

    //extract low 24 bits of psram to be useful data
    assign psram_addr_24b = {psram_base_bin20[17:0], 6'b000000}
                          + {psram_base_bin20[19:0], 4'b0000}
                          + {4'b0000, psram_base_bin20}
                          + {17'd0, offset_u7};


//flash address mapper, reuses converted 24 bit thingy, with the step from flash stride
    always @(*) begin
        case (flash_stride)
            3'd0:    flash_addr_24b = {4'b0000, bin_addr_20b};
            3'd1:    flash_addr_24b = {3'b000,  bin_addr_20b, 1'b0};
            3'd2:    flash_addr_24b = {2'b00,   bin_addr_20b, 2'b00};
            3'd3:    flash_addr_24b = {1'b0,    bin_addr_20b, 3'b000};
            3'd4:    flash_addr_24b = {         bin_addr_20b, 4'b0000};
            default: flash_addr_24b = {4'b0000, bin_addr_20b};
        endcase
    end

endmodule