create_clock [get_ports clk] -name clk -period 20.0
set_input_delay 2.0 -clock clk [get_ports {ui_in* uio_in* ena rst_n}]
set_output_delay 2.0 -clock clk [all_outputs]
set_false_path -from [get_ports rst_n]

# 1. All brains flip-flops (matches both hierarchical and flattened names)
set brains_ffs [get_cells -quiet -hierarchical -filter "ref_name =~ *dff* && ( \
    full_name =~ *u_brains/* || \
    full_name =~ *sp0_trib* || full_name =~ *sp1_trib* || \
    full_name =~ *spf_flag* || full_name =~ *spf_trib2* || \
    full_name =~ *mac_* || full_name =~ *carry_reg* || \
    full_name =~ *gp_reg_* || full_name =~ *stack_pc* || \
    full_name =~ *am_buff_* || full_name =~ *alias_* || full_name =~ *mask_* || \
    full_name =~ *execute_stage* || full_name =~ *write_allow* || \
    full_name =~ *tmp_12t_lat* || full_name =~ *alu_* || \
    full_name =~ *tritwise_* || full_name =~ *tritshift_* || \
    full_name =~ *program_counter* || full_name =~ *pc_* \
)"]


set all_ffs [get_cells -quiet -hierarchical -filter "ref_name =~ *dff*"]

# 2. Bridge instruction & valid registers driving brains decode / sideband muxes
set bridge_cmd_src [get_cells -quiet -hierarchical -filter "ref_name =~ *dff* && ( \
    full_name =~ *br_cmd* || full_name =~ *br_p0* || \
    full_name =~ *br_p1* || full_name =~ *br_p2* \
)"]

puts "MCP DEBUG: brains_ffs=[llength $brains_ffs], bridge_cmd_src=[llength $bridge_cmd_src], bridge_wall_dst=[llength $bridge_wall_dst], all_ffs=[llength $all_ffs]"

if {[llength $all_ffs] > 0 && [llength $bridge_wall_dst] > 0} {
    set_multicycle_path 4 -setup -from $all_ffs -to $bridge_wall_dst
    set_multicycle_path 3 -hold  -from $all_ffs -to $bridge_wall_dst
}


# 3. Strictly core_ce-gated destination flip-flops in bridge & clock_addr_wall
set bridge_wall_dst [get_cells -quiet -hierarchical -filter "ref_name =~ *dff* && ( \
    full_name =~ *flash_jump_addr* || \
    full_name =~ *psram_base_bin20* || \
    full_name =~ *gpio_wr_bit* || \
    full_name =~ *sb_wr_12t_data* \
)"]

set wall_base_src [get_cells -quiet -hierarchical -filter "ref_name =~ *dff* && full_name =~ *psram_base_bin20*"]
set sys_rst_ff    [get_cells -quiet -hierarchical -filter "ref_name =~ *dff* && full_name =~ *sys_rst_n*"]

puts "MCP DEBUG: brains_ffs=[llength $brains_ffs], bridge_cmd_src=[llength $bridge_cmd_src], bridge_wall_dst=[llength $bridge_wall_dst]"

if {[llength $sys_rst_ff] > 0} {
    set_false_path -from $sys_rst_ff
}

# Brains internal 12.5 MHz (4-cycle) paths
if {[llength $brains_ffs] > 0} {
    set_multicycle_path 4 -setup -from $brains_ffs -to $brains_ffs
    set_multicycle_path 3 -hold  -from $brains_ffs -to $brains_ffs
}

# Bridge cmd/params/valid -> Brains (held steady across core_ce)
if {[llength $bridge_cmd_src] > 0 && [llength $brains_ffs] > 0} {
    set_multicycle_path 4 -setup -from $bridge_cmd_src -to $brains_ffs
    set_multicycle_path 3 -hold  -from $bridge_cmd_src -to $brains_ffs
}

# Brains & Bridge cmd/params -> strictly core_ce-gated Bridge/Wall endpoints
if {[llength $brains_ffs] > 0 && [llength $bridge_wall_dst] > 0} {
    set_multicycle_path 4 -setup -from $brains_ffs -to $bridge_wall_dst
    set_multicycle_path 3 -hold  -from $brains_ffs -to $bridge_wall_dst
}

if {[llength $bridge_cmd_src] > 0 && [llength $bridge_wall_dst] > 0} {
    set_multicycle_path 4 -setup -from $bridge_cmd_src -to $bridge_wall_dst
    set_multicycle_path 3 -hold  -from $bridge_cmd_src -to $bridge_wall_dst
}

if {[llength $wall_base_src] > 0 && [llength $bridge_wall_dst] > 0} {
    set_multicycle_path 4 -setup -from $wall_base_src -to $bridge_wall_dst
    set_multicycle_path 3 -hold  -from $wall_base_src -to $bridge_wall_dst
}

# All sequential startpoints -> core_ce-gated flash_jump_addr (80 ns window)
set flash_jump_dst [get_cells -quiet -hierarchical -filter "ref_name =~ *dff* && full_name =~ *flash_jump_addr*"]

puts "MCP DEBUG: brains_ffs=[llength $brains_ffs], bridge_cmd_src=[llength $bridge_cmd_src], bridge_wall_dst=[llength $bridge_wall_dst], flash_jump_dst=[llength $flash_jump_dst]"

if {[llength $all_ffs] > 0 && [llength $flash_jump_dst] > 0} {
    set_multicycle_path 4 -setup -from $all_ffs -to $flash_jump_dst
    set_multicycle_path 3 -hold  -from $all_ffs -to $flash_jump_dst
}

puts "MCP DEBUG: brains_ffs=[llength $brains_ffs], bridge_cmd_src=[llength $bridge_cmd_src], bridge_wall_dst=[llength $bridge_wall_dst], all_ffs=[llength $all_ffs]"

if {[llength $all_ffs] > 0 && [llength $bridge_wall_dst] > 0} {
    set_multicycle_path 4 -setup -from $all_ffs -to $bridge_wall_dst
    set_multicycle_path 3 -hold  -from $all_ffs -to $bridge_wall_dst
}