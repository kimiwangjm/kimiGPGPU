module warp_scheduler #(
    parameter NUM_WARPS = 8
)(
    input  wire clk,
    input  wire rst_n,
    output reg  [NUM_WARPS-1:0] warp_active,
    output reg  [NUM_WARPS-1:0] warp_stall
);
    integer i;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            warp_active <= {NUM_WARPS{1'b0}};
            warp_stall  <= {NUM_WARPS{1'b0}};
        end else begin
            // 可插入轮询、优先级、分支mask等调度逻辑
            for (i = 0; i < NUM_WARPS; i = i + 1) begin
                // 此处仅作占位说明
                warp_active[i] <= 1'b1; // 默认全active
                warp_stall[i]  <= 1'b0;
            end
        end
    end
endmodule