create_clock [get_ports clk] -name clk -period 20.0
set_input_delay 2.0 -clock clk [get_ports {ui_in* uio_in* ena rst_n}]
set_output_delay 2.0 -clock clk [all_outputs]
set_false_path -from [get_ports rst_n]

set all_ffs    [get_cells -quiet -hierarchical -filter "ref_name =~ *dff*"]
set sys_rst_ff [get_cells -quiet -hierarchical -filter "ref_name =~ *dff* && full_name =~ *sys_rst_n*"]

# All strictly core_ce-gated destination flip-flops (80 ns / 4-cycle window)
set core_ce_dst [get_cells -quiet -hierarchical -filter "ref_name =~ *dff* && ( \
    full_name =~ *u_brains/* || \
    full_name =~ *sp0_trib* || full_name =~ *sp1_trib* || \
    full_name =~ *spf_flag* || full_name =~ *spf_trib2* || \
    full_name =~ *mac_* || full_name =~ *carry_reg* || \
    full_name =~ *gp_reg_* || full_name =~ *stack_pc* || \
    full_name =~ *am_buff_* || full_name =~ *alias_* || full_name =~ *mask_* || \
    full_name =~ *execute_stage* || full_name =~ *write_allow* || \
    full_name =~ *tmp_12t_lat* || full_name =~ *alu_* || \
    full_name =~ *tritwise_* || full_name =~ *tritshift_* || \
    full_name =~ *program_counter* || full_name =~ *pc_* || \
    full_name =~ *flash_jump_addr* || \
    full_name =~ *psram_base_bin20* || \
    full_name =~ *gpio_wr_bit* || \
    full_name =~ *sb_wr_12t_data* || \
    full_name =~ *u_opi*addr_reg* \
)"]

puts "MCP DEBUG: all_ffs=[llength $all_ffs], core_ce_dst=[llength $core_ce_dst]"

if {[llength $sys_rst_ff] > 0} {
    set_false_path -from $sys_rst_ff
}

if {[llength $all_ffs] > 0 && [llength $core_ce_dst] > 0} {
    set_multicycle_path 4 -setup -from $all_ffs -to $core_ce_dst
    set_multicycle_path 3 -hold  -from $all_ffs -to $core_ce_dst
}