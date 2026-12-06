create_clock [get_ports clk] -name clk -period 20.0
set_input_delay 2.0 -clock clk [get_ports {ui_in* uio_in* ena rst_n}]
set_output_delay 2.0 -clock clk [all_outputs]
set_false_path -from [get_ports rst_n]

set all_ffs [get_cells -quiet -hierarchical -filter "ref_name =~ *dff*"]

set fast_pats {
    *bstate* *sub_st* *stg_* *staging_buf* *intake_src* *wait_sel*
    *pif_* *ref_cnt* *tmp_24* *imm_target* *rx_to_stg* *opi_rd_to_reg*
    *opi_rdy_sticky* *opi_req* *opi_rw* *opi_short_2b* *opi_wdata* *opi_clr_rdy*
    *br_cmd_valid* *mode_set_* *gpio_op_en* *gpio_is_set* *gpio_pin_idx* *latch_psram_base*
    *sb_wr_12t_en* *sb_wr_12t_addr* *sb_wr_1t_en* *sb_wr_1t_addr* *sb_wr_1t_data*
    *sb_pc_* *flash_jump_req* *flash_byte_req* *q0_* *q1_* *s1_*
    *u_spi0* *u_qspi* *u_spi1* *u_mux* *core_ce* *ce_cnt* *div_cnt* *sys_rst_n*
    *u_opi* *io_latch_data* *q_latch_nibs*
}

set steady_pats {
    *br_cmd* *br_p* *alt_bank* *sb_wr_* *sb_pc_* *u_wall* *u_spi0*
}

proc matches_any {name pats} {
    foreach p $pats {
        if {[string match $p $name]} { return 1 }
    }
    return 0
}

set sys_rst_ff {}
set core_ce_ffs {}
set steady_ctrl_src {}

foreach c $all_ffs {
    set cname [get_full_name $c]
    set q_pin [get_pins -quiet "$cname/Q"]
    if {[llength $q_pin] == 0} { set q_pin [get_pins -quiet "$cname/QN"] }
    if {[llength $q_pin] == 0} { continue }
    set q_net [get_nets -quiet -of_objects $q_pin]
    if {[llength $q_net] == 0} { continue }
    set nname [get_full_name $q_net]

    if {[string match *sys_rst_n* $nname]} {
        lappend sys_rst_ff $c
    }
    if {[matches_any $nname $steady_pats]} {
        lappend steady_ctrl_src $c
    }
    if {![matches_any $nname $fast_pats] || [string match *u_opi*addr_reg* $nname]} {
        lappend core_ce_ffs $c
    }
}

puts "MCP DEBUG: all_ffs=[llength $all_ffs], core_ce_ffs=[llength $core_ce_ffs], steady_ctrl_src=[llength $steady_ctrl_src]"

if {[llength $sys_rst_ff] > 0} {
    set_false_path -from $sys_rst_ff
}
if {[llength $core_ce_ffs] > 0} {
    set_multicycle_path 4 -setup -from $core_ce_ffs -to $core_ce_ffs
    set_multicycle_path 3 -hold  -from $core_ce_ffs -to $core_ce_ffs
}
if {[llength $steady_ctrl_src] > 0 && [llength $core_ce_ffs] > 0} {
    set_multicycle_path 4 -setup -from $steady_ctrl_src -to $core_ce_ffs
    set_multicycle_path 3 -hold  -from $steady_ctrl_src -to $core_ce_ffs
}