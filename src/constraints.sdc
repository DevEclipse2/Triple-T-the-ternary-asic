create_clock [get_ports clk] -name clk -period 20.0
set_input_delay 2.0 -clock clk [get_ports {ui_in* uio_in* ena rst_n}]
set_output_delay 2.0 -clock clk [all_outputs]
set_false_path -from [get_ports rst_n]

set all_ffs [get_cells -quiet -hierarchical -filter "ref_name =~ *dff*"]

# Explicit whitelist of 12.5 MHz (core_ce) registers
set core_ce_pats {
    *u_brains*
    *psram_base_bin20*
    *alu_command* *tritwise_command* *tritshift_tritwise_command*
    *alu_t4_* *alu_t1_* *br_cmd_done*
}

# 50 MHz bridge/flash registers that hold steady across core_ce when feeding u_brains / u_wall
# 50 MHz bridge/flash registers that hold steady across core_ce when feeding u_brains / u_wall
set steady_pats {
    *br_cmd\[* *br_p0* *br_p1* *br_p2* *cmd_bank* *alt_bank*
    *meta_stride* *intake_src* *opi_use_direct*
}

# 50 MHz registers that capture slow u_brains / u_wall combinational outputs on core_ce
set capture_pats {
    *u_flash.shift_reg* *flash_byte_data*
    *u_opi*addr_reg*
    *staging_buf*
    *opi_wdata*
    *sb_wr_12t_data*
    *io_latch_data* *q0_latch_data*
    *pif_uio_out*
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
set core_ce_capture_ffs {}

foreach c $all_ffs {
    set cname [get_full_name $c]
    set q_pin [get_pins -quiet "$cname/Q"]
    if {[llength $q_pin] == 0} { set q_pin [get_pins -quiet "$cname/QN"] }
    if {[llength $q_pin] == 0} { continue }
    set q_net [get_nets -quiet -of_objects $q_pin]
    if {[llength $q_net] == 0} { continue }
    set nname [get_full_name $q_net]

    if {[string match *sys_rst_n* $nname] || [string match *rst_sync* $nname]} {
        lappend sys_rst_ff $c
    }
    if {[matches_any $nname $core_ce_pats]} {
        lappend core_ce_ffs $c
    } elseif {[matches_any $nname $steady_pats]} {
        lappend steady_ctrl_src $c
    }
    if {[matches_any $nname $capture_pats]} {
        lappend core_ce_capture_ffs $c
    }
}

puts "MCP DEBUG: all_ffs=[llength $all_ffs], core_ce_ffs=[llength $core_ce_ffs], steady_ctrl_src=[llength $steady_ctrl_src], capture_ffs=[llength $core_ce_capture_ffs]"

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
set slow_comb_nets [get_nets -quiet -hierarchical {
    *sb_rd_12t_data_a* *sb_rd_4t_data* *sb_rd_1t_data*
    *bin_addr_20b* *psram_addr_24b* *flash_addr_24b*
}]
if {[llength $core_ce_capture_ffs] > 0} {
    if {[llength $core_ce_ffs] > 0} {
        set_multicycle_path 4 -setup -from $core_ce_ffs -to $core_ce_capture_ffs
        set_multicycle_path 3 -hold  -from $core_ce_ffs -to $core_ce_capture_ffs
    }
    if {[llength $steady_ctrl_src] > 0 && [llength $slow_comb_nets] > 0} {
        set_multicycle_path 4 -setup -from $steady_ctrl_src -through $slow_comb_nets -to $core_ce_capture_ffs
        set_multicycle_path 3 -hold  -from $steady_ctrl_src -through $slow_comb_nets -to $core_ce_capture_ffs
    }
}