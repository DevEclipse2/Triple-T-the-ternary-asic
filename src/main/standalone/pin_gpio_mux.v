`default_nettype none

/*
1110 : set pin modes (this takes priority over pin read/set stuff)
            0000: uio 7:0 to ospi
            0001: uio 7:0 to all gpio
            0010: uio 7:0 : qspi 1 active
            0011: uio 7:0 : qspi 0 active
            010x: bank switch between gpio input and bus inputs 
                    bank switch:
                    ui_1 switch between gpio input and bus_data_in_0 (which directly feeds 4 bit bus data into staging buffer) (x = 0 : gpio inout, x = 1 : bus data in )
                    ui_2 switch between gpio input and bus_data_in_1 
                    ui_3 switch between gpio input and bus_data_in_2
                    ui_4 switch between gpio input and bus_data_in_3
                    ui_5 switch between gpio input and bus_data_ready (when ui_5 is high and it's mode is bus data ready, ui_1-4 input data is dropped inside staging buffer)
                    ui_6 switch between spi1 miso  and bus_data_addr (when ui_6 is high and it's mode is bus data addr, ui_1-4 input data acts as staging buffer address for next input data to drop inside)
                    for this input system, when the data finishes writing to staging buffer, bus data ready must fall low and go back up before it is latched again
                    combined with the allowed reading of ui_in in any mode, a software handshake can be designed
                    the 4 bit feed needs to be properly expanded into 16 bit, with each valid transaction filling it up slightly, filling it 4 bits at a time
                    every time the bank switches, the counter resets to 0
                    stall bridge for 1 clock while this executes
            011x: uo_7 switch between gpio output and spi1 mosi
            100x: uo_1 switch between gpio output and dedicated octalram chip select
            101x: uo_3 switch between spi 0 cs and gpio
            110x: uio 7:0 : qspi 1 active, qspi 0 (uio 3:0) used as bus_data_in_4-7 (doubles the data bus! (in exchange for 1 less qspi device))
            111x: uo_4 switch between gpio and data bus acknowlege
*/


module pin_gpio_mux (
    input  wire        clk,
    input  wire        rst_n,            
    input  wire        pure_if_mode,     //full override
    input  wire        clk_div4,         //12.5 MHz wave from clock_addr_wall @ 50% duty cycle
    input  wire        bus_rdy_sync,     //synced ui_5 level
    input  wire        bus_rdy_rise,     //1-cycle rising edge pulse on ui_5

    // 1-param 1110: Set Pin Modes (from chipset_bridge)
    input  wire        mode_set_en,
    input  wire [3:0]  mode_set_val,

    // 2-param 1010: GPIO read / set (from chipset_bridge)
    input  wire        gpio_op_en,       //1-cycle pulse on pin read or set
    input  wire        gpio_is_set,      //1 = Set output, 0 = Read input
    input  wire [3:0]  gpio_pin_idx,     //0..7 = ui_in/uo_out, 8..15 = uio[0..7]
    input  wire        gpio_wr_bit,      //Output bit value when gpio_is_set=1
    output reg         gpio_rd_bit,      //combinational read of selected pin

    //bus to staging buffer
    output reg         bus_stg_we,
    output reg  [3:0]  bus_stg_addr,
    output reg  [15:0] bus_stg_wdata,

    //direct interface modes
    input  wire        pif_hsk_out,      //asic handshake when uo_0
    input  wire [7:0]  pif_uio_out,
    input  wire        pif_uio_oe,

    //periferals
    //main spi 0 flash
    input  wire        spi0_cs_n,
    input  wire        spi0_sclk,
    input  wire        spi0_mosi,
    output wire        spi0_miso,


    //octalram
    input  wire        opi_active,
    input  wire        opi_cs_n,
    input  wire        opi_sclk,
    input  wire [7:0]  opi_sio_out,
    input  wire        opi_sio_oe,
    output wire [7:0]  opi_sio_in,


    //quad spi
    input  wire        q0_sclk,
    input  wire [3:0]  q0_io_out,
    input  wire        q0_io_oe,
    output wire [3:0]  q0_io_in,

    input  wire        q1_sclk,
    input  wire [3:0]  q1_io_out,
    input  wire        q1_io_oe,
    output wire [3:0]  q1_io_in,


    //spi 1
    input  wire        s1_sclk,
    input  wire        s1_mosi,
    output wire        s1_miso,

    //final pins
    input  wire [7:0]  ui_in,
    output wire [7:0]  uo_out,
    input  wire [7:0]  uio_in,
    output reg  [7:0]  uio_out,
    output reg  [7:0]  uio_oe
);

    //bus mode stuffs
    reg       uio_ospi_en;    //1 = OSPI owns uio[7:0] (default)
    //i dont really like default owning but it's not that hard to change it
    // be careful sensitive electronics i guess
    reg       uio_hi_qspi1;   //uio[7:4]: 0 = GPIO, 1 = QSPI 1
    reg [1:0] uio_lo_mode;    //uio[3:0]: 00 = GPIO, 01 = QSPI 0, 10 = bus_data_in[7:4]
    reg       bus_bank_en;    //010x
    reg       uo2_spi1_mosi;  //011x
    reg       uo5_opi_cs;     //100x
    reg       uo3_spi0_cs;    //101x
    reg       uo4_bus_ack;    //111x

    wire bus_8b_mode = !uio_ospi_en && (uio_lo_mode == 2'b10);

    //gpio trackers
    reg [7:0] gpio_out;       //uo_out[7:0] GPIO latches
    reg [7:0] uio_gpio_out;   //uio[7:0] GPIO output latches
    reg [7:0] uio_gpio_oe;    //uio[7:0] GPIO direction (1=out, 0=in)

    //parallel bus
    //can switch between 4 and 8 bit modes
    reg [3:0]  bus_addr;      //staging buffer addr
    reg [1:0]  bus_sub_cnt;   //4b mode: 0..3; 8b mode: 0..1
    reg [11:0] bus_pack_reg;  //store first 12 bits (or 8 bits in 8b mode)
    reg        bus_ack_r;     //hold high after latch until bus_rdy_sync drops low

    wire bus_8b_mode = (uio_mode == 3'd4);

    // -------------------------------------------------------------------------
    // Mode Update, GPIO R/W, and 4b/8b Parallel Bus Packer (Synchronous Reset)
    // -------------------------------------------------------------------------
    always @(posedge clk) begin
        if (!rst_n) begin
            bus_bank_en   <= 1'b0;    // Default: GPIO / SPI1 MISO
            uo2_spi1_mosi <= 1'b1;    // Default: SPI1 MOSI
            uo5_opi_cs    <= 1'b1;    // Default: Hardware OSPI CS# (high on boot)
            uo3_spi0_cs   <= 1'b1;    // Default: Hardware SPI0 CS# (boot flash)
            uo4_bus_ack   <= 1'b0;    // Default: GPIO

            uio_ospi_en   <= 1'b1;    // Default: OSPI
            uio_hi_qspi1  <= 1'b0;    // Default: GPIO when OSPI disabled
            uio_lo_mode   <= 2'b00;   // Default: GPIO when OSPI disabled

            gpio_out      <= 8'hFF;   // All GPIO CS# lines idle high
            uio_gpio_out  <= 8'hFF;
            uio_gpio_oe   <= 8'h00;   // All uio GPIO start as inputs
            bus_addr      <= 4'd0;
            bus_sub_cnt   <= 2'd0;
            bus_pack_reg  <= 12'd0;
            bus_ack_r     <= 1'b0;
            bus_stg_we    <= 1'b0;
            bus_stg_addr  <= 4'd0;
            bus_stg_wdata <= 16'd0;
        end else begin
            bus_stg_we <= 1'b0;


            //1st priority mode setting
            if (mode_set_en) begin
                case (mode_set_val)
                    4'b0000: uio_ospi_en <= 1'b1; // uio[7:0] -> OSPI
                    4'b0001: begin                // uio[7:0] -> All GPIO
                        uio_ospi_en  <= 1'b0;
                        uio_hi_qspi1 <= 1'b0;
                        uio_lo_mode  <= 2'b00;
                    end
                    4'b0010: begin                //activate qspi 1 on uio[7:4]
                        uio_ospi_en  <= 1'b0;
                        uio_hi_qspi1 <= 1'b1;
                    end
                    4'b0011: begin                //activate qspi 0 on uio[3:0]
                        uio_ospi_en  <= 1'b0;
                        uio_lo_mode  <= 2'b01;
                    end
                    4'b0100,
                    4'b0101: begin
                        bus_bank_en <= mode_set_val[0];
                        bus_sub_cnt <= 2'd0;
                    end
                    4'b0110, 4'b0111: uo2_spi1_mosi <= mode_set_val[0];
                    4'b1000, 4'b1001: uo5_opi_cs    <= mode_set_val[0];
                    4'b1010, 4'b1011: uo3_spi0_cs   <= mode_set_val[0];
                    4'b1100,
                    4'b1101: begin                // QSPI 1 + uio[3:0] as bus_data_in[7:4]
                        uio_ospi_en  <= 1'b0;
                        uio_hi_qspi1 <= 1'b1;
                        uio_lo_mode  <= 2'b10;
                        bus_sub_cnt  <= 2'd0;
                    end
                    4'b1110, 4'b1111: uo4_bus_ack   <= mode_set_val[0];
                endcase
            end
            //gpio pin shenanigans
            if (gpio_op_en) begin
                if (gpio_is_set) begin
                    if (!gpio_pin_idx[3]) begin
                        gpio_out[gpio_pin_idx[2:0]] <= gpio_wr_bit;
                    end else begin
                        uio_gpio_oe[gpio_pin_idx[2:0]]  <= 1'b1;
                        uio_gpio_out[gpio_pin_idx[2:0]] <= gpio_wr_bit;
                    end
                end else if (gpio_pin_idx[3]) begin
                    //reading a uio pin sets direction to input
                    uio_gpio_oe[gpio_pin_idx[2:0]] <= 1'b0;
                end
            end

            //bus read in to staging buffer
            if (!bus_rdy_sync) begin
                bus_ack_r <= 1'b0; // Clear ack once host drops bus_data_ready
            end else if (bus_bank_en && !pure_if_mode && bus_rdy_rise && !bus_ack_r) begin
                bus_ack_r <= 1'b1; // Acknowledge this strobe

                if (ui_in[6]) begin
                    // ui_6 = bus_data_addr: load 4-bit staging address & reset packer
                    bus_addr    <= ui_in[4:1];
                    bus_sub_cnt <= 2'd0;
                end else if (bus_8b_mode) begin
                    // 8-bit mode for 2 strobes per entry
                    if (bus_sub_cnt[0] == 1'b0) begin
                        bus_pack_reg[7:0] <= {uio_in[3:0], ui_in[4:1]};
                        bus_sub_cnt       <= 2'd1;
                    end else begin
                        bus_stg_we    <= 1'b1;
                        bus_stg_addr  <= bus_addr;
                        bus_stg_wdata <= {bus_pack_reg[7:0], uio_in[3:0], ui_in[4:1]};
                        bus_addr      <= bus_addr + 4'd1;
                        bus_sub_cnt   <= 2'd0;
                    end
                end else begin
                    // 4-bit mode for 4 strobes per entry
                    case (bus_sub_cnt)
                        2'd0: begin bus_pack_reg[11:8] <= ui_in[4:1]; bus_sub_cnt <= 2'd1; end
                        2'd1: begin bus_pack_reg[7:4]  <= ui_in[4:1]; bus_sub_cnt <= 2'd2; end
                        2'd2: begin bus_pack_reg[3:0]  <= ui_in[4:1]; bus_sub_cnt <= 2'd3; end
                        2'd3: begin
                            bus_stg_we    <= 1'b1;
                            bus_stg_addr  <= bus_addr;
                            bus_stg_wdata <= {bus_pack_reg, ui_in[4:1]};
                            bus_addr      <= bus_addr + 4'd1;
                            bus_sub_cnt   <= 2'd0;
                        end
                    endcase
                end
            end
        end
    end


    //gpio is able to be read in any mode because it's fun
    always @(*) begin
        if (!gpio_pin_idx[3]) gpio_rd_bit = ui_in[gpio_pin_idx[2:0]];
        else                  gpio_rd_bit = uio_in[gpio_pin_idx[2:0]];
    end

    //input routes
    assign spi0_miso  = ui_in[7];
    assign s1_miso    = ui_in[6];
    assign opi_sio_in = uio_in;
    assign q0_io_in   = uio_in[3:0];
    assign q1_io_in   = uio_in[7:4];

    
    
    //have separate clock for spi0 
    wire sclk_bus = opi_sclk | q0_sclk | q1_sclk | s1_sclk;

    always @(*) begin
        if (pure_if_mode) begin
            uio_out = pif_uio_out;
            uio_oe  = {8{pif_uio_oe}};
        end else if (uio_ospi_en) begin
            uio_out = opi_sio_out;
            uio_oe  = {8{opi_sio_oe}};
        end else begin
            //uio[7:4]: qspi 1 or gpio
            uio_out[7:4] = uio_hi_qspi1 ? q1_io_out     : uio_gpio_out[7:4];
            uio_oe[7:4]  = uio_hi_qspi1 ? {4{q1_io_oe}} : uio_gpio_oe[7:4];

            //uio[3:0]: qspi 0, part of the 8 bit bus input, gpio, who the hell kknows
            case (uio_lo_mode)
                2'b01:   begin uio_out[3:0] = q0_io_out;         uio_oe[3:0] = {4{q0_io_oe}};    end
                2'b10:   begin uio_out[3:0] = 4'd0;              uio_oe[3:0] = 4'b0000;          end
                default: begin uio_out[3:0] = uio_gpio_out[3:0]; uio_oe[3:0] = uio_gpio_oe[3:0]; end
            endcase
        end
    end

    assign uo_out[0] = pure_if_mode  ? pif_hsk_out : clk_div4;
    assign uo_out[1] = spi0_mosi;
    assign uo_out[2] = uo2_spi1_mosi ? s1_mosi     : gpio_out[2];
    assign uo_out[3] = uo3_spi0_cs   ? spi0_cs_n   : gpio_out[3];
    assign uo_out[4] = uo4_bus_ack   ? bus_ack_r   : gpio_out[4];
    assign uo_out[5] = uo5_opi_cs    ? opi_cs_n    : gpio_out[5];
    assign uo_out[6] = spi0_sclk;    //for flash. keeps safe
    assign uo_out[7] = sclk_bus;     //everyone else gets uhhh that one

    wire _unused = &{opi_active, gpio_out[7:6], gpio_out[1:0], 1'b0};
endmodule