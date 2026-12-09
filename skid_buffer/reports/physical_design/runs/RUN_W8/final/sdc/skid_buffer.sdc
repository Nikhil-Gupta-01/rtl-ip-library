###############################################################################
# Created by write_sdc
###############################################################################
current_design skid_buffer
###############################################################################
# Timing Constraints
###############################################################################
create_clock -name clk -period 10.0000 [get_ports {clk}]
set_clock_transition 0.1500 [get_clocks {clk}]
set_clock_uncertainty -setup 0.2000 clk
set_clock_uncertainty -hold 0.1000 clk
set_propagated_clock [get_clocks {clk}]
set_input_delay 2.0000 -clock [get_clocks {clk}] -rise -max -add_delay [get_ports {in_data[0]}]
set_input_delay 2.0000 -clock [get_clocks {clk}] -fall -max -add_delay [get_ports {in_data[0]}]
set_input_delay 2.0000 -clock [get_clocks {clk}] -rise -max -add_delay [get_ports {in_data[1]}]
set_input_delay 2.0000 -clock [get_clocks {clk}] -fall -max -add_delay [get_ports {in_data[1]}]
set_input_delay 2.0000 -clock [get_clocks {clk}] -rise -max -add_delay [get_ports {in_data[2]}]
set_input_delay 2.0000 -clock [get_clocks {clk}] -fall -max -add_delay [get_ports {in_data[2]}]
set_input_delay 2.0000 -clock [get_clocks {clk}] -rise -max -add_delay [get_ports {in_data[3]}]
set_input_delay 2.0000 -clock [get_clocks {clk}] -fall -max -add_delay [get_ports {in_data[3]}]
set_input_delay 2.0000 -clock [get_clocks {clk}] -rise -max -add_delay [get_ports {in_data[4]}]
set_input_delay 2.0000 -clock [get_clocks {clk}] -fall -max -add_delay [get_ports {in_data[4]}]
set_input_delay 2.0000 -clock [get_clocks {clk}] -rise -max -add_delay [get_ports {in_data[5]}]
set_input_delay 2.0000 -clock [get_clocks {clk}] -fall -max -add_delay [get_ports {in_data[5]}]
set_input_delay 2.0000 -clock [get_clocks {clk}] -rise -max -add_delay [get_ports {in_data[6]}]
set_input_delay 2.0000 -clock [get_clocks {clk}] -fall -max -add_delay [get_ports {in_data[6]}]
set_input_delay 2.0000 -clock [get_clocks {clk}] -rise -max -add_delay [get_ports {in_data[7]}]
set_input_delay 2.0000 -clock [get_clocks {clk}] -fall -max -add_delay [get_ports {in_data[7]}]
set_input_delay 2.0000 -clock [get_clocks {clk}] -rise -max -add_delay [get_ports {in_valid}]
set_input_delay 2.0000 -clock [get_clocks {clk}] -fall -max -add_delay [get_ports {in_valid}]
set_input_delay 2.0000 -clock [get_clocks {clk}] -rise -max -add_delay [get_ports {out_ready}]
set_input_delay 2.0000 -clock [get_clocks {clk}] -fall -max -add_delay [get_ports {out_ready}]
set_output_delay -0.2000 -clock [get_clocks {clk}] -rise -min -add_delay [get_ports {in_ready}]
set_output_delay -0.2000 -clock [get_clocks {clk}] -fall -min -add_delay [get_ports {in_ready}]
set_output_delay -0.2000 -clock [get_clocks {clk}] -rise -min -add_delay [get_ports {out_data[0]}]
set_output_delay -0.2000 -clock [get_clocks {clk}] -fall -min -add_delay [get_ports {out_data[0]}]
set_output_delay -0.2000 -clock [get_clocks {clk}] -rise -min -add_delay [get_ports {out_data[1]}]
set_output_delay -0.2000 -clock [get_clocks {clk}] -fall -min -add_delay [get_ports {out_data[1]}]
set_output_delay -0.2000 -clock [get_clocks {clk}] -rise -min -add_delay [get_ports {out_data[2]}]
set_output_delay -0.2000 -clock [get_clocks {clk}] -fall -min -add_delay [get_ports {out_data[2]}]
set_output_delay -0.2000 -clock [get_clocks {clk}] -rise -min -add_delay [get_ports {out_data[3]}]
set_output_delay -0.2000 -clock [get_clocks {clk}] -fall -min -add_delay [get_ports {out_data[3]}]
set_output_delay -0.2000 -clock [get_clocks {clk}] -rise -min -add_delay [get_ports {out_data[4]}]
set_output_delay -0.2000 -clock [get_clocks {clk}] -fall -min -add_delay [get_ports {out_data[4]}]
set_output_delay -0.2000 -clock [get_clocks {clk}] -rise -min -add_delay [get_ports {out_data[5]}]
set_output_delay -0.2000 -clock [get_clocks {clk}] -fall -min -add_delay [get_ports {out_data[5]}]
set_output_delay -0.2000 -clock [get_clocks {clk}] -rise -min -add_delay [get_ports {out_data[6]}]
set_output_delay -0.2000 -clock [get_clocks {clk}] -fall -min -add_delay [get_ports {out_data[6]}]
set_output_delay -0.2000 -clock [get_clocks {clk}] -rise -min -add_delay [get_ports {out_data[7]}]
set_output_delay -0.2000 -clock [get_clocks {clk}] -fall -min -add_delay [get_ports {out_data[7]}]
set_output_delay -0.2000 -clock [get_clocks {clk}] -rise -min -add_delay [get_ports {out_valid}]
set_output_delay -0.2000 -clock [get_clocks {clk}] -fall -min -add_delay [get_ports {out_valid}]
set_false_path\
    -from [get_ports {rst_n}]
###############################################################################
# Environment
###############################################################################
set_load -pin_load 0.0200 [get_ports {in_ready}]
set_load -pin_load 0.0200 [get_ports {out_valid}]
set_load -pin_load 0.0200 [get_ports {out_data[7]}]
set_load -pin_load 0.0200 [get_ports {out_data[6]}]
set_load -pin_load 0.0200 [get_ports {out_data[5]}]
set_load -pin_load 0.0200 [get_ports {out_data[4]}]
set_load -pin_load 0.0200 [get_ports {out_data[3]}]
set_load -pin_load 0.0200 [get_ports {out_data[2]}]
set_load -pin_load 0.0200 [get_ports {out_data[1]}]
set_load -pin_load 0.0200 [get_ports {out_data[0]}]
set_input_transition 0.1500 [get_ports {in_valid}]
set_input_transition 0.1500 [get_ports {out_ready}]
set_input_transition 0.1500 [get_ports {rst_n}]
set_input_transition 0.1500 [get_ports {in_data[7]}]
set_input_transition 0.1500 [get_ports {in_data[6]}]
set_input_transition 0.1500 [get_ports {in_data[5]}]
set_input_transition 0.1500 [get_ports {in_data[4]}]
set_input_transition 0.1500 [get_ports {in_data[3]}]
set_input_transition 0.1500 [get_ports {in_data[2]}]
set_input_transition 0.1500 [get_ports {in_data[1]}]
set_input_transition 0.1500 [get_ports {in_data[0]}]
###############################################################################
# Design Rules
###############################################################################
