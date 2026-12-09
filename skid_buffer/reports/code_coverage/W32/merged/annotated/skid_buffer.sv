//      // verilator_coverage annotation
        `timescale 1ns/1ps
        `default_nettype none
        
        module skid_buffer#(
             parameter integer DATA_WIDTH = 8
        )(
 003039     input  logic                  clk,
+003039  point: type=toggle comment=clk:0->1 hier=tb_skid_buffer_regression.dut
+003036  point: type=toggle comment=clk:1->0 hier=tb_skid_buffer_regression.dut
~000003     input  logic                  rst_n,
+000003  point: type=toggle comment=rst_n:0->1 hier=tb_skid_buffer_regression.dut
-000000  point: type=toggle comment=rst_n:1->0 hier=tb_skid_buffer_regression.dut
        
            // Input interface
 000335     input  logic                  in_valid,
+000335  point: type=toggle comment=in_valid:0->1 hier=tb_skid_buffer_regression.dut
+000335  point: type=toggle comment=in_valid:1->0 hier=tb_skid_buffer_regression.dut
 000631     output logic                  in_ready,
+000631  point: type=toggle comment=in_ready:0->1 hier=tb_skid_buffer_regression.dut
+000628  point: type=toggle comment=in_ready:1->0 hier=tb_skid_buffer_regression.dut
 000455     input  logic [DATA_WIDTH-1:0] in_data,
+000455  point: type=toggle comment=in_data[0]:0->1 hier=tb_skid_buffer_regression.dut
+000455  point: type=toggle comment=in_data[0]:1->0 hier=tb_skid_buffer_regression.dut
+000426  point: type=toggle comment=in_data[10]:0->1 hier=tb_skid_buffer_regression.dut
+000424  point: type=toggle comment=in_data[10]:1->0 hier=tb_skid_buffer_regression.dut
+000410  point: type=toggle comment=in_data[11]:0->1 hier=tb_skid_buffer_regression.dut
+000409  point: type=toggle comment=in_data[11]:1->0 hier=tb_skid_buffer_regression.dut
+000412  point: type=toggle comment=in_data[12]:0->1 hier=tb_skid_buffer_regression.dut
+000412  point: type=toggle comment=in_data[12]:1->0 hier=tb_skid_buffer_regression.dut
+000431  point: type=toggle comment=in_data[13]:0->1 hier=tb_skid_buffer_regression.dut
+000429  point: type=toggle comment=in_data[13]:1->0 hier=tb_skid_buffer_regression.dut
+000432  point: type=toggle comment=in_data[14]:0->1 hier=tb_skid_buffer_regression.dut
+000429  point: type=toggle comment=in_data[14]:1->0 hier=tb_skid_buffer_regression.dut
+000455  point: type=toggle comment=in_data[15]:0->1 hier=tb_skid_buffer_regression.dut
+000454  point: type=toggle comment=in_data[15]:1->0 hier=tb_skid_buffer_regression.dut
+000425  point: type=toggle comment=in_data[16]:0->1 hier=tb_skid_buffer_regression.dut
+000423  point: type=toggle comment=in_data[16]:1->0 hier=tb_skid_buffer_regression.dut
+000430  point: type=toggle comment=in_data[17]:0->1 hier=tb_skid_buffer_regression.dut
+000429  point: type=toggle comment=in_data[17]:1->0 hier=tb_skid_buffer_regression.dut
+000422  point: type=toggle comment=in_data[18]:0->1 hier=tb_skid_buffer_regression.dut
+000420  point: type=toggle comment=in_data[18]:1->0 hier=tb_skid_buffer_regression.dut
+000416  point: type=toggle comment=in_data[19]:0->1 hier=tb_skid_buffer_regression.dut
+000416  point: type=toggle comment=in_data[19]:1->0 hier=tb_skid_buffer_regression.dut
+000422  point: type=toggle comment=in_data[1]:0->1 hier=tb_skid_buffer_regression.dut
+000420  point: type=toggle comment=in_data[1]:1->0 hier=tb_skid_buffer_regression.dut
+000442  point: type=toggle comment=in_data[20]:0->1 hier=tb_skid_buffer_regression.dut
+000441  point: type=toggle comment=in_data[20]:1->0 hier=tb_skid_buffer_regression.dut
+000424  point: type=toggle comment=in_data[21]:0->1 hier=tb_skid_buffer_regression.dut
+000422  point: type=toggle comment=in_data[21]:1->0 hier=tb_skid_buffer_regression.dut
+000454  point: type=toggle comment=in_data[22]:0->1 hier=tb_skid_buffer_regression.dut
+000452  point: type=toggle comment=in_data[22]:1->0 hier=tb_skid_buffer_regression.dut
+000433  point: type=toggle comment=in_data[23]:0->1 hier=tb_skid_buffer_regression.dut
+000430  point: type=toggle comment=in_data[23]:1->0 hier=tb_skid_buffer_regression.dut
+000437  point: type=toggle comment=in_data[24]:0->1 hier=tb_skid_buffer_regression.dut
+000435  point: type=toggle comment=in_data[24]:1->0 hier=tb_skid_buffer_regression.dut
+000437  point: type=toggle comment=in_data[25]:0->1 hier=tb_skid_buffer_regression.dut
+000434  point: type=toggle comment=in_data[25]:1->0 hier=tb_skid_buffer_regression.dut
+000417  point: type=toggle comment=in_data[26]:0->1 hier=tb_skid_buffer_regression.dut
+000417  point: type=toggle comment=in_data[26]:1->0 hier=tb_skid_buffer_regression.dut
+000425  point: type=toggle comment=in_data[27]:0->1 hier=tb_skid_buffer_regression.dut
+000423  point: type=toggle comment=in_data[27]:1->0 hier=tb_skid_buffer_regression.dut
+000424  point: type=toggle comment=in_data[28]:0->1 hier=tb_skid_buffer_regression.dut
+000422  point: type=toggle comment=in_data[28]:1->0 hier=tb_skid_buffer_regression.dut
+000417  point: type=toggle comment=in_data[29]:0->1 hier=tb_skid_buffer_regression.dut
+000415  point: type=toggle comment=in_data[29]:1->0 hier=tb_skid_buffer_regression.dut
+000436  point: type=toggle comment=in_data[2]:0->1 hier=tb_skid_buffer_regression.dut
+000435  point: type=toggle comment=in_data[2]:1->0 hier=tb_skid_buffer_regression.dut
+000447  point: type=toggle comment=in_data[30]:0->1 hier=tb_skid_buffer_regression.dut
+000446  point: type=toggle comment=in_data[30]:1->0 hier=tb_skid_buffer_regression.dut
+000432  point: type=toggle comment=in_data[31]:0->1 hier=tb_skid_buffer_regression.dut
+000432  point: type=toggle comment=in_data[31]:1->0 hier=tb_skid_buffer_regression.dut
+000436  point: type=toggle comment=in_data[3]:0->1 hier=tb_skid_buffer_regression.dut
+000435  point: type=toggle comment=in_data[3]:1->0 hier=tb_skid_buffer_regression.dut
+000437  point: type=toggle comment=in_data[4]:0->1 hier=tb_skid_buffer_regression.dut
+000437  point: type=toggle comment=in_data[4]:1->0 hier=tb_skid_buffer_regression.dut
+000426  point: type=toggle comment=in_data[5]:0->1 hier=tb_skid_buffer_regression.dut
+000425  point: type=toggle comment=in_data[5]:1->0 hier=tb_skid_buffer_regression.dut
+000427  point: type=toggle comment=in_data[6]:0->1 hier=tb_skid_buffer_regression.dut
+000424  point: type=toggle comment=in_data[6]:1->0 hier=tb_skid_buffer_regression.dut
+000434  point: type=toggle comment=in_data[7]:0->1 hier=tb_skid_buffer_regression.dut
+000432  point: type=toggle comment=in_data[7]:1->0 hier=tb_skid_buffer_regression.dut
+000434  point: type=toggle comment=in_data[8]:0->1 hier=tb_skid_buffer_regression.dut
+000431  point: type=toggle comment=in_data[8]:1->0 hier=tb_skid_buffer_regression.dut
+000422  point: type=toggle comment=in_data[9]:0->1 hier=tb_skid_buffer_regression.dut
+000421  point: type=toggle comment=in_data[9]:1->0 hier=tb_skid_buffer_regression.dut
        
            // Output interface
 000151     output logic                  out_valid,
+000151  point: type=toggle comment=out_valid:0->1 hier=tb_skid_buffer_regression.dut
+000151  point: type=toggle comment=out_valid:1->0 hier=tb_skid_buffer_regression.dut
 000739     input  logic                  out_ready,
+000739  point: type=toggle comment=out_ready:0->1 hier=tb_skid_buffer_regression.dut
+000736  point: type=toggle comment=out_ready:1->0 hier=tb_skid_buffer_regression.dut
 000455     output logic [DATA_WIDTH-1:0] out_data
+000455  point: type=toggle comment=out_data[0]:0->1 hier=tb_skid_buffer_regression.dut
+000455  point: type=toggle comment=out_data[0]:1->0 hier=tb_skid_buffer_regression.dut
+000426  point: type=toggle comment=out_data[10]:0->1 hier=tb_skid_buffer_regression.dut
+000424  point: type=toggle comment=out_data[10]:1->0 hier=tb_skid_buffer_regression.dut
+000410  point: type=toggle comment=out_data[11]:0->1 hier=tb_skid_buffer_regression.dut
+000409  point: type=toggle comment=out_data[11]:1->0 hier=tb_skid_buffer_regression.dut
+000412  point: type=toggle comment=out_data[12]:0->1 hier=tb_skid_buffer_regression.dut
+000412  point: type=toggle comment=out_data[12]:1->0 hier=tb_skid_buffer_regression.dut
+000431  point: type=toggle comment=out_data[13]:0->1 hier=tb_skid_buffer_regression.dut
+000429  point: type=toggle comment=out_data[13]:1->0 hier=tb_skid_buffer_regression.dut
+000432  point: type=toggle comment=out_data[14]:0->1 hier=tb_skid_buffer_regression.dut
+000429  point: type=toggle comment=out_data[14]:1->0 hier=tb_skid_buffer_regression.dut
+000455  point: type=toggle comment=out_data[15]:0->1 hier=tb_skid_buffer_regression.dut
+000454  point: type=toggle comment=out_data[15]:1->0 hier=tb_skid_buffer_regression.dut
+000425  point: type=toggle comment=out_data[16]:0->1 hier=tb_skid_buffer_regression.dut
+000423  point: type=toggle comment=out_data[16]:1->0 hier=tb_skid_buffer_regression.dut
+000430  point: type=toggle comment=out_data[17]:0->1 hier=tb_skid_buffer_regression.dut
+000429  point: type=toggle comment=out_data[17]:1->0 hier=tb_skid_buffer_regression.dut
+000422  point: type=toggle comment=out_data[18]:0->1 hier=tb_skid_buffer_regression.dut
+000420  point: type=toggle comment=out_data[18]:1->0 hier=tb_skid_buffer_regression.dut
+000416  point: type=toggle comment=out_data[19]:0->1 hier=tb_skid_buffer_regression.dut
+000416  point: type=toggle comment=out_data[19]:1->0 hier=tb_skid_buffer_regression.dut
+000422  point: type=toggle comment=out_data[1]:0->1 hier=tb_skid_buffer_regression.dut
+000420  point: type=toggle comment=out_data[1]:1->0 hier=tb_skid_buffer_regression.dut
+000442  point: type=toggle comment=out_data[20]:0->1 hier=tb_skid_buffer_regression.dut
+000441  point: type=toggle comment=out_data[20]:1->0 hier=tb_skid_buffer_regression.dut
+000424  point: type=toggle comment=out_data[21]:0->1 hier=tb_skid_buffer_regression.dut
+000422  point: type=toggle comment=out_data[21]:1->0 hier=tb_skid_buffer_regression.dut
+000454  point: type=toggle comment=out_data[22]:0->1 hier=tb_skid_buffer_regression.dut
+000452  point: type=toggle comment=out_data[22]:1->0 hier=tb_skid_buffer_regression.dut
+000433  point: type=toggle comment=out_data[23]:0->1 hier=tb_skid_buffer_regression.dut
+000430  point: type=toggle comment=out_data[23]:1->0 hier=tb_skid_buffer_regression.dut
+000437  point: type=toggle comment=out_data[24]:0->1 hier=tb_skid_buffer_regression.dut
+000435  point: type=toggle comment=out_data[24]:1->0 hier=tb_skid_buffer_regression.dut
+000437  point: type=toggle comment=out_data[25]:0->1 hier=tb_skid_buffer_regression.dut
+000434  point: type=toggle comment=out_data[25]:1->0 hier=tb_skid_buffer_regression.dut
+000417  point: type=toggle comment=out_data[26]:0->1 hier=tb_skid_buffer_regression.dut
+000417  point: type=toggle comment=out_data[26]:1->0 hier=tb_skid_buffer_regression.dut
+000425  point: type=toggle comment=out_data[27]:0->1 hier=tb_skid_buffer_regression.dut
+000423  point: type=toggle comment=out_data[27]:1->0 hier=tb_skid_buffer_regression.dut
+000424  point: type=toggle comment=out_data[28]:0->1 hier=tb_skid_buffer_regression.dut
+000422  point: type=toggle comment=out_data[28]:1->0 hier=tb_skid_buffer_regression.dut
+000417  point: type=toggle comment=out_data[29]:0->1 hier=tb_skid_buffer_regression.dut
+000415  point: type=toggle comment=out_data[29]:1->0 hier=tb_skid_buffer_regression.dut
+000436  point: type=toggle comment=out_data[2]:0->1 hier=tb_skid_buffer_regression.dut
+000435  point: type=toggle comment=out_data[2]:1->0 hier=tb_skid_buffer_regression.dut
+000447  point: type=toggle comment=out_data[30]:0->1 hier=tb_skid_buffer_regression.dut
+000446  point: type=toggle comment=out_data[30]:1->0 hier=tb_skid_buffer_regression.dut
+000432  point: type=toggle comment=out_data[31]:0->1 hier=tb_skid_buffer_regression.dut
+000432  point: type=toggle comment=out_data[31]:1->0 hier=tb_skid_buffer_regression.dut
+000436  point: type=toggle comment=out_data[3]:0->1 hier=tb_skid_buffer_regression.dut
+000435  point: type=toggle comment=out_data[3]:1->0 hier=tb_skid_buffer_regression.dut
+000437  point: type=toggle comment=out_data[4]:0->1 hier=tb_skid_buffer_regression.dut
+000437  point: type=toggle comment=out_data[4]:1->0 hier=tb_skid_buffer_regression.dut
+000426  point: type=toggle comment=out_data[5]:0->1 hier=tb_skid_buffer_regression.dut
+000425  point: type=toggle comment=out_data[5]:1->0 hier=tb_skid_buffer_regression.dut
+000427  point: type=toggle comment=out_data[6]:0->1 hier=tb_skid_buffer_regression.dut
+000424  point: type=toggle comment=out_data[6]:1->0 hier=tb_skid_buffer_regression.dut
+000434  point: type=toggle comment=out_data[7]:0->1 hier=tb_skid_buffer_regression.dut
+000432  point: type=toggle comment=out_data[7]:1->0 hier=tb_skid_buffer_regression.dut
+000434  point: type=toggle comment=out_data[8]:0->1 hier=tb_skid_buffer_regression.dut
+000431  point: type=toggle comment=out_data[8]:1->0 hier=tb_skid_buffer_regression.dut
+000422  point: type=toggle comment=out_data[9]:0->1 hier=tb_skid_buffer_regression.dut
+000421  point: type=toggle comment=out_data[9]:1->0 hier=tb_skid_buffer_regression.dut
        );
        
 000455     logic [DATA_WIDTH-1:0] output_reg;
+000455  point: type=toggle comment=output_reg[0]:0->1 hier=tb_skid_buffer_regression.dut
+000455  point: type=toggle comment=output_reg[0]:1->0 hier=tb_skid_buffer_regression.dut
+000426  point: type=toggle comment=output_reg[10]:0->1 hier=tb_skid_buffer_regression.dut
+000424  point: type=toggle comment=output_reg[10]:1->0 hier=tb_skid_buffer_regression.dut
+000410  point: type=toggle comment=output_reg[11]:0->1 hier=tb_skid_buffer_regression.dut
+000409  point: type=toggle comment=output_reg[11]:1->0 hier=tb_skid_buffer_regression.dut
+000412  point: type=toggle comment=output_reg[12]:0->1 hier=tb_skid_buffer_regression.dut
+000412  point: type=toggle comment=output_reg[12]:1->0 hier=tb_skid_buffer_regression.dut
+000431  point: type=toggle comment=output_reg[13]:0->1 hier=tb_skid_buffer_regression.dut
+000429  point: type=toggle comment=output_reg[13]:1->0 hier=tb_skid_buffer_regression.dut
+000432  point: type=toggle comment=output_reg[14]:0->1 hier=tb_skid_buffer_regression.dut
+000429  point: type=toggle comment=output_reg[14]:1->0 hier=tb_skid_buffer_regression.dut
+000455  point: type=toggle comment=output_reg[15]:0->1 hier=tb_skid_buffer_regression.dut
+000454  point: type=toggle comment=output_reg[15]:1->0 hier=tb_skid_buffer_regression.dut
+000425  point: type=toggle comment=output_reg[16]:0->1 hier=tb_skid_buffer_regression.dut
+000423  point: type=toggle comment=output_reg[16]:1->0 hier=tb_skid_buffer_regression.dut
+000430  point: type=toggle comment=output_reg[17]:0->1 hier=tb_skid_buffer_regression.dut
+000429  point: type=toggle comment=output_reg[17]:1->0 hier=tb_skid_buffer_regression.dut
+000422  point: type=toggle comment=output_reg[18]:0->1 hier=tb_skid_buffer_regression.dut
+000420  point: type=toggle comment=output_reg[18]:1->0 hier=tb_skid_buffer_regression.dut
+000416  point: type=toggle comment=output_reg[19]:0->1 hier=tb_skid_buffer_regression.dut
+000416  point: type=toggle comment=output_reg[19]:1->0 hier=tb_skid_buffer_regression.dut
+000422  point: type=toggle comment=output_reg[1]:0->1 hier=tb_skid_buffer_regression.dut
+000420  point: type=toggle comment=output_reg[1]:1->0 hier=tb_skid_buffer_regression.dut
+000442  point: type=toggle comment=output_reg[20]:0->1 hier=tb_skid_buffer_regression.dut
+000441  point: type=toggle comment=output_reg[20]:1->0 hier=tb_skid_buffer_regression.dut
+000424  point: type=toggle comment=output_reg[21]:0->1 hier=tb_skid_buffer_regression.dut
+000422  point: type=toggle comment=output_reg[21]:1->0 hier=tb_skid_buffer_regression.dut
+000454  point: type=toggle comment=output_reg[22]:0->1 hier=tb_skid_buffer_regression.dut
+000452  point: type=toggle comment=output_reg[22]:1->0 hier=tb_skid_buffer_regression.dut
+000433  point: type=toggle comment=output_reg[23]:0->1 hier=tb_skid_buffer_regression.dut
+000430  point: type=toggle comment=output_reg[23]:1->0 hier=tb_skid_buffer_regression.dut
+000437  point: type=toggle comment=output_reg[24]:0->1 hier=tb_skid_buffer_regression.dut
+000435  point: type=toggle comment=output_reg[24]:1->0 hier=tb_skid_buffer_regression.dut
+000437  point: type=toggle comment=output_reg[25]:0->1 hier=tb_skid_buffer_regression.dut
+000434  point: type=toggle comment=output_reg[25]:1->0 hier=tb_skid_buffer_regression.dut
+000417  point: type=toggle comment=output_reg[26]:0->1 hier=tb_skid_buffer_regression.dut
+000417  point: type=toggle comment=output_reg[26]:1->0 hier=tb_skid_buffer_regression.dut
+000425  point: type=toggle comment=output_reg[27]:0->1 hier=tb_skid_buffer_regression.dut
+000423  point: type=toggle comment=output_reg[27]:1->0 hier=tb_skid_buffer_regression.dut
+000424  point: type=toggle comment=output_reg[28]:0->1 hier=tb_skid_buffer_regression.dut
+000422  point: type=toggle comment=output_reg[28]:1->0 hier=tb_skid_buffer_regression.dut
+000417  point: type=toggle comment=output_reg[29]:0->1 hier=tb_skid_buffer_regression.dut
+000415  point: type=toggle comment=output_reg[29]:1->0 hier=tb_skid_buffer_regression.dut
+000436  point: type=toggle comment=output_reg[2]:0->1 hier=tb_skid_buffer_regression.dut
+000435  point: type=toggle comment=output_reg[2]:1->0 hier=tb_skid_buffer_regression.dut
+000447  point: type=toggle comment=output_reg[30]:0->1 hier=tb_skid_buffer_regression.dut
+000446  point: type=toggle comment=output_reg[30]:1->0 hier=tb_skid_buffer_regression.dut
+000432  point: type=toggle comment=output_reg[31]:0->1 hier=tb_skid_buffer_regression.dut
+000432  point: type=toggle comment=output_reg[31]:1->0 hier=tb_skid_buffer_regression.dut
+000436  point: type=toggle comment=output_reg[3]:0->1 hier=tb_skid_buffer_regression.dut
+000435  point: type=toggle comment=output_reg[3]:1->0 hier=tb_skid_buffer_regression.dut
+000437  point: type=toggle comment=output_reg[4]:0->1 hier=tb_skid_buffer_regression.dut
+000437  point: type=toggle comment=output_reg[4]:1->0 hier=tb_skid_buffer_regression.dut
+000426  point: type=toggle comment=output_reg[5]:0->1 hier=tb_skid_buffer_regression.dut
+000425  point: type=toggle comment=output_reg[5]:1->0 hier=tb_skid_buffer_regression.dut
+000427  point: type=toggle comment=output_reg[6]:0->1 hier=tb_skid_buffer_regression.dut
+000424  point: type=toggle comment=output_reg[6]:1->0 hier=tb_skid_buffer_regression.dut
+000434  point: type=toggle comment=output_reg[7]:0->1 hier=tb_skid_buffer_regression.dut
+000432  point: type=toggle comment=output_reg[7]:1->0 hier=tb_skid_buffer_regression.dut
+000434  point: type=toggle comment=output_reg[8]:0->1 hier=tb_skid_buffer_regression.dut
+000431  point: type=toggle comment=output_reg[8]:1->0 hier=tb_skid_buffer_regression.dut
+000422  point: type=toggle comment=output_reg[9]:0->1 hier=tb_skid_buffer_regression.dut
+000421  point: type=toggle comment=output_reg[9]:1->0 hier=tb_skid_buffer_regression.dut
 000171     logic [DATA_WIDTH-1:0] skid_reg;
+000161  point: type=toggle comment=skid_reg[0]:0->1 hier=tb_skid_buffer_regression.dut
+000160  point: type=toggle comment=skid_reg[0]:1->0 hier=tb_skid_buffer_regression.dut
+000158  point: type=toggle comment=skid_reg[10]:0->1 hier=tb_skid_buffer_regression.dut
+000156  point: type=toggle comment=skid_reg[10]:1->0 hier=tb_skid_buffer_regression.dut
+000157  point: type=toggle comment=skid_reg[11]:0->1 hier=tb_skid_buffer_regression.dut
+000155  point: type=toggle comment=skid_reg[11]:1->0 hier=tb_skid_buffer_regression.dut
+000159  point: type=toggle comment=skid_reg[12]:0->1 hier=tb_skid_buffer_regression.dut
+000158  point: type=toggle comment=skid_reg[12]:1->0 hier=tb_skid_buffer_regression.dut
+000160  point: type=toggle comment=skid_reg[13]:0->1 hier=tb_skid_buffer_regression.dut
+000157  point: type=toggle comment=skid_reg[13]:1->0 hier=tb_skid_buffer_regression.dut
+000146  point: type=toggle comment=skid_reg[14]:0->1 hier=tb_skid_buffer_regression.dut
+000144  point: type=toggle comment=skid_reg[14]:1->0 hier=tb_skid_buffer_regression.dut
+000160  point: type=toggle comment=skid_reg[15]:0->1 hier=tb_skid_buffer_regression.dut
+000159  point: type=toggle comment=skid_reg[15]:1->0 hier=tb_skid_buffer_regression.dut
+000159  point: type=toggle comment=skid_reg[16]:0->1 hier=tb_skid_buffer_regression.dut
+000157  point: type=toggle comment=skid_reg[16]:1->0 hier=tb_skid_buffer_regression.dut
+000166  point: type=toggle comment=skid_reg[17]:0->1 hier=tb_skid_buffer_regression.dut
+000165  point: type=toggle comment=skid_reg[17]:1->0 hier=tb_skid_buffer_regression.dut
+000164  point: type=toggle comment=skid_reg[18]:0->1 hier=tb_skid_buffer_regression.dut
+000162  point: type=toggle comment=skid_reg[18]:1->0 hier=tb_skid_buffer_regression.dut
+000153  point: type=toggle comment=skid_reg[19]:0->1 hier=tb_skid_buffer_regression.dut
+000153  point: type=toggle comment=skid_reg[19]:1->0 hier=tb_skid_buffer_regression.dut
+000152  point: type=toggle comment=skid_reg[1]:0->1 hier=tb_skid_buffer_regression.dut
+000150  point: type=toggle comment=skid_reg[1]:1->0 hier=tb_skid_buffer_regression.dut
+000151  point: type=toggle comment=skid_reg[20]:0->1 hier=tb_skid_buffer_regression.dut
+000149  point: type=toggle comment=skid_reg[20]:1->0 hier=tb_skid_buffer_regression.dut
+000156  point: type=toggle comment=skid_reg[21]:0->1 hier=tb_skid_buffer_regression.dut
+000155  point: type=toggle comment=skid_reg[21]:1->0 hier=tb_skid_buffer_regression.dut
+000171  point: type=toggle comment=skid_reg[22]:0->1 hier=tb_skid_buffer_regression.dut
+000169  point: type=toggle comment=skid_reg[22]:1->0 hier=tb_skid_buffer_regression.dut
+000163  point: type=toggle comment=skid_reg[23]:0->1 hier=tb_skid_buffer_regression.dut
+000160  point: type=toggle comment=skid_reg[23]:1->0 hier=tb_skid_buffer_regression.dut
+000166  point: type=toggle comment=skid_reg[24]:0->1 hier=tb_skid_buffer_regression.dut
+000164  point: type=toggle comment=skid_reg[24]:1->0 hier=tb_skid_buffer_regression.dut
+000171  point: type=toggle comment=skid_reg[25]:0->1 hier=tb_skid_buffer_regression.dut
+000168  point: type=toggle comment=skid_reg[25]:1->0 hier=tb_skid_buffer_regression.dut
+000164  point: type=toggle comment=skid_reg[26]:0->1 hier=tb_skid_buffer_regression.dut
+000164  point: type=toggle comment=skid_reg[26]:1->0 hier=tb_skid_buffer_regression.dut
+000157  point: type=toggle comment=skid_reg[27]:0->1 hier=tb_skid_buffer_regression.dut
+000156  point: type=toggle comment=skid_reg[27]:1->0 hier=tb_skid_buffer_regression.dut
+000154  point: type=toggle comment=skid_reg[28]:0->1 hier=tb_skid_buffer_regression.dut
+000152  point: type=toggle comment=skid_reg[28]:1->0 hier=tb_skid_buffer_regression.dut
+000155  point: type=toggle comment=skid_reg[29]:0->1 hier=tb_skid_buffer_regression.dut
+000154  point: type=toggle comment=skid_reg[29]:1->0 hier=tb_skid_buffer_regression.dut
+000161  point: type=toggle comment=skid_reg[2]:0->1 hier=tb_skid_buffer_regression.dut
+000159  point: type=toggle comment=skid_reg[2]:1->0 hier=tb_skid_buffer_regression.dut
+000155  point: type=toggle comment=skid_reg[30]:0->1 hier=tb_skid_buffer_regression.dut
+000155  point: type=toggle comment=skid_reg[30]:1->0 hier=tb_skid_buffer_regression.dut
+000148  point: type=toggle comment=skid_reg[31]:0->1 hier=tb_skid_buffer_regression.dut
+000147  point: type=toggle comment=skid_reg[31]:1->0 hier=tb_skid_buffer_regression.dut
+000171  point: type=toggle comment=skid_reg[3]:0->1 hier=tb_skid_buffer_regression.dut
+000169  point: type=toggle comment=skid_reg[3]:1->0 hier=tb_skid_buffer_regression.dut
+000153  point: type=toggle comment=skid_reg[4]:0->1 hier=tb_skid_buffer_regression.dut
+000152  point: type=toggle comment=skid_reg[4]:1->0 hier=tb_skid_buffer_regression.dut
+000159  point: type=toggle comment=skid_reg[5]:0->1 hier=tb_skid_buffer_regression.dut
+000157  point: type=toggle comment=skid_reg[5]:1->0 hier=tb_skid_buffer_regression.dut
+000170  point: type=toggle comment=skid_reg[6]:0->1 hier=tb_skid_buffer_regression.dut
+000167  point: type=toggle comment=skid_reg[6]:1->0 hier=tb_skid_buffer_regression.dut
+000156  point: type=toggle comment=skid_reg[7]:0->1 hier=tb_skid_buffer_regression.dut
+000154  point: type=toggle comment=skid_reg[7]:1->0 hier=tb_skid_buffer_regression.dut
+000157  point: type=toggle comment=skid_reg[8]:0->1 hier=tb_skid_buffer_regression.dut
+000155  point: type=toggle comment=skid_reg[8]:1->0 hier=tb_skid_buffer_regression.dut
+000154  point: type=toggle comment=skid_reg[9]:0->1 hier=tb_skid_buffer_regression.dut
+000153  point: type=toggle comment=skid_reg[9]:1->0 hier=tb_skid_buffer_regression.dut
        
 000835     logic push;
+000835  point: type=toggle comment=push:0->1 hier=tb_skid_buffer_regression.dut
+000835  point: type=toggle comment=push:1->0 hier=tb_skid_buffer_regression.dut
 000823     logic pop;
+000823  point: type=toggle comment=pop:0->1 hier=tb_skid_buffer_regression.dut
+000823  point: type=toggle comment=pop:1->0 hier=tb_skid_buffer_regression.dut
        
            typedef enum logic [1:0]{
                EMPTY = 2'b00,
                BUSY = 2'b01,
                FULL = 2'b10
            } state_t;
        
 000779     state_t current_state;
+000779  point: type=toggle comment=current_state[0]:0->1 hier=tb_skid_buffer_regression.dut
+000779  point: type=toggle comment=current_state[0]:1->0 hier=tb_skid_buffer_regression.dut
+000628  point: type=toggle comment=current_state[1]:0->1 hier=tb_skid_buffer_regression.dut
+000628  point: type=toggle comment=current_state[1]:1->0 hier=tb_skid_buffer_regression.dut
 000851     state_t next_state;
+000851  point: type=toggle comment=next_state[0]:0->1 hier=tb_skid_buffer_regression.dut
+000851  point: type=toggle comment=next_state[0]:1->0 hier=tb_skid_buffer_regression.dut
+000667  point: type=toggle comment=next_state[1]:0->1 hier=tb_skid_buffer_regression.dut
+000667  point: type=toggle comment=next_state[1]:1->0 hier=tb_skid_buffer_regression.dut
        
 016205     assign in_ready = rst_n && (current_state != FULL);
+008008  point: type=expr comment=((current_state != FULL)==0) => 0 hier=tb_skid_buffer_regression.dut
+000081  point: type=expr comment=(rst_n==0) => 0 hier=tb_skid_buffer_regression.dut
+016205  point: type=expr comment=(rst_n==1 && (current_state != FULL)==1) => 1 hier=tb_skid_buffer_regression.dut
 022520     assign out_valid = rst_n && (current_state != EMPTY);
+001774  point: type=expr comment=((current_state != EMPTY)==0) => 0 hier=tb_skid_buffer_regression.dut
+000081  point: type=expr comment=(rst_n==0) => 0 hier=tb_skid_buffer_regression.dut
+022520  point: type=expr comment=(rst_n==1 && (current_state != EMPTY)==1) => 1 hier=tb_skid_buffer_regression.dut
            assign out_data = output_reg;
 013412     assign push = in_ready && in_valid;
+008089  point: type=expr comment=(in_ready==0) => 0 hier=tb_skid_buffer_regression.dut
+013412  point: type=expr comment=(in_ready==1 && in_valid==1) => 1 hier=tb_skid_buffer_regression.dut
+003678  point: type=expr comment=(in_valid==0) => 0 hier=tb_skid_buffer_regression.dut
 013524     assign pop = out_ready && out_valid;
+009473  point: type=expr comment=(out_ready==0) => 0 hier=tb_skid_buffer_regression.dut
+013524  point: type=expr comment=(out_ready==1 && out_valid==1) => 1 hier=tb_skid_buffer_regression.dut
+001774  point: type=expr comment=(out_valid==0) => 0 hier=tb_skid_buffer_regression.dut
        
        
 003039     always_ff @(posedge clk or negedge rst_n) begin
+003039  point: type=line comment=block hier=tb_skid_buffer_regression.dut
        
 003027         if (!rst_n)
+003027  point: type=branch comment=else hier=tb_skid_buffer_regression.dut
+003027  point: type=line comment=else hier=tb_skid_buffer_regression.dut
+000012  point: type=expr comment=(rst_n==0) => 1 hier=tb_skid_buffer_regression.dut
+003027  point: type=expr comment=(rst_n==1) => 0 hier=tb_skid_buffer_regression.dut
+000012  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+000012  point: type=line comment=if hier=tb_skid_buffer_regression.dut
 000012             current_state <= EMPTY;
+000012  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+000012  point: type=line comment=if hier=tb_skid_buffer_regression.dut
                else
 003027             current_state <= next_state;
+003027  point: type=branch comment=else hier=tb_skid_buffer_regression.dut
+003027  point: type=line comment=else hier=tb_skid_buffer_regression.dut
        
            end
        
 024294     always_comb begin
+024294  point: type=line comment=block hier=tb_skid_buffer_regression.dut
        
 024294         next_state = current_state;
+024294  point: type=line comment=block hier=tb_skid_buffer_regression.dut
        
 024294         case (current_state)
+024294  point: type=line comment=block hier=tb_skid_buffer_regression.dut
        
 001774             EMPTY: begin
+001774  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+001774  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 001170                 if (push)
+000604  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+000604  point: type=line comment=if hier=tb_skid_buffer_regression.dut
+001170  point: type=branch comment=else hier=tb_skid_buffer_regression.dut
+001170  point: type=line comment=else hier=tb_skid_buffer_regression.dut
 000604                     next_state = BUSY;
+000604  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+000604  point: type=line comment=if hier=tb_skid_buffer_regression.dut
        
                    end
        
        
 014512             BUSY: begin
+014512  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+014512  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 014512                 case ({push, pop})
+014512  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+014512  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 000760                     2'b00: next_state = BUSY;
+000760  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000760  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 000944                     2'b01: next_state = EMPTY;
+000944  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000944  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 002740                     2'b10: next_state = FULL;
+002740  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+002740  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 010068                     2'b11: next_state = BUSY;
+010068  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+010068  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
%000000                     default: next_state = BUSY;
-000000  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
-000000  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
                        endcase
        
                    end
        
        
 008008             FULL: begin
+008008  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+008008  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 005496                 if (pop)
+002512  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+002512  point: type=line comment=if hier=tb_skid_buffer_regression.dut
+005496  point: type=branch comment=else hier=tb_skid_buffer_regression.dut
+005496  point: type=line comment=else hier=tb_skid_buffer_regression.dut
 002512                     next_state = BUSY;
+002512  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+002512  point: type=line comment=if hier=tb_skid_buffer_regression.dut
        
                    end
        
        
%000000             default: begin
-000000  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
-000000  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
%000000                 next_state = EMPTY;
-000000  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
-000000  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
                    end
        
                endcase
        
            end
        
 003039     always_ff @(posedge clk  or negedge rst_n) begin
+003039  point: type=line comment=block hier=tb_skid_buffer_regression.dut
        
 003027         if (!rst_n) begin
+003027  point: type=branch comment=else hier=tb_skid_buffer_regression.dut
+003027  point: type=line comment=else hier=tb_skid_buffer_regression.dut
+000012  point: type=expr comment=(rst_n==0) => 1 hier=tb_skid_buffer_regression.dut
+003027  point: type=expr comment=(rst_n==1) => 0 hier=tb_skid_buffer_regression.dut
+000012  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+000012  point: type=line comment=if hier=tb_skid_buffer_regression.dut
 000012              output_reg <= '0;
+000012  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+000012  point: type=line comment=if hier=tb_skid_buffer_regression.dut
 000012              skid_reg <= '0;
+000012  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+000012  point: type=line comment=if hier=tb_skid_buffer_regression.dut
                end
        
 003027         else begin
+003027  point: type=branch comment=else hier=tb_skid_buffer_regression.dut
+003027  point: type=line comment=else hier=tb_skid_buffer_regression.dut
        
 003027         case (current_state)
+003027  point: type=branch comment=else hier=tb_skid_buffer_regression.dut
+003027  point: type=line comment=else hier=tb_skid_buffer_regression.dut
+000151  point: type=fsm_arc comment=tb_skid_buffer_regression.dut.current_state::EMPTY->BUSY hier=tb_skid_buffer_regression.dut
+000628  point: type=fsm_arc comment=tb_skid_buffer_regression.dut.current_state::FULL->BUSY hier=tb_skid_buffer_regression.dut
+000779  point: type=fsm_state comment=tb_skid_buffer_regression.dut.current_state::BUSY hier=tb_skid_buffer_regression.dut
+000154  point: type=fsm_state comment=tb_skid_buffer_regression.dut.current_state::EMPTY hier=tb_skid_buffer_regression.dut
+000628  point: type=fsm_state comment=tb_skid_buffer_regression.dut.current_state::FULL hier=tb_skid_buffer_regression.dut
        // [FSM coverage]
 000151        // [fsm_arc tb_skid_buffer_regression.dut.current_state::EMPTY->BUSY]
 000628        // [fsm_arc tb_skid_buffer_regression.dut.current_state::FULL->BUSY]
 000779        // [fsm_state tb_skid_buffer_regression.dut.current_state::BUSY]
 000154        // [fsm_state tb_skid_buffer_regression.dut.current_state::EMPTY]
 000628        // [fsm_state tb_skid_buffer_regression.dut.current_state::FULL]
        
 000212                 EMPTY: begin
+000212  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000212  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 000151                     if (push)
+000151  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+000151  point: type=line comment=if hier=tb_skid_buffer_regression.dut
+000061  point: type=branch comment=else hier=tb_skid_buffer_regression.dut
+000061  point: type=line comment=else hier=tb_skid_buffer_regression.dut
 000151                         output_reg <= in_data;
+000151  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+000151  point: type=line comment=if hier=tb_skid_buffer_regression.dut
        
                        end
        
        
 001814                 BUSY: begin
+001814  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+001814  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 001814                     case ({push, pop})
+001814  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+001814  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 000628                         2'b10: begin
+000628  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000628  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 000628                             skid_reg <= in_data;
+000628  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000628  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
                                    `ifdef FAULT_DATA_HOLD
                                        output_reg <= in_data;
                                    `endif
        
                                end
        
        
 000940                         2'b11: begin
+000940  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000940  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 000940                             output_reg <= in_data;
+000940  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000940  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
                                end
        
        
 000246                         default: begin
+000246  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000246  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
                                    // Retain existing register values.
        
                                end
        
                            endcase
        
                        end
        
        
 001001                 FULL: begin
+001001  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+001001  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 000628                     if (pop)
+000628  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+000628  point: type=line comment=if hier=tb_skid_buffer_regression.dut
+000373  point: type=branch comment=else hier=tb_skid_buffer_regression.dut
+000373  point: type=line comment=else hier=tb_skid_buffer_regression.dut
 000628                         output_reg <= skid_reg;
+000628  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+000628  point: type=line comment=if hier=tb_skid_buffer_regression.dut
        
                        end
        
        
%000000                 default: begin
-000000  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
-000000  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
                            // Retain existing register values.
        
                        end
        
                    endcase
        
                   end
        
            end
        
        endmodule
        
        `default_nettype wire
        
