create_clock [get_ports clk] -name clk -period 20.0
set_input_delay 2.0 -clock clk [get_ports {ui_in* uio_in* ena rst_n}]
set_output_delay 2.0 -clock clk [all_outputs]
set_false_path -from [get_ports rst_n]

set sys_rst_ff [get_cells -quiet -hierarchical -filter "ref_name =~ *dff* && full_name =~ *sys_rst_n*"]
if {[llength $sys_rst_ff] > 0} {
    set_false_path -from $sys_rst_ff
}

# Bank 1: Brains internal 12.5 MHz core_ce state (self-contained)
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

# Bank 2: Bridge control & sideband registers driving Brains
set bridge_ctrl_src [get_cells -quiet -hierarchical -filter "ref_name =~ *dff* && ( \
    full_name =~ *br_cmd* || full_name =~ *br_p0* || \
    full_name =~ *br_p1* || full_name =~ *br_p2* || \
    full_name =~ *alt_bank* || \
    full_name =~ *sb_wr_* || full_name =~ *sb_pc_* \
)"]

# Bank 3: Address Wall ternary-to-binary conversion sources
set wall_src [get_cells -quiet -hierarchical -filter "ref_name =~ *dff* && ( \
    full_name =~ *u_wall/* || \
    full_name =~ *psram_base_bin20* || \
    full_name =~ *flash_base* \
)"]

# Bank 4: Strictly core_ce-gated Bridge & OSPI address/data endpoints
set bridge_opi_dst [get_cells -quiet -hierarchical -filter "ref_name =~ *dff* && ( \
    full_name =~ *flash_jump_addr* || \
    full_name =~ *psram_base_bin20* || \
    full_name =~ *gpio_wr_bit* || \
    full_name =~ *sb_wr_12t_data* || \
    full_name =~ *u_opi*addr_reg* \
)"]

puts "MCP DEBUG: brains=[llength $brains_ffs], bridge_src=[llength $bridge_ctrl_src], wall_src=[llength $wall_src], dst=[llength $bridge_opi_dst]"

# 1. Brains -> Brains (80 ns)
if {[llength $brains_ffs] > 0} {
    set_multicycle_path 4 -setup -from $brains_ffs -to $brains_ffs
    set_multicycle_path 3 -hold  -from $brains_ffs -to $brains_ffs
}

# 2. Bridge cmd/valid/sideband -> Brains (80 ns)
if {[llength $bridge_ctrl_src] > 0 && [llength $brains_ffs] > 0} {
    set_multicycle_path 4 -setup -from $bridge_ctrl_src -to $brains_ffs
    set_multicycle_path 3 -hold  -from $bridge_ctrl_src -to $brains_ffs
}

# 3. Brains + Bridge -> core_ce-gated Bridge/OSPI endpoints (80 ns)
if {[llength $brains_ffs] > 0 && [llength $bridge_opi_dst] > 0} {
    set_multicycle_path 4 -setup -from $brains_ffs -to $bridge_opi_dst
    set_multicycle_path 3 -hold  -from $brains_ffs -to $bridge_opi_dst
}
if {[llength $bridge_ctrl_src] > 0 && [llength $bridge_opi_dst] > 0} {
    set_multicycle_path 4 -setup -from $bridge_ctrl_src -to $bridge_opi_dst
    set_multicycle_path 3 -hold  -from $bridge_ctrl_src -to $bridge_opi_dst
}

# 4. Address Wall -> core_ce-gated Bridge/OSPI/Wall endpoints (80 ns)
if {[llength $wall_src] > 0 && [llength $bridge_opi_dst] > 0} {
    set_multicycle_path 4 -setup -from $wall_src -to $bridge_opi_dst
    set_multicycle_path 3 -hold  -from $wall_src -to $bridge_opi_dst
}