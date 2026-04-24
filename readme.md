#最新代码使用说明
将最新vsrc文件夹替换掉虚拟机中相应文件夹
修改Makefile中的第一行为：TOPNAME=zrv_soc
在Makefile的36行给verilator命令加上选项：--Wno-fatal
#1.路径说明
-工作目录：ysyx-workbench/npc/
├── csrc       仿真环境
├── Makefile   运行脚本
├── vsrc       代码目录
#2.测试流程说明
-bench测试
	进入目录：ysyx-workbench/am-kernels/benchmarks/microbench/
	运行命令：make ARCH=riscv64-npc run mainargs=test
-简单os测试
	进入目录：ysyx-workbench/nanos-lite/
	运行命令：make ARCH=riscv64-npc run
	注意事项：在该目录下执行make clean后，需执行make ARCH=riscv64-npc重新加载程序
#3.仿真配置说明
-配置文件：ysyx-workbench/npc/csrc/include/config.h
-主要仿真配置：
	CONFIG_WAVE : 仿真时生成波形文件（用于debug调试:仿真完成后进入ysyx-workbench/npc，运行make wave）
    CONFIG_DIFFTEST : 仿真时进行对比测试，检查cpu是否执行正确，详见一生一芯介绍
    ITRACE : 仿真时记录执行指令流，生成trace文件位于仿真目录的build文件夹下

注：本项目基于一生一芯项目搭建的仿真环境进行设计验证(https://ysyx.oscc.cc/docs/)。
