# Source constraints only. Interface-generated DDR/HSIO delays and mapped CDC
# constraints must be added after the peripheral configuration is checked.
# Do not reuse the vendor SDC containing USER_PERIOD / Ti60F100 C4 paths.
create_clock -name clk_25m -period 40.000 [get_ports {clk_25m}]
create_generated_clock -name ddr_core_clk -source [get_ports {clk_25m}] -multiply_by 4 [get_ports {ddr_core_clk}]
create_generated_clock -name core_clk -source [get_ports {clk_25m}] -multiply_by 8 -divide_by 1 [get_ports {core_clk}]
create_generated_clock -name hdmi_ref_clk -source [get_ports {clk_25m}] -multiply_by 6 -divide_by 5 [get_ports {hdmi_ref_clk}]
create_generated_clock -name pixel_clk -source [get_ports {hdmi_ref_clk}] -multiply_by 99 -divide_by 20 [get_ports {pixel_clk}]
create_generated_clock -name clk_100m -source [get_ports {clk_25m}] -multiply_by 4 [get_ports {clk_100m}]
create_generated_clock -name sdram_clk -source [get_ports {clk_25m}] -multiply_by 16 [get_ports {sdram_clk}]
# Calibration clock phases change at run time; their generated timing must come
# from Interface Designer. No blanket false paths or asynchronous clock groups.
create_generated_clock -name cpu_clk -source [get_ports {clk_25m}] -multiply_by 10 -divide_by 1 [get_ports {cpu_clk}]
