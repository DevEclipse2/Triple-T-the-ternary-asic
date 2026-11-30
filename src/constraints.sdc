create_clock [get_ports clk] -name clk -period 20.0
set_input_delay 2.0 -clock clk [remove_from_collection [all_inputs] [get_ports clk]]
set_output_delay 2.0 -clock clk [all_outputs]
set_false_path -from [get_ports rst_n]

# Match all flattened brains flip-flops (ref_name =~ *dff* filters out buffers/gates)
set brains_ffs [get_cells -quiet -filter "ref_name =~ *dff*" u_brains*]

# Match all core_ce-sampled destination flip-flops in bridge & clock_addr_wall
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

puts "MCP DEBUG: brains_ffs=[llength $brains_ffs], bridge_wall_dst=[llength $bridge_wall_dst]"

if {[llength $brains_ffs] > 0} {
    set_multicycle_path 4 -setup -from $brains_ffs -to $brains_ffs
    set_multicycle_path 3 -hold  -from $brains_ffs -to $brains_ffs
}

if {[llength $brains_ffs] > 0 && [llength $bridge_wall_dst] > 0} {
    set_multicycle_path 4 -setup -from $brains_ffs -to $bridge_wall_dst
    set_multicycle_path 3 -hold  -from $brains_ffs -to $bridge_wall_dst
}