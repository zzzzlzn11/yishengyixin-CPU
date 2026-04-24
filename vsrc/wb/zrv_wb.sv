`include "zrv_defines.sv"

module zrv_wb (

    input  wire [4:0] i_wb_rd_index,
    input  wire i_wb_rd_wen,
    input  wire [`ZRV_DATA_WIDTH-1:0] i_wb_memtord_data,

    output wire [4:0] o_wb_rd_index,
    output wire o_wb_rd_wen,
    output wire [`ZRV_DATA_WIDTH-1:0] o_wb_rd_data

);
    assign o_wb_rd_index=i_wb_rd_index;
    assign o_wb_rd_wen  = i_wb_rd_wen;
    assign o_wb_rd_data = i_wb_memtord_data;

endmodule //zrv_if_id