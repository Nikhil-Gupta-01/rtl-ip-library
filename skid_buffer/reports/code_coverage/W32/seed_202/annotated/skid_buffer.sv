//      // verilator_coverage annotation
        `timescale 1ns/1ps
        `default_nettype none
        
        module skid_buffer#(
             parameter integer DATA_WIDTH = 8
        )(
 001013     input  logic                  clk,
+001013  point: type=toggle comment=clk:0->1 hier=tb_skid_buffer_regression.dut
+001012  point: type=toggle comment=clk:1->0 hier=tb_skid_buffer_regression.dut
~000001     input  logic                  rst_n,
+000001  point: type=toggle comment=rst_n:0->1 hier=tb_skid_buffer_regression.dut
-000000  point: type=toggle comment=rst_n:1->0 hier=tb_skid_buffer_regression.dut
        
            // Input interface
 000123     input  logic                  in_valid,
+000123  point: type=toggle comment=in_valid:0->1 hier=tb_skid_buffer_regression.dut
+000123  point: type=toggle comment=in_valid:1->0 hier=tb_skid_buffer_regression.dut
 000218     output logic                  in_ready,
+000218  point: type=toggle comment=in_ready:0->1 hier=tb_skid_buffer_regression.dut
+000217  point: type=toggle comment=in_ready:1->0 hier=tb_skid_buffer_regression.dut
 000158     input  logic [DATA_WIDTH-1:0] in_data,
+000151  point: type=toggle comment=in_data[0]:0->1 hier=tb_skid_buffer_regression.dut
+000151  point: type=toggle comment=in_data[0]:1->0 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=in_data[10]:0->1 hier=tb_skid_buffer_regression.dut
+000144  point: type=toggle comment=in_data[10]:1->0 hier=tb_skid_buffer_regression.dut
+000146  point: type=toggle comment=in_data[11]:0->1 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=in_data[11]:1->0 hier=tb_skid_buffer_regression.dut
+000121  point: type=toggle comment=in_data[12]:0->1 hier=tb_skid_buffer_regression.dut
+000121  point: type=toggle comment=in_data[12]:1->0 hier=tb_skid_buffer_regression.dut
+000142  point: type=toggle comment=in_data[13]:0->1 hier=tb_skid_buffer_regression.dut
+000141  point: type=toggle comment=in_data[13]:1->0 hier=tb_skid_buffer_regression.dut
+000137  point: type=toggle comment=in_data[14]:0->1 hier=tb_skid_buffer_regression.dut
+000136  point: type=toggle comment=in_data[14]:1->0 hier=tb_skid_buffer_regression.dut
+000153  point: type=toggle comment=in_data[15]:0->1 hier=tb_skid_buffer_regression.dut
+000153  point: type=toggle comment=in_data[15]:1->0 hier=tb_skid_buffer_regression.dut
+000142  point: type=toggle comment=in_data[16]:0->1 hier=tb_skid_buffer_regression.dut
+000141  point: type=toggle comment=in_data[16]:1->0 hier=tb_skid_buffer_regression.dut
+000146  point: type=toggle comment=in_data[17]:0->1 hier=tb_skid_buffer_regression.dut
+000146  point: type=toggle comment=in_data[17]:1->0 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=in_data[18]:0->1 hier=tb_skid_buffer_regression.dut
+000142  point: type=toggle comment=in_data[18]:1->0 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=in_data[19]:0->1 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=in_data[19]:1->0 hier=tb_skid_buffer_regression.dut
+000138  point: type=toggle comment=in_data[1]:0->1 hier=tb_skid_buffer_regression.dut
+000137  point: type=toggle comment=in_data[1]:1->0 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=in_data[20]:0->1 hier=tb_skid_buffer_regression.dut
+000144  point: type=toggle comment=in_data[20]:1->0 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=in_data[21]:0->1 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=in_data[21]:1->0 hier=tb_skid_buffer_regression.dut
+000158  point: type=toggle comment=in_data[22]:0->1 hier=tb_skid_buffer_regression.dut
+000158  point: type=toggle comment=in_data[22]:1->0 hier=tb_skid_buffer_regression.dut
+000146  point: type=toggle comment=in_data[23]:0->1 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=in_data[23]:1->0 hier=tb_skid_buffer_regression.dut
+000146  point: type=toggle comment=in_data[24]:0->1 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=in_data[24]:1->0 hier=tb_skid_buffer_regression.dut
+000141  point: type=toggle comment=in_data[25]:0->1 hier=tb_skid_buffer_regression.dut
+000140  point: type=toggle comment=in_data[25]:1->0 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=in_data[26]:0->1 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=in_data[26]:1->0 hier=tb_skid_buffer_regression.dut
+000140  point: type=toggle comment=in_data[27]:0->1 hier=tb_skid_buffer_regression.dut
+000140  point: type=toggle comment=in_data[27]:1->0 hier=tb_skid_buffer_regression.dut
+000140  point: type=toggle comment=in_data[28]:0->1 hier=tb_skid_buffer_regression.dut
+000140  point: type=toggle comment=in_data[28]:1->0 hier=tb_skid_buffer_regression.dut
+000142  point: type=toggle comment=in_data[29]:0->1 hier=tb_skid_buffer_regression.dut
+000141  point: type=toggle comment=in_data[29]:1->0 hier=tb_skid_buffer_regression.dut
+000150  point: type=toggle comment=in_data[2]:0->1 hier=tb_skid_buffer_regression.dut
+000150  point: type=toggle comment=in_data[2]:1->0 hier=tb_skid_buffer_regression.dut
+000144  point: type=toggle comment=in_data[30]:0->1 hier=tb_skid_buffer_regression.dut
+000144  point: type=toggle comment=in_data[30]:1->0 hier=tb_skid_buffer_regression.dut
+000136  point: type=toggle comment=in_data[31]:0->1 hier=tb_skid_buffer_regression.dut
+000136  point: type=toggle comment=in_data[31]:1->0 hier=tb_skid_buffer_regression.dut
+000142  point: type=toggle comment=in_data[3]:0->1 hier=tb_skid_buffer_regression.dut
+000141  point: type=toggle comment=in_data[3]:1->0 hier=tb_skid_buffer_regression.dut
+000148  point: type=toggle comment=in_data[4]:0->1 hier=tb_skid_buffer_regression.dut
+000148  point: type=toggle comment=in_data[4]:1->0 hier=tb_skid_buffer_regression.dut
+000149  point: type=toggle comment=in_data[5]:0->1 hier=tb_skid_buffer_regression.dut
+000148  point: type=toggle comment=in_data[5]:1->0 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=in_data[6]:0->1 hier=tb_skid_buffer_regression.dut
+000133  point: type=toggle comment=in_data[6]:1->0 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=in_data[7]:0->1 hier=tb_skid_buffer_regression.dut
+000144  point: type=toggle comment=in_data[7]:1->0 hier=tb_skid_buffer_regression.dut
+000149  point: type=toggle comment=in_data[8]:0->1 hier=tb_skid_buffer_regression.dut
+000148  point: type=toggle comment=in_data[8]:1->0 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=in_data[9]:0->1 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=in_data[9]:1->0 hier=tb_skid_buffer_regression.dut
        
            // Output interface
 000054     output logic                  out_valid,
+000054  point: type=toggle comment=out_valid:0->1 hier=tb_skid_buffer_regression.dut
+000054  point: type=toggle comment=out_valid:1->0 hier=tb_skid_buffer_regression.dut
 000251     input  logic                  out_ready,
+000251  point: type=toggle comment=out_ready:0->1 hier=tb_skid_buffer_regression.dut
+000250  point: type=toggle comment=out_ready:1->0 hier=tb_skid_buffer_regression.dut
 000158     output logic [DATA_WIDTH-1:0] out_data
+000151  point: type=toggle comment=out_data[0]:0->1 hier=tb_skid_buffer_regression.dut
+000151  point: type=toggle comment=out_data[0]:1->0 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=out_data[10]:0->1 hier=tb_skid_buffer_regression.dut
+000144  point: type=toggle comment=out_data[10]:1->0 hier=tb_skid_buffer_regression.dut
+000146  point: type=toggle comment=out_data[11]:0->1 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=out_data[11]:1->0 hier=tb_skid_buffer_regression.dut
+000121  point: type=toggle comment=out_data[12]:0->1 hier=tb_skid_buffer_regression.dut
+000121  point: type=toggle comment=out_data[12]:1->0 hier=tb_skid_buffer_regression.dut
+000142  point: type=toggle comment=out_data[13]:0->1 hier=tb_skid_buffer_regression.dut
+000141  point: type=toggle comment=out_data[13]:1->0 hier=tb_skid_buffer_regression.dut
+000137  point: type=toggle comment=out_data[14]:0->1 hier=tb_skid_buffer_regression.dut
+000136  point: type=toggle comment=out_data[14]:1->0 hier=tb_skid_buffer_regression.dut
+000153  point: type=toggle comment=out_data[15]:0->1 hier=tb_skid_buffer_regression.dut
+000153  point: type=toggle comment=out_data[15]:1->0 hier=tb_skid_buffer_regression.dut
+000142  point: type=toggle comment=out_data[16]:0->1 hier=tb_skid_buffer_regression.dut
+000141  point: type=toggle comment=out_data[16]:1->0 hier=tb_skid_buffer_regression.dut
+000146  point: type=toggle comment=out_data[17]:0->1 hier=tb_skid_buffer_regression.dut
+000146  point: type=toggle comment=out_data[17]:1->0 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=out_data[18]:0->1 hier=tb_skid_buffer_regression.dut
+000142  point: type=toggle comment=out_data[18]:1->0 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=out_data[19]:0->1 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=out_data[19]:1->0 hier=tb_skid_buffer_regression.dut
+000138  point: type=toggle comment=out_data[1]:0->1 hier=tb_skid_buffer_regression.dut
+000137  point: type=toggle comment=out_data[1]:1->0 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=out_data[20]:0->1 hier=tb_skid_buffer_regression.dut
+000144  point: type=toggle comment=out_data[20]:1->0 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=out_data[21]:0->1 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=out_data[21]:1->0 hier=tb_skid_buffer_regression.dut
+000158  point: type=toggle comment=out_data[22]:0->1 hier=tb_skid_buffer_regression.dut
+000158  point: type=toggle comment=out_data[22]:1->0 hier=tb_skid_buffer_regression.dut
+000146  point: type=toggle comment=out_data[23]:0->1 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=out_data[23]:1->0 hier=tb_skid_buffer_regression.dut
+000146  point: type=toggle comment=out_data[24]:0->1 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=out_data[24]:1->0 hier=tb_skid_buffer_regression.dut
+000141  point: type=toggle comment=out_data[25]:0->1 hier=tb_skid_buffer_regression.dut
+000140  point: type=toggle comment=out_data[25]:1->0 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=out_data[26]:0->1 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=out_data[26]:1->0 hier=tb_skid_buffer_regression.dut
+000140  point: type=toggle comment=out_data[27]:0->1 hier=tb_skid_buffer_regression.dut
+000140  point: type=toggle comment=out_data[27]:1->0 hier=tb_skid_buffer_regression.dut
+000140  point: type=toggle comment=out_data[28]:0->1 hier=tb_skid_buffer_regression.dut
+000140  point: type=toggle comment=out_data[28]:1->0 hier=tb_skid_buffer_regression.dut
+000142  point: type=toggle comment=out_data[29]:0->1 hier=tb_skid_buffer_regression.dut
+000141  point: type=toggle comment=out_data[29]:1->0 hier=tb_skid_buffer_regression.dut
+000150  point: type=toggle comment=out_data[2]:0->1 hier=tb_skid_buffer_regression.dut
+000150  point: type=toggle comment=out_data[2]:1->0 hier=tb_skid_buffer_regression.dut
+000144  point: type=toggle comment=out_data[30]:0->1 hier=tb_skid_buffer_regression.dut
+000144  point: type=toggle comment=out_data[30]:1->0 hier=tb_skid_buffer_regression.dut
+000136  point: type=toggle comment=out_data[31]:0->1 hier=tb_skid_buffer_regression.dut
+000136  point: type=toggle comment=out_data[31]:1->0 hier=tb_skid_buffer_regression.dut
+000142  point: type=toggle comment=out_data[3]:0->1 hier=tb_skid_buffer_regression.dut
+000141  point: type=toggle comment=out_data[3]:1->0 hier=tb_skid_buffer_regression.dut
+000148  point: type=toggle comment=out_data[4]:0->1 hier=tb_skid_buffer_regression.dut
+000148  point: type=toggle comment=out_data[4]:1->0 hier=tb_skid_buffer_regression.dut
+000149  point: type=toggle comment=out_data[5]:0->1 hier=tb_skid_buffer_regression.dut
+000148  point: type=toggle comment=out_data[5]:1->0 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=out_data[6]:0->1 hier=tb_skid_buffer_regression.dut
+000133  point: type=toggle comment=out_data[6]:1->0 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=out_data[7]:0->1 hier=tb_skid_buffer_regression.dut
+000144  point: type=toggle comment=out_data[7]:1->0 hier=tb_skid_buffer_regression.dut
+000149  point: type=toggle comment=out_data[8]:0->1 hier=tb_skid_buffer_regression.dut
+000148  point: type=toggle comment=out_data[8]:1->0 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=out_data[9]:0->1 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=out_data[9]:1->0 hier=tb_skid_buffer_regression.dut
        );
        
 000158     logic [DATA_WIDTH-1:0] output_reg;
+000151  point: type=toggle comment=output_reg[0]:0->1 hier=tb_skid_buffer_regression.dut
+000151  point: type=toggle comment=output_reg[0]:1->0 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=output_reg[10]:0->1 hier=tb_skid_buffer_regression.dut
+000144  point: type=toggle comment=output_reg[10]:1->0 hier=tb_skid_buffer_regression.dut
+000146  point: type=toggle comment=output_reg[11]:0->1 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=output_reg[11]:1->0 hier=tb_skid_buffer_regression.dut
+000121  point: type=toggle comment=output_reg[12]:0->1 hier=tb_skid_buffer_regression.dut
+000121  point: type=toggle comment=output_reg[12]:1->0 hier=tb_skid_buffer_regression.dut
+000142  point: type=toggle comment=output_reg[13]:0->1 hier=tb_skid_buffer_regression.dut
+000141  point: type=toggle comment=output_reg[13]:1->0 hier=tb_skid_buffer_regression.dut
+000137  point: type=toggle comment=output_reg[14]:0->1 hier=tb_skid_buffer_regression.dut
+000136  point: type=toggle comment=output_reg[14]:1->0 hier=tb_skid_buffer_regression.dut
+000153  point: type=toggle comment=output_reg[15]:0->1 hier=tb_skid_buffer_regression.dut
+000153  point: type=toggle comment=output_reg[15]:1->0 hier=tb_skid_buffer_regression.dut
+000142  point: type=toggle comment=output_reg[16]:0->1 hier=tb_skid_buffer_regression.dut
+000141  point: type=toggle comment=output_reg[16]:1->0 hier=tb_skid_buffer_regression.dut
+000146  point: type=toggle comment=output_reg[17]:0->1 hier=tb_skid_buffer_regression.dut
+000146  point: type=toggle comment=output_reg[17]:1->0 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=output_reg[18]:0->1 hier=tb_skid_buffer_regression.dut
+000142  point: type=toggle comment=output_reg[18]:1->0 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=output_reg[19]:0->1 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=output_reg[19]:1->0 hier=tb_skid_buffer_regression.dut
+000138  point: type=toggle comment=output_reg[1]:0->1 hier=tb_skid_buffer_regression.dut
+000137  point: type=toggle comment=output_reg[1]:1->0 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=output_reg[20]:0->1 hier=tb_skid_buffer_regression.dut
+000144  point: type=toggle comment=output_reg[20]:1->0 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=output_reg[21]:0->1 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=output_reg[21]:1->0 hier=tb_skid_buffer_regression.dut
+000158  point: type=toggle comment=output_reg[22]:0->1 hier=tb_skid_buffer_regression.dut
+000158  point: type=toggle comment=output_reg[22]:1->0 hier=tb_skid_buffer_regression.dut
+000146  point: type=toggle comment=output_reg[23]:0->1 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=output_reg[23]:1->0 hier=tb_skid_buffer_regression.dut
+000146  point: type=toggle comment=output_reg[24]:0->1 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=output_reg[24]:1->0 hier=tb_skid_buffer_regression.dut
+000141  point: type=toggle comment=output_reg[25]:0->1 hier=tb_skid_buffer_regression.dut
+000140  point: type=toggle comment=output_reg[25]:1->0 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=output_reg[26]:0->1 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=output_reg[26]:1->0 hier=tb_skid_buffer_regression.dut
+000140  point: type=toggle comment=output_reg[27]:0->1 hier=tb_skid_buffer_regression.dut
+000140  point: type=toggle comment=output_reg[27]:1->0 hier=tb_skid_buffer_regression.dut
+000140  point: type=toggle comment=output_reg[28]:0->1 hier=tb_skid_buffer_regression.dut
+000140  point: type=toggle comment=output_reg[28]:1->0 hier=tb_skid_buffer_regression.dut
+000142  point: type=toggle comment=output_reg[29]:0->1 hier=tb_skid_buffer_regression.dut
+000141  point: type=toggle comment=output_reg[29]:1->0 hier=tb_skid_buffer_regression.dut
+000150  point: type=toggle comment=output_reg[2]:0->1 hier=tb_skid_buffer_regression.dut
+000150  point: type=toggle comment=output_reg[2]:1->0 hier=tb_skid_buffer_regression.dut
+000144  point: type=toggle comment=output_reg[30]:0->1 hier=tb_skid_buffer_regression.dut
+000144  point: type=toggle comment=output_reg[30]:1->0 hier=tb_skid_buffer_regression.dut
+000136  point: type=toggle comment=output_reg[31]:0->1 hier=tb_skid_buffer_regression.dut
+000136  point: type=toggle comment=output_reg[31]:1->0 hier=tb_skid_buffer_regression.dut
+000142  point: type=toggle comment=output_reg[3]:0->1 hier=tb_skid_buffer_regression.dut
+000141  point: type=toggle comment=output_reg[3]:1->0 hier=tb_skid_buffer_regression.dut
+000148  point: type=toggle comment=output_reg[4]:0->1 hier=tb_skid_buffer_regression.dut
+000148  point: type=toggle comment=output_reg[4]:1->0 hier=tb_skid_buffer_regression.dut
+000149  point: type=toggle comment=output_reg[5]:0->1 hier=tb_skid_buffer_regression.dut
+000148  point: type=toggle comment=output_reg[5]:1->0 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=output_reg[6]:0->1 hier=tb_skid_buffer_regression.dut
+000133  point: type=toggle comment=output_reg[6]:1->0 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=output_reg[7]:0->1 hier=tb_skid_buffer_regression.dut
+000144  point: type=toggle comment=output_reg[7]:1->0 hier=tb_skid_buffer_regression.dut
+000149  point: type=toggle comment=output_reg[8]:0->1 hier=tb_skid_buffer_regression.dut
+000148  point: type=toggle comment=output_reg[8]:1->0 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=output_reg[9]:0->1 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=output_reg[9]:1->0 hier=tb_skid_buffer_regression.dut
 000065     logic [DATA_WIDTH-1:0] skid_reg;
+000054  point: type=toggle comment=skid_reg[0]:0->1 hier=tb_skid_buffer_regression.dut
+000054  point: type=toggle comment=skid_reg[0]:1->0 hier=tb_skid_buffer_regression.dut
+000056  point: type=toggle comment=skid_reg[10]:0->1 hier=tb_skid_buffer_regression.dut
+000055  point: type=toggle comment=skid_reg[10]:1->0 hier=tb_skid_buffer_regression.dut
+000060  point: type=toggle comment=skid_reg[11]:0->1 hier=tb_skid_buffer_regression.dut
+000059  point: type=toggle comment=skid_reg[11]:1->0 hier=tb_skid_buffer_regression.dut
+000052  point: type=toggle comment=skid_reg[12]:0->1 hier=tb_skid_buffer_regression.dut
+000052  point: type=toggle comment=skid_reg[12]:1->0 hier=tb_skid_buffer_regression.dut
+000057  point: type=toggle comment=skid_reg[13]:0->1 hier=tb_skid_buffer_regression.dut
+000056  point: type=toggle comment=skid_reg[13]:1->0 hier=tb_skid_buffer_regression.dut
+000047  point: type=toggle comment=skid_reg[14]:0->1 hier=tb_skid_buffer_regression.dut
+000046  point: type=toggle comment=skid_reg[14]:1->0 hier=tb_skid_buffer_regression.dut
+000054  point: type=toggle comment=skid_reg[15]:0->1 hier=tb_skid_buffer_regression.dut
+000054  point: type=toggle comment=skid_reg[15]:1->0 hier=tb_skid_buffer_regression.dut
+000062  point: type=toggle comment=skid_reg[16]:0->1 hier=tb_skid_buffer_regression.dut
+000061  point: type=toggle comment=skid_reg[16]:1->0 hier=tb_skid_buffer_regression.dut
+000058  point: type=toggle comment=skid_reg[17]:0->1 hier=tb_skid_buffer_regression.dut
+000058  point: type=toggle comment=skid_reg[17]:1->0 hier=tb_skid_buffer_regression.dut
+000060  point: type=toggle comment=skid_reg[18]:0->1 hier=tb_skid_buffer_regression.dut
+000059  point: type=toggle comment=skid_reg[18]:1->0 hier=tb_skid_buffer_regression.dut
+000051  point: type=toggle comment=skid_reg[19]:0->1 hier=tb_skid_buffer_regression.dut
+000051  point: type=toggle comment=skid_reg[19]:1->0 hier=tb_skid_buffer_regression.dut
+000056  point: type=toggle comment=skid_reg[1]:0->1 hier=tb_skid_buffer_regression.dut
+000055  point: type=toggle comment=skid_reg[1]:1->0 hier=tb_skid_buffer_regression.dut
+000052  point: type=toggle comment=skid_reg[20]:0->1 hier=tb_skid_buffer_regression.dut
+000051  point: type=toggle comment=skid_reg[20]:1->0 hier=tb_skid_buffer_regression.dut
+000051  point: type=toggle comment=skid_reg[21]:0->1 hier=tb_skid_buffer_regression.dut
+000051  point: type=toggle comment=skid_reg[21]:1->0 hier=tb_skid_buffer_regression.dut
+000058  point: type=toggle comment=skid_reg[22]:0->1 hier=tb_skid_buffer_regression.dut
+000058  point: type=toggle comment=skid_reg[22]:1->0 hier=tb_skid_buffer_regression.dut
+000058  point: type=toggle comment=skid_reg[23]:0->1 hier=tb_skid_buffer_regression.dut
+000057  point: type=toggle comment=skid_reg[23]:1->0 hier=tb_skid_buffer_regression.dut
+000051  point: type=toggle comment=skid_reg[24]:0->1 hier=tb_skid_buffer_regression.dut
+000050  point: type=toggle comment=skid_reg[24]:1->0 hier=tb_skid_buffer_regression.dut
+000065  point: type=toggle comment=skid_reg[25]:0->1 hier=tb_skid_buffer_regression.dut
+000064  point: type=toggle comment=skid_reg[25]:1->0 hier=tb_skid_buffer_regression.dut
+000054  point: type=toggle comment=skid_reg[26]:0->1 hier=tb_skid_buffer_regression.dut
+000054  point: type=toggle comment=skid_reg[26]:1->0 hier=tb_skid_buffer_regression.dut
+000050  point: type=toggle comment=skid_reg[27]:0->1 hier=tb_skid_buffer_regression.dut
+000050  point: type=toggle comment=skid_reg[27]:1->0 hier=tb_skid_buffer_regression.dut
+000054  point: type=toggle comment=skid_reg[28]:0->1 hier=tb_skid_buffer_regression.dut
+000054  point: type=toggle comment=skid_reg[28]:1->0 hier=tb_skid_buffer_regression.dut
+000055  point: type=toggle comment=skid_reg[29]:0->1 hier=tb_skid_buffer_regression.dut
+000054  point: type=toggle comment=skid_reg[29]:1->0 hier=tb_skid_buffer_regression.dut
+000058  point: type=toggle comment=skid_reg[2]:0->1 hier=tb_skid_buffer_regression.dut
+000058  point: type=toggle comment=skid_reg[2]:1->0 hier=tb_skid_buffer_regression.dut
+000050  point: type=toggle comment=skid_reg[30]:0->1 hier=tb_skid_buffer_regression.dut
+000050  point: type=toggle comment=skid_reg[30]:1->0 hier=tb_skid_buffer_regression.dut
+000043  point: type=toggle comment=skid_reg[31]:0->1 hier=tb_skid_buffer_regression.dut
+000043  point: type=toggle comment=skid_reg[31]:1->0 hier=tb_skid_buffer_regression.dut
+000059  point: type=toggle comment=skid_reg[3]:0->1 hier=tb_skid_buffer_regression.dut
+000058  point: type=toggle comment=skid_reg[3]:1->0 hier=tb_skid_buffer_regression.dut
+000053  point: type=toggle comment=skid_reg[4]:0->1 hier=tb_skid_buffer_regression.dut
+000053  point: type=toggle comment=skid_reg[4]:1->0 hier=tb_skid_buffer_regression.dut
+000060  point: type=toggle comment=skid_reg[5]:0->1 hier=tb_skid_buffer_regression.dut
+000059  point: type=toggle comment=skid_reg[5]:1->0 hier=tb_skid_buffer_regression.dut
+000061  point: type=toggle comment=skid_reg[6]:0->1 hier=tb_skid_buffer_regression.dut
+000060  point: type=toggle comment=skid_reg[6]:1->0 hier=tb_skid_buffer_regression.dut
+000057  point: type=toggle comment=skid_reg[7]:0->1 hier=tb_skid_buffer_regression.dut
+000056  point: type=toggle comment=skid_reg[7]:1->0 hier=tb_skid_buffer_regression.dut
+000054  point: type=toggle comment=skid_reg[8]:0->1 hier=tb_skid_buffer_regression.dut
+000053  point: type=toggle comment=skid_reg[8]:1->0 hier=tb_skid_buffer_regression.dut
+000056  point: type=toggle comment=skid_reg[9]:0->1 hier=tb_skid_buffer_regression.dut
+000056  point: type=toggle comment=skid_reg[9]:1->0 hier=tb_skid_buffer_regression.dut
        
 000291     logic push;
+000291  point: type=toggle comment=push:0->1 hier=tb_skid_buffer_regression.dut
+000291  point: type=toggle comment=push:1->0 hier=tb_skid_buffer_regression.dut
 000282     logic pop;
+000282  point: type=toggle comment=pop:0->1 hier=tb_skid_buffer_regression.dut
+000282  point: type=toggle comment=pop:1->0 hier=tb_skid_buffer_regression.dut
        
            typedef enum logic [1:0]{
                EMPTY = 2'b00,
                BUSY = 2'b01,
                FULL = 2'b10
            } state_t;
        
 000271     state_t current_state;
+000271  point: type=toggle comment=current_state[0]:0->1 hier=tb_skid_buffer_regression.dut
+000271  point: type=toggle comment=current_state[0]:1->0 hier=tb_skid_buffer_regression.dut
+000217  point: type=toggle comment=current_state[1]:0->1 hier=tb_skid_buffer_regression.dut
+000217  point: type=toggle comment=current_state[1]:1->0 hier=tb_skid_buffer_regression.dut
 000298     state_t next_state;
+000298  point: type=toggle comment=next_state[0]:0->1 hier=tb_skid_buffer_regression.dut
+000298  point: type=toggle comment=next_state[0]:1->0 hier=tb_skid_buffer_regression.dut
+000231  point: type=toggle comment=next_state[1]:0->1 hier=tb_skid_buffer_regression.dut
+000231  point: type=toggle comment=next_state[1]:1->0 hier=tb_skid_buffer_regression.dut
        
 005407     assign in_ready = rst_n && (current_state != FULL);
+002664  point: type=expr comment=((current_state != FULL)==0) => 0 hier=tb_skid_buffer_regression.dut
+000027  point: type=expr comment=(rst_n==0) => 0 hier=tb_skid_buffer_regression.dut
+005407  point: type=expr comment=(rst_n==1 && (current_state != FULL)==1) => 1 hier=tb_skid_buffer_regression.dut
 007480     assign out_valid = rst_n && (current_state != EMPTY);
+000618  point: type=expr comment=((current_state != EMPTY)==0) => 0 hier=tb_skid_buffer_regression.dut
+000027  point: type=expr comment=(rst_n==0) => 0 hier=tb_skid_buffer_regression.dut
+007480  point: type=expr comment=(rst_n==1 && (current_state != EMPTY)==1) => 1 hier=tb_skid_buffer_regression.dut
            assign out_data = output_reg;
 004424     assign push = in_ready && in_valid;
+002691  point: type=expr comment=(in_ready==0) => 0 hier=tb_skid_buffer_regression.dut
+004424  point: type=expr comment=(in_ready==1 && in_valid==1) => 1 hier=tb_skid_buffer_regression.dut
+001330  point: type=expr comment=(in_valid==0) => 0 hier=tb_skid_buffer_regression.dut
 004472     assign pop = out_ready && out_valid;
+003187  point: type=expr comment=(out_ready==0) => 0 hier=tb_skid_buffer_regression.dut
+004472  point: type=expr comment=(out_ready==1 && out_valid==1) => 1 hier=tb_skid_buffer_regression.dut
+000618  point: type=expr comment=(out_valid==0) => 0 hier=tb_skid_buffer_regression.dut
        
        
 001013     always_ff @(posedge clk or negedge rst_n) begin
+001013  point: type=line comment=block hier=tb_skid_buffer_regression.dut
        
 001009         if (!rst_n)
+001009  point: type=branch comment=else hier=tb_skid_buffer_regression.dut
+001009  point: type=line comment=else hier=tb_skid_buffer_regression.dut
+000004  point: type=expr comment=(rst_n==0) => 1 hier=tb_skid_buffer_regression.dut
+001009  point: type=expr comment=(rst_n==1) => 0 hier=tb_skid_buffer_regression.dut
+000004  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+000004  point: type=line comment=if hier=tb_skid_buffer_regression.dut
 000004             current_state <= EMPTY;
+000004  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+000004  point: type=line comment=if hier=tb_skid_buffer_regression.dut
                else
 001009             current_state <= next_state;
+001009  point: type=branch comment=else hier=tb_skid_buffer_regression.dut
+001009  point: type=line comment=else hier=tb_skid_buffer_regression.dut
        
            end
        
 008098     always_comb begin
+008098  point: type=line comment=block hier=tb_skid_buffer_regression.dut
        
 008098         next_state = current_state;
+008098  point: type=line comment=block hier=tb_skid_buffer_regression.dut
        
 008098         case (current_state)
+008098  point: type=line comment=block hier=tb_skid_buffer_regression.dut
        
 000618             EMPTY: begin
+000618  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000618  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 000402                 if (push)
+000216  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+000216  point: type=line comment=if hier=tb_skid_buffer_regression.dut
+000402  point: type=branch comment=else hier=tb_skid_buffer_regression.dut
+000402  point: type=line comment=else hier=tb_skid_buffer_regression.dut
 000216                     next_state = BUSY;
+000216  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+000216  point: type=line comment=if hier=tb_skid_buffer_regression.dut
        
                    end
        
        
 004816             BUSY: begin
+004816  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+004816  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 004816                 case ({push, pop})
+004816  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+004816  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 000264                     2'b00: next_state = BUSY;
+000264  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000264  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 000344                     2'b01: next_state = EMPTY;
+000344  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000344  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 000948                     2'b10: next_state = FULL;
+000948  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000948  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 003260                     2'b11: next_state = BUSY;
+003260  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+003260  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
%000000                     default: next_state = BUSY;
-000000  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
-000000  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
                        endcase
        
                    end
        
        
 002664             FULL: begin
+002664  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+002664  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 001796                 if (pop)
+000868  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+000868  point: type=line comment=if hier=tb_skid_buffer_regression.dut
+001796  point: type=branch comment=else hier=tb_skid_buffer_regression.dut
+001796  point: type=line comment=else hier=tb_skid_buffer_regression.dut
 000868                     next_state = BUSY;
+000868  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+000868  point: type=line comment=if hier=tb_skid_buffer_regression.dut
        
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
        
 001013     always_ff @(posedge clk  or negedge rst_n) begin
+001013  point: type=line comment=block hier=tb_skid_buffer_regression.dut
        
 001009         if (!rst_n) begin
+001009  point: type=branch comment=else hier=tb_skid_buffer_regression.dut
+001009  point: type=line comment=else hier=tb_skid_buffer_regression.dut
+000004  point: type=expr comment=(rst_n==0) => 1 hier=tb_skid_buffer_regression.dut
+001009  point: type=expr comment=(rst_n==1) => 0 hier=tb_skid_buffer_regression.dut
+000004  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+000004  point: type=line comment=if hier=tb_skid_buffer_regression.dut
 000004              output_reg <= '0;
+000004  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+000004  point: type=line comment=if hier=tb_skid_buffer_regression.dut
 000004              skid_reg <= '0;
+000004  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+000004  point: type=line comment=if hier=tb_skid_buffer_regression.dut
                end
        
 001009         else begin
+001009  point: type=branch comment=else hier=tb_skid_buffer_regression.dut
+001009  point: type=line comment=else hier=tb_skid_buffer_regression.dut
        
 001009         case (current_state)
+001009  point: type=branch comment=else hier=tb_skid_buffer_regression.dut
+001009  point: type=line comment=else hier=tb_skid_buffer_regression.dut
+000054  point: type=fsm_arc comment=tb_skid_buffer_regression.dut.current_state::EMPTY->BUSY hier=tb_skid_buffer_regression.dut
+000217  point: type=fsm_arc comment=tb_skid_buffer_regression.dut.current_state::FULL->BUSY hier=tb_skid_buffer_regression.dut
+000271  point: type=fsm_state comment=tb_skid_buffer_regression.dut.current_state::BUSY hier=tb_skid_buffer_regression.dut
+000055  point: type=fsm_state comment=tb_skid_buffer_regression.dut.current_state::EMPTY hier=tb_skid_buffer_regression.dut
+000217  point: type=fsm_state comment=tb_skid_buffer_regression.dut.current_state::FULL hier=tb_skid_buffer_regression.dut
        // [FSM coverage]
 000054        // [fsm_arc tb_skid_buffer_regression.dut.current_state::EMPTY->BUSY]
 000217        // [fsm_arc tb_skid_buffer_regression.dut.current_state::FULL->BUSY]
 000271        // [fsm_state tb_skid_buffer_regression.dut.current_state::BUSY]
 000055        // [fsm_state tb_skid_buffer_regression.dut.current_state::EMPTY]
 000217        // [fsm_state tb_skid_buffer_regression.dut.current_state::FULL]
        
 000074                 EMPTY: begin
+000074  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000074  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 000054                     if (push)
+000054  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+000054  point: type=line comment=if hier=tb_skid_buffer_regression.dut
+000020  point: type=branch comment=else hier=tb_skid_buffer_regression.dut
+000020  point: type=line comment=else hier=tb_skid_buffer_regression.dut
 000054                         output_reg <= in_data;
+000054  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+000054  point: type=line comment=if hier=tb_skid_buffer_regression.dut
        
                        end
        
        
 000602                 BUSY: begin
+000602  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000602  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 000602                     case ({push, pop})
+000602  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000602  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 000217                         2'b10: begin
+000217  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000217  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 000217                             skid_reg <= in_data;
+000217  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000217  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
                                    `ifdef FAULT_DATA_HOLD
                                        output_reg <= in_data;
                                    `endif
        
                                end
        
        
 000298                         2'b11: begin
+000298  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000298  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 000298                             output_reg <= in_data;
+000298  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000298  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
                                end
        
        
 000087                         default: begin
+000087  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000087  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
                                    // Retain existing register values.
        
                                end
        
                            endcase
        
                        end
        
        
 000333                 FULL: begin
+000333  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000333  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 000217                     if (pop)
+000217  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+000217  point: type=line comment=if hier=tb_skid_buffer_regression.dut
+000116  point: type=branch comment=else hier=tb_skid_buffer_regression.dut
+000116  point: type=line comment=else hier=tb_skid_buffer_regression.dut
 000217                         output_reg <= skid_reg;
+000217  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+000217  point: type=line comment=if hier=tb_skid_buffer_regression.dut
        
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
        
