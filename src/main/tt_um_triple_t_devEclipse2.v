`default_nettype none
//the toppest level of all time
module tt_um_triple_t_devEclipse2 (
    `ifdef USE_POWER_PINS
    inout VDD_3V3,  // Hidden from Yosys, used by OpenROAD
    inout VSS,
    `endif

    input  wire [7:0] ui_in,    // Dedicated inputs (Pins 0-7)
    output wire [7:0] uo_out,   // Dedicated outputs (Pins 16-23)
    input  wire [7:0] uio_in,   // IOs: Input path (Pins 8-15)
    output wire [7:0] uio_out,  // IOs: Output path (Pins 8-15)
    output wire [7:0] uio_oe,   // IOs: Enable path (active high: 1=drive, 0=high-Z)
    // inout  wire [7:0] ua,
    input  wire       ena,      // Always 1 when powered
    input  wire       clk,      // Clock 
    input  wire       rst_n     // Reset (Active low)
);


//if ui_in[0] is low, it's receiving direct commands from an fpga

//3 modules gpio driver
//alu
//spi driver
//can switch it's own command intake and data intake ports between spi sources with timeout functions

// 1/4 clock enable for 12.5 MHz core
    reg [1:0] div_cnt;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) div_cnt <= 2'd0;
        else        div_cnt <= div_cnt + 2'd1;
    end
    wire core_ce = (div_cnt == 2'd3);

    // Interconnect wires
    wire        mem_req, mem_rw, mem_burst_6b;
    wire [23:0] mem_addr;
    wire [47:0] mem_wdata, mem_rdata;
    wire        mem_ready_50m;
    wire [2:0]  mem_status;
    wire        err_flag;
    wire [1:0]  dbg_state;

    // Stretch 50 MHz data_ready pulse so 12.5 MHz core never misses it
    reg mem_ready_sticky;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)            mem_ready_sticky <= 1'b0;
        else if (mem_ready_50m) mem_ready_sticky <= 1'b1;
        else if (core_ce)      mem_ready_sticky <= 1'b0;
    end


    wire       opi_cs_n, opi_sclk, opi_reset_n;
    wire [7:0] opi_sio_out;
    wire       opi_sio_oe;
    wire       opi_dqsm_out, opi_dqsm_oe;

    /*

    new register/buffer


ui 0 is a mode switch to switch to pure interface mode when high, with the uio acting as 8 bit wide micro op intake and the same 3 paramed opcode    1111 : write from register space to staging buffer param 0 : buffer index (read 3 entries), param 1,2: register locations
acts as a transmission stage with uio as primary data bus and uo 0 , ui 1 as handshakes
so transmission side assert their handshake pin first when bus is ready, and receiving side assert handshake once done reading
on seeing rcv handshake, transmission de asserts handshake, and rcv on transmission side deassert also deassert, marking it ready for the next transaction

    staging buffer : 16 entries, 2 bytes = 32 bytes
    #since the length of each command is known, we can pack them slightly tighter
        up to 2 0 param (1 byte ops)
        up to 1 any other param count


    interface connects the multiple possible command intake pathes into one, and also helps cross the clock domain
    spi 0 flash (1/2 clock or possibly full)
    spi 1 (1/2 clock or possibly full)
    qspi (2 of them at 1/2 clock)
    ospi octalram (1/4 clock quad pump)
    brains (1/4 clock)

    
    normal trits
    (msb to lsb)
    12 trits A{a2,a1,a0}
    a0-2 are 8 byte 4 trit nibbles
    12 trits B{b2,b1,b0}
    b0-2 are 8 byte 4 trit nibbles

    but when packed into memory it's stored like
    {a2,a1} <- 2 byte word
    {a0,b0} <- notice how the lsbs are packed together
    {b2,b1}
    this would theoretically* get about the same unpacking complexity for both

    #all chip selects are driven by gpio

    device addresses
    0 : spi 1
    1 : qspi 0 (usually used for ssram)
    2 : qspi 1 (usually used for screen)
    3 : ospi  (when applicable) (octalram psram)
    4 : spi 0 (when applicable) (boot flash)

    

    since octalram reads 2 byte bursts, it effectively delivers 1 operation per read
    qspi ssram needs to run 4 times to get the data

    since the flash has a set jump point, we can use part of it as a device routine.


    the bridge chipset runs at full clock

    !new key feature! : the 0th register now exists, as the old stack pc

    0 param
    0100 : end chipset work (pop stack)
    1001 : hold until ospi/ ospi state machine finishes current job (can be read, write or refresh)
    1110 : octalram refresh
    1111 : free space

    1 param (some of them can be intercepted by the bridge chipset)
    *remember chip select is driven separately as any normal gpio event
    0100 : switch command intake path, param is device id
    1001 : take in next 24 bits as a 12 trit imm, store it at register index
    1010 : spi 0 stream information from 12 trit address
    1011 : wait device idle/ ready or send data (3 bits address + 1 bit idle or data ready),to see if a device routine has finished and it can allow the brains to do it's thing from it's command intake
        0000 : spi  1   wait idle
        0001 : spi  1   wait ready
        0010 : qspi 0   wait idle
        0011 : qspi 0   wait ready
        0100 : qspi 1   wait idle
        0101 : qspi 1   wait ready
        0110 : ospi     wait idle
        0111 : ospi     wait ready
        1000 : spi  0   wait idle
        1001 : spi  0   wait ready
        
        1010 : spi  1   transmit data
        1011 : spi  1   transmit data
        1100 : qspi 0   transmit data
        1101 : qspi 0   transmit data
        1110 : qspi 1   transmit data
        1111 : qspi 1   transmit data
    1100 : hold 12 trits as extended memory address for ospi psram read
    1101 : read staging buffer as commands starting from index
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
            
    1111 : begin chipset work (pc incremented and sent to 0th register with another operation beforehand), source pc from param 1


    2 param
    1000 : io protocols
    for io protocols, param 1 :
        0000 : qspi 0 latch data with 12 trit register (ternary 1 as binary 1 ,bias ternary 0 as binary 0, ternary -1 as binary 0)
        0001 : qspi 1 latch data with 12 trit register (ternary 1 as binary 1 ,bias ternary 0 as binary 0, ternary -1 as binary 0)
        0010 : qspi 0 latch data with 16 bit immediate (used by spi 0, aka flash read)
        0011 : qspi 1 latch data with 16 bit immediate (used by spi 0)
        0100 : qspi 0 latch data with 4 bit immediate (used by spi 0)
        0101 : qspi 1 latch data with 4 bit immediate (used by spi 0)
        0110 : spi  1 latch data with 4 trit register (ternary 1 as binary 1 ,bias ternary 0 as binary 0, ternary -1 as binary 0)
        0111 : spi  1 latch data with 4 bit immediate immediate
        1000 : qspi 0 latch data with 16 bit staging buffer
        1001 : qspi 1 latch data with 16 bit staging buffer
        1010 : spi  1 latch data with 16 bit staging buffer
    1001 : memory read/write to address (param 1 is 4 trit register id of write address used in conj with latched 12 trits, lsb is r/w toggle), (param2 is 4 bit staging buffer address)
    1010 : pin read/set, param 1: pin index, param 2: 1 trit address to save result/read from, lsb: read/set 
            since its 24 pins with 8 dedicated inputs and outputs, they drop into 16 perfectly (ui_in can be read perfectly even if it's mode is not actively set )
            use pin set on uio[i] sets uio_oe[i] = 1 (output) and writes the bit; pin read on uio[i] sets uio_oe[i] = 0 (input) first
    1011 : spi device read data to staging buffer (3 bit address, lsb is non blocking/ blocking transmit),  4 bit staging buffer address
    1110 :  

    3 param
    0111 : conditional 3 way jump, param 0 is {3 trit address,1 bit use mask}, param 1 is pc switch if it's unknown, param 2 is pc switch if it's false, and the program proceeds normally if it's true
    1101 : write from staging buffer to register space param 0 : buffer index (read 3 entries), param 1,2: save to register locations
    1110 : memory read/write from address (param 0 4 trits + r/w toggle) plus cached extended memory address, 12 t addr (param 1), 12 t addr (param 2) (for this you can call the invalid address 15 to silently drop the write/read)
    1111 : write from register space to staging buffer param 0 : buffer index (read 3 entries), param 1,2: register locations

    */

    spi_flash u_flash (
        .clk(clk),
        .rst_n(rst_n),

        // Optional external jump (pulse jump_req with 24-bit byte address)
        .jump_req,
        .jump_addr, //23:0

        //metadata (latched from flash address 0x000000 on boot)
        .meta_chip_size,
        .meta_addr_map,
        .meta_valid,

        //shit's like neuralink
        //straight to brains
        .cmd,
        .param_0,
        .param_1,
        .param_2,
        .cmd_valid,
        .cmd_done,

        spi_cs_n, //this one is the default output but can be switched off in favour of using gpio type chip select control
        spi_sclk, //
        spi_mosi,
        spi_miso,
    );

    octalram_opi_ctrl u_opi (
        .clk          (clk),
        .rst_n        (rst_n),
        .req          (mem_req),
        .rw           (mem_rw),
        .burst_6b     (mem_burst_6b),
        .addr_in      (mem_addr),
        .data_in      (mem_wdata),
        .data_out     (mem_rdata),
        .data_ready   (mem_ready_50m),
        .status       (mem_status),
        .opi_cs_n     (opi_cs_n),
        .opi_sclk     (opi_sclk),
        .opi_reset_n  (opi_reset_n),
        .opi_sio_in   (uio_in),
        .opi_sio_out  (opi_sio_out),
        .opi_sio_oe   (opi_sio_oe),
        .opi_dqsm_in  (ui_in[0]),
        .opi_dqsm_out (opi_dqsm_out),
        .opi_dqsm_oe  (opi_dqsm_oe)
    );

    // Pin Assignments
    assign uio_out = opi_sio_out;
    assign uio_oe  = {8{opi_sio_oe}};

    assign uo_out[0]   = opi_cs_n;
    assign uo_out[1]   = opi_sclk;
    assign uo_out[2]   = opi_reset_n;
    assign uo_out[3]   = opi_dqsm_out;
    assign uo_out[4]   = opi_dqsm_oe;
    assign uo_out[5]   = err_flag;
    assign uo_out[7:6] = dbg_state;

    wire _unused = &{ena, ui_in[7:2], 1'b0};

endmodule