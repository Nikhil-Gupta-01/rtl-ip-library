//      // verilator_coverage annotation
        `timescale 1ns/1ps
        `default_nettype none
        
        
        module sync_fifo #(
            parameter integer DATA_WIDTH = 8,
            parameter integer FIFO_DEPTH = 16
        )(
 001123     input  logic                         clk,
+001123  point: type=toggle comment=clk:0->1 hier=tb_sync_fifo_regression.dut
+001122  point: type=toggle comment=clk:1->0 hier=tb_sync_fifo_regression.dut
 000002     input  logic                         rst_n,
+000002  point: type=toggle comment=rst_n:0->1 hier=tb_sync_fifo_regression.dut
+000001  point: type=toggle comment=rst_n:1->0 hier=tb_sync_fifo_regression.dut
        
 000244     input  logic                         wr_en,
+000244  point: type=toggle comment=wr_en:0->1 hier=tb_sync_fifo_regression.dut
+000244  point: type=toggle comment=wr_en:1->0 hier=tb_sync_fifo_regression.dut
 000255     input  logic                         rd_en,
+000255  point: type=toggle comment=rd_en:0->1 hier=tb_sync_fifo_regression.dut
+000255  point: type=toggle comment=rd_en:1->0 hier=tb_sync_fifo_regression.dut
 000291     input  logic [DATA_WIDTH-1:0]        data_in,
+000276  point: type=toggle comment=data_in[0]:0->1 hier=tb_sync_fifo_regression.dut
+000276  point: type=toggle comment=data_in[0]:1->0 hier=tb_sync_fifo_regression.dut
+000277  point: type=toggle comment=data_in[1]:0->1 hier=tb_sync_fifo_regression.dut
+000277  point: type=toggle comment=data_in[1]:1->0 hier=tb_sync_fifo_regression.dut
+000291  point: type=toggle comment=data_in[2]:0->1 hier=tb_sync_fifo_regression.dut
+000291  point: type=toggle comment=data_in[2]:1->0 hier=tb_sync_fifo_regression.dut
+000270  point: type=toggle comment=data_in[3]:0->1 hier=tb_sync_fifo_regression.dut
+000270  point: type=toggle comment=data_in[3]:1->0 hier=tb_sync_fifo_regression.dut
+000272  point: type=toggle comment=data_in[4]:0->1 hier=tb_sync_fifo_regression.dut
+000272  point: type=toggle comment=data_in[4]:1->0 hier=tb_sync_fifo_regression.dut
+000243  point: type=toggle comment=data_in[5]:0->1 hier=tb_sync_fifo_regression.dut
+000243  point: type=toggle comment=data_in[5]:1->0 hier=tb_sync_fifo_regression.dut
+000257  point: type=toggle comment=data_in[6]:0->1 hier=tb_sync_fifo_regression.dut
+000257  point: type=toggle comment=data_in[6]:1->0 hier=tb_sync_fifo_regression.dut
+000247  point: type=toggle comment=data_in[7]:0->1 hier=tb_sync_fifo_regression.dut
+000247  point: type=toggle comment=data_in[7]:1->0 hier=tb_sync_fifo_regression.dut
        
 000113     output logic [DATA_WIDTH-1:0]        data_out,
+000113  point: type=toggle comment=data_out[0]:0->1 hier=tb_sync_fifo_regression.dut
+000112  point: type=toggle comment=data_out[0]:1->0 hier=tb_sync_fifo_regression.dut
+000111  point: type=toggle comment=data_out[1]:0->1 hier=tb_sync_fifo_regression.dut
+000110  point: type=toggle comment=data_out[1]:1->0 hier=tb_sync_fifo_regression.dut
+000100  point: type=toggle comment=data_out[2]:0->1 hier=tb_sync_fifo_regression.dut
+000100  point: type=toggle comment=data_out[2]:1->0 hier=tb_sync_fifo_regression.dut
+000091  point: type=toggle comment=data_out[3]:0->1 hier=tb_sync_fifo_regression.dut
+000090  point: type=toggle comment=data_out[3]:1->0 hier=tb_sync_fifo_regression.dut
+000088  point: type=toggle comment=data_out[4]:0->1 hier=tb_sync_fifo_regression.dut
+000087  point: type=toggle comment=data_out[4]:1->0 hier=tb_sync_fifo_regression.dut
+000086  point: type=toggle comment=data_out[5]:0->1 hier=tb_sync_fifo_regression.dut
+000086  point: type=toggle comment=data_out[5]:1->0 hier=tb_sync_fifo_regression.dut
+000093  point: type=toggle comment=data_out[6]:0->1 hier=tb_sync_fifo_regression.dut
+000093  point: type=toggle comment=data_out[6]:1->0 hier=tb_sync_fifo_regression.dut
+000094  point: type=toggle comment=data_out[7]:0->1 hier=tb_sync_fifo_regression.dut
+000093  point: type=toggle comment=data_out[7]:1->0 hier=tb_sync_fifo_regression.dut
 000061     output logic                         full,
+000061  point: type=toggle comment=full:0->1 hier=tb_sync_fifo_regression.dut
+000061  point: type=toggle comment=full:1->0 hier=tb_sync_fifo_regression.dut
 000104     output logic                         empty,
+000104  point: type=toggle comment=empty:0->1 hier=tb_sync_fifo_regression.dut
+000103  point: type=toggle comment=empty:1->0 hier=tb_sync_fifo_regression.dut
 000253     output logic                         rd_valid,
+000253  point: type=toggle comment=rd_valid:0->1 hier=tb_sync_fifo_regression.dut
+000253  point: type=toggle comment=rd_valid:1->0 hier=tb_sync_fifo_regression.dut
 000334     output logic [$clog2(FIFO_DEPTH):0]  occupancy
+000334  point: type=toggle comment=occupancy[0]:0->1 hier=tb_sync_fifo_regression.dut
+000334  point: type=toggle comment=occupancy[0]:1->0 hier=tb_sync_fifo_regression.dut
+000154  point: type=toggle comment=occupancy[1]:0->1 hier=tb_sync_fifo_regression.dut
+000154  point: type=toggle comment=occupancy[1]:1->0 hier=tb_sync_fifo_regression.dut
+000093  point: type=toggle comment=occupancy[2]:0->1 hier=tb_sync_fifo_regression.dut
+000093  point: type=toggle comment=occupancy[2]:1->0 hier=tb_sync_fifo_regression.dut
+000067  point: type=toggle comment=occupancy[3]:0->1 hier=tb_sync_fifo_regression.dut
+000067  point: type=toggle comment=occupancy[3]:1->0 hier=tb_sync_fifo_regression.dut
+000061  point: type=toggle comment=occupancy[4]:0->1 hier=tb_sync_fifo_regression.dut
+000061  point: type=toggle comment=occupancy[4]:1->0 hier=tb_sync_fifo_regression.dut
        );
        
            localparam integer ADDR_WIDTH = (FIFO_DEPTH >= 2) ? $clog2(FIFO_DEPTH) : 1;
            localparam integer PTR_WIDTH  = ADDR_WIDTH + 1;
        
 000009     logic [DATA_WIDTH-1:0] memory [0:FIFO_DEPTH-1];
+000006  point: type=toggle comment=memory[0][0]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[0][0]:1->0 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[0][1]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[0][1]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[0][2]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[0][2]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[0][3]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[0][3]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[0][4]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[0][4]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[0][5]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[0][5]:1->0 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[0][6]:0->1 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[0][6]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[0][7]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[0][7]:1->0 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[10][0]:0->1 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[10][0]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[10][1]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[10][1]:1->0 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[10][2]:0->1 hier=tb_sync_fifo_regression.dut
+000004  point: type=toggle comment=memory[10][2]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[10][3]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[10][3]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[10][4]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[10][4]:1->0 hier=tb_sync_fifo_regression.dut
+000003  point: type=toggle comment=memory[10][5]:0->1 hier=tb_sync_fifo_regression.dut
+000002  point: type=toggle comment=memory[10][5]:1->0 hier=tb_sync_fifo_regression.dut
+000004  point: type=toggle comment=memory[10][6]:0->1 hier=tb_sync_fifo_regression.dut
+000003  point: type=toggle comment=memory[10][6]:1->0 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[10][7]:0->1 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[10][7]:1->0 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[11][0]:0->1 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[11][0]:1->0 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[11][1]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[11][1]:1->0 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[11][2]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[11][2]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[11][3]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[11][3]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[11][4]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[11][4]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[11][5]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[11][5]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[11][6]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[11][6]:1->0 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[11][7]:0->1 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[11][7]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[12][0]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[12][0]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[12][1]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[12][1]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[12][2]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[12][2]:1->0 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[12][3]:0->1 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[12][3]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[12][4]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[12][4]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[12][5]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[12][5]:1->0 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[12][6]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[12][6]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[12][7]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[12][7]:1->0 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[13][0]:0->1 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[13][0]:1->0 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[13][1]:0->1 hier=tb_sync_fifo_regression.dut
+000004  point: type=toggle comment=memory[13][1]:1->0 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[13][2]:0->1 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[13][2]:1->0 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[13][3]:0->1 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[13][3]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[13][4]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[13][4]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[13][5]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[13][5]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[13][6]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[13][6]:1->0 hier=tb_sync_fifo_regression.dut
+000004  point: type=toggle comment=memory[13][7]:0->1 hier=tb_sync_fifo_regression.dut
+000004  point: type=toggle comment=memory[13][7]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[14][0]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[14][0]:1->0 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[14][1]:0->1 hier=tb_sync_fifo_regression.dut
+000004  point: type=toggle comment=memory[14][1]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[14][2]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[14][2]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[14][3]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[14][3]:1->0 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[14][4]:0->1 hier=tb_sync_fifo_regression.dut
+000004  point: type=toggle comment=memory[14][4]:1->0 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[14][5]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[14][5]:1->0 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[14][6]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[14][6]:1->0 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[14][7]:0->1 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[14][7]:1->0 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[15][0]:0->1 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[15][0]:1->0 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[15][1]:0->1 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[15][1]:1->0 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[15][2]:0->1 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[15][2]:1->0 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[15][3]:0->1 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[15][3]:1->0 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[15][4]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[15][4]:1->0 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[15][5]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[15][5]:1->0 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[15][6]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[15][6]:1->0 hier=tb_sync_fifo_regression.dut
+000004  point: type=toggle comment=memory[15][7]:0->1 hier=tb_sync_fifo_regression.dut
+000003  point: type=toggle comment=memory[15][7]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[1][0]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[1][0]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[1][1]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[1][1]:1->0 hier=tb_sync_fifo_regression.dut
+000004  point: type=toggle comment=memory[1][2]:0->1 hier=tb_sync_fifo_regression.dut
+000004  point: type=toggle comment=memory[1][2]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[1][3]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[1][3]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[1][4]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[1][4]:1->0 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[1][5]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[1][5]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[1][6]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[1][6]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[1][7]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[1][7]:1->0 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[2][0]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[2][0]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[2][1]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[2][1]:1->0 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[2][2]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[2][2]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[2][3]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[2][3]:1->0 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[2][4]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[2][4]:1->0 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[2][5]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[2][5]:1->0 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[2][6]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[2][6]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[2][7]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[2][7]:1->0 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[3][0]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[3][0]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[3][1]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[3][1]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[3][2]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[3][2]:1->0 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[3][3]:0->1 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[3][3]:1->0 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[3][4]:0->1 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[3][4]:1->0 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[3][5]:0->1 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[3][5]:1->0 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[3][6]:0->1 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[3][6]:1->0 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[3][7]:0->1 hier=tb_sync_fifo_regression.dut
+000004  point: type=toggle comment=memory[3][7]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[4][0]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[4][0]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[4][1]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[4][1]:1->0 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[4][2]:0->1 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[4][2]:1->0 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[4][3]:0->1 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[4][3]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[4][4]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[4][4]:1->0 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[4][5]:0->1 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[4][5]:1->0 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[4][6]:0->1 hier=tb_sync_fifo_regression.dut
+000004  point: type=toggle comment=memory[4][6]:1->0 hier=tb_sync_fifo_regression.dut
+000004  point: type=toggle comment=memory[4][7]:0->1 hier=tb_sync_fifo_regression.dut
+000004  point: type=toggle comment=memory[4][7]:1->0 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[5][0]:0->1 hier=tb_sync_fifo_regression.dut
+000004  point: type=toggle comment=memory[5][0]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[5][1]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[5][1]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[5][2]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[5][2]:1->0 hier=tb_sync_fifo_regression.dut
+000004  point: type=toggle comment=memory[5][3]:0->1 hier=tb_sync_fifo_regression.dut
+000004  point: type=toggle comment=memory[5][3]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[5][4]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[5][4]:1->0 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[5][5]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[5][5]:1->0 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[5][6]:0->1 hier=tb_sync_fifo_regression.dut
+000004  point: type=toggle comment=memory[5][6]:1->0 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[5][7]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[5][7]:1->0 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[6][0]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[6][0]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[6][1]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[6][1]:1->0 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[6][2]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[6][2]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[6][3]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[6][3]:1->0 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[6][4]:0->1 hier=tb_sync_fifo_regression.dut
+000004  point: type=toggle comment=memory[6][4]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[6][5]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[6][5]:1->0 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[6][6]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[6][6]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[6][7]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[6][7]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[7][0]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[7][0]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[7][1]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[7][1]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[7][2]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[7][2]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[7][3]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[7][3]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[7][4]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[7][4]:1->0 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[7][5]:0->1 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[7][5]:1->0 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[7][6]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[7][6]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[7][7]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[7][7]:1->0 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[8][0]:0->1 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[8][0]:1->0 hier=tb_sync_fifo_regression.dut
+000004  point: type=toggle comment=memory[8][1]:0->1 hier=tb_sync_fifo_regression.dut
+000003  point: type=toggle comment=memory[8][1]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[8][2]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[8][2]:1->0 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[8][3]:0->1 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[8][3]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[8][4]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[8][4]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[8][5]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[8][5]:1->0 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[8][6]:0->1 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[8][6]:1->0 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[8][7]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[8][7]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[9][0]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[9][0]:1->0 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[9][1]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[9][1]:1->0 hier=tb_sync_fifo_regression.dut
+000004  point: type=toggle comment=memory[9][2]:0->1 hier=tb_sync_fifo_regression.dut
+000004  point: type=toggle comment=memory[9][2]:1->0 hier=tb_sync_fifo_regression.dut
+000004  point: type=toggle comment=memory[9][3]:0->1 hier=tb_sync_fifo_regression.dut
+000004  point: type=toggle comment=memory[9][3]:1->0 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[9][4]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[9][4]:1->0 hier=tb_sync_fifo_regression.dut
+000004  point: type=toggle comment=memory[9][5]:0->1 hier=tb_sync_fifo_regression.dut
+000004  point: type=toggle comment=memory[9][5]:1->0 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[9][6]:0->1 hier=tb_sync_fifo_regression.dut
+000005  point: type=toggle comment=memory[9][6]:1->0 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[9][7]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[9][7]:1->0 hier=tb_sync_fifo_regression.dut
        
 000206     logic [PTR_WIDTH-1:0] wr_ptr;
+000206  point: type=toggle comment=wr_ptr[0]:0->1 hier=tb_sync_fifo_regression.dut
+000206  point: type=toggle comment=wr_ptr[0]:1->0 hier=tb_sync_fifo_regression.dut
+000103  point: type=toggle comment=wr_ptr[1]:0->1 hier=tb_sync_fifo_regression.dut
+000103  point: type=toggle comment=wr_ptr[1]:1->0 hier=tb_sync_fifo_regression.dut
+000052  point: type=toggle comment=wr_ptr[2]:0->1 hier=tb_sync_fifo_regression.dut
+000052  point: type=toggle comment=wr_ptr[2]:1->0 hier=tb_sync_fifo_regression.dut
+000026  point: type=toggle comment=wr_ptr[3]:0->1 hier=tb_sync_fifo_regression.dut
+000025  point: type=toggle comment=wr_ptr[3]:1->0 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=wr_ptr[4]:0->1 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=wr_ptr[4]:1->0 hier=tb_sync_fifo_regression.dut
 000206     logic [PTR_WIDTH-1:0] rd_ptr;
+000206  point: type=toggle comment=rd_ptr[0]:0->1 hier=tb_sync_fifo_regression.dut
+000206  point: type=toggle comment=rd_ptr[0]:1->0 hier=tb_sync_fifo_regression.dut
+000103  point: type=toggle comment=rd_ptr[1]:0->1 hier=tb_sync_fifo_regression.dut
+000103  point: type=toggle comment=rd_ptr[1]:1->0 hier=tb_sync_fifo_regression.dut
+000051  point: type=toggle comment=rd_ptr[2]:0->1 hier=tb_sync_fifo_regression.dut
+000051  point: type=toggle comment=rd_ptr[2]:1->0 hier=tb_sync_fifo_regression.dut
+000026  point: type=toggle comment=rd_ptr[3]:0->1 hier=tb_sync_fifo_regression.dut
+000025  point: type=toggle comment=rd_ptr[3]:1->0 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=rd_ptr[4]:0->1 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=rd_ptr[4]:1->0 hier=tb_sync_fifo_regression.dut
        
 000245     logic wr_accept;
+000245  point: type=toggle comment=wr_accept:0->1 hier=tb_sync_fifo_regression.dut
+000245  point: type=toggle comment=wr_accept:1->0 hier=tb_sync_fifo_regression.dut
 000259     logic rd_accept;
+000259  point: type=toggle comment=rd_accept:0->1 hier=tb_sync_fifo_regression.dut
+000259  point: type=toggle comment=rd_accept:1->0 hier=tb_sync_fifo_regression.dut
        
        
            assign empty = (wr_ptr == rd_ptr);
        
            assign full =
 000704         (wr_ptr[PTR_WIDTH-1] != rd_ptr[PTR_WIDTH-1]) &&
+000704  point: type=expr comment=((wr_ptr[$unsigned(3'((PTR_WIDTH - 32'sh1)))+:1] != rd_ptr[$unsigned(3'((PTR_WIDTH - 32'sh1)))+:1])==0) => 0 hier=tb_sync_fifo_regression.dut
+000207  point: type=expr comment=((wr_ptr[$unsigned(3'((PTR_WIDTH - 32'sh1)))+:1] != rd_ptr[$unsigned(3'((PTR_WIDTH - 32'sh1)))+:1])==1 && (wr_ptr[3:0] == rd_ptr[3:0])==1) => 1 hier=tb_sync_fifo_regression.dut
+000642  point: type=expr comment=((wr_ptr[3:0] == rd_ptr[3:0])==0) => 0 hier=tb_sync_fifo_regression.dut
                (wr_ptr[ADDR_WIDTH-1:0] == rd_ptr[ADDR_WIDTH-1:0]);
        
            assign occupancy = wr_ptr - rd_ptr;
        
 004506     assign wr_accept = wr_en && !full;
+001656  point: type=expr comment=(full==1) => 0 hier=tb_sync_fifo_regression.dut
+004506  point: type=expr comment=(wr_en==0) => 0 hier=tb_sync_fifo_regression.dut
+003056  point: type=expr comment=(wr_en==1 && full==0) => 1 hier=tb_sync_fifo_regression.dut
 004338     assign rd_accept = rd_en && !empty;
+002184  point: type=expr comment=(empty==1) => 0 hier=tb_sync_fifo_regression.dut
+004338  point: type=expr comment=(rd_en==0) => 0 hier=tb_sync_fifo_regression.dut
+002908  point: type=expr comment=(rd_en==1 && empty==0) => 1 hier=tb_sync_fifo_regression.dut
        
        
 001123     always_ff @(posedge clk) begin
+001123  point: type=line comment=block hier=tb_sync_fifo_regression.dut
 001120         if (!rst_n) begin
+000003  point: type=expr comment=(rst_n==0) => 1 hier=tb_sync_fifo_regression.dut
+001120  point: type=expr comment=(rst_n==1) => 0 hier=tb_sync_fifo_regression.dut
+000003  point: type=branch comment=elsif hier=tb_sync_fifo_regression.dut
+000003  point: type=line comment=elsif hier=tb_sync_fifo_regression.dut
 000003             wr_ptr <= '0;
+000003  point: type=branch comment=elsif hier=tb_sync_fifo_regression.dut
+000003  point: type=line comment=elsif hier=tb_sync_fifo_regression.dut
                end
 000708         else if (wr_accept) begin
+000412  point: type=branch comment=if hier=tb_sync_fifo_regression.dut
+000412  point: type=line comment=if hier=tb_sync_fifo_regression.dut
+000708  point: type=branch comment=else hier=tb_sync_fifo_regression.dut
+000708  point: type=line comment=else hier=tb_sync_fifo_regression.dut
 000412             memory[wr_ptr[ADDR_WIDTH-1:0]] <= data_in;
+000412  point: type=branch comment=if hier=tb_sync_fifo_regression.dut
+000412  point: type=line comment=if hier=tb_sync_fifo_regression.dut
 000412             wr_ptr <= wr_ptr + 1'b1;
+000412  point: type=branch comment=if hier=tb_sync_fifo_regression.dut
+000412  point: type=line comment=if hier=tb_sync_fifo_regression.dut
                end
            end
        
        
 001123     always_ff @(posedge clk) begin
+001123  point: type=line comment=block hier=tb_sync_fifo_regression.dut
 001120         if (!rst_n) begin
+001120  point: type=branch comment=else hier=tb_sync_fifo_regression.dut
+001120  point: type=line comment=else hier=tb_sync_fifo_regression.dut
+000003  point: type=expr comment=(rst_n==0) => 1 hier=tb_sync_fifo_regression.dut
+001120  point: type=expr comment=(rst_n==1) => 0 hier=tb_sync_fifo_regression.dut
+000003  point: type=branch comment=if hier=tb_sync_fifo_regression.dut
+000003  point: type=line comment=if hier=tb_sync_fifo_regression.dut
 000003             rd_ptr   <= '0;
+000003  point: type=branch comment=if hier=tb_sync_fifo_regression.dut
+000003  point: type=line comment=if hier=tb_sync_fifo_regression.dut
 000003             data_out <= '0;
+000003  point: type=branch comment=if hier=tb_sync_fifo_regression.dut
+000003  point: type=line comment=if hier=tb_sync_fifo_regression.dut
 000003             rd_valid <= 1'b0;
+000003  point: type=branch comment=if hier=tb_sync_fifo_regression.dut
+000003  point: type=line comment=if hier=tb_sync_fifo_regression.dut
                end
 001120         else begin
+001120  point: type=branch comment=else hier=tb_sync_fifo_regression.dut
+001120  point: type=line comment=else hier=tb_sync_fifo_regression.dut
 001120             rd_valid <= rd_accept;
+001120  point: type=branch comment=else hier=tb_sync_fifo_regression.dut
+001120  point: type=line comment=else hier=tb_sync_fifo_regression.dut
        
 000709             if (rd_accept) begin
+000411  point: type=branch comment=if hier=tb_sync_fifo_regression.dut
+000411  point: type=line comment=if hier=tb_sync_fifo_regression.dut
+000709  point: type=branch comment=else hier=tb_sync_fifo_regression.dut
+000709  point: type=line comment=else hier=tb_sync_fifo_regression.dut
 000411                 data_out <= memory[rd_ptr[ADDR_WIDTH-1:0]];
+000411  point: type=branch comment=if hier=tb_sync_fifo_regression.dut
+000411  point: type=line comment=if hier=tb_sync_fifo_regression.dut
 000411                 rd_ptr   <= rd_ptr + 1'b1;
+000411  point: type=branch comment=if hier=tb_sync_fifo_regression.dut
+000411  point: type=line comment=if hier=tb_sync_fifo_regression.dut
                    end
                end
            end
        
        
            `ifndef SYNTHESIS
 000001         initial begin
+000001  point: type=line comment=block hier=tb_sync_fifo_regression.dut
 000001             if (DATA_WIDTH < 1) begin
+000001  point: type=line comment=else hier=tb_sync_fifo_regression.dut
                        $fatal(1, "DATA_WIDTH must be >= 1");
                    end
        
~000001             if (FIFO_DEPTH < 2 ||
+000001  point: type=line comment=else hier=tb_sync_fifo_regression.dut
-000000  point: type=expr comment=(((FIFO_DEPTH & (FIFO_DEPTH - 32'sh1)) != 32'sh0)==1) => 1 hier=tb_sync_fifo_regression.dut
+000001  point: type=expr comment=((FIFO_DEPTH < 32'sh2)==0 && ((FIFO_DEPTH & (FIFO_DEPTH - 32'sh1)) != 32'sh0)==0) => 0 hier=tb_sync_fifo_regression.dut
-000000  point: type=expr comment=((FIFO_DEPTH < 32'sh2)==1) => 1 hier=tb_sync_fifo_regression.dut
                        (FIFO_DEPTH & (FIFO_DEPTH - 1)) != 0) begin
                        $fatal(1,
                            "FIFO_DEPTH must be a power of 2 and >= 2");
                    end
                end
            `endif
        
        
        endmodule
        
        
        `default_nettype wire
        
