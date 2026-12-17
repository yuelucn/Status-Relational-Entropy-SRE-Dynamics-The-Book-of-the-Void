# SRE 视角下行星轨道的形成

作者：岳路  
版本：1.0

【资源与可用性声明】 本框架基于状态‑关系熵（SRE）动力学构建。 全部理论资料归档于 Zenodo 开源数据仓库。**本文档套件包括系统论文、应用开发、科学假说、算子完整代数推导及仿真代码完全开源**。

> 可访问作者的Github仓库：
>
> https://github.com/yuelucn/Status-Relational-Entropy-SRE-Dynamics-The-Book-of-the-Void
>
> 可访问支持AI辅助查阅的腾讯智能文档空间（PC、微信移动端均可访问）：
>
> https://docs.qq.com/space/DUkRjYUtNWFdyV253
>
> 根据状态‐关系熵（SRE）原理，经典物理基础源自信息统计学。



**摘要**：本文用状态—关系熵（SRE）动力学的语言解释行星轨道为什么呈现椭圆。核心观点是：椭圆不是预先放入空间的几何形状，而是中心体与绕行体之间“耗散—补偿谱距离”在 Rank=4 中心场中周期性演化的结果。文章从谱距离的定义出发，先说明 SRE 内部时间的含义，再推导径向变量与角向相位的关系，得到 Binet 方程及其解，再说明该闭合轨迹如何对应椭圆轨道，并给出开普勒第三定律。文末列出对应的 Lean 4 机器验证文件与边界条件。

---

## 0 一句话

在 SRE 中，行星轨道不是“先有一个欧氏空间中的椭圆”，而是两个谱态之间的耗散—补偿距离随演化形成稳定周期振荡；在谱距离于轨道尺度上可被二维欧氏度规近似描述的条件下，这一闭合轨迹表现为椭圆。

---

## 1 问题：椭圆从哪里来

经典力学通常先给定空间中的位置与速度，再证明中心反平方引力下轨道是椭圆。这样的讲法里，椭圆是“运动方程的解”，但空间本身是预先存在的。

SRE 的顺序不同：空间距离本身是耗散—补偿结算的产物。因此需要先回答：

1. 两个节点之间的“距离”由什么决定；
2. 这个距离如何随演化变化；
3. 在什么条件下，它的变化轨迹会闭合成椭圆。

下面按这三步展开。

---

## 2 两个谱怎样形成一根标量谱距离

设两个节点 $i,j$ 的谱测量态分别为 $\sigma_i,\sigma_j$。SRE 定义耗散标量

$$
D_{ij}=\ln\left(1+\frac{\sigma_i\sigma_j}{\varepsilon_{\mathrm{mach}}}\right),
$$

补偿算子

$$
C(D)=\alpha^{-1}\sin^2(\pi\alpha D),
$$

以及宏观谱距离平方

$$
R_{ij}^2
=
\operatorname{Tr}\!\big(\hat{\mathcal D}_{ij}\hat{\mathcal C}_{\mathrm{comp}}\big)
e^{-\gamma\mu_{\mathrm{loss}}}.
$$

在径向标量扇区中，迹内积化为 $D_{ij}C(D_{ij})$，于是

$$
R_{ij}^2
=
D_{ij}\,C(D_{ij})\,e^{-\gamma\mu_{\mathrm{loss}}}.
$$

当 $D_{ij}\ge0$、$\alpha>0$ 时，$R_{ij}$ 是非负实数，可以定义

$$
R_{ij}=\sqrt{R_{ij}^2}.
$$

这一步的意义是：**两点之间不再是“先验坐标差”，而是一个由两节点谱态经耗散—补偿得到的标量距离 $R$。**

进一步，在球对称的中心径向扇区，若耗散与补偿算子在径向模式 $v$ 上分别写成

$$
(\hat{\mathcal D})_{ij}=D\,v_i v_j,\qquad
(\hat{\mathcal C})_{ij}=C\,v_i v_j,
\qquad \sum_i v_i^2=1,
$$

则非对角矩阵的迹内积仍约化为标量：

$$
\operatorname{Tr}\!\big(\hat{\mathcal D}\hat{\mathcal C}\big)=D C.
$$

这部分对应 Lean 文件 `SRE_Kepler_SpectralDistance_1.0.lean` 与 `SRE_Kepler_SphericalReduction_1.0.lean`，并由 `SRE_Kepler_RotationAction_1.0.lean` 给出符号反射与置换对称下交换子为标量的群论陈述。

---

## 3 SRE 对时间的导出：本文的“时间”指什么

在 SRE 里，时间不是一开始就存在的外部坐标，而是从每一次演化步骤中读出来的量。一个网络没有预先的“秒”，只有演化的步数 $n$，以及每一步世界上发生了多少变化。

对第 $n$ 步，定义该步的平均改变量

$$
\Omega(n)=\frac{1}{n^2}\sum_{i,j} a_{ij}(n),
$$

其中 $a_{ij}(n)\in[0,1]$ 是第 $n$ 步关系激活/结算的测度。把所有步的改变量累加，得到**涌现时间**

$$
T_{\mathrm{em}}(n)
=
\sum_{k=1}^{n-1}\Omega(k).
$$

SRE 的饱和律给出 $\Omega(n)\to1$，并且

$$
1-\Omega(n)
=
c(\lambda)\frac{\ln n}{\sqrt n}\bigl(1+o(1)\bigr),
$$

所以

$$
T_{\mathrm{em}}(n)=n-O(\sqrt n\,\ln n).
$$

这意味着：以“世界中发生了多少变化”校钟时，$n$ 渐近地成为均匀时间，但在有限步数下二者并不完全相等。

SRE 里还有另一种钟：记忆视界时钟

$$
\tau_{\mathrm{mem}}(n)\propto\sqrt n.
$$

它与 $T_{\mathrm{em}}$ 不成正比，两者不能同时被重标定成匀速的；所以 SRE 的“时间”不是系统自带的绝对属性，而是选定一种读钟方式后的导出量。本文取以世界变化校的 $T_{\mathrm{em}}$ 作为动力学时间；文中所有带点的导数（如 $\dot R$、$\dot\theta$）都是对这台内部时间求导，而不是对预先给定的外部秒求导。

因此：

- 轨道周期 $T$ 是内部时间中的周期，即完成一圈闭合演化所需的步数/发生的变化量；
- 若要把 $T$ 换算成秒，必须另取外部时间锚 $\tau_0$；
- 但开普勒第三定律中的比值
  $$
  \frac{T_1^2/a_1^3}{T_2^2/a_2^3}
  $$
  与外部时间锚和长度锚无关：分子分母中的 $\tau_0$、$\ell$ 会约掉。因此 SRE 可以不借助“秒”和“米”直接讨论这个比值。

这就是本文之所以能把 $h=R^2\dot\theta$、径向运动学和 Binet 方程建立在 SRE 内部时间上的原因：时间先由演化读出，径向距离 $R$ 与角相位 $\theta$ 再在这台钟上展开。

---

## 4 角向相位 $\theta$ 与径向变量 $u$

下面只考虑中心场中的平面运动。记谱距离为 $R$，角向相位为 $\theta$，时间用演化步参数表示。

### 4.1 角动量守恒

中心力只沿径向，角动量守恒：

$$
h=R^2\dot\theta=\text{常数}.
$$

若 $R\ne0$，可写成

$$
\dot\theta=\frac{h}{R^2}.
$$

### 4.2 令 $u=1/R$

定义

$$
u=\frac1R.
$$

于是

$$
\dot\theta=h u^2.
$$

对 $R$ 关于时间求一次导数：

$$
\frac{dR}{d\theta}
=
\frac{d}{d\theta}(u^{-1})
=
-\frac{u'}{u^2},
\qquad
u'=\frac{du}{d\theta}.
$$

因此

$$
\dot R
=
\frac{dR}{d\theta}\dot\theta
=
\left(-\frac{u'}{u^2}\right)(h u^2)
=
-h u'.
$$

再求一次时间导数：

$$
\ddot R
=
\frac{d}{dt}(-h u')
=
\left(\frac{d}{d\theta}(-h u')\right)\dot\theta
=
(-h u'')(h u^2)
=
-h^2u^2u''.
$$

而角向项为

$$
R\dot\theta^2
=
\frac1u (h u^2)^2
=
h^2u^3.
$$

所以径向加速度

$$
a_R=\ddot R-R\dot\theta^2
=
-h^2u^2u''-h^2u^3
=
-h^2u^2(u''+u).
$$

这就是角向相位 $\theta$ 如何进入 Binet 方程的关键一步：**$u=1/R$ 对 $\theta$ 的二阶导数不是额外假设，而是由 $\dot\theta=h u^2$ 与径向运动学逐项推出来的。**

---

## 5 Rank=4 的中心加速度与 Binet 方程

在 SRE 的 Rank=4 分支中，忽略常数修正项和手性修正项后，中心反平方加速度为

$$
a_{\mathrm{SRE}}(R)
=
-\frac{2\alpha_{\mathrm{scale}}\mathcal W}{R^2}.
$$

令

$$
\mu\equiv 2\alpha_{\mathrm{scale}}\mathcal W,
\qquad
u=\frac1R,
$$

则

$$
a_{\mathrm{SRE}}
=
-\mu u^2.
$$

把它与径向加速度公式

$$
a_R=-h^2u^2(u''+u)
$$

相等：

$$
-h^2u^2(u''+u)=-\mu u^2.
$$

当 $u\ne0$、$h\ne0$ 时约去 $-u^2$，得到 Binet 方程：

$$
\boxed{\;u''+u=\frac{\mu}{h^2}\;}
$$

其中撇号表示对 $\theta$ 求导。这一步在 Lean 文件 `SRE_Kepler_BinetDerivation_1.0.lean` 中形式化为定理 `sre_rank4_binet_equation`。

---

## 6 Binet 方程的解与谱距离的周期振荡

Binet 方程

$$
u''+u=A,\qquad A=\frac{\mu}{h^2}
$$

的一个解为

$$
\boxed{
u(\theta)=A\left(1+e\cos(\theta-\theta_0)\right)
}
$$

其中 $e$ 与 $\theta_0$ 是积分常数。代回可验证

$$
u''(\theta)+u(\theta)=A.
$$

该验证对应 Lean 文件 `SRE_Kepler_Binet_1.0.lean` 中的 `binet_solution` 与 `binet_equation_solution`。

还原 $R=1/u$：

$$
\boxed{
R(\theta)
=
\frac{1/A}{1+e\cos(\theta-\theta_0)}
=
\frac{p}{1+e\cos(\theta-\theta_0)}
}
$$

其中

$$
p=\frac{1}{A}=\frac{h^2}{2\alpha_{\mathrm{scale}}\mathcal W}
=\frac{h^2}{\mu}.
$$

因此，**谱距离 $R$ 随角向相位 $\theta$ 做周期振荡**：

- 当 $e=0$ 时 $R$ 为常数，轨道是圆；
- 当 $0<e<1$ 时，$R$ 在
  $$
  R_{\min}=\frac{p}{1+e},\qquad
  R_{\max}=\frac{p}{1-e}
  $$
  之间周期变化；
- 当 $e\ge1$ 时不再是有界的闭合椭圆。

这正是“椭圆形成”在 SRE 语言中的准确含义：**不是预先有椭圆，而是谱距离 $R(\theta)$ 在 $0<e<1$ 时形成有界的周期振荡，并在 $(R,\theta)$ 平面中闭合成圆锥曲线。**

---

## 7 为什么这条闭合曲线是椭圆

在二维极坐标中，方程

$$
R=\frac{p}{1+e\cos(\theta-\theta_0)}
\qquad(0<e<1)
$$

就是焦点在原点的椭圆方程。其几何参数为：

- 半焦弦 $p=a(1-e^2)$；
- 半长轴
  $$
  a=\frac{p}{1-e^2};
  $$
- 半短轴
  $$
  b=a\sqrt{1-e^2};
  $$
- 两个极值半径
  $$
  R_{\min}=a(1-e),\qquad
  R_{\max}=a(1+e).
  $$

Lean 文件 `SRE_Kepler_Third_Law_1.0.lean` 中已验证了 $p=a(1-e^2)$、$b^2=a^2(1-e^2)$ 等代数关系，以及从 $h^2=\mu a(1-e^2)$ 到 $T^2=4\pi^2a^3/\mu$ 的消去过程；`SRE_Kepler_EuclideanEllipse_1.0.lean` 进一步验证了在二维欧氏坐标 $(x,y)=(R\cos\theta,R\sin\theta)$ 中，该极坐标方程满足椭圆方程 $(x+ae)^2/a^2+y^2/b^2=1$。

### 7.1 有效谱度规条件

这里所谓“椭圆”需要一个明确的坐标条件，而不是含糊的“观测投影”。准确地说，要求在中心体附近的轨道尺度上，两点之间的谱距离可近似写成二维欧氏极坐标：

$$
ds^2\simeq dR^2+R^2d\theta^2,
$$

等价地，任意两点的谱距离近似满足欧氏余弦律：

$$
R_{ij}^2
\simeq
R_i^2+R_j^2-2R_iR_j\cos(\theta_i-\theta_j).
$$

并且 $\theta$ 必须是该有效度规中的角坐标。若这个条件成立，则 $R(\theta)=p/(1+e\cos(\theta-\theta_0))$ 在该二维坐标中就是椭圆；若谱度规在轨道尺度上弯曲、各向异性，或者随演化发生不可忽略的漂移，则轨迹会出现进动或形变，不能严格称为椭圆。

三维情形还多一层：需要先由球对称谱度规与角动量守恒说明轨道落在一个二维平面内，然后才能在该平面内使用上述极坐标方程。论文当前把这作为中心场近似条件使用；它是“有效谱度规条件”，不是自动成立的观测结论。

---

## 8 轨道周期与开普勒第三定律

由角动量守恒，面积速度为

$$
\frac{dA}{dt}=\frac12 R^2\dot\theta=\frac h2.
$$

椭圆面积为

$$
\mathcal A=\pi ab
=
\pi a^2\sqrt{1-e^2}.
$$

于是周期

$$
T
=
\frac{\mathcal A}{h/2}
=
\frac{2\pi a^2\sqrt{1-e^2}}{h}.
$$

平方并利用 $h^2=\mu a(1-e^2)$：

$$
T^2
=
\frac{4\pi^2a^4(1-e^2)}{h^2}
=
\frac{4\pi^2a^4(1-e^2)}{\mu a(1-e^2)}
=
\frac{4\pi^2}{\mu}a^3.
$$

即

$$
\boxed{
T^2=\frac{4\pi^2}{2\alpha_{\mathrm{scale}}\mathcal W}a^3
}
$$

对同一中心体，$\alpha_{\mathrm{scale}}\mathcal W$ 固定，因此

$$
\frac{T_1^2/a_1^3}{T_2^2/a_2^3}=1.
$$

这是一个纯无量纲比值，不依赖外部长度锚或时间锚；这正是 SRE 能给出的开普勒第三定律形式。

---

## 9 SRE 的特殊贡献与适用边界

### 9.1 特殊贡献

1. **距离不是预设坐标**：$R$ 由两节点谱态的耗散—补偿迹内积定义；
2. **椭圆不是预设几何**：$R(\theta)$ 的周期振荡由 Rank=4 中心加速度和角动量守恒共同逼出；
3. **比值可预言**：$T^2/a^3$ 的无量纲比值不需要外部标度；
4. **可区分相**：Rank=2 分支给出 $T^2\propto a^2$，Rank=4 分支给出 $T^2\propto a^3$；若有相变，指数应改变。

### 9.2 适用边界

上述推导使用了以下条件：

1. Rank=4 分支，中心反平方项主导；
2. 忽略常数项 $-\gamma c_{\mathrm{eff}}^2/4$ 和手性修正 $\Gamma_{\mathrm{chiral}}$，或把它们作为小扰动；
3. 谱距离在轨道尺度上可约化为单一径向变量 $R$；
4. 中心场近似球对称、准静态；
5. 有效谱度规在轨道尺度上近似为二维欧氏度规 $ds^2\simeq dR^2+R^2d\theta^2$，且三维轨道已由角动量守恒限制在该二维平面内。

如果没有这些条件，结论应降为：谱距离存在径向周期演化；是否严格闭合成椭圆、是否满足 $T^2\propto a^3$，需要重新检查。

特别是，SRE Rank=4 加速度中的常数项在足够大的半径会超过 $1/R^2$ 项，因此开普勒律有适用上限；手性项则会造成对数修正和轨道进动。这些都是后续需要进一步形式化的内容。

---

## 10 Lean 4 验证清单

本文相关的机器验证文件如下。每个文件均可在 Mathlib 环境下用 `lake env lean <file>` 检查：

| 文件 | 验证内容 |
|---|---|
| `SRE_Kepler_SpectralDistance_1.0.lean` | 耗散 $D$、补偿 $C$、谱距离平方 $R^2$、径向坐标 $R$ 的定义与正值性，以及矩阵迹的对角/径向约化 |
| `SRE_Kepler_SphericalReduction_1.0.lean` | 非对角秩一径向矩阵 $A v_i v_j$ 的乘法、迹与迹积约化 |
| `SRE_Kepler_RotationAction_1.0.lean` | 共轭作用、正交变换下的交换子，以及符号反射+置换交换子推出标量矩阵 |
| `SRE_Kepler_BinetDerivation_1.0.lean` | $u=1/R$ 下 $a_R=-h^2u^2(u''+u)$，以及 Rank=4 中心加速度推出 $u''+u=(2\alpha_{\mathrm{scale}}\mathcal W)/h^2$ |
| `SRE_Kepler_Binet_1.0.lean` | 证明 $u=A(1+e\cos(\theta-\theta_0))$ 满足 Binet 方程，以及一般解形式 |
| `SRE_Kepler_Third_Law_1.0.lean` | 标度指数、比例不变性、 Rank=2/4 的 $T^2$ 指数，以及固定中心体时 $T_1^2 r_2^3=T_2^2 r_1^3$ 的交叉乘积关系 |
| `SRE_Kepler_EuclideanEllipse_1.0.lean` | 有效二维欧氏坐标 $(x,y)=(R\cos\theta,R\sin\theta)$ 下，$R=p/(1+e\cos\theta)$ 满足椭圆方程 $(x+ae)^2/a^2+y^2/b^2=1$ |

核心 Lean 定理名：

- `SREKepler.metricDistanceSq_eq_formula`
- `SREKepler.radialCoordinate_sq`
- `SREKepler.trace_radialMatrix_mul`
- `SREKepler.scalar_of_sign_perm_commute`
- `SREKepler.radialAcc_formula`
- `SREKepler.binet_equation_of_central_accel`
- `SREKepler.sre_rank4_binet_equation`
- `SREKepler.binet_solution`
- `SREKepler.binet_equation_solution`
- `SREKepler.binet_general_solution`
- `SREKepler.polar_conic_is_ellipse`

---

## 11 结论

在 SRE 语言里：

> **行星轨道 = 两点谱态的耗散—补偿谱距离 $R$ 在 Rank=4 中心场中形成的稳定周期振荡；在 $0<e<1$ 且有效谱度规于轨道尺度近似为二维欧氏度规时，$R(\theta)$ 在该二维坐标中闭合为椭圆；其周期满足 $T^2\propto a^3$。**

椭圆不是先验几何，而是谱距离动力学在满足有效二维欧氏度规条件后的坐标表现；SRE 给出的不是把经典公式换一种说法，而是把“距离”“时间”“引力加速度”三者都还原为谱演化与耗散—补偿的产物。
