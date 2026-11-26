// 功能描述

// assign语句
// 是连续赋值语句，一般是将一个变量不间断地赋值给另一个变量
// 两个变量之间类似于用导线连接在了一起，习惯上当连线用。
// 多个assign相互独立，并行运行

assign a = b (逻辑运算符) c ... n;

assign add_cnt = flag_add && cnt == 2-1;

// always语句
// 条件循环语句，执行机制是通过一个成为敏感变量表的事件驱动
// 来实现的

always @(敏感事件)begin
    // 程序语句
end

// 敏感事件满足时候，执行一次程序语句

always @(a or b or d)begin // a b d 任意变化一次
    if(sel == 0)
        c = a + b;
    else
        c = a + d;
end

always @(a or b or d or sel)begin // a b d 任意变化一次
    if(sel == 0)
        c = a + b;
    else
        c = a + d;
end

// * 代表程序语句中所有的信号

always @(*)begin
    if(sel == 0)
        c = a + b;
    else
        c = a + d;
end

always @(posedge clk)begin // posedge 表示上升沿，也就是说在
// clk 0->1 的瞬间执行一次代码
    if(sel == 0)
        c = a + b;
    else
        c = a + d;
end

always @(negedge clk)begin // posedge 表示上升沿，也就是说在
// clk 0->1 的瞬间执行一次代码
    if(sel == 0)
        c = a + b;
    else
        c = a + d;
end

always @(posedge clk or negedge rst_n) begin
   // pass 
end

// 组合逻辑 用 = 赋值
// 时序逻辑 用 <= 赋值
