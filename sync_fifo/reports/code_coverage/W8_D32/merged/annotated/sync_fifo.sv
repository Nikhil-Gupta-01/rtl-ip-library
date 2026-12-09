//      // verilator_coverage annotation
        `timescale 1ns/1ps
        `default_nettype none
        
        
        module sync_fifo #(
            parameter integer DATA_WIDTH = 8,
            parameter integer FIFO_DEPTH = 16
        )(
 003652     input  logic                         clk,
+003652  point: type=toggle comment=clk:0->1 hier=tb_sync_fifo_regression.dut
+003649  point: type=toggle comment=clk:1->0 hier=tb_sync_fifo_regression.dut
 000006     input  logic                         rst_n,
+000006  point: type=toggle comment=rst_n:0->1 hier=tb_sync_fifo_regression.dut
+000003  point: type=toggle comment=rst_n:1->0 hier=tb_sync_fifo_regression.dut
        
 000852     input  logic                         wr_en,
+000852  point: type=toggle comment=wr_en:0->1 hier=tb_sync_fifo_regression.dut
+000852  point: type=toggle comment=wr_en:1->0 hier=tb_sync_fifo_regression.dut
 000859     input  logic                         rd_en,
+000859  point: type=toggle comment=rd_en:0->1 hier=tb_sync_fifo_regression.dut
+000859  point: type=toggle comment=rd_en:1->0 hier=tb_sync_fifo_regression.dut
 000903     input  logic [DATA_WIDTH-1:0]        data_in,
+000900  point: type=toggle comment=data_in[0]:0->1 hier=tb_sync_fifo_regression.dut
+000900  point: type=toggle comment=data_in[0]:1->0 hier=tb_sync_fifo_regression.dut
+000889  point: type=toggle comment=data_in[1]:0->1 hier=tb_sync_fifo_regression.dut
+000889  point: type=toggle comment=data_in[1]:1->0 hier=tb_sync_fifo_regression.dut
+000903  point: type=toggle comment=data_in[2]:0->1 hier=tb_sync_fifo_regression.dut
+000903  point: type=toggle comment=data_in[2]:1->0 hier=tb_sync_fifo_regression.dut
+000850  point: type=toggle comment=data_in[3]:0->1 hier=tb_sync_fifo_regression.dut
+000850  point: type=toggle comment=data_in[3]:1->0 hier=tb_sync_fifo_regression.dut
+000862  point: type=toggle comment=data_in[4]:0->1 hier=tb_sync_fifo_regression.dut
+000862  point: type=toggle comment=data_in[4]:1->0 hier=tb_sync_fifo_regression.dut
+000855  point: type=toggle comment=data_in[5]:0->1 hier=tb_sync_fifo_regression.dut
+000855  point: type=toggle comment=data_in[5]:1->0 hier=tb_sync_fifo_regression.dut
+000780  point: type=toggle comment=data_in[6]:0->1 hier=tb_sync_fifo_regression.dut
+000780  point: type=toggle comment=data_in[6]:1->0 hier=tb_sync_fifo_regression.dut
+000746  point: type=toggle comment=data_in[7]:0->1 hier=tb_sync_fifo_regression.dut
+000746  point: type=toggle comment=data_in[7]:1->0 hier=tb_sync_fifo_regression.dut
        
 000430     output logic [DATA_WIDTH-1:0]        data_out,
+000430  point: type=toggle comment=data_out[0]:0->1 hier=tb_sync_fifo_regression.dut
+000428  point: type=toggle comment=data_out[0]:1->0 hier=tb_sync_fifo_regression.dut
+000369  point: type=toggle comment=data_out[1]:0->1 hier=tb_sync_fifo_regression.dut
+000367  point: type=toggle comment=data_out[1]:1->0 hier=tb_sync_fifo_regression.dut
+000324  point: type=toggle comment=data_out[2]:0->1 hier=tb_sync_fifo_regression.dut
+000323  point: type=toggle comment=data_out[2]:1->0 hier=tb_sync_fifo_regression.dut
+000296  point: type=toggle comment=data_out[3]:0->1 hier=tb_sync_fifo_regression.dut
+000294  point: type=toggle comment=data_out[3]:1->0 hier=tb_sync_fifo_regression.dut
+000307  point: type=toggle comment=data_out[4]:0->1 hier=tb_sync_fifo_regression.dut
+000304  point: type=toggle comment=data_out[4]:1->0 hier=tb_sync_fifo_regression.dut
+000283  point: type=toggle comment=data_out[5]:0->1 hier=tb_sync_fifo_regression.dut
+000282  point: type=toggle comment=data_out[5]:1->0 hier=tb_sync_fifo_regression.dut
+000286  point: type=toggle comment=data_out[6]:0->1 hier=tb_sync_fifo_regression.dut
+000284  point: type=toggle comment=data_out[6]:1->0 hier=tb_sync_fifo_regression.dut
+000293  point: type=toggle comment=data_out[7]:0->1 hier=tb_sync_fifo_regression.dut
+000291  point: type=toggle comment=data_out[7]:1->0 hier=tb_sync_fifo_regression.dut
 000137     output logic                         full,
+000137  point: type=toggle comment=full:0->1 hier=tb_sync_fifo_regression.dut
+000137  point: type=toggle comment=full:1->0 hier=tb_sync_fifo_regression.dut
 000384     output logic                         empty,
+000384  point: type=toggle comment=empty:0->1 hier=tb_sync_fifo_regression.dut
+000381  point: type=toggle comment=empty:1->0 hier=tb_sync_fifo_regression.dut
 000855     output logic                         rd_valid,
+000855  point: type=toggle comment=rd_valid:0->1 hier=tb_sync_fifo_regression.dut
+000855  point: type=toggle comment=rd_valid:1->0 hier=tb_sync_fifo_regression.dut
 001190     output logic [$clog2(FIFO_DEPTH):0]  occupancy
+001190  point: type=toggle comment=occupancy[0]:0->1 hier=tb_sync_fifo_regression.dut
+001190  point: type=toggle comment=occupancy[0]:1->0 hier=tb_sync_fifo_regression.dut
+000496  point: type=toggle comment=occupancy[1]:0->1 hier=tb_sync_fifo_regression.dut
+000496  point: type=toggle comment=occupancy[1]:1->0 hier=tb_sync_fifo_regression.dut
+000273  point: type=toggle comment=occupancy[2]:0->1 hier=tb_sync_fifo_regression.dut
+000273  point: type=toggle comment=occupancy[2]:1->0 hier=tb_sync_fifo_regression.dut
+000183  point: type=toggle comment=occupancy[3]:0->1 hier=tb_sync_fifo_regression.dut
+000183  point: type=toggle comment=occupancy[3]:1->0 hier=tb_sync_fifo_regression.dut
+000149  point: type=toggle comment=occupancy[4]:0->1 hier=tb_sync_fifo_regression.dut
+000149  point: type=toggle comment=occupancy[4]:1->0 hier=tb_sync_fifo_regression.dut
+000137  point: type=toggle comment=occupancy[5]:0->1 hier=tb_sync_fifo_regression.dut
+000137  point: type=toggle comment=occupancy[5]:1->0 hier=tb_sync_fifo_regression.dut
        );
        
            localparam integer ADDR_WIDTH = (FIFO_DEPTH >= 2) ? $clog2(FIFO_DEPTH) : 1;
            localparam integer PTR_WIDTH  = ADDR_WIDTH + 1;
        
 000017     logic [DATA_WIDTH-1:0] memory [0:FIFO_DEPTH-1];
+000013  point: type=toggle comment=memory[0][0]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[0][0]:1->0 hier=tb_sync_fifo_regression.dut
+000016  point: type=toggle comment=memory[0][1]:0->1 hier=tb_sync_fifo_regression.dut
+000014  point: type=toggle comment=memory[0][1]:1->0 hier=tb_sync_fifo_regression.dut
+000014  point: type=toggle comment=memory[0][2]:0->1 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[0][2]:1->0 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=memory[0][3]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[0][3]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[0][4]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[0][4]:1->0 hier=tb_sync_fifo_regression.dut
+000014  point: type=toggle comment=memory[0][5]:0->1 hier=tb_sync_fifo_regression.dut
+000014  point: type=toggle comment=memory[0][5]:1->0 hier=tb_sync_fifo_regression.dut
+000014  point: type=toggle comment=memory[0][6]:0->1 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[0][6]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[0][7]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[0][7]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[10][0]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[10][0]:1->0 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=memory[10][1]:0->1 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[10][1]:1->0 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[10][2]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[10][2]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[10][3]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[10][3]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[10][4]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[10][4]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[10][5]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[10][5]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[10][6]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[10][6]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[10][7]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[10][7]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[11][0]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[11][0]:1->0 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=memory[11][1]:0->1 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[11][1]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[11][2]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[11][2]:1->0 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=memory[11][3]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[11][3]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[11][4]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[11][4]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[11][5]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[11][5]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[11][6]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[11][6]:1->0 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[11][7]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[11][7]:1->0 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[12][0]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[12][0]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[12][1]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[12][1]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[12][2]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[12][2]:1->0 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=memory[12][3]:0->1 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=memory[12][3]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[12][4]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[12][4]:1->0 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[12][5]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[12][5]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[12][6]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[12][6]:1->0 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[12][7]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[12][7]:1->0 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=memory[13][0]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[13][0]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[13][1]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[13][1]:1->0 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=memory[13][2]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[13][2]:1->0 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[13][3]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[13][3]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[13][4]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[13][4]:1->0 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=memory[13][5]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[13][5]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[13][6]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[13][6]:1->0 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[13][7]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[13][7]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[14][0]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[14][0]:1->0 hier=tb_sync_fifo_regression.dut
+000015  point: type=toggle comment=memory[14][1]:0->1 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[14][1]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[14][2]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[14][2]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[14][3]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[14][3]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[14][4]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[14][4]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[14][5]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[14][5]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[14][6]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[14][6]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[14][7]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[14][7]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[15][0]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[15][0]:1->0 hier=tb_sync_fifo_regression.dut
+000016  point: type=toggle comment=memory[15][1]:0->1 hier=tb_sync_fifo_regression.dut
+000014  point: type=toggle comment=memory[15][1]:1->0 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=memory[15][2]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[15][2]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[15][3]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[15][3]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[15][4]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[15][4]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[15][5]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[15][5]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[15][6]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[15][6]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[15][7]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[15][7]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[16][0]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[16][0]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[16][1]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[16][1]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[16][2]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[16][2]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[16][3]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[16][3]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[16][4]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[16][4]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[16][5]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[16][5]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[16][6]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[16][6]:1->0 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[16][7]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[16][7]:1->0 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[17][0]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[17][0]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[17][1]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[17][1]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[17][2]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[17][2]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[17][3]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[17][3]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[17][4]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[17][4]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[17][5]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[17][5]:1->0 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[17][6]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[17][6]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[17][7]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[17][7]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[18][0]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[18][0]:1->0 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[18][1]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[18][1]:1->0 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[18][2]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[18][2]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[18][3]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[18][3]:1->0 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=memory[18][4]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[18][4]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[18][5]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[18][5]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[18][6]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[18][6]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[18][7]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[18][7]:1->0 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[19][0]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[19][0]:1->0 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=memory[19][1]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[19][1]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[19][2]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[19][2]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[19][3]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[19][3]:1->0 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=memory[19][4]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[19][4]:1->0 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=memory[19][5]:0->1 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[19][5]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[19][6]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[19][6]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[19][7]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[19][7]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[1][0]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[1][0]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[1][1]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[1][1]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[1][2]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[1][2]:1->0 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=memory[1][3]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[1][3]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[1][4]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[1][4]:1->0 hier=tb_sync_fifo_regression.dut
+000017  point: type=toggle comment=memory[1][5]:0->1 hier=tb_sync_fifo_regression.dut
+000016  point: type=toggle comment=memory[1][5]:1->0 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=memory[1][6]:0->1 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=memory[1][6]:1->0 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=memory[1][7]:0->1 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[1][7]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[20][0]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[20][0]:1->0 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[20][1]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[20][1]:1->0 hier=tb_sync_fifo_regression.dut
+000014  point: type=toggle comment=memory[20][2]:0->1 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=memory[20][2]:1->0 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[20][3]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[20][3]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[20][4]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[20][4]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[20][5]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[20][5]:1->0 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[20][6]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[20][6]:1->0 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[20][7]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[20][7]:1->0 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[21][0]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[21][0]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[21][1]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[21][1]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[21][2]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[21][2]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[21][3]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[21][3]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[21][4]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[21][4]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[21][5]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[21][5]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[21][6]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[21][6]:1->0 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[21][7]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[21][7]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[22][0]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[22][0]:1->0 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=memory[22][1]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[22][1]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[22][2]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[22][2]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[22][3]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[22][3]:1->0 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[22][4]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[22][4]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[22][5]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[22][5]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[22][6]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[22][6]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[22][7]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[22][7]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[23][0]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[23][0]:1->0 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=memory[23][1]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[23][1]:1->0 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[23][2]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[23][2]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[23][3]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[23][3]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[23][4]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[23][4]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[23][5]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[23][5]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[23][6]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[23][6]:1->0 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[23][7]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[23][7]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[24][0]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[24][0]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[24][1]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[24][1]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[24][2]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[24][2]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[24][3]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[24][3]:1->0 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=memory[24][4]:0->1 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[24][4]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[24][5]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[24][5]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[24][6]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[24][6]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[24][7]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[24][7]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[25][0]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[25][0]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[25][1]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[25][1]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[25][2]:0->1 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[25][2]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[25][3]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[25][3]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[25][4]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[25][4]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[25][5]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[25][5]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[25][6]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[25][6]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[25][7]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[25][7]:1->0 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[26][0]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[26][0]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[26][1]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[26][1]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[26][2]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[26][2]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[26][3]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[26][3]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[26][4]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[26][4]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[26][5]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[26][5]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[26][6]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[26][6]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[26][7]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[26][7]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[27][0]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[27][0]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[27][1]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[27][1]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[27][2]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[27][2]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[27][3]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[27][3]:1->0 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=memory[27][4]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[27][4]:1->0 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[27][5]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[27][5]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[27][6]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[27][6]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[27][7]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[27][7]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[28][0]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[28][0]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[28][1]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[28][1]:1->0 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=memory[28][2]:0->1 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[28][2]:1->0 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[28][3]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[28][3]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[28][4]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[28][4]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[28][5]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[28][5]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[28][6]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[28][6]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[28][7]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[28][7]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[29][0]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[29][0]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[29][1]:0->1 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[29][1]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[29][2]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[29][2]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[29][3]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[29][3]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[29][4]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[29][4]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[29][5]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[29][5]:1->0 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[29][6]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[29][6]:1->0 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[29][7]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[29][7]:1->0 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=memory[2][0]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[2][0]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[2][1]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[2][1]:1->0 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[2][2]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[2][2]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[2][3]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[2][3]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[2][4]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[2][4]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[2][5]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[2][5]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[2][6]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[2][6]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[2][7]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[2][7]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[30][0]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[30][0]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[30][1]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[30][1]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[30][2]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[30][2]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[30][3]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[30][3]:1->0 hier=tb_sync_fifo_regression.dut
+000014  point: type=toggle comment=memory[30][4]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[30][4]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[30][5]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[30][5]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[30][6]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[30][6]:1->0 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=memory[30][7]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[30][7]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[31][0]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[31][0]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[31][1]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[31][1]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[31][2]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[31][2]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[31][3]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[31][3]:1->0 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=memory[31][4]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[31][4]:1->0 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[31][5]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[31][5]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[31][6]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[31][6]:1->0 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[31][7]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[31][7]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[3][0]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[3][0]:1->0 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=memory[3][1]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[3][1]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[3][2]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[3][2]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[3][3]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[3][3]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[3][4]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[3][4]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[3][5]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[3][5]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[3][6]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[3][6]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[3][7]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[3][7]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[4][0]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[4][0]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[4][1]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[4][1]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[4][2]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[4][2]:1->0 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[4][3]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[4][3]:1->0 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=memory[4][4]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[4][4]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[4][5]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[4][5]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[4][6]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[4][6]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[4][7]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[4][7]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[5][0]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[5][0]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[5][1]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[5][1]:1->0 hier=tb_sync_fifo_regression.dut
+000015  point: type=toggle comment=memory[5][2]:0->1 hier=tb_sync_fifo_regression.dut
+000014  point: type=toggle comment=memory[5][2]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[5][3]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[5][3]:1->0 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=memory[5][4]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[5][4]:1->0 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[5][5]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=memory[5][5]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[5][6]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[5][6]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[5][7]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[5][7]:1->0 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[6][0]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[6][0]:1->0 hier=tb_sync_fifo_regression.dut
+000015  point: type=toggle comment=memory[6][1]:0->1 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[6][1]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[6][2]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[6][2]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[6][3]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[6][3]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[6][4]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[6][4]:1->0 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=memory[6][5]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[6][5]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[6][6]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[6][6]:1->0 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[6][7]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[6][7]:1->0 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=memory[7][0]:0->1 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[7][0]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[7][1]:0->1 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[7][1]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[7][2]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[7][2]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[7][3]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[7][3]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[7][4]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[7][4]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[7][5]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[7][5]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[7][6]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[7][6]:1->0 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[7][7]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[7][7]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[8][0]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[8][0]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[8][1]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[8][1]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[8][2]:0->1 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[8][2]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[8][3]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[8][3]:1->0 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[8][4]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[8][4]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[8][5]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[8][5]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[8][6]:0->1 hier=tb_sync_fifo_regression.dut
+000006  point: type=toggle comment=memory[8][6]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[8][7]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[8][7]:1->0 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=memory[9][0]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[9][0]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[9][1]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[9][1]:1->0 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[9][2]:0->1 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=memory[9][2]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[9][3]:0->1 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[9][3]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[9][4]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[9][4]:1->0 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[9][5]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[9][5]:1->0 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[9][6]:0->1 hier=tb_sync_fifo_regression.dut
+000010  point: type=toggle comment=memory[9][6]:1->0 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[9][7]:0->1 hier=tb_sync_fifo_regression.dut
+000009  point: type=toggle comment=memory[9][7]:1->0 hier=tb_sync_fifo_regression.dut
        
 000713     logic [PTR_WIDTH-1:0] wr_ptr;
+000713  point: type=toggle comment=wr_ptr[0]:0->1 hier=tb_sync_fifo_regression.dut
+000713  point: type=toggle comment=wr_ptr[0]:1->0 hier=tb_sync_fifo_regression.dut
+000357  point: type=toggle comment=wr_ptr[1]:0->1 hier=tb_sync_fifo_regression.dut
+000356  point: type=toggle comment=wr_ptr[1]:1->0 hier=tb_sync_fifo_regression.dut
+000180  point: type=toggle comment=wr_ptr[2]:0->1 hier=tb_sync_fifo_regression.dut
+000179  point: type=toggle comment=wr_ptr[2]:1->0 hier=tb_sync_fifo_regression.dut
+000089  point: type=toggle comment=wr_ptr[3]:0->1 hier=tb_sync_fifo_regression.dut
+000087  point: type=toggle comment=wr_ptr[3]:1->0 hier=tb_sync_fifo_regression.dut
+000045  point: type=toggle comment=wr_ptr[4]:0->1 hier=tb_sync_fifo_regression.dut
+000042  point: type=toggle comment=wr_ptr[4]:1->0 hier=tb_sync_fifo_regression.dut
+000024  point: type=toggle comment=wr_ptr[5]:0->1 hier=tb_sync_fifo_regression.dut
+000021  point: type=toggle comment=wr_ptr[5]:1->0 hier=tb_sync_fifo_regression.dut
 000713     logic [PTR_WIDTH-1:0] rd_ptr;
+000713  point: type=toggle comment=rd_ptr[0]:0->1 hier=tb_sync_fifo_regression.dut
+000713  point: type=toggle comment=rd_ptr[0]:1->0 hier=tb_sync_fifo_regression.dut
+000357  point: type=toggle comment=rd_ptr[1]:0->1 hier=tb_sync_fifo_regression.dut
+000356  point: type=toggle comment=rd_ptr[1]:1->0 hier=tb_sync_fifo_regression.dut
+000177  point: type=toggle comment=rd_ptr[2]:0->1 hier=tb_sync_fifo_regression.dut
+000176  point: type=toggle comment=rd_ptr[2]:1->0 hier=tb_sync_fifo_regression.dut
+000089  point: type=toggle comment=rd_ptr[3]:0->1 hier=tb_sync_fifo_regression.dut
+000087  point: type=toggle comment=rd_ptr[3]:1->0 hier=tb_sync_fifo_regression.dut
+000045  point: type=toggle comment=rd_ptr[4]:0->1 hier=tb_sync_fifo_regression.dut
+000042  point: type=toggle comment=rd_ptr[4]:1->0 hier=tb_sync_fifo_regression.dut
+000024  point: type=toggle comment=rd_ptr[5]:0->1 hier=tb_sync_fifo_regression.dut
+000021  point: type=toggle comment=rd_ptr[5]:1->0 hier=tb_sync_fifo_regression.dut
        
 000855     logic wr_accept;
+000855  point: type=toggle comment=wr_accept:0->1 hier=tb_sync_fifo_regression.dut
+000855  point: type=toggle comment=wr_accept:1->0 hier=tb_sync_fifo_regression.dut
 000866     logic rd_accept;
+000866  point: type=toggle comment=rd_accept:0->1 hier=tb_sync_fifo_regression.dut
+000866  point: type=toggle comment=rd_accept:1->0 hier=tb_sync_fifo_regression.dut
        
        
            assign empty = (wr_ptr == rd_ptr);
        
            assign full =
 002454         (wr_ptr[PTR_WIDTH-1] != rd_ptr[PTR_WIDTH-1]) &&
+002454  point: type=expr comment=((wr_ptr[$unsigned(3'((PTR_WIDTH - 32'sh1)))+:1] != rd_ptr[$unsigned(3'((PTR_WIDTH - 32'sh1)))+:1])==0) => 0 hier=tb_sync_fifo_regression.dut
+000505  point: type=expr comment=((wr_ptr[$unsigned(3'((PTR_WIDTH - 32'sh1)))+:1] != rd_ptr[$unsigned(3'((PTR_WIDTH - 32'sh1)))+:1])==1 && (wr_ptr[4:0] == rd_ptr[4:0])==1) => 1 hier=tb_sync_fifo_regression.dut
+002327  point: type=expr comment=((wr_ptr[4:0] == rd_ptr[4:0])==0) => 0 hier=tb_sync_fifo_regression.dut
                (wr_ptr[ADDR_WIDTH-1:0] == rd_ptr[ADDR_WIDTH-1:0]);
        
            assign occupancy = wr_ptr - rd_ptr;
        
 014822     assign wr_accept = wr_en && !full;
+004040  point: type=expr comment=(full==1) => 0 hier=tb_sync_fifo_regression.dut
+014822  point: type=expr comment=(wr_en==0) => 0 hier=tb_sync_fifo_regression.dut
+010872  point: type=expr comment=(wr_en==1 && full==0) => 1 hier=tb_sync_fifo_regression.dut
 014414     assign rd_accept = rd_en && !empty;
+006536  point: type=expr comment=(empty==1) => 0 hier=tb_sync_fifo_regression.dut
+014414  point: type=expr comment=(rd_en==0) => 0 hier=tb_sync_fifo_regression.dut
+009940  point: type=expr comment=(rd_en==1 && empty==0) => 1 hier=tb_sync_fifo_regression.dut
        
        
 003652     always_ff @(posedge clk) begin
+003652  point: type=line comment=block hier=tb_sync_fifo_regression.dut
 003643         if (!rst_n) begin
+000009  point: type=expr comment=(rst_n==0) => 1 hier=tb_sync_fifo_regression.dut
+003643  point: type=expr comment=(rst_n==1) => 0 hier=tb_sync_fifo_regression.dut
+000009  point: type=branch comment=elsif hier=tb_sync_fifo_regression.dut
+000009  point: type=line comment=elsif hier=tb_sync_fifo_regression.dut
 000009             wr_ptr <= '0;
+000009  point: type=branch comment=elsif hier=tb_sync_fifo_regression.dut
+000009  point: type=line comment=elsif hier=tb_sync_fifo_regression.dut
                end
 002217         else if (wr_accept) begin
+001426  point: type=branch comment=if hier=tb_sync_fifo_regression.dut
+001426  point: type=line comment=if hier=tb_sync_fifo_regression.dut
+002217  point: type=branch comment=else hier=tb_sync_fifo_regression.dut
+002217  point: type=line comment=else hier=tb_sync_fifo_regression.dut
 001426             memory[wr_ptr[ADDR_WIDTH-1:0]] <= data_in;
+001426  point: type=branch comment=if hier=tb_sync_fifo_regression.dut
+001426  point: type=line comment=if hier=tb_sync_fifo_regression.dut
 001426             wr_ptr <= wr_ptr + 1'b1;
+001426  point: type=branch comment=if hier=tb_sync_fifo_regression.dut
+001426  point: type=line comment=if hier=tb_sync_fifo_regression.dut
                end
            end
        
        
 003652     always_ff @(posedge clk) begin
+003652  point: type=line comment=block hier=tb_sync_fifo_regression.dut
 003643         if (!rst_n) begin
+003643  point: type=branch comment=else hier=tb_sync_fifo_regression.dut
+003643  point: type=line comment=else hier=tb_sync_fifo_regression.dut
+000009  point: type=expr comment=(rst_n==0) => 1 hier=tb_sync_fifo_regression.dut
+003643  point: type=expr comment=(rst_n==1) => 0 hier=tb_sync_fifo_regression.dut
+000009  point: type=branch comment=if hier=tb_sync_fifo_regression.dut
+000009  point: type=line comment=if hier=tb_sync_fifo_regression.dut
 000009             rd_ptr   <= '0;
+000009  point: type=branch comment=if hier=tb_sync_fifo_regression.dut
+000009  point: type=line comment=if hier=tb_sync_fifo_regression.dut
 000009             data_out <= '0;
+000009  point: type=branch comment=if hier=tb_sync_fifo_regression.dut
+000009  point: type=line comment=if hier=tb_sync_fifo_regression.dut
 000009             rd_valid <= 1'b0;
+000009  point: type=branch comment=if hier=tb_sync_fifo_regression.dut
+000009  point: type=line comment=if hier=tb_sync_fifo_regression.dut
                end
 003643         else begin
+003643  point: type=branch comment=else hier=tb_sync_fifo_regression.dut
+003643  point: type=line comment=else hier=tb_sync_fifo_regression.dut
 003643             rd_valid <= rd_accept;
+003643  point: type=branch comment=else hier=tb_sync_fifo_regression.dut
+003643  point: type=line comment=else hier=tb_sync_fifo_regression.dut
        
 002220             if (rd_accept) begin
+001423  point: type=branch comment=if hier=tb_sync_fifo_regression.dut
+001423  point: type=line comment=if hier=tb_sync_fifo_regression.dut
+002220  point: type=branch comment=else hier=tb_sync_fifo_regression.dut
+002220  point: type=line comment=else hier=tb_sync_fifo_regression.dut
 001423                 data_out <= memory[rd_ptr[ADDR_WIDTH-1:0]];
+001423  point: type=branch comment=if hier=tb_sync_fifo_regression.dut
+001423  point: type=line comment=if hier=tb_sync_fifo_regression.dut
 001423                 rd_ptr   <= rd_ptr + 1'b1;
+001423  point: type=branch comment=if hier=tb_sync_fifo_regression.dut
+001423  point: type=line comment=if hier=tb_sync_fifo_regression.dut
                    end
                end
            end
        
        
            `ifndef SYNTHESIS
 000003         initial begin
+000003  point: type=line comment=block hier=tb_sync_fifo_regression.dut
 000003             if (DATA_WIDTH < 1) begin
+000003  point: type=line comment=else hier=tb_sync_fifo_regression.dut
                        $fatal(1, "DATA_WIDTH must be >= 1");
                    end
        
~000003             if (FIFO_DEPTH < 2 ||
+000003  point: type=line comment=else hier=tb_sync_fifo_regression.dut
-000000  point: type=expr comment=(((FIFO_DEPTH & (FIFO_DEPTH - 32'sh1)) != 32'sh0)==1) => 1 hier=tb_sync_fifo_regression.dut
+000003  point: type=expr comment=((FIFO_DEPTH < 32'sh2)==0 && ((FIFO_DEPTH & (FIFO_DEPTH - 32'sh1)) != 32'sh0)==0) => 0 hier=tb_sync_fifo_regression.dut
-000000  point: type=expr comment=((FIFO_DEPTH < 32'sh2)==1) => 1 hier=tb_sync_fifo_regression.dut
                        (FIFO_DEPTH & (FIFO_DEPTH - 1)) != 0) begin
                        $fatal(1,
                            "FIFO_DEPTH must be a power of 2 and >= 2");
                    end
                end
            `endif
        
        
        endmodule
        
        
        `default_nettype wire
        
