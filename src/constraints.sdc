# Base 50 MHz clock (keep TT's existing input/output delays above this)
create_clock [get_ports clk] -name clk -period 20.0

set_multicycle_path 4 -setup -from [get_cells -hierarchical *u_brains*] -to [get_cells -hierarchical *u_brains*]
set_multicycle_path 3 -hold  -from [get_cells -hierarchical *u_brains*] -to [get_cells -hierarchical *u_brains*]
set_multicycle_path 4 -setup -from [get_cells -hierarchical *u_brains*] -to [get_cells -hierarchical *u_wall*]
set_multicycle_path 3 -hold  -from [get_cells -hierarchical *u_brains*] -to [get_cells -hierarchical *u_wall*]