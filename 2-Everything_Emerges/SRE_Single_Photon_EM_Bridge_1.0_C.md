# SRE 框架下单光子、电磁波与正负电子对的桥接模型

## ——扩展公理 B1–B3 下的严格化与选择定则

**A Bridge Model for Single Photons, Electromagnetic Waves and Electron–Positron Pairs in the SRE Framework: Rigorous Closure under Extended Axioms B1–B3**

**版本**：1.0  
**日期**：2026-12-28

---

## 摘要

**背景与问题.** 在 SRE 既有文献中，“光”分别出现在残余性公理、加权 Möbius 阶梯上的对合奇扇区、$\mathbb{Z}_2/\mathbb{Z}_3$ 同调档位、闭→开账本过渡，以及离散 Maxwell 引擎等多个层次。要把这些层次与单光子、经典电磁波和正负电子对严格对应起来，存在三个未闭合环节：（i）$P=-1$ 奇扇区与 Maxwell 横向/偏振子空间的投影对应；（ii）经典 Maxwell 场到玻色 Fock 空间的量子化字典及辐射源定位；（iii）同一套色散关系、能量标度与对产生阈值 $2m_ec^2$ 的对齐。

**方法.** 本文先给出纯代数预备：在带定向的 Möbius 阶梯 $M_n$（$n=2m$）上，精确计算 $P=S^{n/2}$ 在顶点、边、割空间与环空间上的谱分解，得到 $V_-\cong Z_-$ 与 $E_-=C_-\oplus Z_-$（各维 $m$）。随后显式引入三条桥接公理：**B1**（横向载体与三维矢量纤维的横向二维偏振、波算符 $\Delta_\gamma$）、**B2**（横向模的玻色 Fock 量子化与模依赖电流源）、**B3**（连续侧质量壳、外部能标及保持拓扑选择定则的配对顶点）。所有结论均在“原 SRE 公理 + B1–B3”下给出严格证明，并明确区分原公理可推导部分与新增公理部分。

**结果.** （1）单光子可严格定义为横向环扇区 $Z_-$ 上的奇动量单量子 $|1_{k\sigma}\rangle=a_{k\sigma}^\dagger|0\rangle$，天然落在 $P=-1$ 扇区，具有两个横向偏振、整数光子数与确定能量 $\hbar\omega_k$、动量 $\hbar q_k$；规范纵向部分 $C_-$ 被严格商掉；经典场在长波极限满足无源 Maxwell 方程。（2）相干态期望重现经典单色横向电磁波，相对涨落 $O(|\alpha|^{-1})$；辐射源必须是模依赖的边缘电流投影 $J_\alpha$，而原有标量通道 $w$ 被证明只给奇扇区整体相位、不能产生单光子或相干波。（3）在 B1–B3 下，色散 $\omega_k=2\Omega|\sin(\pi k/n)|$、群速 $v_g=c\cos(\pi k/n)$、连续极限 $\omega=c|q|$，并与 RLC/Fiedler 公式严格同型；配对顶点满足电荷 $Q=0$、$\beta_1$ 偶（$5+5=10$）、$\sigma$ 相反与质量相等的拓扑选择定则；真空中单光子产生正负电子对被不变质量论证禁戒，必须引入旁观者或第二光子。

**边界与结论.** 三条桥接公理不能由现有 SRE 公理推出：$w$ 标量源 no-go、$M_n$ 奇顶点 Laplacian 的 $2w$ 质量隙、以及绝对能标的尺度不可导出性均由严格命题给出。阈值 $1.022\ \mathrm{MeV}$、耦合常数与反应率需要外部标定（G12 连续侧外付）。本文因此给出的是一个**可严格推导、内部一致、边界明确**的扩展模型，而非把新增结构伪装成既有 SRE 结论。

**关键词**：状态—关系熵（SRE）；单光子；电磁波；Möbius 阶梯；对合 $P$；横向偏振；玻色量子化；相干态；正负电子对；扩展公理

---

## 1 引言

### 1.1 问题背景

SRE 动力学将光刻画的起点放在残余性公理上：光是联合执行链因果交集处的互不湮灭拓扑残余 $\Psi_{\text{light}}=\ker(\partial_{\text{mutual}})$。在后续工作中，围绕光与电磁波形成了若干彼此关联但尚未完全打通的表达层：

1. **载体/谱层**：加权 Möbius 阶梯 $M_n$ 上的对合 $P=S^{n/2}$，其奇本征空间被称为光子扇区；
2. **档位/同调层**：光走 $\mathbb Z_2$ 档、质量走 $\mathbb Z_3$ 档，$\delta_A=w^*-1$ 为 $\mathbb Z_2$ holonomy 通道的连续耦合强度；
3. **过渡/账本层**：一次发光＝一次闭→开过渡，$\Delta E=\Delta\beta_1=-1$，谱不变量不动，源只注入一个标量 $w$；
4. **离散 Maxwell 层**：将残余场投影到割/环链空间，定义 $\mathbf E$、$\mathbf B$ 并研究离散 Maxwell 更新与连续极限；
5. **连续/工程层**：连续极限下的光速、RLC 谐振、$\hbar\omega$ 与 SI 观测映射锚。

把上述层次与单光子、经典电磁波以及 $\gamma\to e^-+e^+$ 对应起来，存在三个明确缺口：

- **桥 1（载体—横向投影）**：$P=-1$ 的奇扇区是否就是 Maxwell 的横向辐射子空间？双偏振从哪里来？纵向规范部分如何剔除？
- **桥 2（量子化与源）**：经典连续场如何提升为玻色 Fock 空间？单光子、相干态与经典电磁波如何对应？原有“源只注入标量 $w$”能否充当辐射源？
- **桥 3（色散与阈值）**：同一载体的频率 $\omega_k$、群速与 RLC/连续极限如何对齐？对产生阈值 $2m_ec^2=1.022\ \mathrm{MeV}$ 能否由离散拓扑数据导出？

### 1.2 既有工作中的三个缺口

已有文献已确立以下事实，本文直接沿用：

- 加权 Möbius 阶梯上的对合 $P=S^{n/2}$ 与权拉普拉斯可交换，谱在奇、偶扇区上的形式为 $\mu_k=2c(1-\cos\frac{2\pi k}{n})+2w\,\mathbf 1_{k\text{ 奇}}$；
- 光/质量分别对应 $\mathbb Z_2/\mathbb Z_3$ 档，$\mathbb Z_2$ 不能承载三代（容量判据）；
- 光载体 $P$ 的谱恒为 $\{\pm1\}$、谱均值恒为 $0$，质量载体有加性标度 $c_0$（SRE 外）；
- 电荷泛函 $Q(K)=\sigma(K)\deg(K)e$，其中 $\deg=\beta_1\bmod2$，$\sigma\in H^1(G;\mathbb Z_2)$，$Q_3$ 电子骨架 $(8,12,5)$ 的 $\beta_1=5$，正电子由电荷共轭 $\mathcal C:\sigma\mapsto-\sigma$ 给出且不改骨架；
- 光篇 §10.1 明确把“残余性公理的 $\mathbb Z_2$ 离散档”与“离散 Maxwell 引擎的 $U(1)$ 连续规范”登记为**同名不同义、禁止互证**。

因此，若不补充显式桥接结构，上述三个缺口不能自动闭合。本文的任务是把缺失的三部分**显式公理化并证明其内部自洽**：原 SRE 公理能推出的，写成引理/命题；推不出的，作为新增桥接公理 B1–B3 明确列出，再在其上给出可检验的定理。

### 1.3 本文贡献与结构

1. **代数预备（第 2 节）**：在带定向的 $M_n$ 上证明 $V_-\cong Z_-$、$E_-=C_-\oplus Z_-$（各维 $m$），并证明标量通道 $w$ 的扰动在奇扇区恒等于标量、时间依赖的 $w(t)$ 只产生整体相位（引理 2.4）。
2. **B1 与横向 Maxwell 对应（第 3 节）**：定义规范商 $E_-/C_-\cong Z_-$、三维矢量纤维的横向二维偏振及横向波算符 $\Delta_\gamma$；证明 $\omega_k=2\Omega|\sin(\pi k/n)|$、两个横向偏振、离散波方程及连续 Maxwell 极限。
3. **B2 与单光子/经典波字典（第 4 节）**：在玻色 Fock 空间上定义单光子 $|1_{k\sigma}\rangle$ 与相干态 $|\boldsymbol\alpha\rangle$；证明单光子的能量/动量/占据数，相干态重现经典波，受迫方程为 $i\hbar\dot\alpha=\hbar\omega\alpha-J$；并给出模依赖电流源与标量 $w$ 的严格 no-go。
4. **B3 与色散/阈值/配对（第 5 节）**：证明色散与群速、与 RLC/Fiedler 公式的同型；在 B3 的质量壳与配对顶点下证明拓扑选择定则、真空单光子对产生禁戒、双光子阈值条件，以及绝对阈值尺度的不可导出性。
5. **讨论与检验（第 6–7 节）**：说明与既有 SRE 文稿的对应、哪些结论属原公理、哪些属新增公理，以及模型可检验的定性含义。

### 1.4 记号约定

全文采用 $n=2m$；$S$ 为顶点循环移位，$P=S^m$。$\mathbb R^E$ 为带定向边空间，$B:\mathbb R^E\to\mathbb R^V$ 为边界/关联矩阵；割空间 $C=\operatorname{im}B^T$，环空间 $Z=\ker B$。下标 $\pm$ 表示 $P=\pm1$ 本征子空间。$\hbar,\Omega,a,c_0$ 等连续/外部量的定位见公理 B3。

---

## 2 预备：带定向 Möbius 阶梯与基本引理

### 2.1 图与拉普拉斯

设 $n=2m$。$M_n$ 的顶点集 $V=\{0,\dots,n-1\}$，边为带定向的：

- 环边 $R_i=(i\to i+1\bmod n)$，$i=0,\dots,n-1$（$n$ 条）；
- 横档边 $T_j=(j\to j+m)$，$j=0,\dots,m-1$（$m$ 条）。

共 $E=3m$ 条边。定义 $S:i\mapsto i+1\bmod n$，$P:=S^m$，$P^2=I$。顶点拉普拉斯
$$
L(c,w)=cL_{\mathrm{ring}}+wL_{\mathrm{rung}} .
$$

**引理 2.1（顶点谱与 $P$ 本征值）** 复向量 $u_k(i)=e^{2\pi i k i/n}$（$k=0,\dots,n-1$）满足
$$
P u_k=(-1)^k u_k,\qquad
L(c,w)u_k=\left[2c\left(1-\cos\frac{2\pi k}{n}\right)+2w\,\mathbf 1_{k\ \text{奇}}\right]u_k .
$$
故顶点空间分解为 $V=V_+\oplus V_-$，二者实维数均为 $m$；$V_+$ 对应 $k$ 偶（含常值零模 $k=0$），$V_-$ 对应 $k$ 奇（无零模）。

*证明.* 环边拉普拉斯对 $u_k$ 的特征值为 $2c-c(e^{2\pi ik/n}+e^{-2\pi ik/n})=2c(1-\cos\frac{2\pi k}{n})$。横档边把 $i$ 连到 $i+m$，有 $u_k(i+m)=e^{\pi ik}u_k(i)=(-1)^k u_k(i)$，故 $L_{\mathrm{rung}}u_k=w(1-(-1)^k)u_k$，即 $k$ 奇时为 $2w$、$k$ 偶时为 $0$。$\square$

**引理 2.2（边、割、环空间的 $P$ 分解）** 在带定向边空间上 $P R_i=R_{i+m}$、$P T_j=-T_j$，因此
$$
\dim E_+=m,\quad \dim E_-=2m;\qquad
\dim C_+=m-1,\quad \dim C_-=m;\qquad
\dim Z_+=1,\quad \dim Z_-=m,
$$
并且
$$
\mathbb R^E=C\oplus Z,\qquad E_-=C_-\oplus Z_- .
$$

*证明.* 环边在 $P$ 下分成 $m$ 对 $\{R_i,R_{i+m}\}$，每对给出一个 $+$ 与一个 $-$；横档边 $T_j$ 被 $P$ 映到自身且反向，故全属 $E_-$。所以 $\dim E_+=m,\ \dim E_-=2m$。割空间 $C\cong V/\mathbb R\mathbf 1$，因 $P\mathbf 1=\mathbf 1$，故 $\dim C_+=\dim(V_+/\mathbf 1)=m-1$、$\dim C_-=\dim V_-=m$。环空间 $Z=C^\perp$ 同样 $P$-不变，于是 $\dim Z_+=\dim E_+-\dim C_+=1$、$\dim Z_-=\dim E_--\dim C_-=m$。$\square$

**引理 2.3（$V_-\cong Z_-$）** 在复化后，$S$ 在 $V_-$ 与 $Z_-$ 上的本征值均为 $\{e^{2\pi ik/n}:k\ \text{奇}\}$，每个恰一次。因此存在实线性同构
$$
J:V_-\xrightarrow{\ \sim\ }Z_-,\qquad JS=SJ,\quad JP=PJ,
$$
且 $J$ 在每个共轭动量对 $\{k,n-k\}$ 上仅差一个复相位（相位/偏振约定）。

*证明.* $V_-$ 中 $u_k$（$k$ 奇）给出 $S$ 特征值 $e^{2\pi ik/n}$，共 $m$ 个。边空间中：环边 Fourier 模在每个 $k=0,\dots,n-1$ 上各出现一次；横档边按 $j\mapsto j+1\bmod m$ 平移，但 $S^mT_j=-T_j$，故其 $S$ 本征模只落在 $e^{\pi ik}=-1$ 即 $k$ 奇上，每个奇 $k$ 一次。因此 $E_-$ 中每个奇 $k$ 的重数为 2。割空间 $C\cong V/\mathbf 1$ 在每个 $k\ne0$ 上各一次，故 $C_-$ 每个奇 $k$ 恰一次；相减得 $Z_-$ 每个奇 $k$ 恰一次。两边特征标相同，故 $S$-模同构；$P=S^m$ 为 $S$ 的多项式，自动保持。$\square$

**引理 2.4（标量 $w$ 的 no-go）** 在 $V$ 上 $L_{\mathrm{rung}}=2w\Pi_-$，其中 $\Pi_-=\frac12(I-P)$。因此
$$
L(c,w)=L(c,0)+2w\Pi_-,\qquad [L,\Pi_-]=0 .
$$
若 $w=w(t)$ 为时间依赖标量，则 $V_-$ 上的演化为
$$
U_-(t)=\exp\left[-\frac{i}{\hbar}\left(L_-(c,0)t+2\int_0^t w(s)\,ds\right)\right],
$$
它只是所有奇模共用的整体相位；不改变各模占据数，不产生模间跃迁。

*证明.* 由引理 2.1，$L_{\mathrm{rung}}$ 在 $V_+$ 为 $0$、在 $V_-$ 为 $2w I$，即 $2w\Pi_-$。因 $\Pi_-$ 与 $L$ 对易且各时刻 $H_-(t)=L_-(c,0)+2w(t)I$ 彼此对易，时间演化只积累整体相位。$\square$

**注记 2.1.** 引理 2.4 与光篇实测“$w$ 通道对奇扇区每模均匀平移 $2\delta w$”完全一致：该现象是**载体参数平移**，而不是 Fock 空间的粒子产生。

---

## 3 桥接公理 B1：横向载体、规范商与双偏振

### 3.1 公理 B1【新增公理】

> **B1（横向载体、规范商与矢量偏振纤维）**
> 1. $C_-\subset E_-$ 视为规范/纵向部分，物理横向一粒子空间取
>    $$
>    \mathcal H_{\mathrm{trans}}:=E_-/C_-\;\cong\;Z_- .
>    $$
> 2. 给横向边链附一个三维实矢量纤维 $W\cong\mathbb R^3$；以 $M_n$ 的传播方向（$S$ 的动量轴）为 $x$ 轴，定义
>    $$
>    W_{\mathrm{trans}}:=\{v\in\mathbb R^3:v_x=0\}\cong\mathbb R^2,\qquad
>    \mathcal H_\gamma:=Z_-\otimes_{\mathbb R} W_{\mathrm{trans}} .
>    $$
>    纵向分量 $v_x$ 由 $C_-$ 规范轨道吸收。
> 3. 在 $Z_-$ 上定义
>    $$
>    \Delta_\gamma:=2I-S-S^{-1}\big|_{Z_-},\qquad
>    H_\gamma:=\hbar\Omega\,\sqrt{\Delta_\gamma}\otimes I_{W_{\mathrm{trans}}},
>    $$
>    其中 $\Omega>0$ 为外部频率尺度（与 $c,a$ 的标定见 B3）。

**说明.** B1 的三维矢量纤维与传播方向 $x$ 是新增结构，不能由标量 $M_n$ 自动产生；它把“两个横向偏振”作为三维矢量势在传播方向正交补的维数，而把纵向/规范部分严格归入 $C_-$。若不引入 B1，则由 $M_n$ 标量链无法同时得到两个偏振与无隙横向动力学。

### 3.2 规范商与模同构

**定理 3.1（规范商）** $\mathcal H_{\mathrm{trans}}=E_-/C_-\cong Z_-$，且 $V_-\cong Z_-$ 作为 $\langle S,P\rangle$-模；每个物理横向模落在 $P=-1$ 扇区，在奇动量 $k$ 上各出现一次（实维数 $m$）。

*证明.* $B^T|_{V_-}:V_-\to C_-$ 是单射：若 $B^T v=0$ 则 $v$ 为常值向量；常值向量固定于 $P=+1$，故与 $V_-$ 交集为 $0$。两边维数同为 $m$，故为同构。于是 $E_-=C_-\oplus Z_-\Rightarrow E_-/C_-\cong Z_-$。其余由引理 2.3。$\square$

**定理 3.2（两个横向偏振）** $\mathcal H_\gamma=Z_-\otimes W_{\mathrm{trans}}$ 中每个横向模 $k$ 恰有两个正交偏振 $\sigma\in\{y,z\}$；二者均属 $P=-1$ 扇区。

*证明.* $\dim W_{\mathrm{trans}}=2$。$P$ 只作用于 $Z_-$ 因子，在 $W_{\mathrm{trans}}$ 上为恒等；而 $Z_-$ 全为 $P=-1$，张量后仍全为 $P=-1$。纵向分量 $v_x\notin W_{\mathrm{trans}}$，其物理等价类由 $C_-$ 规范轨道吸收。$\square$

**定理 3.3（$\Delta_\gamma$ 的谱与无隙性）** $\Delta_\gamma$ 在 $Z_-$ 上自伴、正定；以奇动量 $k$ 的模式 $v_k\otimes e_\sigma$ 为特征向量，
$$
\Delta_\gamma\, v_k\otimes e_\sigma=4\sin^2\frac{\pi k}{n}\, v_k\otimes e_\sigma,\qquad
H_\gamma\, v_k\otimes e_\sigma=\hbar\omega_k\, v_k\otimes e_\sigma,
$$
其中
$$
\omega_k:=2\Omega\left|\sin\frac{\pi k}{n}\right|,\qquad k\in\{1,3,\dots,n-1\},\quad \sigma\in\{y,z\}.
$$
每个奇 $k$ 各一次（偏振双简并）。有限 $n$ 时 $\omega_{\min}=2\Omega\sin(\pi/n)>0$；$n\to\infty$ 时 $\omega_{\min}\to0$，谱无隙。

*证明.* $\Delta_\gamma=2I-S-S^{-1}$ 为实对称矩阵（$S$ 为正交变换），故自伴；由引理 2.3，$S$ 在 $Z_-$ 上的本征值为 $e^{2\pi ik/n}$（$k$ 奇各一次），故 $\Delta_\gamma$ 的本征值为 $2-2\cos(2\pi k/n)=4\sin^2(\pi k/n)>0$（因 $k$ 奇不含 $k=0$）。乘以 $\hbar\Omega$ 并开平方得 $\omega_k$。最小 $k=1$，$\omega_{\min}=2\Omega\sin(\pi/n)\to0$。$\square$

### 3.3 经典横向 Maxwell 场对应

在 $W_{\mathrm{trans}}$ 上取正交基 $e_y,e_z$ 与复结构 $J$：$Je_y=e_z,\ Je_z=-e_y$（即 $90^\circ$ 旋转）。对每个有符号动量 $q_k=2\pi k/(na)$ 与偏振 $\sigma$，令实振幅 $A_{k\sigma}(t)$ 满足
$$
\ddot A_{k\sigma}+\Omega^2\lambda_k A_{k\sigma}=0,\qquad \lambda_k=4\sin^2\frac{\pi k}{n}.
$$
定义经典场
$$
\mathbf E_{k\sigma}(t):=-\dot A_{k\sigma}(t)\,e_\sigma,\qquad
\mathbf B_{k\sigma}(t):=\frac{\operatorname{sgn}(q_k)}{c}\,J\,\mathbf E_{k\sigma}(t),\qquad c:=\Omega a,
$$
其中 $a$ 为测地步长。

**定理 3.4（经典 Maxwell 对应）** 上述场满足：

1. $\mathbf E\perp\mathbf B\perp\hat k$，$\lvert\mathbf B\rvert=\lvert\mathbf E\rvert/c$；
2. $\mathbf E,\mathbf B$ 满足离散波方程 $\ddot{\mathbf E}=\Omega^2\Delta_\gamma\mathbf E$ 与 $\ddot{\mathbf B}=\Omega^2\Delta_\gamma\mathbf B$；
3. 在长波极限 $k\ll n$（固定物理动量 $q=2\pi k/(na)$，$a\to0,n\to\infty$）下，
   $$
   \omega_k=2\Omega\sin\frac{qa}{2}\approx c|q|+O((qa)^3),
   $$
   且 $\mathbf E,\mathbf B$ 满足一维横向无源 Maxwell 方程，误差为 $O((qa)^2)$。

*证明.* (1) $J$ 为 $W_{\mathrm{trans}}$ 内 $90^\circ$ 旋转，故 $J\mathbf E\perp\mathbf E$ 且 $\lvert J\mathbf E\rvert=\lvert\mathbf E\rvert$；传播方向为 $x$，与 $W_{\mathrm{trans}}$ 正交。(2) 由 $A$ 的方程与常系数定义直接得。(3) 取 $qa\to0$，则 $\sin(qa/2)\approx qa/2$，$\omega_k\approx\Omega a|q|=c|q|$；离散二阶差分满足 $\Delta_\gamma/a^2\to-\partial_x^2$，代入 $A$ 的方程给 $\partial_t^2\mathbf E-c^2\partial_x^2\mathbf E=O(a^2)$。按有符号动量定义 $\mathbf B$，模式级 Faraday/Ampere 关系为
$$
\partial_t\mathbf B=-\partial_x J\mathbf E,\qquad
\partial_t\mathbf E=c^2\partial_x J\mathbf B,
$$
两式组合即得横向无源 Maxwell 波方程。$\square$

**注记 3.1（与离散 Maxwell 引擎的关系）** 上述横向场对应并非从旧 `Maxwell.py` 的割/环更新直接得到。旧脚本修正环基后虽然 $C_{\text{cycle}}D_{\text{edge}}=0$、$P_{\mathcal E}+P_{\mathcal F}=I$ 且 $P_{\mathcal E}P_{\mathcal F}=0$，但因此 $P_{\mathcal E}C_{\text{cycle}}^T=0$，线性化更新谱全为 $\lvert\lambda\rvert=1$ 而无振荡（无阻尼时 $B$ 线性积累），不能充当严格自伴波生成元。本文按 B1 显式定义横向波算符 $H_\gamma$；旧引擎只保留其同调记账层面的意义（Gauss 约束/投影幂等）。

---

## 4 桥接公理 B2：玻色量子化、单光子与经典波源

### 4.1 公理 B2【新增公理】

> **B2（横向模的玻色量子化与源字典）**
> 1. 对每个物理横向模 $\alpha=(k,\sigma)$（$k$ 奇，$\sigma\in\{y,z\}$），引入正则对 $q_\alpha,p_\alpha$ 与玻色算符
>    $$
>    a_\alpha=\sqrt{\frac{\omega_k}{2\hbar}}\,q_\alpha+\frac{i}{\sqrt{2\hbar\omega_k}}\,p_\alpha,\qquad
>    [a_\alpha,a_\beta^\dagger]=\delta_{\alpha\beta},\quad
>    [a_\alpha,a_\beta]=0 .
>    $$
> 2. Fock 空间 $\mathcal F=\bigotimes_\alpha\mathcal F_\alpha$，真空 $|0\rangle$ 满足 $a_\alpha|0\rangle=0$；
>    $$
>    H_F=\sum_\alpha\hbar\omega_\alpha\left(a_\alpha^\dagger a_\alpha+\frac12\right),\qquad
>    N_\alpha=a_\alpha^\dagger a_\alpha .
>    $$
> 3. 场算符按定理 3.4 的模展开量子化：
>    $$
>    \hat{\mathbf E}=\sum_\alpha i\sqrt{\frac{\hbar\omega_\alpha}{2}}\Big(a_\alpha e^{iq_\alpha x}-a_\alpha^\dagger e^{-iq_\alpha x}\Big)e_\sigma,\qquad
>    \hat{\mathbf B}=\sum_\alpha\frac{\operatorname{sgn}(q_\alpha)}{c}J\hat{\mathbf E}_\alpha .
>    $$
> 4. 辐射源由模依赖的边缘电流投影给出，而非标量 $w$（见定理 4.3）。

### 4.2 单光子的精确定义

**定理 4.1（单光子的各层表达与谱量）** 在 B1–B2 下，对 $\alpha=(k,\sigma)$（$k$ 奇，$\sigma\in\{y,z\}$）：

1. **单光子态**：
   $$
   |1_\alpha\rangle:=a_\alpha^\dagger|0\rangle,\qquad \alpha=(k,\sigma)\in\{1,3,\dots,n-1\}\times\{y,z\}.
   $$
2. **占据数与统计**：$N=\sum_\alpha N_\alpha$ 的本征值为非负整数；$|1_\alpha\rangle$ 是 $N=1$ 的本征态；多光子态为 $\prod_\alpha (a_\alpha^\dagger)^{n_\alpha}|0\rangle$ 张成的对称态（自动玻色统计）。
3. **能量与动量**：
   $$
   H_F|1_\alpha\rangle=\hbar\omega_k|1_\alpha\rangle,\qquad
   \hat P|1_\alpha\rangle=\hbar q_k|1_\alpha\rangle,\qquad
   q_k=\frac{2\pi k}{na}.
   $$
4. **层间对应**（同一态在不同表达层的严格读法）：

| 表达层 | 单光子的严格表达 |
|---|---|
| L0 本体残差 | $\Psi_{\text{light}}$ 的一份不可约开态残差量子（B1 中具体化为 $Z_-$ 单量子） |
| L1 Möbius 载体 | $Z_-$ 奇动量 $k$ 上的单量子、$P=-1$、$E_\sigma$ 偏振 |
| L2 档位/同调 | 携带 $\mathbb Z_2$ 奇档、$\deg=0$、无 $\mathbb Z_3$ 质量挠子 |
| L3 闭→开/账本 | 一次闭→开过渡留下的基本残差单元；能量由账本差给出（外部 $\hbar\omega_k$） |
| L4 离散 Maxwell | 横向环模 $Z_-$ 的单量子；$\mathbf E\perp\mathbf B\perp\hat k$、$|\mathbf B|=|\mathbf E|/c$，规范纵向 $C_-$ 已商掉 |
| L5 连续/SI | 由外部字典得到 $E=\hbar\omega_k,\ p=\hbar q_k$；可见/射电/γ 只是外部频率窗口 |

*证明.* $[N_\alpha,a_\alpha^\dagger]=a_\alpha^\dagger$ 给非负整数谱，$|1_\alpha\rangle$ 满足 $N|1_\alpha\rangle=|1_\alpha\rangle$。$H_F|1_\alpha\rangle=\hbar\omega_k|1_\alpha\rangle$ 直接由对易子作用得到。动量由 $S$ 的本征值 $e^{2\pi ik/n}$ 读为 $q_k=2\pi k/(na)$。表的各层是 B1、定理 3.1–3.4 与 B2 定义的直接并置。$\square$

### 4.3 相干态与经典电磁波

**定理 4.2（相干态—经典波对应）** 对每个模取 $\alpha_\alpha\in\mathbb C$，定义相干态
$$
|\boldsymbol\alpha\rangle=\bigotimes_\alpha e^{-|\alpha_\alpha|^2/2}\sum_{n_\alpha=0}^{\infty}\frac{\alpha_\alpha^{n_\alpha}}{\sqrt{n_\alpha!}}|n_\alpha\rangle,
\qquad a_\alpha|\boldsymbol\alpha\rangle=\alpha_\alpha|\boldsymbol\alpha\rangle .
$$
则：

1. $\langle N_\alpha\rangle=|\alpha_\alpha|^2$，$\Delta N_\alpha=|\alpha_\alpha|$，总光子数期望 $\sum_\alpha|\alpha_\alpha|^2$；
2. $\langle\hat{\mathbf E}\rangle=\sum_\alpha i\sqrt{\hbar\omega_\alpha/2}\big(\alpha_\alpha e^{iq_\alpha x}-\alpha_\alpha^*e^{-iq_\alpha x}\big)e_\sigma$，且 $\langle\hat{\mathbf B}\rangle=\sum_\alpha\frac{\operatorname{sgn}(q_\alpha)}{c}J\langle\hat{\mathbf E}_\alpha\rangle$，与定理 3.4 的经典场一致；
3. 相对场涨落 $\Delta E/\langle E\rangle=O(|\alpha|^{-1})$，当 $|\boldsymbol\alpha|\to\infty$ 时回到经典单色电磁波叠加；
4. 能量期望 $\langle H_F\rangle=\sum_\alpha\hbar\omega_\alpha(|\alpha_\alpha|^2+\frac12)$；$\frac12$ 为零点能。

*证明.* 由 $a_\alpha|\boldsymbol\alpha\rangle=\alpha_\alpha|\boldsymbol\alpha\rangle$，有 $\langle a^\dagger a\rangle=|\alpha|^2$、$\langle(a^\dagger a)^2\rangle=|\alpha|^4+|\alpha|^2$，得方差 $|\alpha|^2$；场算符为 $a,a^\dagger$ 线性组合，代入即得期望与 $\mathbf B$ 关系；方差相对均值按 $|\alpha|^{-1}$ 衰减。能量期望由 $H_F$ 定义直接计算。$\square$

### 4.4 源字典与 $w$ no-go

**定理 4.3（模依赖源与标量 $w$ 的不可用性）**

1. **模依赖外源**：引入
   $$
   H_{\mathrm{int}}(t)=-\sum_\alpha\big(J_\alpha(t)a_\alpha^\dagger+J_\alpha^*(t)a_\alpha\big),\qquad
   J_\alpha(t)=\langle u_\alpha,\mathbf J_{\mathrm{edge}}(t)\rangle,
   $$
   其中 $\mathbf J_{\mathrm{edge}}$ 为沿边流向的电流投影到横向偏振 $e_\sigma$。在相互作用绘景下相干幅满足
   $$
   i\hbar\dot\alpha_\alpha=\hbar\omega_\alpha\alpha_\alpha-J_\alpha(t).
   $$
   单光子发射/吸收矩阵元 $\langle 1_\alpha|H_{\mathrm{int}}|0\rangle=-J_\alpha$，选择定则为：$\mathbf J_{\mathrm{edge}}$ 必须含奇动量 $k$ 与偏振 $\sigma$。
2. **标量 $w$ 的 no-go**：若只使用光篇的标量通道 $w(t)$，由引理 2.4，$H_-(t)=L_-(c,0)+2w(t)I$，仅给所有奇模整体相位；它不包含模依赖的 $a_\alpha^\dagger$ 创生项，也不改变任何 $N_\alpha$ 或模间相干。因此 $w$ 只能重释为**背景偏置/化学势型参数**，不能作为单光子或相干电磁波的辐射源；光篇“源只注入标量 $w$”须与此区分。

*证明.* (1) 由海森堡方程 $i\hbar\frac{d\langle a_\alpha\rangle}{dt}=\langle[a_\alpha,H]\rangle$ 得受迫方程；单光子矩阵元由 $a_\alpha^\dagger$ 矩阵元为 1 得。(2) 由引理 2.4，$U_-(t)$ 在奇扇区为 $e^{-i\Phi(t)}$ 倍的恒等；若初态为真空，则 $U_-(t)|0\rangle=e^{-i\Phi(t)}|0\rangle$，无光子产生；若初态为任意奇扇区态，各模占据数与模间相位关系不变。$\square$

---

## 5 桥接公理 B3：色散、RLC、阈值与正负电子对

### 5.1 色散与群速

**推论 5.1（色散关系与群速）** 由定理 3.3，对 $k=1,3,\dots,n-1$，
$$
\omega_k=2\Omega\left|\sin\frac{\pi k}{n}\right|,\qquad
q_k=\frac{2\pi k}{na},\qquad
v_g(k):=\frac{d\omega}{dq}=\Omega a\cos\frac{\pi k}{n}=c\cos\frac{\pi k}{n}\le c,
$$
其中 $c:=\Omega a$。在 $k\ll n$ 时 $v_g\to c$、$\omega_k\approx c|q_k|$；$n\to\infty$ 下最低频 $\omega_{\min}=2\Omega\sin(\pi/n)\to0$。能流（Poynting）期望满足 $\langle\mathbf E\times\mathbf B\rangle\propto v_g\,|\langle\mathbf E\rangle|^2$。

*证明.* $d\omega_k/dk=2\Omega(\pi/n)\cos(\pi k/n)$，$dq_k/dk=2\pi/(na)$，相除得 $v_g=\Omega a\cos(\pi k/n)$；代入 $c=\Omega a$ 得 $v_g\le c$。长波极限由 $\sin x\approx x$ 得。$\square$

### 5.2 与 RLC/Fiedler 谱公式的严格同型

**定理 5.2（RLC 对应）** 设 $\lambda_k$ 为 $\Delta_\gamma$ 的本征值，令 $\omega_k^2=\Omega^2\lambda_k$。若外部映射锚满足
$$
\Omega^2=\frac{\kappa_V}{\kappa_I\Delta\tau^2},
$$
则
$$
\omega_k^2=\frac{\kappa_V}{\kappa_I\Delta\tau^2}\lambda_k,
$$
与《基于离散图拓扑与双向因果性对经典电动力学的基础重构》§5 的关系
$$
\omega^2=\frac{\kappa_V}{\kappa_I\Delta\tau^2}\lambda_1=\frac1{LC}
$$
逐字同型。特别地，对最低横向模 $k=1$（$\lambda_1=4\sin^2(\pi/n)$），
$$
\omega_1^2=\Omega^2\cdot4\sin^2\frac{\pi}{n}=\frac1{LC},
\qquad
\frac{2\Omega\sin(\pi/n)}{2\pi}=\frac{1}{2\pi\sqrt{LC}} .
$$
其中 $(\kappa_V,\kappa_I,\Delta\tau,L,C)$ 仍属观测/工程连续侧输入。

*证明.* 将 $\omega_k^2=\Omega^2\lambda_k$ 与电学篇的谱恒等式并排，代入 $\Omega^2$ 定义即得恒等；$k=1$ 时 $\lambda_1=4\sin^2(\pi/n)$。$\square$

### 5.3 公理 B3【新增公理 / 外部输入】

> **B3（质量壳、外部能标与配对顶点）**
> 1. **质量壳与尺度**：$Q_3$ 正反电子对被视为有质量粒子，其连续侧质量壳取
>    $$
>    E_\pm(\mathbf p)=\sqrt{m_e^2c^4+|\mathbf p|^2c^2},
>    $$
>    其中 $m_ec^2$ 的数值由外部质量尺度 $c_0$ 标定；$c=\Omega a$、$\hbar$ 为普朗克常数。这些量均属连续/观测映射侧（G12 外付）。
> 2. **配对顶点**：允许有效相互作用
>    $$
>    H_{\mathrm{pair}}=g\sum_{\mathbf p,\mathbf q}\Big(a_{\mathbf p,\sigma}^\dagger b_{\mathbf q,-}^\dagger b_{\mathbf p-\mathbf q,+}+\text{h.c.}\Big),
>    $$
>    其中 $a$ 为单光子算符，$b_-,b_+$ 为 $e^-,e^+$ 的湮灭算符；$g$ 为外部无量纲耦合；动量守恒由求和指标显式保证。
> 3. **外部标定**：$c_0,\hbar,\Omega,a,g$ 由观测/实验标定；离散拓扑不给出其数值。

### 5.4 配对顶点的拓扑选择定则

**定理 5.3（$e^-e^+$ 顶点的拓扑选择定则）** $H_{\mathrm{pair}}$ 中 $\gamma\to e^-+e^+$ 的项满足：

1. 电荷：$Q(e^-)+Q(e^+)=(-e)+(+e)=0=Q(\gamma)$；
2. 第一贝蒂数奇偶：$\beta_1(e^-)+\beta_1(e^+)=5+5=10\equiv0\pmod 2$，故总 $\deg=0$；
3. 电荷共轭：$e^+=\mathcal C(e^-)$，$\sigma(e^+)=-\sigma(e^-)$，且 $\mathcal C$ 只翻边极性、不改 $Q_3$ 骨架 $(8,12,5)$、$\beta_1$ 与内部路径计数 $N$，故结构口径下 $m(e^+)=m(e^-)$；
4. $[Q,H_{\mathrm{pair}}]=0$（在电荷可加的 Fock 张量积空间上）。

*证明.* 由电荷篇 $Q=\sigma\cdot\deg\cdot e$、$\deg=\beta_1\bmod2$、A0–A3，以及 $Q_3$ 的 $(V,E,\beta_1)=(8,12,5)$、$\mathcal C$ 在 $Q_3$ 上翻转 3/12 条边的显式实现直接得 1–3。4：每一项湮灭 $Q=0$ 的光子并产生总电荷 $(-e)+(+e)=0$ 的对，故与 $Q$ 对易。$\square$

### 5.5 真空禁戒与双光子阈值

**定理 5.4（真空单光子禁戒与旁观者必要性）** 在公理 B3 的质量壳下，真空中单个无质量光子（四动量 $P_\gamma$ 满足 $P_\gamma^2=0$）不能衰变为一对有质量 $e^-e^+$（总四动量 $P_{\mathrm{pair}}$ 满足 $P_{\mathrm{pair}}^2\ge4m_e^2c^2>0$）。因此单光子配对必须伴随第三体（原子核/外场）吸收反冲动量，或与第二光子共同满足 $\gamma\gamma\to e^+e^-$；后者阈值条件为
$$
s=P_{\gamma\gamma}^2\ge4m_e^2c^2
\quad\Longleftrightarrow\quad
E_\gamma\ge m_ec^2\ \text{（对撞系）}.
$$

*证明.* 若四动量守恒，则 $P_{\mathrm{pair}}=P_\gamma$，从而两边不变质量平方相等；但左边 $P_\gamma^2=0$，右边对两个正质量壳四动量之和有 $P_{\mathrm{pair}}^2\ge(2m_ec)^2>0$（在质心系 $P_{\mathrm{pair}}=(E_1+E_2,\mathbf 0)$，$E_i\ge m_ec^2$），矛盾。$\square$

**注记 5.1.** 定理 5.4 的质量壳与四动量守恒属于 B3 的连续侧输入；SRE 自身离散图并未导出洛伦兹不变性。因此该定理是在“原 SRE + B1–B3”扩展模型中的严格结论，不能反过来声称由原 SRE 公理推出动量守恒。

### 5.6 阈值能标的尺度不可导出性

**定理 5.5（绝对阈值不可由拓扑数据导出）** 记
$$
\rho:=\frac{2m_ec^2}{\hbar\Omega}.
$$
在保持全部离散拓扑数据（$M_n$、$P,S,D,Z$、$\beta_1$ 奇偶、动量标签 $k$、占据数与偏振选择定则）不变的条件下，对 $\Omega$ 作缩放 $\Omega\mapsto s\Omega$（$s>0$），则 $\rho\mapsto\rho/s$；因此任何仅由离散无量纲数据决定的函数都不能固定 $\rho$，从而不能固定有量纲阈值 $2m_ec^2=1.022\ \mathrm{MeV}$。

*证明.* 离散模型只依赖 $S$ 的本征值 $e^{2\pi ik/n}$、$k$ 的奇偶、$Z_-$ 维数与 $\beta_1$ 奇偶；这些在 $\Omega$ 缩放与单位重标下全不变。阈值条件 $E_\gamma\ge2m_ec^2$ 写成无量纲形式为
$$
\frac{\hbar\omega_k}{2m_ec^2}=\frac{\omega_k/\Omega}{\rho}\ge1 .
$$
分子 $\omega_k/\Omega=2|\sin(\pi k/n)|$ 由离散数据固定，分母 $\rho$ 为自由外部标定；故除非外部给定 $\rho$（等价于 $c_0,\hbar,\Omega$），阈值不能确定。$\square$

**推论 5.2（SRE 能与不能）** 在 B1–B3 下，SRE 能严格给出：单光子/双偏振/相干态的层间字典；色散、群速与 RLC 同型；配对顶点的电荷/质量/贝蒂奇偶选择定则；真空单光子禁戒与双光子阈值条件。SRE 不能给出：$1.022\ \mathrm{MeV}$ 的数值、$g$ 的数值、反应截面与分支比，以及 B1–B3 本身。

---

## 6 讨论

### 6.1 与既有 SRE 文稿的关系

1. **残余性公理与光载体**：本文保留“光＝互不湮灭拓扑残余”的本体定位，并把其在 $M_n$ 上的自由/物理部分具体化为 $Z_-$；$C_-$ 对应规范纵向部分。与光篇的差别在于：光篇的 $P=-1$ 顶点奇扇区（$V_-$）本身不是边空间横向子空间；必须通过 $V_-\cong Z_-$ 的模同构（引理 2.3）以及 $E_-=C_-\oplus Z_-$（引理 2.2）才能落到横向载体 $Z_-$。
2. **$\mathbb Z_2/\mathbb Z_3$ 档位**：本文的单光子 $|1_\alpha\rangle$ 是 $\mathbb Z_2$ 奇档的离散量子；质量、$c_0$ 与 $\mathbb Z_3$ 循环算子仍属质量侧。B3 的配对顶点是首次显式写出的 $\mathbb Z_2\to\mathbb Z_3\times\mathbb Z_3$ 桥接（形式为有效 $g$ 顶点），其动力学系数未被拓扑锁定。
3. **$w$ 通道的重新定位**：光篇把 $w$ 称为源标量；引理 2.4 与定理 4.3 表明，在 Fock 量子化下 $w$ 是奇扇区共同偏置（类似化学势），只给整体相位；真正辐射源为模依赖电流投影 $J_\alpha$。这是本文对既有语义的必要修正。
4. **离散 Maxwell 引擎**：旧 `Maxwell.py` 的 `C_cycle` 现已修正为 `D_edge` 的真环基（$C_{\text{cycle}}D_{\text{edge}}=0$、$P_{\mathcal E}\perp P_{\mathcal F}$），但由此 $P_{\mathcal E}C_{\text{cycle}}^T=0$，线性化更新无振荡；因此本文采用 B1 的 $H_\gamma$ 定义横向动力学，旧引擎仅保留其同调/规范投影记账意义。

### 6.2 为什么必须新增 B1–B3：三个必要否证

**命题 6.1（若强取 $H=L$ 则奇光子扇区有隙）** 若把 $M_n$ 的顶点图拉普拉斯 $L(c,w)$ 直接当作光子哈密顿量，则由引理 2.1，在 $V_-$ 上
$$
\mu_k=2c\left(1-\cos\frac{2\pi k}{n}\right)+2w,\quad k\ \text{奇},
\qquad
\mu_{\min}=2c\left(1-\cos\frac{2\pi}{n}\right)+2w\xrightarrow[n\to\infty]{}2w>0 .
$$
故奇扇区存在质量隙 $\ge2w$，不能给出无质量线性色散。偶扇区（$k$ 偶）虽含零模且小 $k$ 无隙，但在光篇中被称为电子扇区。因而“奇扇区＝无质量光子”与“$H=L$”不能同时成立；必须引入 B1 的横向波算符 $H_\gamma$，或另行指定其他无隙波算符。

**命题 6.2（$w$ 源 no-go）** 引理 2.4：任意标量 $w(t)$ 在奇扇区只产生整体相位，不产生粒子；故不能仅靠 $w$ 完成“源→单光子/经典波”的桥接。

**命题 6.3（绝对阈值不可导出）** 定理 5.5：缩放 $\Omega\mapsto s\Omega$ 保持全部离散数据不变而改变 $\rho$，故 $1.022\ \mathrm{MeV}$ 不能由离散无量纲拓扑数据唯一确定。

因此 B1–B3 的角色是**显式的桥接公理/连续侧输入**：B1 提供横向双偏振与无隙载体，B2 提供量子化与模依赖源，B3 提供质量壳、能标标定与配对顶点。删除任何一条，相应桥接即按命题 6.1–6.3 断裂。

### 6.3 可检验含义与边界

在 B1–B3 范围内，模型给出以下可复核的定性/结构判据：

1. **双偏振与横向性**：每个奇动量模恰有两个横向偏振；纵向规范部分 $C_-$ 不进入物理态。
2. **线性色散与小 $k$ 无隙性**：$\omega_k=2\Omega|\sin(\pi k/n)|$，$v_g=c\cos(\pi k/n)\le c$，长波 $\omega\approx c|q|$；非相对论格点色散在 $O((qa)^2)$ 修正。
3. **单光子 vs 经典波**：单光子为 $N=1$ 的 Fock 态；经典电磁波为相干态，$N$ 的泊松统计与相对场涨落 $O(|\alpha|^{-1})$。
4. **对产生的拓扑选择定则**：$e^-+e^+$ 总电荷 $0$、$\beta_1$ 总和偶、$\sigma$ 相反、质量结构相等；真空单光子禁戒，必须旁观者或双光子；阈值不等式 $E_\gamma\ge2m_ec^2$ 成立，但数值由外部 $\rho$ 给定。
5. **边界**：模型不预言 $c_0,g,1.022\ \mathrm{MeV}$、截面/分支比；也不能声称 B1–B3 由 SRE-v1.6 原公理推出。上述两点的否定性由命题 6.1–6.3 与定理 5.5 严格保证（在本文定义下）。

---

## 7 结论

本文围绕 SRE 中“单光子—电磁波—正负电子对”的三个桥接缺口，给出了一个显式公理化、内部一致且可复核的扩展模型：

1. **代数骨架**：在带定向 $M_n$ 上严格证明 $V_-\cong Z_-$、$E_-=C_-\oplus Z_-$（各维 $m$）、$S$ 的奇动量谱与 $L_{\mathrm{rung}}=2w\Pi_-$；$w$ 标量只产生奇扇区整体相位（引理 2.1–2.4）。
2. **B1 横向载体**：由 $E_-/C_-\cong Z_-$ 取物理横向空间；三维矢量纤维的横向二维给出两个偏振；$H_\gamma=\hbar\Omega\sqrt{\Delta_\gamma}$ 给出严格谱 $\omega_k=2\Omega|\sin(\pi k/n)|$、无隙性、离散波方程与连续 Maxwell 极限（定理 3.1–3.4）。
3. **B2 量子化与源**：玻色 Fock 量子化下，单光子为 $|1_{k\sigma}\rangle$（$N=1$、$E=\hbar\omega_k$、$p=\hbar q_k$），相干态重现经典横向波；辐射源须为模依赖电流 $J_\alpha$，标量 $w$ 不能作源（定理 4.1–4.3）。
4. **B3 色散、阈值与配对**：$\omega_k$、群速 $v_g=c\cos(\pi k/n)$、RLC 同型（定理 5.2）；配对顶点满足 $Q=0$、$\beta_1$ 偶、$\sigma$ 相反、质量相等（定理 5.3）；真空单光子禁戒与双光子阈值（定理 5.4）；绝对阈值 $1.022\ \mathrm{MeV}$ 不能由无量纲拓扑数据导出（定理 5.5）。

综上，在承认 B1–B3 为新增桥接公理与连续侧外部输入的前提下，SRE 的“残余—$\mathbb Z_2$ 奇扇区—横向双偏振—单光子 Fock 态—经典相干波—色散/RLC—对产生选择定则”链条内部闭合且逐层对应。本文同时以严格命题（命题 6.1–6.3、定理 5.5）保留了对原公理能力的否定边界，避免把外部输入误报为原理论的推导结果。

---

## 参考文献

[1] 岳路. 光与电磁波在 SRE 体系下的定位：对合 $\mathbb Z_2$ 档、同调阶梯，与「一次发光 ＝ 一次闭→开过渡」. v1.0, 2026.

[2] 岳路. SRE 体系下正负电荷的涌现：量值、符号与数值确证. v1.1, 2026.

[3] 岳路. SRE 框架下电子的完整刻画：公理化、精细结构常数、分子计算与轨道分配的统一表述. v1.0, 2026.

[4] 岳路. SRE 体系下的质量起源：三环 $\mathbb Z_3$ 挠子上的循环算子表述. v1.0, 2026.

[5] 岳路. 基于离散图拓扑与双向因果性对经典电动力学的基础重构. v1.1-rev, 2026.

[6] 岳路. 基于纯无量纲图上同调与全局演化步对麦克斯韦场方程的严格重构. v2.1, 2026.

[7] 岳路. 离散因果-信息网络下经典力学的涌现：状态-关系熵（SRE）动力学框架内的本体映射与有效理论极限. v1.0, 2026.

[8] 岳路. 状态-关系熵（SRE）动力学：使用说明与理论背景（v1.6 全套套件适配版）. v1.6, 2026.

[9] 岳路. 复合基本粒子与关系空间涌现的 SRE 动力学拓扑范式. v1.1-rev, 2026.

[10] M. E. Peskin, D. V. Schroeder. An Introduction to Quantum Field Theory. Addison-Wesley, 1995.

---

## 附录 A 记号表

| 符号 | 含义 |
|---|---|
| $n=2m$ | $M_n$ 的顶点数/边参数 |
| $S$, $P=S^m$ | 循环移位、对合 |
| $L(c,w)$ | 带权图拉普拉斯 |
| $B$, $D_{\mathrm{edge}}$ | 边—顶点关联/边界矩阵 |
| $C=\mathrm{im}B^T$, $Z=\ker B$ | 割空间、环空间 |
| $V_\pm,E_\pm,C_\pm,Z_\pm$ | $P=\pm1$ 本征子空间 |
| $\Delta_\gamma=2I-S-S^{-1}$ | $Z_-$ 上横向平移波算符 |
| $H_\gamma=\hbar\Omega\sqrt{\Delta_\gamma}$ | 横向光子波算符 |
| $q_k=2\pi k/(na)$ | 物理动量 |
| $\omega_k=2\Omega|\sin(\pi k/n)|$ | 模频率 |
| $|1_{k\sigma}\rangle=a_{k\sigma}^\dagger|0\rangle$ | 单光子态 |
| $J_\alpha$ | 模依赖边缘电流投影源 |
| $\beta_1=5$（$Q_3$） | 电子骨架第一贝蒂数 |
| $\sigma\in H^1(G;\mathbb Z_2)$ | 电荷符号通道/holonomy 类 |

## 附录 B 数值核对（模型内部）

1. $M_n$（$n=6,8,10,60$）：带定向边下 $\dim E_+=m$、$\dim E_-=2m$，$\dim V_\pm=m$，$\dim C_-=m$、$\dim Z_-=m$、$\dim Z_+=1$；$Z_-$ 上 $S$ 动量标签为全部奇 $k$（$n=60$：$1,3,\dots,59$ 共 30 个）。
2. $\Delta_\gamma$ 本征值 $4\sin^2(\pi k/n)$；$n=60$ 时 $\omega_{\min}/\Omega=2\sin(\pi/60)=0.104672$，最大 $\omega<2\Omega$；$v_g=\Omega a\cos(\pi k/n)\le c$。
3. 规范商：$E_-=C_-\oplus Z_-$ 对上述 $n$ 均成立；$B^T|_{V_-}$ 满秩 $m$。
4. 旧 `Maxwell.py`（作为对照，不用于本文波方程）：修正环基后 $C_{\text{cycle}}D_{\text{edge}}=0$、$P_{\mathcal E}+P_{\mathcal F}=I$、$P_{\mathcal E}P_{\mathcal F}\approx0$，且 $P_{\mathcal E}C_{\text{cycle}}^T\approx2.6\times10^{-16}$，线性化全谱 $\lvert\lambda\rvert=1$（无振荡）；Gauss 记账残差约 $7.1\times10^{-15}$。
5. 电荷/配对：$Q_3$ 的 $V=8,E=12,\beta_1=5,\deg=1$；两 $Q_3$ 并合（不连通/加桥/共顶点）$\beta_1=10$、$\deg=0$；$\mathcal C$ 翻 3/12 条边保持骨架并给出非平凡 holonomy 类。

## 附录 C 公理—定理依赖关系

| 结果 | 依赖 |
|---|---|
| 引理 2.1–2.4 | 原 SRE 的 $M_n$、$P,S$、拉普拉斯定义（纯代数） |
| 定理 3.1–3.4 | 引理 2.2–2.3 + 公理 B1 |
| 定理 4.1–4.3 | 定理 3.3–3.4 + 公理 B1、B2；定理 4.3(2) 用引理 2.4 |
| 推论 5.1、定理 5.2 | 定理 3.3 + 外部映射锚 $\kappa_V,\kappa_I,\Delta\tau$ |
| 定理 5.3 | 原 SRE 电荷篇/电子篇（电荷泛函、$\mathcal C$、$Q_3$ 骨架）+ 公理 B3 的顶点 |
| 定理 5.4 | 公理 B3(1) 的质量壳 + 四动量守恒 |
| 定理 5.5 | 离散模型的尺度不变结构（引理 2.1–2.3、定理 3.3） |
| 命题 6.1 | 引理 2.1（$H=L$ 时的奇扇区谱隙） |
| 命题 6.2 | 引理 2.4 |
| 命题 6.3 | 同定理 5.5 |
