create_clock [get_ports clk] -name clk -period 20.0
set_input_delay 2.0 -clock clk [all_inputs]
set_output_delay 2.0 -clock clk [all_outputs]
set_false_path -from [get_ports rst_n]

set brains_regs [get_cells -quiet {*sp0_trib* *sp1_trib* *spf_flag* *spf_trib2* *mac_* *carry_reg* *gp_reg_* *stack_pc* *am_buff_* *alias_* *mask_* *execute_stage* *write_allow* *tmp_12t_lat* *alu_* *tritwise_* *tritshift_* *program_counter*}]

set_multicycle_path 4 -setup -from $brains_regs -to $brains_regs
set_multicycle_path 3 -hold  -from $brains_regs -to $brains_regs

set wall_bridge_dst [get_cells -quiet {*flash_jump_addr* *opi_addr* *psram_base_bin20* *pif_tx_shift* *staging_buf* *gpio_wr_bit* *sb_wr_12t_data* *q0_latch_data* *q1_latch_data* *s1_latch_data* *opi_wdata*}]

set_multicycle_path 4 -setup -from $brains_regs -to $wall_bridge_dst
set_multicycle_path 3 -hold  -from $brains_regs -to $wall_bridge_dst