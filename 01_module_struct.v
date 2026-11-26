// 模块结构

module mod_name(
    clk, // 端口定义
    rst_n, 
    dout,
);

// 参数定义（可选）
parameter DATA_W = 8;   // 相当于C的宏，macro

// input [DATA_W - 1, 0] dout;

// 定义输入输出
// 输入端口 input 输出端口 output 双向端口 inout
// <端口关键字> [信号位宽-1: 0] 端口名; 
input  clk;
output [DATA_W - 1: 0] dout;
inout rst_n;

// 信号类型 reg wire

// 功能描述 always assign
// 模块例化 相当于实例化一个类，var objname = new ClassName()
// 更准确的是函数中调用另一个函数吧。。。

mod_name u_mod_name(
    .clk (clk), // .clk 表示u_mod_name里的clk, clk代表外部模块的clk
    .rst_n (rst_n),
    .dout (dout)
);

// 没有点 . 按位置匹配实例化

endmodule