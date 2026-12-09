//      // verilator_coverage annotation
        `timescale 1ns/1ps
        `default_nettype none
        
        
        module sync_fifo #(
            parameter integer DATA_WIDTH = 8,
            parameter integer FIFO_DEPTH = 16
        )(
 003364     input  logic                         clk,
+003364  point: type=toggle comment=clk:0->1 hier=tb_sync_fifo_regression.dut
+003361  point: type=toggle comment=clk:1->0 hier=tb_sync_fifo_regression.dut
 000006     input  logic                         rst_n,
+000006  point: type=toggle comment=rst_n:0->1 hier=tb_sync_fifo_regression.dut
+000003  point: type=toggle comment=rst_n:1->0 hier=tb_sync_fifo_regression.dut
        
 000756     input  logic                         wr_en,
+000756  point: type=toggle comment=wr_en:0->1 hier=tb_sync_fifo_regression.dut
+000756  point: type=toggle comment=wr_en:1->0 hier=tb_sync_fifo_regression.dut
 000763     input  logic                         rd_en,
+000763  point: type=toggle comment=rd_en:0->1 hier=tb_sync_fifo_regression.dut
+000763  point: type=toggle comment=rd_en:1->0 hier=tb_sync_fifo_regression.dut
 000849     input  logic [DATA_WIDTH-1:0]        data_in,
+000828  point: type=toggle comment=data_in[0]:0->1 hier=tb_sync_fifo_regression.dut
+000828  point: type=toggle comment=data_in[0]:1->0 hier=tb_sync_fifo_regression.dut
+000829  point: type=toggle comment=data_in[1]:0->1 hier=tb_sync_fifo_regression.dut
+000829  point: type=toggle comment=data_in[1]:1->0 hier=tb_sync_fifo_regression.dut
+000849  point: type=toggle comment=data_in[2]:0->1 hier=tb_sync_fifo_regression.dut
+000849  point: type=toggle comment=data_in[2]:1->0 hier=tb_sync_fifo_regression.dut
+000799  point: type=toggle comment=data_in[3]:0->1 hier=tb_sync_fifo_regression.dut
+000799  point: type=toggle comment=data_in[3]:1->0 hier=tb_sync_fifo_regression.dut
+000811  point: type=toggle comment=data_in[4]:0->1 hier=tb_sync_fifo_regression.dut
+000811  point: type=toggle comment=data_in[4]:1->0 hier=tb_sync_fifo_regression.dut
+000759  point: type=toggle comment=data_in[5]:0->1 hier=tb_sync_fifo_regression.dut
+000759  point: type=toggle comment=data_in[5]:1->0 hier=tb_sync_fifo_regression.dut
+000780  point: type=toggle comment=data_in[6]:0->1 hier=tb_sync_fifo_regression.dut
+000780  point: type=toggle comment=data_in[6]:1->0 hier=tb_sync_fifo_regression.dut
+000746  point: type=toggle comment=data_in[7]:0->1 hier=tb_sync_fifo_regression.dut
+000746  point: type=toggle comment=data_in[7]:1->0 hier=tb_sync_fifo_regression.dut
        
 000348     output logic [DATA_WIDTH-1:0]        data_out,
+000348  point: type=toggle comment=data_out[0]:0->1 hier=tb_sync_fifo_regression.dut
+000346  point: type=toggle comment=data_out[0]:1->0 hier=tb_sync_fifo_regression.dut
+000323  point: type=toggle comment=data_out[1]:0->1 hier=tb_sync_fifo_regression.dut
+000321  point: type=toggle comment=data_out[1]:1->0 hier=tb_sync_fifo_regression.dut
+000294  point: type=toggle comment=data_out[2]:0->1 hier=tb_sync_fifo_regression.dut
+000293  point: type=toggle comment=data_out[2]:1->0 hier=tb_sync_fifo_regression.dut
+000276  point: type=toggle comment=data_out[3]:0->1 hier=tb_sync_fifo_regression.dut
+000274  point: type=toggle comment=data_out[3]:1->0 hier=tb_sync_fifo_regression.dut
+000287  point: type=toggle comment=data_out[4]:0->1 hier=tb_sync_fifo_regression.dut
+000284  point: type=toggle comment=data_out[4]:1->0 hier=tb_sync_fifo_regression.dut
+000273  point: type=toggle comment=data_out[5]:0->1 hier=tb_sync_fifo_regression.dut
+000272  point: type=toggle comment=data_out[5]:1->0 hier=tb_sync_fifo_regression.dut
+000273  point: type=toggle comment=data_out[6]:0->1 hier=tb_sync_fifo_regression.dut
+000271  point: type=toggle comment=data_out[6]:1->0 hier=tb_sync_fifo_regression.dut
+000282  point: type=toggle comment=data_out[7]:0->1 hier=tb_sync_fifo_regression.dut
+000280  point: type=toggle comment=data_out[7]:1->0 hier=tb_sync_fifo_regression.dut
 000163     output logic                         full,
+000163  point: type=toggle comment=full:0->1 hier=tb_sync_fifo_regression.dut
+000163  point: type=toggle comment=full:1->0 hier=tb_sync_fifo_regression.dut
 000313     output logic                         empty,
+000313  point: type=toggle comment=empty:0->1 hier=tb_sync_fifo_regression.dut
+000310  point: type=toggle comment=empty:1->0 hier=tb_sync_fifo_regression.dut
 000759     output logic                         rd_valid,
+000759  point: type=toggle comment=rd_valid:0->1 hier=tb_sync_fifo_regression.dut
+000759  point: type=toggle comment=rd_valid:1->0 hier=tb_sync_fifo_regression.dut
 000998     output logic [$clog2(FIFO_DEPTH):0]  occupancy
+000998  point: type=toggle comment=occupancy[0]:0->1 hier=tb_sync_fifo_regression.dut
+000998  point: type=toggle comment=occupancy[0]:1->0 hier=tb_sync_fifo_regression.dut
+000453  point: type=toggle comment=occupancy[1]:0->1 hier=tb_sync_fifo_regression.dut
+000453  point: type=toggle comment=occupancy[1]:1->0 hier=tb_sync_fifo_regression.dut
+000252  point: type=toggle comment=occupancy[2]:0->1 hier=tb_sync_fifo_regression.dut
+000252  point: type=toggle comment=occupancy[2]:1->0 hier=tb_sync_fifo_regression.dut
+000181  point: type=toggle comment=occupancy[3]:0->1 hier=tb_sync_fifo_regression.dut
+000181  point: type=toggle comment=occupancy[3]:1->0 hier=tb_sync_fifo_regression.dut
+000163  point: type=toggle comment=occupancy[4]:0->1 hier=tb_sync_fifo_regression.dut
+000163  point: type=toggle comment=occupancy[4]:1->0 hier=tb_sync_fifo_regression.dut
        );
        
            localparam integer ADDR_WIDTH = (FIFO_DEPTH >= 2) ? $clog2(FIFO_DEPTH) : 1;
            localparam integer PTR_WIDTH  = ADDR_WIDTH + 1;
        
 000024     logic [DATA_WIDTH-1:0] memory [0:FIFO_DEPTH-1];
+000020  point: type=toggle comment=memory[0][0]:0->1 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[0][0]:1->0 hier=tb_sync_fifo_regression.dut
+000021  point: type=toggle comment=memory[0][1]:0->1 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[0][1]:1->0 hier=tb_sync_fifo_regression.dut
+000018  point: type=toggle comment=memory[0][2]:0->1 hier=tb_sync_fifo_regression.dut
+000017  point: type=toggle comment=memory[0][2]:1->0 hier=tb_sync_fifo_regression.dut
+000021  point: type=toggle comment=memory[0][3]:0->1 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[0][3]:1->0 hier=tb_sync_fifo_regression.dut
+000024  point: type=toggle comment=memory[0][4]:0->1 hier=tb_sync_fifo_regression.dut
+000024  point: type=toggle comment=memory[0][4]:1->0 hier=tb_sync_fifo_regression.dut
+000022  point: type=toggle comment=memory[0][5]:0->1 hier=tb_sync_fifo_regression.dut
+000021  point: type=toggle comment=memory[0][5]:1->0 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[0][6]:0->1 hier=tb_sync_fifo_regression.dut
+000017  point: type=toggle comment=memory[0][6]:1->0 hier=tb_sync_fifo_regression.dut
+000021  point: type=toggle comment=memory[0][7]:0->1 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[0][7]:1->0 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[10][0]:0->1 hier=tb_sync_fifo_regression.dut
+000017  point: type=toggle comment=memory[10][0]:1->0 hier=tb_sync_fifo_regression.dut
+000022  point: type=toggle comment=memory[10][1]:0->1 hier=tb_sync_fifo_regression.dut
+000021  point: type=toggle comment=memory[10][1]:1->0 hier=tb_sync_fifo_regression.dut
+000017  point: type=toggle comment=memory[10][2]:0->1 hier=tb_sync_fifo_regression.dut
+000014  point: type=toggle comment=memory[10][2]:1->0 hier=tb_sync_fifo_regression.dut
+000022  point: type=toggle comment=memory[10][3]:0->1 hier=tb_sync_fifo_regression.dut
+000020  point: type=toggle comment=memory[10][3]:1->0 hier=tb_sync_fifo_regression.dut
+000024  point: type=toggle comment=memory[10][4]:0->1 hier=tb_sync_fifo_regression.dut
+000023  point: type=toggle comment=memory[10][4]:1->0 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=memory[10][5]:0->1 hier=tb_sync_fifo_regression.dut
+000011  point: type=toggle comment=memory[10][5]:1->0 hier=tb_sync_fifo_regression.dut
+000015  point: type=toggle comment=memory[10][6]:0->1 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[10][6]:1->0 hier=tb_sync_fifo_regression.dut
+000016  point: type=toggle comment=memory[10][7]:0->1 hier=tb_sync_fifo_regression.dut
+000014  point: type=toggle comment=memory[10][7]:1->0 hier=tb_sync_fifo_regression.dut
+000017  point: type=toggle comment=memory[11][0]:0->1 hier=tb_sync_fifo_regression.dut
+000015  point: type=toggle comment=memory[11][0]:1->0 hier=tb_sync_fifo_regression.dut
+000021  point: type=toggle comment=memory[11][1]:0->1 hier=tb_sync_fifo_regression.dut
+000021  point: type=toggle comment=memory[11][1]:1->0 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[11][2]:0->1 hier=tb_sync_fifo_regression.dut
+000017  point: type=toggle comment=memory[11][2]:1->0 hier=tb_sync_fifo_regression.dut
+000024  point: type=toggle comment=memory[11][3]:0->1 hier=tb_sync_fifo_regression.dut
+000021  point: type=toggle comment=memory[11][3]:1->0 hier=tb_sync_fifo_regression.dut
+000020  point: type=toggle comment=memory[11][4]:0->1 hier=tb_sync_fifo_regression.dut
+000018  point: type=toggle comment=memory[11][4]:1->0 hier=tb_sync_fifo_regression.dut
+000016  point: type=toggle comment=memory[11][5]:0->1 hier=tb_sync_fifo_regression.dut
+000014  point: type=toggle comment=memory[11][5]:1->0 hier=tb_sync_fifo_regression.dut
+000018  point: type=toggle comment=memory[11][6]:0->1 hier=tb_sync_fifo_regression.dut
+000016  point: type=toggle comment=memory[11][6]:1->0 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[11][7]:0->1 hier=tb_sync_fifo_regression.dut
+000018  point: type=toggle comment=memory[11][7]:1->0 hier=tb_sync_fifo_regression.dut
+000016  point: type=toggle comment=memory[12][0]:0->1 hier=tb_sync_fifo_regression.dut
+000014  point: type=toggle comment=memory[12][0]:1->0 hier=tb_sync_fifo_regression.dut
+000022  point: type=toggle comment=memory[12][1]:0->1 hier=tb_sync_fifo_regression.dut
+000020  point: type=toggle comment=memory[12][1]:1->0 hier=tb_sync_fifo_regression.dut
+000022  point: type=toggle comment=memory[12][2]:0->1 hier=tb_sync_fifo_regression.dut
+000021  point: type=toggle comment=memory[12][2]:1->0 hier=tb_sync_fifo_regression.dut
+000020  point: type=toggle comment=memory[12][3]:0->1 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[12][3]:1->0 hier=tb_sync_fifo_regression.dut
+000021  point: type=toggle comment=memory[12][4]:0->1 hier=tb_sync_fifo_regression.dut
+000020  point: type=toggle comment=memory[12][4]:1->0 hier=tb_sync_fifo_regression.dut
+000020  point: type=toggle comment=memory[12][5]:0->1 hier=tb_sync_fifo_regression.dut
+000018  point: type=toggle comment=memory[12][5]:1->0 hier=tb_sync_fifo_regression.dut
+000017  point: type=toggle comment=memory[12][6]:0->1 hier=tb_sync_fifo_regression.dut
+000016  point: type=toggle comment=memory[12][6]:1->0 hier=tb_sync_fifo_regression.dut
+000017  point: type=toggle comment=memory[12][7]:0->1 hier=tb_sync_fifo_regression.dut
+000016  point: type=toggle comment=memory[12][7]:1->0 hier=tb_sync_fifo_regression.dut
+000020  point: type=toggle comment=memory[13][0]:0->1 hier=tb_sync_fifo_regression.dut
+000018  point: type=toggle comment=memory[13][0]:1->0 hier=tb_sync_fifo_regression.dut
+000017  point: type=toggle comment=memory[13][1]:0->1 hier=tb_sync_fifo_regression.dut
+000016  point: type=toggle comment=memory[13][1]:1->0 hier=tb_sync_fifo_regression.dut
+000020  point: type=toggle comment=memory[13][2]:0->1 hier=tb_sync_fifo_regression.dut
+000018  point: type=toggle comment=memory[13][2]:1->0 hier=tb_sync_fifo_regression.dut
+000018  point: type=toggle comment=memory[13][3]:0->1 hier=tb_sync_fifo_regression.dut
+000017  point: type=toggle comment=memory[13][3]:1->0 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[13][4]:0->1 hier=tb_sync_fifo_regression.dut
+000018  point: type=toggle comment=memory[13][4]:1->0 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[13][5]:0->1 hier=tb_sync_fifo_regression.dut
+000016  point: type=toggle comment=memory[13][5]:1->0 hier=tb_sync_fifo_regression.dut
+000018  point: type=toggle comment=memory[13][6]:0->1 hier=tb_sync_fifo_regression.dut
+000016  point: type=toggle comment=memory[13][6]:1->0 hier=tb_sync_fifo_regression.dut
+000016  point: type=toggle comment=memory[13][7]:0->1 hier=tb_sync_fifo_regression.dut
+000016  point: type=toggle comment=memory[13][7]:1->0 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[14][0]:0->1 hier=tb_sync_fifo_regression.dut
+000018  point: type=toggle comment=memory[14][0]:1->0 hier=tb_sync_fifo_regression.dut
+000018  point: type=toggle comment=memory[14][1]:0->1 hier=tb_sync_fifo_regression.dut
+000015  point: type=toggle comment=memory[14][1]:1->0 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[14][2]:0->1 hier=tb_sync_fifo_regression.dut
+000018  point: type=toggle comment=memory[14][2]:1->0 hier=tb_sync_fifo_regression.dut
+000018  point: type=toggle comment=memory[14][3]:0->1 hier=tb_sync_fifo_regression.dut
+000017  point: type=toggle comment=memory[14][3]:1->0 hier=tb_sync_fifo_regression.dut
+000017  point: type=toggle comment=memory[14][4]:0->1 hier=tb_sync_fifo_regression.dut
+000015  point: type=toggle comment=memory[14][4]:1->0 hier=tb_sync_fifo_regression.dut
+000016  point: type=toggle comment=memory[14][5]:0->1 hier=tb_sync_fifo_regression.dut
+000016  point: type=toggle comment=memory[14][5]:1->0 hier=tb_sync_fifo_regression.dut
+000017  point: type=toggle comment=memory[14][6]:0->1 hier=tb_sync_fifo_regression.dut
+000015  point: type=toggle comment=memory[14][6]:1->0 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[14][7]:0->1 hier=tb_sync_fifo_regression.dut
+000017  point: type=toggle comment=memory[14][7]:1->0 hier=tb_sync_fifo_regression.dut
+000016  point: type=toggle comment=memory[15][0]:0->1 hier=tb_sync_fifo_regression.dut
+000015  point: type=toggle comment=memory[15][0]:1->0 hier=tb_sync_fifo_regression.dut
+000020  point: type=toggle comment=memory[15][1]:0->1 hier=tb_sync_fifo_regression.dut
+000018  point: type=toggle comment=memory[15][1]:1->0 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[15][2]:0->1 hier=tb_sync_fifo_regression.dut
+000016  point: type=toggle comment=memory[15][2]:1->0 hier=tb_sync_fifo_regression.dut
+000014  point: type=toggle comment=memory[15][3]:0->1 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=memory[15][3]:1->0 hier=tb_sync_fifo_regression.dut
+000017  point: type=toggle comment=memory[15][4]:0->1 hier=tb_sync_fifo_regression.dut
+000016  point: type=toggle comment=memory[15][4]:1->0 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=memory[15][5]:0->1 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[15][5]:1->0 hier=tb_sync_fifo_regression.dut
+000020  point: type=toggle comment=memory[15][6]:0->1 hier=tb_sync_fifo_regression.dut
+000018  point: type=toggle comment=memory[15][6]:1->0 hier=tb_sync_fifo_regression.dut
+000015  point: type=toggle comment=memory[15][7]:0->1 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=memory[15][7]:1->0 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[1][0]:0->1 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[1][0]:1->0 hier=tb_sync_fifo_regression.dut
+000017  point: type=toggle comment=memory[1][1]:0->1 hier=tb_sync_fifo_regression.dut
+000016  point: type=toggle comment=memory[1][1]:1->0 hier=tb_sync_fifo_regression.dut
+000018  point: type=toggle comment=memory[1][2]:0->1 hier=tb_sync_fifo_regression.dut
+000017  point: type=toggle comment=memory[1][2]:1->0 hier=tb_sync_fifo_regression.dut
+000021  point: type=toggle comment=memory[1][3]:0->1 hier=tb_sync_fifo_regression.dut
+000020  point: type=toggle comment=memory[1][3]:1->0 hier=tb_sync_fifo_regression.dut
+000024  point: type=toggle comment=memory[1][4]:0->1 hier=tb_sync_fifo_regression.dut
+000023  point: type=toggle comment=memory[1][4]:1->0 hier=tb_sync_fifo_regression.dut
+000022  point: type=toggle comment=memory[1][5]:0->1 hier=tb_sync_fifo_regression.dut
+000021  point: type=toggle comment=memory[1][5]:1->0 hier=tb_sync_fifo_regression.dut
+000018  point: type=toggle comment=memory[1][6]:0->1 hier=tb_sync_fifo_regression.dut
+000017  point: type=toggle comment=memory[1][6]:1->0 hier=tb_sync_fifo_regression.dut
+000021  point: type=toggle comment=memory[1][7]:0->1 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[1][7]:1->0 hier=tb_sync_fifo_regression.dut
+000018  point: type=toggle comment=memory[2][0]:0->1 hier=tb_sync_fifo_regression.dut
+000017  point: type=toggle comment=memory[2][0]:1->0 hier=tb_sync_fifo_regression.dut
+000020  point: type=toggle comment=memory[2][1]:0->1 hier=tb_sync_fifo_regression.dut
+000018  point: type=toggle comment=memory[2][1]:1->0 hier=tb_sync_fifo_regression.dut
+000021  point: type=toggle comment=memory[2][2]:0->1 hier=tb_sync_fifo_regression.dut
+000020  point: type=toggle comment=memory[2][2]:1->0 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[2][3]:0->1 hier=tb_sync_fifo_regression.dut
+000016  point: type=toggle comment=memory[2][3]:1->0 hier=tb_sync_fifo_regression.dut
+000024  point: type=toggle comment=memory[2][4]:0->1 hier=tb_sync_fifo_regression.dut
+000023  point: type=toggle comment=memory[2][4]:1->0 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[2][5]:0->1 hier=tb_sync_fifo_regression.dut
+000017  point: type=toggle comment=memory[2][5]:1->0 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[2][6]:0->1 hier=tb_sync_fifo_regression.dut
+000017  point: type=toggle comment=memory[2][6]:1->0 hier=tb_sync_fifo_regression.dut
+000021  point: type=toggle comment=memory[2][7]:0->1 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[2][7]:1->0 hier=tb_sync_fifo_regression.dut
+000022  point: type=toggle comment=memory[3][0]:0->1 hier=tb_sync_fifo_regression.dut
+000022  point: type=toggle comment=memory[3][0]:1->0 hier=tb_sync_fifo_regression.dut
+000021  point: type=toggle comment=memory[3][1]:0->1 hier=tb_sync_fifo_regression.dut
+000018  point: type=toggle comment=memory[3][1]:1->0 hier=tb_sync_fifo_regression.dut
+000018  point: type=toggle comment=memory[3][2]:0->1 hier=tb_sync_fifo_regression.dut
+000016  point: type=toggle comment=memory[3][2]:1->0 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[3][3]:0->1 hier=tb_sync_fifo_regression.dut
+000018  point: type=toggle comment=memory[3][3]:1->0 hier=tb_sync_fifo_regression.dut
+000017  point: type=toggle comment=memory[3][4]:0->1 hier=tb_sync_fifo_regression.dut
+000015  point: type=toggle comment=memory[3][4]:1->0 hier=tb_sync_fifo_regression.dut
+000018  point: type=toggle comment=memory[3][5]:0->1 hier=tb_sync_fifo_regression.dut
+000017  point: type=toggle comment=memory[3][5]:1->0 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[3][6]:0->1 hier=tb_sync_fifo_regression.dut
+000017  point: type=toggle comment=memory[3][6]:1->0 hier=tb_sync_fifo_regression.dut
+000017  point: type=toggle comment=memory[3][7]:0->1 hier=tb_sync_fifo_regression.dut
+000015  point: type=toggle comment=memory[3][7]:1->0 hier=tb_sync_fifo_regression.dut
+000021  point: type=toggle comment=memory[4][0]:0->1 hier=tb_sync_fifo_regression.dut
+000020  point: type=toggle comment=memory[4][0]:1->0 hier=tb_sync_fifo_regression.dut
+000022  point: type=toggle comment=memory[4][1]:0->1 hier=tb_sync_fifo_regression.dut
+000021  point: type=toggle comment=memory[4][1]:1->0 hier=tb_sync_fifo_regression.dut
+000018  point: type=toggle comment=memory[4][2]:0->1 hier=tb_sync_fifo_regression.dut
+000017  point: type=toggle comment=memory[4][2]:1->0 hier=tb_sync_fifo_regression.dut
+000016  point: type=toggle comment=memory[4][3]:0->1 hier=tb_sync_fifo_regression.dut
+000015  point: type=toggle comment=memory[4][3]:1->0 hier=tb_sync_fifo_regression.dut
+000016  point: type=toggle comment=memory[4][4]:0->1 hier=tb_sync_fifo_regression.dut
+000015  point: type=toggle comment=memory[4][4]:1->0 hier=tb_sync_fifo_regression.dut
+000018  point: type=toggle comment=memory[4][5]:0->1 hier=tb_sync_fifo_regression.dut
+000015  point: type=toggle comment=memory[4][5]:1->0 hier=tb_sync_fifo_regression.dut
+000016  point: type=toggle comment=memory[4][6]:0->1 hier=tb_sync_fifo_regression.dut
+000014  point: type=toggle comment=memory[4][6]:1->0 hier=tb_sync_fifo_regression.dut
+000015  point: type=toggle comment=memory[4][7]:0->1 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=memory[4][7]:1->0 hier=tb_sync_fifo_regression.dut
+000018  point: type=toggle comment=memory[5][0]:0->1 hier=tb_sync_fifo_regression.dut
+000015  point: type=toggle comment=memory[5][0]:1->0 hier=tb_sync_fifo_regression.dut
+000021  point: type=toggle comment=memory[5][1]:0->1 hier=tb_sync_fifo_regression.dut
+000018  point: type=toggle comment=memory[5][1]:1->0 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[5][2]:0->1 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[5][2]:1->0 hier=tb_sync_fifo_regression.dut
+000018  point: type=toggle comment=memory[5][3]:0->1 hier=tb_sync_fifo_regression.dut
+000018  point: type=toggle comment=memory[5][3]:1->0 hier=tb_sync_fifo_regression.dut
+000021  point: type=toggle comment=memory[5][4]:0->1 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[5][4]:1->0 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[5][5]:0->1 hier=tb_sync_fifo_regression.dut
+000018  point: type=toggle comment=memory[5][5]:1->0 hier=tb_sync_fifo_regression.dut
+000016  point: type=toggle comment=memory[5][6]:0->1 hier=tb_sync_fifo_regression.dut
+000015  point: type=toggle comment=memory[5][6]:1->0 hier=tb_sync_fifo_regression.dut
+000017  point: type=toggle comment=memory[5][7]:0->1 hier=tb_sync_fifo_regression.dut
+000017  point: type=toggle comment=memory[5][7]:1->0 hier=tb_sync_fifo_regression.dut
+000018  point: type=toggle comment=memory[6][0]:0->1 hier=tb_sync_fifo_regression.dut
+000017  point: type=toggle comment=memory[6][0]:1->0 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[6][1]:0->1 hier=tb_sync_fifo_regression.dut
+000017  point: type=toggle comment=memory[6][1]:1->0 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[6][2]:0->1 hier=tb_sync_fifo_regression.dut
+000018  point: type=toggle comment=memory[6][2]:1->0 hier=tb_sync_fifo_regression.dut
+000018  point: type=toggle comment=memory[6][3]:0->1 hier=tb_sync_fifo_regression.dut
+000015  point: type=toggle comment=memory[6][3]:1->0 hier=tb_sync_fifo_regression.dut
+000020  point: type=toggle comment=memory[6][4]:0->1 hier=tb_sync_fifo_regression.dut
+000017  point: type=toggle comment=memory[6][4]:1->0 hier=tb_sync_fifo_regression.dut
+000020  point: type=toggle comment=memory[6][5]:0->1 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[6][5]:1->0 hier=tb_sync_fifo_regression.dut
+000022  point: type=toggle comment=memory[6][6]:0->1 hier=tb_sync_fifo_regression.dut
+000021  point: type=toggle comment=memory[6][6]:1->0 hier=tb_sync_fifo_regression.dut
+000016  point: type=toggle comment=memory[6][7]:0->1 hier=tb_sync_fifo_regression.dut
+000015  point: type=toggle comment=memory[6][7]:1->0 hier=tb_sync_fifo_regression.dut
+000024  point: type=toggle comment=memory[7][0]:0->1 hier=tb_sync_fifo_regression.dut
+000021  point: type=toggle comment=memory[7][0]:1->0 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[7][1]:0->1 hier=tb_sync_fifo_regression.dut
+000017  point: type=toggle comment=memory[7][1]:1->0 hier=tb_sync_fifo_regression.dut
+000022  point: type=toggle comment=memory[7][2]:0->1 hier=tb_sync_fifo_regression.dut
+000020  point: type=toggle comment=memory[7][2]:1->0 hier=tb_sync_fifo_regression.dut
+000021  point: type=toggle comment=memory[7][3]:0->1 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[7][3]:1->0 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[7][4]:0->1 hier=tb_sync_fifo_regression.dut
+000017  point: type=toggle comment=memory[7][4]:1->0 hier=tb_sync_fifo_regression.dut
+000014  point: type=toggle comment=memory[7][5]:0->1 hier=tb_sync_fifo_regression.dut
+000013  point: type=toggle comment=memory[7][5]:1->0 hier=tb_sync_fifo_regression.dut
+000016  point: type=toggle comment=memory[7][6]:0->1 hier=tb_sync_fifo_regression.dut
+000016  point: type=toggle comment=memory[7][6]:1->0 hier=tb_sync_fifo_regression.dut
+000020  point: type=toggle comment=memory[7][7]:0->1 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[7][7]:1->0 hier=tb_sync_fifo_regression.dut
+000016  point: type=toggle comment=memory[8][0]:0->1 hier=tb_sync_fifo_regression.dut
+000015  point: type=toggle comment=memory[8][0]:1->0 hier=tb_sync_fifo_regression.dut
+000014  point: type=toggle comment=memory[8][1]:0->1 hier=tb_sync_fifo_regression.dut
+000012  point: type=toggle comment=memory[8][1]:1->0 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[8][2]:0->1 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[8][2]:1->0 hier=tb_sync_fifo_regression.dut
+000020  point: type=toggle comment=memory[8][3]:0->1 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[8][3]:1->0 hier=tb_sync_fifo_regression.dut
+000021  point: type=toggle comment=memory[8][4]:0->1 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[8][4]:1->0 hier=tb_sync_fifo_regression.dut
+000018  point: type=toggle comment=memory[8][5]:0->1 hier=tb_sync_fifo_regression.dut
+000015  point: type=toggle comment=memory[8][5]:1->0 hier=tb_sync_fifo_regression.dut
+000020  point: type=toggle comment=memory[8][6]:0->1 hier=tb_sync_fifo_regression.dut
+000017  point: type=toggle comment=memory[8][6]:1->0 hier=tb_sync_fifo_regression.dut
+000018  point: type=toggle comment=memory[8][7]:0->1 hier=tb_sync_fifo_regression.dut
+000016  point: type=toggle comment=memory[8][7]:1->0 hier=tb_sync_fifo_regression.dut
+000021  point: type=toggle comment=memory[9][0]:0->1 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[9][0]:1->0 hier=tb_sync_fifo_regression.dut
+000020  point: type=toggle comment=memory[9][1]:0->1 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[9][1]:1->0 hier=tb_sync_fifo_regression.dut
+000014  point: type=toggle comment=memory[9][2]:0->1 hier=tb_sync_fifo_regression.dut
+000014  point: type=toggle comment=memory[9][2]:1->0 hier=tb_sync_fifo_regression.dut
+000016  point: type=toggle comment=memory[9][3]:0->1 hier=tb_sync_fifo_regression.dut
+000015  point: type=toggle comment=memory[9][3]:1->0 hier=tb_sync_fifo_regression.dut
+000019  point: type=toggle comment=memory[9][4]:0->1 hier=tb_sync_fifo_regression.dut
+000017  point: type=toggle comment=memory[9][4]:1->0 hier=tb_sync_fifo_regression.dut
+000017  point: type=toggle comment=memory[9][5]:0->1 hier=tb_sync_fifo_regression.dut
+000015  point: type=toggle comment=memory[9][5]:1->0 hier=tb_sync_fifo_regression.dut
+000016  point: type=toggle comment=memory[9][6]:0->1 hier=tb_sync_fifo_regression.dut
+000016  point: type=toggle comment=memory[9][6]:1->0 hier=tb_sync_fifo_regression.dut
+000017  point: type=toggle comment=memory[9][7]:0->1 hier=tb_sync_fifo_regression.dut
+000017  point: type=toggle comment=memory[9][7]:1->0 hier=tb_sync_fifo_regression.dut
        
 000617     logic [PTR_WIDTH-1:0] wr_ptr;
+000617  point: type=toggle comment=wr_ptr[0]:0->1 hier=tb_sync_fifo_regression.dut
+000617  point: type=toggle comment=wr_ptr[0]:1->0 hier=tb_sync_fifo_regression.dut
+000309  point: type=toggle comment=wr_ptr[1]:0->1 hier=tb_sync_fifo_regression.dut
+000308  point: type=toggle comment=wr_ptr[1]:1->0 hier=tb_sync_fifo_regression.dut
+000156  point: type=toggle comment=wr_ptr[2]:0->1 hier=tb_sync_fifo_regression.dut
+000155  point: type=toggle comment=wr_ptr[2]:1->0 hier=tb_sync_fifo_regression.dut
+000077  point: type=toggle comment=wr_ptr[3]:0->1 hier=tb_sync_fifo_regression.dut
+000075  point: type=toggle comment=wr_ptr[3]:1->0 hier=tb_sync_fifo_regression.dut
+000039  point: type=toggle comment=wr_ptr[4]:0->1 hier=tb_sync_fifo_regression.dut
+000039  point: type=toggle comment=wr_ptr[4]:1->0 hier=tb_sync_fifo_regression.dut
 000617     logic [PTR_WIDTH-1:0] rd_ptr;
+000617  point: type=toggle comment=rd_ptr[0]:0->1 hier=tb_sync_fifo_regression.dut
+000617  point: type=toggle comment=rd_ptr[0]:1->0 hier=tb_sync_fifo_regression.dut
+000309  point: type=toggle comment=rd_ptr[1]:0->1 hier=tb_sync_fifo_regression.dut
+000308  point: type=toggle comment=rd_ptr[1]:1->0 hier=tb_sync_fifo_regression.dut
+000153  point: type=toggle comment=rd_ptr[2]:0->1 hier=tb_sync_fifo_regression.dut
+000152  point: type=toggle comment=rd_ptr[2]:1->0 hier=tb_sync_fifo_regression.dut
+000077  point: type=toggle comment=rd_ptr[3]:0->1 hier=tb_sync_fifo_regression.dut
+000075  point: type=toggle comment=rd_ptr[3]:1->0 hier=tb_sync_fifo_regression.dut
+000039  point: type=toggle comment=rd_ptr[4]:0->1 hier=tb_sync_fifo_regression.dut
+000039  point: type=toggle comment=rd_ptr[4]:1->0 hier=tb_sync_fifo_regression.dut
        
 000759     logic wr_accept;
+000759  point: type=toggle comment=wr_accept:0->1 hier=tb_sync_fifo_regression.dut
+000759  point: type=toggle comment=wr_accept:1->0 hier=tb_sync_fifo_regression.dut
 000770     logic rd_accept;
+000770  point: type=toggle comment=rd_accept:0->1 hier=tb_sync_fifo_regression.dut
+000770  point: type=toggle comment=rd_accept:1->0 hier=tb_sync_fifo_regression.dut
        
        
            assign empty = (wr_ptr == rd_ptr);
        
            assign full =
 002066         (wr_ptr[PTR_WIDTH-1] != rd_ptr[PTR_WIDTH-1]) &&
+002066  point: type=expr comment=((wr_ptr[$unsigned(3'((PTR_WIDTH - 32'sh1)))+:1] != rd_ptr[$unsigned(3'((PTR_WIDTH - 32'sh1)))+:1])==0) => 0 hier=tb_sync_fifo_regression.dut
+000579  point: type=expr comment=((wr_ptr[$unsigned(3'((PTR_WIDTH - 32'sh1)))+:1] != rd_ptr[$unsigned(3'((PTR_WIDTH - 32'sh1)))+:1])==1 && (wr_ptr[3:0] == rd_ptr[3:0])==1) => 1 hier=tb_sync_fifo_regression.dut
+001988  point: type=expr comment=((wr_ptr[3:0] == rd_ptr[3:0])==0) => 0 hier=tb_sync_fifo_regression.dut
                (wr_ptr[ADDR_WIDTH-1:0] == rd_ptr[ADDR_WIDTH-1:0]);
        
            assign occupancy = wr_ptr - rd_ptr;
        
 013670     assign wr_accept = wr_en && !full;
+004632  point: type=expr comment=(full==1) => 0 hier=tb_sync_fifo_regression.dut
+013670  point: type=expr comment=(wr_en==0) => 0 hier=tb_sync_fifo_regression.dut
+009232  point: type=expr comment=(wr_en==1 && full==0) => 1 hier=tb_sync_fifo_regression.dut
 013262     assign rd_accept = rd_en && !empty;
+006352  point: type=expr comment=(empty==1) => 0 hier=tb_sync_fifo_regression.dut
+013262  point: type=expr comment=(rd_en==0) => 0 hier=tb_sync_fifo_regression.dut
+008688  point: type=expr comment=(rd_en==1 && empty==0) => 1 hier=tb_sync_fifo_regression.dut
        
        
 003364     always_ff @(posedge clk) begin
+003364  point: type=line comment=block hier=tb_sync_fifo_regression.dut
 003355         if (!rst_n) begin
+000009  point: type=expr comment=(rst_n==0) => 1 hier=tb_sync_fifo_regression.dut
+003355  point: type=expr comment=(rst_n==1) => 0 hier=tb_sync_fifo_regression.dut
+000009  point: type=branch comment=elsif hier=tb_sync_fifo_regression.dut
+000009  point: type=line comment=elsif hier=tb_sync_fifo_regression.dut
 000009             wr_ptr <= '0;
+000009  point: type=branch comment=elsif hier=tb_sync_fifo_regression.dut
+000009  point: type=line comment=elsif hier=tb_sync_fifo_regression.dut
                end
 002121         else if (wr_accept) begin
+001234  point: type=branch comment=if hier=tb_sync_fifo_regression.dut
+001234  point: type=line comment=if hier=tb_sync_fifo_regression.dut
+002121  point: type=branch comment=else hier=tb_sync_fifo_regression.dut
+002121  point: type=line comment=else hier=tb_sync_fifo_regression.dut
 001234             memory[wr_ptr[ADDR_WIDTH-1:0]] <= data_in;
+001234  point: type=branch comment=if hier=tb_sync_fifo_regression.dut
+001234  point: type=line comment=if hier=tb_sync_fifo_regression.dut
 001234             wr_ptr <= wr_ptr + 1'b1;
+001234  point: type=branch comment=if hier=tb_sync_fifo_regression.dut
+001234  point: type=line comment=if hier=tb_sync_fifo_regression.dut
                end
            end
        
        
 003364     always_ff @(posedge clk) begin
+003364  point: type=line comment=block hier=tb_sync_fifo_regression.dut
 003355         if (!rst_n) begin
+003355  point: type=branch comment=else hier=tb_sync_fifo_regression.dut
+003355  point: type=line comment=else hier=tb_sync_fifo_regression.dut
+000009  point: type=expr comment=(rst_n==0) => 1 hier=tb_sync_fifo_regression.dut
+003355  point: type=expr comment=(rst_n==1) => 0 hier=tb_sync_fifo_regression.dut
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
 003355         else begin
+003355  point: type=branch comment=else hier=tb_sync_fifo_regression.dut
+003355  point: type=line comment=else hier=tb_sync_fifo_regression.dut
 003355             rd_valid <= rd_accept;
+003355  point: type=branch comment=else hier=tb_sync_fifo_regression.dut
+003355  point: type=line comment=else hier=tb_sync_fifo_regression.dut
        
 002124             if (rd_accept) begin
+001231  point: type=branch comment=if hier=tb_sync_fifo_regression.dut
+001231  point: type=line comment=if hier=tb_sync_fifo_regression.dut
+002124  point: type=branch comment=else hier=tb_sync_fifo_regression.dut
+002124  point: type=line comment=else hier=tb_sync_fifo_regression.dut
 001231                 data_out <= memory[rd_ptr[ADDR_WIDTH-1:0]];
+001231  point: type=branch comment=if hier=tb_sync_fifo_regression.dut
+001231  point: type=line comment=if hier=tb_sync_fifo_regression.dut
 001231                 rd_ptr   <= rd_ptr + 1'b1;
+001231  point: type=branch comment=if hier=tb_sync_fifo_regression.dut
+001231  point: type=line comment=if hier=tb_sync_fifo_regression.dut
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
        
