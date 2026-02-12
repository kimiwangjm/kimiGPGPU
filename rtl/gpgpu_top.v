`timescale 1ns / 1ps

module gpgpu_top #(
    parameter NUM_CORES = 2,
    parameter NUM_WARPS = 8,
    parameter NUM_THREADS = 32,
    parameter ADDR_WIDTH = 32,
    parameter DATA_WIDTH = 32
)(
    input  wire clk,
    input  wire rst_n,
    // 内存系统接口（可外接DDR/BRAM等，后续可拓展AXI等标准接口）
    output wire [ADDR_WIDTH-1:0] mem_addr,
    output wire [DATA_WIDTH-1:0] mem_wdata,
    output wire                  mem_we,
    input  wire [DATA_WIDTH-1:0] mem_rdata,
    output wire                  mem_req,
    input  wire                  mem_ack
);

    // 多核心(SM)实例化示例
    genvar i;
    generate
        for (i = 0; i < NUM_CORES; i = i + 1) begin : CORE_ARRAY
            core #(
                .CORE_ID(i),
                .NUM_WARPS(NUM_WARPS),
                .NUM_THREADS(NUM_THREADS),
                .ADDR_WIDTH(ADDR_WIDTH),
                .DATA_WIDTH(DATA_WIDTH)
            ) u_core (
                .clk(clk),
                .rst_n(rst_n),
                .mem_addr(mem_addr),   // 可定制连接，或跨SM仲裁总线
                .mem_wdata(mem_wdata),
                .mem_we(mem_we),
                .mem_rdata(mem_rdata),
                .mem_req(mem_req),
                .mem_ack(mem_ack)
            );
        end
    endgenerate

    // TODO: 后续可加入SM之间通信、状态同步、总线仲裁等

endmodule
