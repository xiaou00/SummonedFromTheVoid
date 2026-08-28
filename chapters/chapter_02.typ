#import "../template.typ": *
#import "@preview/cetz:0.4.1"
#import "@preview/fletcher:0.5.8"

#show: doc => conf(
  easy: true,
  doc,
)

= 交换环的素谱 / 概形

== 赋环空间与局部赋环空间

上一章把空间上的局部信息组织成层. 但代数几何需要的不只是「哪些局部截面能够粘合」, 还需要对截面作加法和乘法. 换句话说, 我们希望每个开集上都有一个函数环, 并且函数的限制与环运算相容. *赋环空间*正是把拓扑空间与这样的函数层放在一起.

=== 结构层与赋环空间

本章约定所有环都是含幺交换环, 环同态保持单位元. 拓扑空间 $X$ 上的一个 *交换环值层* 是函子

$
cal(O)_X:Open(X)^op -> CRing
$

它在忘掉环结构后仍满足集合值层的粘合条件. 因此每个开集 $U subset X$ 都有一个环 $cal(O)_X (U)$, 每个包含关系 $V subset U$ 都有环同态

$
res_(U,V):cal(O)_X (U) -> cal(O)_X (V)
$

并且相容的局部截面可以唯一粘合. 由于加法和乘法可以逐点检查, 粘合所得的截面自动与环运算相容.

#definition(title:[赋环空间])[
  一个 *赋环空间* (ringed space) 是二元组

  $
  (X,cal(O)_X)
  $

  其中 $X$ 是拓扑空间, $cal(O)_X$ 是 $X$ 上的交换环值层. $cal(O)_X$ 称为 $X$ 的 *结构层* (structure sheaf).
]

$cal(O)_X (U)$ 中的元素称为 $U$ 上的函数或截面. 沿用上一章的记号,

$
Gamma(U,cal(O)_X):=cal(O)_X (U)
$

特别地, $Gamma(X,cal(O)_X)$ 称为 $(X,cal(O)_X)$ 的 *整体截面环*. 同一个拓扑空间可以配备许多不同的结构层, 所以赋环空间中的几何不仅来自点和开集, 也来自我们选择把哪些局部函数视为合法函数.

#example(title:[连续函数的赋环空间])[
  对拓扑空间 $X$, 令 $cal(C)^0_X (U)$ 为开集 $U$ 上所有连续实值函数组成的环. 函数逐点相加、相乘, 限制映射是通常的函数限制. 上一章已经说明连续函数满足粘合条件, 因而

  $
  (X,cal(C)^0_X)
  $

  是一个赋环空间.
]

类似地, 光滑流形 $M$ 上的光滑函数层 $cal(C)^infinity_M$、复流形上的全纯函数层 $cal(O)_M$ 都给出赋环空间. 它们可能拥有相同的底层拓扑空间, 却因允许的函数不同而表达不同的几何.

#remark(title:[结构层不一定由普通函数组成])[
  「函数」是一种几何直觉, 不是定义的一部分. 抽象地说, $cal(O)_X (U)$ 的元素只需能够限制、粘合并进行环运算. 在代数几何中, 截面经常只能局部表示为分式; 在含有幂零元的空间上, 还可能存在处处取值为零却不等于零的截面. 因而结构层保存的信息可以比点上的函数值丰富得多.
]

=== 赋环空间的态射

设 $(X,cal(O)_X)$ 与 $(Y,cal(O)_Y)$ 是赋环空间. 一个连续映射 $f:X->Y$ 只能告诉我们点如何移动, 还没有说明 $Y$ 上的函数如何沿 $f$ 拉回到 $X$. 对开集 $V subset Y$, 正像层满足

$
(f_* cal(O)_X) (V)
=
cal(O)_X (f^(-1) (V))
$

因此拉回局部函数所需要的恰是一族环同态

$
f_V^sharp:
cal(O)_Y (V)
->
cal(O)_X (f^(-1) (V))
$

并且这族同态应当与限制映射相容.

#definition(title:[赋环空间的态射])[
  从 $(X,cal(O)_X)$ 到 $(Y,cal(O)_Y)$ 的一个 *赋环空间态射* 是一对

  $
  (f,f^sharp):(X,cal(O)_X) -> (Y,cal(O)_Y)
  $

  其中 $f:X->Y$ 连续, 而

  $
  f^sharp:cal(O)_Y -> f_* cal(O)_X
  $

  是 $Y$ 上的交换环值层态射.
]

注意空间映射与函数映射的方向相反: 点沿 $X->Y$ 前进, 函数则从 $Y$ 拉回到 $X$. 这与普通函数的复合完全一致. 若 $f:X->Y$ 连续, 那么

$
f_V^sharp (g):=g compose f|_(f^(-1) (V))
$

给出赋环空间态射

$
(X,cal(C)^0_X) -> (Y,cal(C)^0_Y)
$

两个赋环空间态射的复合同时复合底层连续映射与函数的拉回. 恒等连续映射配上恒等层态射给出恒等态射, 因而赋环空间确实组成一个范畴.

#remark(title:[也可以使用逆像层描述态射])[
  借助层的逆像与正像之间的伴随, 给出

  $
  f^sharp:cal(O)_Y -> f_*cal(O)_X
  $

  等价于给出 $X$ 上的层态射

  $
  f^(-1) cal(O)_Y -> cal(O)_X
  $

  前一种写法便于直接观察开集上的函数, 后一种写法则让两个结构层处在同一个空间 $X$ 上. 本章主要使用前一种写法.
]

=== 结构层的茎

上一章已经定义了一般层在一点处的茎. 对结构层而言, 环运算与限制映射相容, 所以茎自然也是一个环:

$
cal(O)_(X,x)
:=
varinjlim(x in U) cal(O)_X (U)
$

它的元素是定义在 $x$ 的某个邻域上的截面芽. 若 $s in cal(O)_X (U)$ 且 $x in U$, 则它的芽记为 $s_x in cal(O)_(X,x)$. 加法与乘法可以在足够小的共同邻域上计算:

$
s_x+t_x=(s|_W+t|_W)_x,
quad
s_x t_x=(s|_W t|_W)_x
$

这里 $W$ 是 $s$ 与 $t$ 都有定义的一个 $x$ 的开邻域. 茎 $cal(O)_(X,x)$ 可以理解为「只在 $x$ 的无限小附近观察到的函数环」; 它忘掉截面的具体定义域, 只保留其局部行为.

赋环空间态射 $(f,f^sharp):(X,cal(O)_X)->(Y,cal(O)_Y)$ 在每个点 $x in X$ 处诱导环同态

$
f_x^sharp:
cal(O)_(Y,f(x))
->
cal(O)_(X,x)
$

具体地, 若 $s_(f(x))$ 由某个 $s in cal(O)_Y (V)$ 表示, 那么

$
f_x^sharp (s_(f(x)))
=
(f_V^sharp (s))_x
$

这个公式再次展示了反变性: 点 $x$ 映到 $f(x)$, 但 $f(x)$ 附近的函数芽被拉回到 $x$ 附近.

#proposition(title:[芽可逆等价于在某个邻域上可逆])[
  设 $s in cal(O)_X (U)$ 且 $x in U$. 芽 $s_x$ 在 $cal(O)_(X,x)$ 中可逆, 当且仅当存在开邻域 $x in V subset U$, 使得 $s|_V$ 在 $cal(O)_X (V)$ 中可逆.
]

#proof[
  若 $s|_V$ 有逆元, 取芽便得到 $s_x$ 的逆元. 反过来, 设某个芽 $t_x$ 是 $s_x$ 的逆元. 选择同时定义 $s$ 与 $t$ 的足够小邻域 $W$. 等式 $s_x t_x=1$ 按芽的定义意味着还可以缩小到 $x in V subset W$, 使得 $(s|_V)(t|_V)=1$. 因而 $s|_V$ 可逆.
]

因此一个截面的 *可逆点集*

$
D(s):={x in U | s_x in cal(O)_(X,x)^times}
$

总是开集. 这条简单的局部性质将在谱空间上变成基本开集 $D(f)$ 的来源.

=== 局部环

赋环空间只要求每个点附近有一个函数环, 但尚未保证这个环能够分辨「在该点消失」与「在该点不消失」. 为此需要局部环.

#definition(title:[局部环])[
  一个非零交换环 $A$ 称为 *局部环* (local ring), 如果它恰有一个极大理想. 这个唯一的极大理想通常记作 $frak(m)_A$, 商环

  $
  kappa(A):=A slash frak(m)_A
  $

  称为 $A$ 的 *剩余域* (residue field).
]

#proposition(title:[局部环的单位判别])[
  对非零交换环 $A$, 下列条件等价:

  - $A$ 是局部环.

  - $A$ 中所有非单位组成一个理想.

  - 对任意 $a in A$, $a$ 与 $1-a$ 中至少有一个是单位.

  当这些条件成立时, 非单位的集合正是唯一的极大理想 $frak(m)_A$.
]

#proofsketch[
  一个元素不是单位, 当且仅当它生成的主理想包含在某个极大理想中. 若极大理想唯一, 所有非单位便恰好落在这个极大理想中. 特别地, $a$ 与 $1-a$ 不可能同时是非单位, 否则它们的和 $1$ 也会属于极大理想. 反过来, 利用第三个条件可以验证非单位对加法以及与任意元素相乘封闭, 因而它们组成包含所有真理想的唯一极大理想.
]

局部环中元素只有两种互补的局部状态:

$
a in.not frak(m)_A
<=>
a in A^times
$

所以可以把 $frak(m)_A$ 中的元素理解为「在所观察的点消失的函数芽」, 而它之外的元素都能在该点附近取倒数.

#definition(title:[局部环同态])[
  设 $(A,frak(m)_A)$ 与 $(B,frak(m)_B)$ 是局部环. 环同态 $phi:A->B$ 称为 *局部环同态*, 如果

  $
  phi^(-1) (frak(m)_B)=frak(m)_A
  $
]

任意环同态都会把单位映成单位. 局部性进一步要求它能够反映单位:

$
phi(a) in B^times
<=>
a in A^times
$

也就是说, 局部环同态不会把一个在源点消失的函数芽误判为目标中的可逆函数芽.

=== 局部赋环空间

#definition(title:[局部赋环空间])[
  一个赋环空间 $(X,cal(O)_X)$ 称为 *局部赋环空间* (locally ringed space), 如果每个点 $x in X$ 的茎 $cal(O)_(X,x)$ 都是局部环.

  两个局部赋环空间之间的态射 $(f,f^sharp):(X,cal(O)_X)->(Y,cal(O)_Y)$ 是一个赋环空间态射, 并且对每个 $x in X$, 诱导的茎同态

  $
  f_x^sharp:
  cal(O)_(Y,f(x))
  ->
  cal(O)_(X,x)
  $

  都是局部环同态.
]

若记 $frak(m)_(X,x)$ 与 $frak(m)_(Y,f(x))$ 为两个茎的唯一极大理想, 态射的局部性条件就是

$
(f_x^sharp)^(-1) (frak(m)_(X,x))
=
frak(m)_(Y,f(x))
$

它保证「函数在一点消失」这一概念与空间映射相容. 相应的剩余域

$
kappa(x):=
cal(O)_(X,x) slash frak(m)_(X,x)
$

可以看成在点 $x$ 处对函数取值的目标. 对截面 $s in cal(O)_X (U)$, 它在 $x$ 处的值是芽 $s_x$ 在剩余域中的像, 而 $s_x in frak(m)_(X,x)$ 正是这个值为零.

#example(title:[连续函数给出的局部赋环空间])[
  对 $(X,cal(C)^0_X)$ 与点 $x in X$, 令

  $
  frak(m)_x
  :=
  {f_x in cal(C)^0_(X,x) | f(x)=0}
  $

  若 $f(x)!=0$, 连续性保证 $f$ 在 $x$ 的某个邻域内处处非零, 因而 $1/f$ 在该邻域连续. 所以 $f_x$ 可逆. 这说明 $frak(m)_x$ 恰是全部非单位芽组成的唯一极大理想, 从而 $(X,cal(C)^0_X)$ 是局部赋环空间, 且其剩余域自然同构于 $RR$.
]

同样的论证适用于光滑实函数与全纯复函数: 一个函数芽只要在所考察的点不为零, 缩小邻域后就可以取倒数. 因而光滑流形和复流形都自然给出局部赋环空间.

#example(title:[单点空间])[
  在单点空间 $X={x}$ 上给定结构层, 本质上就是给定一个环 $A=cal(O)_X (X)$. 此赋环空间是局部赋环空间, 当且仅当 $A$ 是局部环. 这个极小的例子表明, 「局部赋环」并不是对拓扑本身的条件, 而是对每一点处函数芽的代数条件.
]

#proposition(title:[局部赋环性可以在开覆盖上检查])[
  设 ${U_i}_(i in I)$ 是 $X$ 的开覆盖. 赋环空间 $(X,cal(O)_X)$ 是局部赋环空间, 当且仅当每个限制

  $
  (U_i,cal(O)_X|_(U_i))
  $

  都是局部赋环空间.
]

#proof[
  若 $x in U_i$, 限制层在 $x$ 处的茎与原结构层的茎典范同构:

  $
  (cal(O)_X|_(U_i))_x tilde.eq cal(O)_(X,x)
  $

  因而每个茎是否为局部环完全可以在包含该点的任意开邻域中检查.
]

#remark(title:[为什么态射还要额外要求局部性])[
  仅有赋环空间态射时, 茎同态可能把源局部环的非单位映成目标局部环的单位, 从而破坏「在一点消失」的几何解释. 局部环同态条件排除了这种现象. 因此在代数几何中, 真正合适的空间范畴不是全部赋环空间, 而是局部赋环空间及其局部态射.
]

=== 通向仿射概形

局部赋环空间恰好容纳了环的几何. 对交换环 $A$, 后文将在素谱 $Spec A$ 上构造结构层 $cal(O)_(Spec A)$, 并证明每个素理想 $frak(p) in Spec A$ 处都有

$
cal(O)_(Spec A,frak(p)) tilde.eq A_frak(p),
quad
frak(m)_(A_frak(p))=frak(p) A_frak(p)
$

因此 $(Spec A,cal(O)_(Spec A))$ 自然成为局部赋环空间, 这就是 *仿射概形*. 环同态 $A->B$ 则反向诱导局部赋环空间态射

$
A -> B
quad ~> quad
Spec B -> Spec A
$

至此可以看清三层结构各自承担的角色: 拓扑空间记录点与开集, 结构层记录每个开集上的函数环, 局部环条件则把每一点附近的函数分成「消失」与「可逆」两类. 仿射概形正是把这三者从一个交换环中同时提取出来.

== 函子 $Spec$: 从环到局部赋环空间

现在从一个交换环 $A$ 出发, 逐层构造它的几何对象. 整个过程可以先概括为

$
A
->
abs(Spec A)
->
(Spec A,"Zariski 拓扑")
->
(Spec A,cal(O)_(Spec A))
$

第一个箭头制造点, 第二个箭头规定哪些点彼此接近, 第三个箭头再把局部函数放回空间. 只有走完最后一步, 才得到一个局部赋环空间; 单独的点集或拓扑都不足以恢复原来的环.

=== 第一步: 素理想作为点

#definition(title:[素理想与素谱的点集])[
  环 $A$ 的一个真理想 $frak(p) subset A$ 称为 *素理想*, 如果对任意 $a,b in A$ 都有

  $
  a b in frak(p)
  =>
  a in frak(p) " 或 " b in frak(p)
  $

  $A$ 的 *素谱* (prime spectrum) 的底层集合定义为

  $
  abs(Spec A)
  :=
  {frak(p) subset A | frak(p) " 是素理想"}
  $
]

素理想条件等价于商环 $A slash frak(p)$ 是整环. 它也可以改写为

$
a,b in.not frak(p)
=>
a b in.not frak(p)
$

也就是说, 在点 $frak(p)$ 处不消失的元素对乘法封闭. 这正是稍后基本开集满足 $D(a) inter D(b)=D(a b)$ 的原因, 也是素理想而非任意理想适合作为点的第一个信号.

#example(title:[域、整数环与一元多项式环])[
  若 $k$ 是域, 它唯一的素理想是 $(0)$, 因而 $Spec k$ 只有一个点. 零环没有真理想, 所以它的素谱是空集.

  $Spec ZZ$ 的点是 $(0)$ 以及所有素数 $p$ 生成的理想 $(p)$. 若 $k$ 是代数闭域, 则

  $
  Spec k[t]={(0)} union {(t-a) | a in k}
  $

  其中 $(t-a)$ 对应经典仿射直线上的点 $a$, 而 $(0)$ 是同时位于所有非空开集中的一般点.
]

=== 第二步: Zariski 拓扑

环本身已经告诉我们哪些点应当组成闭集. 对理想 $I subset.eq A$, 定义

$
V(I)
:=
{frak(p) in Spec A | I subset.eq frak(p)}
$

可以把 $V(I)$ 理解为理想 $I$ 中所有元素的公共零点集: 点 $frak(p)$ 属于 $V(I)$, 正是说 $I$ 中每个元素都在该点消失.

#proposition(title:[Zariski 闭集公理])[
  对 $A$ 的任意理想族 ${I_lambda}_(lambda in Lambda)$ 以及两个理想 $I,J$, 有

  1. 空理想与单位理想满足

     $
     V((0))=Spec A,
     quad
     V(A)=emptyset
     $

  2. 任意交满足

     $
     inter_(lambda in Lambda) V(I_lambda)
     =
     V(sum_(lambda in Lambda) I_lambda)
     $

  3. 有限并满足

     $
     V(I) union V(J)
     =
     V(I J)
     =
     V(I inter J)
     $

  因此所有形如 $V(I)$ 的子集恰好构成 $Spec A$ 上某个拓扑的闭集.
]

#proof[
  前两个等式来自素理想是真理想. 一个素理想包含所有 $I_lambda$, 当且仅当它包含这些理想的和, 所以任意交公式成立. 最后, 若素理想 $frak(p)$ 包含 $I J$ 却既不包含 $I$ 也不包含 $J$, 可取 $a in I without frak(p)$ 与 $b in J without frak(p)$, 这会给出 $a b in I J subset.eq frak(p)$, 与素性矛盾. 其余包含关系直接成立.
]

#definition(title:[Zariski 拓扑])[
  以所有 $V(I)$ 为闭集得到的拓扑称为 $Spec A$ 上的 *Zariski 拓扑*. 此后若无特别说明, $Spec A$ 总是带有这个拓扑.
]

Zariski 拓扑很粗. 理想的根定义为

$
sqrt(I)
:=
{a in A | "存在 " n>=1 " 使得 " a^n in I}
$

而每个素理想都是根理想, 所以

$
V(I)=V(sqrt(I))
$

特别地, $A$ 与既约化环 $A_("red"):=A slash sqrt((0))$ 的素谱拥有典范同胚的底层拓扑空间. 因而幂零元无法由 Zariski 拓扑单独看见; 稍后的结构层会把它们重新保存下来.

#proposition(title:[点的闭包与特化])[
  对任意 $frak(p) in Spec A$, 单点的闭包为

  $
  overline({frak(p)})=V(frak(p))
  $

  因而 $frak(q)$ 位于 $frak(p)$ 的闭包中, 当且仅当 $frak(p) subset.eq frak(q)$. 特别地, $frak(p)$ 是闭点, 当且仅当它是极大理想.
]

#proof[
  包含 $frak(p)$ 的闭集 $V(I)$ 恰好满足 $I subset.eq frak(p)$. 在所有这样的闭集中, $V(frak(p))$ 最小. 第二个结论直接来自 $V(frak(p))$ 的定义; 最后, $V(frak(p))={frak(p)}$ 等价于不存在严格包含 $frak(p)$ 的素理想, 也就等价于 $frak(p)$ 极大.
]

关系 $frak(p) subset.eq frak(q)$ 可以读作: $frak(q)$ 是 $frak(p)$ 的一个 *特化*, 而 $frak(p)$ 是 $frak(q)$ 的一个 *一般化*. 例如 $Spec k[t]$ 中的 $(0)$ 可以特化到任意闭点 $(t-a)$, 所以一般点 $(0)$ 的闭包是整条仿射直线.

=== 基本开集与局部化

对元素 $f in A$, 定义 *基本开集* 或 *主开集*

$
D_A (f)
:=
Spec A without V((f))
=
{frak(p) in Spec A | f in.not frak(p)}
$

不需要区分底环时简写为 $D(f)$. 这些开集满足

$
D(0)=emptyset,
quad
D(1)=Spec A,
quad
D(f) inter D(g)=D(f g)
$

并且对任意理想 $I$,

$
Spec A without V(I)
=
union_(f in I) D(f)
$

所以所有 $D(f)$ 构成 Zariski 拓扑的一组基, 而且对有限交封闭. 与一般开集相比, 基本开集的优势是它们可以完全用环的局部化描述.

令

$
S_f:={1,f,f^2,dots},
quad
A_f:=S_f^(-1) A
$

也就是说, $A_f$ 是强制让 $f$ 可逆后得到的环. 若 $frak(p) in D(f)$, 则 $S_f inter frak(p)=emptyset$, 因而 $frak(p)$ 延拓为 $A_f$ 中的素理想 $frak(p) A_f$. 反过来, $A_f$ 的素理想收缩到 $A$ 后一定不包含 $f$.

#proposition(title:[局部化对应基本开集])[
  局部化同态 $A->A_f$ 诱导双射

  $
  Spec A_f -> D(f),
  quad
  frak(q) |-> frak(q) inter A
  $

  其逆映射为 $frak(p) |-> frak(p) A_f$. 这个双射还是 Zariski 拓扑空间的同胚.
]

#proof[
  素理想在局部化下的延拓与收缩给出前两个断言. 对 $g in A$, $Spec A_f$ 中由 $g/1$ 决定的基本开集恰好对应 $D(f) inter D(g)=D(f g)$, 而这些集合分别构成两侧拓扑的基, 所以该双射是同胚.
]

#proposition(title:[基本开集是拟紧的])[
  每个 $D(f)$ 都是拟紧空间, 即它的任意开覆盖都存在有限子覆盖. 特别地, $Spec A=D(1)$ 拟紧.
]

#proof[
  把每个开集细分为基本开集后, 只需考虑覆盖

  $
  D(f)=union_(lambda in Lambda) D(g_lambda)
  $

  令 $I=(g_lambda | lambda in Lambda)$. 取补集可知 $V(I) subset.eq V((f))$, 因而 $f in sqrt(I)$. 于是某个 $f^N$ 可以写成有限和

  $
  f^N=a_1 g_(lambda_1)+dots+a_r g_(lambda_r)
  $

  若一个素理想属于 $D(f)$, 它不可能同时包含所有 $g_(lambda_i)$, 所以有限多个 $D(g_(lambda_i))$ 已经覆盖 $D(f)$.
]

#remark(title:[包含关系如何诱导限制同态])[
  若 $D(g) subset.eq D(f)$, 则 $V((f)) subset.eq V((g))$, 从而 $g^N in (f)$ 对某个 $N$ 成立. 因为 $g$ 在 $A_g$ 中可逆, 这个关系迫使 $f$ 在 $A_g$ 中也可逆. 由局部化的泛性质便得到唯一环同态

  $
  A_f -> A_g
  $

  它正是结构层在基本开集之间的限制同态.
]

=== 第三步: 构造结构层

对每个点 $frak(p) in Spec A$, 先准备局部环

$
A_frak(p):=(A without frak(p))^(-1) A
$

其中所有不属于 $frak(p)$ 的元素都被变成单位. 结构层的截面将是一族随点变化的局部分式.

#definition(title:[$Spec A$ 上的结构层])[
  对开集 $U subset.eq Spec A$, 定义 $cal(O)_(Spec A) (U)$ 的一个元素 $s$ 为一族元素

  $
  s(frak(p)) in A_frak(p),
  quad
  frak(p) in U
  $

  并要求它在每一点附近都可以由同一个分式表示. 更准确地说, 对每个 $frak(p) in U$, 存在开邻域

  $
  frak(p) in W subset.eq U
  $

  以及 $a,g in A$, 使得 $W subset.eq D(g)$, 并且对每个 $frak(q) in W$ 都有

  $
  s(frak(q))=a/g in A_frak(q)
  $

  加法与乘法逐点定义, 限制映射则把这一族元素限制到更小的开集.
]

这个定义中的「局部可表示」很重要. 任意指定一族 $s(frak(p)) in A_frak(p)$ 通常不会构成截面; 合法截面必须在每个足够小的邻域中由一个统一的分式给出. 两个局部分式相加或相乘后仍是局部分式, 所以上述截面确实组成环.

#proposition(title:[局部分式组成层])[
  赋值

  $
  U |-> cal(O)_(Spec A) (U)
  $

  配上逐点限制映射, 构成 $Spec A$ 上的交换环值层.
]

#proof[
  若两个截面在开覆盖的每一块上相等, 它们便在每一点取相同的芽, 因而相等. 对一族两两相容的局部截面, 可在每个点处使用包含该点的任意一块上的取值来定义整体截面; 相容性保证定义无关于选择. 局部截面的分式表示同时也是粘合后截面在该点附近的分式表示, 所以粘合结果仍满足定义中的局部可表示性.
]

局部分式的定义适用于任意开集, 但在基本开集上可以得到极其简洁的公式.

#theorem(title:[基本开集上的截面环])[
  对每个 $f in A$, 存在典范环同构

  $
  theta_f:A_f tilde.eq cal(O)_(Spec A) (D(f))
  $

  它把 $a/f^n in A_f$ 送到截面

  $
  theta_f (a/f^n) (frak(p))
  :=
  a/f^n in A_frak(p)
  $

  其中 $frak(p) in D(f)$. 在这些同构下, 基本开集之间的限制映射正是前面由局部化泛性质得到的同态 $A_f->A_g$.
]

#proofsketch[
  由于 $f in.not frak(p)$, 分式 $a/f^n$ 在每个 $A_frak(p)$ 中都有意义, 因而 $theta_f$ 定义良好. 若一个元素在所有 $frak(p) in D(f)$ 的局部化中都为零, 它在 $A_f$ 中也为零, 所以 $theta_f$ 单射.

  对满射性, 一个截面可在一族基本开集 $D(f g_i)$ 上写成分式. $D(f)$ 的拟紧性允许只取有限多个这样的开集. 在二重交上的相容性说明这些分式在进一步局部化后相等; 统一提高分母次数并清除分母, 就能把它们粘成 $A_f$ 中的单个元素. 这正是局部化版本的层粘合.
]

取 $f=1$ 立刻得到

$
Gamma(Spec A,cal(O)_(Spec A))
tilde.eq
A
$

所以结构层不仅在局部上描述分式, 还把原环完整地恢复为整体截面环. 这也解释了为什么 $Spec A$ 的拓扑虽然看不见幂零元, 局部赋环空间 $(Spec A,cal(O)_(Spec A))$ 却仍然看得见它们.

=== 茎与局部赋环性

固定 $frak(p) in Spec A$. 所有包含 $frak(p)$ 的基本开集 $D(f)$ 构成该点的一组邻域基, 且 $frak(p) in D(f)$ 等价于 $f in.not frak(p)$. 因而结构层的茎为

$
cal(O)_(Spec A,frak(p))
tilde.eq
varinjlim(f in.not frak(p)) A_f
tilde.eq
A_frak(p)
$

右侧余极限恰好逐个把 $A without frak(p)$ 中的元素变成单位, 因此等于在乘法集 $A without frak(p)$ 处的局部化.

环 $A_frak(p)$ 是局部环. 它的唯一极大理想和剩余域分别为

$
frak(m)_frak(p)=frak(p) A_frak(p),
quad
kappa(frak(p))
:=
A_frak(p) slash frak(p) A_frak(p)
tilde.eq
Frac(A slash frak(p))
$

最后一个同构来自 $A slash frak(p)$ 是整环: 先在 $frak(p)$ 处局部化再模掉极大理想, 等于把所有非零元素都变成可逆元.

#definition(title:[环的仿射概形])[
  交换环 $A$ 的 *仿射概形* 定义为局部赋环空间

  $
  Spec A
  :=
  (abs(Spec A),cal(O)_(Spec A))
  $

  其中底层集合带 Zariski 拓扑, 结构层是上面构造的局部分式层.
]

这里同一个记号 $Spec A$ 同时表示底层拓扑空间和整个局部赋环空间, 具体含义由上下文决定. 这个简写不会丢失信息, 因为结构层已经被构造规范地指定.

=== 环同态诱导的局部赋环空间态射

设 $phi:A->B$ 是环同态. 我们依次构造点映射、拓扑映射与结构层态射.

对 $frak(q) in Spec B$, 理想的原像 $phi^(-1) (frak(q))$ 是 $A$ 的素理想. 因而可以定义

$
Spec phi:Spec B -> Spec A,
quad
frak(q) |-> phi^(-1) (frak(q))
$

这个方向与环同态相反. 若在有歧义时把基本开集记作 $D_A (a)$ 与 $D_B (b)$, 则

$
(Spec phi)^(-1) (D_A (a))
=
D_B (phi(a))
$

所以 $Spec phi$ 连续. 同一个公式还告诉我们如何拉回基本开集上的函数: 局部化的泛性质给出

$
phi_a^sharp:
A_a
->
B_(phi(a)),
quad
c/a^n
|->
phi(c)/phi(a)^n
$

这些同态与基本开集之间的限制映射相容, 因而唯一粘合成结构层态射

$
(Spec phi)^sharp:
cal(O)_(Spec A)
->
(Spec phi)_* cal(O)_(Spec B)
$

于是 $(Spec phi,(Spec phi)^sharp)$ 是一个赋环空间态射. 还需验证它在茎上是局部的. 固定 $frak(q) in Spec B$, 并记 $frak(p)=phi^(-1) (frak(q))$. 茎同态就是

$
phi_frak(q)^sharp:
A_frak(p)
->
B_frak(q),
quad
a/s
|->
phi(a)/phi(s)
$

这里 $s in.not frak(p)$ 保证 $phi(s) in.not frak(q)$. 此外

$
phi_frak(q)^sharp (a/s)
in
frak(q) B_frak(q)
<=>
phi(a) in frak(q)
<=>
a in frak(p)
$

因此极大理想的原像正是 $frak(p) A_frak(p)$, 这个茎同态是局部环同态. 至此, $Spec phi$ 已被完整地构造为局部赋环空间态射.

#remark(title:[两个最基本的反向几何操作])[
  局部化同态 $A->A_f$ 诱导

  $
  Spec A_f -> Spec A
  $

  它把 $Spec A_f$ 识别为开子空间 $D(f)$. 商同态 $A->A slash I$ 则诱导

  $
  Spec(A slash I) -> Spec A
  $

  其底层空间的像是闭集 $V(I)$. 若 $I$ 是幂零理想, 后一个映射在底层拓扑空间上甚至是同胚, 但结构层仍能分辨取商前后的环. 这再次说明概形不能只看点集与拓扑.
]

=== 函子性与仿射对偶

上述构造与恒等态射、复合都相容. 若

$
A ->^phi B ->^psi C
$

是两个环同态, 那么在点、基本开集上的函数以及茎上都有

$
Spec(psi compose phi)
=
Spec phi compose Spec psi,
quad
Spec id_A=id_(Spec A)
$

因此得到了一个反变函子, 或等价地一个通常意义下的函子

$
Spec:CRing^op -> LRS
$

它把交换环送到局部赋环空间, 把环同态送到方向相反的局部赋环空间态射.

这个函子实际上没有丢失任何环同态.

#theorem(title:[仿射概形的态射完全由环同态决定])[
  对任意交换环 $A,B$, 存在自然双射

  $
  Hom_LRS (Spec B,Spec A)
  tilde.eq
  Hom_CRing (A,B)
  $
]

#proofsketch[
  从右到左的映射就是 $phi |-> Spec phi$. 反过来, 设

  $
  (f,f^sharp):Spec B -> Spec A
  $

  是局部赋环空间态射. 在整体截面上取拉回, 并使用 $Gamma(Spec A,cal(O)) tilde.eq A$ 与 $Gamma(Spec B,cal(O)) tilde.eq B$, 得到环同态

  $
  phi:=Gamma(f^sharp):A -> B
  $

  对任意 $frak(q) in Spec B$ 与 $a in A$, 茎同态的局部性给出

  $
  a in f(frak(q))
  <=>
  a/1 in frak(m)_(A,f(frak(q)))
  <=>
  phi(a)/1 in frak(m)_(B,frak(q))
  <=>
  phi(a) in frak(q)
  $

  所以 $f(frak(q))=phi^(-1) (frak(q))$, 底层映射必为 $Spec phi$. 在基本开集上, 层态射又由 $A_a->B_(phi(a))$ 的局部化泛性质唯一确定, 因而 $f^sharp=(Spec phi)^sharp$. 两个方向的构造互为逆.
]

#definition(title:[仿射概形])[
  一个局部赋环空间 $X$ 称为 *仿射概形*, 如果它同构于某个 $Spec A$. 所有仿射概形构成 $LRS$ 的一个全子范畴, 记作 $Aff$.
]

上面的态射定理说明 $Spec$ 给出反等价

$
CRing^op tilde.eq Aff
$

=== 一个完整算例: $Spec ZZ$

整数环的素理想是 $(0)$ 与所有 $(p)$, 其中 $p$ 遍历素数. 记

$
eta:=(0),
quad
x_p:=(p)
$

则点集可以写成

$
abs(Spec ZZ)
=
{eta} union {x_p | p " 是素数"}
$

$eta$ 是一般点, 每个 $x_p$ 都是闭点. 因为 $ZZ$ 的每个理想都由某个整数 $n$ 生成, 当 $n!=0$ 时有

$
V((n))
=
{x_p | p " 整除 " n}
$

所以 $Spec ZZ$ 的真闭集都是有限个闭点的集合. 相应地, 每个非空开集都包含一般点 $eta$, 并包含除有限个以外的所有闭点. 对非零整数 $n$, 基本开集为

$
D(n)
=
{eta} union {x_p | p " 不整除 " n}
$

其截面环由局部化公式直接给出:

$
cal(O)_(Spec ZZ) (D(n))
tilde.eq
ZZ[1\/n]
$

这里的截面是允许以 $n$ 的幂作分母的有理数. 在一般点与闭点处取茎, 分别得到

$
cal(O)_(Spec ZZ,eta) tilde.eq QQ,
quad
cal(O)_(Spec ZZ,x_p) tilde.eq ZZ_((p))
$

一般点附近的局部函数允许任意非零整数作分母, 所以得到有理数域 $QQ$. 在闭点 $x_p$ 附近, 只能保证不被 $p$ 整除的整数可逆, 因而得到局部环 $ZZ_((p))$. 它的极大理想与剩余域是

$
frak(m)_(x_p)=p ZZ_((p)),
quad
kappa(x_p) tilde.eq bb(F)_p
$

这个例子把算术直接翻译成几何: 每个素数成为一个闭点, $p$-局部化成为该点附近的函数环, 模 $p$ 则成为在该点取值的剩余域.

所以仿射概形与交换环包含完全相同的信息, 只是箭头方向相反. 点集负责把素理想几何化, Zariski 拓扑负责把理想的消失关系几何化, 结构层负责把局部化和幂零信息几何化; $Spec$ 函子则把这三层构造统一成一个可与态射相容的整体.
