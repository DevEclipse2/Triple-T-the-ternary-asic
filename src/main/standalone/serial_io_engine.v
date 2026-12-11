`default_nettype none


//qspi chan is unhappy with your attitude
module qspi_chan (
    input  wire        clk,
    input  wire        rst_n,     

    input  wire        latch_en,
    input  wire [15:0] latch_data,   //left aligned (4b=[15:12], 12b=[15:4], 16b=[15:0])
    input  wire [2:0]  latch_nibs,   //1, 3 or 4
    input  wire        tx_start,     //TX shift
    input  wire        rx_start,     //16-bit (4-nibble) RX shift
    input  wire        clr_ready,    //clear sticky ready flag

    output wire        busy,
    output reg         ready,
    output wire [15:0] rx_data,      //tap of shift_reg (0 extra FFs)

    //drive cs externally
    output reg         sclk,
    input  wire [3:0]  io_in,
    output wire [3:0]  io_out,
    output reg         io_oe,
    input wire sclk_phase
);

    reg [15:0] shift_reg;
    reg [2:0]  nib_len;
    reg [2:0]  nib_cnt;
    reg        active;
    reg        is_rx;

    reg pend_start, pend_is_rx;
    assign busy = active || pend_start;
    assign rx_data = shift_reg;
    assign io_out  = shift_reg[15:12];

    always @(posedge clk) begin
        if (!rst_n) begin
            shift_reg <= 16'd0;
            nib_len   <= 3'd4;
            nib_cnt   <= 3'd0;
            active    <= 1'b0;
            is_rx     <= 1'b0;
            ready     <= 1'b0;
            sclk      <= 1'b0;
            io_oe     <= 1'b0;
            pend_start <= 1'b0;
            pend_is_rx <= 1'b0;
        end else begin
            if (clr_ready) ready <= 1'b0;

            if (!active) begin
                sclk  <= 1'b0;
                io_oe <= 1'b0;
                if (latch_en && !pend_start) begin
                    shift_reg <= latch_data;
                    nib_len   <= latch_nibs;
                end else if (tx_start || rx_start) begin
                    ready <= 1'b0;
                    if (!sclk_phase) begin
                        active  <= 1'b1;
                        is_rx   <= rx_start;
                        io_oe   <= ~rx_start;
                        nib_cnt <= rx_start ? 3'd4 : nib_len;
                    end else begin
                        pend_start <= 1'b1;
                        pend_is_rx <= rx_start;
                    end
                end else if (pend_start && !sclk_phase) begin
                    pend_start <= 1'b0;
                    active     <= 1'b1;
                    is_rx      <= pend_is_rx;
                    io_oe      <= ~pend_is_rx;
                    nib_cnt    <= pend_is_rx ? 3'd4 : nib_len;
                end
            end else begin
                if (!sclk) begin
                    sclk <= 1'b1;
                end else begin
                    sclk <= 1'b0;
                    if (is_rx)
                        shift_reg <= {shift_reg[11:0], io_in};
                    else
                        shift_reg <= {shift_reg[11:0], 4'd0}; //shifts thaataway

                    if (nib_cnt == 3'd1) begin
                        active <= 1'b0;
                        io_oe  <= 1'b0;
                        ready  <= 1'b1;
                    end else begin
                        nib_cnt <= nib_cnt - 3'd1;
                    end
                end
            end
        end
    end

endmodule

//spi 1 (the other useable spi channel)
module spi1_chan (
    input  wire        clk,
    input  wire        rst_n,        // Synchronous active-low reset

    input  wire        latch_en,
    input  wire [15:0] latch_data,   // Left-aligned (4b=[15:12], 16b=[15:0])
    input  wire [4:0]  latch_bits,   // 4 or 16
    input  wire        tx_start,
    input  wire        rx_start,     // 16-bit receive
    input  wire        clr_ready,

    output wire        busy,
    output reg         ready,
    output wire [15:0] rx_data,      //TAPPED IMMEDIATELY

    // clocks
    //theres only like one of them so it's kinda redundant
    //but also they consume internally
    //idk
    output reg         sclk,
    output wire        mosi,
    output reg         mosi_oe,
    input  wire        miso,
    input wire         sclk_phase
);

    reg [15:0] shift_reg;
    reg [4:0]  bit_len;
    reg [4:0]  bit_cnt;
    reg        active;
    
    reg pend_start, pend_is_rx;
    assign busy = active || pend_start;
    assign rx_data = shift_reg;
    assign mosi    = shift_reg[15];

    always @(posedge clk) begin
        if (!rst_n) begin
            shift_reg <= 16'd0;
            bit_len   <= 5'd16;
            bit_cnt   <= 5'd0;
            active    <= 1'b0;
            ready     <= 1'b0;
            sclk      <= 1'b0;
            mosi_oe   <= 1'b0;
            pend_start <= 1'b0;
            pend_is_rx <= 1'b0;
        end else begin
            if (clr_ready) ready <= 1'b0;

            if (!active) begin
                sclk    <= 1'b0;
                mosi_oe <= 1'b0;
                if (latch_en && !pend_start) begin
                    shift_reg <= latch_data;
                    bit_len   <= latch_bits;
                end else if (tx_start || rx_start) begin
                    ready <= 1'b0;
                    if (!sclk_phase) begin
                        active  <= 1'b1;
                        mosi_oe <= 1'b1;
                        bit_cnt <= rx_start ? 5'd16 : bit_len;
                    end else begin
                        pend_start <= 1'b1;
                        pend_is_rx <= rx_start;
                    end
                end else if (pend_start && !sclk_phase) begin
                    pend_start <= 1'b0;
                    active     <= 1'b1;
                    mosi_oe    <= 1'b1;
                    bit_cnt    <= pend_is_rx ? 5'd16 : bit_len;
                end
            end else begin
                if (!sclk) begin
                    sclk <= 1'b1;
                end else begin
                    sclk      <= 1'b0;
                    shift_reg <= {shift_reg[14:0], miso};
                    if (bit_cnt == 5'd1) begin
                        active  <= 1'b0;
                        mosi_oe <= 1'b0;
                        ready   <= 1'b1;
                    end else begin
                        bit_cnt <= bit_cnt - 5'd1;
                    end
                end
            end
        end
    end

endmodule


//glue module
module serial_io_engine (
    input  wire        clk,
    input  wire        rst_n,

    // QSPI 0 (Device 1)
    input  wire        q0_latch_en,
    input  wire [15:0] q0_latch_data,
    input  wire [2:0]  q0_latch_nibs,
    input  wire        q0_tx_start,
    input  wire        q0_rx_start,
    input  wire        q0_clr_rdy,
    output wire        q0_busy,
    output wire        q0_ready,
    output wire [15:0] q0_rx_data,
    output wire        q0_sclk,
    input  wire [3:0]  q0_io_in,
    output wire [3:0]  q0_io_out,
    output wire        q0_io_oe,

    // QSPI 1 (Device 2)
    input  wire        q1_latch_en,
    input  wire [15:0] q1_latch_data,
    input  wire [2:0]  q1_latch_nibs,
    input  wire        q1_tx_start,
    input  wire        q1_rx_start,
    input  wire        q1_clr_rdy,
    output wire        q1_busy,
    output wire        q1_ready,
    output wire [15:0] q1_rx_data,
    output wire        q1_sclk,
    input  wire [3:0]  q1_io_in,
    output wire [3:0]  q1_io_out,
    output wire        q1_io_oe,

    // SPI 1 (Device 0)
    input  wire        s1_latch_en,
    input  wire [15:0] s1_latch_data,
    input  wire [4:0]  s1_latch_bits,
    input  wire        s1_tx_start,
    input  wire        s1_rx_start,
    input  wire        s1_clr_rdy,
    output wire        s1_busy,
    output wire        s1_ready,
    output wire [15:0] s1_rx_data,
    output wire        s1_sclk,
    output wire        s1_mosi,
    output wire        s1_mosi_oe,
    input  wire        s1_miso,
    input wire sclk_phase
);

    qspi_chan u_qspi0 (
        .clk        (clk),
        .rst_n      (rst_n),
        .latch_en   (q0_latch_en),
        .latch_data (q0_latch_data),
        .latch_nibs (q0_latch_nibs),
        .tx_start   (q0_tx_start),
        .rx_start   (q0_rx_start),
        .clr_ready  (q0_clr_rdy),
        .busy       (q0_busy),
        .ready      (q0_ready),
        .rx_data    (q0_rx_data),
        .sclk       (q0_sclk),
        .io_in      (q0_io_in),
        .io_out     (q0_io_out),
        .io_oe      (q0_io_oe),
        .sclk_phase (sclk_phase)
    );

    qspi_chan u_qspi1 (
        .clk        (clk),
        .rst_n      (rst_n),
        .latch_en   (q1_latch_en),
        .latch_data (q1_latch_data),
        .latch_nibs (q1_latch_nibs),
        .tx_start   (q1_tx_start),
        .rx_start   (q1_rx_start),
        .clr_ready  (q1_clr_rdy),
        .busy       (q1_busy),
        .ready      (q1_ready),
        .rx_data    (q1_rx_data),
        .sclk       (q1_sclk),
        .io_in      (q1_io_in),
        .io_out     (q1_io_out),
        .io_oe      (q1_io_oe),
        .sclk_phase (sclk_phase)
    );

    spi1_chan u_spi1 (
        .clk        (clk),
        .rst_n      (rst_n),
        .latch_en   (s1_latch_en),
        .latch_data (s1_latch_data),
        .latch_bits (s1_latch_bits),
        .tx_start   (s1_tx_start),
        .rx_start   (s1_rx_start),
        .clr_ready  (s1_clr_rdy),
        .busy       (s1_busy),
        .ready      (s1_ready),
        .rx_data    (s1_rx_data),
        .sclk       (s1_sclk),
        .mosi       (s1_mosi),
        .mosi_oe    (s1_mosi_oe),
        .miso       (s1_miso),
        .sclk_phase (sclk_phase)
    );

endmodule