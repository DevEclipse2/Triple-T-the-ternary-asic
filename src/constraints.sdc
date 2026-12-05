create_clock [get_ports clk] -name clk -period 20.0
set_input_delay 2.0 -clock clk [get_ports {ui_in* uio_in* ena rst_n}]
set_output_delay 2.0 -clock clk [all_outputs]
set_false_path -from [get_ports rst_n]

set sys_rst_ff [get_cells -quiet -hierarchical -filter "ref_name =~ *dff* && full_name =~ *sys_rst_n*"]
if {[llength $sys_rst_ff] > 0} {
    set_false_path -from $sys_rst_ff
}

# 1. Split Brains flip-flops into clean, small banks (no giant OR chains)
set brains_mac   [get_cells -quiet -hierarchical -filter "ref_name =~ *dff* && full_name =~ *mac_*"]
set brains_regs  [get_cells -quiet -hierarchical -filter "ref_name =~ *dff* && (full_name =~ *gp_reg_* || full_name =~ *sp0_trib* || full_name =~ *sp1_trib* || full_name =~ *spf_* || full_name =~ *stack_pc* || full_name =~ *tmp_12t_lat*)"]
set brains_logic [get_cells -quiet -hierarchical -filter "ref_name =~ *dff* && (full_name =~ *u_brains/* || full_name =~ *carry_reg* || full_name =~ *am_buff_* || full_name =~ *alias_* || full_name =~ *mask_* || full_name =~ *execute_stage* || full_name =~ *write_allow* || full_name =~ *program_counter*)"]

# 2. Bridge command, bank, & sideband control registers driving Brains
set bridge_cmd_src [get_cells -quiet -hierarchical -filter "ref_name =~ *dff* && (full_name =~ *br_cmd* || full_name =~ *br_p* || full_name =~ *alt_bank* || full_name =~ *sb_wr_* || full_name =~ *sb_pc_*)"]

# 3. Address Wall ternary->binary conversion sources (psram_base_bin20 + flash base)
set wall_base_src [get_cells -quiet -hierarchical -filter "ref_name =~ *dff* && (full_name =~ *u_wall/* || full_name =~ *psram_base_bin20* || full_name =~ *flash_base*)"]

# 4. Strictly core_ce-gated destination flip-flops in Bridge, Wall, & OSPI
set bridge_wall_dst [get_cells -quiet -hierarchical -filter "ref_name =~ *dff* && (full_name =~ *flash_jump_addr* || full_name =~ *psram_base_bin20* || full_name =~ *gpio_wr_bit* || full_name =~ *sb_wr_12t_data* || full_name =~ *u_opi*addr_reg*)"]

puts "MCP DEBUG: mac=[llength $brains_mac], regs=[llength $brains_regs], logic=[llength $brains_logic], bridge_src=[llength $bridge_cmd_src], wall_src=[llength $wall_base_src], dst=[llength $bridge_wall_dst]"

# --- Bank A: Dedicated MAC paths (any Brains or Bridge source -> MAC accumulators) ---
set mac_src [concat $brains_mac $brains_regs $brains_logic $bridge_cmd_src]
if {[llength $mac_src] > 0 && [llength $brains_mac] > 0} {
    set_multicycle_path 4 -setup -from $mac_src -to $brains_mac
    set_multicycle_path 3 -hold  -from $mac_src -to $brains_mac
}

# --- Bank B: Brains internal 12.5 MHz (4-cycle) non-MAC paths ---
set brains_non_mac [concat $brains_regs $brains_logic]
if {[llength $brains_non_mac] > 0} {
    set_multicycle_path 4 -setup -from $brains_non_mac -to $brains_non_mac
    set_multicycle_path 3 -hold  -from $brains_non_mac -to $brains_non_mac
}
if {[llength $brains_mac] > 0 && [llength $brains_non_mac] > 0} {
    set_multicycle_path 4 -setup -from $brains_mac -to $brains_non_mac
    set_multicycle_path 3 -hold  -from $brains_mac -to $brains_non_mac
}

# --- Bank C: Bridge cmd/valid/sideband -> Brains non-MAC registers ---
if {[llength $bridge_cmd_src] > 0 && [llength $brains_non_mac] > 0} {
    set_multicycle_path 4 -setup -from $bridge_cmd_src -to $brains_non_mac
    set_multicycle_path 3 -hold  -from $bridge_cmd_src -to $brains_non_mac
}

# --- Bank D: Brains + Bridge + Wall -> core_ce-gated Bridge/Wall/OSPI endpoints ---
set dst_src [concat $brains_mac $brains_regs $brains_logic $bridge_cmd_src $wall_base_src]
if {[llength $dst_src] > 0 && [llength $bridge_wall_dst] > 0} {
    set_multicycle_path 4 -setup -from $dst_src -to $bridge_wall_dst
    set_multicycle_path 3 -hold  -from $dst_src -to $bridge_wall_dst
}