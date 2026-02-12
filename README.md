# kimiGPGPU

A novel open-source RISC-V GPGPU project inspired by Vortex and Ventus architectures. 

**设计愿景**：面向FPGA、采用Verilog，融合国际先进GPGPU体系结构与中国自主可控思路，模块化、可综合、便于教学实验。

## 主要特性
- 基于RISC-V ISA，支持SIMT并行模式
- 借鉴Vortex流水线、多warp调度
- 参考Ventus SM分层以及开源协作导向
- 可在主流FPGA平台实现与验证

## 参考项目
- Vortex GPGPU: https://github.com/vortexgpgpu/vortex
- Ventus GPGPU: https://github.com/THU-DSP-LAB/ventus-gpgpu