`define ZRV_PC_RESET_ADDR       64'h000000007FFFFFFC

`define ZRV_DATA_WIDTH    64
`define ZRV_INST_WIDTH    32

`define ZRV_INST_NOP     32'h00000013   //addi $0 0
`define ZRV_INST_ECALL   32'h00000073
`define ZRV_INST_EBREAK  32'h00100073

`define ZRV_ALU_INFO         14 
`define ZRV_MEM_INFO         12 
`define ZRV_BJP_INFO         8 
`define ZRV_MULDIV_INFO    9 
`define ZRV_SYS_INFO       5
`define ZRV_CSR_INFO       6

`define ZRV_TYPE_INFO      6 
`define ZRV_OP_INFO        `ZRV_ALU_INFO

`define PRED_1

`ifdef PRED_0
    `define SP
`endif
`ifdef PRED_1
    `define SAT_CNT
    `define RAS
`endif 

`define TIME_OPT

`define MULDIV_VERILOG
