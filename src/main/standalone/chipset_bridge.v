`default_nettype none

module chipset_bridge (
    input  wire        clk,              // 50 MHz master clock
    input  wire        rst_n,            // Synchronized sys_rst_n (synchronous reset)
    input  wire        core_ce,          // 12.5 MHz enable from clock_addr_wall

    // Pure Interface Mode (ui_0 = 1)
    input  wire        pure_if_mode,
    input  wire        host_hsk_sync,    // Synchronized ui_1
    input  wire [7:0]  pif_uio_in,
    output reg         pif_hsk_out,      // -> uo_0
    output reg  [7:0]  pif_uio_out,
    output reg         pif_uio_oe,

    // Parallel Bus -> Staging Buffer Write (from pin_gpio_mux)
    input  wire        bus_stg_we,
    input  wire [3:0]  bus_stg_addr,
    input  wire [15:0] bus_stg_wdata,

    // Pin Modes & GPIO Control (to/from pin_gpio_mux)
    output reg         mode_set_en,
    output reg  [3:0]  mode_set_val,
    output reg         gpio_op_en,
    output reg         gpio_is_set,
    output reg  [3:0]  gpio_pin_idx,
    output reg         gpio_wr_bit,
    input  wire        gpio_rd_bit,

    // Address Wall Interface (clock_addr_wall)
    output reg         latch_psram_base, // 1-param 1100
    input wire  [19:0] bin_addr_20b,
    input  wire [23:0] psram_addr_24b,
    input  wire [23:0] flash_addr_24b,

    // Brains Direct Command & Sideband Interface
    output reg  [3:0]  br_cmd,
    output reg  [3:0]  br_p0,
    output reg  [3:0]  br_p1,
    output reg  [3:0]  br_p2,
    output reg         br_cmd_valid,
    input  wire        br_cmd_done,

    output reg  [3:0]  sb_rd_12t_addr_a,
    input  wire [23:0] sb_rd_12t_data_a,
    output reg  [2:0]  sb_rd_4t_addr,
    output reg         sb_rd_4t_use_mask,
    input  wire [7:0]  sb_rd_4t_data,
    output reg  [2:0]  sb_rd_1t_addr,
    output reg         sb_rd_1t_use_mask,
    input  wire [1:0]  sb_rd_1t_data,

    output reg         sb_wr_12t_en,
    output reg  [3:0]  sb_wr_12t_addr,
    output reg  [23:0] sb_wr_12t_data,
    output reg         sb_wr_1t_en,
    output reg  [2:0]  sb_wr_1t_addr,
    output reg  [1:0]  sb_wr_1t_data,
    output reg         sb_pc_push_jump,
    output reg         sb_pc_pop,
    output reg         sb_pc_load,
    output reg         sb_pc_inc,

    // SPI 0 Boot Flash (Device 4)
    output reg         flash_jump_req,
    output wire [23:0] flash_jump_addr,
    output reg         flash_byte_req,
    input  wire [7:0]  flash_byte_data,
    input  wire        flash_byte_valid,
    input  wire        flash_busy,
    input  wire        meta_valid,

    // OSPI OctalRAM (Device 3)
    output reg         opi_req,
    output reg         opi_rw,
    output reg         opi_short_2b,
    output wire [23:0] opi_addr,
    output reg  [47:0] opi_wdata,
    input  wire [47:0] opi_rdata,
    input  wire        opi_done,
    input  wire [2:0]  opi_status,

    // QSPI 0 (Device 1)
    output reg         q0_latch_en,
    output wire [15:0] q0_latch_data,
    output wire [2:0]  q0_latch_nibs,
    output reg         q0_tx_start,
    output reg         q0_rx_start,
    output reg         q0_clr_rdy,
    input  wire        q0_busy,
    input  wire        q0_ready,
    input  wire [15:0] q0_rx_data,

    // QSPI 1 (Device 2)
    output reg         q1_latch_en,
    output wire [15:0] q1_latch_data,
    output wire [2:0]  q1_latch_nibs,
    output reg         q1_tx_start,
    output reg         q1_rx_start,
    output reg         q1_clr_rdy,
    input  wire        q1_busy,
    input  wire        q1_ready,
    input  wire [15:0] q1_rx_data,

    // SPI 1 (Device 0)
    output reg         s1_latch_en,
    output wire [15:0] s1_latch_data,
    output wire [4:0]  s1_latch_bits,
    output reg         s1_tx_start,
    output reg         s1_rx_start,
    output reg         s1_clr_rdy,
    input  wire        s1_busy,
    input  wire        s1_ready,
    input  wire [15:0] s1_rx_data,

    output reg         alt_bank
);

    // 16 x 16-bit Staging Buffer (32 bytes)
    reg [15:0] staging_buf [0:15];

    // Shared Serial IO Latch Bus (saves 39 FFs while keeping QSPI0/QSPI1/SPI1 concurrent)
    reg [15:0] io_latch_data;
    reg [2:0]  q_latch_nibs;
    reg        s1_latch_16b;

    assign q0_latch_data = io_latch_data;
    assign q1_latch_data = io_latch_data;
    assign s1_latch_data = io_latch_data;
    assign q0_latch_nibs = q_latch_nibs;
    assign q1_latch_nibs = q_latch_nibs;
    assign s1_latch_bits = s1_latch_16b ? 5'd16 : 5'd4;

    assign flash_jump_addr = flash_addr_24b;
    reg burst_from_opi;

    localparam [2:0]
        DEV_SPI1    = 3'd0,
        DEV_QSPI0   = 3'd1,
        DEV_QSPI1   = 3'd2,
        DEV_OSPI    = 3'd3,
        DEV_FLASH   = 3'd4,
        DEV_STAGING = 3'd5;

    reg [2:0] intake_src;
    reg [2:0] saved_intake_src;
    reg [3:0] stg_idx;
    reg       stg_lo_pending; // 1 = second 0-param op packed in lower byte of staging_buf

    // Sticky OSPI ready flag
    reg opi_rdy_sticky;
    reg opi_clr_rdy;
    always @(posedge clk) begin
        if (!rst_n)           opi_rdy_sticky <= 1'b0;
        else if (opi_req)     opi_rdy_sticky <= 1'b0;
        else if (opi_done)    opi_rdy_sticky <= 1'b1;
        else if (opi_clr_rdy) opi_rdy_sticky <= 1'b0;
    end

    // NTI simulators (used for SPI/QSPI)
    function [11:0] t12_to_b12;
        input [23:0] v;
        integer k;
        begin
            for (k = 0; k < 12; k = k + 1)
                t12_to_b12[k] = (~v[k*2+1] & v[k*2]);
        end
    endfunction

    function [3:0] t4_to_b4;
        input [7:0] v;
        begin
            t4_to_b4 = {(~v[7]&v[6]), (~v[5]&v[4]), (~v[3]&v[2]), (~v[1]&v[0])};
        end
    endfunction

    // Bridge FSM States
    localparam [3:0]
        B_WAIT_BOOT   = 4'd0,
        B_FETCH_WORD  = 4'd1,
        B_DECODE      = 4'd2,
        B_WAIT_BRAINS = 4'd3,
        B_FETCH_IMM   = 4'd4,
        B_WAIT_CE     = 4'd5,
        B_WAIT_DEV    = 4'd6,
        B_OPI_RD_WAIT = 4'd7,
        B_REG_WR2     = 4'd8,
        B_OPI_REFRESH = 4'd9,
        B_PIF_TX      = 4'd10,
        B_STG_BURST   = 4'd11;

    reg [3:0]  bstate;
    reg [1:0]  sub_st;        // Byte / handshake / burst read sub-state
    reg [1:0]  imm_target;    // 0=12t reg, 1=qspi0 16b, 2=qspi1 16b
    reg [3:0]  wait_sel;
    reg        opi_rd_to_reg; // 0 = save to staging_buf, 1 = write to brains reg[p1], reg[p2]
    reg [3:0]  ref_cnt;
    reg [2:0]  pif_byte_cnt;  // 0..5 for Pure IF 6-byte TX
    reg [1:0]  stg_burst_cnt;

    // Catch bridge opcodes before they hit the brains
    reg [2:0] skip_cnt;
    reg [2:0] rx_to_stg;         // [0]=SPI1, [1]=QSPI0, [2]=QSPI1 (supports parallel non-blocking RX)
    reg [3:0] rx_stg_addr_s1, rx_stg_addr_q0, rx_stg_addr_q1;
    reg [3:0] stg_dest_addr;     // Staging destination for OSPI->staging burst
    reg       opi_use_direct;    // 1 = {4'd0, bin_addr_20b}, 0 = psram_addr_24b
    reg       pc_inc_to_decode;  // Distinguishes B_FETCH_WORD vs B_FETCH_IMM return from B_WAIT_CE

    assign opi_addr = opi_use_direct ? {4'd0, bin_addr_20b} : psram_addr_24b;

    wire is_alt_bridge = alt_bank && (
        br_cmd == 4'b1100 || br_cmd == 4'b1101 || br_cmd == 4'b1110 || br_cmd == 4'b1111
    );

    wire is_bridge_op = is_alt_bridge || (!alt_bank && (
        (br_cmd == 4'b0000 && (br_p0 == 4'b0100 || br_p0 == 4'b1001 || br_p0 == 4'b1110 || br_p0 == 4'b1111)) ||
        (br_cmd == 4'b0001 && (br_p0 == 4'b0100 || br_p0 == 4'b1001 || br_p0 == 4'b1010 ||
                               br_p0 == 4'b1011 || br_p0 == 4'b1100 || br_p0 == 4'b1101 ||
                               br_p0 == 4'b1110 || br_p0 == 4'b1111)) ||
        (br_cmd == 4'b0010 && (br_p0 == 4'b1000 || br_p0 == 4'b1001 || br_p0 == 4'b1010 ||
                               br_p0 == 4'b1011)) ||
        (br_cmd == 4'b0111 || br_cmd == 4'b1101 || br_cmd == 4'b1110 || br_cmd == 4'b1111)));

    // Shared serial RX mux for B_FETCH_IMM (SPI1 / QSPI0 / QSPI1)
    wire        sio_imm_busy  = (intake_src == DEV_SPI1) ? s1_busy    :
                                (intake_src == DEV_QSPI0) ? q0_busy   : q1_busy;
    wire        sio_imm_ready = (intake_src == DEV_SPI1) ? s1_ready   :
                                (intake_src == DEV_QSPI0) ? q0_ready  : q1_ready;
    wire [15:0] sio_imm_rdata = (intake_src == DEV_SPI1) ? s1_rx_data :
                                (intake_src == DEV_QSPI0) ? q0_rx_data: q1_rx_data;

    // Single Shared Staging Buffer Read Port (1x 16:1 MUX instead of 3x)
    reg [3:0] stg_raddr;
    always @(*) begin
        stg_raddr = stg_idx;
        case (bstate)
            B_FETCH_WORD: stg_raddr = stg_idx;
            B_DECODE: begin
                if (alt_bank && br_cmd == 4'b1101)
                    stg_raddr = br_p1 + {2'b00, sub_st};
                else if (!alt_bank && br_cmd == 4'b0010 && br_p0 == 4'b1000)
                    stg_raddr = br_p2;
                else if (!alt_bank && br_cmd == 4'b0010 && br_p0 == 4'b1001)
                    stg_raddr = br_p2 + {2'b00, sub_st};
                else if (!alt_bank && br_cmd == 4'b1101)
                    stg_raddr = br_p0 + {2'b00, sub_st};
            end
            B_FETCH_IMM: stg_raddr = stg_idx + {2'b00, sub_st};
            B_REG_WR2:   stg_raddr = br_p0 + (sub_st[0] ? 4'd2 : 4'd1);
            default:     stg_raddr = stg_idx;
        endcase
    end
    wire [15:0] stg_rdata = staging_buf[stg_raddr];

    // Combinational Sideband Read Address Routing (Single 12t Read Port)
    always @(*) begin
        sb_rd_12t_addr_a  = 4'd0;
        sb_rd_4t_addr     = 3'd0;
        sb_rd_4t_use_mask = 1'b0;
        sb_rd_1t_addr     = 3'd0;
        sb_rd_1t_use_mask = 1'b0;

        if ((bstate == B_FETCH_WORD || bstate == B_FETCH_IMM) && intake_src == DEV_OSPI) begin
            sb_rd_12t_addr_a = 4'd5; // PC for DEV_OSPI streaming
        end else begin
            case (br_cmd)
                4'b0000: if (br_p0 == 4'b0100) sb_rd_12t_addr_a = 4'd0;
                4'b0001: sb_rd_12t_addr_a = br_p1;
                4'b0010: begin
                    sb_rd_12t_addr_a = br_p2;
                    sb_rd_4t_addr    = (br_p0 == 4'b1001) ? br_p1[3:1] : br_p2[3:1];
                    sb_rd_1t_addr    = br_p2[3:1];
                end
                4'b0111: begin
                    sb_rd_1t_addr     = br_p0[3:1];
                    sb_rd_1t_use_mask = br_p0[0];
                    sb_rd_12t_addr_a  = (sb_rd_1t_data == 2'b00) ? br_p2 : br_p1;
                end
                4'b1100: if (alt_bank) sb_rd_1t_addr = br_p0[3:1];
                4'b1101: if (alt_bank) sb_rd_12t_addr_a = br_p0;
                4'b1110: begin
                    if (alt_bank) begin
                        sb_rd_12t_addr_a = br_p0;
                    end else begin
                        sb_rd_4t_addr    = br_p0[3:1];
                        sb_rd_12t_addr_a = (sub_st < 2'd2) ? br_p1 : br_p2;
                    end
                end
                4'b1111: begin
                    if (alt_bank) begin
                        sb_rd_12t_addr_a = (sub_st <= 2'd1) ? br_p1 :
                                           (sub_st == 2'd2) ? br_p2 : br_p0;
                    end else if (bstate == B_STG_BURST) begin
                        sb_rd_12t_addr_a = br_p2;
                    end else if (bstate == B_PIF_TX) begin
                        sb_rd_12t_addr_a = (pif_byte_cnt < 3'd3) ? br_p1 : br_p2;
                    end else begin
                        sb_rd_12t_addr_a = br_p1;
                    end
                end
                default: ;
            endcase
        end
    end

    // Synchronous Reset Main FSM
    always @(posedge clk) begin
        if (!rst_n) begin
            bstate           <= B_WAIT_BOOT;
            intake_src       <= DEV_FLASH;
            alt_bank         <= 1'b0;
            saved_intake_src <= DEV_FLASH;
            stg_idx          <= 4'd0;
            stg_lo_pending   <= 1'b0;
            sub_st           <= 2'd0;
            imm_target       <= 2'd0;
            wait_sel         <= 4'd0;
            rx_to_stg        <= 3'b000;
            skip_cnt         <= 3'd0;
            rx_stg_addr_s1   <= 4'd0;
            rx_stg_addr_q0   <= 4'd0;
            rx_stg_addr_q1   <= 4'd0;
            stg_dest_addr    <= 4'd0;
            opi_use_direct   <= 1'b0;
            pc_inc_to_decode <= 1'b0;
            burst_from_opi   <= 1'b0;
            opi_rd_to_reg    <= 1'b0;
            ref_cnt          <= 4'd0;
            pif_byte_cnt     <= 3'd0;
            pif_hsk_out      <= 1'b0;
            pif_uio_out      <= 8'd0;
            pif_uio_oe       <= 1'b0;
            mode_set_en      <= 1'b0;
            mode_set_val     <= 4'd0;
            gpio_op_en       <= 1'b0;
            gpio_is_set      <= 1'b0;
            gpio_pin_idx     <= 4'd0;
            gpio_wr_bit      <= 1'b0;
            latch_psram_base <= 1'b0;
            stg_burst_cnt    <= 2'b0;
            br_cmd           <= 4'd0;
            br_p0            <= 4'd0;
            br_p1            <= 4'd0;
            br_p2            <= 4'd0;
            br_cmd_valid     <= 1'b0;
            sb_wr_12t_en     <= 1'b0;
            sb_wr_12t_addr   <= 4'd0;
            sb_wr_12t_data   <= 24'hAAAAAA;
            sb_wr_1t_en      <= 1'b0;
            sb_wr_1t_addr    <= 3'd0;
            sb_wr_1t_data    <= 2'b10;
            sb_pc_push_jump  <= 1'b0;
            sb_pc_pop        <= 1'b0;
            sb_pc_load       <= 1'b0;
            sb_pc_inc        <= 1'b0;
            flash_jump_req   <= 1'b0;
            flash_byte_req   <= 1'b0;
            opi_req          <= 1'b0;
            opi_rw           <= 1'b0;
            opi_short_2b     <= 1'b0;
            opi_wdata        <= 48'd0;
            opi_clr_rdy      <= 1'b0;
            io_latch_data    <= 16'd0;
            q_latch_nibs     <= 3'd4;
            s1_latch_16b     <= 1'b1;
            q0_latch_en <= 1'b0; q0_tx_start <= 1'b0; q0_rx_start <= 1'b0; q0_clr_rdy <= 1'b0;
            q1_latch_en <= 1'b0; q1_tx_start <= 1'b0; q1_rx_start <= 1'b0; q1_clr_rdy <= 1'b0;
            s1_latch_en <= 1'b0; s1_tx_start <= 1'b0; s1_rx_start <= 1'b0; s1_clr_rdy <= 1'b0;
        end else begin
            // Clear 1-cycle 50 MHz control pulses
            mode_set_en    <= 1'b0;
            gpio_op_en     <= 1'b0;
            flash_jump_req <= 1'b0;
            flash_byte_req <= 1'b0;
            opi_clr_rdy    <= 1'b0;
            q0_latch_en <= 1'b0; q0_tx_start <= 1'b0; q0_rx_start <= 1'b0; q0_clr_rdy <= 1'b0;
            q1_latch_en <= 1'b0; q1_tx_start <= 1'b0; q1_rx_start <= 1'b0; q1_clr_rdy <= 1'b0;
            s1_latch_en <= 1'b0; s1_tx_start <= 1'b0; s1_rx_start <= 1'b0; s1_clr_rdy <= 1'b0;
            if (opi_status[0]) opi_req <= 1'b0;

            // Parallel Bus Staging Write has priority (stalls bridge FSM 1 clock)
            if (bus_stg_we) begin
                staging_buf[bus_stg_addr] <= bus_stg_wdata;
            end

                case (bstate)
                    // ---------------------------------------------------------
                    // Wait for SPI 0 Boot Metadata (bypassed in Pure IF mode)
                    // ---------------------------------------------------------
                    B_WAIT_BOOT: begin
                        if (pure_if_mode || (meta_valid && !flash_busy)) begin
                            sub_st <= 2'd0;
                            bstate <= B_FETCH_WORD;
                        end
                    end

                    // ---------------------------------------------------------
                    // Fetch Next 16-Bit Instruction (or 2nd Packed 0-Param Op)
                    // ---------------------------------------------------------
                    B_FETCH_WORD: begin
                        if (pure_if_mode) begin
                            pif_uio_oe <= 1'b0;
                            case (sub_st)
                                2'd0: if (host_hsk_sync) begin
                                    {br_cmd, br_p0} <= pif_uio_in;
                                    pif_hsk_out     <= 1'b1;
                                    sub_st          <= 2'd1;
                                end
                                2'd1: if (!host_hsk_sync) begin
                                    pif_hsk_out <= 1'b0;
                                    sub_st      <= 2'd2;
                                end
                                2'd2: if (host_hsk_sync) begin
                                    {br_p1, br_p2} <= pif_uio_in;
                                    pif_hsk_out    <= 1'b1;
                                    sub_st         <= 2'd3;
                                end
                                2'd3: if (!host_hsk_sync) begin
                                    pif_hsk_out <= 1'b0;
                                    sub_st      <= 2'd0;
                                    bstate      <= B_DECODE;
                                end
                            endcase
                        end else begin
                            case (intake_src)
                                DEV_STAGING: begin
                                    if (stg_lo_pending) begin
                                        stg_lo_pending <= 1'b0;
                                        stg_idx        <= stg_idx + 4'd1;
                                        if (stg_rdata[7:4] == 4'b0000) begin
                                            br_cmd <= 4'b0000;
                                            br_p0  <= stg_rdata[3:0];
                                            br_p1  <= 4'd0;
                                            br_p2  <= 4'd0;
                                        end else begin
                                            br_cmd <= 4'b0001;
                                            br_p0  <= stg_rdata[7:4];
                                            br_p1  <= stg_rdata[3:0];
                                            br_p2  <= 4'd0;
                                        end
                                        bstate <= B_DECODE;
                                    end else begin
                                        {br_cmd, br_p0, br_p1, br_p2} <= stg_rdata;
                                        if (stg_rdata[15:12] == 4'b0000 && stg_rdata[7:0] != 8'h00)
                                            stg_lo_pending <= 1'b1;
                                        else
                                            stg_idx <= stg_idx + 4'd1;
                                        bstate <= B_DECODE;
                                    end
                                end

                                DEV_FLASH: begin
                                    if (sub_st == 2'd0 && !flash_busy) begin
                                        flash_byte_req <= 1'b1;
                                        sub_st         <= 2'd1;
                                    end else if (sub_st == 2'd1 && flash_byte_valid) begin
                                        {br_cmd, br_p0} <= flash_byte_data;
                                        flash_byte_req  <= 1'b1;
                                        sub_st          <= 2'd2;
                                    end else if (sub_st == 2'd2 && flash_byte_valid) begin
                                        {br_p1, br_p2} <= flash_byte_data;
                                        sub_st         <= 2'd0;
                                        bstate         <= B_DECODE;
                                    end
                                end

                                DEV_QSPI0: begin
                                    if (sub_st == 2'd0 && !q0_busy) begin q0_rx_start <= 1'b1; sub_st <= 2'd1; end
                                    else if (sub_st == 2'd1 && q0_ready) begin
                                        {br_cmd, br_p0, br_p1, br_p2} <= q0_rx_data;
                                        q0_clr_rdy <= 1'b1; sub_st <= 2'd0; bstate <= B_DECODE;
                                    end
                                end

                                DEV_QSPI1: begin
                                    if (sub_st == 2'd0 && !q1_busy) begin q1_rx_start <= 1'b1; sub_st <= 2'd1; end
                                    else if (sub_st == 2'd1 && q1_ready) begin
                                        {br_cmd, br_p0, br_p1, br_p2} <= q1_rx_data;
                                        q1_clr_rdy <= 1'b1; sub_st <= 2'd0; bstate <= B_DECODE;
                                    end
                                end

                                DEV_SPI1: begin
                                    if (sub_st == 2'd0 && !s1_busy) begin s1_rx_start <= 1'b1; sub_st <= 2'd1; end
                                    else if (sub_st == 2'd1 && s1_ready) begin
                                        {br_cmd, br_p0, br_p1, br_p2} <= s1_rx_data;
                                        s1_clr_rdy <= 1'b1; sub_st <= 2'd0; bstate <= B_DECODE;
                                    end
                                end

                                // DEV_OSPI: 1 core_ce settle before launching direct-PC read
                                DEV_OSPI: begin
                                    opi_use_direct <= 1'b1;
                                    if (sub_st == 2'd0) begin
                                        if (core_ce) sub_st <= 2'd1;
                                    end else if (sub_st == 2'd1 && !opi_status[0] && core_ce) begin
                                        opi_req <= 1'b1; opi_rw <= 1'b1; opi_short_2b <= 1'b1;
                                        sub_st  <= 2'd2;
                                    end else if (sub_st == 2'd2 && opi_done) begin
                                        {br_cmd, br_p0, br_p1, br_p2} <= opi_rdata[15:0];
                                        sb_pc_inc        <= 1'b1;
                                        pc_inc_to_decode <= 1'b1;
                                        sub_st           <= 2'd0;
                                        bstate           <= B_WAIT_CE;
                                    end
                                end

                                default: begin
                                    intake_src     <= DEV_FLASH;
                                    stg_lo_pending <= 1'b0;
                                    sub_st         <= 2'd0;
                                end
                            endcase
                        end
                    end

                    // ---------------------------------------------------------
                    // Decode: Intercept Chipset Ops or Dispatch to Brains
                    // ---------------------------------------------------------
                    // ---------------------------------------------------------
                    // Decode: Skip, Intercept Chipset/Alt Ops, or Dispatch to Brains
                    // ---------------------------------------------------------
                    B_DECODE: begin
                        if (skip_cnt != 3'd0) begin
                            skip_cnt <= skip_cnt - 3'd1;
                            alt_bank <= 1'b0;
                            sub_st   <= 2'd0;
                            bstate   <= B_FETCH_WORD;
                        end else if (!is_bridge_op) begin
                            if (core_ce) begin
                                br_cmd_valid <= 1'b1;
                                bstate       <= B_WAIT_BRAINS;
                            end
                        end else if (is_alt_bridge) begin
                            // === ALT-BANK BRIDGE OPS (preceded by 0-param 1111) ===
                            case (br_cmd)
                                // Alt 1100: Conditional Skip
                                // p0 = {addr_1t[2:0], skip_cnt[2]}, p1 = {skip_cnt[1:0], cmp_imm[1:0]}
                                4'b1100: if (core_ce) begin
                                    if (sub_st == 2'd0) begin
                                        sub_st <= 2'd1;
                                    end else begin
                                        if ((br_p1[1:0] == 2'b11 && sb_rd_1t_data != 2'b10) ||
                                            (br_p1[1:0] == sb_rd_1t_data))
                                            skip_cnt <= {br_p0[0], br_p1[3:2]};
                                        sub_st   <= 2'd0;
                                        alt_bank <= 1'b0;
                                        bstate   <= B_FETCH_WORD;
                                    end
                                end

                                // Alt 1101: Direct 12t-addr (reg[p0]) OSPI <-> Staging[p1]
                                // p2[0]: 1=Read, 0=Write; p2[1]: 0=6B (3 entries), 1=2B (1 entry)
                                4'b1101: begin
                                    opi_use_direct <= 1'b1;
                                    if (br_p2[0]) begin // Read
                                        if (sub_st == 2'd0) begin
                                            if (core_ce) sub_st <= 2'd1;
                                        end else if (core_ce && !opi_status[0]) begin
                                            opi_req       <= 1'b1;
                                            opi_rw        <= 1'b1;
                                            opi_short_2b  <= br_p2[1];
                                            opi_rd_to_reg <= 1'b0;
                                            stg_dest_addr <= br_p1;
                                            sub_st        <= 2'd0;
                                            bstate        <= B_OPI_RD_WAIT;
                                        end
                                    end else begin      // Write
                                        if (sub_st == 2'd0) begin
                                            opi_wdata[47:32] <= stg_rdata;
                                            sub_st           <= br_p2[1] ? 2'd3 : 2'd1;
                                        end else if (sub_st == 2'd1) begin
                                            opi_wdata[31:16] <= stg_rdata;
                                            sub_st           <= 2'd2;
                                        end else if (sub_st == 2'd2) begin
                                            opi_wdata[15:0] <= stg_rdata;
                                            sub_st          <= 2'd3;
                                        end else if (opi_req) begin
                                            // Hold 1 cycle so u_opi latches direct addr before alt_bank clears
                                            sub_st   <= 2'd0;
                                            alt_bank <= 1'b0;
                                            bstate   <= B_FETCH_WORD;
                                        end else if (core_ce && !opi_status[0]) begin
                                            opi_req      <= 1'b1;
                                            opi_rw       <= 1'b0;
                                            opi_short_2b <= br_p2[1];
                                        end
                                    end
                                end

                                // Alt 1110: Direct 12t-addr (reg[p0]) OSPI 6B Read -> reg[p1], reg[p2]
                                4'b1110: begin
                                    opi_use_direct <= 1'b1;
                                    if (sub_st == 2'd0) begin
                                        if (core_ce) sub_st <= 2'd1;
                                    end else if (core_ce && !opi_status[0]) begin
                                        opi_req       <= 1'b1;
                                        opi_rw        <= 1'b1;
                                        opi_short_2b  <= 1'b0;
                                        opi_rd_to_reg <= 1'b1;
                                        sub_st        <= 2'd0;
                                        bstate        <= B_OPI_RD_WAIT;
                                    end
                                end

                                // Alt 1111: Direct 12t-addr (reg[p0]) OSPI 6B Write <- reg[p1], reg[p2]
                                4'b1111: begin
                                    opi_use_direct <= 1'b1;
                                    if (opi_req) begin
                                        sub_st   <= 2'd0;
                                        alt_bank <= 1'b0;
                                        bstate   <= B_FETCH_WORD;
                                    end else if (core_ce) begin
                                        case (sub_st)
                                            2'd0: sub_st <= 2'd1; // Settle reg[p1]
                                            2'd1: begin
                                                opi_wdata[47:24] <= (br_p1 == 4'd15) ? 24'hAAAAAA : sb_rd_12t_data_a;
                                                sub_st           <= 2'd2; // Switch read to reg[p2]
                                            end
                                            2'd2: begin
                                                opi_wdata[23:0] <= (br_p2 == 4'd15) ? 24'hAAAAAA :
                                                                   {sb_rd_12t_data_a[7:0], sb_rd_12t_data_a[23:8]};
                                                sub_st          <= 2'd3; // Switch read to addr reg[p0]
                                            end
                                            2'd3: if (!opi_status[0]) begin
                                                opi_req      <= 1'b1;
                                                opi_rw       <= 1'b0;
                                                opi_short_2b <= 1'b0;
                                            end
                                        endcase
                                    end
                                end

                                default: begin
                                    alt_bank <= 1'b0;
                                    sub_st   <= 2'd0;
                                    bstate   <= B_FETCH_WORD;
                                end
                            endcase
                        end else begin
                            // === BANK-0: 0-PARAM ===
                            if (br_cmd == 4'b0000) begin
                                case (br_p0)
                                    4'b0100: begin // End chipset work (pop reg0 -> PC)
                                        if (sub_st == 2'd0) begin
                                            if (core_ce) sub_st <= 2'd1;
                                        end else if (core_ce && (saved_intake_src != DEV_FLASH || !flash_busy)) begin
                                            sb_pc_pop      <= 1'b1;
                                            intake_src     <= saved_intake_src;
                                            stg_lo_pending <= 1'b0;
                                            if (saved_intake_src == DEV_FLASH)
                                                flash_jump_req <= 1'b1;
                                            sub_st <= 2'd0;
                                            bstate <= B_WAIT_CE;
                                        end
                                    end
                                    4'b1001: begin wait_sel <= 4'b0110; bstate <= B_WAIT_DEV; end
                                    4'b1110: begin ref_cnt <= 4'd8; bstate <= B_OPI_REFRESH; end
                                    4'b1111: begin alt_bank <= 1'b1; bstate <= B_FETCH_WORD; end
                                    default: bstate <= B_FETCH_WORD;
                                endcase

                            // === BANK-0: 1-PARAM ===
                            end else if (br_cmd == 4'b0001) begin
                                case (br_p0)
                                    4'b0100: begin
                                        intake_src     <= br_p1[2:0];
                                        stg_lo_pending <= 1'b0;
                                        sub_st         <= 2'd0;
                                        bstate         <= B_FETCH_WORD;
                                    end
                                    4'b1001: begin
                                        imm_target   <= 2'd0;
                                        sub_st       <= 2'd0;
                                        pif_byte_cnt <= 3'd0;
                                        bstate       <= B_FETCH_IMM;
                                    end
                                    4'b1010: begin // SPI 0 stream from 12t reg[p1]
                                        if (sub_st == 2'd0) begin
                                            if (core_ce) sub_st <= 2'd1;
                                        end else if (core_ce && !flash_busy) begin
                                            flash_jump_req <= 1'b1;
                                            sub_st         <= 2'd0;
                                            bstate         <= B_WAIT_CE;
                                        end
                                    end
                                    4'b1011: begin // Wait idle/ready or TX (preserve per-channel rx_to_stg)
                                        case (br_p1)
                                            4'b1010, 4'b1011: begin s1_tx_start <= 1'b1; bstate <= B_FETCH_WORD; end
                                            4'b1100, 4'b1101: begin q0_tx_start <= 1'b1; bstate <= B_FETCH_WORD; end
                                            4'b1110, 4'b1111: begin q1_tx_start <= 1'b1; bstate <= B_FETCH_WORD; end
                                            default: begin wait_sel <= br_p1; bstate <= B_WAIT_DEV; end
                                        endcase
                                    end
                                    4'b1100: begin // Latch 12t reg[p1] as PSRAM base (on core_ce)
                                        if (sub_st == 2'd0) begin
                                            if (core_ce) sub_st <= 2'd1;
                                        end else if (core_ce) begin
                                            latch_psram_base <= 1'b1;
                                            sub_st           <= 2'd0;
                                            bstate           <= B_WAIT_CE;
                                        end
                                    end
                                    4'b1101: begin // Execute staging buffer from index p1
                                        saved_intake_src <= intake_src;
                                        intake_src       <= DEV_STAGING;
                                        stg_idx          <= br_p1;
                                        stg_lo_pending   <= 1'b0;
                                        bstate           <= B_FETCH_WORD;
                                    end
                                    4'b1110: begin // Set pin modes
                                        mode_set_en  <= 1'b1;
                                        mode_set_val <= br_p1;
                                        bstate       <= B_FETCH_WORD;
                                    end
                                    4'b1111: begin // Begin chipset work: push PC -> reg0, jump reg[p1]
                                        if (sub_st == 2'd0) begin
                                            if (core_ce) sub_st <= 2'd1;
                                        end else if (core_ce && (intake_src != DEV_FLASH || !flash_busy)) begin
                                            saved_intake_src <= intake_src;
                                            sb_pc_push_jump  <= 1'b1;
                                            sb_wr_12t_data   <= sb_rd_12t_data_a;
                                            if (intake_src == DEV_FLASH)
                                                flash_jump_req <= 1'b1;
                                            sub_st <= 2'd0;
                                            bstate <= B_WAIT_CE;
                                        end
                                    end
                                    default: bstate <= B_FETCH_WORD;
                                endcase

                            // === BANK-0: 2-PARAM ===
                            end else if (br_cmd == 4'b0010) begin
                                case (br_p0)
                                    4'b1000: begin // IO Protocols
                                        case (br_p1)
                                            4'b0000: if (core_ce) begin
                                                if (sub_st == 2'd0) sub_st <= 2'd1;
                                                else begin
                                                    q0_latch_en   <= 1'b1;
                                                    io_latch_data <= {t12_to_b12(sb_rd_12t_data_a), 4'd0};
                                                    q_latch_nibs  <= 3'd3;
                                                    sub_st        <= 2'd0;
                                                    bstate        <= B_FETCH_WORD;
                                                end
                                            end
                                            4'b0001: if (core_ce) begin
                                                if (sub_st == 2'd0) sub_st <= 2'd1;
                                                else begin
                                                    q1_latch_en   <= 1'b1;
                                                    io_latch_data <= {t12_to_b12(sb_rd_12t_data_a), 4'd0};
                                                    q_latch_nibs  <= 3'd3;
                                                    sub_st        <= 2'd0;
                                                    bstate        <= B_FETCH_WORD;
                                                end
                                            end
                                            4'b0010: begin imm_target <= 2'd1; sub_st <= 2'd0; pif_byte_cnt <= 3'd0; bstate <= B_FETCH_IMM; end
                                            4'b0011: begin imm_target <= 2'd2; sub_st <= 2'd0; pif_byte_cnt <= 3'd0; bstate <= B_FETCH_IMM; end
                                            4'b0100: begin q0_latch_en <= 1'b1; io_latch_data <= {br_p2, 12'd0}; q_latch_nibs <= 3'd1; bstate <= B_FETCH_WORD; end
                                            4'b0101: begin q1_latch_en <= 1'b1; io_latch_data <= {br_p2, 12'd0}; q_latch_nibs <= 3'd1; bstate <= B_FETCH_WORD; end
                                            4'b0110: if (core_ce) begin
                                                if (sub_st == 2'd0) sub_st <= 2'd1;
                                                else begin
                                                    s1_latch_en   <= 1'b1;
                                                    io_latch_data <= {t4_to_b4(sb_rd_4t_data), 12'd0};
                                                    s1_latch_16b  <= 1'b0;
                                                    sub_st        <= 2'd0;
                                                    bstate        <= B_FETCH_WORD;
                                                end
                                            end
                                            4'b0111: begin s1_latch_en <= 1'b1; io_latch_data <= {br_p2, 12'd0}; s1_latch_16b <= 1'b0; bstate <= B_FETCH_WORD; end
                                            4'b1000: begin q0_latch_en <= 1'b1; io_latch_data <= stg_rdata; q_latch_nibs <= 3'd4; bstate <= B_FETCH_WORD; end
                                            4'b1001: begin q1_latch_en <= 1'b1; io_latch_data <= stg_rdata; q_latch_nibs <= 3'd4; bstate <= B_FETCH_WORD; end
                                            4'b1010: begin s1_latch_en <= 1'b1; io_latch_data <= stg_rdata; s1_latch_16b <= 1'b1; bstate <= B_FETCH_WORD; end
                                            default: bstate <= B_FETCH_WORD;
                                        endcase
                                    end
                                    4'b1001: begin // Extended OSPI 6B R/W <-> staging_buf[p2..+2]
                                        opi_use_direct <= 1'b0;
                                        if (br_p1[0]) begin
                                            if (sub_st == 2'd0) begin
                                                if (core_ce) sub_st <= 2'd1;
                                            end else if (core_ce && !opi_status[0]) begin
                                                opi_req       <= 1'b1;
                                                opi_rw        <= 1'b1;
                                                opi_short_2b  <= 1'b0;
                                                opi_rd_to_reg <= 1'b0;
                                                stg_dest_addr <= br_p2;
                                                sub_st        <= 2'd0;
                                                bstate        <= B_OPI_RD_WAIT;
                                            end
                                        end else begin
                                            if (sub_st == 2'd0) begin
                                                opi_wdata[47:32] <= stg_rdata;
                                                sub_st           <= 2'd1;
                                            end else if (sub_st == 2'd1) begin
                                                opi_wdata[31:16] <= stg_rdata;
                                                sub_st           <= 2'd2;
                                            end else if (sub_st == 2'd2) begin
                                                opi_wdata[15:0] <= stg_rdata;
                                                sub_st          <= 2'd3;
                                            end else if (core_ce && !opi_status[0]) begin
                                                opi_req       <= 1'b1;
                                                opi_rw        <= 1'b0;
                                                opi_short_2b  <= 1'b0;
                                                opi_rd_to_reg <= 1'b0;
                                                sub_st        <= 2'd0;
                                                bstate        <= B_FETCH_WORD;
                                            end
                                        end
                                    end
                                    4'b1010: if (core_ce) begin // GPIO Pin Read (0) / Set (1)
                                        if (br_p2[0]) begin
                                            if (sub_st == 2'd0) begin
                                                sub_st <= 2'd1;
                                            end else begin
                                                gpio_op_en   <= 1'b1;
                                                gpio_is_set  <= 1'b1;
                                                gpio_pin_idx <= br_p1;
                                                gpio_wr_bit  <= (~sb_rd_1t_data[1] & sb_rd_1t_data[0]);
                                                sub_st       <= 2'd0;
                                                bstate       <= B_FETCH_WORD;
                                            end
                                        end else if (sub_st == 2'd0) begin
                                            gpio_op_en   <= 1'b1;
                                            gpio_is_set  <= 1'b0;
                                            gpio_pin_idx <= br_p1;
                                            sub_st       <= 2'd1;
                                        end else begin
                                            sb_wr_1t_en   <= 1'b1;
                                            sb_wr_1t_addr <= br_p2[3:1];
                                            sb_wr_1t_data <= gpio_rd_bit ? 2'b01 : 2'b00;
                                            sub_st        <= 2'd0;
                                            bstate        <= B_WAIT_CE;
                                        end
                                    end
                                    4'b1011: begin // Parallel-safe SPI/QSPI Read -> staging_buf[p2]
                                        case (br_p1[3:1])
                                            DEV_SPI1:  begin s1_rx_start <= 1'b1; rx_to_stg[0] <= 1'b1; rx_stg_addr_s1 <= br_p2; wait_sel <= 4'b0001; bstate <= br_p1[0] ? B_WAIT_DEV : B_FETCH_WORD; end
                                            DEV_QSPI0: begin q0_rx_start <= 1'b1; rx_to_stg[1] <= 1'b1; rx_stg_addr_q0 <= br_p2; wait_sel <= 4'b0011; bstate <= br_p1[0] ? B_WAIT_DEV : B_FETCH_WORD; end
                                            DEV_QSPI1: begin q1_rx_start <= 1'b1; rx_to_stg[2] <= 1'b1; rx_stg_addr_q1 <= br_p2; wait_sel <= 4'b0101; bstate <= br_p1[0] ? B_WAIT_DEV : B_FETCH_WORD; end
                                            default:   bstate <= B_FETCH_WORD;
                                        endcase
                                    end
                                    default: bstate <= B_FETCH_WORD;
                                endcase

                            // === BANK-0: 3-PARAM ===
                            end else begin
                                case (br_cmd)
                                    4'b0111: if (core_ce) begin // 3-Way Conditional Jump (+1=cont, 0=p1, -1=p2)
                                        if (sub_st == 2'd0) begin
                                            sub_st <= 2'd1;
                                        end else if (sb_rd_1t_data == 2'b01) begin
                                            sub_st <= 2'd0;
                                            bstate <= B_FETCH_WORD;
                                        end else if (intake_src != DEV_FLASH || !flash_busy) begin
                                            sb_pc_load     <= 1'b1;
                                            sb_wr_12t_data <= sb_rd_12t_data_a;
                                            if (intake_src == DEV_FLASH)
                                                flash_jump_req <= 1'b1;
                                            sub_st <= 2'd0;
                                            bstate <= B_WAIT_CE;
                                        end
                                    end
                                    4'b1101: begin // Staging (3 entries) -> Reg[p1], Reg[p2]
                                        if (sub_st == 2'd0) begin
                                            sb_wr_12t_data[23:8] <= stg_rdata;
                                            sub_st               <= 2'd1;
                                        end else begin
                                            sb_wr_12t_data[7:0] <= stg_rdata[15:8];
                                            sb_wr_12t_en        <= 1'b1;
                                            sb_wr_12t_addr      <= br_p1;
                                            sub_st              <= 2'd0;
                                            bstate              <= B_REG_WR2;
                                        end
                                    end
                                    4'b1110: begin // Extended OSPI 6B R/W <-> Reg[p1], Reg[p2]
                                        opi_use_direct <= 1'b0;
                                        if (br_p0[0]) begin // Read
                                            if (sub_st == 2'd0) begin
                                                if (core_ce) sub_st <= 2'd1;
                                            end else if (core_ce && !opi_status[0]) begin
                                                opi_req       <= 1'b1;
                                                opi_rw        <= 1'b1;
                                                opi_short_2b  <= 1'b0;
                                                opi_rd_to_reg <= 1'b1;
                                                sub_st        <= 2'd0;
                                                bstate        <= B_OPI_RD_WAIT;
                                            end
                                        end else if (core_ce) begin // Write
                                            if (sub_st == 2'd0) begin
                                                sub_st <= 2'd1; // Settle reg[p1]
                                            end else if (sub_st == 2'd1) begin
                                                sb_wr_12t_data <= (br_p1 == 4'd15) ? 24'hAAAAAA : sb_rd_12t_data_a;
                                                sub_st         <= 2'd2; // Switch read to reg[p2]
                                            end else if (!opi_status[0]) begin
                                                opi_req       <= 1'b1;
                                                opi_rw        <= 1'b0;
                                                opi_short_2b  <= 1'b0;
                                                opi_wdata     <= {
                                                    sb_wr_12t_data[23:8],
                                                    sb_wr_12t_data[7:0],
                                                    (br_p2 == 4'd15) ? 8'hAA    : sb_rd_12t_data_a[7:0],
                                                    (br_p2 == 4'd15) ? 16'hAAAA : sb_rd_12t_data_a[23:8]
                                                };
                                                opi_rd_to_reg <= 1'b1;
                                                sub_st        <= 2'd0;
                                                bstate        <= B_FETCH_WORD;
                                            end
                                        end
                                    end
                                    4'b1111: if (core_ce) begin // Reg[p1], Reg[p2] -> Staging OR Pure IF 6B TX
                                        if (pure_if_mode) begin
                                            pif_byte_cnt <= 3'd0;
                                            sub_st       <= 2'd0;
                                            bstate       <= B_PIF_TX;
                                        end else if (sub_st == 2'd0) begin
                                            sub_st <= 2'd1; // Settle reg[p1]
                                        end else begin
                                            sb_wr_12t_data <= sb_rd_12t_data_a;
                                            stg_burst_cnt  <= 2'd0;
                                            burst_from_opi <= 1'b0;
                                            sub_st         <= 2'd0;
                                            bstate         <= B_STG_BURST;
                                        end
                                    end
                                    default: bstate <= B_FETCH_WORD;
                                endcase
                            end
                        end
                    end
                    // ---------------------------------------------------------
                    // Wait for Brains Core Execution (12.5 MHz core_ce)
                    // ---------------------------------------------------------
                    B_WAIT_BRAINS: begin
                        if (br_cmd_done) begin
                            br_cmd_valid <= 1'b0;
                            alt_bank     <= 1'b0;
                            bstate       <= B_FETCH_WORD;
                        end
                    end

                    // ---------------------------------------------------------
                    // Fetch 16-bit (2B) or 24-bit (3B) Immediate
                    // ---------------------------------------------------------
                    B_FETCH_IMM: begin
                        if (pure_if_mode) begin
                            pif_uio_oe <= 1'b0;
                            if (sub_st[0] == 1'b0 && host_hsk_sync) begin
                                sb_wr_12t_data <= {sb_wr_12t_data[15:0], pif_uio_in};
                                pif_hsk_out    <= 1'b1;
                                sub_st[0]      <= 1'b1;
                            end else if (sub_st[0] == 1'b1 && !host_hsk_sync) begin
                                pif_hsk_out <= 1'b0;
                                sub_st[0]   <= 1'b0;
                                if ((imm_target != 2'd0 && pif_byte_cnt == 3'd1) || (imm_target == 2'd0 && pif_byte_cnt == 3'd2)) begin
                                    pif_byte_cnt <= 3'd0;
                                    if (imm_target == 2'd0) begin
                                        sb_wr_12t_en <= 1'b1; sb_wr_12t_addr <= br_p1;
                                        bstate <= B_WAIT_CE;
                                    end else if (imm_target == 2'd1) begin
                                        q0_latch_en <= 1'b1; io_latch_data <= sb_wr_12t_data[15:0]; q_latch_nibs <= 3'd4; bstate <= B_FETCH_WORD;
                                    end else begin
                                        q1_latch_en <= 1'b1; io_latch_data <= sb_wr_12t_data[15:0]; q_latch_nibs <= 3'd4; bstate <= B_FETCH_WORD;
                                    end
                                end else begin
                                    pif_byte_cnt <= pif_byte_cnt + 3'd1;
                                end
                            end
                        end else if (intake_src == DEV_FLASH) begin
                            if (sub_st == 2'd0 && !flash_busy) begin
                                flash_byte_req <= 1'b1; sub_st <= 2'd1;
                            end else if (sub_st == 2'd1 && flash_byte_valid) begin
                                sb_wr_12t_data[23:16] <= flash_byte_data; flash_byte_req <= 1'b1; sub_st <= 2'd2;
                            end else if (sub_st == 2'd2 && flash_byte_valid) begin
                                sb_wr_12t_data[15:8] <= flash_byte_data;
                                if (imm_target == 2'd0) begin
                                    flash_byte_req <= 1'b1; sub_st <= 2'd3;
                                end else begin
                                    if (imm_target == 2'd1) q0_latch_en <= 1'b1;
                                    else                    q1_latch_en <= 1'b1;
                                    io_latch_data <= {sb_wr_12t_data[23:16], flash_byte_data};
                                    q_latch_nibs  <= 3'd4;
                                    sub_st <= 2'd0; bstate <= B_FETCH_WORD;
                                end
                            end else if (sub_st == 2'd3 && flash_byte_valid) begin
                                sb_wr_12t_en <= 1'b1; sb_wr_12t_addr <= br_p1; sb_wr_12t_data[7:0] <= flash_byte_data;
                                sub_st <= 2'd0; bstate <= B_WAIT_CE;
                            end
                        end else if (intake_src == DEV_SPI1 || intake_src == DEV_QSPI0 || intake_src == DEV_QSPI1) begin
                            if (sub_st == 2'd0 && !sio_imm_busy) begin
                                if (intake_src == DEV_SPI1)       s1_rx_start <= 1'b1;
                                else if (intake_src == DEV_QSPI0) q0_rx_start <= 1'b1;
                                else                              q1_rx_start <= 1'b1;
                                sub_st <= 2'd1;
                            end else if (sub_st == 2'd1 && sio_imm_ready) begin
                                if (intake_src == DEV_SPI1)       s1_clr_rdy <= 1'b1;
                                else if (intake_src == DEV_QSPI0) q0_clr_rdy <= 1'b1;
                                else                              q1_clr_rdy <= 1'b1;
                                if (imm_target == 2'd0) begin
                                    sb_wr_12t_data[23:8] <= sio_imm_rdata;
                                    sub_st               <= 2'd2;
                                end else begin
                                    if (imm_target == 2'd1) q0_latch_en <= 1'b1;
                                    else                    q1_latch_en <= 1'b1;
                                    io_latch_data <= sio_imm_rdata;
                                    q_latch_nibs  <= 3'd4;
                                    sub_st        <= 2'd0;
                                    bstate        <= B_FETCH_WORD;
                                end
                            end else if (sub_st == 2'd2 && !sio_imm_busy) begin
                                if (intake_src == DEV_SPI1)       s1_rx_start <= 1'b1;
                                else if (intake_src == DEV_QSPI0) q0_rx_start <= 1'b1;
                                else                              q1_rx_start <= 1'b1;
                                sub_st <= 2'd3;
                            end else if (sub_st == 2'd3 && sio_imm_ready) begin
                                if (intake_src == DEV_SPI1)       s1_clr_rdy <= 1'b1;
                                else if (intake_src == DEV_QSPI0) q0_clr_rdy <= 1'b1;
                                else                              q1_clr_rdy <= 1'b1;
                                sb_wr_12t_data[7:0] <= sio_imm_rdata[15:8];
                                sb_wr_12t_en        <= 1'b1;
                                sb_wr_12t_addr      <= br_p1;
                                sub_st              <= 2'd0;
                                bstate              <= B_WAIT_CE;
                            end
                        end else if (intake_src == DEV_OSPI) begin
                            opi_use_direct <= 1'b1;
                            if (sub_st == 2'd0) begin
                                if (core_ce && !opi_status[0]) begin
                                    opi_req <= 1'b1; opi_rw <= 1'b1; opi_short_2b <= 1'b1;
                                    sub_st  <= 2'd1;
                                end
                            end else if (sub_st == 2'd1 && opi_done) begin
                                sb_pc_inc <= 1'b1;
                                if (imm_target != 2'd0) begin
                                    if (imm_target == 2'd1) q0_latch_en <= 1'b1;
                                    else                    q1_latch_en <= 1'b1;
                                    io_latch_data <= opi_rdata[15:0];
                                    q_latch_nibs  <= 3'd4;
                                    sub_st        <= 2'd0;
                                    bstate        <= B_WAIT_CE;
                                end else if (!pif_byte_cnt[0]) begin
                                    sb_wr_12t_data[23:8] <= opi_rdata[15:0];
                                    pif_byte_cnt[0]      <= 1'b1;
                                    sub_st               <= 2'd2;
                                end else begin
                                    sb_wr_12t_data[7:0] <= opi_rdata[15:8];
                                    sb_wr_12t_en        <= 1'b1;
                                    sb_wr_12t_addr      <= br_p1;
                                    pif_byte_cnt[0]     <= 1'b0;
                                    sub_st              <= 2'd0;
                                    bstate              <= B_WAIT_CE;
                                end
                            end else if (sub_st == 2'd2 && core_ce) begin
                                sb_pc_inc <= 1'b0;
                                sub_st    <= 2'd3; // Wait 1 more core_ce so PC+1 settles through u_wall
                            end else if (sub_st == 2'd3 && core_ce) begin
                                sub_st <= 2'd0;
                            end
                        end else begin
                            // Pull immediate from Staging Buffer (1 word per cycle)
                            if (imm_target == 2'd0) begin
                                if (sub_st == 2'd0) begin
                                    sb_wr_12t_data[23:8] <= stg_rdata;
                                    sub_st               <= 2'd1;
                                end else begin
                                    sb_wr_12t_data[7:0] <= stg_rdata[15:8];
                                    sb_wr_12t_en        <= 1'b1;
                                    sb_wr_12t_addr      <= br_p1;
                                    stg_idx             <= stg_idx + 4'd2;
                                    sub_st              <= 2'd0;
                                    bstate              <= B_WAIT_CE;
                                end
                            end else begin
                                if (imm_target == 2'd1) q0_latch_en <= 1'b1;
                                else                    q1_latch_en <= 1'b1;
                                io_latch_data <= stg_rdata;
                                q_latch_nibs  <= 3'd4;
                                stg_idx <= stg_idx + 4'd1; bstate <= B_FETCH_WORD;
                            end
                        end
                    end

                    // ---------------------------------------------------------
                    // Sync Sideband Writes / PC Ops to core_ce
                    // ---------------------------------------------------------
                    B_WAIT_CE: begin
                        if (core_ce) begin
                            sb_wr_12t_en     <= 1'b0;
                            sb_wr_1t_en      <= 1'b0;
                            sb_pc_push_jump  <= 1'b0;
                            sb_pc_pop        <= 1'b0;
                            sb_pc_load       <= 1'b0;
                            sb_pc_inc        <= 1'b0;
                            latch_psram_base <= 1'b0;
                            pc_inc_to_decode <= 1'b0;
                            bstate           <= pc_inc_to_decode ? B_DECODE : B_FETCH_WORD;
                        end
                    end

                    // ---------------------------------------------------------
                    // Second 12-trit Register Write (3-param 1101 & 1110 Read)
                    // ---------------------------------------------------------
                    B_REG_WR2: begin
                        if (br_cmd == 4'b1110) begin
                            if (core_ce) begin
                                if (br_p2 == 4'd15) begin
                                    sb_wr_12t_en <= 1'b0;
                                    bstate       <= B_FETCH_WORD;
                                end else begin
                                    sb_wr_12t_en   <= 1'b1;
                                    sb_wr_12t_addr <= br_p2;
                                    sb_wr_12t_data <= {opi_rdata[15:0], opi_rdata[23:16]};
                                    bstate         <= B_WAIT_CE;
                                end
                            end
                        end else begin
                            // 4'b1101: wait for Reg A commit on core_ce, then assemble Reg B from staging_buf
                            if (sub_st == 2'd0) begin
                                if (core_ce) begin
                                    sb_wr_12t_en <= 1'b0;
                                    if (br_p2 == 4'd15) begin
                                        bstate <= B_FETCH_WORD;
                                    end else begin
                                        sb_wr_12t_data[7:0] <= stg_rdata[7:0]; // staging_buf[br_p0 + 1][7:0]
                                        sub_st              <= 2'd1;
                                    end
                                end
                            end else begin
                                sb_wr_12t_data[23:8] <= stg_rdata; // staging_buf[br_p0 + 2]
                                sb_wr_12t_en         <= 1'b1;
                                sb_wr_12t_addr       <= br_p2;
                                sub_st               <= 2'd0;
                                bstate               <= B_WAIT_CE;
                            end
                        end
                    end

                    // ---------------------------------------------------------
                    // Wait Device Idle / Ready
                    // ---------------------------------------------------------
                    B_WAIT_DEV: begin
                        case (wait_sel)
                            4'b0000: if (!s1_busy) bstate <= B_FETCH_WORD;
                            4'b0001: if (s1_ready && (!rx_to_stg[0] || !bus_stg_we)) begin
                                s1_clr_rdy <= 1'b1;
                                if (rx_to_stg[0]) staging_buf[rx_stg_addr_s1] <= s1_rx_data;
                                rx_to_stg[0] <= 1'b0; bstate <= B_FETCH_WORD;
                            end
                            4'b0010: if (!q0_busy) bstate <= B_FETCH_WORD;
                            4'b0011: if (q0_ready && (!rx_to_stg[1] || !bus_stg_we)) begin
                                q0_clr_rdy <= 1'b1;
                                if (rx_to_stg[1]) staging_buf[rx_stg_addr_q0] <= q0_rx_data;
                                rx_to_stg[1] <= 1'b0; bstate <= B_FETCH_WORD;
                            end
                            4'b0100: if (!q1_busy) bstate <= B_FETCH_WORD;
                            4'b0101: if (q1_ready && (!rx_to_stg[2] || !bus_stg_we)) begin
                                q1_clr_rdy <= 1'b1;
                                if (rx_to_stg[2]) staging_buf[rx_stg_addr_q1] <= q1_rx_data;
                                rx_to_stg[2] <= 1'b0; bstate <= B_FETCH_WORD;
                            end
                            4'b0110: if (!opi_status[0]) bstate <= B_FETCH_WORD;
                            4'b0111: if (opi_rdy_sticky) begin opi_clr_rdy <= 1'b1; bstate <= B_FETCH_WORD; end
                            4'b1000: if (!flash_busy) bstate <= B_FETCH_WORD;
                            4'b1001: if (meta_valid && !flash_busy) bstate <= B_FETCH_WORD;
                            default: bstate <= B_FETCH_WORD;
                        endcase
                    end

                    // ---------------------------------------------------------
                    // OSPI 6-Byte Read Completion -> Staging or Brains Regs
                    // Unpacks {a2,a1} [47:32], {a0,b0} [31:16], {b2,b1} [15:0]
                    // ---------------------------------------------------------
                    B_OPI_RD_WAIT: begin
                        if (opi_done) begin
                            alt_bank <= 1'b0;
                            if (!opi_rd_to_reg) begin
                                burst_from_opi <= 1'b1;
                                stg_burst_cnt  <= 2'd0;
                                bstate         <= B_STG_BURST;
                            end else begin
                                if (br_p1 != 4'd15) begin
                                    sb_wr_12t_en   <= 1'b1;
                                    sb_wr_12t_addr <= br_p1;
                                    sb_wr_12t_data <= {opi_rdata[47:32], opi_rdata[31:24]}; // Reg A = {a2, a1, a0}
                                    bstate         <= B_REG_WR2;
                                end else if (br_p2 != 4'd15) begin
                                    sb_wr_12t_en   <= 1'b1;
                                    sb_wr_12t_addr <= br_p2;
                                    sb_wr_12t_data <= {opi_rdata[15:0], opi_rdata[23:16]};  // Reg B = {b2, b1, b0}
                                    bstate         <= B_WAIT_CE;
                                end else begin
                                    bstate <= B_FETCH_WORD; // Both 15 -> silent drop
                                end
                            end
                        end
                    end

                    // ---------------------------------------------------------
                    // OSPI Refresh Quiet Window (CS#=1 for 160 ns > t_RFH)
                    // ---------------------------------------------------------
                    B_OPI_REFRESH: begin
                        if (!opi_status[0]) begin
                            if (ref_cnt == 4'd0) bstate <= B_FETCH_WORD;
                            else ref_cnt <= ref_cnt - 4'd1;
                        end
                    end

                    // ---------------------------------------------------------
                    // Pure Interface Mode 6-Byte TX (4-Phase Handshake)
                    // ---------------------------------------------------------
                    B_PIF_TX: begin
                        case (sub_st)
                            2'd0: if (!host_hsk_sync) begin // Wait for host bus turnaround
                                pif_uio_oe <= 1'b1;
                                case (pif_byte_cnt)
                                    3'd0, 3'd3: pif_uio_out <= sb_rd_12t_data_a[23:16];
                                    3'd1, 3'd4: pif_uio_out <= sb_rd_12t_data_a[15:8];
                                    default:    pif_uio_out <= sb_rd_12t_data_a[7:0];
                                endcase
                                pif_hsk_out <= 1'b1;
                                sub_st      <= 2'd1;
                            end
                            2'd1: if (host_hsk_sync) begin
                                pif_hsk_out <= 1'b0;
                                if (pif_byte_cnt == 3'd5) begin
                                    pif_uio_oe <= 1'b0; // Tristate before host sees hsk=0
                                    sub_st     <= 2'd2;
                                end else begin
                                    pif_byte_cnt <= pif_byte_cnt + 3'd1;
                                    sub_st       <= 2'd0;
                                end
                            end
                            2'd2: if (!host_hsk_sync) begin
                                sub_st <= 2'd0;
                                bstate <= B_FETCH_WORD;
                            end
                            default: sub_st <= 2'd0;
                        endcase
                    end

                    // ---------------------------------------------------------
                    // Serialized 3-Word Staging Buffer Write Burst
                    // ---------------------------------------------------------
                    // B_STG_BURST: supports 2B/6B OSPI->staging AND 4-cycle-safe Reg[p2]->staging
                    B_STG_BURST: begin
                        if (!bus_stg_we) begin
                            if (burst_from_opi) begin
                                if (opi_short_2b) begin
                                    staging_buf[stg_dest_addr] <= opi_rdata[15:0];
                                    burst_from_opi <= 1'b0;
                                    bstate         <= B_FETCH_WORD;
                                end else begin
                                    case (stg_burst_cnt)
                                        2'd0: begin staging_buf[stg_dest_addr]        <= opi_rdata[47:32]; stg_burst_cnt <= 2'd1; end
                                        2'd1: begin staging_buf[stg_dest_addr + 4'd1] <= opi_rdata[31:16]; stg_burst_cnt <= 2'd2; end
                                        default: begin
                                            staging_buf[stg_dest_addr + 4'd2] <= opi_rdata[15:0];
                                            burst_from_opi <= 1'b0;
                                            stg_burst_cnt  <= 2'd0;
                                            bstate         <= B_FETCH_WORD;
                                        end
                                    endcase
                                end
                            end else begin
                                case (stg_burst_cnt)
                                    2'd0: begin
                                        staging_buf[br_p0] <= sb_wr_12t_data[23:8];
                                        stg_burst_cnt      <= 2'd1;
                                    end
                                    // Wait for core_ce so reg[p2] read has a full 4-cycle MCP window!
                                    2'd1: if (core_ce) begin
                                        staging_buf[br_p0 + 4'd1] <= {sb_wr_12t_data[7:0], sb_rd_12t_data_a[7:0]};
                                        stg_burst_cnt             <= 2'd2;
                                    end
                                    default: begin
                                        staging_buf[br_p0 + 4'd2] <= sb_rd_12t_data_a[23:8];
                                        stg_burst_cnt             <= 2'd0;
                                        bstate                    <= B_FETCH_WORD;
                                    end
                                endcase
                            end
                        end
                    end

                    default: bstate <= B_WAIT_BOOT;
                endcase
        end
    end

endmodule