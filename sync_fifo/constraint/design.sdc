create_clock -name clk -period 20.0 -waveform {0.0 10.0} [get_ports clk]

set_clock_uncertainty -setup 0.25 [get_clocks clk]

set_clock_uncertainty -hold 0.10 [get_clocks clk]

set input_ports [get_ports {rst_n wr_en rd_en data_in*}]

set output_ports [get_ports {data_out* full empty rd_valid occupancy*}]

set_input_delay -clock [get_clocks clk] \
    -max 2.0 $input_ports

set_input_delay -clock [get_clocks clk] \
    -min 0.5 $input_ports

set_output_delay -clock [get_clocks clk] \
    -max 2.0 $output_ports

set_output_delay -clock [get_clocks clk] \
    -min 0.5 $output_ports

set_input_transition 0.10 $input_ports

set_load 0.01 $output_ports
