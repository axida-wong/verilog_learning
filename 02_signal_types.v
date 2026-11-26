// 信号类型

module A(
    X,
    Y,
    O
);

// 信号位宽
wire a;
wire [32 - 1, 0] b;

// 线网类型 wire：用于结构化器件之间的物理连线的建模
// assign 进行赋值

// wire [msb: lsb] wire1, wire2, ...., wireN;
// 最高有效位，most  significant bit
// 最低有效位，least significant bit

wire [3:0] sat; // sat 为4位线形信号
wire cnt; // 1bit wire signal
wire [31:0] Kisp, Pisp, Lisp; 

// 寄存器类型 reg: 通常对存储单元的描述，如ROM等。
// always 语句中描述的必须是用reg类型的变量

// reg [msb: lsb] wire1, wire2, ...., wireN;
// 最高有效位，most  significant bit
// 最低有效位，least significant bit

reg [3:0] Sat; // 4bit register
reg Cnt; // 1 bit
reg [31:0] kisp, pisp, lisp;

// wire 和 reg 的区别
/*?
    always 里一律reg, 其他wire
?*/



endmodule