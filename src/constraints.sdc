create_clock [get_ports clk] -name clk -period 20.0
set_input_delay 2.0 -clock clk [get_ports {ui_in* uio_in* ena rst_n}]
set_output_delay 2.0 -clock clk [all_outputs]
set_false_path -from [get_ports rst_n]

# 1. All brains flip-flops (matches both u_brains.* and prefix-stripped flattened names)
set brains_ffs [get_cells -quiet -filter "ref_name =~ *dff*" {
    *u_brains*
    *sp0_trib* *sp1_trib* *spf_flag* *spf_trib2*
    *mac_* *carry_reg* *gp_reg_* *stack_pc*
    *am_buff_* *alias_* *mask_*
    *execute_stage* *write_allow* *tmp_12t_lat*
    *alu_* *tritwise_* *tritshift_* *program_counter* *pc_*
}]

# 2. Bridge instruction registers that drive brains decode & sideband read muxes
set bridge_cmd_src [get_cells -quiet -filter "ref_name =~ *dff*" {
    *br_cmd* *br_p0* *br_p1* *br_p2*
}]

# 3. core_ce-sampled destination flip-flops in bridge & clock_addr_wall
set bridge_wall_dst [get_cells -quiet -filter "ref_name =~ *dff*" {
    *flash_jump_addr*
    *opi_addr*
    *psram_base_bin20*
    *pif_tx_shift*
    *staging_buf*
    *gpio_wr_bit*
    *sb_wr_12t_data*
    *q0_latch_data*
    *q1_latch_data*
    *s1_latch_data*
    *opi_wdata*
}]


set wall_base_src [get_cells -quiet -filter "ref_name =~ *dff*" {*psram_base_bin20*}]

set sys_rst_ff [get_cells -quiet -filter "ref_name =~ *dff*" {*sys_rst_n*}]

puts "MCP DEBUG: brains_ffs=[llength $brains_ffs], bridge_cmd_src=[llength $bridge_cmd_src], bridge_wall_dst=[llength $bridge_wall_dst]"

if {[llength $sys_rst_ff] > 0} {
    set_false_path -from $sys_rst_ff
}

if {[llength $wall_base_src] > 0 && [llength $bridge_wall_dst] > 0} {
    set_multicycle_path 4 -setup -from $wall_base_src -to $bridge_wall_dst
    set_multicycle_path 3 -hold  -from $wall_base_src -to $bridge_wall_dst
}
# Brains internal 12.5 MHz (4-cycle) paths
if {[llength $brains_ffs] > 0} {
    set_multicycle_path 4 -setup -from $brains_ffs -to $brains_ffs
    set_multicycle_path 3 -hold  -from $brains_ffs -to $brains_ffs
}

# Bridge cmd/params -> Brains (held steady across core_ce)
if {[llength $bridge_cmd_src] > 0 && [llength $brains_ffs] > 0} {
    set_multicycle_path 4 -setup -from $bridge_cmd_src -to $brains_ffs
    set_multicycle_path 3 -hold  -from $bridge_cmd_src -to $brains_ffs
}

# Brains & Bridge cmd/params -> Bridge/Wall core_ce-sampled endpoints
if {[llength $brains_ffs] > 0 && [llength $bridge_wall_dst] > 0} {
    set_multicycle_path 4 -setup -from $brains_ffs -to $bridge_wall_dst
    set_multicycle_path 3 -hold  -from $brains_ffs -to $bridge_wall_dst
}

if {[llength $bridge_cmd_src] > 0 && [llength $bridge_wall_dst] > 0} {
    set_multicycle_path 4 -setup -from $bridge_cmd_src -to $bridge_wall_dst
    set_multicycle_path 3 -hold  -from $bridge_cmd_src -to $bridge_wall_dst
}