create_clock [get_ports clk] -name clk -period 20.0
set_input_delay 2.0 -clock clk [get_ports {ui_in* uio_in* ena rst_n}]
set_output_delay 2.0 -clock clk [all_outputs]
set_false_path -from [get_ports rst_n]

set sys_rst_ff [get_cells -quiet -hierarchical -filter "ref_name =~ *dff* && full_name =~ *sys_rst_n*"]
if {[llength $sys_rst_ff] > 0} {
    set_false_path -from $sys_rst_ff
}

# 1. All u_brains flip-flops preserved by keep_hierarchy
set brains_ffs [get_cells -quiet -hierarchical -filter "ref_name =~ *dff* && full_name =~ *u_brains/*"]

# 2. Bridge control & sideband registers driving Brains
set bridge_ctrl [get_cells -quiet -hierarchical -filter "ref_name =~ *dff* && ( \
    full_name =~ *br_cmd* || full_name =~ *br_p* || \
    full_name =~ *alt_bank* || full_name =~ *sb_wr_* || full_name =~ *sb_pc_* \
)"]

# 3. Wall & SPI0 boot/base registers feeding address conversion
set wall_ffs [get_cells -quiet -hierarchical -filter "ref_name =~ *dff* && ( \
    full_name =~ *u_wall/* || full_name =~ *psram_base* || \
    full_name =~ *flash_base* || full_name =~ *boot_offset* || \
    full_name =~ *u_spi0* \
)"]

# 4. Strictly core_ce-gated destination flip-flops in Bridge, Wall, & OSPI
set core_ce_dst [get_cells -quiet -hierarchical -filter "ref_name =~ *dff* && ( \
    full_name =~ *flash_jump_addr* || full_name =~ *psram_base_bin20* || \
    full_name =~ *gpio_wr_bit* || full_name =~ *sb_wr_12t_data* || \
    full_name =~ *u_opi*addr_reg* \
)"]

puts "MCP DEBUG: brains=[llength $brains_ffs], bridge_ctrl=[llength $bridge_ctrl], wall=[llength $wall_ffs], dst=[llength $core_ce_dst]"

# Brains internal 12.5 MHz paths
if {[llength $brains_ffs] > 0} {
    set_multicycle_path 4 -setup -from $brains_ffs -to $brains_ffs
    set_multicycle_path 3 -hold  -from $brains_ffs -to $brains_ffs
}

# Bridge control & sideband -> Brains
if {[llength $bridge_ctrl] > 0 && [llength $brains_ffs] > 0} {
    set_multicycle_path 4 -setup -from $bridge_ctrl -to $brains_ffs
    set_multicycle_path 3 -hold  -from $bridge_ctrl -to $brains_ffs
}

# Brains -> core_ce-gated Bridge / Wall / OSPI destinations
if {[llength $brains_ffs] > 0 && [llength $core_ce_dst] > 0} {
    set_multicycle_path 4 -setup -from $brains_ffs -to $core_ce_dst
    set_multicycle_path 3 -hold  -from $brains_ffs -to $core_ce_dst
}

# Bridge control -> core_ce-gated Bridge / Wall / OSPI destinations
if {[llength $bridge_ctrl] > 0 && [llength $core_ce_dst] > 0} {
    set_multicycle_path 4 -setup -from $bridge_ctrl -to $core_ce_dst
    set_multicycle_path 3 -hold  -from $bridge_ctrl -to $core_ce_dst
}

# Wall & SPI0 boot/base -> core_ce-gated Bridge / Wall / OSPI destinations
if {[llength $wall_ffs] > 0 && [llength $core_ce_dst] > 0} {
    set_multicycle_path 4 -setup -from $wall_ffs -to $core_ce_dst
    set_multicycle_path 3 -hold  -from $wall_ffs -to $core_ce_dst
}