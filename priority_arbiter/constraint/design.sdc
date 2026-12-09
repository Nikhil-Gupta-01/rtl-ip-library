
# Virtual clock (20 ns period)
create_clock -name virtual_clk -period 20.0

# Input delays (ns)
set_input_delay -clock virtual_clk -max 2.0 [all_inputs]
set_input_delay -clock virtual_clk -min 0.0 [all_inputs]

# Output delays (ns)
set_output_delay -clock virtual_clk -max 2.0 [all_outputs]
set_output_delay -clock virtual_clk -min 0.0 [all_outputs]

# Input transition (ns)
set_input_transition 0.2 [all_inputs]

# Output load (pF)
set_load 0.05 [all_outputs]
