`default_nettype none

module octalram_opi_ctrl #(
    parameter [3:0] LATENCY_CYCLES = 4'd5, // 3.0V POR default CR[7:4]=0010 -> 5 clocks
    parameter [2:0] RECOVERY_CLKS  = 3'd2  // CS#=1 recovery (2 * 80ns = 160ns > t_RWR 36ns)
)(
    input  wire        clk,          // 50 MHz master clock (4x SCLK)
    input  wire        rst_n,        //synced sys_rst_n from clock_addr_wall

    // Host / Bridge Interface
    input  wire        req,          // Pulse or hold high to start transaction
    input  wire        rw,           // 1 = Read, 0 = Write
    input  wire        short_2b,     // 0 = Standard 6-byte (2x12t), 1 = 2-byte (1x op)
    input  wire [23:0] addr_in,      // 24-bit word address from clock_addr_wall
    input  wire [47:0] data_in,      // 6-byte write payload (MSB [47:40] sent first)
    output wire [47:0] data_out,     // 6-byte read result (or [15:0] when short_2b=1)
    output reg         data_ready,   // 1-cycle (50 MHz) pulse when transaction completes
    output wire [2:0]  status,       // [2]=rw_reg, [1]=refresh_col_2lc, [0]=busy

    //jarvis, remind me to drop the io pad voltage
    output reg         opi_cs_n,     //in built hardware CS# (routed to uo_1 in pin mode 1001) # remember to mux!!!!!!
    output reg         opi_sclk,     //the elusive 50% duty cycle for quad pumping
    //why the hell does psram need QUAD PUMPING
    input  wire [7:0]  opi_sio_in,
    output reg  [7:0]  opi_sio_out,
    output reg         opi_sio_oe,   // 1 = Drive SIO[7:0], 0 = High-Z
    input  wire        opi_dqsm_in,
    output reg         opi_dqsm_out,
    output reg         opi_dqsm_oe   // 1 = Drive DQSM, 0 = High-Z
);

    localparam [7:0] CMD_MEM_READ  = 8'hA0; // Continuous burst read
    localparam [7:0] CMD_MEM_WRITE = 8'h20; // Continuous burst write

    localparam [2:0]
        S_IDLE     = 3'd0,
        S_CS_SETUP = 3'd1,
        S_CA       = 3'd2,
        S_LATENCY  = 3'd3,
        S_DATA     = 3'd4,
        S_CS_HOLD  = 3'd5,
        S_RECOVERY = 3'd6;

    reg [2:0]  state;
    reg [1:0]  phase;        // 0..3 sub-cycle phase (4 clk = 1 SCLK)
    //why is it quad pumped?
    reg [4:0]  ck_cnt;       // SCLK cycle counter within state
    reg        rw_reg;       // Latched R/W
    reg        short_2b_reg; // Latched burst mode (0=6B, 1=2B)
    reg        refresh_col;  // Latched DQSM during CA Cycle 0 (1=2LC, 0=1LC)

    //latched the data so non blocking rws
    //***if its non blocking, you still can't read it instantly
    reg [23:0] addr_reg;
    reg [47:0] data_shift;

    assign data_out = data_shift;
    assign status   = {rw_reg, refresh_col, (state != S_IDLE)};

    // Column Address (3rd SCLK) overlaps with Latency Clock #1
    wire [4:0] wait_cycles = refresh_col ? ({LATENCY_CYCLES, 1'b0} - 5'd1)
                                         : ({1'b0, LATENCY_CYCLES} - 5'd1);
    wire [4:0] last_word   = short_2b_reg ? 5'd0 : 5'd2; // 1 word (2B) or 3 words (6B)
    //1 word is equal to 1 standard command
    //3 words is 2x 12 trit registers (alternatively reads 2 pixels of color)
    //all you ever need really


    //ca byte mux
    reg [7:0] ca_byte;
    always @(*) begin
        case ({ck_cnt[1:0], phase[1]}) //phase[1]=0 -> rising byte, phase[1]=1 -> falling byte
            3'b00_0: ca_byte = rw_reg ? CMD_MEM_READ : CMD_MEM_WRITE;
            3'b00_1: ca_byte = 8'h00;
            3'b01_0: ca_byte = {1'b0, addr_reg[23:17]}; // RA[14:8]
            3'b01_1: ca_byte = addr_reg[16:9];          // RA[7:0]
            3'b10_0: ca_byte = {6'd0, addr_reg[8:7]};   // CA[9:8]
            3'b10_1: ca_byte = {addr_reg[6:0], 1'b0};   // CA[7:1], CA[0]=0
            default: ca_byte = 8'h00;
        endcase
    end

    always @(posedge clk) begin
        if (!rst_n) begin // cut 
            state        <= S_IDLE;
            phase        <= 2'd0;
            ck_cnt       <= 5'd0;
            rw_reg       <= 1'b0;
            short_2b_reg <= 1'b0;
            refresh_col  <= 1'b0;
            addr_reg     <= 24'd0;
            data_shift   <= 48'd0;
            data_ready   <= 1'b0;
            opi_cs_n     <= 1'b1;
            opi_sclk     <= 1'b0;
            opi_sio_out  <= 8'd0;
            opi_sio_oe   <= 1'b0;
            opi_dqsm_out <= 1'b0;
            opi_dqsm_oe  <= 1'b0;
        end else begin
            data_ready <= 1'b0;

            case (state)
                S_IDLE: begin
                    opi_cs_n    <= 1'b1;
                    opi_sclk    <= 1'b0;
                    opi_sio_oe  <= 1'b0;
                    opi_dqsm_oe <= 1'b0;
                    phase       <= 2'd0;
                    ck_cnt      <= 5'd0;

                    if (req) begin
                        rw_reg       <= rw;
                        short_2b_reg <= short_2b; //latch if it's a 3 word or 1 word 
                        addr_reg     <= addr_in;  //latch address to prevent it from running away
                        if (!rw) data_shift <= data_in; // if rw is 0, its a write. use la data
                        opi_cs_n     <= 1'b0;
                        state        <= S_CS_SETUP;
                    end
                end

                // CS# Setup (80 ns >> t_CSS 3 ns, t_DQSV 12 ns)
                //you! yes you!
                //you are chip selected!
                //not big soup rice
                S_CS_SETUP: begin
                    opi_sio_oe  <= 1'b1;
                    opi_sio_out <= rw_reg ? CMD_MEM_READ : CMD_MEM_WRITE;
                    if (phase == 2'd3) begin
                        phase  <= 2'd0;
                        ck_cnt <= 5'd0;
                        state  <= S_CA;
                    end else begin
                        phase <= phase + 2'd1;
                    end
                end

                // command address transmit phase (24 bits over 3 cycles)(Center-Aligned DTR)
                S_CA: begin
                    case (phase)
                        2'd0: begin
                            opi_sclk    <= 1'b0;
                            opi_sio_out <= ca_byte;
                        end
                        2'd1: begin
                            opi_sclk <= 1'b1;
                            if (ck_cnt == 5'd0)
                                refresh_col <= opi_dqsm_in; // 1 = 2LC, 0 = 1LC
                        end
                        2'd2: begin
                            opi_sclk    <= 1'b1;
                            opi_sio_out <= ca_byte;
                        end
                        2'd3: begin
                            opi_sclk <= 1'b0;
                            if (ck_cnt == 5'd2) begin
                                ck_cnt     <= 5'd0;
                                opi_sio_oe <= 1'b0; // Release SIO during latency
                                state      <= S_LATENCY;
                            end else begin
                                ck_cnt <= ck_cnt + 5'd1;
                            end
                        end
                    endcase
                    phase <= phase + 2'd1;
                end

                //initial wait (LC-1 or 2*LC-1 SCLKs)
                //for writes, assert DQSM to 0 on the last latency cycle (t_DMV)
                S_LATENCY: begin
                    case (phase)
                        2'd0: begin
                            opi_sclk <= 1'b0;
                            if (!rw_reg && (ck_cnt == wait_cycles - 5'd1)) begin
                                opi_dqsm_oe  <= 1'b1;
                                opi_dqsm_out <= 1'b0; // Unmasked write preamble
                                //theres like 0 situations to need a masked write
                                // i mean it might be useful especially for 3 byte 12 trits but we are time constrained
                                // and staging buffer is written to be 16 words
                                //if you think about it, you are using 2 read ops anyways
                                // if you need the lower 12 trits, just reconstruct it
                            end
                        end
                        2'd1: opi_sclk <= 1'b1;
                        2'd2: opi_sclk <= 1'b1;
                        2'd3: begin
                            opi_sclk <= 1'b0;
                            if (ck_cnt == wait_cycles - 5'd1) begin
                                ck_cnt <= 5'd0;
                                state  <= S_DATA;
                            end else begin
                                ck_cnt <= ck_cnt + 5'd1;
                            end
                        end
                    endcase
                    phase <= phase + 2'd1;
                end

                //data o clock
                S_DATA: begin
                    if (rw_reg) begin
                        // READ: 40 ns (2-cycle) round-trip capture window per byte
                        case (phase)
                            2'd0: opi_sclk <= 1'b0;
                            2'd1: begin
                                if (ck_cnt != 5'd0)
                                    data_shift <= {data_shift[39:0], opi_sio_in}; // Prev falling byte
                                opi_sclk <= 1'b1;
                            end
                            2'd2: opi_sclk <= 1'b1;
                            2'd3: begin
                                data_shift <= {data_shift[39:0], opi_sio_in};     // Curr rising byte
                                opi_sclk   <= 1'b0;
                                if (ck_cnt == last_word)
                                    state <= S_CS_HOLD;
                                else
                                    ck_cnt <= ck_cnt + 5'd1;
                            end
                        endcase
                    end else begin
                        // WRITE: Center-aligned DTR, shift out MSB byte first
                        case (phase)
                            2'd0: begin
                                opi_sclk     <= 1'b0;
                                opi_sio_oe   <= 1'b1;
                                opi_sio_out  <= data_shift[47:40];
                                opi_dqsm_oe  <= 1'b1;
                                opi_dqsm_out <= 1'b0; // Unmasked
                            end
                            2'd1: begin
                                opi_sclk   <= 1'b1;
                                data_shift <= {data_shift[39:0], 8'd0};
                            end
                            2'd2: begin
                                opi_sclk    <= 1'b1;
                                opi_sio_out <= data_shift[47:40];
                            end
                            2'd3: begin
                                opi_sclk   <= 1'b0;
                                data_shift <= {data_shift[39:0], 8'd0};
                                if (ck_cnt == last_word)
                                    state <= S_CS_HOLD;
                                else
                                    ck_cnt <= ck_cnt + 5'd1;
                            end
                        endcase
                    end
                    phase <= phase + 2'd1;
                end

                // -------------------------------------------------------------
                // Final Falling-Edge Read Capture & CS# Hold (40 ns >> t_CSH 2 ns)
                // -------------------------------------------------------------
                S_CS_HOLD: begin
                    opi_sclk <= 1'b0;
                    if (phase == 2'd1) begin
                        if (rw_reg)
                            data_shift <= {data_shift[39:0], opi_sio_in}; //final falling byte
                        opi_cs_n    <= 1'b1;
                        opi_sio_oe  <= 1'b0;
                        opi_dqsm_oe <= 1'b0;
                        data_ready  <= 1'b1;
                        phase       <= 2'd0;
                        ck_cnt      <= 5'd0;
                        state       <= S_RECOVERY;
                    end else begin
                        phase <= phase + 2'd1;
                    end
                end

                
                //begin recovery
                S_RECOVERY: begin
                    opi_cs_n <= 1'b1; //let itself recharge it's banks
                    opi_sclk <= 1'b0; 
                    if (phase == 2'd3) begin
                        phase <= 2'd0;
                        if (ck_cnt == {2'd0, RECOVERY_CLKS} - 5'd1)
                            state <= S_IDLE;
                        else
                            ck_cnt <= ck_cnt + 5'd1;
                    end else begin
                        phase <= phase + 2'd1;
                    end
                end
                default: state <= S_IDLE;
            endcase
        end
    end

endmodule