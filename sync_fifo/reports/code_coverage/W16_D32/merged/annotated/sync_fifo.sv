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
+000732  point: type=toggle comment=data_in[10]:0->1 hier=tb_sync_fifo_regression.dut
+000732  point: type=toggle comment=data_in[10]:1->0 hier=tb_sync_fifo_regression.dut
+000766  point: type=toggle comment=data_in[11]:0->1 hier=tb_sync_fifo_regression.dut
+000766  point: type=toggle comment=data_in[11]:1->0 hier=tb_sync_fifo_regression.dut
+000783  point: type=toggle comment=data_in[12]:0->1 hier=tb_sync_fifo_regression.dut
+000783  point: type=toggle comment=data_in[12]:1->0 hier=tb_sync_fifo_regression.dut
+000767  point: type=toggle comment=data_in[13]:0->1 hier=tb_sync_fifo_regression.dut
+000767  point: type=toggle comment=data_in[13]:1->0 hier=tb_sync_fifo_regression.dut
+000770  point: type=toggle comment=data_in[14]:0->1 hier=tb_sync_fifo_regression.dut
+000770  point: type=toggle comment=data_in[14]:1->0 hier=tb_sync_fifo_regression.dut
+000746  point: type=toggle comment=data_in[15]:0->1 hier=tb_sync_fifo_regression.dut
+000746  point: type=toggle comment=data_in[15]:1->0 hier=tb_sync_fifo_regression.dut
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
+000744  point: type=toggle comment=data_in[8]:0->1 hier=tb_sync_fifo_regression.dut
+000744  point: type=toggle comment=data_in[8]:1->0 hier=tb_sync_fifo_regression.dut
+000749  point: type=toggle comment=data_in[9]:0->1 hier=tb_sync_fifo_regression.dut
+000749  point: type=toggle comment=data_in[9]:1->0 hier=tb_sync_fifo_regression.dut
        
 000430     output logic [DATA_WIDTH-1:0]        data_out,
+000430  point: type=toggle comment=data_out[0]:0->1 hier=tb_sync_fifo_regression.dut
+000428  point: type=toggle comment=data_out[0]:1->0 hier=tb_sync_fifo_regression.dut
+000280  point: type=toggle comment=data_out[10]:0->1 hier=tb_sync_fifo_regression.dut
+000279  point: type=toggle comment=data_out[10]:1->0 hier=tb_sync_fifo_regression.dut
+000292  point: type=toggle comment=data_out[11]:0->1 hier=tb_sync_fifo_regression.dut
+000290  point: type=toggle comment=data_out[11]:1->0 hier=tb_sync_fifo_regression.dut
+000282  point: type=toggle comment=data_out[12]:0->1 hier=tb_sync_fifo_regression.dut
+000281  point: type=toggle comment=data_out[12]:1->0 hier=tb_sync_fifo_regression.dut
+000275  point: type=toggle comment=data_out[13]:0->1 hier=tb_sync_fifo_regression.dut
+000274  point: type=toggle comment=data_out[13]:1->0 hier=tb_sync_fifo_regression.dut
+000290  point: type=toggle comment=data_out[14]:0->1 hier=tb_sync_fifo_regression.dut
+000289  point: type=toggle comment=data_out[14]:1->0 hier=tb_sync_fifo_regression.dut
+000292  point: type=toggle comment=data_out[15]:0->1 hier=tb_sync_fifo_regression.dut
+000290  point: type=toggle comment=data_out[15]:1->0 hier=tb_sync_fifo_regression.dut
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
+000290  point: type=toggle comment=data_out[8]:0->1 hier=tb_sync_fifo_regression.dut
+000288  point: type=toggle comment=data_out[8]:1->0 hier=tb_sync_fifo_regression.dut
+000282  point: type=toggle comment=data_out[9]:0->1 hier=tb_sync_fifo_regression.dut
+000281  point: type=toggle comment=data_out[9]:1->0 hier=tb_sync_fifo_regression.dut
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
        
            logic [DATA_WIDTH-1:0] memory [0:FIFO_DEPTH-1];
        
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
        
