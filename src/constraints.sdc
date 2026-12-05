create_clock [get_ports clk] -name clk -period 20.0
set_input_delay 2.0 -clock clk [get_ports {ui_in* uio_in* ena rst_n}]
set_output_delay 2.0 -clock clk [all_outputs]
set_false_path -from [get_ports rst_n]

set sys_rst_ff [get_cells -quiet -hierarchical -filter "ref_name =~ *dff* && full_name =~ *sys_rst_n*"]
if {[llength $sys_rst_ff] > 0} {
    set_false_path -from $sys_rst_ff
}

set all_ffs [get_cells -quiet -hierarchical -filter "ref_name =~ *dff*"]

# Every flip-flop that is NOT a 50 MHz peripheral/FSM register belongs to the 12.5 MHz core_ce domain
set core_ce_ffs [get_cells -quiet -hierarchical -filter "ref_name =~ *dff* && \
    full_name !~ *bstate* && full_name !~ *sub_st* && full_name !~ *stg_* && \
    full_name !~ *staging_buf* && full_name !~ *intake_src* && full_name !~ *wait_sel* && \
    full_name !~ *pif_* && full_name !~ *ref_cnt* && full_name !~ *tmp_24* && \
    full_name !~ *imm_target* && full_name !~ *rx_to_stg* && full_name !~ *opi_rd_to_reg* && \
    full_name !~ *opi_rdy_sticky* && full_name !~ *opi_req* && full_name !~ *opi_rw* && \
    full_name !~ *opi_short_2b* && full_name !~ *opi_wdata* && full_name !~ *opi_clr_rdy* && \
    full_name !~ *br_cmd_valid* && full_name !~ *mode_set_* && full_name !~ *gpio_op_en* && \
    full_name !~ *gpio_is_set* && full_name !~ *gpio_pin_idx* && full_name !~ *latch_psram_base* && \
    full_name !~ *sb_wr_12t_en* && full_name !~ *sb_wr_12t_addr* && \
    full_name !~ *sb_wr_1t_en* && full_name !~ *sb_wr_1t_addr* && full_name !~ *sb_wr_1t_data* && \
    full_name !~ *sb_pc_* && full_name !~ *flash_jump_req* && full_name !~ *flash_byte_req* && \
    full_name !~ *q0_* && full_name !~ *q1_* && full_name !~ *s1_* && \
    full_name !~ *u_spi0* && full_name !~ *u_qspi* && full_name !~ *u_spi1* && \
    full_name !~ *u_mux* && full_name !~ *core_ce* && full_name !~ *ce_cnt* && \
    full_name !~ *div_cnt* && full_name !~ *sys_rst_n* && \
    (full_name !~ *u_opi* || full_name =~ *u_opi*addr_reg*) \
    full_name !~ *io_latch_data* && full_name !~ *q_latch_nibs* && \
"]

# Bridge/Wall 50 MHz control registers that hold steady across core_ce when feeding core_ce_ffs
set steady_ctrl_src [get_cells -quiet -hierarchical -filter "ref_name =~ *dff* && ( \
    full_name =~ *br_cmd* || full_name =~ *br_p* || full_name =~ *alt_bank* || \
    full_name =~ *sb_wr_* || full_name =~ *sb_pc_* || full_name =~ *u_wall* || \
    full_name =~ *u_spi0* \
)"]

puts "MCP DEBUG: all_ffs=[llength $all_ffs], core_ce_ffs=[llength $core_ce_ffs], steady_ctrl_src=[llength $steady_ctrl_src]"

# 1. All 12.5 MHz datapath paths (u_brains <-> u_brains, u_brains -> u_opi.addr_reg / flash_jump_addr / psram_base_bin20)
if {[llength $core_ce_ffs] > 0} {
    set_multicycle_path 4 -setup -from $core_ce_ffs -to $core_ce_ffs
    set_multicycle_path 3 -hold  -from $core_ce_ffs -to $core_ce_ffs
}

# 2. Steady Bridge/Wall/SPI0 control registers -> 12.5 MHz datapath destinations
if {[llength $steady_ctrl_src] > 0 && [llength $core_ce_ffs] > 0} {
    set_multicycle_path 4 -setup -from $steady_ctrl_src -to $core_ce_ffs
    set_multicycle_path 3 -hold  -from $steady_ctrl_src -to $core_ce_ffs
}