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
 000114     input  logic                  in_valid,
+000114  point: type=toggle comment=in_valid:0->1 hier=tb_skid_buffer_regression.dut
+000114  point: type=toggle comment=in_valid:1->0 hier=tb_skid_buffer_regression.dut
 000211     output logic                  in_ready,
+000211  point: type=toggle comment=in_ready:0->1 hier=tb_skid_buffer_regression.dut
+000210  point: type=toggle comment=in_ready:1->0 hier=tb_skid_buffer_regression.dut
 000158     input  logic [DATA_WIDTH-1:0] in_data,
+000141  point: type=toggle comment=in_data[0]:0->1 hier=tb_skid_buffer_regression.dut
+000140  point: type=toggle comment=in_data[0]:1->0 hier=tb_skid_buffer_regression.dut
+000133  point: type=toggle comment=in_data[10]:0->1 hier=tb_skid_buffer_regression.dut
+000132  point: type=toggle comment=in_data[10]:1->0 hier=tb_skid_buffer_regression.dut
+000141  point: type=toggle comment=in_data[11]:0->1 hier=tb_skid_buffer_regression.dut
+000141  point: type=toggle comment=in_data[11]:1->0 hier=tb_skid_buffer_regression.dut
+000135  point: type=toggle comment=in_data[12]:0->1 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=in_data[12]:1->0 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=in_data[13]:0->1 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=in_data[13]:1->0 hier=tb_skid_buffer_regression.dut
+000137  point: type=toggle comment=in_data[14]:0->1 hier=tb_skid_buffer_regression.dut
+000137  point: type=toggle comment=in_data[14]:1->0 hier=tb_skid_buffer_regression.dut
+000149  point: type=toggle comment=in_data[15]:0->1 hier=tb_skid_buffer_regression.dut
+000148  point: type=toggle comment=in_data[15]:1->0 hier=tb_skid_buffer_regression.dut
+000136  point: type=toggle comment=in_data[16]:0->1 hier=tb_skid_buffer_regression.dut
+000136  point: type=toggle comment=in_data[16]:1->0 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=in_data[17]:0->1 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=in_data[17]:1->0 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=in_data[18]:0->1 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=in_data[18]:1->0 hier=tb_skid_buffer_regression.dut
+000137  point: type=toggle comment=in_data[19]:0->1 hier=tb_skid_buffer_regression.dut
+000136  point: type=toggle comment=in_data[19]:1->0 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=in_data[1]:0->1 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=in_data[1]:1->0 hier=tb_skid_buffer_regression.dut
+000139  point: type=toggle comment=in_data[20]:0->1 hier=tb_skid_buffer_regression.dut
+000138  point: type=toggle comment=in_data[20]:1->0 hier=tb_skid_buffer_regression.dut
+000130  point: type=toggle comment=in_data[21]:0->1 hier=tb_skid_buffer_regression.dut
+000130  point: type=toggle comment=in_data[21]:1->0 hier=tb_skid_buffer_regression.dut
+000138  point: type=toggle comment=in_data[22]:0->1 hier=tb_skid_buffer_regression.dut
+000138  point: type=toggle comment=in_data[22]:1->0 hier=tb_skid_buffer_regression.dut
+000137  point: type=toggle comment=in_data[23]:0->1 hier=tb_skid_buffer_regression.dut
+000136  point: type=toggle comment=in_data[23]:1->0 hier=tb_skid_buffer_regression.dut
+000144  point: type=toggle comment=in_data[24]:0->1 hier=tb_skid_buffer_regression.dut
+000144  point: type=toggle comment=in_data[24]:1->0 hier=tb_skid_buffer_regression.dut
+000147  point: type=toggle comment=in_data[25]:0->1 hier=tb_skid_buffer_regression.dut
+000147  point: type=toggle comment=in_data[25]:1->0 hier=tb_skid_buffer_regression.dut
+000149  point: type=toggle comment=in_data[26]:0->1 hier=tb_skid_buffer_regression.dut
+000148  point: type=toggle comment=in_data[26]:1->0 hier=tb_skid_buffer_regression.dut
+000146  point: type=toggle comment=in_data[27]:0->1 hier=tb_skid_buffer_regression.dut
+000146  point: type=toggle comment=in_data[27]:1->0 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=in_data[28]:0->1 hier=tb_skid_buffer_regression.dut
+000144  point: type=toggle comment=in_data[28]:1->0 hier=tb_skid_buffer_regression.dut
+000131  point: type=toggle comment=in_data[29]:0->1 hier=tb_skid_buffer_regression.dut
+000130  point: type=toggle comment=in_data[29]:1->0 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=in_data[2]:0->1 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=in_data[2]:1->0 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=in_data[30]:0->1 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=in_data[30]:1->0 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=in_data[31]:0->1 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=in_data[31]:1->0 hier=tb_skid_buffer_regression.dut
+000130  point: type=toggle comment=in_data[32]:0->1 hier=tb_skid_buffer_regression.dut
+000129  point: type=toggle comment=in_data[32]:1->0 hier=tb_skid_buffer_regression.dut
+000138  point: type=toggle comment=in_data[33]:0->1 hier=tb_skid_buffer_regression.dut
+000138  point: type=toggle comment=in_data[33]:1->0 hier=tb_skid_buffer_regression.dut
+000154  point: type=toggle comment=in_data[34]:0->1 hier=tb_skid_buffer_regression.dut
+000153  point: type=toggle comment=in_data[34]:1->0 hier=tb_skid_buffer_regression.dut
+000133  point: type=toggle comment=in_data[35]:0->1 hier=tb_skid_buffer_regression.dut
+000132  point: type=toggle comment=in_data[35]:1->0 hier=tb_skid_buffer_regression.dut
+000151  point: type=toggle comment=in_data[36]:0->1 hier=tb_skid_buffer_regression.dut
+000150  point: type=toggle comment=in_data[36]:1->0 hier=tb_skid_buffer_regression.dut
+000141  point: type=toggle comment=in_data[37]:0->1 hier=tb_skid_buffer_regression.dut
+000141  point: type=toggle comment=in_data[37]:1->0 hier=tb_skid_buffer_regression.dut
+000146  point: type=toggle comment=in_data[38]:0->1 hier=tb_skid_buffer_regression.dut
+000146  point: type=toggle comment=in_data[38]:1->0 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=in_data[39]:0->1 hier=tb_skid_buffer_regression.dut
+000144  point: type=toggle comment=in_data[39]:1->0 hier=tb_skid_buffer_regression.dut
+000142  point: type=toggle comment=in_data[3]:0->1 hier=tb_skid_buffer_regression.dut
+000142  point: type=toggle comment=in_data[3]:1->0 hier=tb_skid_buffer_regression.dut
+000153  point: type=toggle comment=in_data[40]:0->1 hier=tb_skid_buffer_regression.dut
+000152  point: type=toggle comment=in_data[40]:1->0 hier=tb_skid_buffer_regression.dut
+000149  point: type=toggle comment=in_data[41]:0->1 hier=tb_skid_buffer_regression.dut
+000148  point: type=toggle comment=in_data[41]:1->0 hier=tb_skid_buffer_regression.dut
+000149  point: type=toggle comment=in_data[42]:0->1 hier=tb_skid_buffer_regression.dut
+000149  point: type=toggle comment=in_data[42]:1->0 hier=tb_skid_buffer_regression.dut
+000128  point: type=toggle comment=in_data[43]:0->1 hier=tb_skid_buffer_regression.dut
+000128  point: type=toggle comment=in_data[43]:1->0 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=in_data[44]:0->1 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=in_data[44]:1->0 hier=tb_skid_buffer_regression.dut
+000141  point: type=toggle comment=in_data[45]:0->1 hier=tb_skid_buffer_regression.dut
+000140  point: type=toggle comment=in_data[45]:1->0 hier=tb_skid_buffer_regression.dut
+000140  point: type=toggle comment=in_data[46]:0->1 hier=tb_skid_buffer_regression.dut
+000140  point: type=toggle comment=in_data[46]:1->0 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=in_data[47]:0->1 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=in_data[47]:1->0 hier=tb_skid_buffer_regression.dut
+000152  point: type=toggle comment=in_data[48]:0->1 hier=tb_skid_buffer_regression.dut
+000152  point: type=toggle comment=in_data[48]:1->0 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=in_data[49]:0->1 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=in_data[49]:1->0 hier=tb_skid_buffer_regression.dut
+000140  point: type=toggle comment=in_data[4]:0->1 hier=tb_skid_buffer_regression.dut
+000140  point: type=toggle comment=in_data[4]:1->0 hier=tb_skid_buffer_regression.dut
+000135  point: type=toggle comment=in_data[50]:0->1 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=in_data[50]:1->0 hier=tb_skid_buffer_regression.dut
+000142  point: type=toggle comment=in_data[51]:0->1 hier=tb_skid_buffer_regression.dut
+000141  point: type=toggle comment=in_data[51]:1->0 hier=tb_skid_buffer_regression.dut
+000132  point: type=toggle comment=in_data[52]:0->1 hier=tb_skid_buffer_regression.dut
+000132  point: type=toggle comment=in_data[52]:1->0 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=in_data[53]:0->1 hier=tb_skid_buffer_regression.dut
+000144  point: type=toggle comment=in_data[53]:1->0 hier=tb_skid_buffer_regression.dut
+000142  point: type=toggle comment=in_data[54]:0->1 hier=tb_skid_buffer_regression.dut
+000141  point: type=toggle comment=in_data[54]:1->0 hier=tb_skid_buffer_regression.dut
+000142  point: type=toggle comment=in_data[55]:0->1 hier=tb_skid_buffer_regression.dut
+000142  point: type=toggle comment=in_data[55]:1->0 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=in_data[56]:0->1 hier=tb_skid_buffer_regression.dut
+000142  point: type=toggle comment=in_data[56]:1->0 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=in_data[57]:0->1 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=in_data[57]:1->0 hier=tb_skid_buffer_regression.dut
+000135  point: type=toggle comment=in_data[58]:0->1 hier=tb_skid_buffer_regression.dut
+000135  point: type=toggle comment=in_data[58]:1->0 hier=tb_skid_buffer_regression.dut
+000153  point: type=toggle comment=in_data[59]:0->1 hier=tb_skid_buffer_regression.dut
+000152  point: type=toggle comment=in_data[59]:1->0 hier=tb_skid_buffer_regression.dut
+000131  point: type=toggle comment=in_data[5]:0->1 hier=tb_skid_buffer_regression.dut
+000131  point: type=toggle comment=in_data[5]:1->0 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=in_data[60]:0->1 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=in_data[60]:1->0 hier=tb_skid_buffer_regression.dut
+000133  point: type=toggle comment=in_data[61]:0->1 hier=tb_skid_buffer_regression.dut
+000132  point: type=toggle comment=in_data[61]:1->0 hier=tb_skid_buffer_regression.dut
+000136  point: type=toggle comment=in_data[62]:0->1 hier=tb_skid_buffer_regression.dut
+000135  point: type=toggle comment=in_data[62]:1->0 hier=tb_skid_buffer_regression.dut
+000158  point: type=toggle comment=in_data[63]:0->1 hier=tb_skid_buffer_regression.dut
+000157  point: type=toggle comment=in_data[63]:1->0 hier=tb_skid_buffer_regression.dut
+000144  point: type=toggle comment=in_data[6]:0->1 hier=tb_skid_buffer_regression.dut
+000144  point: type=toggle comment=in_data[6]:1->0 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=in_data[7]:0->1 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=in_data[7]:1->0 hier=tb_skid_buffer_regression.dut
+000139  point: type=toggle comment=in_data[8]:0->1 hier=tb_skid_buffer_regression.dut
+000138  point: type=toggle comment=in_data[8]:1->0 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=in_data[9]:0->1 hier=tb_skid_buffer_regression.dut
+000133  point: type=toggle comment=in_data[9]:1->0 hier=tb_skid_buffer_regression.dut
        
            // Output interface
 000051     output logic                  out_valid,
+000051  point: type=toggle comment=out_valid:0->1 hier=tb_skid_buffer_regression.dut
+000051  point: type=toggle comment=out_valid:1->0 hier=tb_skid_buffer_regression.dut
 000242     input  logic                  out_ready,
+000242  point: type=toggle comment=out_ready:0->1 hier=tb_skid_buffer_regression.dut
+000241  point: type=toggle comment=out_ready:1->0 hier=tb_skid_buffer_regression.dut
 000158     output logic [DATA_WIDTH-1:0] out_data
+000141  point: type=toggle comment=out_data[0]:0->1 hier=tb_skid_buffer_regression.dut
+000140  point: type=toggle comment=out_data[0]:1->0 hier=tb_skid_buffer_regression.dut
+000133  point: type=toggle comment=out_data[10]:0->1 hier=tb_skid_buffer_regression.dut
+000132  point: type=toggle comment=out_data[10]:1->0 hier=tb_skid_buffer_regression.dut
+000141  point: type=toggle comment=out_data[11]:0->1 hier=tb_skid_buffer_regression.dut
+000141  point: type=toggle comment=out_data[11]:1->0 hier=tb_skid_buffer_regression.dut
+000135  point: type=toggle comment=out_data[12]:0->1 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=out_data[12]:1->0 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=out_data[13]:0->1 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=out_data[13]:1->0 hier=tb_skid_buffer_regression.dut
+000137  point: type=toggle comment=out_data[14]:0->1 hier=tb_skid_buffer_regression.dut
+000137  point: type=toggle comment=out_data[14]:1->0 hier=tb_skid_buffer_regression.dut
+000149  point: type=toggle comment=out_data[15]:0->1 hier=tb_skid_buffer_regression.dut
+000148  point: type=toggle comment=out_data[15]:1->0 hier=tb_skid_buffer_regression.dut
+000136  point: type=toggle comment=out_data[16]:0->1 hier=tb_skid_buffer_regression.dut
+000136  point: type=toggle comment=out_data[16]:1->0 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=out_data[17]:0->1 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=out_data[17]:1->0 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=out_data[18]:0->1 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=out_data[18]:1->0 hier=tb_skid_buffer_regression.dut
+000137  point: type=toggle comment=out_data[19]:0->1 hier=tb_skid_buffer_regression.dut
+000136  point: type=toggle comment=out_data[19]:1->0 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=out_data[1]:0->1 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=out_data[1]:1->0 hier=tb_skid_buffer_regression.dut
+000139  point: type=toggle comment=out_data[20]:0->1 hier=tb_skid_buffer_regression.dut
+000138  point: type=toggle comment=out_data[20]:1->0 hier=tb_skid_buffer_regression.dut
+000130  point: type=toggle comment=out_data[21]:0->1 hier=tb_skid_buffer_regression.dut
+000130  point: type=toggle comment=out_data[21]:1->0 hier=tb_skid_buffer_regression.dut
+000138  point: type=toggle comment=out_data[22]:0->1 hier=tb_skid_buffer_regression.dut
+000138  point: type=toggle comment=out_data[22]:1->0 hier=tb_skid_buffer_regression.dut
+000137  point: type=toggle comment=out_data[23]:0->1 hier=tb_skid_buffer_regression.dut
+000136  point: type=toggle comment=out_data[23]:1->0 hier=tb_skid_buffer_regression.dut
+000144  point: type=toggle comment=out_data[24]:0->1 hier=tb_skid_buffer_regression.dut
+000144  point: type=toggle comment=out_data[24]:1->0 hier=tb_skid_buffer_regression.dut
+000147  point: type=toggle comment=out_data[25]:0->1 hier=tb_skid_buffer_regression.dut
+000147  point: type=toggle comment=out_data[25]:1->0 hier=tb_skid_buffer_regression.dut
+000149  point: type=toggle comment=out_data[26]:0->1 hier=tb_skid_buffer_regression.dut
+000148  point: type=toggle comment=out_data[26]:1->0 hier=tb_skid_buffer_regression.dut
+000146  point: type=toggle comment=out_data[27]:0->1 hier=tb_skid_buffer_regression.dut
+000146  point: type=toggle comment=out_data[27]:1->0 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=out_data[28]:0->1 hier=tb_skid_buffer_regression.dut
+000144  point: type=toggle comment=out_data[28]:1->0 hier=tb_skid_buffer_regression.dut
+000131  point: type=toggle comment=out_data[29]:0->1 hier=tb_skid_buffer_regression.dut
+000130  point: type=toggle comment=out_data[29]:1->0 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=out_data[2]:0->1 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=out_data[2]:1->0 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=out_data[30]:0->1 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=out_data[30]:1->0 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=out_data[31]:0->1 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=out_data[31]:1->0 hier=tb_skid_buffer_regression.dut
+000130  point: type=toggle comment=out_data[32]:0->1 hier=tb_skid_buffer_regression.dut
+000129  point: type=toggle comment=out_data[32]:1->0 hier=tb_skid_buffer_regression.dut
+000138  point: type=toggle comment=out_data[33]:0->1 hier=tb_skid_buffer_regression.dut
+000138  point: type=toggle comment=out_data[33]:1->0 hier=tb_skid_buffer_regression.dut
+000154  point: type=toggle comment=out_data[34]:0->1 hier=tb_skid_buffer_regression.dut
+000153  point: type=toggle comment=out_data[34]:1->0 hier=tb_skid_buffer_regression.dut
+000133  point: type=toggle comment=out_data[35]:0->1 hier=tb_skid_buffer_regression.dut
+000132  point: type=toggle comment=out_data[35]:1->0 hier=tb_skid_buffer_regression.dut
+000151  point: type=toggle comment=out_data[36]:0->1 hier=tb_skid_buffer_regression.dut
+000150  point: type=toggle comment=out_data[36]:1->0 hier=tb_skid_buffer_regression.dut
+000141  point: type=toggle comment=out_data[37]:0->1 hier=tb_skid_buffer_regression.dut
+000141  point: type=toggle comment=out_data[37]:1->0 hier=tb_skid_buffer_regression.dut
+000146  point: type=toggle comment=out_data[38]:0->1 hier=tb_skid_buffer_regression.dut
+000146  point: type=toggle comment=out_data[38]:1->0 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=out_data[39]:0->1 hier=tb_skid_buffer_regression.dut
+000144  point: type=toggle comment=out_data[39]:1->0 hier=tb_skid_buffer_regression.dut
+000142  point: type=toggle comment=out_data[3]:0->1 hier=tb_skid_buffer_regression.dut
+000142  point: type=toggle comment=out_data[3]:1->0 hier=tb_skid_buffer_regression.dut
+000153  point: type=toggle comment=out_data[40]:0->1 hier=tb_skid_buffer_regression.dut
+000152  point: type=toggle comment=out_data[40]:1->0 hier=tb_skid_buffer_regression.dut
+000149  point: type=toggle comment=out_data[41]:0->1 hier=tb_skid_buffer_regression.dut
+000148  point: type=toggle comment=out_data[41]:1->0 hier=tb_skid_buffer_regression.dut
+000149  point: type=toggle comment=out_data[42]:0->1 hier=tb_skid_buffer_regression.dut
+000149  point: type=toggle comment=out_data[42]:1->0 hier=tb_skid_buffer_regression.dut
+000128  point: type=toggle comment=out_data[43]:0->1 hier=tb_skid_buffer_regression.dut
+000128  point: type=toggle comment=out_data[43]:1->0 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=out_data[44]:0->1 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=out_data[44]:1->0 hier=tb_skid_buffer_regression.dut
+000141  point: type=toggle comment=out_data[45]:0->1 hier=tb_skid_buffer_regression.dut
+000140  point: type=toggle comment=out_data[45]:1->0 hier=tb_skid_buffer_regression.dut
+000140  point: type=toggle comment=out_data[46]:0->1 hier=tb_skid_buffer_regression.dut
+000140  point: type=toggle comment=out_data[46]:1->0 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=out_data[47]:0->1 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=out_data[47]:1->0 hier=tb_skid_buffer_regression.dut
+000152  point: type=toggle comment=out_data[48]:0->1 hier=tb_skid_buffer_regression.dut
+000152  point: type=toggle comment=out_data[48]:1->0 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=out_data[49]:0->1 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=out_data[49]:1->0 hier=tb_skid_buffer_regression.dut
+000140  point: type=toggle comment=out_data[4]:0->1 hier=tb_skid_buffer_regression.dut
+000140  point: type=toggle comment=out_data[4]:1->0 hier=tb_skid_buffer_regression.dut
+000135  point: type=toggle comment=out_data[50]:0->1 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=out_data[50]:1->0 hier=tb_skid_buffer_regression.dut
+000142  point: type=toggle comment=out_data[51]:0->1 hier=tb_skid_buffer_regression.dut
+000141  point: type=toggle comment=out_data[51]:1->0 hier=tb_skid_buffer_regression.dut
+000132  point: type=toggle comment=out_data[52]:0->1 hier=tb_skid_buffer_regression.dut
+000132  point: type=toggle comment=out_data[52]:1->0 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=out_data[53]:0->1 hier=tb_skid_buffer_regression.dut
+000144  point: type=toggle comment=out_data[53]:1->0 hier=tb_skid_buffer_regression.dut
+000142  point: type=toggle comment=out_data[54]:0->1 hier=tb_skid_buffer_regression.dut
+000141  point: type=toggle comment=out_data[54]:1->0 hier=tb_skid_buffer_regression.dut
+000142  point: type=toggle comment=out_data[55]:0->1 hier=tb_skid_buffer_regression.dut
+000142  point: type=toggle comment=out_data[55]:1->0 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=out_data[56]:0->1 hier=tb_skid_buffer_regression.dut
+000142  point: type=toggle comment=out_data[56]:1->0 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=out_data[57]:0->1 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=out_data[57]:1->0 hier=tb_skid_buffer_regression.dut
+000135  point: type=toggle comment=out_data[58]:0->1 hier=tb_skid_buffer_regression.dut
+000135  point: type=toggle comment=out_data[58]:1->0 hier=tb_skid_buffer_regression.dut
+000153  point: type=toggle comment=out_data[59]:0->1 hier=tb_skid_buffer_regression.dut
+000152  point: type=toggle comment=out_data[59]:1->0 hier=tb_skid_buffer_regression.dut
+000131  point: type=toggle comment=out_data[5]:0->1 hier=tb_skid_buffer_regression.dut
+000131  point: type=toggle comment=out_data[5]:1->0 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=out_data[60]:0->1 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=out_data[60]:1->0 hier=tb_skid_buffer_regression.dut
+000133  point: type=toggle comment=out_data[61]:0->1 hier=tb_skid_buffer_regression.dut
+000132  point: type=toggle comment=out_data[61]:1->0 hier=tb_skid_buffer_regression.dut
+000136  point: type=toggle comment=out_data[62]:0->1 hier=tb_skid_buffer_regression.dut
+000135  point: type=toggle comment=out_data[62]:1->0 hier=tb_skid_buffer_regression.dut
+000158  point: type=toggle comment=out_data[63]:0->1 hier=tb_skid_buffer_regression.dut
+000157  point: type=toggle comment=out_data[63]:1->0 hier=tb_skid_buffer_regression.dut
+000144  point: type=toggle comment=out_data[6]:0->1 hier=tb_skid_buffer_regression.dut
+000144  point: type=toggle comment=out_data[6]:1->0 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=out_data[7]:0->1 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=out_data[7]:1->0 hier=tb_skid_buffer_regression.dut
+000139  point: type=toggle comment=out_data[8]:0->1 hier=tb_skid_buffer_regression.dut
+000138  point: type=toggle comment=out_data[8]:1->0 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=out_data[9]:0->1 hier=tb_skid_buffer_regression.dut
+000133  point: type=toggle comment=out_data[9]:1->0 hier=tb_skid_buffer_regression.dut
        );
        
 000158     logic [DATA_WIDTH-1:0] output_reg;
+000141  point: type=toggle comment=output_reg[0]:0->1 hier=tb_skid_buffer_regression.dut
+000140  point: type=toggle comment=output_reg[0]:1->0 hier=tb_skid_buffer_regression.dut
+000133  point: type=toggle comment=output_reg[10]:0->1 hier=tb_skid_buffer_regression.dut
+000132  point: type=toggle comment=output_reg[10]:1->0 hier=tb_skid_buffer_regression.dut
+000141  point: type=toggle comment=output_reg[11]:0->1 hier=tb_skid_buffer_regression.dut
+000141  point: type=toggle comment=output_reg[11]:1->0 hier=tb_skid_buffer_regression.dut
+000135  point: type=toggle comment=output_reg[12]:0->1 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=output_reg[12]:1->0 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=output_reg[13]:0->1 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=output_reg[13]:1->0 hier=tb_skid_buffer_regression.dut
+000137  point: type=toggle comment=output_reg[14]:0->1 hier=tb_skid_buffer_regression.dut
+000137  point: type=toggle comment=output_reg[14]:1->0 hier=tb_skid_buffer_regression.dut
+000149  point: type=toggle comment=output_reg[15]:0->1 hier=tb_skid_buffer_regression.dut
+000148  point: type=toggle comment=output_reg[15]:1->0 hier=tb_skid_buffer_regression.dut
+000136  point: type=toggle comment=output_reg[16]:0->1 hier=tb_skid_buffer_regression.dut
+000136  point: type=toggle comment=output_reg[16]:1->0 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=output_reg[17]:0->1 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=output_reg[17]:1->0 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=output_reg[18]:0->1 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=output_reg[18]:1->0 hier=tb_skid_buffer_regression.dut
+000137  point: type=toggle comment=output_reg[19]:0->1 hier=tb_skid_buffer_regression.dut
+000136  point: type=toggle comment=output_reg[19]:1->0 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=output_reg[1]:0->1 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=output_reg[1]:1->0 hier=tb_skid_buffer_regression.dut
+000139  point: type=toggle comment=output_reg[20]:0->1 hier=tb_skid_buffer_regression.dut
+000138  point: type=toggle comment=output_reg[20]:1->0 hier=tb_skid_buffer_regression.dut
+000130  point: type=toggle comment=output_reg[21]:0->1 hier=tb_skid_buffer_regression.dut
+000130  point: type=toggle comment=output_reg[21]:1->0 hier=tb_skid_buffer_regression.dut
+000138  point: type=toggle comment=output_reg[22]:0->1 hier=tb_skid_buffer_regression.dut
+000138  point: type=toggle comment=output_reg[22]:1->0 hier=tb_skid_buffer_regression.dut
+000137  point: type=toggle comment=output_reg[23]:0->1 hier=tb_skid_buffer_regression.dut
+000136  point: type=toggle comment=output_reg[23]:1->0 hier=tb_skid_buffer_regression.dut
+000144  point: type=toggle comment=output_reg[24]:0->1 hier=tb_skid_buffer_regression.dut
+000144  point: type=toggle comment=output_reg[24]:1->0 hier=tb_skid_buffer_regression.dut
+000147  point: type=toggle comment=output_reg[25]:0->1 hier=tb_skid_buffer_regression.dut
+000147  point: type=toggle comment=output_reg[25]:1->0 hier=tb_skid_buffer_regression.dut
+000149  point: type=toggle comment=output_reg[26]:0->1 hier=tb_skid_buffer_regression.dut
+000148  point: type=toggle comment=output_reg[26]:1->0 hier=tb_skid_buffer_regression.dut
+000146  point: type=toggle comment=output_reg[27]:0->1 hier=tb_skid_buffer_regression.dut
+000146  point: type=toggle comment=output_reg[27]:1->0 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=output_reg[28]:0->1 hier=tb_skid_buffer_regression.dut
+000144  point: type=toggle comment=output_reg[28]:1->0 hier=tb_skid_buffer_regression.dut
+000131  point: type=toggle comment=output_reg[29]:0->1 hier=tb_skid_buffer_regression.dut
+000130  point: type=toggle comment=output_reg[29]:1->0 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=output_reg[2]:0->1 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=output_reg[2]:1->0 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=output_reg[30]:0->1 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=output_reg[30]:1->0 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=output_reg[31]:0->1 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=output_reg[31]:1->0 hier=tb_skid_buffer_regression.dut
+000130  point: type=toggle comment=output_reg[32]:0->1 hier=tb_skid_buffer_regression.dut
+000129  point: type=toggle comment=output_reg[32]:1->0 hier=tb_skid_buffer_regression.dut
+000138  point: type=toggle comment=output_reg[33]:0->1 hier=tb_skid_buffer_regression.dut
+000138  point: type=toggle comment=output_reg[33]:1->0 hier=tb_skid_buffer_regression.dut
+000154  point: type=toggle comment=output_reg[34]:0->1 hier=tb_skid_buffer_regression.dut
+000153  point: type=toggle comment=output_reg[34]:1->0 hier=tb_skid_buffer_regression.dut
+000133  point: type=toggle comment=output_reg[35]:0->1 hier=tb_skid_buffer_regression.dut
+000132  point: type=toggle comment=output_reg[35]:1->0 hier=tb_skid_buffer_regression.dut
+000151  point: type=toggle comment=output_reg[36]:0->1 hier=tb_skid_buffer_regression.dut
+000150  point: type=toggle comment=output_reg[36]:1->0 hier=tb_skid_buffer_regression.dut
+000141  point: type=toggle comment=output_reg[37]:0->1 hier=tb_skid_buffer_regression.dut
+000141  point: type=toggle comment=output_reg[37]:1->0 hier=tb_skid_buffer_regression.dut
+000146  point: type=toggle comment=output_reg[38]:0->1 hier=tb_skid_buffer_regression.dut
+000146  point: type=toggle comment=output_reg[38]:1->0 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=output_reg[39]:0->1 hier=tb_skid_buffer_regression.dut
+000144  point: type=toggle comment=output_reg[39]:1->0 hier=tb_skid_buffer_regression.dut
+000142  point: type=toggle comment=output_reg[3]:0->1 hier=tb_skid_buffer_regression.dut
+000142  point: type=toggle comment=output_reg[3]:1->0 hier=tb_skid_buffer_regression.dut
+000153  point: type=toggle comment=output_reg[40]:0->1 hier=tb_skid_buffer_regression.dut
+000152  point: type=toggle comment=output_reg[40]:1->0 hier=tb_skid_buffer_regression.dut
+000149  point: type=toggle comment=output_reg[41]:0->1 hier=tb_skid_buffer_regression.dut
+000148  point: type=toggle comment=output_reg[41]:1->0 hier=tb_skid_buffer_regression.dut
+000149  point: type=toggle comment=output_reg[42]:0->1 hier=tb_skid_buffer_regression.dut
+000149  point: type=toggle comment=output_reg[42]:1->0 hier=tb_skid_buffer_regression.dut
+000128  point: type=toggle comment=output_reg[43]:0->1 hier=tb_skid_buffer_regression.dut
+000128  point: type=toggle comment=output_reg[43]:1->0 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=output_reg[44]:0->1 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=output_reg[44]:1->0 hier=tb_skid_buffer_regression.dut
+000141  point: type=toggle comment=output_reg[45]:0->1 hier=tb_skid_buffer_regression.dut
+000140  point: type=toggle comment=output_reg[45]:1->0 hier=tb_skid_buffer_regression.dut
+000140  point: type=toggle comment=output_reg[46]:0->1 hier=tb_skid_buffer_regression.dut
+000140  point: type=toggle comment=output_reg[46]:1->0 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=output_reg[47]:0->1 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=output_reg[47]:1->0 hier=tb_skid_buffer_regression.dut
+000152  point: type=toggle comment=output_reg[48]:0->1 hier=tb_skid_buffer_regression.dut
+000152  point: type=toggle comment=output_reg[48]:1->0 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=output_reg[49]:0->1 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=output_reg[49]:1->0 hier=tb_skid_buffer_regression.dut
+000140  point: type=toggle comment=output_reg[4]:0->1 hier=tb_skid_buffer_regression.dut
+000140  point: type=toggle comment=output_reg[4]:1->0 hier=tb_skid_buffer_regression.dut
+000135  point: type=toggle comment=output_reg[50]:0->1 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=output_reg[50]:1->0 hier=tb_skid_buffer_regression.dut
+000142  point: type=toggle comment=output_reg[51]:0->1 hier=tb_skid_buffer_regression.dut
+000141  point: type=toggle comment=output_reg[51]:1->0 hier=tb_skid_buffer_regression.dut
+000132  point: type=toggle comment=output_reg[52]:0->1 hier=tb_skid_buffer_regression.dut
+000132  point: type=toggle comment=output_reg[52]:1->0 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=output_reg[53]:0->1 hier=tb_skid_buffer_regression.dut
+000144  point: type=toggle comment=output_reg[53]:1->0 hier=tb_skid_buffer_regression.dut
+000142  point: type=toggle comment=output_reg[54]:0->1 hier=tb_skid_buffer_regression.dut
+000141  point: type=toggle comment=output_reg[54]:1->0 hier=tb_skid_buffer_regression.dut
+000142  point: type=toggle comment=output_reg[55]:0->1 hier=tb_skid_buffer_regression.dut
+000142  point: type=toggle comment=output_reg[55]:1->0 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=output_reg[56]:0->1 hier=tb_skid_buffer_regression.dut
+000142  point: type=toggle comment=output_reg[56]:1->0 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=output_reg[57]:0->1 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=output_reg[57]:1->0 hier=tb_skid_buffer_regression.dut
+000135  point: type=toggle comment=output_reg[58]:0->1 hier=tb_skid_buffer_regression.dut
+000135  point: type=toggle comment=output_reg[58]:1->0 hier=tb_skid_buffer_regression.dut
+000153  point: type=toggle comment=output_reg[59]:0->1 hier=tb_skid_buffer_regression.dut
+000152  point: type=toggle comment=output_reg[59]:1->0 hier=tb_skid_buffer_regression.dut
+000131  point: type=toggle comment=output_reg[5]:0->1 hier=tb_skid_buffer_regression.dut
+000131  point: type=toggle comment=output_reg[5]:1->0 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=output_reg[60]:0->1 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=output_reg[60]:1->0 hier=tb_skid_buffer_regression.dut
+000133  point: type=toggle comment=output_reg[61]:0->1 hier=tb_skid_buffer_regression.dut
+000132  point: type=toggle comment=output_reg[61]:1->0 hier=tb_skid_buffer_regression.dut
+000136  point: type=toggle comment=output_reg[62]:0->1 hier=tb_skid_buffer_regression.dut
+000135  point: type=toggle comment=output_reg[62]:1->0 hier=tb_skid_buffer_regression.dut
+000158  point: type=toggle comment=output_reg[63]:0->1 hier=tb_skid_buffer_regression.dut
+000157  point: type=toggle comment=output_reg[63]:1->0 hier=tb_skid_buffer_regression.dut
+000144  point: type=toggle comment=output_reg[6]:0->1 hier=tb_skid_buffer_regression.dut
+000144  point: type=toggle comment=output_reg[6]:1->0 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=output_reg[7]:0->1 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=output_reg[7]:1->0 hier=tb_skid_buffer_regression.dut
+000139  point: type=toggle comment=output_reg[8]:0->1 hier=tb_skid_buffer_regression.dut
+000138  point: type=toggle comment=output_reg[8]:1->0 hier=tb_skid_buffer_regression.dut
+000134  point: type=toggle comment=output_reg[9]:0->1 hier=tb_skid_buffer_regression.dut
+000133  point: type=toggle comment=output_reg[9]:1->0 hier=tb_skid_buffer_regression.dut
 000061     logic [DATA_WIDTH-1:0] skid_reg;
+000048  point: type=toggle comment=skid_reg[0]:0->1 hier=tb_skid_buffer_regression.dut
+000048  point: type=toggle comment=skid_reg[0]:1->0 hier=tb_skid_buffer_regression.dut
+000053  point: type=toggle comment=skid_reg[10]:0->1 hier=tb_skid_buffer_regression.dut
+000052  point: type=toggle comment=skid_reg[10]:1->0 hier=tb_skid_buffer_regression.dut
+000048  point: type=toggle comment=skid_reg[11]:0->1 hier=tb_skid_buffer_regression.dut
+000048  point: type=toggle comment=skid_reg[11]:1->0 hier=tb_skid_buffer_regression.dut
+000058  point: type=toggle comment=skid_reg[12]:0->1 hier=tb_skid_buffer_regression.dut
+000057  point: type=toggle comment=skid_reg[12]:1->0 hier=tb_skid_buffer_regression.dut
+000053  point: type=toggle comment=skid_reg[13]:0->1 hier=tb_skid_buffer_regression.dut
+000052  point: type=toggle comment=skid_reg[13]:1->0 hier=tb_skid_buffer_regression.dut
+000054  point: type=toggle comment=skid_reg[14]:0->1 hier=tb_skid_buffer_regression.dut
+000053  point: type=toggle comment=skid_reg[14]:1->0 hier=tb_skid_buffer_regression.dut
+000052  point: type=toggle comment=skid_reg[15]:0->1 hier=tb_skid_buffer_regression.dut
+000051  point: type=toggle comment=skid_reg[15]:1->0 hier=tb_skid_buffer_regression.dut
+000051  point: type=toggle comment=skid_reg[16]:0->1 hier=tb_skid_buffer_regression.dut
+000051  point: type=toggle comment=skid_reg[16]:1->0 hier=tb_skid_buffer_regression.dut
+000050  point: type=toggle comment=skid_reg[17]:0->1 hier=tb_skid_buffer_regression.dut
+000050  point: type=toggle comment=skid_reg[17]:1->0 hier=tb_skid_buffer_regression.dut
+000052  point: type=toggle comment=skid_reg[18]:0->1 hier=tb_skid_buffer_regression.dut
+000052  point: type=toggle comment=skid_reg[18]:1->0 hier=tb_skid_buffer_regression.dut
+000055  point: type=toggle comment=skid_reg[19]:0->1 hier=tb_skid_buffer_regression.dut
+000054  point: type=toggle comment=skid_reg[19]:1->0 hier=tb_skid_buffer_regression.dut
+000060  point: type=toggle comment=skid_reg[1]:0->1 hier=tb_skid_buffer_regression.dut
+000059  point: type=toggle comment=skid_reg[1]:1->0 hier=tb_skid_buffer_regression.dut
+000047  point: type=toggle comment=skid_reg[20]:0->1 hier=tb_skid_buffer_regression.dut
+000046  point: type=toggle comment=skid_reg[20]:1->0 hier=tb_skid_buffer_regression.dut
+000052  point: type=toggle comment=skid_reg[21]:0->1 hier=tb_skid_buffer_regression.dut
+000052  point: type=toggle comment=skid_reg[21]:1->0 hier=tb_skid_buffer_regression.dut
+000055  point: type=toggle comment=skid_reg[22]:0->1 hier=tb_skid_buffer_regression.dut
+000055  point: type=toggle comment=skid_reg[22]:1->0 hier=tb_skid_buffer_regression.dut
+000053  point: type=toggle comment=skid_reg[23]:0->1 hier=tb_skid_buffer_regression.dut
+000053  point: type=toggle comment=skid_reg[23]:1->0 hier=tb_skid_buffer_regression.dut
+000053  point: type=toggle comment=skid_reg[24]:0->1 hier=tb_skid_buffer_regression.dut
+000052  point: type=toggle comment=skid_reg[24]:1->0 hier=tb_skid_buffer_regression.dut
+000058  point: type=toggle comment=skid_reg[25]:0->1 hier=tb_skid_buffer_regression.dut
+000058  point: type=toggle comment=skid_reg[25]:1->0 hier=tb_skid_buffer_regression.dut
+000059  point: type=toggle comment=skid_reg[26]:0->1 hier=tb_skid_buffer_regression.dut
+000058  point: type=toggle comment=skid_reg[26]:1->0 hier=tb_skid_buffer_regression.dut
+000047  point: type=toggle comment=skid_reg[27]:0->1 hier=tb_skid_buffer_regression.dut
+000047  point: type=toggle comment=skid_reg[27]:1->0 hier=tb_skid_buffer_regression.dut
+000055  point: type=toggle comment=skid_reg[28]:0->1 hier=tb_skid_buffer_regression.dut
+000055  point: type=toggle comment=skid_reg[28]:1->0 hier=tb_skid_buffer_regression.dut
+000048  point: type=toggle comment=skid_reg[29]:0->1 hier=tb_skid_buffer_regression.dut
+000048  point: type=toggle comment=skid_reg[29]:1->0 hier=tb_skid_buffer_regression.dut
+000049  point: type=toggle comment=skid_reg[2]:0->1 hier=tb_skid_buffer_regression.dut
+000048  point: type=toggle comment=skid_reg[2]:1->0 hier=tb_skid_buffer_regression.dut
+000051  point: type=toggle comment=skid_reg[30]:0->1 hier=tb_skid_buffer_regression.dut
+000051  point: type=toggle comment=skid_reg[30]:1->0 hier=tb_skid_buffer_regression.dut
+000052  point: type=toggle comment=skid_reg[31]:0->1 hier=tb_skid_buffer_regression.dut
+000052  point: type=toggle comment=skid_reg[31]:1->0 hier=tb_skid_buffer_regression.dut
+000050  point: type=toggle comment=skid_reg[32]:0->1 hier=tb_skid_buffer_regression.dut
+000049  point: type=toggle comment=skid_reg[32]:1->0 hier=tb_skid_buffer_regression.dut
+000047  point: type=toggle comment=skid_reg[33]:0->1 hier=tb_skid_buffer_regression.dut
+000047  point: type=toggle comment=skid_reg[33]:1->0 hier=tb_skid_buffer_regression.dut
+000053  point: type=toggle comment=skid_reg[34]:0->1 hier=tb_skid_buffer_regression.dut
+000052  point: type=toggle comment=skid_reg[34]:1->0 hier=tb_skid_buffer_regression.dut
+000050  point: type=toggle comment=skid_reg[35]:0->1 hier=tb_skid_buffer_regression.dut
+000049  point: type=toggle comment=skid_reg[35]:1->0 hier=tb_skid_buffer_regression.dut
+000057  point: type=toggle comment=skid_reg[36]:0->1 hier=tb_skid_buffer_regression.dut
+000057  point: type=toggle comment=skid_reg[36]:1->0 hier=tb_skid_buffer_regression.dut
+000055  point: type=toggle comment=skid_reg[37]:0->1 hier=tb_skid_buffer_regression.dut
+000055  point: type=toggle comment=skid_reg[37]:1->0 hier=tb_skid_buffer_regression.dut
+000049  point: type=toggle comment=skid_reg[38]:0->1 hier=tb_skid_buffer_regression.dut
+000049  point: type=toggle comment=skid_reg[38]:1->0 hier=tb_skid_buffer_regression.dut
+000054  point: type=toggle comment=skid_reg[39]:0->1 hier=tb_skid_buffer_regression.dut
+000053  point: type=toggle comment=skid_reg[39]:1->0 hier=tb_skid_buffer_regression.dut
+000051  point: type=toggle comment=skid_reg[3]:0->1 hier=tb_skid_buffer_regression.dut
+000050  point: type=toggle comment=skid_reg[3]:1->0 hier=tb_skid_buffer_regression.dut
+000061  point: type=toggle comment=skid_reg[40]:0->1 hier=tb_skid_buffer_regression.dut
+000060  point: type=toggle comment=skid_reg[40]:1->0 hier=tb_skid_buffer_regression.dut
+000053  point: type=toggle comment=skid_reg[41]:0->1 hier=tb_skid_buffer_regression.dut
+000053  point: type=toggle comment=skid_reg[41]:1->0 hier=tb_skid_buffer_regression.dut
+000050  point: type=toggle comment=skid_reg[42]:0->1 hier=tb_skid_buffer_regression.dut
+000049  point: type=toggle comment=skid_reg[42]:1->0 hier=tb_skid_buffer_regression.dut
+000048  point: type=toggle comment=skid_reg[43]:0->1 hier=tb_skid_buffer_regression.dut
+000047  point: type=toggle comment=skid_reg[43]:1->0 hier=tb_skid_buffer_regression.dut
+000049  point: type=toggle comment=skid_reg[44]:0->1 hier=tb_skid_buffer_regression.dut
+000048  point: type=toggle comment=skid_reg[44]:1->0 hier=tb_skid_buffer_regression.dut
+000049  point: type=toggle comment=skid_reg[45]:0->1 hier=tb_skid_buffer_regression.dut
+000048  point: type=toggle comment=skid_reg[45]:1->0 hier=tb_skid_buffer_regression.dut
+000052  point: type=toggle comment=skid_reg[46]:0->1 hier=tb_skid_buffer_regression.dut
+000052  point: type=toggle comment=skid_reg[46]:1->0 hier=tb_skid_buffer_regression.dut
+000047  point: type=toggle comment=skid_reg[47]:0->1 hier=tb_skid_buffer_regression.dut
+000047  point: type=toggle comment=skid_reg[47]:1->0 hier=tb_skid_buffer_regression.dut
+000050  point: type=toggle comment=skid_reg[48]:0->1 hier=tb_skid_buffer_regression.dut
+000050  point: type=toggle comment=skid_reg[48]:1->0 hier=tb_skid_buffer_regression.dut
+000051  point: type=toggle comment=skid_reg[49]:0->1 hier=tb_skid_buffer_regression.dut
+000051  point: type=toggle comment=skid_reg[49]:1->0 hier=tb_skid_buffer_regression.dut
+000049  point: type=toggle comment=skid_reg[4]:0->1 hier=tb_skid_buffer_regression.dut
+000048  point: type=toggle comment=skid_reg[4]:1->0 hier=tb_skid_buffer_regression.dut
+000049  point: type=toggle comment=skid_reg[50]:0->1 hier=tb_skid_buffer_regression.dut
+000049  point: type=toggle comment=skid_reg[50]:1->0 hier=tb_skid_buffer_regression.dut
+000055  point: type=toggle comment=skid_reg[51]:0->1 hier=tb_skid_buffer_regression.dut
+000055  point: type=toggle comment=skid_reg[51]:1->0 hier=tb_skid_buffer_regression.dut
+000051  point: type=toggle comment=skid_reg[52]:0->1 hier=tb_skid_buffer_regression.dut
+000051  point: type=toggle comment=skid_reg[52]:1->0 hier=tb_skid_buffer_regression.dut
+000051  point: type=toggle comment=skid_reg[53]:0->1 hier=tb_skid_buffer_regression.dut
+000051  point: type=toggle comment=skid_reg[53]:1->0 hier=tb_skid_buffer_regression.dut
+000049  point: type=toggle comment=skid_reg[54]:0->1 hier=tb_skid_buffer_regression.dut
+000048  point: type=toggle comment=skid_reg[54]:1->0 hier=tb_skid_buffer_regression.dut
+000059  point: type=toggle comment=skid_reg[55]:0->1 hier=tb_skid_buffer_regression.dut
+000059  point: type=toggle comment=skid_reg[55]:1->0 hier=tb_skid_buffer_regression.dut
+000050  point: type=toggle comment=skid_reg[56]:0->1 hier=tb_skid_buffer_regression.dut
+000049  point: type=toggle comment=skid_reg[56]:1->0 hier=tb_skid_buffer_regression.dut
+000050  point: type=toggle comment=skid_reg[57]:0->1 hier=tb_skid_buffer_regression.dut
+000049  point: type=toggle comment=skid_reg[57]:1->0 hier=tb_skid_buffer_regression.dut
+000045  point: type=toggle comment=skid_reg[58]:0->1 hier=tb_skid_buffer_regression.dut
+000044  point: type=toggle comment=skid_reg[58]:1->0 hier=tb_skid_buffer_regression.dut
+000050  point: type=toggle comment=skid_reg[59]:0->1 hier=tb_skid_buffer_regression.dut
+000049  point: type=toggle comment=skid_reg[59]:1->0 hier=tb_skid_buffer_regression.dut
+000050  point: type=toggle comment=skid_reg[5]:0->1 hier=tb_skid_buffer_regression.dut
+000049  point: type=toggle comment=skid_reg[5]:1->0 hier=tb_skid_buffer_regression.dut
+000055  point: type=toggle comment=skid_reg[60]:0->1 hier=tb_skid_buffer_regression.dut
+000055  point: type=toggle comment=skid_reg[60]:1->0 hier=tb_skid_buffer_regression.dut
+000052  point: type=toggle comment=skid_reg[61]:0->1 hier=tb_skid_buffer_regression.dut
+000051  point: type=toggle comment=skid_reg[61]:1->0 hier=tb_skid_buffer_regression.dut
+000048  point: type=toggle comment=skid_reg[62]:0->1 hier=tb_skid_buffer_regression.dut
+000047  point: type=toggle comment=skid_reg[62]:1->0 hier=tb_skid_buffer_regression.dut
+000053  point: type=toggle comment=skid_reg[63]:0->1 hier=tb_skid_buffer_regression.dut
+000053  point: type=toggle comment=skid_reg[63]:1->0 hier=tb_skid_buffer_regression.dut
+000053  point: type=toggle comment=skid_reg[6]:0->1 hier=tb_skid_buffer_regression.dut
+000052  point: type=toggle comment=skid_reg[6]:1->0 hier=tb_skid_buffer_regression.dut
+000056  point: type=toggle comment=skid_reg[7]:0->1 hier=tb_skid_buffer_regression.dut
+000055  point: type=toggle comment=skid_reg[7]:1->0 hier=tb_skid_buffer_regression.dut
+000053  point: type=toggle comment=skid_reg[8]:0->1 hier=tb_skid_buffer_regression.dut
+000052  point: type=toggle comment=skid_reg[8]:1->0 hier=tb_skid_buffer_regression.dut
+000048  point: type=toggle comment=skid_reg[9]:0->1 hier=tb_skid_buffer_regression.dut
+000048  point: type=toggle comment=skid_reg[9]:1->0 hier=tb_skid_buffer_regression.dut
        
 000279     logic push;
+000279  point: type=toggle comment=push:0->1 hier=tb_skid_buffer_regression.dut
+000279  point: type=toggle comment=push:1->0 hier=tb_skid_buffer_regression.dut
 000273     logic pop;
+000273  point: type=toggle comment=pop:0->1 hier=tb_skid_buffer_regression.dut
+000273  point: type=toggle comment=pop:1->0 hier=tb_skid_buffer_regression.dut
        
            typedef enum logic [1:0]{
                EMPTY = 2'b00,
                BUSY = 2'b01,
                FULL = 2'b10
            } state_t;
        
 000261     state_t current_state;
+000261  point: type=toggle comment=current_state[0]:0->1 hier=tb_skid_buffer_regression.dut
+000261  point: type=toggle comment=current_state[0]:1->0 hier=tb_skid_buffer_regression.dut
+000210  point: type=toggle comment=current_state[1]:0->1 hier=tb_skid_buffer_regression.dut
+000210  point: type=toggle comment=current_state[1]:1->0 hier=tb_skid_buffer_regression.dut
 000284     state_t next_state;
+000284  point: type=toggle comment=next_state[0]:0->1 hier=tb_skid_buffer_regression.dut
+000284  point: type=toggle comment=next_state[0]:1->0 hier=tb_skid_buffer_regression.dut
+000219  point: type=toggle comment=next_state[1]:0->1 hier=tb_skid_buffer_regression.dut
+000219  point: type=toggle comment=next_state[1]:1->0 hier=tb_skid_buffer_regression.dut
        
 005343     assign in_ready = rst_n && (current_state != FULL);
+002728  point: type=expr comment=((current_state != FULL)==0) => 0 hier=tb_skid_buffer_regression.dut
+000027  point: type=expr comment=(rst_n==0) => 0 hier=tb_skid_buffer_regression.dut
+005343  point: type=expr comment=(rst_n==1 && (current_state != FULL)==1) => 1 hier=tb_skid_buffer_regression.dut
 007504     assign out_valid = rst_n && (current_state != EMPTY);
+000594  point: type=expr comment=((current_state != EMPTY)==0) => 0 hier=tb_skid_buffer_regression.dut
+000027  point: type=expr comment=(rst_n==0) => 0 hier=tb_skid_buffer_regression.dut
+007504  point: type=expr comment=(rst_n==1 && (current_state != EMPTY)==1) => 1 hier=tb_skid_buffer_regression.dut
            assign out_data = output_reg;
 004404     assign push = in_ready && in_valid;
+002755  point: type=expr comment=(in_ready==0) => 0 hier=tb_skid_buffer_regression.dut
+004404  point: type=expr comment=(in_ready==1 && in_valid==1) => 1 hier=tb_skid_buffer_regression.dut
+001218  point: type=expr comment=(in_valid==0) => 0 hier=tb_skid_buffer_regression.dut
 004480     assign pop = out_ready && out_valid;
+003163  point: type=expr comment=(out_ready==0) => 0 hier=tb_skid_buffer_regression.dut
+004480  point: type=expr comment=(out_ready==1 && out_valid==1) => 1 hier=tb_skid_buffer_regression.dut
+000594  point: type=expr comment=(out_valid==0) => 0 hier=tb_skid_buffer_regression.dut
        
        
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
        
 000594             EMPTY: begin
+000594  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000594  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 000390                 if (push)
+000204  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+000204  point: type=line comment=if hier=tb_skid_buffer_regression.dut
+000390  point: type=branch comment=else hier=tb_skid_buffer_regression.dut
+000390  point: type=line comment=else hier=tb_skid_buffer_regression.dut
 000204                     next_state = BUSY;
+000204  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+000204  point: type=line comment=if hier=tb_skid_buffer_regression.dut
        
                    end
        
        
 004776             BUSY: begin
+004776  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+004776  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 004776                 case ({push, pop})
+004776  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+004776  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 000240                     2'b00: next_state = BUSY;
+000240  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000240  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 000336                     2'b01: next_state = EMPTY;
+000336  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000336  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 000896                     2'b10: next_state = FULL;
+000896  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000896  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 003304                     2'b11: next_state = BUSY;
+003304  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+003304  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
%000000                     default: next_state = BUSY;
-000000  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
-000000  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
                        endcase
        
                    end
        
        
 002728             FULL: begin
+002728  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+002728  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 001888                 if (pop)
+000840  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+000840  point: type=line comment=if hier=tb_skid_buffer_regression.dut
+001888  point: type=branch comment=else hier=tb_skid_buffer_regression.dut
+001888  point: type=line comment=else hier=tb_skid_buffer_regression.dut
 000840                     next_state = BUSY;
+000840  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+000840  point: type=line comment=if hier=tb_skid_buffer_regression.dut
        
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
+000051  point: type=fsm_arc comment=tb_skid_buffer_regression.dut.current_state::EMPTY->BUSY hier=tb_skid_buffer_regression.dut
+000210  point: type=fsm_arc comment=tb_skid_buffer_regression.dut.current_state::FULL->BUSY hier=tb_skid_buffer_regression.dut
+000261  point: type=fsm_state comment=tb_skid_buffer_regression.dut.current_state::BUSY hier=tb_skid_buffer_regression.dut
+000052  point: type=fsm_state comment=tb_skid_buffer_regression.dut.current_state::EMPTY hier=tb_skid_buffer_regression.dut
+000210  point: type=fsm_state comment=tb_skid_buffer_regression.dut.current_state::FULL hier=tb_skid_buffer_regression.dut
        // [FSM coverage]
 000051        // [fsm_arc tb_skid_buffer_regression.dut.current_state::EMPTY->BUSY]
 000210        // [fsm_arc tb_skid_buffer_regression.dut.current_state::FULL->BUSY]
 000261        // [fsm_state tb_skid_buffer_regression.dut.current_state::BUSY]
 000052        // [fsm_state tb_skid_buffer_regression.dut.current_state::EMPTY]
 000210        // [fsm_state tb_skid_buffer_regression.dut.current_state::FULL]
        
 000071                 EMPTY: begin
+000071  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000071  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 000051                     if (push)
+000051  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+000051  point: type=line comment=if hier=tb_skid_buffer_regression.dut
+000020  point: type=branch comment=else hier=tb_skid_buffer_regression.dut
+000020  point: type=line comment=else hier=tb_skid_buffer_regression.dut
 000051                         output_reg <= in_data;
+000051  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+000051  point: type=line comment=if hier=tb_skid_buffer_regression.dut
        
                        end
        
        
 000597                 BUSY: begin
+000597  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000597  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 000597                     case ({push, pop})
+000597  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000597  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 000210                         2'b10: begin
+000210  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000210  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 000210                             skid_reg <= in_data;
+000210  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000210  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
                                    `ifdef FAULT_DATA_HOLD
                                        output_reg <= in_data;
                                    `endif
        
                                end
        
        
 000306                         2'b11: begin
+000306  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000306  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 000306                             output_reg <= in_data;
+000306  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000306  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
                                end
        
        
 000081                         default: begin
+000081  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000081  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
                                    // Retain existing register values.
        
                                end
        
                            endcase
        
                        end
        
        
 000341                 FULL: begin
+000341  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000341  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 000210                     if (pop)
+000210  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+000210  point: type=line comment=if hier=tb_skid_buffer_regression.dut
+000131  point: type=branch comment=else hier=tb_skid_buffer_regression.dut
+000131  point: type=line comment=else hier=tb_skid_buffer_regression.dut
 000210                         output_reg <= skid_reg;
+000210  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+000210  point: type=line comment=if hier=tb_skid_buffer_regression.dut
        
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
        
