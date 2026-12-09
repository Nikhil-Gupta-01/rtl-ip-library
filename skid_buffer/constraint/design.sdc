create_clock -name clk -period 10.000 -waveform {0.000 5.000} [get_ports clk]

set_clock_uncertainty  -setup 0.200 [get_clocks clk]
set_clock_uncertainty  -hold 0.100 [get_clocks clk]

set_clock_transition 0.150 [get_clock clk]

set DATA_INPUTS [get_ports {in_data[*] in_valid out_ready}]
set DATA_OUTPUTS [get_ports {out_data[*] out_valid in_ready}]

set_input_delay -clock [get_clocks clk] -max 2.000 $DATA_INPUTS

set_output_delay -clock [get_clocks clk] -min -0.200 $DATA_OUTPUTS

set_input_transition 0.150 $DATA_INPUTS

set_input_transition 0.150 [get_ports rst_n]

# 0.020 pF = 20 fF, assuming pF capacitance units.

set_load 0.020 $DATA_OUTPUTS

# Reset deassertion is safely controlled externally.

set_false_path -from [get_ports rst_n]
