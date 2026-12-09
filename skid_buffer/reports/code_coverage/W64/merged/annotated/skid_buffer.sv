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
 000347     input  logic                  in_valid,
+000347  point: type=toggle comment=in_valid:0->1 hier=tb_skid_buffer_regression.dut
+000347  point: type=toggle comment=in_valid:1->0 hier=tb_skid_buffer_regression.dut
 000614     output logic                  in_ready,
+000614  point: type=toggle comment=in_ready:0->1 hier=tb_skid_buffer_regression.dut
+000611  point: type=toggle comment=in_ready:1->0 hier=tb_skid_buffer_regression.dut
 000451     input  logic [DATA_WIDTH-1:0] in_data,
+000417  point: type=toggle comment=in_data[0]:0->1 hier=tb_skid_buffer_regression.dut
+000415  point: type=toggle comment=in_data[0]:1->0 hier=tb_skid_buffer_regression.dut
+000410  point: type=toggle comment=in_data[10]:0->1 hier=tb_skid_buffer_regression.dut
+000407  point: type=toggle comment=in_data[10]:1->0 hier=tb_skid_buffer_regression.dut
+000410  point: type=toggle comment=in_data[11]:0->1 hier=tb_skid_buffer_regression.dut
+000410  point: type=toggle comment=in_data[11]:1->0 hier=tb_skid_buffer_regression.dut
+000411  point: type=toggle comment=in_data[12]:0->1 hier=tb_skid_buffer_regression.dut
+000410  point: type=toggle comment=in_data[12]:1->0 hier=tb_skid_buffer_regression.dut
+000409  point: type=toggle comment=in_data[13]:0->1 hier=tb_skid_buffer_regression.dut
+000409  point: type=toggle comment=in_data[13]:1->0 hier=tb_skid_buffer_regression.dut
+000410  point: type=toggle comment=in_data[14]:0->1 hier=tb_skid_buffer_regression.dut
+000410  point: type=toggle comment=in_data[14]:1->0 hier=tb_skid_buffer_regression.dut
+000432  point: type=toggle comment=in_data[15]:0->1 hier=tb_skid_buffer_regression.dut
+000429  point: type=toggle comment=in_data[15]:1->0 hier=tb_skid_buffer_regression.dut
+000413  point: type=toggle comment=in_data[16]:0->1 hier=tb_skid_buffer_regression.dut
+000411  point: type=toggle comment=in_data[16]:1->0 hier=tb_skid_buffer_regression.dut
+000423  point: type=toggle comment=in_data[17]:0->1 hier=tb_skid_buffer_regression.dut
+000422  point: type=toggle comment=in_data[17]:1->0 hier=tb_skid_buffer_regression.dut
+000421  point: type=toggle comment=in_data[18]:0->1 hier=tb_skid_buffer_regression.dut
+000421  point: type=toggle comment=in_data[18]:1->0 hier=tb_skid_buffer_regression.dut
+000424  point: type=toggle comment=in_data[19]:0->1 hier=tb_skid_buffer_regression.dut
+000421  point: type=toggle comment=in_data[19]:1->0 hier=tb_skid_buffer_regression.dut
+000421  point: type=toggle comment=in_data[1]:0->1 hier=tb_skid_buffer_regression.dut
+000420  point: type=toggle comment=in_data[1]:1->0 hier=tb_skid_buffer_regression.dut
+000418  point: type=toggle comment=in_data[20]:0->1 hier=tb_skid_buffer_regression.dut
+000415  point: type=toggle comment=in_data[20]:1->0 hier=tb_skid_buffer_regression.dut
+000392  point: type=toggle comment=in_data[21]:0->1 hier=tb_skid_buffer_regression.dut
+000390  point: type=toggle comment=in_data[21]:1->0 hier=tb_skid_buffer_regression.dut
+000427  point: type=toggle comment=in_data[22]:0->1 hier=tb_skid_buffer_regression.dut
+000426  point: type=toggle comment=in_data[22]:1->0 hier=tb_skid_buffer_regression.dut
+000410  point: type=toggle comment=in_data[23]:0->1 hier=tb_skid_buffer_regression.dut
+000408  point: type=toggle comment=in_data[23]:1->0 hier=tb_skid_buffer_regression.dut
+000422  point: type=toggle comment=in_data[24]:0->1 hier=tb_skid_buffer_regression.dut
+000420  point: type=toggle comment=in_data[24]:1->0 hier=tb_skid_buffer_regression.dut
+000428  point: type=toggle comment=in_data[25]:0->1 hier=tb_skid_buffer_regression.dut
+000426  point: type=toggle comment=in_data[25]:1->0 hier=tb_skid_buffer_regression.dut
+000451  point: type=toggle comment=in_data[26]:0->1 hier=tb_skid_buffer_regression.dut
+000449  point: type=toggle comment=in_data[26]:1->0 hier=tb_skid_buffer_regression.dut
+000438  point: type=toggle comment=in_data[27]:0->1 hier=tb_skid_buffer_regression.dut
+000437  point: type=toggle comment=in_data[27]:1->0 hier=tb_skid_buffer_regression.dut
+000433  point: type=toggle comment=in_data[28]:0->1 hier=tb_skid_buffer_regression.dut
+000432  point: type=toggle comment=in_data[28]:1->0 hier=tb_skid_buffer_regression.dut
+000408  point: type=toggle comment=in_data[29]:0->1 hier=tb_skid_buffer_regression.dut
+000407  point: type=toggle comment=in_data[29]:1->0 hier=tb_skid_buffer_regression.dut
+000430  point: type=toggle comment=in_data[2]:0->1 hier=tb_skid_buffer_regression.dut
+000429  point: type=toggle comment=in_data[2]:1->0 hier=tb_skid_buffer_regression.dut
+000434  point: type=toggle comment=in_data[30]:0->1 hier=tb_skid_buffer_regression.dut
+000434  point: type=toggle comment=in_data[30]:1->0 hier=tb_skid_buffer_regression.dut
+000431  point: type=toggle comment=in_data[31]:0->1 hier=tb_skid_buffer_regression.dut
+000429  point: type=toggle comment=in_data[31]:1->0 hier=tb_skid_buffer_regression.dut
+000400  point: type=toggle comment=in_data[32]:0->1 hier=tb_skid_buffer_regression.dut
+000398  point: type=toggle comment=in_data[32]:1->0 hier=tb_skid_buffer_regression.dut
+000414  point: type=toggle comment=in_data[33]:0->1 hier=tb_skid_buffer_regression.dut
+000414  point: type=toggle comment=in_data[33]:1->0 hier=tb_skid_buffer_regression.dut
+000433  point: type=toggle comment=in_data[34]:0->1 hier=tb_skid_buffer_regression.dut
+000431  point: type=toggle comment=in_data[34]:1->0 hier=tb_skid_buffer_regression.dut
+000400  point: type=toggle comment=in_data[35]:0->1 hier=tb_skid_buffer_regression.dut
+000398  point: type=toggle comment=in_data[35]:1->0 hier=tb_skid_buffer_regression.dut
+000433  point: type=toggle comment=in_data[36]:0->1 hier=tb_skid_buffer_regression.dut
+000430  point: type=toggle comment=in_data[36]:1->0 hier=tb_skid_buffer_regression.dut
+000422  point: type=toggle comment=in_data[37]:0->1 hier=tb_skid_buffer_regression.dut
+000421  point: type=toggle comment=in_data[37]:1->0 hier=tb_skid_buffer_regression.dut
+000414  point: type=toggle comment=in_data[38]:0->1 hier=tb_skid_buffer_regression.dut
+000413  point: type=toggle comment=in_data[38]:1->0 hier=tb_skid_buffer_regression.dut
+000423  point: type=toggle comment=in_data[39]:0->1 hier=tb_skid_buffer_regression.dut
+000422  point: type=toggle comment=in_data[39]:1->0 hier=tb_skid_buffer_regression.dut
+000430  point: type=toggle comment=in_data[3]:0->1 hier=tb_skid_buffer_regression.dut
+000430  point: type=toggle comment=in_data[3]:1->0 hier=tb_skid_buffer_regression.dut
+000435  point: type=toggle comment=in_data[40]:0->1 hier=tb_skid_buffer_regression.dut
+000434  point: type=toggle comment=in_data[40]:1->0 hier=tb_skid_buffer_regression.dut
+000419  point: type=toggle comment=in_data[41]:0->1 hier=tb_skid_buffer_regression.dut
+000417  point: type=toggle comment=in_data[41]:1->0 hier=tb_skid_buffer_regression.dut
+000435  point: type=toggle comment=in_data[42]:0->1 hier=tb_skid_buffer_regression.dut
+000434  point: type=toggle comment=in_data[42]:1->0 hier=tb_skid_buffer_regression.dut
+000411  point: type=toggle comment=in_data[43]:0->1 hier=tb_skid_buffer_regression.dut
+000410  point: type=toggle comment=in_data[43]:1->0 hier=tb_skid_buffer_regression.dut
+000419  point: type=toggle comment=in_data[44]:0->1 hier=tb_skid_buffer_regression.dut
+000418  point: type=toggle comment=in_data[44]:1->0 hier=tb_skid_buffer_regression.dut
+000438  point: type=toggle comment=in_data[45]:0->1 hier=tb_skid_buffer_regression.dut
+000436  point: type=toggle comment=in_data[45]:1->0 hier=tb_skid_buffer_regression.dut
+000410  point: type=toggle comment=in_data[46]:0->1 hier=tb_skid_buffer_regression.dut
+000408  point: type=toggle comment=in_data[46]:1->0 hier=tb_skid_buffer_regression.dut
+000422  point: type=toggle comment=in_data[47]:0->1 hier=tb_skid_buffer_regression.dut
+000420  point: type=toggle comment=in_data[47]:1->0 hier=tb_skid_buffer_regression.dut
+000431  point: type=toggle comment=in_data[48]:0->1 hier=tb_skid_buffer_regression.dut
+000431  point: type=toggle comment=in_data[48]:1->0 hier=tb_skid_buffer_regression.dut
+000419  point: type=toggle comment=in_data[49]:0->1 hier=tb_skid_buffer_regression.dut
+000417  point: type=toggle comment=in_data[49]:1->0 hier=tb_skid_buffer_regression.dut
+000420  point: type=toggle comment=in_data[4]:0->1 hier=tb_skid_buffer_regression.dut
+000419  point: type=toggle comment=in_data[4]:1->0 hier=tb_skid_buffer_regression.dut
+000408  point: type=toggle comment=in_data[50]:0->1 hier=tb_skid_buffer_regression.dut
+000406  point: type=toggle comment=in_data[50]:1->0 hier=tb_skid_buffer_regression.dut
+000412  point: type=toggle comment=in_data[51]:0->1 hier=tb_skid_buffer_regression.dut
+000410  point: type=toggle comment=in_data[51]:1->0 hier=tb_skid_buffer_regression.dut
+000418  point: type=toggle comment=in_data[52]:0->1 hier=tb_skid_buffer_regression.dut
+000418  point: type=toggle comment=in_data[52]:1->0 hier=tb_skid_buffer_regression.dut
+000418  point: type=toggle comment=in_data[53]:0->1 hier=tb_skid_buffer_regression.dut
+000416  point: type=toggle comment=in_data[53]:1->0 hier=tb_skid_buffer_regression.dut
+000432  point: type=toggle comment=in_data[54]:0->1 hier=tb_skid_buffer_regression.dut
+000430  point: type=toggle comment=in_data[54]:1->0 hier=tb_skid_buffer_regression.dut
+000428  point: type=toggle comment=in_data[55]:0->1 hier=tb_skid_buffer_regression.dut
+000426  point: type=toggle comment=in_data[55]:1->0 hier=tb_skid_buffer_regression.dut
+000429  point: type=toggle comment=in_data[56]:0->1 hier=tb_skid_buffer_regression.dut
+000428  point: type=toggle comment=in_data[56]:1->0 hier=tb_skid_buffer_regression.dut
+000435  point: type=toggle comment=in_data[57]:0->1 hier=tb_skid_buffer_regression.dut
+000434  point: type=toggle comment=in_data[57]:1->0 hier=tb_skid_buffer_regression.dut
+000410  point: type=toggle comment=in_data[58]:0->1 hier=tb_skid_buffer_regression.dut
+000410  point: type=toggle comment=in_data[58]:1->0 hier=tb_skid_buffer_regression.dut
+000426  point: type=toggle comment=in_data[59]:0->1 hier=tb_skid_buffer_regression.dut
+000425  point: type=toggle comment=in_data[59]:1->0 hier=tb_skid_buffer_regression.dut
+000421  point: type=toggle comment=in_data[5]:0->1 hier=tb_skid_buffer_regression.dut
+000420  point: type=toggle comment=in_data[5]:1->0 hier=tb_skid_buffer_regression.dut
+000409  point: type=toggle comment=in_data[60]:0->1 hier=tb_skid_buffer_regression.dut
+000408  point: type=toggle comment=in_data[60]:1->0 hier=tb_skid_buffer_regression.dut
+000400  point: type=toggle comment=in_data[61]:0->1 hier=tb_skid_buffer_regression.dut
+000399  point: type=toggle comment=in_data[61]:1->0 hier=tb_skid_buffer_regression.dut
+000411  point: type=toggle comment=in_data[62]:0->1 hier=tb_skid_buffer_regression.dut
+000409  point: type=toggle comment=in_data[62]:1->0 hier=tb_skid_buffer_regression.dut
+000431  point: type=toggle comment=in_data[63]:0->1 hier=tb_skid_buffer_regression.dut
+000429  point: type=toggle comment=in_data[63]:1->0 hier=tb_skid_buffer_regression.dut
+000434  point: type=toggle comment=in_data[6]:0->1 hier=tb_skid_buffer_regression.dut
+000434  point: type=toggle comment=in_data[6]:1->0 hier=tb_skid_buffer_regression.dut
+000412  point: type=toggle comment=in_data[7]:0->1 hier=tb_skid_buffer_regression.dut
+000411  point: type=toggle comment=in_data[7]:1->0 hier=tb_skid_buffer_regression.dut
+000429  point: type=toggle comment=in_data[8]:0->1 hier=tb_skid_buffer_regression.dut
+000427  point: type=toggle comment=in_data[8]:1->0 hier=tb_skid_buffer_regression.dut
+000404  point: type=toggle comment=in_data[9]:0->1 hier=tb_skid_buffer_regression.dut
+000401  point: type=toggle comment=in_data[9]:1->0 hier=tb_skid_buffer_regression.dut
        
            // Output interface
 000155     output logic                  out_valid,
+000155  point: type=toggle comment=out_valid:0->1 hier=tb_skid_buffer_regression.dut
+000155  point: type=toggle comment=out_valid:1->0 hier=tb_skid_buffer_regression.dut
 000715     input  logic                  out_ready,
+000715  point: type=toggle comment=out_ready:0->1 hier=tb_skid_buffer_regression.dut
+000712  point: type=toggle comment=out_ready:1->0 hier=tb_skid_buffer_regression.dut
 000451     output logic [DATA_WIDTH-1:0] out_data
+000417  point: type=toggle comment=out_data[0]:0->1 hier=tb_skid_buffer_regression.dut
+000415  point: type=toggle comment=out_data[0]:1->0 hier=tb_skid_buffer_regression.dut
+000410  point: type=toggle comment=out_data[10]:0->1 hier=tb_skid_buffer_regression.dut
+000407  point: type=toggle comment=out_data[10]:1->0 hier=tb_skid_buffer_regression.dut
+000410  point: type=toggle comment=out_data[11]:0->1 hier=tb_skid_buffer_regression.dut
+000410  point: type=toggle comment=out_data[11]:1->0 hier=tb_skid_buffer_regression.dut
+000411  point: type=toggle comment=out_data[12]:0->1 hier=tb_skid_buffer_regression.dut
+000410  point: type=toggle comment=out_data[12]:1->0 hier=tb_skid_buffer_regression.dut
+000409  point: type=toggle comment=out_data[13]:0->1 hier=tb_skid_buffer_regression.dut
+000409  point: type=toggle comment=out_data[13]:1->0 hier=tb_skid_buffer_regression.dut
+000410  point: type=toggle comment=out_data[14]:0->1 hier=tb_skid_buffer_regression.dut
+000410  point: type=toggle comment=out_data[14]:1->0 hier=tb_skid_buffer_regression.dut
+000432  point: type=toggle comment=out_data[15]:0->1 hier=tb_skid_buffer_regression.dut
+000429  point: type=toggle comment=out_data[15]:1->0 hier=tb_skid_buffer_regression.dut
+000413  point: type=toggle comment=out_data[16]:0->1 hier=tb_skid_buffer_regression.dut
+000411  point: type=toggle comment=out_data[16]:1->0 hier=tb_skid_buffer_regression.dut
+000423  point: type=toggle comment=out_data[17]:0->1 hier=tb_skid_buffer_regression.dut
+000422  point: type=toggle comment=out_data[17]:1->0 hier=tb_skid_buffer_regression.dut
+000421  point: type=toggle comment=out_data[18]:0->1 hier=tb_skid_buffer_regression.dut
+000421  point: type=toggle comment=out_data[18]:1->0 hier=tb_skid_buffer_regression.dut
+000424  point: type=toggle comment=out_data[19]:0->1 hier=tb_skid_buffer_regression.dut
+000421  point: type=toggle comment=out_data[19]:1->0 hier=tb_skid_buffer_regression.dut
+000421  point: type=toggle comment=out_data[1]:0->1 hier=tb_skid_buffer_regression.dut
+000420  point: type=toggle comment=out_data[1]:1->0 hier=tb_skid_buffer_regression.dut
+000418  point: type=toggle comment=out_data[20]:0->1 hier=tb_skid_buffer_regression.dut
+000415  point: type=toggle comment=out_data[20]:1->0 hier=tb_skid_buffer_regression.dut
+000392  point: type=toggle comment=out_data[21]:0->1 hier=tb_skid_buffer_regression.dut
+000390  point: type=toggle comment=out_data[21]:1->0 hier=tb_skid_buffer_regression.dut
+000427  point: type=toggle comment=out_data[22]:0->1 hier=tb_skid_buffer_regression.dut
+000426  point: type=toggle comment=out_data[22]:1->0 hier=tb_skid_buffer_regression.dut
+000410  point: type=toggle comment=out_data[23]:0->1 hier=tb_skid_buffer_regression.dut
+000408  point: type=toggle comment=out_data[23]:1->0 hier=tb_skid_buffer_regression.dut
+000422  point: type=toggle comment=out_data[24]:0->1 hier=tb_skid_buffer_regression.dut
+000420  point: type=toggle comment=out_data[24]:1->0 hier=tb_skid_buffer_regression.dut
+000428  point: type=toggle comment=out_data[25]:0->1 hier=tb_skid_buffer_regression.dut
+000426  point: type=toggle comment=out_data[25]:1->0 hier=tb_skid_buffer_regression.dut
+000451  point: type=toggle comment=out_data[26]:0->1 hier=tb_skid_buffer_regression.dut
+000449  point: type=toggle comment=out_data[26]:1->0 hier=tb_skid_buffer_regression.dut
+000438  point: type=toggle comment=out_data[27]:0->1 hier=tb_skid_buffer_regression.dut
+000437  point: type=toggle comment=out_data[27]:1->0 hier=tb_skid_buffer_regression.dut
+000433  point: type=toggle comment=out_data[28]:0->1 hier=tb_skid_buffer_regression.dut
+000432  point: type=toggle comment=out_data[28]:1->0 hier=tb_skid_buffer_regression.dut
+000408  point: type=toggle comment=out_data[29]:0->1 hier=tb_skid_buffer_regression.dut
+000407  point: type=toggle comment=out_data[29]:1->0 hier=tb_skid_buffer_regression.dut
+000430  point: type=toggle comment=out_data[2]:0->1 hier=tb_skid_buffer_regression.dut
+000429  point: type=toggle comment=out_data[2]:1->0 hier=tb_skid_buffer_regression.dut
+000434  point: type=toggle comment=out_data[30]:0->1 hier=tb_skid_buffer_regression.dut
+000434  point: type=toggle comment=out_data[30]:1->0 hier=tb_skid_buffer_regression.dut
+000431  point: type=toggle comment=out_data[31]:0->1 hier=tb_skid_buffer_regression.dut
+000429  point: type=toggle comment=out_data[31]:1->0 hier=tb_skid_buffer_regression.dut
+000400  point: type=toggle comment=out_data[32]:0->1 hier=tb_skid_buffer_regression.dut
+000398  point: type=toggle comment=out_data[32]:1->0 hier=tb_skid_buffer_regression.dut
+000414  point: type=toggle comment=out_data[33]:0->1 hier=tb_skid_buffer_regression.dut
+000414  point: type=toggle comment=out_data[33]:1->0 hier=tb_skid_buffer_regression.dut
+000433  point: type=toggle comment=out_data[34]:0->1 hier=tb_skid_buffer_regression.dut
+000431  point: type=toggle comment=out_data[34]:1->0 hier=tb_skid_buffer_regression.dut
+000400  point: type=toggle comment=out_data[35]:0->1 hier=tb_skid_buffer_regression.dut
+000398  point: type=toggle comment=out_data[35]:1->0 hier=tb_skid_buffer_regression.dut
+000433  point: type=toggle comment=out_data[36]:0->1 hier=tb_skid_buffer_regression.dut
+000430  point: type=toggle comment=out_data[36]:1->0 hier=tb_skid_buffer_regression.dut
+000422  point: type=toggle comment=out_data[37]:0->1 hier=tb_skid_buffer_regression.dut
+000421  point: type=toggle comment=out_data[37]:1->0 hier=tb_skid_buffer_regression.dut
+000414  point: type=toggle comment=out_data[38]:0->1 hier=tb_skid_buffer_regression.dut
+000413  point: type=toggle comment=out_data[38]:1->0 hier=tb_skid_buffer_regression.dut
+000423  point: type=toggle comment=out_data[39]:0->1 hier=tb_skid_buffer_regression.dut
+000422  point: type=toggle comment=out_data[39]:1->0 hier=tb_skid_buffer_regression.dut
+000430  point: type=toggle comment=out_data[3]:0->1 hier=tb_skid_buffer_regression.dut
+000430  point: type=toggle comment=out_data[3]:1->0 hier=tb_skid_buffer_regression.dut
+000435  point: type=toggle comment=out_data[40]:0->1 hier=tb_skid_buffer_regression.dut
+000434  point: type=toggle comment=out_data[40]:1->0 hier=tb_skid_buffer_regression.dut
+000419  point: type=toggle comment=out_data[41]:0->1 hier=tb_skid_buffer_regression.dut
+000417  point: type=toggle comment=out_data[41]:1->0 hier=tb_skid_buffer_regression.dut
+000435  point: type=toggle comment=out_data[42]:0->1 hier=tb_skid_buffer_regression.dut
+000434  point: type=toggle comment=out_data[42]:1->0 hier=tb_skid_buffer_regression.dut
+000411  point: type=toggle comment=out_data[43]:0->1 hier=tb_skid_buffer_regression.dut
+000410  point: type=toggle comment=out_data[43]:1->0 hier=tb_skid_buffer_regression.dut
+000419  point: type=toggle comment=out_data[44]:0->1 hier=tb_skid_buffer_regression.dut
+000418  point: type=toggle comment=out_data[44]:1->0 hier=tb_skid_buffer_regression.dut
+000438  point: type=toggle comment=out_data[45]:0->1 hier=tb_skid_buffer_regression.dut
+000436  point: type=toggle comment=out_data[45]:1->0 hier=tb_skid_buffer_regression.dut
+000410  point: type=toggle comment=out_data[46]:0->1 hier=tb_skid_buffer_regression.dut
+000408  point: type=toggle comment=out_data[46]:1->0 hier=tb_skid_buffer_regression.dut
+000422  point: type=toggle comment=out_data[47]:0->1 hier=tb_skid_buffer_regression.dut
+000420  point: type=toggle comment=out_data[47]:1->0 hier=tb_skid_buffer_regression.dut
+000431  point: type=toggle comment=out_data[48]:0->1 hier=tb_skid_buffer_regression.dut
+000431  point: type=toggle comment=out_data[48]:1->0 hier=tb_skid_buffer_regression.dut
+000419  point: type=toggle comment=out_data[49]:0->1 hier=tb_skid_buffer_regression.dut
+000417  point: type=toggle comment=out_data[49]:1->0 hier=tb_skid_buffer_regression.dut
+000420  point: type=toggle comment=out_data[4]:0->1 hier=tb_skid_buffer_regression.dut
+000419  point: type=toggle comment=out_data[4]:1->0 hier=tb_skid_buffer_regression.dut
+000408  point: type=toggle comment=out_data[50]:0->1 hier=tb_skid_buffer_regression.dut
+000406  point: type=toggle comment=out_data[50]:1->0 hier=tb_skid_buffer_regression.dut
+000412  point: type=toggle comment=out_data[51]:0->1 hier=tb_skid_buffer_regression.dut
+000410  point: type=toggle comment=out_data[51]:1->0 hier=tb_skid_buffer_regression.dut
+000418  point: type=toggle comment=out_data[52]:0->1 hier=tb_skid_buffer_regression.dut
+000418  point: type=toggle comment=out_data[52]:1->0 hier=tb_skid_buffer_regression.dut
+000418  point: type=toggle comment=out_data[53]:0->1 hier=tb_skid_buffer_regression.dut
+000416  point: type=toggle comment=out_data[53]:1->0 hier=tb_skid_buffer_regression.dut
+000432  point: type=toggle comment=out_data[54]:0->1 hier=tb_skid_buffer_regression.dut
+000430  point: type=toggle comment=out_data[54]:1->0 hier=tb_skid_buffer_regression.dut
+000428  point: type=toggle comment=out_data[55]:0->1 hier=tb_skid_buffer_regression.dut
+000426  point: type=toggle comment=out_data[55]:1->0 hier=tb_skid_buffer_regression.dut
+000429  point: type=toggle comment=out_data[56]:0->1 hier=tb_skid_buffer_regression.dut
+000428  point: type=toggle comment=out_data[56]:1->0 hier=tb_skid_buffer_regression.dut
+000435  point: type=toggle comment=out_data[57]:0->1 hier=tb_skid_buffer_regression.dut
+000434  point: type=toggle comment=out_data[57]:1->0 hier=tb_skid_buffer_regression.dut
+000410  point: type=toggle comment=out_data[58]:0->1 hier=tb_skid_buffer_regression.dut
+000410  point: type=toggle comment=out_data[58]:1->0 hier=tb_skid_buffer_regression.dut
+000426  point: type=toggle comment=out_data[59]:0->1 hier=tb_skid_buffer_regression.dut
+000425  point: type=toggle comment=out_data[59]:1->0 hier=tb_skid_buffer_regression.dut
+000421  point: type=toggle comment=out_data[5]:0->1 hier=tb_skid_buffer_regression.dut
+000420  point: type=toggle comment=out_data[5]:1->0 hier=tb_skid_buffer_regression.dut
+000409  point: type=toggle comment=out_data[60]:0->1 hier=tb_skid_buffer_regression.dut
+000408  point: type=toggle comment=out_data[60]:1->0 hier=tb_skid_buffer_regression.dut
+000400  point: type=toggle comment=out_data[61]:0->1 hier=tb_skid_buffer_regression.dut
+000399  point: type=toggle comment=out_data[61]:1->0 hier=tb_skid_buffer_regression.dut
+000411  point: type=toggle comment=out_data[62]:0->1 hier=tb_skid_buffer_regression.dut
+000409  point: type=toggle comment=out_data[62]:1->0 hier=tb_skid_buffer_regression.dut
+000431  point: type=toggle comment=out_data[63]:0->1 hier=tb_skid_buffer_regression.dut
+000429  point: type=toggle comment=out_data[63]:1->0 hier=tb_skid_buffer_regression.dut
+000434  point: type=toggle comment=out_data[6]:0->1 hier=tb_skid_buffer_regression.dut
+000434  point: type=toggle comment=out_data[6]:1->0 hier=tb_skid_buffer_regression.dut
+000412  point: type=toggle comment=out_data[7]:0->1 hier=tb_skid_buffer_regression.dut
+000411  point: type=toggle comment=out_data[7]:1->0 hier=tb_skid_buffer_regression.dut
+000429  point: type=toggle comment=out_data[8]:0->1 hier=tb_skid_buffer_regression.dut
+000427  point: type=toggle comment=out_data[8]:1->0 hier=tb_skid_buffer_regression.dut
+000404  point: type=toggle comment=out_data[9]:0->1 hier=tb_skid_buffer_regression.dut
+000401  point: type=toggle comment=out_data[9]:1->0 hier=tb_skid_buffer_regression.dut
        );
        
 000451     logic [DATA_WIDTH-1:0] output_reg;
+000417  point: type=toggle comment=output_reg[0]:0->1 hier=tb_skid_buffer_regression.dut
+000415  point: type=toggle comment=output_reg[0]:1->0 hier=tb_skid_buffer_regression.dut
+000410  point: type=toggle comment=output_reg[10]:0->1 hier=tb_skid_buffer_regression.dut
+000407  point: type=toggle comment=output_reg[10]:1->0 hier=tb_skid_buffer_regression.dut
+000410  point: type=toggle comment=output_reg[11]:0->1 hier=tb_skid_buffer_regression.dut
+000410  point: type=toggle comment=output_reg[11]:1->0 hier=tb_skid_buffer_regression.dut
+000411  point: type=toggle comment=output_reg[12]:0->1 hier=tb_skid_buffer_regression.dut
+000410  point: type=toggle comment=output_reg[12]:1->0 hier=tb_skid_buffer_regression.dut
+000409  point: type=toggle comment=output_reg[13]:0->1 hier=tb_skid_buffer_regression.dut
+000409  point: type=toggle comment=output_reg[13]:1->0 hier=tb_skid_buffer_regression.dut
+000410  point: type=toggle comment=output_reg[14]:0->1 hier=tb_skid_buffer_regression.dut
+000410  point: type=toggle comment=output_reg[14]:1->0 hier=tb_skid_buffer_regression.dut
+000432  point: type=toggle comment=output_reg[15]:0->1 hier=tb_skid_buffer_regression.dut
+000429  point: type=toggle comment=output_reg[15]:1->0 hier=tb_skid_buffer_regression.dut
+000413  point: type=toggle comment=output_reg[16]:0->1 hier=tb_skid_buffer_regression.dut
+000411  point: type=toggle comment=output_reg[16]:1->0 hier=tb_skid_buffer_regression.dut
+000423  point: type=toggle comment=output_reg[17]:0->1 hier=tb_skid_buffer_regression.dut
+000422  point: type=toggle comment=output_reg[17]:1->0 hier=tb_skid_buffer_regression.dut
+000421  point: type=toggle comment=output_reg[18]:0->1 hier=tb_skid_buffer_regression.dut
+000421  point: type=toggle comment=output_reg[18]:1->0 hier=tb_skid_buffer_regression.dut
+000424  point: type=toggle comment=output_reg[19]:0->1 hier=tb_skid_buffer_regression.dut
+000421  point: type=toggle comment=output_reg[19]:1->0 hier=tb_skid_buffer_regression.dut
+000421  point: type=toggle comment=output_reg[1]:0->1 hier=tb_skid_buffer_regression.dut
+000420  point: type=toggle comment=output_reg[1]:1->0 hier=tb_skid_buffer_regression.dut
+000418  point: type=toggle comment=output_reg[20]:0->1 hier=tb_skid_buffer_regression.dut
+000415  point: type=toggle comment=output_reg[20]:1->0 hier=tb_skid_buffer_regression.dut
+000392  point: type=toggle comment=output_reg[21]:0->1 hier=tb_skid_buffer_regression.dut
+000390  point: type=toggle comment=output_reg[21]:1->0 hier=tb_skid_buffer_regression.dut
+000427  point: type=toggle comment=output_reg[22]:0->1 hier=tb_skid_buffer_regression.dut
+000426  point: type=toggle comment=output_reg[22]:1->0 hier=tb_skid_buffer_regression.dut
+000410  point: type=toggle comment=output_reg[23]:0->1 hier=tb_skid_buffer_regression.dut
+000408  point: type=toggle comment=output_reg[23]:1->0 hier=tb_skid_buffer_regression.dut
+000422  point: type=toggle comment=output_reg[24]:0->1 hier=tb_skid_buffer_regression.dut
+000420  point: type=toggle comment=output_reg[24]:1->0 hier=tb_skid_buffer_regression.dut
+000428  point: type=toggle comment=output_reg[25]:0->1 hier=tb_skid_buffer_regression.dut
+000426  point: type=toggle comment=output_reg[25]:1->0 hier=tb_skid_buffer_regression.dut
+000451  point: type=toggle comment=output_reg[26]:0->1 hier=tb_skid_buffer_regression.dut
+000449  point: type=toggle comment=output_reg[26]:1->0 hier=tb_skid_buffer_regression.dut
+000438  point: type=toggle comment=output_reg[27]:0->1 hier=tb_skid_buffer_regression.dut
+000437  point: type=toggle comment=output_reg[27]:1->0 hier=tb_skid_buffer_regression.dut
+000433  point: type=toggle comment=output_reg[28]:0->1 hier=tb_skid_buffer_regression.dut
+000432  point: type=toggle comment=output_reg[28]:1->0 hier=tb_skid_buffer_regression.dut
+000408  point: type=toggle comment=output_reg[29]:0->1 hier=tb_skid_buffer_regression.dut
+000407  point: type=toggle comment=output_reg[29]:1->0 hier=tb_skid_buffer_regression.dut
+000430  point: type=toggle comment=output_reg[2]:0->1 hier=tb_skid_buffer_regression.dut
+000429  point: type=toggle comment=output_reg[2]:1->0 hier=tb_skid_buffer_regression.dut
+000434  point: type=toggle comment=output_reg[30]:0->1 hier=tb_skid_buffer_regression.dut
+000434  point: type=toggle comment=output_reg[30]:1->0 hier=tb_skid_buffer_regression.dut
+000431  point: type=toggle comment=output_reg[31]:0->1 hier=tb_skid_buffer_regression.dut
+000429  point: type=toggle comment=output_reg[31]:1->0 hier=tb_skid_buffer_regression.dut
+000400  point: type=toggle comment=output_reg[32]:0->1 hier=tb_skid_buffer_regression.dut
+000398  point: type=toggle comment=output_reg[32]:1->0 hier=tb_skid_buffer_regression.dut
+000414  point: type=toggle comment=output_reg[33]:0->1 hier=tb_skid_buffer_regression.dut
+000414  point: type=toggle comment=output_reg[33]:1->0 hier=tb_skid_buffer_regression.dut
+000433  point: type=toggle comment=output_reg[34]:0->1 hier=tb_skid_buffer_regression.dut
+000431  point: type=toggle comment=output_reg[34]:1->0 hier=tb_skid_buffer_regression.dut
+000400  point: type=toggle comment=output_reg[35]:0->1 hier=tb_skid_buffer_regression.dut
+000398  point: type=toggle comment=output_reg[35]:1->0 hier=tb_skid_buffer_regression.dut
+000433  point: type=toggle comment=output_reg[36]:0->1 hier=tb_skid_buffer_regression.dut
+000430  point: type=toggle comment=output_reg[36]:1->0 hier=tb_skid_buffer_regression.dut
+000422  point: type=toggle comment=output_reg[37]:0->1 hier=tb_skid_buffer_regression.dut
+000421  point: type=toggle comment=output_reg[37]:1->0 hier=tb_skid_buffer_regression.dut
+000414  point: type=toggle comment=output_reg[38]:0->1 hier=tb_skid_buffer_regression.dut
+000413  point: type=toggle comment=output_reg[38]:1->0 hier=tb_skid_buffer_regression.dut
+000423  point: type=toggle comment=output_reg[39]:0->1 hier=tb_skid_buffer_regression.dut
+000422  point: type=toggle comment=output_reg[39]:1->0 hier=tb_skid_buffer_regression.dut
+000430  point: type=toggle comment=output_reg[3]:0->1 hier=tb_skid_buffer_regression.dut
+000430  point: type=toggle comment=output_reg[3]:1->0 hier=tb_skid_buffer_regression.dut
+000435  point: type=toggle comment=output_reg[40]:0->1 hier=tb_skid_buffer_regression.dut
+000434  point: type=toggle comment=output_reg[40]:1->0 hier=tb_skid_buffer_regression.dut
+000419  point: type=toggle comment=output_reg[41]:0->1 hier=tb_skid_buffer_regression.dut
+000417  point: type=toggle comment=output_reg[41]:1->0 hier=tb_skid_buffer_regression.dut
+000435  point: type=toggle comment=output_reg[42]:0->1 hier=tb_skid_buffer_regression.dut
+000434  point: type=toggle comment=output_reg[42]:1->0 hier=tb_skid_buffer_regression.dut
+000411  point: type=toggle comment=output_reg[43]:0->1 hier=tb_skid_buffer_regression.dut
+000410  point: type=toggle comment=output_reg[43]:1->0 hier=tb_skid_buffer_regression.dut
+000419  point: type=toggle comment=output_reg[44]:0->1 hier=tb_skid_buffer_regression.dut
+000418  point: type=toggle comment=output_reg[44]:1->0 hier=tb_skid_buffer_regression.dut
+000438  point: type=toggle comment=output_reg[45]:0->1 hier=tb_skid_buffer_regression.dut
+000436  point: type=toggle comment=output_reg[45]:1->0 hier=tb_skid_buffer_regression.dut
+000410  point: type=toggle comment=output_reg[46]:0->1 hier=tb_skid_buffer_regression.dut
+000408  point: type=toggle comment=output_reg[46]:1->0 hier=tb_skid_buffer_regression.dut
+000422  point: type=toggle comment=output_reg[47]:0->1 hier=tb_skid_buffer_regression.dut
+000420  point: type=toggle comment=output_reg[47]:1->0 hier=tb_skid_buffer_regression.dut
+000431  point: type=toggle comment=output_reg[48]:0->1 hier=tb_skid_buffer_regression.dut
+000431  point: type=toggle comment=output_reg[48]:1->0 hier=tb_skid_buffer_regression.dut
+000419  point: type=toggle comment=output_reg[49]:0->1 hier=tb_skid_buffer_regression.dut
+000417  point: type=toggle comment=output_reg[49]:1->0 hier=tb_skid_buffer_regression.dut
+000420  point: type=toggle comment=output_reg[4]:0->1 hier=tb_skid_buffer_regression.dut
+000419  point: type=toggle comment=output_reg[4]:1->0 hier=tb_skid_buffer_regression.dut
+000408  point: type=toggle comment=output_reg[50]:0->1 hier=tb_skid_buffer_regression.dut
+000406  point: type=toggle comment=output_reg[50]:1->0 hier=tb_skid_buffer_regression.dut
+000412  point: type=toggle comment=output_reg[51]:0->1 hier=tb_skid_buffer_regression.dut
+000410  point: type=toggle comment=output_reg[51]:1->0 hier=tb_skid_buffer_regression.dut
+000418  point: type=toggle comment=output_reg[52]:0->1 hier=tb_skid_buffer_regression.dut
+000418  point: type=toggle comment=output_reg[52]:1->0 hier=tb_skid_buffer_regression.dut
+000418  point: type=toggle comment=output_reg[53]:0->1 hier=tb_skid_buffer_regression.dut
+000416  point: type=toggle comment=output_reg[53]:1->0 hier=tb_skid_buffer_regression.dut
+000432  point: type=toggle comment=output_reg[54]:0->1 hier=tb_skid_buffer_regression.dut
+000430  point: type=toggle comment=output_reg[54]:1->0 hier=tb_skid_buffer_regression.dut
+000428  point: type=toggle comment=output_reg[55]:0->1 hier=tb_skid_buffer_regression.dut
+000426  point: type=toggle comment=output_reg[55]:1->0 hier=tb_skid_buffer_regression.dut
+000429  point: type=toggle comment=output_reg[56]:0->1 hier=tb_skid_buffer_regression.dut
+000428  point: type=toggle comment=output_reg[56]:1->0 hier=tb_skid_buffer_regression.dut
+000435  point: type=toggle comment=output_reg[57]:0->1 hier=tb_skid_buffer_regression.dut
+000434  point: type=toggle comment=output_reg[57]:1->0 hier=tb_skid_buffer_regression.dut
+000410  point: type=toggle comment=output_reg[58]:0->1 hier=tb_skid_buffer_regression.dut
+000410  point: type=toggle comment=output_reg[58]:1->0 hier=tb_skid_buffer_regression.dut
+000426  point: type=toggle comment=output_reg[59]:0->1 hier=tb_skid_buffer_regression.dut
+000425  point: type=toggle comment=output_reg[59]:1->0 hier=tb_skid_buffer_regression.dut
+000421  point: type=toggle comment=output_reg[5]:0->1 hier=tb_skid_buffer_regression.dut
+000420  point: type=toggle comment=output_reg[5]:1->0 hier=tb_skid_buffer_regression.dut
+000409  point: type=toggle comment=output_reg[60]:0->1 hier=tb_skid_buffer_regression.dut
+000408  point: type=toggle comment=output_reg[60]:1->0 hier=tb_skid_buffer_regression.dut
+000400  point: type=toggle comment=output_reg[61]:0->1 hier=tb_skid_buffer_regression.dut
+000399  point: type=toggle comment=output_reg[61]:1->0 hier=tb_skid_buffer_regression.dut
+000411  point: type=toggle comment=output_reg[62]:0->1 hier=tb_skid_buffer_regression.dut
+000409  point: type=toggle comment=output_reg[62]:1->0 hier=tb_skid_buffer_regression.dut
+000431  point: type=toggle comment=output_reg[63]:0->1 hier=tb_skid_buffer_regression.dut
+000429  point: type=toggle comment=output_reg[63]:1->0 hier=tb_skid_buffer_regression.dut
+000434  point: type=toggle comment=output_reg[6]:0->1 hier=tb_skid_buffer_regression.dut
+000434  point: type=toggle comment=output_reg[6]:1->0 hier=tb_skid_buffer_regression.dut
+000412  point: type=toggle comment=output_reg[7]:0->1 hier=tb_skid_buffer_regression.dut
+000411  point: type=toggle comment=output_reg[7]:1->0 hier=tb_skid_buffer_regression.dut
+000429  point: type=toggle comment=output_reg[8]:0->1 hier=tb_skid_buffer_regression.dut
+000427  point: type=toggle comment=output_reg[8]:1->0 hier=tb_skid_buffer_regression.dut
+000404  point: type=toggle comment=output_reg[9]:0->1 hier=tb_skid_buffer_regression.dut
+000401  point: type=toggle comment=output_reg[9]:1->0 hier=tb_skid_buffer_regression.dut
 000178     logic [DATA_WIDTH-1:0] skid_reg;
+000148  point: type=toggle comment=skid_reg[0]:0->1 hier=tb_skid_buffer_regression.dut
+000147  point: type=toggle comment=skid_reg[0]:1->0 hier=tb_skid_buffer_regression.dut
+000149  point: type=toggle comment=skid_reg[10]:0->1 hier=tb_skid_buffer_regression.dut
+000146  point: type=toggle comment=skid_reg[10]:1->0 hier=tb_skid_buffer_regression.dut
+000141  point: type=toggle comment=skid_reg[11]:0->1 hier=tb_skid_buffer_regression.dut
+000141  point: type=toggle comment=skid_reg[11]:1->0 hier=tb_skid_buffer_regression.dut
+000156  point: type=toggle comment=skid_reg[12]:0->1 hier=tb_skid_buffer_regression.dut
+000155  point: type=toggle comment=skid_reg[12]:1->0 hier=tb_skid_buffer_regression.dut
+000150  point: type=toggle comment=skid_reg[13]:0->1 hier=tb_skid_buffer_regression.dut
+000149  point: type=toggle comment=skid_reg[13]:1->0 hier=tb_skid_buffer_regression.dut
+000150  point: type=toggle comment=skid_reg[14]:0->1 hier=tb_skid_buffer_regression.dut
+000149  point: type=toggle comment=skid_reg[14]:1->0 hier=tb_skid_buffer_regression.dut
+000158  point: type=toggle comment=skid_reg[15]:0->1 hier=tb_skid_buffer_regression.dut
+000155  point: type=toggle comment=skid_reg[15]:1->0 hier=tb_skid_buffer_regression.dut
+000149  point: type=toggle comment=skid_reg[16]:0->1 hier=tb_skid_buffer_regression.dut
+000147  point: type=toggle comment=skid_reg[16]:1->0 hier=tb_skid_buffer_regression.dut
+000148  point: type=toggle comment=skid_reg[17]:0->1 hier=tb_skid_buffer_regression.dut
+000147  point: type=toggle comment=skid_reg[17]:1->0 hier=tb_skid_buffer_regression.dut
+000154  point: type=toggle comment=skid_reg[18]:0->1 hier=tb_skid_buffer_regression.dut
+000154  point: type=toggle comment=skid_reg[18]:1->0 hier=tb_skid_buffer_regression.dut
+000154  point: type=toggle comment=skid_reg[19]:0->1 hier=tb_skid_buffer_regression.dut
+000151  point: type=toggle comment=skid_reg[19]:1->0 hier=tb_skid_buffer_regression.dut
+000157  point: type=toggle comment=skid_reg[1]:0->1 hier=tb_skid_buffer_regression.dut
+000155  point: type=toggle comment=skid_reg[1]:1->0 hier=tb_skid_buffer_regression.dut
+000148  point: type=toggle comment=skid_reg[20]:0->1 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=skid_reg[20]:1->0 hier=tb_skid_buffer_regression.dut
+000154  point: type=toggle comment=skid_reg[21]:0->1 hier=tb_skid_buffer_regression.dut
+000152  point: type=toggle comment=skid_reg[21]:1->0 hier=tb_skid_buffer_regression.dut
+000163  point: type=toggle comment=skid_reg[22]:0->1 hier=tb_skid_buffer_regression.dut
+000162  point: type=toggle comment=skid_reg[22]:1->0 hier=tb_skid_buffer_regression.dut
+000149  point: type=toggle comment=skid_reg[23]:0->1 hier=tb_skid_buffer_regression.dut
+000148  point: type=toggle comment=skid_reg[23]:1->0 hier=tb_skid_buffer_regression.dut
+000150  point: type=toggle comment=skid_reg[24]:0->1 hier=tb_skid_buffer_regression.dut
+000147  point: type=toggle comment=skid_reg[24]:1->0 hier=tb_skid_buffer_regression.dut
+000152  point: type=toggle comment=skid_reg[25]:0->1 hier=tb_skid_buffer_regression.dut
+000150  point: type=toggle comment=skid_reg[25]:1->0 hier=tb_skid_buffer_regression.dut
+000165  point: type=toggle comment=skid_reg[26]:0->1 hier=tb_skid_buffer_regression.dut
+000163  point: type=toggle comment=skid_reg[26]:1->0 hier=tb_skid_buffer_regression.dut
+000151  point: type=toggle comment=skid_reg[27]:0->1 hier=tb_skid_buffer_regression.dut
+000150  point: type=toggle comment=skid_reg[27]:1->0 hier=tb_skid_buffer_regression.dut
+000158  point: type=toggle comment=skid_reg[28]:0->1 hier=tb_skid_buffer_regression.dut
+000158  point: type=toggle comment=skid_reg[28]:1->0 hier=tb_skid_buffer_regression.dut
+000161  point: type=toggle comment=skid_reg[29]:0->1 hier=tb_skid_buffer_regression.dut
+000161  point: type=toggle comment=skid_reg[29]:1->0 hier=tb_skid_buffer_regression.dut
+000156  point: type=toggle comment=skid_reg[2]:0->1 hier=tb_skid_buffer_regression.dut
+000154  point: type=toggle comment=skid_reg[2]:1->0 hier=tb_skid_buffer_regression.dut
+000153  point: type=toggle comment=skid_reg[30]:0->1 hier=tb_skid_buffer_regression.dut
+000153  point: type=toggle comment=skid_reg[30]:1->0 hier=tb_skid_buffer_regression.dut
+000151  point: type=toggle comment=skid_reg[31]:0->1 hier=tb_skid_buffer_regression.dut
+000149  point: type=toggle comment=skid_reg[31]:1->0 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=skid_reg[32]:0->1 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=skid_reg[32]:1->0 hier=tb_skid_buffer_regression.dut
+000148  point: type=toggle comment=skid_reg[33]:0->1 hier=tb_skid_buffer_regression.dut
+000148  point: type=toggle comment=skid_reg[33]:1->0 hier=tb_skid_buffer_regression.dut
+000159  point: type=toggle comment=skid_reg[34]:0->1 hier=tb_skid_buffer_regression.dut
+000157  point: type=toggle comment=skid_reg[34]:1->0 hier=tb_skid_buffer_regression.dut
+000158  point: type=toggle comment=skid_reg[35]:0->1 hier=tb_skid_buffer_regression.dut
+000156  point: type=toggle comment=skid_reg[35]:1->0 hier=tb_skid_buffer_regression.dut
+000159  point: type=toggle comment=skid_reg[36]:0->1 hier=tb_skid_buffer_regression.dut
+000157  point: type=toggle comment=skid_reg[36]:1->0 hier=tb_skid_buffer_regression.dut
+000178  point: type=toggle comment=skid_reg[37]:0->1 hier=tb_skid_buffer_regression.dut
+000177  point: type=toggle comment=skid_reg[37]:1->0 hier=tb_skid_buffer_regression.dut
+000154  point: type=toggle comment=skid_reg[38]:0->1 hier=tb_skid_buffer_regression.dut
+000153  point: type=toggle comment=skid_reg[38]:1->0 hier=tb_skid_buffer_regression.dut
+000155  point: type=toggle comment=skid_reg[39]:0->1 hier=tb_skid_buffer_regression.dut
+000154  point: type=toggle comment=skid_reg[39]:1->0 hier=tb_skid_buffer_regression.dut
+000150  point: type=toggle comment=skid_reg[3]:0->1 hier=tb_skid_buffer_regression.dut
+000149  point: type=toggle comment=skid_reg[3]:1->0 hier=tb_skid_buffer_regression.dut
+000164  point: type=toggle comment=skid_reg[40]:0->1 hier=tb_skid_buffer_regression.dut
+000163  point: type=toggle comment=skid_reg[40]:1->0 hier=tb_skid_buffer_regression.dut
+000153  point: type=toggle comment=skid_reg[41]:0->1 hier=tb_skid_buffer_regression.dut
+000152  point: type=toggle comment=skid_reg[41]:1->0 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=skid_reg[42]:0->1 hier=tb_skid_buffer_regression.dut
+000141  point: type=toggle comment=skid_reg[42]:1->0 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=skid_reg[43]:0->1 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=skid_reg[43]:1->0 hier=tb_skid_buffer_regression.dut
+000152  point: type=toggle comment=skid_reg[44]:0->1 hier=tb_skid_buffer_regression.dut
+000150  point: type=toggle comment=skid_reg[44]:1->0 hier=tb_skid_buffer_regression.dut
+000155  point: type=toggle comment=skid_reg[45]:0->1 hier=tb_skid_buffer_regression.dut
+000153  point: type=toggle comment=skid_reg[45]:1->0 hier=tb_skid_buffer_regression.dut
+000147  point: type=toggle comment=skid_reg[46]:0->1 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=skid_reg[46]:1->0 hier=tb_skid_buffer_regression.dut
+000153  point: type=toggle comment=skid_reg[47]:0->1 hier=tb_skid_buffer_regression.dut
+000151  point: type=toggle comment=skid_reg[47]:1->0 hier=tb_skid_buffer_regression.dut
+000149  point: type=toggle comment=skid_reg[48]:0->1 hier=tb_skid_buffer_regression.dut
+000149  point: type=toggle comment=skid_reg[48]:1->0 hier=tb_skid_buffer_regression.dut
+000149  point: type=toggle comment=skid_reg[49]:0->1 hier=tb_skid_buffer_regression.dut
+000147  point: type=toggle comment=skid_reg[49]:1->0 hier=tb_skid_buffer_regression.dut
+000161  point: type=toggle comment=skid_reg[4]:0->1 hier=tb_skid_buffer_regression.dut
+000159  point: type=toggle comment=skid_reg[4]:1->0 hier=tb_skid_buffer_regression.dut
+000148  point: type=toggle comment=skid_reg[50]:0->1 hier=tb_skid_buffer_regression.dut
+000147  point: type=toggle comment=skid_reg[50]:1->0 hier=tb_skid_buffer_regression.dut
+000160  point: type=toggle comment=skid_reg[51]:0->1 hier=tb_skid_buffer_regression.dut
+000159  point: type=toggle comment=skid_reg[51]:1->0 hier=tb_skid_buffer_regression.dut
+000154  point: type=toggle comment=skid_reg[52]:0->1 hier=tb_skid_buffer_regression.dut
+000154  point: type=toggle comment=skid_reg[52]:1->0 hier=tb_skid_buffer_regression.dut
+000149  point: type=toggle comment=skid_reg[53]:0->1 hier=tb_skid_buffer_regression.dut
+000148  point: type=toggle comment=skid_reg[53]:1->0 hier=tb_skid_buffer_regression.dut
+000159  point: type=toggle comment=skid_reg[54]:0->1 hier=tb_skid_buffer_regression.dut
+000157  point: type=toggle comment=skid_reg[54]:1->0 hier=tb_skid_buffer_regression.dut
+000155  point: type=toggle comment=skid_reg[55]:0->1 hier=tb_skid_buffer_regression.dut
+000153  point: type=toggle comment=skid_reg[55]:1->0 hier=tb_skid_buffer_regression.dut
+000151  point: type=toggle comment=skid_reg[56]:0->1 hier=tb_skid_buffer_regression.dut
+000150  point: type=toggle comment=skid_reg[56]:1->0 hier=tb_skid_buffer_regression.dut
+000153  point: type=toggle comment=skid_reg[57]:0->1 hier=tb_skid_buffer_regression.dut
+000151  point: type=toggle comment=skid_reg[57]:1->0 hier=tb_skid_buffer_regression.dut
+000141  point: type=toggle comment=skid_reg[58]:0->1 hier=tb_skid_buffer_regression.dut
+000140  point: type=toggle comment=skid_reg[58]:1->0 hier=tb_skid_buffer_regression.dut
+000161  point: type=toggle comment=skid_reg[59]:0->1 hier=tb_skid_buffer_regression.dut
+000160  point: type=toggle comment=skid_reg[59]:1->0 hier=tb_skid_buffer_regression.dut
+000157  point: type=toggle comment=skid_reg[5]:0->1 hier=tb_skid_buffer_regression.dut
+000155  point: type=toggle comment=skid_reg[5]:1->0 hier=tb_skid_buffer_regression.dut
+000155  point: type=toggle comment=skid_reg[60]:0->1 hier=tb_skid_buffer_regression.dut
+000154  point: type=toggle comment=skid_reg[60]:1->0 hier=tb_skid_buffer_regression.dut
+000151  point: type=toggle comment=skid_reg[61]:0->1 hier=tb_skid_buffer_regression.dut
+000150  point: type=toggle comment=skid_reg[61]:1->0 hier=tb_skid_buffer_regression.dut
+000143  point: type=toggle comment=skid_reg[62]:0->1 hier=tb_skid_buffer_regression.dut
+000141  point: type=toggle comment=skid_reg[62]:1->0 hier=tb_skid_buffer_regression.dut
+000146  point: type=toggle comment=skid_reg[63]:0->1 hier=tb_skid_buffer_regression.dut
+000145  point: type=toggle comment=skid_reg[63]:1->0 hier=tb_skid_buffer_regression.dut
+000153  point: type=toggle comment=skid_reg[6]:0->1 hier=tb_skid_buffer_regression.dut
+000152  point: type=toggle comment=skid_reg[6]:1->0 hier=tb_skid_buffer_regression.dut
+000157  point: type=toggle comment=skid_reg[7]:0->1 hier=tb_skid_buffer_regression.dut
+000155  point: type=toggle comment=skid_reg[7]:1->0 hier=tb_skid_buffer_regression.dut
+000162  point: type=toggle comment=skid_reg[8]:0->1 hier=tb_skid_buffer_regression.dut
+000160  point: type=toggle comment=skid_reg[8]:1->0 hier=tb_skid_buffer_regression.dut
+000152  point: type=toggle comment=skid_reg[9]:0->1 hier=tb_skid_buffer_regression.dut
+000150  point: type=toggle comment=skid_reg[9]:1->0 hier=tb_skid_buffer_regression.dut
        
 000831     logic push;
+000831  point: type=toggle comment=push:0->1 hier=tb_skid_buffer_regression.dut
+000831  point: type=toggle comment=push:1->0 hier=tb_skid_buffer_regression.dut
 000808     logic pop;
+000808  point: type=toggle comment=pop:0->1 hier=tb_skid_buffer_regression.dut
+000808  point: type=toggle comment=pop:1->0 hier=tb_skid_buffer_regression.dut
        
            typedef enum logic [1:0]{
                EMPTY = 2'b00,
                BUSY = 2'b01,
                FULL = 2'b10
            } state_t;
        
 000766     state_t current_state;
+000766  point: type=toggle comment=current_state[0]:0->1 hier=tb_skid_buffer_regression.dut
+000766  point: type=toggle comment=current_state[0]:1->0 hier=tb_skid_buffer_regression.dut
+000611  point: type=toggle comment=current_state[1]:0->1 hier=tb_skid_buffer_regression.dut
+000611  point: type=toggle comment=current_state[1]:1->0 hier=tb_skid_buffer_regression.dut
 000830     state_t next_state;
+000830  point: type=toggle comment=next_state[0]:0->1 hier=tb_skid_buffer_regression.dut
+000830  point: type=toggle comment=next_state[0]:1->0 hier=tb_skid_buffer_regression.dut
+000643  point: type=toggle comment=next_state[1]:0->1 hier=tb_skid_buffer_regression.dut
+000643  point: type=toggle comment=next_state[1]:1->0 hier=tb_skid_buffer_regression.dut
        
 016021     assign in_ready = rst_n && (current_state != FULL);
+008192  point: type=expr comment=((current_state != FULL)==0) => 0 hier=tb_skid_buffer_regression.dut
+000081  point: type=expr comment=(rst_n==0) => 0 hier=tb_skid_buffer_regression.dut
+016021  point: type=expr comment=(rst_n==1 && (current_state != FULL)==1) => 1 hier=tb_skid_buffer_regression.dut
 022512     assign out_valid = rst_n && (current_state != EMPTY);
+001782  point: type=expr comment=((current_state != EMPTY)==0) => 0 hier=tb_skid_buffer_regression.dut
+000081  point: type=expr comment=(rst_n==0) => 0 hier=tb_skid_buffer_regression.dut
+022512  point: type=expr comment=(rst_n==1 && (current_state != EMPTY)==1) => 1 hier=tb_skid_buffer_regression.dut
            assign out_data = output_reg;
 013160     assign push = in_ready && in_valid;
+008273  point: type=expr comment=(in_ready==0) => 0 hier=tb_skid_buffer_regression.dut
+013160  point: type=expr comment=(in_ready==1 && in_valid==1) => 1 hier=tb_skid_buffer_regression.dut
+003726  point: type=expr comment=(in_valid==0) => 0 hier=tb_skid_buffer_regression.dut
 013260     assign pop = out_ready && out_valid;
+009657  point: type=expr comment=(out_ready==0) => 0 hier=tb_skid_buffer_regression.dut
+013260  point: type=expr comment=(out_ready==1 && out_valid==1) => 1 hier=tb_skid_buffer_regression.dut
+001782  point: type=expr comment=(out_valid==0) => 0 hier=tb_skid_buffer_regression.dut
        
        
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
        
 001782             EMPTY: begin
+001782  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+001782  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 001162                 if (push)
+000620  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+000620  point: type=line comment=if hier=tb_skid_buffer_regression.dut
+001162  point: type=branch comment=else hier=tb_skid_buffer_regression.dut
+001162  point: type=line comment=else hier=tb_skid_buffer_regression.dut
 000620                     next_state = BUSY;
+000620  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+000620  point: type=line comment=if hier=tb_skid_buffer_regression.dut
        
                    end
        
        
 014320             BUSY: begin
+014320  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+014320  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 014320                 case ({push, pop})
+014320  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+014320  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 000864                     2'b00: next_state = BUSY;
+000864  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000864  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 000916                     2'b01: next_state = EMPTY;
+000916  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000916  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 002640                     2'b10: next_state = FULL;
+002640  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+002640  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 009900                     2'b11: next_state = BUSY;
+009900  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+009900  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
%000000                     default: next_state = BUSY;
-000000  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
-000000  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
                        endcase
        
                    end
        
        
 008192             FULL: begin
+008192  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+008192  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 005748                 if (pop)
+002444  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+002444  point: type=line comment=if hier=tb_skid_buffer_regression.dut
+005748  point: type=branch comment=else hier=tb_skid_buffer_regression.dut
+005748  point: type=line comment=else hier=tb_skid_buffer_regression.dut
 002444                     next_state = BUSY;
+002444  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+002444  point: type=line comment=if hier=tb_skid_buffer_regression.dut
        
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
+000155  point: type=fsm_arc comment=tb_skid_buffer_regression.dut.current_state::EMPTY->BUSY hier=tb_skid_buffer_regression.dut
+000611  point: type=fsm_arc comment=tb_skid_buffer_regression.dut.current_state::FULL->BUSY hier=tb_skid_buffer_regression.dut
+000766  point: type=fsm_state comment=tb_skid_buffer_regression.dut.current_state::BUSY hier=tb_skid_buffer_regression.dut
+000158  point: type=fsm_state comment=tb_skid_buffer_regression.dut.current_state::EMPTY hier=tb_skid_buffer_regression.dut
+000611  point: type=fsm_state comment=tb_skid_buffer_regression.dut.current_state::FULL hier=tb_skid_buffer_regression.dut
        // [FSM coverage]
 000155        // [fsm_arc tb_skid_buffer_regression.dut.current_state::EMPTY->BUSY]
 000611        // [fsm_arc tb_skid_buffer_regression.dut.current_state::FULL->BUSY]
 000766        // [fsm_state tb_skid_buffer_regression.dut.current_state::BUSY]
 000158        // [fsm_state tb_skid_buffer_regression.dut.current_state::EMPTY]
 000611        // [fsm_state tb_skid_buffer_regression.dut.current_state::FULL]
        
 000213                 EMPTY: begin
+000213  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000213  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 000155                     if (push)
+000155  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+000155  point: type=line comment=if hier=tb_skid_buffer_regression.dut
+000058  point: type=branch comment=else hier=tb_skid_buffer_regression.dut
+000058  point: type=line comment=else hier=tb_skid_buffer_regression.dut
 000155                         output_reg <= in_data;
+000155  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+000155  point: type=line comment=if hier=tb_skid_buffer_regression.dut
        
                        end
        
        
 001790                 BUSY: begin
+001790  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+001790  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 001790                     case ({push, pop})
+001790  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+001790  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 000611                         2'b10: begin
+000611  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000611  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 000611                             skid_reg <= in_data;
+000611  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000611  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
                                    `ifdef FAULT_DATA_HOLD
                                        output_reg <= in_data;
                                    `endif
        
                                end
        
        
 000916                         2'b11: begin
+000916  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000916  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 000916                             output_reg <= in_data;
+000916  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000916  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
                                end
        
        
 000263                         default: begin
+000263  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+000263  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
                                    // Retain existing register values.
        
                                end
        
                            endcase
        
                        end
        
        
 001024                 FULL: begin
+001024  point: type=branch comment=case hier=tb_skid_buffer_regression.dut
+001024  point: type=line comment=case hier=tb_skid_buffer_regression.dut
        
 000611                     if (pop)
+000611  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+000611  point: type=line comment=if hier=tb_skid_buffer_regression.dut
+000413  point: type=branch comment=else hier=tb_skid_buffer_regression.dut
+000413  point: type=line comment=else hier=tb_skid_buffer_regression.dut
 000611                         output_reg <= skid_reg;
+000611  point: type=branch comment=if hier=tb_skid_buffer_regression.dut
+000611  point: type=line comment=if hier=tb_skid_buffer_regression.dut
        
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
        
