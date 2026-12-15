`default_nettype none

module tt_um_triple_t_devEclipse2 (
    input  wire [7:0] ui_in,
    output wire [7:0] uo_out,
    input  wire [7:0] uio_in,
    output wire [7:0] uio_out,
    output wire [7:0] uio_oe,
    input  wire       ena,
    input  wire       clk,
    input  wire       rst_n
);

    wire [6:0] addr1 = ui_in[6:0];
    wire [6:0] addr2 = ~ui_in[6:0];
    wire       we    = ui_in[7];
    wire [7:0] wdata = uio_in;

    wire [7:0] ms0o0, ms0o1;
    wire [7:0] ms1o0, ms1o1;
    wire [7:0] ss0o0, ss0o1;
    wire [7:0] ss1o0, ss1o1;

    DP8TRBlock_128x8 u_sram_ms0 (
        .a1   (addr1),
        .d1   (wdata),
        .we1  (we),
        .clk1 (clk),
        .q1   (ms0o0),
        .a2   (addr2),
        .d2   (8'h00),
        .we2  (1'b0),
        .clk2 (clk),
        .q2   (ms0o1)
    );

    DP8TRBlock_128x8 u_sram_ms1 (
        .a1   (addr1),
        .d1   (wdata),
        .we1  (we),
        .clk1 (clk),
        .q1   (ms1o0),
        .a2   (addr2),
        .d2   (8'h00),
        .we2  (1'b0),
        .clk2 (clk),
        .q2   (ms1o1)
    );

    DP8TRBlock_128x8 u_sram_ss0 (
        .a1   (addr1),
        .d1   (wdata),
        .we1  (we),
        .clk1 (clk),
        .q1   (ss0o0),
        .a2   (addr2),
        .d2   (8'h00),
        .we2  (1'b0),
        .clk2 (clk),
        .q2   (ss0o1)
    );

    DP8TRBlock_128x8 u_sram_ss1 (
        .a1   (addr1),
        .d1   (wdata),
        .we1  (we),
        .clk1 (clk),
        .q1   (ss1o0),
        .a2   (addr2),
        .d2   (8'h00),
        .we2  (1'b0),
        .clk2 (clk),
        .q2   (ss1o1)
    );

    // Combine all SRAM outputs into a registered output so synthesis keeps
    // every port alive and standard-cell placement/CTS has active logic.
    reg [7:0] uo_reg;
    always @(posedge clk) begin
        if (!rst_n)
            uo_reg <= 8'h00;
        else
            uo_reg <= ms0o0 ^ ms0o1 ^ ms1o0 ^ ms1o1 ^
                      ss0o0 ^ ss0o1 ^ ss1o0 ^ ss1o1;
    end

    assign uo_out  = uo_reg;
    assign uio_out = 8'h00;
    assign uio_oe  = 8'h00;

    wire _unused = &{ena, 1'b0};

endmodule