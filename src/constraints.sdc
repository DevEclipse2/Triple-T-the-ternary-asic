create_clock [get_ports clk] -name clk -period 20.0
set_input_delay 2.0 -clock clk [get_ports {ui_in* uio_in* ena rst_n}]
set_output_delay 2.0 -clock clk [all_outputs]
set_false_path -from [get_ports rst_n]

# Helper: find DFF cells driving any net matching the given glob patterns
proc dffs_by_net {patterns} {
    set matched_nets {}
    foreach pat $patterns {
        foreach n [get_nets -quiet -hierarchical $pat] {
            lappend matched_nets $n
        }
    }
    if {[llength $matched_nets] == 0} { return {} }
    set drv_pins [get_pins -quiet -of_objects $matched_nets -filter "direction == output"]
    if {[llength $drv_pins] == 0} { return {} }
    return [get_cells -quiet -of_objects $drv_pins -filter "ref_name =~ *dff*"]
}

set sys_rst_ff [dffs_by_net {*sys_rst_n*}]
if {[llength $sys_rst_ff] > 0} {
    set_false_path -from $sys_rst_ff
}

set all_ffs [get_cells -quiet -hierarchical -filter "ref_name =~ *dff*"]

# 50 MHz peripheral/FSM registers to exclude from core_ce_ffs
set fast_ffs [dffs_by_net {
    *bstate* *sub_st* *stg_* *staging_buf* *intake_src* *wait_sel*
    *pif_* *ref_cnt* *tmp_24* *imm_target* *rx_to_stg* *opi_rd_to_reg*
    *opi_rdy_sticky* *opi_req* *opi_rw* *opi_short_2b* *opi_wdata* *opi_clr_rdy*
    *br_cmd_valid* *mode_set_* *gpio_op_en* *gpio_is_set* *gpio_pin_idx* *latch_psram_base*
    *sb_wr_12t_en* *sb_wr_12t_addr* *sb_wr_1t_en* *sb_wr_1t_addr* *sb_wr_1t_data*
    *sb_pc_* *flash_jump_req* *flash_byte_req* *q0_* *q1_* *s1_*
    *u_spi0* *u_qspi* *u_spi1* *u_mux* *core_ce* *ce_cnt* *div_cnt* *sys_rst_n*
    *u_opi* *io_latch_data* *q_latch_nibs*
}]

# Re-include u_opi*addr_reg* into core_ce_ffs
set opi_addr_ffs [dffs_by_net {*u_opi*addr_reg*}]

array set excl {}
foreach c $fast_ffs { set excl([get_full_name $c]) 1 }
foreach c $opi_addr_ffs { unset -nocomplain excl([get_full_name $c]) }

set core_ce_ffs {}
foreach c $all_ffs {
    if {![info exists excl([get_full_name $c])]} {
        lappend core_ce_ffs $c
    }
}

# Bridge/Wall 50 MHz control registers that hold steady across core_ce
set steady_ctrl_src [dffs_by_net {
    *br_cmd* *br_p* *alt_bank* *sb_wr_* *sb_pc_* *u_wall* *u_spi0*
}]

puts "MCP DEBUG: all_ffs=[llength $all_ffs], core_ce_ffs=[llength $core_ce_ffs], steady_ctrl_src=[llength $steady_ctrl_src]"

# 1. All 12.5 MHz datapath paths
if {[llength $core_ce_ffs] > 0} {
    set_multicycle_path 4 -setup -from $core_ce_ffs -to $core_ce_ffs
    set_multicycle_path 3 -hold  -from $core_ce_ffs -to $core_ce_ffs
}

# 2. Steady Bridge/Wall/SPI0 control registers -> 12.5 MHz datapath destinations
if {[llength $steady_ctrl_src] > 0 && [llength $core_ce_ffs] > 0} {
    set_multicycle_path 4 -setup -from $steady_ctrl_src -to $core_ce_ffs
    set_multicycle_path 3 -hold  -from $steady_ctrl_src -to $core_ce_ffs
}