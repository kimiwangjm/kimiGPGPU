module core #(
    parameter CORE_ID = 0,
    parameter NUM_WARPS = 8,
    parameter NUM_THREADS = 32,
    parameter ADDR_WIDTH = 32,
    parameter DATA_WIDTH = 32
)(
    input  wire clk,
    input  wire rst_n,
    // 内存接口（可进一步细分D/A-cache等接口）
    output wire [ADDR_WIDTH-1:0] mem_addr,
    output wire [DATA_WIDTH-1:0] mem_wdata,
    output wire                  mem_we,
    input  wire [DATA_WIDTH-1:0] mem_rdata,
    output wire                  mem_req,
    input  wire                  mem_ack
);

    // Warp调度器
    wire [NUM_WARPS-1:0] warp_active;
    wire [NUM_WARPS-1:0] warp_stall;

    // Warp Scheduler实例
    warp_scheduler #(
        .NUM_WARPS(NUM_WARPS)
    ) u_warp_scheduler (
        .clk(clk),
        .rst_n(rst_n),
        .warp_active(warp_active),
        .warp_stall(warp_stall)
    );

    // ALU/FPU/LSU/Regfile等功能单元实例化示例
    // ...

    // 指令取/译/执行流程（可分stage，支持流水线/乱序扩展）
    // ...

endmodule