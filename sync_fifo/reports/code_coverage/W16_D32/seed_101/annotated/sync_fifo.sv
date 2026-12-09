//      // verilator_coverage annotation
        `timescale 1ns/1ps
        `default_nettype none
        
        
        module sync_fifo #(
            parameter integer DATA_WIDTH = 8,
            parameter integer FIFO_DEPTH = 16
        )(
 001219     input  logic                         clk,
+001219  point: type=toggle comment=clk:0->1 hier=tb_sync_fifo_regression.dut
+001218  point: type=toggle comment=clk:1->0 hier=tb_sync_fifo_regression.dut
 000002     input  logic                         rst_n,
+000002  point: type=toggle comment=rst_n:0->1 hier=tb_sync_fifo_regression.dut
+000001  point: type=toggle comment=rst_n:1->0 hier=tb_sync_fifo_regression.dut
        
 000276     input  logic                         wr_en,
+000276  point: type=toggle comment=wr_en:0->1 hier=tb_sync_fifo_regression.dut
+000276  point: type=toggle comment=wr_en:1->0 hier=tb_sync_fifo_regression.dut
 000287     input  logic                         rd_en,
+000287  point: type=toggle comment=rd_en:0->1 hier=tb_sync_fifo_regression.dut
+000287  point: type=toggle comment=rd_en:1->0 hier=tb_sync_fifo_regression.dut
 000309     input  logic [DATA_WIDTH-1:0]        data_in,
+000300  point: type=toggle comment=data_in[0]:0->1 hier=tb_sync_fifo_regression.dut
+000300  point: type=toggle comment=data_in[0]:1->0 hier=tb_sync_fifo_regression.dut
+000235  point: type=toggle comment=data_in[10]:0->1 hier=tb_sync_fifo_regression.dut
+000235  point: type=toggle comment=data_in[10]:1->0 hier=tb_sync_fifo_regression.dut
+000258  point: type=toggle comment=data_in[11]:0->1 hier=tb_sync_fifo_regression.dut
+000258  point: type=toggle comment=data_in[11]:1->0 hier=tb_sync_fifo_regression.dut
+000273  point: type=toggle comment=data_in[12]:0->1 hier=tb_sync_fifo_regression.dut
+000273  point: type=toggle comment=data_in[12]:1->0 hier=tb_sync_fifo_regression.dut
+000256  point: type=toggle comment=data_in[13]:0->1 hier=tb_sync_fifo_regression.dut
+000256  point: type=toggle comment=data_in[13]:1->0 hier=tb_sync_fifo_regression.dut
+000252  point: type=toggle comment=data_in[14]:0->1 hier=tb_sync_fifo_regression.dut
+000252  point: type=toggle comment=data_in[14]:1->0 hier=tb_sync_fifo_regression.dut
+000235  point: type=toggle comment=data_in[15]:0->1 hier=tb_sync_fifo_regression.dut
+000235  point: type=toggle comment=data_in[15]:1->0 hier=tb_sync_fifo_regression.dut
+000297  point: type=toggle comment=data_in[1]:0->1 hier=tb_sync_fifo_regression.dut
+000297  point: type=toggle comment=data_in[1]:1->0 hier=tb_sync_fifo_regression.dut
+000309  point: type=toggle comment=data_in[2]:0->1 hier=tb_sync_fifo_regression.dut
+000309  point: type=toggle comment=data_in[2]:1->0 hier=tb_sync_fifo_regression.dut
+000287  point: type=toggle comment=data_in[3]:0->1 hier=tb_sync_fifo_regression.dut
+000287  point: type=toggle comment=data_in[3]:1->0 hier=tb_sync_fifo_regression.dut
+000289  point: type=toggle comment=data_in[4]:0->1 hier=tb_sync_fifo_regression.dut
+000289  point: type=toggle comment=data_in[4]:1->0 hier=tb_sync_fifo_regression.dut
+000275  point: type=toggle comment=data_in[5]:0->1 hier=tb_sync_fifo_regression.dut
+000275  point: type=toggle comment=data_in[5]:1->0 hier=tb_sync_fifo_regression.dut
+000257  point: type=toggle comment=data_in[6]:0->1 hier=tb_sync_fifo_regression.dut
+000257  point: type=toggle comment=data_in[6]:1->0 hier=tb_sync_fifo_regression.dut
+000247  point: type=toggle comment=data_in[7]:0->1 hier=tb_sync_fifo_regression.dut
+000247  point: type=toggle comment=data_in[7]:1->0 hier=tb_sync_fifo_regression.dut
+000257  point: type=toggle comment=data_in[8]:0->1 hier=tb_sync_fifo_regression.dut
+000257  point: type=toggle comment=data_in[8]:1->0 hier=tb_sync_fifo_regression.dut
+000246  point: type=toggle comment=data_in[9]:0->1 hier=tb_sync_fifo_regression.dut
+000246  point: type=toggle comment=data_in[9]:1->0 hier=tb_sync_fifo_regression.dut
        
 000138     output logic [DATA_WIDTH-1:0]        data_out,
+000138  point: type=toggle comment=data_out[0]:0->1 hier=tb_sync_fifo_regression.dut
+000137  point: type=toggle comment=data_out[0]:1->0 hier=tb_sync_fifo_regression.dut
+000092  point: type=toggle comment=data_out[10]:0->1 hier=tb_sync_fifo_regression.dut
+000092  point: type=toggle comment=data_out[10]:1->0 hier=tb_sync_fifo_regression.dut
+000095  point: type=toggle comment=data_out[11]:0->1 hier=tb_sync_fifo_regression.dut
+000094  point: type=toggle comment=data_out[11]:1->0 hier=tb_sync_fifo_regression.dut
+000094  point: type=toggle comment=data_out[12]:0->1 hier=tb_sync_fifo_regression.dut
+000094  point: type=toggle comment=data_out[12]:1->0 hier=tb_sync_fifo_regression.dut
+000088  point: type=toggle comment=data_out[13]:0->1 hier=tb_sync_fifo_regression.dut
+000088  point: type=toggle comment=data_out[13]:1->0 hier=tb_sync_fifo_regression.dut
+000098  point: type=toggle comment=data_out[14]:0->1 hier=tb_sync_fifo_regression.dut
+000097  point: type=toggle comment=data_out[14]:1->0 hier=tb_sync_fifo_regression.dut
+000100  point: type=toggle comment=data_out[15]:0->1 hier=tb_sync_fifo_regression.dut
+000099  point: type=toggle comment=data_out[15]:1->0 hier=tb_sync_fifo_regression.dut
+000127  point: type=toggle comment=data_out[1]:0->1 hier=tb_sync_fifo_regression.dut
+000126  point: type=toggle comment=data_out[1]:1->0 hier=tb_sync_fifo_regression.dut
+000110  point: type=toggle comment=data_out[2]:0->1 hier=tb_sync_fifo_regression.dut
+000110  point: type=toggle comment=data_out[2]:1->0 hier=tb_sync_fifo_regression.dut
+000097  point: type=toggle comment=data_out[3]:0->1 hier=tb_sync_fifo_regression.dut
+000096  point: type=toggle comment=data_out[3]:1->0 hier=tb_sync_fifo_regression.dut
+000096  point: type=toggle comment=data_out[4]:0->1 hier=tb_sync_fifo_regression.dut
+000095  point: type=toggle comment=data_out[4]:1->0 hier=tb_sync_fifo_regression.dut
+000092  point: type=toggle comment=data_out[5]:0->1 hier=tb_sync_fifo_regression.dut
+000092  point: type=toggle comment=data_out[5]:1->0 hier=tb_sync_fifo_regression.dut
+000097  point: type=toggle comment=data_out[6]:0->1 hier=tb_sync_fifo_regression.dut
+000097  point: type=toggle comment=data_out[6]:1->0 hier=tb_sync_fifo_regression.dut
+000099  point: type=toggle comment=data_out[7]:0->1 hier=tb_sync_fifo_regression.dut
+000098  point: type=toggle comment=data_out[7]:1->0 hier=tb_sync_fifo_regression.dut
+000095  point: type=toggle comment=data_out[8]:0->1 hier=tb_sync_fifo_regression.dut
+000094  point: type=toggle comment=data_out[8]:1->0 hier=tb_sync_fifo_regression.dut
+000098  point: type=toggle comment=data_out[9]:0->1 hier=tb_sync_fifo_regression.dut
+000098  point: type=toggle comment=data_out[9]:1->0 hier=tb_sync_fifo_regression.dut
 000051     output logic                         full,
+000051  point: type=toggle comment=full:0->1 hier=tb_sync_fifo_regression.dut
+000051  point: type=toggle comment=full:1->0 hier=tb_sync_fifo_regression.dut
 000131     output logic                         empty,
+000131  point: type=toggle comment=empty:0->1 hier=tb_sync_fifo_regression.dut
+000130  point: type=toggle comment=empty:1->0 hier=tb_sync_fifo_regression.dut
 000285     output logic                         rd_valid,
+000285  point: type=toggle comment=rd_valid:0->1 hier=tb_sync_fifo_regression.dut
+000285  point: type=toggle comment=rd_valid:1->0 hier=tb_sync_fifo_regression.dut
 000398     output logic [$clog2(FIFO_DEPTH):0]  occupancy
+000398  point: type=toggle comment=occupancy[0]:0->1 hier=tb_sync_fifo_regression.dut
+000398  point: type=toggle comment=occupancy[0]:1->0 hier=tb_sync_fifo_regression.dut
+000168  point: type=toggle comment=occupancy[1]:0->1 hier=tb_sync_fifo_regression.dut
+000168  point: type=toggle comment=occupancy[1]:1->0 hier=tb_sync_fifo_regression.dut
+000096  point: type=toggle comment=occupancy[2]:0->1 hier=tb_sync_fifo_regression.dut
+000096  point: type=toggle comment=occupancy[2]:1->0 hier=tb_sync_fifo_regression.dut
+000064  point: type=toggle comment=occupancy[3]:0->1 hier=tb_sync_fifo_regression.dut
+000064  point: type=toggle comment=occupancy[3]:1->0 hier=tb_sync_fifo_regression.dut
+000055  point: type=toggle comment=occupancy[4]:0->1 hier=tb_sync_fifo_regression.dut
+000055  point: type=toggle comment=occupancy[4]:1->0 hier=tb_sync_fifo_regression.dut
+000051  point: type=toggle comment=occupancy[5]:0->1 hier=tb_sync_fifo_regression.dut
+000051  point: type=toggle comment=occupancy[5]:1->0 hier=tb_sync_fifo_regression.dut
        );
        
            localparam integer ADDR_WIDTH = (FIFO_DEPTH >= 2) ? $clog2(FIFO_DEPTH) : 1;
            localparam integer PTR_WIDTH  = ADDR_WIDTH + 1;
        
            logic [DATA_WIDTH-1:0] memory [0:FIFO_DEPTH-1];
        
 000238     logic [PTR_WIDTH-1:0] wr_ptr;
+000238  point: type=toggle comment=wr_ptr[0]:0->1 hier=tb_sync_fifo_regression.dut
+000238  point: type=toggle comment=wr_ptr[0]:1->0 hier=tb_sync_fifo_regression.dut
+000119  point: type=toggle comment=wr_ptr[1]:0->1 hier=tb_sync_fifo_regression.dut
+000119  point: type=toggle comment=wr_ptr[1]:1->0 hier=tb_sync_fifo_regression.dut
+000060  point: type=toggle comment=wr_ptr[2]:0->1 hier=tb_sync_fifo_regression.dut
+000060  point: type=toggle comment=wr_ptr[2]:1->0 hier=tb_sync_fifo_regression.dut
+000030  point: type=toggle comment=wr_ptr[3]:0->1 hier=tb_sync_fifo_regression.dut
+000029  point: type=toggle comment=wr_ptr[3]:1->0 hier=tb_sync_fifo_regression.dut
+000015  point: type=toggle comment=wr_ptr[4]:0->1 hier=tb_sync_fifo_regression.dut
+000014  point: type=toggle comment=wr_ptr[4]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=wr_ptr[5]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=wr_ptr[5]:1->0 hier=tb_sync_fifo_regression.dut
 000238     logic [PTR_WIDTH-1:0] rd_ptr;
+000238  point: type=toggle comment=rd_ptr[0]:0->1 hier=tb_sync_fifo_regression.dut
+000238  point: type=toggle comment=rd_ptr[0]:1->0 hier=tb_sync_fifo_regression.dut
+000119  point: type=toggle comment=rd_ptr[1]:0->1 hier=tb_sync_fifo_regression.dut
+000119  point: type=toggle comment=rd_ptr[1]:1->0 hier=tb_sync_fifo_regression.dut
+000059  point: type=toggle comment=rd_ptr[2]:0->1 hier=tb_sync_fifo_regression.dut
+000059  point: type=toggle comment=rd_ptr[2]:1->0 hier=tb_sync_fifo_regression.dut
+000030  point: type=toggle comment=rd_ptr[3]:0->1 hier=tb_sync_fifo_regression.dut
+000029  point: type=toggle comment=rd_ptr[3]:1->0 hier=tb_sync_fifo_regression.dut
+000015  point: type=toggle comment=rd_ptr[4]:0->1 hier=tb_sync_fifo_regression.dut
+000014  point: type=toggle comment=rd_ptr[4]:1->0 hier=tb_sync_fifo_regression.dut
+000008  point: type=toggle comment=rd_ptr[5]:0->1 hier=tb_sync_fifo_regression.dut
+000007  point: type=toggle comment=rd_ptr[5]:1->0 hier=tb_sync_fifo_regression.dut
        
 000277     logic wr_accept;
+000277  point: type=toggle comment=wr_accept:0->1 hier=tb_sync_fifo_regression.dut
+000277  point: type=toggle comment=wr_accept:1->0 hier=tb_sync_fifo_regression.dut
 000291     logic rd_accept;
+000291  point: type=toggle comment=rd_accept:0->1 hier=tb_sync_fifo_regression.dut
+000291  point: type=toggle comment=rd_accept:1->0 hier=tb_sync_fifo_regression.dut
        
        
            assign empty = (wr_ptr == rd_ptr);
        
            assign full =
 000828         (wr_ptr[PTR_WIDTH-1] != rd_ptr[PTR_WIDTH-1]) &&
+000828  point: type=expr comment=((wr_ptr[$unsigned(3'((PTR_WIDTH - 32'sh1)))+:1] != rd_ptr[$unsigned(3'((PTR_WIDTH - 32'sh1)))+:1])==0) => 0 hier=tb_sync_fifo_regression.dut
+000181  point: type=expr comment=((wr_ptr[$unsigned(3'((PTR_WIDTH - 32'sh1)))+:1] != rd_ptr[$unsigned(3'((PTR_WIDTH - 32'sh1)))+:1])==1 && (wr_ptr[4:0] == rd_ptr[4:0])==1) => 1 hier=tb_sync_fifo_regression.dut
+000753  point: type=expr comment=((wr_ptr[4:0] == rd_ptr[4:0])==0) => 0 hier=tb_sync_fifo_regression.dut
                (wr_ptr[ADDR_WIDTH-1:0] == rd_ptr[ADDR_WIDTH-1:0]);
        
            assign occupancy = wr_ptr - rd_ptr;
        
 004890     assign wr_accept = wr_en && !full;
+001448  point: type=expr comment=(full==1) => 0 hier=tb_sync_fifo_regression.dut
+004890  point: type=expr comment=(wr_en==0) => 0 hier=tb_sync_fifo_regression.dut
+003608  point: type=expr comment=(wr_en==1 && full==0) => 1 hier=tb_sync_fifo_regression.dut
 004722     assign rd_accept = rd_en && !empty;
+002272  point: type=expr comment=(empty==1) => 0 hier=tb_sync_fifo_regression.dut
+004722  point: type=expr comment=(rd_en==0) => 0 hier=tb_sync_fifo_regression.dut
+003312  point: type=expr comment=(rd_en==1 && empty==0) => 1 hier=tb_sync_fifo_regression.dut
        
        
 001219     always_ff @(posedge clk) begin
+001219  point: type=line comment=block hier=tb_sync_fifo_regression.dut
 001216         if (!rst_n) begin
+000003  point: type=expr comment=(rst_n==0) => 1 hier=tb_sync_fifo_regression.dut
+001216  point: type=expr comment=(rst_n==1) => 0 hier=tb_sync_fifo_regression.dut
+000003  point: type=branch comment=elsif hier=tb_sync_fifo_regression.dut
+000003  point: type=line comment=elsif hier=tb_sync_fifo_regression.dut
 000003             wr_ptr <= '0;
+000003  point: type=branch comment=elsif hier=tb_sync_fifo_regression.dut
+000003  point: type=line comment=elsif hier=tb_sync_fifo_regression.dut
                end
 000740         else if (wr_accept) begin
+000476  point: type=branch comment=if hier=tb_sync_fifo_regression.dut
+000476  point: type=line comment=if hier=tb_sync_fifo_regression.dut
+000740  point: type=branch comment=else hier=tb_sync_fifo_regression.dut
+000740  point: type=line comment=else hier=tb_sync_fifo_regression.dut
 000476             memory[wr_ptr[ADDR_WIDTH-1:0]] <= data_in;
+000476  point: type=branch comment=if hier=tb_sync_fifo_regression.dut
+000476  point: type=line comment=if hier=tb_sync_fifo_regression.dut
 000476             wr_ptr <= wr_ptr + 1'b1;
+000476  point: type=branch comment=if hier=tb_sync_fifo_regression.dut
+000476  point: type=line comment=if hier=tb_sync_fifo_regression.dut
                end
            end
        
        
 001219     always_ff @(posedge clk) begin
+001219  point: type=line comment=block hier=tb_sync_fifo_regression.dut
 001216         if (!rst_n) begin
+001216  point: type=branch comment=else hier=tb_sync_fifo_regression.dut
+001216  point: type=line comment=else hier=tb_sync_fifo_regression.dut
+000003  point: type=expr comment=(rst_n==0) => 1 hier=tb_sync_fifo_regression.dut
+001216  point: type=expr comment=(rst_n==1) => 0 hier=tb_sync_fifo_regression.dut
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
 001216         else begin
+001216  point: type=branch comment=else hier=tb_sync_fifo_regression.dut
+001216  point: type=line comment=else hier=tb_sync_fifo_regression.dut
 001216             rd_valid <= rd_accept;
+001216  point: type=branch comment=else hier=tb_sync_fifo_regression.dut
+001216  point: type=line comment=else hier=tb_sync_fifo_regression.dut
        
 000741             if (rd_accept) begin
+000475  point: type=branch comment=if hier=tb_sync_fifo_regression.dut
+000475  point: type=line comment=if hier=tb_sync_fifo_regression.dut
+000741  point: type=branch comment=else hier=tb_sync_fifo_regression.dut
+000741  point: type=line comment=else hier=tb_sync_fifo_regression.dut
 000475                 data_out <= memory[rd_ptr[ADDR_WIDTH-1:0]];
+000475  point: type=branch comment=if hier=tb_sync_fifo_regression.dut
+000475  point: type=line comment=if hier=tb_sync_fifo_regression.dut
 000475                 rd_ptr   <= rd_ptr + 1'b1;
+000475  point: type=branch comment=if hier=tb_sync_fifo_regression.dut
+000475  point: type=line comment=if hier=tb_sync_fifo_regression.dut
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
        
