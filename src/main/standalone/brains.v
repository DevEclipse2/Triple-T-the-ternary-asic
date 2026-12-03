`default_nettype none
module brains(
    input wire clk,
    input wire rst_n,


    //25% duty cycle
    input  wire        core_ce,   
    input  wire        mode_switch,

    //sideband read writes
    input  wire [3:0]  sb_rd_12t_addr_a,
    input  wire [3:0]  sb_rd_12t_addr_b,
    output wire [23:0] sb_rd_12t_data_a,
    output wire [23:0] sb_rd_12t_data_b,
    input  wire [2:0]  sb_rd_4t_addr,
    input  wire        sb_rd_4t_use_mask,
    output wire [7:0]  sb_rd_4t_data,
    input  wire [2:0]  sb_rd_1t_addr,
    input  wire        sb_rd_1t_use_mask,
    output wire [1:0]  sb_rd_1t_data,

    // Bridge Sideband Write & PC Hooks (committed strictly on core_ce)
    input  wire        sb_wr_12t_en,
    input  wire [3:0]  sb_wr_12t_addr,
    input  wire [23:0] sb_wr_12t_data,
    input  wire        sb_wr_1t_en,
    input  wire [2:0]  sb_wr_1t_addr,
    input  wire [1:0]  sb_wr_1t_data,
    input  wire        sb_pc_push_jump,  // reg0_stack_pc <= PC; PC <= sb_wr_12t_data
    input  wire        sb_pc_pop,        // PC <= reg0_stack_pc
    input  wire        sb_pc_load,       // PC <= sb_wr_12t_data (3-way jump)
    input  wire        sb_pc_inc,        // PC <= PC + 1

    input  wire [3:0]  cmd,
    input  wire [3:0]  param_0,
    input  wire [3:0]  param_1,
    input  wire [3:0]  param_2,
    input  wire        cmd_valid,
    output reg         cmd_done,



    //reduce reuse ecycee
    output  reg [2:0] alu_command,
    output  reg [2:0] tritwise_command,
    output  reg [2:0] tritshift_tritwise_command, //trit shifts up to 3 front and back
    //4 trit
    output reg [7:0] alu_t4_a,
    output reg [7:0] alu_t4_b,
    output reg [7:0] alu_t4_c,
    output reg [1:0] alu_t1_a,
    output reg [1:0] alu_t1_b,
    //results here
    input wire [7:0] alu_t4_o,
    input wire [1:0] alu_t1_o,
    input wire [15:0] alu_multiply_o

);
    reg [7:0] sp0_trib0, sp0_trib1, sp0_trib2;

    // Addr 2: sp1 (4t: 3, 4, 5)
    reg [7:0] sp1_trib0, sp1_trib1, sp1_trib2;

    // Addr 3: spf (4t: 6, 7; 1t: 0..7; upper 4t spf_trib2 preserved on 12t ops)
    reg [1:0] spf_flag0, spf_flag1, spf_flag2, spf_flag3;
    reg [1:0] spf_flag4, spf_flag5, spf_flag6, spf_flag7;
    reg [7:0] spf_trib2;

    wire [7:0] spf_trib0 = {spf_flag3, spf_flag2, spf_flag1, spf_flag0};
    wire [7:0] spf_trib1 = {spf_flag7, spf_flag6, spf_flag5, spf_flag4};

    // Addr 4: MAC ladder ({mac_d, mac_b, mac_a} + internal mac_c, mac_carry)
    reg [7:0] mac_a, mac_b, mac_c, mac_d;
    reg [1:0] mac_carry;
    reg [1:0] carry_reg;

    // Addr 5: 12-Trit Program Counter
    reg         pc_inc_enable;
    reg         pc_w_enable;
    reg  [23:0] pc_w_data;
    wire [23:0] pc_r_data;

    ternary_pc_12t program_counter (
        .clk        (clk),
        .rst_n      (rst_n),
        .inc_enable (core_ce && pc_inc_enable),
        .w_enable   (core_ce && pc_w_enable),
        .r_enable   (1'b1),
        .w_data     (pc_w_data),
        .r_data     (pc_r_data),
        .overflow   ()
    );


    // Addr 6..14: General-Purpose 12-Trit Registers
    reg [23:0] gp_reg_6,  gp_reg_7,  gp_reg_8;
    reg [23:0] gp_reg_9,  gp_reg_10, gp_reg_11;
    reg [23:0] gp_reg_12, gp_reg_13, gp_reg_14;
    reg [23:0] stack_pc;

    reg [23:0] am_buff_12t;
    reg [7:0]  am_buff_4t;
    reg [1:0]  am_buff_1t;
    reg [3:0]  alias_addr_12t;   // 4'd15 = inactive (buffer acts as mask)
    reg [2:0]  alias_addr_4t;
    reg [2:0]  alias_addr_1t;
    reg        alias_active_4t;
    reg        alias_active_1t;
    reg        mask_12t_singleuse;
    reg        mask_4t_singleuse;
    reg        mask_1t_singleuse;

    // -------------------------------------------------------------------------
    // Execution State & Latched Instruction
    // -------------------------------------------------------------------------
    reg [1:0]  execute_stage;
    reg        write_allow;
    reg [23:0] tmp_12t_lat;
    reg [7:0]  alu_res_4t_lat;
    reg [1:0]  alu_res_1t_lat;
    reg        do_housekeeping;

    // -------------------------------------------------------------------------
    // Masking & Register Read Functions
    // -------------------------------------------------------------------------
    function [1:0] apply_mask_1t;
        input [1:0] val;
        input [1:0] m;
        reg out_ovr;
        begin
            out_ovr       = val[1] | m[1];
            apply_mask_1t = {out_ovr, (~out_ovr) & (val[0] ~^ m[0])};
        end
    endfunction

    function [7:0] apply_mask_4t;
        input [7:0] val;
        input [7:0] m;
        begin
            apply_mask_4t = {
                apply_mask_1t(val[7:6], m[7:6]),
                apply_mask_1t(val[5:4], m[5:4]),
                apply_mask_1t(val[3:2], m[3:2]),
                apply_mask_1t(val[1:0], m[1:0])
            };
        end
    endfunction

    function [23:0] apply_mask_12t;
        input [23:0] val;
        input [23:0] m;
        begin
            apply_mask_12t = {
                apply_mask_4t(val[23:16], m[23:16]),
                apply_mask_4t(val[15:8],  m[15:8]),
                apply_mask_4t(val[7:0],   m[7:0])
            };
        end
    endfunction

    function [23:0] read_any_reg_12t;
        input [3:0]  addr;
        input [3:0]  al_addr;
        input [23:0] al_buff;
        input [7:0]  sp0_t0, sp0_t1, sp0_t2;
        input [7:0]  sp1_t0, sp1_t1, sp1_t2;
        input [7:0]  spf_t0, spf_t1, spf_t2;
        input [7:0]  m_a, m_b, m_d;
        input [23:0] pc_val;
        input [23:0] stack_pc;
        input [23:0] r6, r7, r8, r9, r10, r11, r12, r13, r14;
        begin
            if (addr == 4'd15) begin
                read_any_reg_12t = 24'hAAAAAA;
            end else if (al_addr == addr) begin
                read_any_reg_12t = al_buff;
            end else begin
                case (addr)
                    4'd0:    read_any_reg_12t = stack_pc;
                    4'd1:    read_any_reg_12t = {sp0_t2, sp0_t1, sp0_t0};
                    4'd2:    read_any_reg_12t = {sp1_t2, sp1_t1, sp1_t0};
                    4'd3:    read_any_reg_12t = {spf_t2, spf_t1, spf_t0};
                    4'd4:    read_any_reg_12t = {m_d, m_b, m_a};
                    4'd5:    read_any_reg_12t = pc_val;
                    4'd6:    read_any_reg_12t = r6;
                    4'd7:    read_any_reg_12t = r7;
                    4'd8:    read_any_reg_12t = r8;
                    4'd9:    read_any_reg_12t = r9;
                    4'd10:   read_any_reg_12t = r10;
                    4'd11:   read_any_reg_12t = r11;
                    4'd12:   read_any_reg_12t = r12;
                    4'd13:   read_any_reg_12t = r13;
                    4'd14:   read_any_reg_12t = r14;
                    default: read_any_reg_12t = 24'hAAAAAA;
                endcase
            end
        end
    endfunction

    function [7:0] read_any_reg_4t;
        input [2:0] addr_4t;
        input       al_act;
        input [2:0] al_addr;
        input [7:0] al_buff;
        input [7:0] sp0_t0, sp0_t1, sp0_t2;
        input [7:0] sp1_t0, sp1_t1, sp1_t2;
        input [7:0] spf_t0, spf_t1;
        begin
            if (al_act && (al_addr == addr_4t)) begin
                read_any_reg_4t = al_buff;
            end else begin
                case (addr_4t)
                    3'd0: read_any_reg_4t = sp0_t0;
                    3'd1: read_any_reg_4t = sp0_t1;
                    3'd2: read_any_reg_4t = sp0_t2;
                    3'd3: read_any_reg_4t = sp1_t0;
                    3'd4: read_any_reg_4t = sp1_t1;
                    3'd5: read_any_reg_4t = sp1_t2;
                    3'd6: read_any_reg_4t = spf_t0;
                    3'd7: read_any_reg_4t = spf_t1;
                endcase
            end
        end
    endfunction

    function [1:0] read_any_reg_1t;
        input [2:0] addr_1t;
        input       al_act;
        input [2:0] al_addr;
        input [1:0] al_buff;
        input [1:0] f0, f1, f2, f3, f4, f5, f6, f7;
        begin
            if (al_act && (al_addr == addr_1t)) begin
                read_any_reg_1t = al_buff;
            end else begin
                case (addr_1t)
                    3'd0: read_any_reg_1t = f0;
                    3'd1: read_any_reg_1t = f1;
                    3'd2: read_any_reg_1t = f2;
                    3'd3: read_any_reg_1t = f3;
                    3'd4: read_any_reg_1t = f4;
                    3'd5: read_any_reg_1t = f5;
                    3'd6: read_any_reg_1t = f6;
                    3'd7: read_any_reg_1t = f7;
                endcase
            end
        end
    endfunction


    //decode
    reg [3:0] rd_addr_12t;
    reg [2:0] rd_addr_4t_a, rd_addr_4t_b, rd_addr_4t_c;
    reg [2:0] rd_addr_1t_a, rd_addr_1t_b;

    //decode 
    always @(*) begin
        rd_addr_12t  = 4'd0;
        rd_addr_4t_a = 3'd0;
        rd_addr_4t_b = 3'd0;
        rd_addr_4t_c = 3'd0;
        rd_addr_1t_a = 3'd0;
        rd_addr_1t_b = 3'd0;

        case (cmd)
            4'b0001: begin // 1-Param Ops
                rd_addr_12t  = param_1;
                rd_addr_4t_a = param_1[3:1];
                rd_addr_1t_a = param_1[3:1];
            end

            4'b0010: begin // 2-Param Ops
                rd_addr_12t  = (execute_stage == 2'b00) ? param_1 : param_2;
                rd_addr_4t_a = (param_0 == 4'b1111) ? param_1[2:0] : param_1[3:1];
                rd_addr_4t_b = (param_0 == 4'b1111) ? param_2[2:0] : param_2[3:1];
                rd_addr_1t_a = param_1[3:1];
                rd_addr_1t_b = param_2[3:1];
            end

            4'b0011,       // Add / Sub
            4'b0100: begin // MAC + Pump
                rd_addr_4t_a = param_0[3:1];
                rd_addr_4t_b = param_1[3:1];
            end

            4'b0101: begin // Add3 (Packed: aaab bbcc cddd)
                rd_addr_4t_a = param_0[3:1];
                rd_addr_4t_b = {param_0[0], param_1[3:2]};
                rd_addr_4t_c = {param_1[1:0], param_2[3]};
            end

            4'b0110: begin // Trit Shift: A (4t), amt (1t)
                rd_addr_4t_a = param_0[3:1];
                rd_addr_1t_a = param_1[3:1];
            end

            4'b1000, 4'b1001, 4'b1010: begin // Tritwise 1..3
                rd_addr_1t_a = param_0[3:1];
                rd_addr_1t_b = param_1[3:1];
            end

            4'b1100: begin // 12t<->4t (p1[0]=0) or 4t<->1t (p1[0]=1)
                rd_addr_12t  = param_0;
                rd_addr_4t_a = param_1[0] ? param_0[3:1] : param_1[3:1];
                rd_addr_1t_a = param_1[3:1];
            end
            4'b0111: begin
                rd_addr_12t  = param_0;
                rd_addr_4t_a = param_1[3:1];
            end

            default: ;
        endcase
    end

    wire [23:0] shared_rd_12t = read_any_reg_12t(
        rd_addr_12t, alias_addr_12t, am_buff_12t,
        sp0_trib0, sp0_trib1, sp0_trib2, sp1_trib0, sp1_trib1, sp1_trib2,
        spf_trib0, spf_trib1, spf_trib2, mac_a, mac_b, mac_d,
        pc_r_data,stack_pc,
        gp_reg_6,  gp_reg_7,  gp_reg_8,
        gp_reg_9,  gp_reg_10, gp_reg_11,
        gp_reg_12, gp_reg_13, gp_reg_14
    );

    wire [7:0] shared_rd_4t_a = read_any_reg_4t(
        rd_addr_4t_a, alias_active_4t, alias_addr_4t, am_buff_4t,
        sp0_trib0, sp0_trib1, sp0_trib2, sp1_trib0, sp1_trib1, sp1_trib2,
        spf_trib0, spf_trib1
    );

    wire [7:0] shared_rd_4t_b = read_any_reg_4t(
        rd_addr_4t_b, alias_active_4t, alias_addr_4t, am_buff_4t,
        sp0_trib0, sp0_trib1, sp0_trib2, sp1_trib0, sp1_trib1, sp1_trib2,
        spf_trib0, spf_trib1
    );

    wire [7:0] shared_rd_4t_c = read_any_reg_4t(
        rd_addr_4t_c, alias_active_4t, alias_addr_4t, am_buff_4t,
        sp0_trib0, sp0_trib1, sp0_trib2, sp1_trib0, sp1_trib1, sp1_trib2,
        spf_trib0, spf_trib1
    );

    wire [1:0] shared_rd_1t_a = read_any_reg_1t(
        rd_addr_1t_a, alias_active_1t, alias_addr_1t, am_buff_1t,
        spf_flag0, spf_flag1, spf_flag2, spf_flag3,
        spf_flag4, spf_flag5, spf_flag6, spf_flag7
    );

    wire [1:0] shared_rd_1t_b = read_any_reg_1t(
        rd_addr_1t_b, alias_active_1t, alias_addr_1t, am_buff_1t,
        spf_flag0, spf_flag1, spf_flag2, spf_flag3,
        spf_flag4, spf_flag5, spf_flag6, spf_flag7
    );


    assign sb_rd_12t_data_a = read_any_reg_12t(
        sb_rd_12t_addr_a,alias_addr_12t, am_buff_12t,
        sp0_trib0, sp0_trib1, sp0_trib2, sp1_trib0, sp1_trib1, sp1_trib2,
        spf_trib0, spf_trib1, spf_trib2, mac_a, mac_b, mac_d, pc_r_data, stack_pc,
        gp_reg_6, gp_reg_7, gp_reg_8, gp_reg_9, gp_reg_10, gp_reg_11, gp_reg_12, gp_reg_13, gp_reg_14
    );

    assign sb_rd_12t_data_b = read_any_reg_12t(
        sb_rd_12t_addr_b, alias_addr_12t, am_buff_12t, 
        sp0_trib0, sp0_trib1, sp0_trib2, sp1_trib0, sp1_trib1, sp1_trib2,
        spf_trib0, spf_trib1, spf_trib2, mac_a, mac_b, mac_d, pc_r_data,stack_pc,
        gp_reg_6, gp_reg_7, gp_reg_8, gp_reg_9, gp_reg_10, gp_reg_11, gp_reg_12, gp_reg_13, gp_reg_14
    );

    wire [7:0] sb_4t_raw = read_any_reg_4t(
        sb_rd_4t_addr, alias_active_4t, alias_addr_4t, am_buff_4t,
        sp0_trib0, sp0_trib1, sp0_trib2, sp1_trib0, sp1_trib1, sp1_trib2, spf_trib0, spf_trib1
    );
    assign sb_rd_4t_data = (sb_rd_4t_use_mask && !alias_active_4t) ? apply_mask_4t(sb_4t_raw, am_buff_4t) : sb_4t_raw;

    wire [1:0] sb_1t_raw = read_any_reg_1t(
        sb_rd_1t_addr, alias_active_1t, alias_addr_1t, am_buff_1t,
        spf_flag0, spf_flag1, spf_flag2, spf_flag3, spf_flag4, spf_flag5, spf_flag6, spf_flag7
    );
    assign sb_rd_1t_data = (sb_rd_1t_use_mask && !alias_active_1t) ? apply_mask_1t(sb_1t_raw, am_buff_1t) : sb_1t_raw;

    // -------------------------------------------------------------------------
    // Cross-Width Sub-Alias Hazard Detection (12t vs 4t vs 1t)
    // -------------------------------------------------------------------------
    reg [3:0] wr_addr_12t;
    always @(*) begin
        wr_addr_12t = 4'd0;
        case (cmd)
            4'b0010: if (param_0 == 4'b0000 || param_0 == 4'b0010 ||
                         param_0 == 4'b0101 || (param_0 == 4'b1101 && param_1[1:0] == 2'b00) || mode_switch && param_0 == 4'b0100)
                         wr_addr_12t = param_2;
            4'b1100: if (!param_1[0] && param_2[0])
                         wr_addr_12t = param_0;
            4'b0111: if (mode_switch) wr_addr_12t = param_2;
            default: ;
        endcase
    end

    wire uses_12t_1 = (rd_addr_12t == 4'd1) || (wr_addr_12t == 4'd1);
    wire uses_12t_2 = (rd_addr_12t == 4'd2) || (wr_addr_12t == 4'd2);
    wire uses_12t_3 = (rd_addr_12t == 4'd3) || (wr_addr_12t == 4'd3);

    reg [2:0] wr_addr_4t;
    reg       wr_en_4t;
    always @(*) begin
        wr_addr_4t = 3'd0;
        wr_en_4t   = 1'b0;
        case (cmd)
            4'b0001: if (param_0 == 4'b0001) begin
                wr_addr_4t = {1'b0, param_1[3:2]} + 3'd3;
                wr_en_4t   = 1'b1;
            end else if (param_0 == 4'b0010 || param_0 == 4'b0011) begin
                wr_addr_4t = param_1[3:1];
                wr_en_4t   = 1'b1;
            end
            4'b0010: if (param_0 == 4'b0100 || param_0 == 4'b0110 ||
                        (param_0 == 4'b1101 && param_1[1:0] == 2'b01)||mode_switch && param_0 == 4'b1000 && !param_2[0]) begin
                wr_addr_4t = param_2[3:1];
                wr_en_4t   = 1'b1;
            end
            4'b0011, 4'b0100, 4'b0110, 4'b1011: begin
                wr_addr_4t = param_2[3:1];
                wr_en_4t   = 1'b1;
            end
            4'b0101: begin
                wr_addr_4t = param_2[2:0];
                wr_en_4t   = 1'b1;
            end
            4'b1100: if (!param_1[0] && !param_2[0]) begin
                wr_addr_4t = param_1[3:1];
                wr_en_4t   = 1'b1;
            end else if (param_1[0] && param_2[0]) begin
                wr_addr_4t = param_0[3:1];
                wr_en_4t   = 1'b1;
            end
            default: ;
        endcase
    end

    wire uses_4t_6 = (rd_addr_4t_a == 3'd6) || (rd_addr_4t_b == 3'd6) ||
                     (rd_addr_4t_c == 3'd6) || (wr_en_4t && wr_addr_4t == 3'd6);
    wire uses_4t_7 = (rd_addr_4t_a == 3'd7) || (rd_addr_4t_b == 3'd7) ||
                     (rd_addr_4t_c == 3'd7) || (wr_en_4t && wr_addr_4t == 3'd7);

    wire hazard_12t_vs_4t = alias_active_4t && (
        (uses_12t_1 && (alias_addr_4t <= 3'd2)) ||
        (uses_12t_2 && (alias_addr_4t >= 3'd3 && alias_addr_4t <= 3'd5)) ||
        (uses_12t_3 && (alias_addr_4t >= 3'd6))
    );
    wire hazard_12t_vs_1t = alias_active_1t && uses_12t_3;
    wire hazard_4t_vs_1t  = alias_active_1t && (
        (uses_4t_6 && !alias_addr_1t[2]) ||
        (uses_4t_7 &&  alias_addr_1t[2])
    );
    wire sub_alias_stall = hazard_12t_vs_4t || hazard_12t_vs_1t || hazard_4t_vs_1t;

    task write_any_reg_12t;
        input        use_mask;
        input        w_allow;
        input [3:0]  addr;
        input [23:0] data_12t;
        reg   [23:0] wdata;
        begin
            if (w_allow) begin
                wdata = (alias_addr_12t == 4'd15 && use_mask) ? apply_mask_12t(data_12t, am_buff_12t) : data_12t;
                case (addr)
                    4'd0: stack_pc <= wdata;
                    4'd1:  {sp0_trib2, sp0_trib1, sp0_trib0} <= wdata;
                    4'd2:  {sp1_trib2, sp1_trib1, sp1_trib0} <= wdata;
                    4'd3:  {spf_trib2, spf_flag7, spf_flag6, spf_flag5, spf_flag4,
                                       spf_flag3, spf_flag2, spf_flag1, spf_flag0} <= wdata;
                    4'd4:  {mac_d, mac_b, mac_a} <= wdata;
                    4'd5:  begin
                        pc_w_data   <= wdata;
                        pc_w_enable <= 1'b1;
                    end
                    4'd6:  gp_reg_6  <= wdata;
                    4'd7:  gp_reg_7  <= wdata;
                    4'd8:  gp_reg_8  <= wdata;
                    4'd9:  gp_reg_9  <= wdata;
                    4'd10: gp_reg_10 <= wdata;
                    4'd11: gp_reg_11 <= wdata;
                    4'd12: gp_reg_12 <= wdata;
                    4'd13: gp_reg_13 <= wdata;
                    4'd14: gp_reg_14 <= wdata;
                    default: ;
                endcase
                if (alias_addr_12t == addr && addr != 4'd15) begin
                    alias_addr_12t <= 4'd15;
                    am_buff_12t    <= 24'h555555;
                end
            end
        end
    endtask

    task write_any_reg_4t;
        input       use_mask;
        input       w_allow;
        input [2:0] addr_4t;
        input [7:0] data_4t;
        reg   [7:0] wdata;
        begin
            if (w_allow) begin
                wdata = (!alias_active_4t && use_mask) ? apply_mask_4t(data_4t, am_buff_4t) : data_4t;
                case (addr_4t)
                    3'd0: sp0_trib0 <= wdata;
                    3'd1: sp0_trib1 <= wdata;
                    3'd2: sp0_trib2 <= wdata;
                    3'd3: sp1_trib0 <= wdata;
                    3'd4: sp1_trib1 <= wdata;
                    3'd5: sp1_trib2 <= wdata;
                    3'd6: {spf_flag3, spf_flag2, spf_flag1, spf_flag0} <= wdata;
                    3'd7: {spf_flag7, spf_flag6, spf_flag5, spf_flag4} <= wdata;
                endcase
                if (alias_active_4t && (alias_addr_4t == addr_4t)) begin
                    alias_active_4t <= 1'b0;
                    am_buff_4t      <= 8'h55;
                end
            end
        end
    endtask

    task write_any_reg_1t;
        input       use_mask;
        input       w_allow;
        input [2:0] addr_1t;
        input [1:0] data_1t;
        reg   [1:0] wdata;
        begin
            if (w_allow) begin
                wdata = (!alias_active_1t && use_mask) ? apply_mask_1t(data_1t, am_buff_1t) : data_1t;
                case (addr_1t)
                    3'd0: spf_flag0 <= wdata;
                    3'd1: spf_flag1 <= wdata;
                    3'd2: spf_flag2 <= wdata;
                    3'd3: spf_flag3 <= wdata;
                    3'd4: spf_flag4 <= wdata;
                    3'd5: spf_flag5 <= wdata;
                    3'd6: spf_flag6 <= wdata;
                    3'd7: spf_flag7 <= wdata;
                endcase
                if (alias_active_1t && (alias_addr_1t == addr_1t)) begin
                    alias_active_1t <= 1'b0;
                    am_buff_1t      <= 2'b01;
                end
            end
        end
    endtask

    task execute_alias_write;
        input active;
        begin
            if (active) begin
                if (alias_addr_12t != 4'd15) begin
                    if (write_allow)
                        write_any_reg_12t(1'b0, 1'b1, alias_addr_12t, am_buff_12t);
                    else begin
                        alias_addr_12t <= 4'd15;
                        am_buff_12t    <= 24'h555555;
                    end
                end
                if (alias_active_4t) begin
                    if (write_allow)
                        write_any_reg_4t(1'b0, 1'b1, alias_addr_4t, am_buff_4t);
                    else begin
                        alias_active_4t <= 1'b0;
                        am_buff_4t      <= 8'h55;
                    end
                end
                if (alias_active_1t) begin
                    if (write_allow)
                        write_any_reg_1t(1'b0, 1'b1, alias_addr_1t, am_buff_1t);
                    else begin
                        alias_active_1t <= 1'b0;
                        am_buff_1t      <= 2'b01;
                    end
                end
            end
        end
    endtask

    //takes thing and badabing bada boom
function signed [6:0] trit4_to_s7;
    input [7:0] t4;
    reg signed [6:0] d0, d1, d2, d3;
    begin
        //you can use this for other things, such as converting 4 trits to binary
        d0 = t4[1] ? 7'sd0 : (t4[0] ? 7'sd1  : -7'sd1);
        d1 = t4[3] ? 7'sd0 : (t4[2] ? 7'sd3  : -7'sd3);
        d2 = t4[5] ? 7'sd0 : (t4[4] ? 7'sd9  : -7'sd9);
        d3 = t4[7] ? 7'sd0 : (t4[6] ? 7'sd27 : -7'sd27);
        trit4_to_s7 = d0 + d1 + d2 + d3;
    end
endfunction

function [23:0] barrel_rshift_12t;
    input [23:0] val;
    input [7:0]  amt_4t;
    reg signed [6:0] s_val;
    reg [3:0]        sh;
    reg [23:0]       st0, st1, st2;
    begin
        s_val = trit4_to_s7(amt_4t);
        //clamp <= 0 to 0; clamp >= 12 to 12 (4'b1100 shifts all 12 trits -> 24'hAAAAAA)
        sh    = (s_val <= 7'sd0)  ? 4'd0  :
                (s_val >= 7'sd12) ? 4'd12 : s_val[3:0];

        st0               = sh[0] ? {2'b10,    val[23:2]}  : val;
        st1               = sh[1] ? {4'hA,     st0[23:4]}  : st0;
        st2               = sh[2] ? {8'hAA,    st1[23:8]}  : st1;
        barrel_rshift_12t = sh[3] ? {16'hAAAA, st2[23:16]} : st2;
    end
endfunction


function [23:0] to_mono_12t;
    input [23:0] v;
    integer k;
    begin
        for (k = 0; k < 12; k = k + 1)
            to_mono_12t[k*2 +: 2] = {(~v[k*2+1] & v[k*2]), v[k*2+1]};
    end
endfunction

wire [23:0] cmp_a = to_mono_12t(tmp_12t_lat);
wire [23:0] cmp_b = to_mono_12t(shared_rd_12t);
wire [1:0]  cmp_res = (cmp_a == cmp_b) ? 2'b10 : (cmp_a > cmp_b) ? 2'b01 : 2'b00;

    always @(posedge clk) begin
        if (!rst_n) begin
            execute_stage              <= 2'b00;
            cmd_done                   <= 1'b0;
            write_allow                <= 1'b1;
            pc_inc_enable              <= 1'b0;
            pc_w_enable                <= 1'b0;
            pc_w_data                  <= 24'hAAAAAA;
            carry_reg                  <= 2'b10;
            mac_carry                  <= 2'b10;
            alias_addr_12t             <= 4'd15;
            alias_addr_4t              <= 3'd0;
            alias_addr_1t              <= 3'd0;
            alias_active_4t            <= 1'b0;
            alias_active_1t            <= 1'b0;
            am_buff_12t                <= 24'h555555;
            am_buff_4t                 <= 8'h55;
            am_buff_1t                 <= 2'b01;
            mask_12t_singleuse         <= 1'b0;
            mask_4t_singleuse          <= 1'b0;
            mask_1t_singleuse          <= 1'b0;
            alu_command                <= 3'd0;
            tritwise_command           <= 3'd0;
            tritshift_tritwise_command <= 3'd0;
            alu_t4_a                   <= 8'hAA;
            alu_t4_b                   <= 8'hAA;
            alu_t4_c                   <= 8'hAA;
            alu_t1_a                   <= 2'b10;
            alu_t1_b                   <= 2'b10;
            tmp_12t_lat                <= 24'hAAAAAA;
            alu_res_4t_lat             <= 8'hAA;
            alu_res_1t_lat             <= 2'b10;
            // Register file (sp0, sp1, spf, mac_a..d, gp_reg_6..14) intentionally
            // left unreset to save GF180MCU DFF area, matching thread_command.v
        end else if(core_ce) begin
            cmd_done        <= 1'b0;
            pc_inc_enable   <= 1'b0;
            pc_w_enable     <= 1'b0;
            do_housekeeping  = 1'b0;

            // -----------------------------------------------------------------
            // Idle / Command Intake (flushes pending aliases in background)
            // -----------------------------------------------------------------
            if (!cmd_valid && execute_stage == 2'b00) begin
                do_housekeeping = 1'b1;
                if (sb_wr_12t_en)    write_any_reg_12t(1'b0, 1'b1, sb_wr_12t_addr, sb_wr_12t_data);
                if (sb_wr_1t_en)     write_any_reg_1t (1'b0, 1'b1, sb_wr_1t_addr,  sb_wr_1t_data);
                if (sb_pc_inc)       pc_inc_enable <= 1'b1;
                if (sb_pc_push_jump) begin
                    stack_pc <= pc_r_data;
                    pc_w_data     <= sb_wr_12t_data;
                    pc_w_enable   <= 1'b1;
                end else if (sb_pc_pop) begin
                    pc_w_data     <= stack_pc;
                    pc_w_enable   <= 1'b1;
                end else if (sb_pc_load) begin
                    pc_w_data     <= sb_wr_12t_data;
                    pc_w_enable   <= 1'b1;
                end
            // -----------------------------------------------------------------
            // Stage 0: Decode & Launch
            // -----------------------------------------------------------------
            end else if (cmd_valid && !cmd_done && execute_stage == 2'b00) begin
                if (sub_alias_stall) begin
                    do_housekeeping = 1'b1; // Flush conflicting alias, retry next clk
                end else begin
                    case (cmd)
                        // --- 0-Parameter Ops (sub-op in param_0) ---
                        4'b0000: begin
                            cmd_done   <= 1'b1;
                            case (param_0)
                                4'b0001: if (write_allow) begin // MAC ladder flush
                                    {mac_a, mac_b, mac_c, mac_d} <= 32'hAAAAAAAA;
                                    mac_carry <= 2'b10;
                                end
                                4'b0010: if (write_allow) begin // Clear carry
                                    carry_reg <= 2'b10;
                                end
                                4'b0011: if (write_allow) begin // Reset masks & aliases
                                    am_buff_12t     <= 24'h555555;
                                    am_buff_4t      <= 8'h55;
                                    am_buff_1t      <= 2'b01;
                                    alias_active_1t <= 1'b0;
                                    alias_active_4t <= 1'b0;
                                    alias_addr_12t  <= 4'd15;
                                end
                                4'b0101: write_allow <= 1'b0;   // Disable write
                                4'b0110: write_allow <= 1'b1;   // Enable write
                                4'b0111: if (write_allow) begin // Clear scratchpads
                                    {sp0_trib2, sp0_trib1, sp0_trib0} <= 24'hAAAAAA;
                                    {sp1_trib2, sp1_trib1, sp1_trib0} <= 24'hAAAAAA;
                                    if (alias_addr_12t == 4'd1 || alias_addr_12t == 4'd2) alias_addr_12t <= 4'd15;
                                    if (alias_active_4t && alias_addr_4t <= 3'd5)         alias_active_4t <= 1'b0;
                                end
                                4'b1000: if (write_allow) begin // Clear GP6..GP8
                                    gp_reg_6 <= 24'hAAAAAA;
                                    gp_reg_7 <= 24'hAAAAAA;
                                    gp_reg_8 <= 24'hAAAAAA;
                                    if (alias_addr_12t >= 4'd6 && alias_addr_12t <= 4'd8) alias_addr_12t <= 4'd15;
                                end
                                4'b1010: do_housekeeping = 1'b1; // Explicit alias flush
                                4'b1011: pc_inc_enable  <= 1'b1; // Increment PC
                                4'b1100: if (write_allow) begin  // MAC pump (no dest)
                                    mac_a <= mac_c;
                                    mac_b <= mac_d;
                                end
                                4'b1101: if (write_allow) begin  // MAC add C -> B, clear C
                                    alu_command   <= 3'd1;
                                    alu_t4_a      <= mac_b;
                                    alu_t4_b      <= mac_c;
                                    alu_t1_a      <= mac_carry;
                                    execute_stage <= 2'b01;
                                    cmd_done      <= 1'b0;
                                end
                                // FREE: 0000, 0100, 1001, 1110, 1111
                                default: ;
                            endcase
                        end

                        // --- 1-Parameter Ops (sub-op in param_0, arg in param_1) ---
                        4'b0001: begin
                            cmd_done   <= 1'b1;
                            case (param_0)
                                4'b0001: begin // MAC read -> 4t regs 3..6
                                    case (param_1[1:0])
                                        2'b00: write_any_reg_4t(1'b0, write_allow, {1'b0, param_1[3:2]} + 3'd3, mac_a);
                                        2'b01: write_any_reg_4t(1'b0, write_allow, {1'b0, param_1[3:2]} + 3'd3, mac_b);
                                        2'b10: write_any_reg_4t(1'b0, write_allow, {1'b0, param_1[3:2]} + 3'd3, mac_c);
                                        2'b11: write_any_reg_4t(1'b0, write_allow, {1'b0, param_1[3:2]} + 3'd3, mac_d);
                                    endcase
                                end
                                4'b0010: if (write_allow) begin // MAC pump -> overflow dest
                                    write_any_reg_4t(param_1[0], 1'b1, param_1[3:1], mac_a);
                                    mac_a <= mac_c;
                                    mac_b <= mac_d;
                                end
                                4'b0011: if (write_allow) begin // Clear 4t scratch (0) or MAC (1)
                                    if (param_1[0]) begin
                                        case (param_1[3:1])
                                            3'b000: mac_a <= 8'hAA;
                                            3'b001: mac_b <= 8'hAA;
                                            3'b010: mac_c <= 8'hAA;
                                            3'b011: mac_d <= 8'hAA;
                                            default: ;
                                        endcase
                                    end else begin
                                        write_any_reg_4t(1'b0, 1'b1, param_1[3:1], 8'hAA);
                                    end
                                end
                                4'b0101, 4'b0110: begin // Load 12t mask (0101=single, 0110=persist)
                                    if (alias_addr_12t == 4'd15) begin
                                        if (write_allow) begin
                                            am_buff_12t        <= shared_rd_12t;
                                            mask_12t_singleuse <= (param_0 == 4'b0101);
                                        end
                                    end else begin
                                        do_housekeeping = 1'b1;
                                        execute_stage  <= 2'b01;
                                        cmd_done       <= 1'b0;
                                    end
                                end
                                4'b0111: begin // Load 4t mask
                                    if (!alias_active_4t) begin
                                        if (write_allow) begin
                                            am_buff_4t        <= shared_rd_4t_a;
                                            mask_4t_singleuse <= ~param_1[0];
                                        end
                                    end else begin
                                        do_housekeeping = 1'b1;
                                        execute_stage  <= 2'b01;
                                        cmd_done       <= 1'b0;
                                    end
                                end
                                4'b1000: begin // Load 1t mask
                                    if (!alias_active_1t) begin
                                        if (write_allow) begin
                                            am_buff_1t        <= shared_rd_1t_a;
                                            mask_1t_singleuse <= ~param_1[0];
                                        end
                                    end else begin
                                        do_housekeeping = 1'b1;
                                        execute_stage  <= 2'b01;
                                        cmd_done       <= 1'b0;
                                    end
                                end
                                4'b0100: begin
                                    if(mode_switch) begin
                                        //first check if the modes are right
                                        //its not necessary but it's safe
                                        //then if the alias is not active, do a funny
                                        if (alias_addr_12t == 4'd15) begin
                                            if (write_allow) begin
                                                alias_addr_12t <= param_1;
                                                //flips it around
                                                am_buff_12t <= {shared_rd_12t[1:0],shared_rd_12t[3:2],shared_rd_12t[5:4],shared_rd_12t[7:6],shared_rd_12t[9:8],shared_rd_12t[11:10],shared_rd_12t[13:12],shared_rd_12t[15:14],shared_rd_12t[17:16],shared_rd_12t[19:18],shared_rd_12t[21:20],shared_rd_12t[23:22]};
                                            end
                                        end else begin
                                            do_housekeeping = 1'b1;
                                            execute_stage  <= 2'b01;
                                            cmd_done       <= 1'b0;
                                        end
                                    end
                                end
                                
                                // FREE: 0000, 0100, 1001, 1010, 1011, 1100, 1101, 1110, 1111
                                default: ;
                            endcase
                        end

                        // --- 2-Parameter Ops (sub-op in param_0, args in param_1/2) ---
                        4'b0010: begin
                            case (param_0)
                                4'b0000, 4'b0010: begin // 12t Copy (no mask / masked)
                                    tmp_12t_lat   <= shared_rd_12t;
                                    execute_stage <= 2'b01;
                                end
                                4'b0001, 4'b0011, 4'b0100, 4'b1100, 4'b1101: begin
                                    if (alias_addr_12t != 4'd15) do_housekeeping = 1'b1;
                                    execute_stage <= 2'b01;
                                end
                                4'b0101: begin // 12t Swap
                                    if (alias_addr_12t != 4'd15) do_housekeeping = 1'b1;
                                    tmp_12t_lat   <= shared_rd_12t;
                                    execute_stage <= 2'b01;
                                end
                                4'b0110: begin // 4t Swap
                                    if (alias_active_4t) do_housekeeping = 1'b1;
                                    execute_stage <= 2'b01;
                                end
                                4'b0111: begin // 1t Swap
                                    if (alias_active_1t) do_housekeeping = 1'b1;
                                    execute_stage <= 2'b01;
                                end
                                4'b1111: begin // MAC multiply / seed (no pump)
                                    alu_command   <= 3'd2;
                                    alu_t4_a      <= shared_rd_4t_a;
                                    alu_t4_b      <= shared_rd_4t_b;
                                    execute_stage <= 2'b01;
                                end
                                4'b1000: begin
                                    if(mode_switch) begin
                                        if(param_2[0]) begin
                                            //switch to 4 trit mode
                                            //save shift result to 1 trit flag loc
                                            //two piece mcnugget solution
                                            if(write_allow)begin
                                                if(shared_rd_4t_a[3]) begin
                                                    write_any_reg_1t(1'b0,1'b1,param_2[3:1],2'b00); 
                                                end else if(shared_rd_4t_a[5]) begin
                                                    write_any_reg_1t(1'b0,1'b1,param_2[3:1],2'b10); 
                                                end
                                                else begin
                                                    write_any_reg_1t(1'b0,1'b1,param_2[3:1],2'b01); 
                                                end
                                                cmd_done   <= 1'b1;
                                            end
                                        end else begin
                                            if (alias_active_4t) begin
                                                do_housekeeping = 1'b1;
                                            end
                                            execute_stage <= 2'b01;
                                            tmp_12t_lat   <= shared_rd_12t;
                                        end
                                    end
                                end
                                4'b1110: begin
                                    //compare ops 
                                    tmp_12t_lat   <= shared_rd_12t;
                                    execute_stage <= 2'b01;
                                end
                                // FREE: 1001, 1010, 1011, 1110
                                default: begin
                                    cmd_done   <= 1'b1;
                                end
                            endcase
                        end

                        // --- 3-Parameter Direct Ops ---
                        4'b0011: begin // 4t Add / Sub
                            alu_command   <= 3'd1;
                            alu_t4_a      <= shared_rd_4t_a;
                            alu_t4_b      <= param_0[0] ? apply_mask_4t(shared_rd_4t_b, 8'h00) : shared_rd_4t_b;
                            alu_t1_a      <= carry_reg;
                            execute_stage <= 2'b01;
                        end

                        4'b0100: begin
                            //mac cannons? in atmosphere?
                            alu_command   <= 3'd2;
                            alu_t4_a      <= (param_0[0] && !alias_active_4t) ? apply_mask_4t(shared_rd_4t_a, am_buff_4t) : shared_rd_4t_a;
                            alu_t4_b      <= (param_1[0] && !alias_active_4t) ? apply_mask_4t(shared_rd_4t_b, am_buff_4t) : shared_rd_4t_b;
                            execute_stage <= 2'b01;
                        end

                        4'b0101: begin // 4t Add3 (A + B + C + carry -> D)
                            alu_command   <= 3'd6;
                            alu_t4_a      <= shared_rd_4t_a;
                            alu_t4_b      <= shared_rd_4t_b;
                            alu_t4_c      <= shared_rd_4t_c;
                            alu_t1_a      <= carry_reg;
                            execute_stage <= 2'b01;
                        end

                        4'b0110: begin // 4t Trit Shift
                            alu_command   <= 3'd7;
                            alu_t4_a      <= (param_0[0] && !alias_active_4t) ? apply_mask_4t(shared_rd_4t_a, am_buff_4t) : shared_rd_4t_a;
                            alu_t1_a      <= param_1[0] ? {1'b0, param_2[0]} : 2'b10;
                            tritshift_tritwise_command <= {
                                ~param_2[0],
                                shared_rd_1t_a[1] ? 2'd2 : (shared_rd_1t_a[0] ? 2'd3 : 2'd1)
                            };
                            execute_stage <= 2'b01;
                        end

                        4'b1000, 4'b1001, 4'b1010: begin // 1t Tritwise 1..3
                            case (cmd[1:0])
                                2'b00:   alu_command <= 3'd3;
                                2'b01:   alu_command <= 3'd4;
                                2'b10:   alu_command <= 3'd5;
                                default: alu_command <= 3'd3;
                            endcase
                            tritwise_command <= {param_0[0], param_1[0], param_2[0]};
                            alu_t1_a         <= shared_rd_1t_a;
                            alu_t1_b         <= shared_rd_1t_b;
                            execute_stage    <= 2'b01;
                        end

                        4'b1011, 4'b1100: begin // 4t Imm Load / Slice Transfer
                            execute_stage <= 2'b01;
                        end
                        4'b0111: begin
                            tmp_12t_lat   <= barrel_rshift_12t(shared_rd_12t, shared_rd_4t_a);
                            execute_stage <= 2'b01;
                        end 
                        // FREE TOP-LEVEL OPS: 0111, 1101, 1110, 1111
                        default: begin
                            cmd_done   <= 1'b1;
                        end
                    endcase
                end

            // -----------------------------------------------------------------
            // Stage 1 & Stage 2: Multi-Cycle Commit / Writeback
            // -----------------------------------------------------------------
            end else if (execute_stage != 2'b00) begin
                case (execute_stage)
                    2'b01: begin
                        // 0000:1101 MAC B <= B + C, clear C
                        if (cmd == 4'b0000 && param_0 == 4'b1101) begin
                            if (write_allow) begin
                                mac_b     <= alu_t4_o;
                                mac_carry <= alu_t1_o;
                                mac_c     <= 8'hAA;
                            end
                            execute_stage <= 2'b00;
                            cmd_done      <= 1'b1;

                        // ALU / MAC Ops
                        end else if ((cmd == 4'b0010 && param_0 == 4'b1111) ||
                                      cmd == 4'b0011 || cmd == 4'b0100 ||
                                      cmd == 4'b0101 || cmd == 4'b0110 ||
                                      cmd == 4'b1000 || cmd == 4'b1001 ||
                                      cmd == 4'b1010) begin
                            alu_res_4t_lat <= alu_t4_o;
                            alu_res_1t_lat <= alu_t1_o;
                            if (cmd == 4'b0010 && param_0 == 4'b1111) begin
                                if (write_allow) begin
                                    if (param_1[3]) begin // MAC seed -> B,A
                                        mac_a     <= alu_multiply_o[7:0];
                                        mac_b     <= alu_multiply_o[15:8];
                                        mac_carry <= 2'b10;
                                    end else begin        // MAC mul -> D,C
                                        mac_c     <= alu_multiply_o[7:0];
                                        mac_d     <= alu_multiply_o[15:8];
                                    end
                                end
                                execute_stage <= 2'b00;
                                cmd_done      <= 1'b1;
                            end else if (cmd == 4'b0100) begin
                                if (write_allow) begin
                                    mac_c <= alu_multiply_o[7:0];
                                    mac_d <= alu_multiply_o[15:8];
                                end
                                alu_command   <= 3'd1;
                                alu_t4_a      <= mac_b;
                                alu_t4_b      <= alu_multiply_o[7:0];
                                alu_t1_a      <= mac_carry;
                                execute_stage <= 2'b10;
                            end else begin
                                execute_stage <= 2'b10;
                            end

                        // Deferred 1-Param Mask Loads (after Stage 0 alias flush)
                        end else if (cmd == 4'b0001) begin
                            if (write_allow) begin
                                case (param_0)
                                    4'b0101, 4'b0110: begin
                                        am_buff_12t        <= shared_rd_12t;
                                        mask_12t_singleuse <= (param_0 == 4'b0101);
                                    end
                                    4'b0111: begin
                                        am_buff_4t        <= shared_rd_4t_a;
                                        mask_4t_singleuse <= ~param_1[0];
                                    end
                                    4'b1000: begin
                                        am_buff_1t        <= shared_rd_1t_a;
                                        mask_1t_singleuse <= ~param_1[0];
                                    end
                                    4'b0100: begin
                                        if(mode_switch) begin
                                        alias_addr_12t <= param_1;
                                        am_buff_12t <= {shared_rd_12t[1:0],shared_rd_12t[3:2],shared_rd_12t[5:4],shared_rd_12t[7:6],shared_rd_12t[9:8],shared_rd_12t[11:10],shared_rd_12t[13:12],shared_rd_12t[15:14],shared_rd_12t[17:16],shared_rd_12t[19:18],shared_rd_12t[21:20],shared_rd_12t[23:22]};                                            
                                        end
                                    end
                                    default: ;
                                endcase
                            end
                            execute_stage <= 2'b00;
                            cmd_done      <= 1'b1;

                        // 2-Param Non-ALU Commits
                        end else if (cmd == 4'b0010) begin
                            if (write_allow) begin
                                case (param_0)
                                    4'b0000, 4'b0010: begin // 12t Copy (unmasked / masked)
                                        write_any_reg_12t(param_0[1], 1'b1, param_2, tmp_12t_lat);
                                        if (param_0[1] && mask_12t_singleuse) am_buff_12t <= 24'h555555;
                                    end
                                    4'b0001: begin // 1t Imm Write
                                        if (param_1[1:0] == 2'b10)
                                            carry_reg <= (param_2[0] && !alias_active_1t) ? apply_mask_1t(param_1[3:2], am_buff_1t) : param_1[3:2];
                                        else
                                            write_any_reg_1t(param_2[0], 1'b1, param_2[3:1], param_1[3:2]);
                                        if (param_2[0] && mask_1t_singleuse) am_buff_1t <= 2'b01;
                                    end
                                    4'b0011: begin // 1t Move
                                        write_any_reg_1t(param_1[0], 1'b1, param_2[3:1], shared_rd_1t_a);
                                        if (param_1[0] && mask_1t_singleuse) am_buff_1t <= 2'b01;
                                    end
                                    4'b0100: begin // 4t Move
                                        write_any_reg_4t(param_1[0], 1'b1, param_2[3:1], shared_rd_4t_a);
                                        if (param_1[0] && mask_4t_singleuse) am_buff_4t <= 8'h55;
                                    end
                                    4'b0101: begin // 12t Swap
                                        am_buff_12t    <= tmp_12t_lat;
                                        alias_addr_12t <= param_2;
                                        write_any_reg_12t(1'b0, 1'b1, param_1, shared_rd_12t);
                                    end
                                    4'b0110: begin // 4t Swap
                                        am_buff_4t      <= shared_rd_4t_a;
                                        alias_addr_4t   <= param_2[3:1];
                                        alias_active_4t <= 1'b1;
                                        write_any_reg_4t(1'b0, 1'b1, param_1[3:1], shared_rd_4t_b);
                                    end
                                    4'b0111: begin // 1t Swap
                                        am_buff_1t      <= shared_rd_1t_a;
                                        alias_addr_1t   <= param_2[3:1];
                                        alias_active_1t <= 1'b1;
                                        write_any_reg_1t(1'b0, 1'b1, param_1[3:1], shared_rd_1t_b);
                                    end
                                    4'b1000: begin
                                        // alignment of mantissa and write out the result
                                        //make sure to use the proper address
                                        
                                            //so we go from lsb to msb and find the first one that isn't 0
                                            //first using our handy graph we assign the mappings
                                            //absolutely diabolical setup here
                                            //we use MASK and data
                                            //mask, wen,
                                            //mask is used here for the general mapping
                                            //combinational readouts first
                                            //if any trit less than 5 is not 0
                                        if(mode_switch)begin
                                            am_buff_4t[7:6] = 2'b00;
                                            if(!tmp_12t_lat[1] | !tmp_12t_lat[3] | !tmp_12t_lat[5] | !tmp_12t_lat[7] | !tmp_12t_lat[9]) begin
                                                am_buff_4t[5:4] = 2'b10;
                                                //trit2 is now 0
                                                //if any trit 0 or trit 1 is not 0
                                                if(!tmp_12t_lat[1] | !tmp_12t_lat[3]) begin
                                                    am_buff_4t[3:2] = 2'b10;
                                                    //trit 1 is now 0
                                                    if(!tmp_12t_lat[1])begin
                                                        am_buff_4t[1:0] = 2'b10;
                                                    end
                                                    else begin
                                                        am_buff_4t[1:0] = 2'b01;
                                                    end
                                                end
                                                else begin
                                                    am_buff_4t[3:2] = 2'b11;
                                                    //3 possible outcomes
                                                    if(!tmp_12t_lat[5])begin
                                                        am_buff_4t[1:0] = 2'b00;
                                                    end
                                                    else if (!tmp_12t_lat[7])begin
                                                        am_buff_4t[1:0] = 2'b10;
                                                    end
                                                    else begin
                                                        am_buff_4t[1:0] = 2'b01;
                                                    end
                                                end
                                            end else begin

                                                am_buff_4t[5:4] = 2'b01;
                                                //else trit 2 is now +1 
                                                if(!tmp_12t_lat[11] | !tmp_12t_lat[13] | !tmp_12t_lat[15]) begin
                                                    am_buff_4t[3:2] = 2'b00;
                                                    if(!tmp_12t_lat[11])begin
                                                        am_buff_4t[1:0] = 2'b00;
                                                    end
                                                    else if (!tmp_12t_lat[13])begin
                                                        am_buff_4t[1:0] = 2'b10;
                                                    end
                                                    else begin
                                                        am_buff_4t[1:0] = 2'b01;
                                                    end
                                                end else if (!tmp_12t_lat[17] | !tmp_12t_lat[19] | !tmp_12t_lat[21])begin
                                                    am_buff_4t[3:2] = 2'b10;

                                                    if(!tmp_12t_lat[17])begin
                                                        am_buff_4t[1:0] = 2'b00;
                                                    end
                                                    else if (!tmp_12t_lat[19])begin
                                                        am_buff_4t[1:0] = 2'b10;
                                                    end
                                                    else begin
                                                        am_buff_4t[1:0] = 2'b01;
                                                    end
                                                end else begin
                                                    am_buff_4t[3:0] = 4'b0100; //just one combination
                                                end
                                            end
                                            //2nd param store addr
                                            write_any_reg_4t(1'b1,1'b1,param_2[3:1],8'b01010101);
                                        end
                                    end
                                    4'b1110: begin
                                        //unleash the compare op
                                        write_any_reg_1t (1'b0, 1'b1, 3'b000, cmp_res);
                                    end
                                    4'b1100: begin // Generate Mask into am_buff_12t
                                        if (param_1 == 4'd0) begin
                                        end else begin
                                            am_buff_12t        <= 24'h555555;
                                            mask_12t_singleuse <= ~param_2[1];
                                            case (param_1)
                                                4'd1: am_buff_12t[7:0]   <= {4{param_2[3:2]}};
                                                4'd2: am_buff_12t[15:8]  <= {4{param_2[3:2]}};
                                                4'd3: am_buff_12t[23:16] <= {4{param_2[3:2]}};
                                                default: am_buff_12t[(param_1 - 4'd4)*2 +: 2] <= param_2[3:2];
                                            endcase
                                        end
                                    end
                                    4'b1101: begin // Generate Value (fill 12t / 4t / 1t)
                                        case (param_1[1:0])
                                            2'b00: write_any_reg_12t(1'b0, 1'b1, param_2,      {12{param_1[3:2]}});
                                            2'b01: write_any_reg_4t (1'b0, 1'b1, param_2[3:1], {4{param_1[3:2]}});
                                            2'b10: write_any_reg_1t (1'b0, 1'b1, param_2[3:1], param_1[3:2]);
                                            default: ;
                                        endcase
                                    end
                                    default: ;
                                endcase
                            end
                            execute_stage <= 2'b00;
                            cmd_done      <= 1'b1;

                        // 4t Imm Load (1011) & Slice Transfer (1100)
                        end else if(cmd == 4'b0111)begin
                            if (write_allow) begin
                                write_any_reg_12t(param_1[0], 1'b1, param_2, tmp_12t_lat);
                                if (param_1[0] && mask_12t_singleuse) am_buff_12t <= 24'h555555;
                            end
                            execute_stage <= 2'b00;
                            cmd_done      <= 1'b1;
                        end
                        else begin
                            if (write_allow && cmd == 4'b1011) begin
                                write_any_reg_4t(param_2[0], 1'b1, param_2[3:1], {param_0, param_1});
                                if (param_2[0] && mask_4t_singleuse) am_buff_4t <= 8'h55;
                            end else if (write_allow && cmd == 4'b1100) begin
                                if (!param_1[0]) begin // 12t <-> 4t
                                    if (!param_2[0]) begin // Extract 4t from 12t
                                        write_any_reg_4t(param_2[1], 1'b1, param_1[3:1],
                                            (param_2[3:2] == 2'd0) ? shared_rd_12t[7:0]  :
                                            (param_2[3:2] == 2'd1) ? shared_rd_12t[15:8] : shared_rd_12t[23:16]);
                                        if (param_2[1] && mask_4t_singleuse) am_buff_4t <= 8'h55;
                                    end else begin         // Insert 4t into 12t
                                        write_any_reg_12t(param_2[1], 1'b1, param_0,
                                            (param_2[3:2] == 2'd0) ? {shared_rd_12t[23:8],  shared_rd_4t_a} :
                                            (param_2[3:2] == 2'd1) ? {shared_rd_12t[23:16], shared_rd_4t_a, shared_rd_12t[7:0]} :
                                                                     {shared_rd_4t_a, shared_rd_12t[15:0]});
                                        if (param_2[1] && mask_12t_singleuse) am_buff_12t <= 24'h555555;
                                    end
                                end else begin         // 4t <-> 1t
                                    if (!param_2[0]) begin // Extract 1t from 4t
                                        write_any_reg_1t(param_2[1], 1'b1, param_1[3:1],
                                            shared_rd_4t_a[param_2[3:2]*2 +: 2]);
                                        if (param_2[1] && mask_1t_singleuse) am_buff_1t <= 2'b01;
                                    end else begin         // Insert 1t into 4t
                                        write_any_reg_4t(param_2[1], 1'b1, param_0[3:1],
                                            (param_2[3:2] == 2'd0) ? {shared_rd_4t_a[7:2], shared_rd_1t_a} :
                                            (param_2[3:2] == 2'd1) ? {shared_rd_4t_a[7:4], shared_rd_1t_a, shared_rd_4t_a[1:0]} :
                                            (param_2[3:2] == 2'd2) ? {shared_rd_4t_a[7:6], shared_rd_1t_a, shared_rd_4t_a[3:0]} :
                                                                     {shared_rd_1t_a, shared_rd_4t_a[5:0]});
                                        if (param_2[1] && mask_4t_singleuse) am_buff_4t <= 8'h55;
                                    end
                                end
                            end
                            execute_stage <= 2'b00;
                            cmd_done      <= 1'b1;
                        end
                    end

                    2'b10: begin
                        if (cmd == 4'b0100) begin // MAC pump + commit
                            if (write_allow) begin
                                write_any_reg_4t(param_2[0], 1'b1, param_2[3:1], mac_a);
                                mac_a     <= alu_t4_o;
                                mac_b     <= mac_d;
                                mac_carry <= alu_t1_o;
                                if ((param_0[0] || param_1[0] || param_2[0]) && mask_4t_singleuse)
                                    am_buff_4t <= 8'h55;
                            end
                        end else if (write_allow) begin
                            case (cmd)
                                4'b0011: begin // Add / Sub
                                    carry_reg <= alu_res_1t_lat;
                                    write_any_reg_4t(param_2[0], 1'b1, param_2[3:1],
                                        param_1[0] ? apply_mask_4t(alu_res_4t_lat, 8'h00) : alu_res_4t_lat);
                                    if (param_2[0] && mask_4t_singleuse) am_buff_4t <= 8'h55;
                                end
                                4'b0101: begin // Add3
                                    carry_reg <= alu_res_1t_lat;
                                    write_any_reg_4t(1'b0, 1'b1, param_2[2:0], alu_res_4t_lat);
                                end
                                4'b0110: begin // Trit Shift
                                    write_any_reg_4t(1'b0, 1'b1, param_2[3:1], alu_res_4t_lat);
                                    if (param_0[0] && mask_4t_singleuse) am_buff_4t <= 8'h55;
                                end
                                4'b1000, 4'b1001, 4'b1010: begin // Tritwise 1..3
                                    write_any_reg_1t(param_2[0], 1'b1, param_2[3:1], alu_res_1t_lat);
                                    if (param_2[0] && mask_1t_singleuse) am_buff_1t <= 2'b01;
                                end
                                default: ;
                            endcase
                        end
                        execute_stage <= 2'b00;
                        cmd_done      <= 1'b1;
                    end

                    default: begin
                        execute_stage <= 2'b00;
                        cmd_done      <= 1'b1;
                    end
                endcase
            end

            execute_alias_write(do_housekeeping);
        end
    end

endmodule