\title{Mathematica中的高等数学和线性代数}
\author{Jerry1031\thanks{上海科技大学}}
\maketitle
\tableofcontents
\newpage

# 引言

**本教程使用的 Mathematica 版本为 14.2。目前（至 \today 为止）的最新版本是 14.3。**

你是否因不会积分而烦恼？是否对大量的矩阵运算望而却步？那么，本教程就是为你而打造的！

本教程为对 Mathematica 的一个快速入门与实用指南，将高等数学和线性代数这两门课中繁杂的计算内容用科学计算软件 Mathematica 来完成。

## 什么是 Mathematica？

Mathematica 是一款科学计算软件，内置了非常多样的计算功能。例如，

```mma
In[1]:= N[Pi, 50]
Out[1]= 3.1415926535897932384626433832795028841971693993751
```

给出了圆周率 $\pi$ 的前 $50$ 位有效数字。而

```mma
Poke24[nums_] :=
 Module[{toExprs, expand, next, exprs},
  toExprs[x_, y_] :=
 "(" <> # <> ")" & /@
  Flatten[{x <> # <> y, y <> # <> x} & /@ {"+", "-", "*", "/"}];
  expand[set_] :=
 Flatten[Function[sub,
  Append[Complement[set, sub], #] & /@ toExprs @@ sub] /@
   Subsets[set, {2}], 1];
  next[sets_] := Flatten[expand /@ sets, 1];
  exprs = Flatten[Nest[next, {ToString /@ nums}, Length[nums] - 1]];
  Select[DeleteDuplicates[exprs], Quiet[ToExpression[#] == 24] &]];

In[2]:= Poke24[{1, 4, 5, 6}]
Out[2]= {"(6/((5/4)-1))", "(4/(1-(5/6)))"}
```

则给出了一个计算 24 点的函数与对应的计算结果。

使用时，仅需输入 `In[...]:= ` 后的内容，然后按 `Shift`+`=` 即可获得计算结果。更多有趣的实例可以在官方的帮助文档中找到。当然，也可以上网搜索相关的教程，关键词为 `Mathematica` `入门` 等。

上海科技大学的软件服务平台上提供了 Mathematica 的下载和安装服务，此处不再赘述。

下面是一些基础入门内容，对 Mathematica 能做什么有一个初步的了解。

# 基础内容

## 基本运算

+ `+-*/` 加减乘除
+ `^` 幂
+ `()` 括号
+ 用除号 `/` 或 `Ctrl`+`/` 输入分式
+ `Ctrl`+`2` 输入根号

> 注：数学运算中的括号仅有一种 `()`；中括号 `[]` 为函数的参数，大括号 `{}` 为列表、矩阵与向量。

## 数学常数

+ `Pi` $\pi \approx 3.14159$
+ `E` $\mathrm{e} \approx 2.71828$
+ `I` 虚数单位
+ `GoldenRatio` $\phi = \frac{1+\sqrt{5}}{2} \approx 1.61803$
+ `Infinity` $\infty$

## 基本函数

Mathematica 中的函数形如 `FunctionName[arguments]`，其中函数名放在中括号前，函数的参数用中括号括起。常用的数学函数有：

+ `Sqrt[]` 平方根；`CubeRoot[]` 立方根
+ `Exp[]` 指数函数
+ `Log[]` 对数函数
+ `Sin[]`，`Cos[]`，`Tan[]` 三角函数
+ `ArcSin[]`，`ArcCos[]`，`ArcTan[]` 反三角函数
+ `Sinh[]`，`Cosh[]`，`Tanh[]` 双曲函数
+ `ArcSinh[]`，`ArcCosh[]`，`ArcTanh[]` 反双曲函数
+ `Abs[]` 绝对值
+ `Factorial[]` 或 `!` 阶乘
+ `Binomial[]` 二项式系数
+ `GCD[]` 最大公约数；`LCM[]` 最小公倍数
+ `Conjugate[]` 复数的共轭

## 高精度计算 `N`

`N` 表示将方括号中的表达式进行数值计算，`N[Pi, 50]` 表示对 $\pi$ 计算具有 $50$ 位精度的结果。

**例题** 已知 $\pi^4+\pi^5$ 和 $\mathrm{e}^6$ 十分接近，想计算二者的差值仅需

```mma
In[1]:= N[E^6 - (Pi^4 + Pi^5), 50]
Out[1]= 0.000017673451232109205537811247561875871605056368790369
```

**例题** 计算 $e^{\pi \sqrt{163}}$ 是否为整数：

```mma
In[1]:= x = E^(Pi Sqrt[163]);

In[2]:= Ceiling[x]
Out[2]= 262537412640768744

In[3]:= N[Ceiling[x] - x, 10]
Out[3]= 7.499274028*10^-13
```

知其不是整数。

> 注：此处的 `Ceiling` 指上取整函数，相似的还有 `Floor` 下取整，`Round` 舍入取整；`IntegerPart` 取整数部分，`FractionalPart` 取小数部分。

## 表达式操作

### 化简 `Simplify`，`FullSimplify` 与 `RootReduce`

`Simplify` 将表达式进行浅层化简；`FullSimplify` 将表达式进行完全化简。

**例题** 化简双曲函数 $\cosh x-\sinh x$：

```mma
In[1]:= FullSimplify[Cosh[x] - Sinh[x]]
Out[1]= E^-x
```

得到答案为 $e^{-x}$。

`RootReduce` 将表达式约化为一个多项式方程的解。

**例题** 化简 $\tan^2\frac{\pi}{13}\cdot\tan^2\frac{3\pi}{13}\cdot\tan^2\frac{4\pi}{13}$ 为最简根式：

```mma
In[1]:= RootReduce[Tan[Pi/13]^2 Tan[3 Pi/13]^2 Tan[4 Pi/13]^2]
Out[1]= 65 - 18 Sqrt[13]
```

得到答案为 $65-18\sqrt{13}$。

### 因式分解 `Factor`

将表达式进行因式分解。

**例题** 验证猜想：对 $\forall n\in\mathbb{N}^*$，$x^n-1$ 因式分解的结果中所有 $x^t$ 的系数均为 $\pm1$？

对 $x^{105}-1$ 进行因式分解：

```mma
In[1]:= Factor[x^105 - 1]
Out[1]= (-1 + x) (1 + x + x^2) (1 + x + x^2 + x^3 + x^4) (1 + x + 
   x^2 + x^3 + x^4 + x^5 + x^6) (1 - x + x^3 - x^4 + x^5 - x^7 + 
   x^8) (1 - x + x^3 - x^4 + x^6 - x^8 + x^9 - x^11 + x^12) (1 - x + 
   x^5 - x^6 + x^7 - x^8 + x^10 - x^11 + x^12 - x^13 + x^14 - x^16 + 
   x^17 - x^18 + x^19 - x^23 + x^24) (1 + x + x^2 - x^5 - x^6 - 
   2 x^7 - x^8 - x^9 + x^12 + x^13 + x^14 + x^15 + x^16 + x^17 - 
   x^20 - x^22 - x^24 - x^26 - x^28 + x^31 + x^32 + x^33 + x^34 + 
   x^35 + x^36 - x^39 - x^40 - 2 x^41 - x^42 - x^43 + x^46 + x^47 + x^48)
 ```

其中 $x^{41}$ 的系数为 $-2$，因此猜想不成立。

**习题 B.3 1(2), 2(1)** 将多项式 $x^6+27$ 在实数域上分解成既约多项式的乘积；在复数域上分解成线性因子的乘积。

```mma
In[1]:= Factor[x^6 + 27]
Out[1]= (3 + x^2) (3 - 3 x + x^2) (3 + 3 x + x^2)
```

得在实数域上的分解结果
$$x^6+27=\left(x^2+3\right) \left(x^2-3 x+3\right) \left(x^2+3 x+3\right)$$

在复数域上分解时，需指定 `GaussianIntegers -> True` 或 `Extension -> I`。观察到 $\sqrt[6]{27}=\sqrt{3}$，需指定扩张域为 $\sqrt{3}$。

```mma
In[2]:= Factor[x^6 + 27, GaussianIntegers -> True, Extension -> Sqrt[3]]
Out[2]= 1/16 (Sqrt[3] - I x) (Sqrt[3] + I x) (-3 I + Sqrt[3] - 
   2 I x) (3 I + Sqrt[3] - 2 I x) (-3 I + Sqrt[3] + 2 I x) (3 I + 
   Sqrt[3] + 2 I x)
```

得分解结果
$$x^6+27=\frac{1}{16} \left(\sqrt{3}-\mathrm{i} x\right) \left(\sqrt{3}+\mathrm{i} x\right) \left(-2 \mathrm{i} x-3 \mathrm{i}+\sqrt{3}\right) \left(-2 \mathrm{i} x+3 \mathrm{i}+\sqrt{3}\right) \left(2 \mathrm{i} x-3 \mathrm{i}+\sqrt{3}\right) \left(2 \mathrm{i} x+3 \mathrm{i}+\sqrt{3}\right)$$

### 多项式最大公因子 `PolynomialGCD`

计算多项式组的最大公因式。

**例 B7** 求 $x^5+1$ 和 $x^3+1$ 的最大公因式。

```mma
In[1]:= PolynomialGCD[x^5 + 1, x^3 + 1]
Out[1]= 1 + x
```

得到最大公因式为 $x+1$。

验证 $x+1|x^5+1$ 且 $x+1|x^3+1$：

```mma
In[2]:= Cancel[(x^5 + 1)/(x + 1)]
Out[2]= 1 - x + x^2 - x^3 + x^4

In[3]:= Cancel[(1 + x^3)/(1 + x)]
Out[3]= 1 - x + x^2
```

## 定义函数

Mathematica 的本质是一种编程语言（Wolfram Language），可以像其他语言一样定义函数。函数的参数使用方括号括起，每个参数的后面需加上下划线 `_`。

**例题** 定义函数 $f(x)=x^2$，并计算 $f(x)$ 在 $x=1,2,3$ 处的值。

```mma
f[x_] := x^2;

In[2]:= f[1]
Out[2]= 1

In[3]:= f[2]
Out[3]= 4

In[4]:= f[3]
Out[4]= 9
```

此处的 `:=` 表示延迟赋值，即在调用 `f` 时才计算右侧的表达式。

## 绘图函数

### `Plot`

对 $y=f(x)$ 型函数进行绘图。

**例题** 绘制函数 $y=\frac{\sin x}{x}$ 在 $(-2\pi,2\pi)$ 上的图像。

```mma
Plot[Sin[x]/x, {x, -2 Pi, 2 Pi}]
```

![](Plot1.eps)

有时 $y$ 坐标显示不全，可以使用 `PlotRange->All` 或 `PlotRange->Full`。可以尝试 `Plot[1/x, {x, -1, 1}]` 和 `Plot[1/x, {x, -1, 1}, PlotRange->All]` 的不同。

**例题** 已知函数 $f(x)$ 是 $\mathbb{R}$ 上的奇函数，当 $x<0$ 时，$f(x)=4-2^{-x}$。若关于 $x$ 的方程 $f(f(f(x)))=m$ 有且仅有 $4$ 个不相等的实数解，则实数 $m$ 的取值范围是？

使用分段函数 $f(x)=\begin{cases}4-2^{-x}, & x<0 \\ -(4-2^x), & x>0 \\ 0,&x=0\end{cases}$

```mma
f[x_] := Piecewise[{{4 - 2^-x, x < 0}, {-(4 - 2^x), x > 0}}];
h[x_] := f[f[f[x]]];
Plot[h[x], {x, -3, 3},
  ExclusionsStyle -> {Dashing[Small], Black}, GridLines -> Automatic]
```

![](Plot2.eps)

观察图像可以知道答案是 $(-4,-3]\cup[3,4)$。

### `ListPlot`，`ListLinePlot` 与 `Table`

对离散函数进行绘图。

**例题** 绘制前 $10$ 个 Fibonacci 数的散点图和折线图。

```mma
ListPlot[Fibonacci[Range[10]]]
```

![](ListPlot.eps)

```mma
ListLinePlot[Fibonacci[Range[10]]]
```

![](ListLinePlot.eps)

给出了前 $10$ 个 Fibonacci 数的散点图和折线图。

也可以配合 `Table` 使用，例如

```mma
ListPlot[Table[Fibonacci[i], {i, 10}]]
ListLinePlot[Table[Fibonacci[i], {i, 10}]]
```

其中 `Table` 生成一个列表，为下标 `i` 从下限 `1` 到上限 `10` 的枚举。

**例题** 绘制一个七角星。

```mma
In[1]:= Table[{Cos[k 2 Pi/7], Sin[k 2 Pi/7]}, {k, 0, 21, 3}]
Out[1]= {
  {1, 0},
  {-Cos[Pi/7], Sin[Pi/7]},
  {Sin[(3 Pi)/14], -Cos[(3 Pi)/14]},
  {-Sin[Pi/14], Cos[Pi/14]},
  {-Sin[Pi/14], -Cos[Pi/14]},
  {Sin[(3 Pi)/14],Cos[(3 Pi)/14]},
  {-Cos[Pi/7], -Sin[Pi/7]},
  {1, 0}}
```

生成一个七角星的顶点坐标列表（下标 `i` 从 `0` 到 `21`，步长为 `3`），然后使用 `ListLinePlot` 画出图像：

```mma
ListLinePlot[Table[{Cos[k 2 Pi/7], Sin[k 2 Pi/7]}, {k, 0, 21, 3}],
  AspectRatio -> 1, Frame -> True, Axes -> False]
```

![](ListLinePlot2.eps)

可以画出一个七角星。

### `ParametricPlot`

对参数方程 $x=x(t), y=y(t)$ 进行绘图。

**例题**（2025 高等数学期中考）：参数方程 $x=(1-\cos t)\cos t, y=(1-\cos t)\sin t,(0\le t<2\pi)$，求曲线上有多少处斜率为 $\sqrt{5}$。

画出图像

```mma
ParametricPlot[{(1 - Cos[t]) Cos[t], (1 - Cos[t]) Sin[t]}, {t, 0, 2 Pi}]
```

![](ParametricPlot.eps)

观察图像得到 $3$ 个。

也可以使用求导求切线斜率并解方程（还记得 `FullSimplify` 吗？）：

```mma
In[1]:= FullSimplify[D[(1 - Cos[t]) Sin[t], t]/D[(1 - Cos[t]) Cos[t], t]]
Out[1]= Tan[(3 t)/2]
```

得切线斜率为 $\tan\left(\frac{3t}{2}\right)$，解方程可知有 $3$ 个。

```mma
In[2]:= Solve[{Tan[(3 t)/2] == Sqrt[5], 0 <= t < 2 Pi}, t]
Out[2]= {{t -> (2 ArcTan[Sqrt[5]])/3},
  {t -> 1/3 (2 Pi + 2 ArcTan[Sqrt[5]])},
  {t -> 1/3 (4 Pi + 2 ArcTan[Sqrt[5]])}}
```

```mma
Plot[{Tan[(3 t)/2], Sqrt[5]}, {t, 0, 2 Pi}, GridLines -> Automatic]
```

![](ParametricPlot2.eps)

### `ContourPlot`

对隐函数 $f(x,y)=0$ 或 $f(x,y)$ 进行绘图。

**例题** 绘制椭圆 $\left(\frac{x}{2}\right)^2 + y^2 = 1$，绘制范围为 $-2\le x,y \le 2$：

```mma
ContourPlot[(x/2)^2 + y^2 == 1, {x, -2, 2}, {y, -2, 2}]
```

![](ContourPlot1.eps)

验证椭圆可以压缩为一个圆：

```mma
ContourPlot[(x/2)^2 + y^2 == 1, {x, -2, 2}, {y, -1, 1}]
```

![](ContourPlot2.eps)

绘图结果表明在 $-2\le x \le 2, -1\le y \le 1$ 上（即将 $y$ 轴拉长为原来的 $2$ 倍），椭圆变成了圆。

### 3D 绘图

以上所述的绘图函数均有 3D 版本，在函数名后加 `3D` 即可，例如 `Plot3D`，`ParametricPlot3D`，`ContourPlot3D` 等。

# 高等数学

本部分题目的来源为《大学数学·微积分（第三版）》（上海交通大学）。

## 函数性质

本部分内容可参考[官方文档](https://reference.wolfram.com/language/guide/FunctionProperties.html)。

+ 定义域与值域
  + `FunctionDomain` — 函数定义域
  + `FunctionRange` — 函数的值域
+ 单射，满射与双射
  + `FunctionInjective` — 检测函数是否为单射
  + `FunctionSurjective` — 检测函数是否为满射
  + `FunctionBijective` — 检测函数是否为双射
+ 不等相关属性
  + `FunctionSign` — 函数的正负性
  + `FunctionMonotonicity` — 函数的单调性
  + `FunctionConvexity` — 函数的凸性
+ 周期性相关属性
  + `FunctionPeriod` — 函数的周期性
+ 奇异性和不连续性
  + `FunctionDiscontinuities` — 查找函数的不连续性
  + `FunctionSingularities` — 查找函数的奇点
  + `FunctionPoles` — 找到亚纯函数的极点
+ 连续、全纯和亚纯
  + `FunctionContinuous` — 检测函数是否连续
  + `FunctionAnalytic` — 检测函数是否可解析
  + `FunctionMeromorphic` — 检测函数是否为亚纯函数
+ 结构函数类
  + `PolynomialExpressionQ` — 多项式表达式的结构测试
  + `RationalExpressionQ` — 有理函数表达式的结构化测试

**习题 1 8(4)** 求 $y=\sqrt{3-x}+\arcsin\frac{3-2 x}{5}$ 的定义域。

```mma
In[1]:= FunctionDomain[Sqrt[3 - x] + ArcSin[(3 - 2 x)/5], x]
Out[1]= -1 <= x <= 3
```

**习题 1 12(5)** 求 $y=\sin (x)+\frac{1}{2} \sin (2 x)+\frac{1}{3} \sin (3 x)$ 的最小正周期。

```mma
In[1]:= FunctionPeriod[Sin[x] + 1/2 Sin[2 x] + 1/3 Sin[3 x], x]
Out[1]= 2 Pi
```

**习题 1 15(5)** 设 $f(x)=\begin{cases}x^2, & x<0 \\ -x, & x\ge0\end{cases}$，$g(x)=\begin{cases}2-x, & x\le0 \\ x+2, & x>0\end{cases}$，求 $g(f(x))$ 的解析式，并求 $f(f(2))$ 与 $g(g(-1))$。

```mma
In[1]:= f[x_] := Piecewise[{{x^2, x < 0}, {-x, x >= 0}}];
In[2]:= g[x_] := Piecewise[{{2 - x, x <= 0}, {x + 2, x > 0}}];
In[3]:= PiecewiseExpand[g[f[x]]]

In[4]:= f[f[2]]
Out[4]= 4

In[5]:= g[g[-1]]
Out[5]= 5
```

$$g(f(x))=\begin{cases}x+2,x\geq 0 \\ x^2+2, x<0\end{cases}$$
$$f(f(2))=4$$
$$g(g(-1))=5$$

**补充题 1 6** 求 $y=\frac{x^2}{x^2+x+1}$ 的值域。

```mma
In[1]:= FunctionRange[x^2/(x^2 + x + 1), x, y]
Out[1]= 0 <= y <= 4/3
```

$$\left[0, \frac{4}{3}\right]$$

**习题 2 33(6)** 求 $\left\lfloor \frac{1}{| x| +1}\right\rfloor$ 的间断点，并确定其类型；若为可去间断点，则补充定义使它连续。

```mma
In[1]:= Reduce[FunctionDiscontinuities[Floor[1/(Abs[x] + 1)], x], x]
Out[1]= x == 0

In[2]:= Limit[Floor[1/(Abs[x] + 1)], x -> 0]
Out[2]= 0
```

间断点为 $x=0$，为可去间断点，补充定义为 $f(0)=0$ 即可。

**习题 2 34(3)** 求函数 $y=\ln\arcsin x$ 的连续区间。

```mma
In[1]:= FullSimplify[
 Reduce[FunctionDiscontinuities[Log[ArcSin[x]], x], x]]
Out[1]= x <= 0 || x >= 1
```

不连续区间为 $(-\infty,0]\cup[1,+\infty)$，故连续区间为 $(0,1)$。

## 求和与求积 `Sum` 与 `Product`

计算 $\sum_{i=a}^b f(i)$ 与 $\prod_{i=a}^b f(i)$。

**例题** 求 $\sum_{i=1}^n i$，$\sum_{i=1}^n i^2$ 与$\sum_{i=1}^n i^3$，并验证 $\sum_{i=1}^n i^3=\left(\sum_{i=1}^n i\right)^2$。

```mma
In[1]:= Sum[i, {i, 1, n}]
Out[1]= 1/2 n (1 + n)

In[2]:= Sum[i^2, {i, 1, n}]
Out[2]= 1/6 n (1 + n) (1 + 2 n)

In[3]:= Sum[i^3, {i, 1, n}]
Out[3]= 1/4 n^2 (1 + n)^2

In[4]:= Sum[i^3, {i, 1, n}] == (Sum[i, {i, 1, n}])^2
Out[4]= True
```



## 极限 `Limit`

计算数列或函数在某处的极限。

**习题 2 2(6)** 计算 $\lim_{n\to\infty}\left(\sin\sqrt{n+1} - \sin\sqrt{n}\right)$。

```mma
In[1]:= Limit[Sin[Sqrt[n + 1]] - Sin[Sqrt[n]], n -> Infinity]
Out[1]= 0
```

**习题 2 12(8)** 计算 $\lim_{n\to\infty}\left(1+\frac{1}{2}\right)\left(1+\frac{1}{2^2}\right)\left(1+\frac{1}{2^4}\right)\cdots\left(1+\frac{1}{2^{2^n}}\right)$。

```mma
In[1]:= Product[(1 + 1/2^2^i), {i, Infinity}]
Out[1]= 4/3
```

> 注：此处使用 `Product` 自带的求无穷乘积即可，不需也不能使用 `Limit[Product[(1 + 1/2^2^i), {i, n}], n -> Infinity]`。原因在于此法会先计算 `Product[(1 + 1/2^2^i), {i, n}]`，再对其求极限，而 Mathematica 并不能给出前者的通项表达式。

**习题 2 30(10)** 计算极限 $\lim_{x\to0}\left(\frac{2^x+3^x}{2} \right)^{1/x}$。

```mma
In[1]:= Limit[((2^x + 3^x)/2)^(1/x), x -> 0]
Out[1]= Sqrt[6]
```

### 带方向的极限

`Direction -> "FromAbove"` 表示从右侧（大于处）求极限，`Direction -> "FromBelow"` 表示从左侧（小于处）求极限。

**例题** 求 $\lim_{x->0^+}\frac{1}{x}$ 与 $\lim_{x->0^-}\frac{1}{x}$。

```mma
In[1]:= Limit[1/x, x -> 0, Direction -> "FromAbove"]
Out[1]= Infinity

In[2]:= Limit[1/x, x -> 0, Direction -> "FromBelow"]
Out[2]= -Infinity
```

如果简单地使用 `Limit[1/x, x -> 0]` 则会得到不定式 `Indeterminate`。

```mma
In[3]:= Limit[1/x, x -> 0]
Out[3]= Indeterminate
```

### 渐进近似 `Asymptotic`

计算函数在某处附近的渐近逼近。

**习题 2 28(8)** 当 $x\to 0$ 时，确定 $(\cos x)^x-1$ 对于 $x$ 的阶数，并确定其主部。

```mma
In[1]:= Asymptotic[Cos[x]^x - 1, x -> 0 ]
Out[1]= -(x^3/2)
```

为 $x$ 的 $3$ 阶无穷小，主部为 $-\frac{x^3}{2}$。

**习题 2 29(6)** 求常数 $a$ 使得当 $x\to 0^+$ 时，$\sqrt{x+\sqrt{x+\sqrt{x}}}$ 与 $\sqrt[a]{x}$ 是等价无穷小。

```mma
In[1]:= Asymptotic[Sqrt[x + Sqrt[x + Sqrt[x]]], x -> 0]
Out[1]= x^(1/8)
```

得 $a=8$。

## 偏导数 `D`

计算函数的 $n$ 阶偏导数。

**习题 3 22(40)** 求导数：$y=\ln\sqrt{\displaystyle\frac{1+\sin x}{1-\sin x}}$。

```mma
In[1]:= D[Log[Sqrt[(1 + Sin[x])/(1 - Sin[x])]], x]
Out[1]= ((1 - Sin[x]) (Cos[x]/(1 - Sin[x]) + (
   Cos[x] (1 + Sin[x]))/(1 - Sin[x])^2))/(2 (1 + Sin[x]))

In[2]:= Simplify[D[Log[Sqrt[(1 + Sin[x])/(1 - Sin[x])]], x]]
Out[2]= Sec[x]
```

化简后得到
$$\left(\ln\sqrt{\frac{1+\sin x}{1-\sin x}}\right)'=\sec x$$

**补充题 3 10** 已知 $y=(x^2+x)e^x$，求 $y^{(k)}(0)$，并求 $\displaystyle\sum_{k=0}^{n} \mathrm{C}_n^k k^2 2^{n-k}$，$n\in\mathbb{Z}_+$。

```mma
In[1]:= FullSimplify[D[(x^2 + x) E^x, {x, k}] /. x -> 0]
Out[1]= k^2

In[2]:= FullSimplify[Sum[Binomial[n, k] k^2 2^(n - k), {k, 0, n}]]
Out[2]= 3^(-2 + n) n (2 + n)
```

得
$$y^{(k)}(0)=k^2$$
$$\sum_{k=0}^{n} \mathrm{C}_n^k k^2 2^{n-k}=3^{n-2} n (n+2)$$

## 级数展开 `Series`

计算函数关于某点的级数展开式。

## 积分 `Integrate`

计算函数的积分（不定积分或定积分）。

## （数值）解（微分）方程组 `Solve`，`NSolve`，`DSolve` 与 `NDSolve`

`Solve` 尝试计算精确解（解析解），`NSolve` 计算数值解。前面带有 `D` 的则用于解微分方程（组）。

**例题** 列出两物体仅受相互引力作用的运动方程，并绘制两物体位置随时间变化的图像。

设初始 $M$ 位于 $x=0$ 处，$m$ 位于 $x=L$ 处，两物体仅受相互引力作用，引力常数为 $G$，则运动方程为
$$\begin{cases}\frac{G m}{(x_2-x_1)^2}=x_1''(t)\\\frac{G M}{(x_2-x_1)^2}=-x_2''(t)\\x_1(0)=0,x_2(0)=L\\x_1'(0)=x_2'(0)=0\end{cases}$$

已知相撞时间为
$$T=\frac{\pi}{2} \sqrt{\frac{L^3}{2 G (m + M)}}$$

```mma
Block[{G = 1, M = 10, m = 1, L = 10, EPS = 10^-5 (* 防撞 *),
  T = Pi/2 Sqrt[L^3/(2 G (m + M))] - EPS},
  Plot[Evaluate[{x1[t], x2[t]} /. 
    NDSolve[{
      (G m)/(x2[t] - x1[t])^2 == x1''[t],
      (G M)/(x2[t] - x1[t])^2 == -x2''[t],
      x1[0] == 0, x2[0] == L, x1'[0] == x2'[0] == 0},
      {x1, x2}, {t, 0, T}]], {t, 0, T}]]
```

$$T\approx10.5903$$

![](NDSolve.eps)

## 约化 `Reduce`

**习题 1 3(3)** 解绝对值不等式 $\left|x^2-3x-4\right|<6$。

```mma
In[1]:= Reduce[Abs[x^2 - 3 x - 4] < 6, x, Reals]
Out[1]= -2 < x < 1 || 2 < x < 5
```

得不等式的解
$$-2<x<1\lor 2<x<5$$

> 注：Mathematica 默认的数域是复数域，所以需要显式指定在实数域 `Reals` 上求解。

**《线性代数》习题 1.14** 判断线性方程组 $\begin{cases}x+5y-2z=-7\\-3x+y+9z-5w=9\\4x-8y-z+7w=0\end{cases}$ 是否有解，在有解时求出它的解。

```mma
In[1]:= Reduce[
  {x + 5 y - 2 z == -7,
  -3 x + y + 9 z - 5 w == 9,
  4 x - 8 y - z + 7 w == 0}, {x, y, z, w}]
Out[1]= y == -(5/4) - x/4 && z == 3/8 - x/8 && w == -(11/8) - (7 x)/8
```

解为
$$y=-\frac{x}{4}-\frac{5}{4}\land z=\frac{3}{8}-\frac{x}{8}\land w=-\frac{7 x}{8}-\frac{11}{8}$$

# 线性代数

本部分例题、习题的来源为《线性代数》（席南华，科学出版社 2025 年 6 月第一版）。

## 向量与矩阵的基本操作

Mathematica 中的

+ 向量形如一个一维列表 `{x1, x2, ..., xn}`；
+ 矩阵形如一个二维列表 `{{x11, x12, ..., x1n}, ..., {xm1, xm2, ..., xmn}}`。

### 加法，减法与数乘

计算向量与矩阵的加法 $A+B$，减法 $A-B$ 与数乘 $kA$。

令 $A=(1,2,3,4), B=(1,3,5,7)$，则 $A+B, A-B, 2A$ 的结果如下：

```mma
In[1]:= A = {1, 2, 3, 4};
In[2]:= B = {1, 3, 5, 7};

In[3]:= A + B
Out[3]= {2, 5, 8, 11}

In[4]:= A - B
Out[4]= {0, -1, -2, -3}

In[5]:= 2 A
Out[5]= {2, 4, 6, 8}
```

矩阵的加减法与数乘与向量相似。

**习题 2.1 2** 解向量方程 $3(X_1-X)+2(X_2+X)=5(X_3+X)$，其中 $X_1=(2,5,1,3), X_2=(10,1,5,10), X_3=(4,1,-1,1)$。

```mma
In[1]:= X = {a, b, c, d};
In[2]:= X1 = {2, 5, 1, 3};
In[3]:= X2 = {10, 1, 5, 10};
In[4]:= X3 = {4, 1, -1, 1};

In[5]:= Solve[{3 (X1 - X) + 2 (X2 + X) == 5 (X3 + X)}, {a, b, c, d}]
Out[5]= {{a -> 1, b -> 2, c -> 3, d -> 4}}
```

即得 $X=(1,2,3,4)$。

### 转置 `Transpose`

计算矩阵的转置 $A^T$。

```mma
In[1]:= Transpose[{{1, 2, 3}, {4, 5, 6}, {7, 8, 9}}]
Out[1]= {{1, 4, 7}, {2, 5, 8}, {3, 6, 9}}

In[2]:= Transpose[{{1, 2, 3}}]
Out[2]= {{1}, {2}, {3}}

In[3]:= Transpose[{1, 2, 3}]
Out[3]= {1, 2, 3}
```

> 注意：`Out[2]` 和 `Out[3]` 间的区别：Mathematica 中的转置默认为二维矩阵，所以在 `Out[2]`中，`Transpose` 对一维的向量不起作用。

### 共轭转置 `ConjugateTranspose`

计算矩阵的共轭转置 $\overline{A^T}$。

### 对称矩阵判定 `SymmetricMatrixQ` 与 `AntisymmetricMatrixQ`

判断矩阵是否为对称矩阵或反（斜）对称矩阵。

### 埃尔米特矩阵判定 `HermitianMatrixQ` 与 `AntihermitianMatrixQ`

判断矩阵是否为埃尔米特矩阵或反（斜）埃尔米特矩阵。

### 迹 `Tr`

求矩阵的迹。矩阵的迹是对角元素的和。

```mma
In[1]:= Tr[{{1, 2, 3}, {4, 5, 6}, {7, 8, 9}}]
Out[1]= 15
```

使用 `Tr[..., Times]` 将 `+` 替换为 `*`，得到上三角矩阵的行列式（对角元素的积）：

```mma
In[2]:= Tr[{{1, 2, 3}, {0, 4, 5}, {0, 0, 6}}, Times]
Out[2]= 24

In[3]:= Det[{{1, 2, 3}, {0, 4, 5}, {0, 0, 6}}]
Out[3]= 24
```

## 矩阵乘法/点积 `.` 或 `Dot`

计算矩阵乘法或向量点积。

```mma
In[1]:= {1, 2, 3, 4} . {1, 3, 5, 7}
Out[1]= 50

In[2]:= {{0, 2, 0}, {4, 2, 0}, {3, 1, 3}} . {{4, 5, 4}, {2, 1, 4}, {2, 0, 2}}
Out[2]= {{4, 2, 8}, {20, 22, 24}, {20, 16, 22}}
```

> 注意：向量与矩阵间的乘法不是 `A B`，而是 `A . B`。此处的 `.` 不可省略，否则会变成逐项相乘。

**习题 2.3 2(2)** 计算并化简 $\begin{pmatrix}\cos \alpha & -\sin \alpha \\ \sin \alpha & \cos \alpha\end{pmatrix}\cdot\begin{pmatrix}\cos \beta & -\sin \beta \\ \sin \beta & \cos \beta\end{pmatrix}$

```mma
In[1]:= FullSimplify[
  {{Cos[a], -Sin[a]}, {Sin[a], Cos[a]}} .
  {{Cos[b], -Sin[b]}, {Sin[b], Cos[b]}}]
Out[1]= {{Cos[a + b], -Sin[a + b]}, {Sin[a + b], Cos[a + b]}}
```

$$\left(\begin{array}{cc} \cos (\alpha +\beta ) & -\sin (\alpha +\beta ) \\ \sin (\alpha +\beta ) & \cos (\alpha +\beta ) \end{array}\right)$$

### 埃尔米特内积

直接使用 `Dot[]` 并不能得到 $\mathbb{C}$ 内的埃尔米特内积。可对一个参数应用 `Conjugate` 以计算埃尔米特内积。

```mma
a = {1 + I, 2 - I, -1 - 2 I};

In[2]:= a . a
Out[2]= 2 I

In[3]:= a . Conjugate[a]
Out[3]= 12

In[4]:= Norm[a]^2
Out[4]= 12
```

也可使用 `Inner` 并定义函数 `HermitianDot[a_, b_] := Inner[#1 Conjugate[#2] &, a, b, Plus]` 以计算埃尔米特内积。

```mma
HermitianDot[a_, b_] := Inner[#1 Conjugate[#2] &, a, b, Plus];

In[6]:= HermitianDot[a, a]
Out[6]= 12
```

### 矩阵幂 `MatrixPower`

计算矩阵的 $k$ 次幂 $A^k$。

**习题 2.3 2(4)** 计算 $\left(\begin{array}{ccc} 1 & a & c \\ 0 & 1 & b \\ 0 & 0 & 1 \end{array}\right)^k$

```mma
In[1]:= ExpandAll[MatrixPower[{{1, a, c}, {0, 1, b}, {0, 0, 1}}, k]]
Out[1]= {{1, a k, -(1/2) a b k + c k + 1/2 a b k^2}, {0, 1, b k}, {0, 0, 1}}
```

$$\left(\begin{array}{ccc} 1 & a k & \frac{1}{2} a b k^2-\frac{1}{2}a b k+c k \\ 0 & 1 & b k \\ 0 & 0 & 1 \end{array}\right)$$

### 单位矩阵 `IdentityMatrix`

计算 $n$ 或 $m\times n$ 阶单位矩阵 $E_n$ 或 $E_{m\times n}$。

```mma
In[1]:= IdentityMatrix[3]
Out[1]= {{1, 0, 0}, {0, 1, 0}, {0, 0, 1}}

In[2]:= IdentityMatrix[{3, 4}]
Out[2]= {{1, 0, 0, 0}, {0, 1, 0, 0}, {0, 0, 1, 0}}

In[3]:= IdentityMatrix[{4, 3}]
Out[3]= {{1, 0, 0}, {0, 1, 0}, {0, 0, 1}, {0, 0, 0}}
```

### 对角矩阵 `DiagonalMatrix`

计算一个对角矩阵 $\mathrm{diag}(\mathbf x)$。

```mma
In[1]:= DiagonalMatrix[{1, 2, 3}]
Out[1]= {{1, 0, 0}, {0, 2, 0}, {0, 0, 3}}
```

## 解线性方程组 `LinearSolve`

求解解给定系数的线性方程组。参数为系数矩阵和常数向量。

**例 1.1** 求方程组 $\begin{cases}3x_1+x_2+x_3=10\\2x_1-2x_2-6x_3=-24\\5x_1+7x_2+x_3=8\end{cases}$ 的解。

```mma
In[1]:= LinearSolve[{{3, 1, 1}, {2, -2, -6}, {5, 7, 1}}, {10, -24, 8}]
Out[1]= {2, -1, 5}
```

解为 $x_1=2, x_2=-1, x_3=5$。

## 行约化 `RowReduce`

计算矩阵的行最简阶梯型。

**例 1.13** 将线性方程组 $\begin{cases}x_1+ax_2+x_3=2\\x_1+2ax_2+2x_3=3\\x_1+x_2+bx_3=4\end{cases}$ 化简为阶梯型，并求解。

```mma
In[1]:= RowReduce[{{1, a, 1, 2}, {1, 2 a, 2, 3}, {1, 1, b, 4}}]
Out[1]= {{1, 0, 0, 1}, {0, 1, 0, (-3 + b)/(-1 + a b)},
  {0, 0, 1, (-1 + 3 a)/(-1 + a b)}}

In[2]:= LinearSolve[{{1, a, 1}, {1, 2 a, 2}, {1, 1, b}}, {2, 3, 4}]
Out[2]= {1, (-3 + b)/(-1 + a b), (-1 + 3 a)/(-1 + a b)}
```

方程组的最简阶梯型/解为
$$\begin{cases}x_1=1\\x_2=\frac{b-3}{ab-1}\\x_3=\frac{3a-1}{ab-1}\end{cases}$$

## 矩阵秩 `MatrixRank`

计算矩阵或向量组的秩。

**习题 2.1 3** 判断向量组是否线性无关，并计算向量组的秩。
$$X_1=(4,-5,2,6),X_2=(2,-2,1,3),X_3=(5,-3,3,9),X_4=(4,-1,5,6)$$

```mma
In[1]:= MatrixRank[{{4, -5, 2, 6}, {2, -2, 1, 3}, {5, -3, 3, 9}, {4, -1, 5, 6}}]
Out[1]= 4
```

$$\mathrm{rank}\left\{X_1,X_2,X_3,X_4\right\}=4$$

向量组线性无关。

**习题 2.2 2(4)** 计算矩阵的秩：$\left(\begin{array}{cccc} 1 & x & -1 & 2 \\ 2 & -1 & x & 5 \\ 1 & 10 & -6 & 1 \end{array}\right)$

> Mathematica 的符号线性代数函数（如 `RowReduce`，`LinearSolve`，`MatrixRank`）的设计目标是快速给出一般解。它不会自动输出类似“当 $x=3$ 时结果为 $A$，否则为 $B$”的分段函数。因此不能直接使用 `MatrixRank` 来计算含参数矩阵的秩。

由 **推论 3.22**，矩阵 $A$ 的秩小于 $r$ 的充分必要条件是 $A$ 的任意 $r$ 阶子式均为 $0$。可以先计算 $A$ 的 $3$ 阶子式行列式为 $0$ 的条件，再分别代入这些条件计算秩。

```mma
In[1]:= A = {{1, x, -1, 2}, {2, -1, x, 5}, {1, 10, -6, 1}};

In[2]:= Reduce[Det[A[[All, 1 ;; 3]]] == 0, x] (* 询问何时秩小于 3，即行列式为 0 *)
Out[2]= x == -5 || x == 3

In[3]:= MatrixRank[A] (* 一般情况 *)
Out[3]= 3

In[4]:= MatrixRank[A /. x -> -5] (* x = -5 *)
Out[4]= 3

In[5]:= MatrixRank[A /. x -> 3] (* x = 3 *)
Out[5]= 2
```

矩阵的秩 $\mathrm{rank}(A)=\begin{cases}2,&x=3\\3,&x\ne3\end{cases}$。

也可以指定 `RowReduce` 的方法为 `CofactorExpansion` 来获得分式形式的结果，从而看出分母中出现了 $x=-5$ 和 $x=3$ 的情况：
```mma
In[6]:= RowReduce[A, Method -> "CofactorExpansion"]
Out[6]= {
  {1, 0, 0, (-1 + 2 (6 - 10 x) + x^2 + 5 (-10 + 6 x))/(-15 + 2 x + x^2)},
  {0, 1, 0, (-27 - x + 2 (12 + x))/(-15 + 2 x + x^2)},
  {0, 0, 1, (41 + 5 (-10 + x) - 2 x)/(-15 + 2 x + x^2)}}
```

对这两种情况分别计算秩即可。

## 矩阵逆 `Inverse`

计算矩阵的逆。

**例 2.39** 求 $A=\left(\begin{array}{cccc} 1 & -1 & 1 & 1 \\ 1 & 1 & -1 & 1 \\ 1 & 1 & 1 & -1 \\ -1 & 1 & 1 & 1 \end{array}\right)$ 的逆 $A^{-1}$。

```mma
In[1]:= Inverse[{{1, -1, 1, 1}, {1, 1, -1, 1}, {1, 1, 1, -1}, {-1, 1, 1, 1}}]
Out[1]= {{1/4, 1/4, 1/4, -(1/4)}, {-(1/4), 1/4, 1/4, 1/4},
  {1/4, -(1/4), 1/4, 1/4}, {1/4, 1/4, -(1/4), 1/4}}
```

$$A^{-1}=\left(\begin{array}{cccc} \frac{1}{4} & \frac{1}{4} & \frac{1}{4} & -\frac{1}{4} \\ -\frac{1}{4} & \frac{1}{4} & \frac{1}{4} & \frac{1}{4} \\ \frac{1}{4} & -\frac{1}{4} & \frac{1}{4} & \frac{1}{4} \\ \frac{1}{4} & \frac{1}{4} & -\frac{1}{4} & \frac{1}{4} \end{array}\right)$$

### 伪逆 `PseudoInverse`

对矩阵 $A$ 计算伪逆矩阵 $A^{(-1)}$，满足 $A\cdot A^{(-1)}\cdot A=A$ 且 $A^{(-1)}\cdot A \cdot A^{(-1)}=A^{(-1)}$。

对于非奇异方阵 $M$，伪逆 $M^{(-1)}$ 等价于标准逆 $M^{-1}$。

## 零空间/解空间/核 `NullSpace`

计算一个向量列表，它形成矩阵的零空间（解空间）的基。

**例 2.44** 求如下方程的通解和基础解系：

$$\left(\begin{array}{cccc} 1 & 2 & 4 & -3 \\ 3 & 5 & 6 & -4 \\ 4 & 5 & -2 & 3 \\ 3 & 8 & 24 & -19 \end{array}\right)\mathbf{x}=\mathbf{0}$$

```mma
In[1]:= NullSpace[{
  {1, 2, 4, -3},
  {3, 5, 6, -4},
  {4, 5, -2, 3},
  {3, 8, 24, -19}}]
Out[1]= {{-7, 5, 0, 1}, {8, -6, 1, 0}}
```

基础解系为 $\left\{\left(-7,5,0,1\right),\left(8,-6,1,0\right)\right\}$，通解为
$\mathbf{x}=k_1(-7,5,0,1)+k_2(8,-6,1,0)$ $(k_1,k_2\in\mathbb{R})$。

## 行列式 `Det`

计算矩阵的行列式。

**习题 3.3 9(3)** 计算行列式 $\left|\begin{array}{cccc} 1 & 1 & 1 & 1 \\ a & b & c & d \\ a^2 & b^2 & c^2 & d^2 \\ a^4 & b^4 & c^4 & d^4 \end{array}\right|$。

```mma
In[1]:= Factor[
  Det[{{1, 1, 1, 1}, {a, b, c, d}, {a^2, b^2, c^2, d^2}, {a^4, b^4, c^4, d^4}}]]
Out[1]= (a - b) (a - c) (b - c) (a - d) (b - d) (c - d) (a + b + c + d)
```

$$(a-b)(a-c)(b-c)(a-d)(b-d)(c-d)(a+b+c+d)$$

**习题 3.3 9(4)** 计算行列式 $\left|\begin{array}{ccccc} a & 1 & 0 & 0 & 0 \\ 4 & a & 2 & 0 & 0 \\ 0 & 3 & a & 3 & 0 \\ 0 & 0 & 2 & a & 4 \\ 0 & 0 & 0 & 1 & a \end{array}\right|$。

```mma
In[1]:= Factor[Det[{
  {a, 1, 0, 0, 0},
  {4, a, 2, 0, 0},
  {0, 3, a, 3, 0},
  {0, 0, 2, a, 4},
  {0, 0, 0, 1, a}}]]
Out[1]= (-4 + a) (-2 + a) a (2 + a) (4 + a)
```

$$(a-4)(a-2)a(a+2)(a+4)$$

## 伴随矩阵 `Adjugate`

计算矩阵的伴随矩阵。

**习题 3.4 1(3)** 求矩阵 $\left(\begin{array}{ccc} 2 & -1 & 3 \\ 0 & 1 & 1 \\ -1 & -2 & 0 \end{array}\right)$ 的伴随矩阵。

```mma
In[1]:= Adjugate[{{2, -1, 3}, {0, 1, 1}, {-1, -2, 0}}]
Out[1]= {{2, -6, -4}, {-1, 3, -2}, {1, 5, 2}}
```

$$\left(\begin{array}{ccc} 2 & -6 & -4 \\ -1 & 3 & -2 \\ 1 & 5 & 2 \end{array}\right)$$

验证 $A$ 的伴随矩阵 $A^*$ 满足 $AA^*=A^*A=\det(A)E$：

```mma
In[1]:= A . Adjugate[A] == Adjugate[A] . A == Det[A] IdentityMatrix[Length[A]]

Out[1]= True
```

## 正交基 `Orthogonalize`

计算一组向量的 Gram-Schmidt 标准正交基。

**例题** 对向量组 $u_1=[1,1,0,0],u_2=[1,0,1,0],u_3=[-1,0,0,1],u_4=[1,-1,-1,1]$ 进行 Gram-Schmidt 正交化。

手动计算 Gram-Schmidt 方法的过程如下：

正交化

$$v_1=u_1=\left[1,1,0,0\right]$$
$$v_2=u_2-\frac{u_2\cdot v_1}{v_1\cdot v_1}v_1=\left[\frac{1}{2},-\frac{1}{2},1,0\right]$$
$$v_3=u_3-\frac{u_3\cdot v_1}{v_1\cdot v_1}v_1-\frac{u_3\cdot v_2}{v_2\cdot v_2}v_2=\left[-\frac{1}{3},\frac{1}{3},\frac{1}{3}, 1\right]$$
$$v_4=u_4-\frac{u_4\cdot v_1}{v_1\cdot v_1}v_1-\frac{u_4\cdot v_2}{v_2\cdot v_2}v_2-\frac{u_4\cdot v_3}{v_3\cdot v_3}v_3=\left[1,-1,-1,1\right]$$

标准化

$$v_1'=\frac{v_1}{\|v_1\|}=\left[\frac{1}{\sqrt{2}}, \frac{1}{\sqrt{2}}, 0, 0\right]$$
$$v_2'=\frac{v_2}{\|v_2\|}=\left[\frac{1}{\sqrt{6}}, -\frac{1}{\sqrt{6}}, \sqrt{\frac{2}{3}}, 0\right]$$
$$v_3'=\frac{v_3}{\|v_3\|}=\left[-\frac{1}{2\sqrt{3}}, \frac{1}{2\sqrt{3}}, \frac{1}{2\sqrt{3}}, \frac{\sqrt{3}}{2}\right]$$
$$v_4'=\frac{v_4}{\|v_4\|}=\left[\frac{1}{2}, -\frac{1}{2}, -\frac{1}{2}, \frac{1}{2}\right]$$

```mma
In[1]:= Orthogonalize[{{1, 1, 0, 0}, {1, 0, 1, 0}, {-1, 0, 0, 1}, {1, -1, -1, 1}}]
Out[1]= {
  {1/Sqrt[2], 1/Sqrt[2], 0, 0},
  {1/Sqrt[6], -(1/Sqrt[6]), Sqrt[2/3], 0},
  {-(1/(2 Sqrt[3])), 1/(2 Sqrt[3]), 1/(2 Sqrt[3]), Sqrt[3]/2},
  {1/2, -(1/2), -(1/2), 1/2}}
```

验证给出的每个向量均为单位向量且相互正交：

```mma
v = Orthogonalize[{{1, 1, 0, 0}, {1, 0, 1, 0}, {-1, 0, 0, 1}, {1, -1, -1, 1}}];

In[3]:= Table[Norm[v[[i]]], {i, Length[v]}]
Out[3]= {1, 1, 1, 1}

In[4]:= Table[v[[i]] . v[[j]], {i, 4}, {j, i - 1}]
Out[4]= {{}, {0}, {0, 0}, {0, 0, 0}}
```

可见给出的向量均为单位向量，且两两点积为 $0$，即相互正交。验证也可以使用下文中提到的 `OrthogonalMatrixQ`。

**例 4.36** 对向量组 $u_1=[2,-1,0,0],u_2=[3,0,1,0],u_3=[1,0,0,1]$ 进行 Gram-Schmidt 正交化。

```mma
In[1]:= Orthogonalize[{{2, 1, 0, 0}, {3, 0, 1, 0}, {1, 0, 0, 1}}]
Out[1]= {
  {2/Sqrt[5], 1/Sqrt[5], 0, 0},
  {3/Sqrt[70], -3 Sqrt[2/35], Sqrt[5/14], 0},
  {1/Sqrt[210], -Sqrt[(2/105)], -Sqrt[(3/70)], Sqrt[14/15]}}
```

**习题 4.3 15** 将向量 $X_1=\frac{1}{2}(1,-1,1,1)$ 扩充为 $\mathbb{R}^4$ 的标准正交基。

显然标准正交基不唯一，因此任取 $X_2,X_3,X_4$ 进行标准化即可。此处取 $X_2=(1,0,0,0),X_3=(0,1,0,0),X_4=(0,0,1,0)$：

```mma
In[1]:= Orthogonalize[{
  {1, -1, 1, 1},
  {1, 0, 0, 0},
  {0, 1, 0, 0},
  {0, 0, 1, 0}}]
Out[1]= {
  {1/2, -(1/2), 1/2, 1/2},
  {Sqrt[3]/2, 1/(2 Sqrt[3]), -(1/(2 Sqrt[3])), -(1/(2 Sqrt[3]))},
  {0, Sqrt[2/3], 1/Sqrt[6], 1/Sqrt[6]},
  {0, 0, 1/Sqrt[2], -(1/Sqrt[2])}}
```

得一组标准正交基
$$
[Y_1,Y_2,Y_3,Y_4]=\left(
\begin{array}{cccc}
 \frac{1}{2} & -\frac{1}{2} & \frac{1}{2} & \frac{1}{2} \\
 \frac{\sqrt{3}}{2} & \frac{1}{2 \sqrt{3}} & -\frac{1}{2 \sqrt{3}} & -\frac{1}{2 \sqrt{3}} \\
 0 & \sqrt{\frac{2}{3}} & \frac{1}{\sqrt{6}} & \frac{1}{\sqrt{6}} \\
 0 & 0 & \frac{1}{\sqrt{2}} & -\frac{1}{\sqrt{2}} \\
\end{array}
\right)
$$

正交基也适用于埃尔米特空间 $\mathbb{C}$。

**习题 6.3 (1)** 把向量组 $X_1=(1,1-\mathrm{i},2),x_2=(2,-1+3 \mathrm{i},1-\mathrm{i})$ 扩充为埃尔米特空间的正交基。

任取 $X_3$（此处取 $X_3=(1,1,1)$）进行正交化即可。

```mma
In[1]:= Orthogonalize[{{1, 1 - I, 2}, {2, -1 + 3 I, 1 - I}, {1, 1, 1}}]
Out[1]= {
  {1/Sqrt[7], (1 - I)/Sqrt[7], 2/Sqrt[7]}, 
  {1/2, -(1/4) + (3 I)/4, 1/4 - I/4}, 
  {(5/2 + (3 I)/2)/Sqrt[14], (1/2 - I)/Sqrt[14], -((2 + I/2)/Sqrt[14])}}
```

可验证向量间相互正交：
```mma
In[2]:= UnitaryMatrixQ[
 Orthogonalize[{{1, 1 - I, 2}, {2, -1 + 3 I, 1 - I}, {1, 1, 1}}]]
Out[2]= True
```

## QR 分解 `QRDecomposition`

将矩阵 $A$ 分解为正交矩阵 $Q$ 与上三角矩阵 $R$，$A=Q\cdot R$。

**例 4.37** 对矩阵 $A=\begin{pmatrix} 2 & 3 & 1 \\ -1 & 0 & 0 \\ 0 & -1 & 0 \\ 0 & 0 & 1 \end{pmatrix}$ 求出矩阵 $Q$ 和 $R$，使得 $A=Q\cdot R$ 且 $Q$ 为正交矩阵，$R$ 为上三角矩阵。

> 由于 `QRDecomposition` 的输出是形如 `{q, r}` 的一个列表，所以可以进行一些处理使其输出变得更美观。

```mma
A = {{2, 3, 1}, {-1, 0, 0}, {0, -1, 0}, {0, 0, 1}};
{Q, R} = QRDecomposition[A];
{Q // Transpose // MatrixForm, R // MatrixForm}
```

> 注意：此处 `QRDecomposition` 给出的 `Q` 是转置过的，需要手动再转置一次。

$$Q=\left(
\begin{array}{ccc}
 \frac{2}{\sqrt{5}} & \frac{3}{\sqrt{70}} & \frac{1}{\sqrt{210}} \\
 -\frac{1}{\sqrt{5}} & 3 \sqrt{\frac{2}{35}} & \sqrt{\frac{2}{105}} \\
 0 & -\sqrt{\frac{5}{14}} & \sqrt{\frac{3}{70}} \\
 0 & 0 & \sqrt{\frac{14}{15}} \\
\end{array}
\right)$$

$$R=\left(
\begin{array}{ccc}
 \sqrt{5} & \frac{6}{\sqrt{5}} & \frac{2}{\sqrt{5}} \\
 0 & \sqrt{\frac{14}{5}} & \frac{3}{\sqrt{70}} \\
 0 & 0 & \sqrt{\frac{15}{14}} \\
\end{array}
\right)$$

**例题**（接正交基部分）：$u_1=[1,1,0,0],u_2=[1,0,1,0],u_3=[-1,0,0,1],u_4=[1,-1,-1,1]$，求矩阵 $A=(u_1,u_2,u_3,u_4)$ 的 QR 分解。

前面已经得到
$$\begin{align*}\mathbf{v}_1' &= \left[\frac{1}{\sqrt{2}}, \frac{1}{\sqrt{2}}, 0, 0\right] &&= \frac{1}{\sqrt{2}}\,\mathbf{u}_1 \\ \mathbf{v}_2' &= \left[\frac{1}{\sqrt{6}}, -\frac{1}{\sqrt{6}}, \sqrt{\frac{2}{3}}, 0\right] &&= -\frac{1}{\sqrt{6}}\,\mathbf{u}_1 + \sqrt{\frac{2}{3}}\,\mathbf{u}_2 \\ \mathbf{v}_3' &= \left[-\frac{1}{2\sqrt{3}}, \frac{1}{2\sqrt{3}}, \frac{1}{2\sqrt{3}}, \frac{\sqrt{3}}{2}\right] &&= \frac{1}{2\sqrt{3}}\,\mathbf{u}_1 + \frac{1}{2\sqrt{3}}\,\mathbf{u}_2 + \frac{\sqrt{3}}{2}\,\mathbf{u}_3 \\ \mathbf{v}_4' &= \left[\frac{1}{2}, -\frac{1}{2}, -\frac{1}{2}, \frac{1}{2}\right] &&= 0\,\mathbf{u}_1 + 0\,\mathbf{u}_2 + 0\,\mathbf{u}_3 + \frac{1}{2}\,\mathbf{u}_4 \end{align*}$$

将 $(\mathbf{v}_i')$ 拼合得到 $Q$：
$$Q=\left(\begin{array}{cccc} \frac{1}{\sqrt{2}} & \frac{1}{\sqrt{6}} & -\frac{1}{2 \sqrt{3}} & \frac{1}{2} \\ \frac{1}{\sqrt{2}} & -\frac{1}{\sqrt{6}} & \frac{1}{2 \sqrt{3}} & -\frac{1}{2} \\ 0 & \sqrt{\frac{2}{3}} & \frac{1}{2 \sqrt{3}} & -\frac{1}{2} \\ 0 & 0 & \frac{\sqrt{3}}{2} & \frac{1}{2} \end{array}\right)$$

将每个线性组合的系数作为列向量得到 $R^{-1}$：
$$R^{-1}=\left(\begin{array}{cccc} \frac{1}{\sqrt{2}} & -\frac{1}{\sqrt{6}} & \frac{1}{2 \sqrt{3}} & 0 \\ 0 & \sqrt{\frac{2}{3}} & \frac{1}{2 \sqrt{3}} & 0 \\ 0 & 0 & \frac{\sqrt{3}}{2} & 0 \\ 0 & 0 & 0 & \frac{1}{2} \end{array}\right)$$

$$R=\left(\begin{array}{cccc} \sqrt{2} & \frac{1}{\sqrt{2}} & -\frac{1}{\sqrt{2}} & 0 \\ 0 & \sqrt{\frac{3}{2}} & -\frac{1}{\sqrt{6}} & 0 \\ 0 & 0 & \frac{2}{\sqrt{3}} & 0 \\ 0 & 0 & 0 & 2 \end{array}\right)$$

```mma
(* 将行向量转为列向量 *)
A = Transpose[{{1, 1, 0, 0}, {1, 0, 1, 0}, {-1, 0, 0, 1}, {1, -1, -1, 1}}];
{Q, R} = QRDecomposition[A];
{Q // Transpose // MatrixForm, R // MatrixForm}
```

给出了同样的结果。

## 正交矩阵判定 `OrthogonalMatrixQ`

判定矩阵是否为正交矩阵。

**例题** 判定上题中的 $Q$，$Q^{-1}$ 与 $R$ 是否为正交矩阵。

```mma
A = Transpose[{{1, 1, 0, 0}, {1, 0, 1, 0}, {-1, 0, 0, 1}, {1, -1, -1, 1}}];
{Q, R} = QRDecomposition[A];

In[1]:= OrthogonalMatrixQ[Q]
Out[1]= True

In[2]:= OrthogonalMatrixQ[Inverse[Q]]
Out[2]= True

In[3]:= OrthogonalMatrixQ[R]
Out[3]= False
```

## 酉矩阵判定 `UnitaryMatrixQ`

判定矩阵是否为酉矩阵。

**习题 6.3 4(1)** 验证 $\frac{1}{\sqrt{3}}\left(\begin{array}{cc} 1+\mathrm{i} & 1 \\ -1 & 1-\mathrm{i} \end{array}\right)$ 是酉矩阵。

```mma
In[1]:= UnitaryMatrixQ[1/Sqrt[3] {{1 + I, 1}, {-1, 1 - I}}]
Out[1]= True
```

所有的正交矩阵都是酉矩阵，但酉矩阵不一定是正交矩阵。

```mma
In[2]:= OrthogonalMatrixQ[1/Sqrt[3] {{1 + I, 1}, {-1, 1 - I}}]
Out[2]= False
```

## Cholesky 分解 `CholeskyDecomposition`

将矩阵分解为 $A=P^T\cdot P$ 的形式，其中 $P$ 为上三角矩阵。

**例题** 将二次型 $f(x,y,z)=4x^2+10y^2+5z^2-4xy+4xz+4yz$ 配方，并求对应矩阵的 Cholesky 分解。

$$F=\left(\begin{array}{ccc} 4 & -2 & 2 \\ -2 & 10 & 2 \\ 2 & 2 & 5 \end{array}\right)$$

满足 $(x,y,z)\cdot F \cdot [x,y,z]=f(x,y,z)$

配方得 $f(x,y,z)=4\left[x-\frac{1}{2}(y-z)\right]^2 + 9\left(y+\frac{1}{3}z\right)^2 + 3z^2$

令 $x'=x-\frac{1}{2}(y-z)=x-\frac{1}{2}y+\frac{1}{2}z,y'=y+\frac{1}{3}z,z'=z$，则典范式 $q=f(x,y,z)=4x'^2+9y'^2+3z'^2$

取 $x',y',z'$ 的系数拼合得到 $M=\left(\begin{array}{ccc} 1 & -\frac{1}{2} & \frac{1}{2} \\ 0 & 1 & \frac{1}{3} \\ 0 & 0 & 1 \end{array}\right)$

取 $f(x,y,z)$ 配方后的系数得到 $\Lambda=\mathrm{diag}(4,9,3)=\left(\begin{array}{ccc} 4 & 0 & 0 \\ 0 & 9 & 0 \\ 0 & 0 & 3 \end{array}\right)$
$$\Lambda^\frac{1}{2}=\mathrm{diag}(2,3,\sqrt{3})=\left(\begin{array}{ccc} 2 & 0 & 0 \\ 0 & 3 & 0 \\ 0 & 0 & \sqrt{3} \end{array}\right)$$

则
$$F=M^T\cdot \Lambda \cdot M=(\Lambda^{1/2}\cdot M)^T \cdot (\Lambda^{1/2}\cdot M)$$

$$P=\Lambda^{1/2}\cdot M=\left(\begin{array}{ccc} 2 & -1 & 1 \\ 0 & 3 & 1 \\ 0 & 0 & \sqrt{3} \end{array}\right)$$

```mma
In[1]:= CholeskyDecomposition[{{4, -2, 2}, {-2, 10, 2}, {2, 2, 5}}]

Out[1]= {{2, -1, 1}, {0, 3, 1}, {0, 0, Sqrt[3]}}
```

或使用 Jacobi 法计算主子式

+ $\Delta_0=1$
+ $\Delta_1=4$
+ $\Delta_2=\left| \begin{array}{cc} 4 & -2 \\ -2 & 10 \end{array}\right|=36$
+ $\Delta_3=\left| \begin{array}{ccc} 4 & -2 & 2 \\ -2 & 10 & 2 \\ 2 & 2 & 5 \end{array}\right|=108$
+ $D_{12} = f_{12} = -2$
+ $D_{13} = f_{13} = 2$
+ $D_{23} = \left| \begin{array}{cc} f_{11} & f_{13} \\ f_{21} & f_{23} \end{array} \right| = 12$

$$\begin{align*}q=f(x,y,z) &= \frac{\Delta_1}{\Delta_0}\left(x + \frac{D_{12}}{\Delta_1}y + \frac{D_{13}}{\Delta_1}z\right)^2 + \frac{\Delta_2}{\Delta_1}\left(y + \frac{D_{23}}{\Delta_2}z\right)^2 + \frac{\Delta_3}{\Delta_2}z^2 \\ &= \ 4\left(x-\frac{1}{2}y+\frac{1}{2}z\right)^2+9\left(y+\frac{1}{3}z\right)^2+3z^2\end{align*}$$

也可得到与配方法同样的结果。

### （半）正定/负定矩阵判定 `PositiveDefiniteMatrixQ`，`NegativeDefiniteMatrixQ` 与相应的 `Semi` 版本

判定矩阵是否为（半）正定或（半）负定矩阵。

**习题 4.4 10** 证明对称矩阵 $A=\left(\begin{array}{ccc} 4 & -2 & 2 \\ -2 & 10 & 2 \\ 2 & 2 & 5 \end{array}\right)$ 是正定的，并分解成形式 $P^T\cdot P$，其中 $P$ 是矩阵。

```mma
In[1]:= A = {{4, -2, 2}, {-2, 10, 2}, {2, 2, 5}};

In[2]:= PositiveDefiniteMatrixQ[A]
Out[2]= True

In[3]:= CholeskyDecomposition[A]
Out[3]= {{2, -1, 1}, {0, 3, 1}, {0, 0, Sqrt[3]}}
```

给出
$$P=\left(\begin{array}{ccc} 2 & -1 & 1 \\ 0 & 3 & 1 \\ 0 & 0 & \sqrt{3} \end{array}\right)$$

验证 $P^T\cdot P=A$：

```mma
In[4]:= Transpose[CholeskyDecomposition[A]] . CholeskyDecomposition[A] == A
Out[4]= True
```

## LU分解 `LUDecomposition`

计算矩阵的 LU 分解。

## 平面变换矩阵

下面给出一系列平面线性变换矩阵。

+ 旋转矩阵 `RotationMatrix`
+ 缩放矩阵 `ScalingMatrix`
+ 剪切矩阵 `ShearingMatrix`
+ 反射矩阵 `ReflectionMatrix`

绕原点逆时针旋转 $\frac{\pi}{4}$，以 $x$ 轴为轴反射，以 $y$ 轴为轴反射，以 $y=x$ 轴为轴反射的变换矩阵分别为：

```mma
In[1]:= RotationMatrix[Pi/4]
Out[1]= {{1/Sqrt[2], -(1/Sqrt[2])}, {1/Sqrt[2], 1/Sqrt[2]}}

In[2]:= ReflectionMatrix[{0, 1}] (* 以 x 轴为轴 *)
Out[2]= {{1, 0}, {0, -1}}

In[3]:= ReflectionMatrix[{1, 0}] (* 以 y 轴为轴 *)
Out[3]= {{-1, 0}, {0, 1}}

In[4]:= ReflectionMatrix[{1, -1}] (* 以 y=x 为轴 *)
Out[4]= {{0, 1}, {1, 0}}
```

> 注：`ReflectionMatrix` 中的向量表示反射轴/面的法向量。

**习题 5.1 4** 求出线性变换 $\mathcal{T}$ 的矩阵：$\mathcal{T}$ 先做关于 $x$ 轴的反射，再绕原点旋转角度 $\frac{\pi}{4}$。

```mma
In[1]:= RotationMatrix[Pi/4] . ReflectionMatrix[{0, 1}]
Out[1]= {{1/Sqrt[2], 1/Sqrt[2]}, {1/Sqrt[2], -(1/Sqrt[2])}}
```

$$S=\left(\begin{array}{cc} \frac{1}{\sqrt{2}} & \frac{1}{\sqrt{2}} \\ \frac{1}{\sqrt{2}} & -\frac{1}{\sqrt{2}} \end{array}\right)$$

**例题** 判断旋转矩阵是否为正交矩阵。

```mma
In[1]:= RotationMatrix[θ]
Out[1]= {{Cos[θ], -Sin[θ]}, {Sin[θ], Cos[θ]}}

In[2]:= OrthogonalMatrixQ[RotationMatrix[θ]]
Out[2]= True
```

可见任意平面旋转矩阵均为正交矩阵。

## 特征值与特征向量 `Eigenvalues`，`Eigenvectors` 与 `Eigensystem`

`Eigenvalues` 计算矩阵的特征值列表，`Eigenvectors` 计算对应的特征向量列表，`Eigensystem` 计算特征值与特征向量的成对列表。

**习题 5.3 4** 求矩阵 $\left(\begin{array}{ccc} 1 & 0 & -2 \\ 2 & -1 & -2 \\ -2 & 2 & 0 \end{array}\right)$ 的对角型和对角化变换矩阵。

特征多项式 $\det\left(A-\lambda E\right)=\left| \begin{array}{ccc} 1-\lambda  & 0 & -2 \\ 2 & -1-\lambda & -2 \\ -2 & 2 & -\lambda  \\ \end{array}\right|=-\lambda^3+\lambda=-(\lambda-1)\lambda(\lambda+1)$

令 $\det\left(A-\lambda E\right)=0$ 得 $\lambda_1=-1,\lambda_2=1,\lambda_3=0$

对角型
$$\Lambda=\mathrm{diag}(-1,1,0)=\left(\begin{array}{ccc} -1 & 0 & 0 \\ 0 & 1 & 0 \\ 0 & 0 & 0 \end{array}\right)$$

将 $\lambda_i$ 代入 $(A-\lambda_i E)\mathbf{x_i}=\mathbf{0}$，解得对应的特征向量为 $\mathbf{x_1}=[2,1,2],\mathbf{x_2}=[1,1,0],\mathbf{x_3}=[2,2,1]$，拼合得到对角化变换矩阵
$$T=(\mathbf{x_1},\mathbf{x_2},\mathbf{x_3})=\left(\begin{array}{ccc} 2 & 1 & 2 \\ 1 & 1 & 2 \\ 2 & 0 & 1 \end{array}\right)$$

```mma
In[1]:= A = {{1, 0, -2}, {2, -1, -2}, {-2, 2, 0}};

In[2]:= Eigenvalues[A]
Out[2]= {-1, 1, 0}

In[3]:= Eigenvectors[A]
Out[3]= {{2, 1, 2}, {1, 1, 0}, {2, 2, 1}}
```

验证对每个 $\lambda_i$ 和 $\mathbf{x_i}$，都有 $A\cdot \mathbf{x_i}=\lambda_i \mathbf{x_i}$：

```mma
In[4]:= Table[
 A . Eigenvectors[A][[i]] == 
  Eigenvalues[A][[i]] Eigenvectors[A][[i]], {i, Length[A]}]
Out[4]= {True, True, True}
```

**例 5.50** 找出一个正交矩阵 $B$ 使得对称矩阵 $A=\left(\begin{array}{ccc} -6 & 2 & 3 \\ 2 & -3 & 6 \\ 3 & 6 & 2 \end{array}\right)$ 通过矩阵 $B$ 对角化。

```mma
In[1]:= A = {{-6, 2, 3}, {2, -3, 6}, {3, 6, 2}};

(* 计算 A 的特征向量 *)
In[2]:= Eigenvectors[A] 
Out[2]= {{-3, 0, 1}, {-2, 1, 0}, {1, 2, 3}}

(* 将 A 的特征向量正交化并转置为列向量 *)
In[3]:= B = Transpose[Orthogonalize[Eigenvectors[A]]] 
Out[3]= {{-(3/Sqrt[10]), -(1/Sqrt[35]), 1/Sqrt[14]}, {0, Sqrt[5/7], 
  Sqrt[2/7]}, {1/Sqrt[10], -(3/Sqrt[35]), 3/Sqrt[14]}}
```

$$B=\left(\begin{array}{ccc} -\frac{3}{\sqrt{10}} & -\frac{1}{\sqrt{35}} & \frac{1}{\sqrt{14}} \\ 0 & \sqrt{\frac{5}{7}} & \sqrt{\frac{2}{7}} \\ \frac{1}{\sqrt{10}} & -\frac{3}{\sqrt{35}} & \frac{3}{\sqrt{14}} \end{array}\right)$$

验证 $B^{-1}AB$ 为对应特征值排成的对角矩阵 $\mathrm{diag}(-7,-7,7)$：

```mma
In[4]:= FullSimplify[Inverse[B] . A . B]
Out[4]= {{-7, 0, 0}, {0, -7, 0}, {0, 0, 7}}

In[5]:= DiagonalMatrix[Eigenvalues[A]]
Out[5]= {{-7, 0, 0}, {0, -7, 0}, {0, 0, 7}}
```

与课本上的结果一致。事实上，不必手动对 $B$ 进行正交化，`Eigenvectors` 给出的特征向量本身就是相互正交的。

```mma
In[6]:= B = Transpose[Eigenvectors[A]]
Out[6]= {{-3, -2, 1}, {0, 1, 2}, {1, 0, 3}}

In[7]:= FullSimplify[Inverse[B] . A . B]
Out[7]= {{-7, 0, 0}, {0, -7, 0}, {0, 0, 7}}
```

**例题** 求 $a_{n+2}=4 a_{n+1}+5a_n$ 的通项公式。

记
$$A=\left(\begin{array}{ccc} 4 & 5 & 0 \\ 0 & 4 & 5 \\ 0 & 1 & 0 \end{array}\right)$$

有
$$[a_{n+2},a_{n+1},a_{n}]=A[a_{n+1}, a_n, a_{n-1}]$$

```mma
In[1]:= A = {{4, 5, 0}, {0, 4, 5}, {0, 1, 0}};

In[2]:= Λ = DiagonalMatrix[Eigenvalues[A]]
Out[2]= {{5, 0, 0}, {0, 4, 0}, {0, 0, -1}}

(* 此处 Eigenvectors[A] 以行向量的形式给出，需要转置为列向量 *)
In[3]:= P = Transpose[Eigenvectors[A]]
Out[3]= {{25, 1, 1}, {5, 0, -1}, {1, 0, 1}}

In[4]:= Inverse[P]
Out[4]= {{0, 1/6, 1/6}, {1, -4, -5}, {0, -(1/6), 5/6}}

In[5]:= A == P . Λ . Inverse[P]
Out[5]= True
```

算得特征值 $\lambda_1=5,\lambda_2=4,\lambda_3=-1$，对应的特征向量 $\mathbf{x_1}=[25,5,1],\mathbf{x_2}=[1,0,0],\mathbf{x_3}=[1,-1,1]$。

对角型
$$\Lambda=\mathrm{diag}(5,4,-1)=\left(\begin{array}{ccc} 5 & 0 & 0 \\ 0 & 4 & 0 \\ 0 & 0 & -1 \end{array}\right)$$

对角化变换矩阵
$$P=(\mathbf{x_1},\mathbf{x_2},\mathbf{x_3})=\left(\begin{array}{ccc} 25 & 1 & 1 \\ 5 & 0 & -1 \\ 1 & 0 & 1 \end{array}\right)$$
$$P^{-1}=\left(\begin{array}{ccc} 0 & \frac{1}{6} & \frac{1}{6} \\ 1 & -4 & -5 \\ 0 & -\frac{1}{6} & \frac{5}{6} \end{array}\right)$$

满足
$$A = P \Lambda P^{-1}$$
$$A^n = P \Lambda^n P^{-1}$$

$$[a_{n+2},a_{n+1},a_{n}]=A^n[a_{2},a_{1},a_{0}]=P \Lambda^n P^{-1}[a_{2},a_{1},a_{0}]$$

$$[a_{n+2},a_{n+1},a_{n}] = c_1 \cdot 5^n \begin{pmatrix} 25 \\ 5 \\ 1 \end{pmatrix} + c_2 \cdot 4^n \begin{pmatrix} 1 \\ 0 \\ 0 \end{pmatrix} + c_3 \cdot (-1)^n \begin{pmatrix} 1 \\ -1 \\ 1 \end{pmatrix}$$

系数 $c_1, c_2, c_3$ 由初始值决定。

计算 $P^{-1}$ 的第二行（对应 $\lambda_2=4$ 的系数 $c_2$），为 $(1, -4, -5)$。则 $c_2 = 1 \cdot a_2 - 4 \cdot a_1 - 5 \cdot a_0$。由于数列满足 $a_2 = 4a_1 + 5a_0$，所以 $c_2 \equiv 0$。

求解 $a_n$ 只需关注向量的第三个分量：
$$a_n = c_1 \cdot 5^n \cdot (1) + 0 \cdot 4^n \cdot (0) + c_3 \cdot (-1)^n \cdot (1) = c_1 5^n + c_3 (-1)^n$$

其中 $c_1, c_3$ 是由初始值 $a_0, a_1$ 决定的常数。

> 注：对二阶递推使用 $2$ 阶矩阵 $\begin{pmatrix} 4 & 5 \\ 1 & 0 \end{pmatrix}$ 即可，这样就只会得到 $5$ 和 $-1$ 两个特征值，计算会更简洁。此处使用 $3$ 阶仅为了展示特征值与特征向量的计算方法。

### 可对角化矩阵判定 `DiagonalizableMatrixQ`

判定矩阵是否为可对角化矩阵。

**习题 5.3 5** 求矩阵 $\left(\begin{array}{ccc} 0 & -1 & 0 \\ 0 & 0 & 1 \\ -1 & -3 & 3 \end{array}\right)$ 的特征值和特征子空间，并判定该矩阵是否可对角化。

```mma
In[1]:= A = {{0, -1, 0}, {0, 0, 1}, {-1, -3, 3}};

In[2]:= Eigenvalues[A]
Out[2]= {1, 1, 1}

In[3]:= Eigensystem[A]
Out[3]= {{1, 1, 1}, {{-1, 1, 1}, {0, 0, 0}, {0, 0, 0}}}

In[4]:= DiagonalizableMatrixQ[A]
Out[4]= False
```

矩阵的唯一特征值为 $\lambda=1$，对应的特征子空间 $E_1=\left\{ k[-1,1,1] \mid k\in \mathbb{R} \right\}=\left<[-1,1,1]\right>$，子空间的一个基 $\mathbf{p}=[-1,1,1]$。由于特征值的代数重数为 $3$，而几何重数为 $1$，所以该矩阵不可对角化。

## 特征多项式 `CharacteristicPolynomial`

计算矩阵的特征多项式。

**例 5.23** 求矩阵 $A=\left(\begin{array}{ccc} -1 & 4 & 3 \\ -2 & 5 & 3 \\ 2 & -4 & -4 \end{array}\right)$ 的特征多项式。

$$\chi_A(t)=\det(A-tE)$$

```mma
In[1]:= A = {{-1, 4, 3}, {-2, 5, 3}, {2, -4, -4}};

In[2]:= CharacteristicPolynomial[A, t]
Out[2]= -6 + 7 t - t^3

In[3]:= Det[A - t IdentityMatrix[Length[A]]]
Out[3]= -6 + 7 t - t^3

In[4]:= Factor[CharacteristicPolynomial[A, t]]
Out[4]= -((-2 + t) (-1 + t) (3 + t))
```

> 注：此处的特征多项式与课本上的特征多项式（$\chi_A(t)=\det(tE-A)$）略有不同。

置特征多项式为零，可解出矩阵的特征值。

```mma
In[5]:= Solve[CharacteristicPolynomial[A, t] == 0, t]
Out[5]= {{t -> -3}, {t -> 1}, {t -> 2}}

In[6]:= Eigenvalues[A]
Out[6]= {-3, 2, 1}
```

验证矩阵的行列式等于其特征多项式的常数项：

```mma
In[7]:= Det[A] == (CharacteristicPolynomial[A, t] /. t -> 0)
Out[7]= True
```

## 极小多项式 `MatrixMinimalPolynomial`

计算矩阵的极小多项式。

> 注意：`MatrixMinimalPolynomial` 函数不在 Mathematica 的内置函数中，需要使用 `ResourceFunction["MatrixMinimalPolynomial"]`。

**例题** 求 $A=\left(\begin{array}{ccc} 1 & 2 & 0 \\ 0 & 3 & 0 \\ 0 & 0 & 3 \end{array}\right)$ 的特征多项式和极小多项式。

```mma
In[1]:= A = {{1, 2, 0}, {0, 3, 0}, {0, 0, 3}};

In[2]:= Factor[CharacteristicPolynomial[A, t]]
Out[2]= -(-3 + t)^2 (-1 + t)

In[3]:= Factor[ResourceFunction["MatrixMinimalPolynomial"][A][t]]
Out[3]= (-3 + t) (-1 + t)
```

$$\chi_A(t)=\det(A-tE)=-(t-3)^2 (t-1)$$
$$\mu_A(t)=(t-3) (t-1)$$

验证 $\chi_A(A)=\mu_A(A)=0$：

```mma
In[4]:= MatrixFunction[
 Function[t, Evaluate[CharacteristicPolynomial[A, t]]], A]
Out[4]= {{0, 0, 0}, {0, 0, 0}, {0, 0, 0}}

In[5]:= MatrixFunction[
 ResourceFunction["MatrixMinimalPolynomial"][A], A]
Out[5]= {{0, 0, 0}, {0, 0, 0}, {0, 0, 0}}
```

> 注：直接使用 `CharacteristicPolynomial[A, t] /. t -> A` 将 `A` 代入会得到错误的结果，原因是默认的 `^` 为对矩阵的每个元素进行幂运算，而不是矩阵的幂。需要手动使用矩阵幂（`9 MatrixPower[A, 0] - 15 MatrixPower[A, 1] + 7 MatrixPower[A, 2] -  MatrixPower[A, 3]`）或使用 `MatrixFunction` 如上例。`MatrixFunction[9 - 15 # + 7 #^2 - #^3 &, A]` 或 `MatrixFunction[Function[t, 9 - 15 t + 7 t^2 - t^3], A]` 两种写法等价。

**习题 5.5 2(2)** 求矩阵 $A=\left(\begin{array}{ccc} 4 & -2 & -2 \\ -5 & 7 & -5 \\ -6 & 6 & -4 \end{array}\right)$ 的的特征多项式和极小多项式。

```mma
In[1]:= A = {{4, -2, -2}, {-5, 7, -5}, {-6, 6, -4}};

In[2]:= Factor[CharacteristicPolynomial[A, t]]
Out[2]= -((-2 + t) (-18 - 5 t + t^2))

In[3]:= Factor[ResourceFunction["MatrixMinimalPolynomial"][A][t]]
Out[3]= (-2 + t) (-18 - 5 t + t^2)
```

$$\chi_A(t)=-\left((t-2) \left(t^2-5 t-18\right)\right)$$
$$\mu_A(t)=(t-2) \left(t^2-5 t-18\right)$$

## 最小二乘法拟合 `Fit`

求最小化 $\left|\left|AX=B\right|\right|$ 的拟合向量 $X$。

**例 5.65** 实验观测到一个曲面 $z=f(x,y)$ 的一些取值如下：$f(1,1)=-1.1,f(1,2)=0.9,f(2,1)=0.2,f(2,2)=2.0,f(3,1)=0.9,f(3,2)=3.1$，希望用一个平面 $z=ax+by+c$ 逼近该曲面，确定参数 $a,b,c$。

$$A=\left(\begin{array}{ccc} 1 & 1 & 1 \\ 2 & 1 & 1 \\ 3 & 1 & 1 \\ 1 & 2 & 1 \\ 2 & 2 & 1 \\ 3 & 2 & 1 \end{array}\right)$$
$$B=[-1.1, 0.2, 0.9, 0.9, 2.0, 3.1]$$
$$X=[a,b,c]$$

对 $AX=B$ 进行拟合：

```mma
In[1]:= A = {{1, 1, 1}, {2, 1, 1}, {3, 1, 1}, {1, 2, 1}, {2, 2, 1}, {3, 2, 1}};
In[2]:= B = {-1.1, 0.2, 0.9, 0.9, 2.0, 3.1};
In[3]:= X = Fit[{A, B}]
Out[3]= {1.05, 2., -4.1}
```

得 $X=[1.05, 2., -4.1]$，即 $a=1.05,b=2.0,c=-4.1$。

对最小二乘法，有 $A^T A X = A^T B$。当 $A^T A$ 可逆时，$X=(A^T A)^{-1} A^T B$。

```mma
In[4]:= Inverse[Transpose[A] . A] . Transpose[A] . B
Out[4]= {1.05, 2., -4.1}
```

## 奇异值 `SingularValueList`

计算矩阵的非零奇异值列表。

```mma
In[1]:= SingularValueList[({{1, 2}, {3, 4}})]
Out[1]= {Sqrt[15 + Sqrt[221]], Sqrt[15 - Sqrt[221]]}
```

验证非零奇异值的个数等于矩阵的秩：

```mma
In[2]:= Length[SingularValueList[{{1, 2, 3}, {4, 5, 6}, {7, 8, 9}}]]
Out[2]= 2

In[3]:= MatrixRank[{{1, 2, 3}, {4, 5, 6}, {7, 8, 9}}]
Out[3]= 2
```

## 奇异值分解 `SingularValueDecomposition`

计算矩阵的奇异值分解。

## 傅立叶矩阵 `FourierMatrix`

计算傅里叶矩阵 $F$，其中 $F_{r,s}=\frac{1}{n^{(1-a)/2}}\omega^{b(r-1)(s-1)}$，其中 $\omega=e^{2\pi\mathrm{i}/n}$，$a,b$ 为参数。

课本上的形式为 $F_{r,s}=\omega^{(r-1)(s-1)}$，则 $a=b=1$，指定参数 `FourierParameters -> {1, 1}`。

**例 D1** 考虑 $n=4$ 时的情况，此时 $\omega=\cos\frac{\pi}{2}+\mathrm{i}\sin\frac{\pi}{2}=\mathrm{i}$。

```mma
In[1]:= F = FourierMatrix[4, FourierParameters -> {1, 1}]
Out[1]= {{1, 1, 1, 1}, {1, I, -1, -I}, {1, -1, 1, -1}, {1, -I, -1, I}}
```

计算序列 $A=[a_1,a_2,a_3,a_4]$ 的离散傅里叶变换：

```mma
In[2]:= A = {a1, a2, a3, a4};
In[3]:= F . A
Out[3]= {a1 + a2 + a3 + a4, a1 + I a2 - a3 - I a4, 
 a1 - a2 + a3 - a4, a1 - I a2 - a3 + I a4}
```

### 离散傅里叶变换与逆变换 `Fourier` 与 `InverseFourier`

数值计算离散傅里叶变换与逆变换。

# 实用内容

1. 选中函数，按 `F1` 看文档
2. 按 `esc` 输入特殊符号
3. 使用 `MatrixForm`, `TeXForm` 可直接粘贴到 Markdown 或 LaTeX 里面
4. 在一行的开头输入 `==` 可以切换到 Wolfram Alpha 看分步解答

**例题** 求 $\int\sqrt{x^2+a^2}\,\mathrm{d}x$ $(a>0)$，并获取结果的 LaTeX 形式。

输入 `==` 切换到 Wolfram Alpha 界面，输入 `integrate sqrt(x^2+a^2) dx`（或 `Integrate[Sqrt[x^2 + a^2], x]`），点击 `Step-by-step solution` 就可以得到分步解答。

得到
$$\int\sqrt{x^2+a^2}\,\mathrm{d}x=\frac{1}{2}x\sqrt{x^2+a^2}+\frac{1}{2}a^2\ln\left(x+\sqrt{x^2+a^2}\right)+C$$

获取结果的 LaTeX 形式

```mma
In[1]:= TeXForm[Integrate[Sqrt[x^2 + a^2], x]]
Out[1]//TeXForm=
\frac{1}{2} x \sqrt{a^2+x^2}+\frac{1}{2} a^2 \tanh
   ^{-1}\left(\frac{x}{\sqrt{a^2+x^2}}\right)
```

或选中要复制的表达式，右键选择 `复制为` - `LaTeX`，粘贴至文档中
$$\frac{1}{2} x \sqrt{a^2+x^2}+\frac{1}{2} a^2 \tanh^{-1}\left(\frac{x}{\sqrt{a^2+x^2}}\right)$$

再加上不定积分的 $+C$，$\tanh^{-1}\left(\frac{x}{\sqrt{a^2+x^2}}\right)=\ln\left(x+\sqrt{x^2+a^2}\right)+C$，与前面得到的结果相同。

> 注：Step-by-step solution 是自动生成的，方法可能不够简单，但胜在方便。
