# SRE 单光子—电磁波桥接补全：扩展公理下的严格模型

版本：1.0（讨论稿 / 条件性严格化）
日期：2026-12-28

> 定位说明：上一稿《SRE 单光子—电磁波桥接的严格化尝试》得到的是"部分定理 + 若干否证/障碍"。本稿继续把剩下的三个部分——**B1 横向/偏振载体、B2 量子化/源字典、B3 色散/能标/阈值**——显式写成扩展公理 B1–B3，并在该扩展模型内给出完整、可检验的证明。
>
> 本稿不声称这些新公理由既有 SRE 公理推出；相反，上一稿已证明若不加新结构则无法推出（$w$ 源 no-go、奇 Laplacian 有隙、绝对阈值尺度 no-go 等）。本文的"严格证明"均指：**在明示的 B1–B3 下，各层之间的对应关系成立且互相一致**。所有新增公理均单独标记为【新增公理】。

---

## 0 结论总览

| 部分 | 显式新增公理 | 在该公理下严格证明的结论 |
|---|---|---|
| **B1 横向与偏振载体** | 光子一粒子空间取 $Z_-\otimes\mathbb R^3$ 的横向部分，纵向规范部分 $C_-$ 商掉；在 $Z_-$ 上取 $H_\gamma=\hbar\Omega\sqrt{\Delta_\gamma}$，$\Delta_\gamma=2I-S-S^{-1}$ | ① $E_-=C_-\oplus Z_-$ 且 $\dim= m,m$；② $\mathbb R^E- $ 模同构 $V_-\cong Z_-$；③ 规范商 $E_-/C_-\cong Z_-$；④ 每个奇动量 $k$ 有 2 个横向偏振，且全在 $P=-1$ 扇区；⑤ 经典场满足离散波方程，连续极限满足无源 Maxwell 方程 |
| **B2 量子化与源** | 每个横向模 $a_{k\sigma}$ 满足玻色对易 $[a,a^\dagger]=\delta$；$H_F=\sum\hbar\omega_k(a^\dagger a+\frac12)$；源为模依赖边缘电流 $J_\alpha$ | ① 单光子 $\lvert1_{k\sigma}\rangle$ 是 $N=1$、能量 $\hbar\omega_k$、动量 $\hbar q_k$ 的不可约激发；② 相干态期望给出经典横向 Maxwell 波，相对涨落 $\sim|\alpha|^{-1}\to0$；③ 受迫振子方程 $i\hbar\dot\alpha=\hbar\omega\alpha-J$；④ 标量 $w$ 只给奇扇区整体相位，不能作辐射/单光子源（严格 no-go 保留） |
| **B3 色散、能标与阈值** | ① 连续侧质量壳（Q3 正反电子对为标准有质量粒子）；② 外部标定 $c_0,\hbar,\Omega,a$；③ 配对顶点 $H_{\rm pair}=g\sum (a^\dagger b_+^\dagger b_-+\text{h.c.})$，$g$ 外部无量纲 | ① $\omega_k=2\Omega|\sin(\pi k/n)|$，群速 $v_g=\Omega a\cos(\pi k/n)\le c$，$c=\Omega a$，连续 $\omega=c|q|$；② 最低模与 RLC 恒等式 $1/\sqrt{LC}$ 在 $\Omega^2=\kappa_V/(\kappa_I\Delta\tau^2)$ 下严格同型；③ 单光子在真空中不能产生正负电子对（不变质量证明），必须旁观者/两光子；④ 拓扑选择定则允许 $e^-+e^+$ 顶点（$Q=0,\ \beta_1$ 偶、$\sigma$ 相反、质量相等）；⑤ 阈值 $1.022\ \mathrm{MeV}$ 不能由无量纲拓扑数据导出，必须由外部 $c_0/\hbar\Omega$ 标定 |

**核心定位**：B1–B3 补全后，SRE 的光/电磁波/单光子/正负电子对可以在同一个自洽的有限维模型中逐层对应；代价是显式承认三个桥接公理和外部能标。原 SRE 公理自身不能自动给出这些桥接（见上一稿否证），这一点未被本稿掩盖。

---

## 1 基础对象与已证引理

### 1.1 带定向的 Möbius 阶梯 $M_n$

设 $n=2m$。顶点 $0,\dots,n-1$；环边 $R_i=(i\to i+1\bmod n)$（$n$ 条），横档边 $T_j=(j\to j+m)$（$m$ 条）；共 $E=3m$ 条。循环移位 $S$，对合 $P=S^m$。拉普拉斯
$$
L(c,w)=cL_{\rm ring}+wL_{\rm rung}.
$$
关联矩阵 $B:\mathbb R^E\to\mathbb R^V$（$V\times E$，$B e_{(i\to j)}=e_j-e_i$）；割空间 $C=\operatorname{im}B^T$，环空间 $Z=\ker B$。

**引理 1.1（谱）** $u_k(i)=e^{2\pi i k i/n}$ 满足
$$
P u_k=(-1)^k u_k,\qquad
L(c,w)u_k=\Big[2c\Big(1-\cos\frac{2\pi k}{n}\Big)+2w\,\mathbf 1_{k\text{ 奇}}\Big]u_k.
$$
故 $V_\pm$ 各维 $m$；$V_-$ 对应 $k$ 奇、无零模；$L_{\rm rung}=2w\Pi_-$，$\Pi_-=\frac12(I-P)$。

**引理 1.2（边、割、环）** 在定向边空间上
$$
P R_i=R_{i+m},\qquad P T_j=-T_j,
$$
从而
$$
\dim E_+=m,\quad \dim E_-=2m;\quad
\dim C_+=m-1,\quad \dim C_-=m;\quad
\dim Z_+=1,\quad \dim Z_-=m,
$$
且 $E_-=C_-\oplus Z_-$。

**引理 1.3（模同构）** $V_-\cong Z_-$ 作为 $\langle S,P\rangle$-模：两者在复化后都是"每个奇动量 $k$ 恰一次"；实结构下每对共轭模有一个相位约定自由度。

*证明.* 见上一稿定理 1.1–1.3；这里仅给出要点：$V_-$ 的 $S$ 本征值 $e^{2\pi ik/n}$（$k$ 奇）各一次；环边 Fourier 模每个 $k$ 一次，横档边因 $S^mT=-T$ 只落在 $k$ 奇各一次，故 $E_-$ 每个奇 $k$ 出现两次；割空间 $C\cong V/\mathbf 1$ 在每个 $k\ne0$ 各一次，故 $C_-$ 每个奇 $k$ 一次；相减 $Z_-$ 每个奇 $k$ 一次。$\square$

**引理 1.4（$w$ 标量 no-go）** $L(c,w)=L(c,0)+2w\Pi_-$，$[L,\Pi_-]=0$。对时间依赖的标量 $w(t)$，在 $V_-$ 上演化算符
$$
U_-(t)=\exp\Big[-\frac{i}{\hbar}\Big(L_-(c,0)t+2\int_0^t w(s)\,ds\Big)\Big]
$$
只是所有奇模共用的整体相位，不改变各模占据数，也不产生模间跃迁。

*证明.* 由引理 1.1，$L_{\rm rung}=2w\Pi_-$ 在 $V_+$ 为 0、$V_-$ 为 $2wI$；不同时刻哈密顿量彼此对易。$\square$

---

## 2 B1：横向载体、规范商与双偏振

### 公理 B1【新增公理】

1. **纵向/规范部分**：$C_-$ 作为规范/库仑纵向部分，在物理态中商掉；物理横向一粒子空间取
   $$
   \mathcal H_{\rm trans}:=E_-/C_-\;\cong\;Z_-\qquad(\text{由引理 1.2}).
   $$
2. **矢量/偏振纤维**：给横向边链附一个三维实矢量纤维 $W\cong\mathbb R^3$；取 $M_n$ 的传播方向（$S$ 的动量轴）为 $x$ 轴，定义
   $$
   W_{\rm trans}:=\{v\in\mathbb R^3:v_x=0\}\cong\mathbb R^2 ,
   \qquad
   \mathcal H_\gamma:=Z_-\otimes_{\mathbb R} W_{\rm trans}.
   $$
   $W$ 的 $x$ 分量（纵向偏振）被规范商 $C_-$ 吸收；$W_{\rm trans}$ 的两个正交方向给两个横向偏振。
3. **载体波算符**：在 $Z_-$ 上定义
   $$
   \Delta_\gamma:=2I-S-S^{-1}\big|_{Z_-},\qquad
   H_\gamma:=\hbar\Omega\,\sqrt{\Delta_\gamma}\otimes I_{W_{\rm trans}},
   $$
   其中 $\Omega>0$ 为外部频率尺度（在 B3 中与 $c,a$ 标定）。

**说明**：B1 的两条（矢量纤维 3 维、模轴取 $x$）是新增结构，不能从标量 $M_n$ 自动导出；它们把"两个横向偏振"规范化地定义为三维矢量势在传播方向正交补的维数。上一稿已证明仅靠现有标量 $M_n$ 无法得到两个偏振与无隙横向动力学。

### 定理 2.1（规范商与模同构）

$\mathcal H_{\rm trans}=E_-/C_-\cong Z_-$，且 $V_-\cong Z_-$ 作为 $\langle S,P\rangle$-模。每个物理横向模落在 $P=-1$ 扇区，并按奇动量 $k$ 各出现一次（实维数 $m$）。

*证明.* $B^T|_{V_-}:V_-\to C_-$ 是线性同构：$\ker B^T$ 为常值函数（因为图连通），常值向量是 $P=+1$，故与 $V_-$ 交集为 0；两边维数均为 $m$，故同构。因此 $E_-=C_-\oplus Z_-\Rightarrow E_-/C_-\cong Z_-$。其余由引理 1.3。$\square$

### 定理 2.2（两个横向偏振）

$\mathcal H_\gamma=Z_-\otimes W_{\rm trans}$ 中每个横向模 $k$ 恰有两个相互正交的偏振自由度，二者都属 $P=-1$ 扇区；纵向分量（$v_x$）被商掉。

*证明.* $\dim W_{\rm trans}=2$；$P$ 只作用于 $Z_-$ 因子（$P=T$ 即 $Tv_k=(-1)^k$），对 $W_{\rm trans}$ 平凡作用；因 $Z_-$ 全为 $P=-1$，张量后仍全为 $P=-1$。纵向方向 $v_x$ 不在 $W_{\rm trans}$ 中，其物理等价类由 $C_-$ 规范轨道吸收。$\square$

### 定理 2.3（$\Delta_\gamma$ 的谱与无隙性）

$\Delta_\gamma$ 在 $Z_-$ 上自伴、正定；在奇动量 $k$ 上
$$
\Delta_\gamma v_k=4\sin^2\Big(\frac{\pi k}{n}\Big)v_k,
\qquad
H_\gamma v_k\otimes e_\sigma
=\hbar\omega_k\,v_k\otimes e_\sigma,\qquad
\omega_k:=2\Omega\Big|\sin\frac{\pi k}{n}\Big|,
$$
$k\in\{1,3,\dots,n-1\}$（各一次），$\sigma\in\{y,z\}$。
有限 $n$ 时 $\omega_{\min}=2\Omega\sin(\pi/n)>0$；$n\to\infty$ 时 $\omega_{\min}\to0$（无隙）。

*证明.* $\Delta_\gamma$ 是实对称正交变换组合，自伴；$S$ 在 $Z_-$ 上本征值 $e^{2\pi ik/n}$（$k$ 奇各一次，引理 1.3），故 $\Delta_\gamma$ 本征值 $2-2\cos(2\pi k/n)=4\sin^2(\pi k/n)>0$。$k$ 奇时 $1\le k\le n-1$，最小 $k=1$；乘以 $\hbar\Omega$ 后开根给 $\omega_k$。$\square$

### 定理 2.4（与经典 Maxwell 场的对应）

取 $W_{\rm trans}$ 的正交基 $e_y,e_z$ 与复结构 $J(e_y,e_z)=(-e_z,e_y)$。对每个模 $(k,\sigma)$，令经典实幅 $A_{k\sigma}(t)$ 满足
$$
\ddot A_{k\sigma}+\Omega^2\lambda_k A_{k\sigma}=0,\qquad \lambda_k=4\sin^2\frac{\pi k}{n}.
$$
定义（按有符号动量 $q_k=2\pi k/(na)$）
$$
\mathbf E_{k\sigma}(t):=-\dot A_{k\sigma}(t)\,e_\sigma,\qquad
\mathbf B_{k\sigma}(t):=\frac{\operatorname{sgn}(q_k)}{c}\,J\,\mathbf E_{k\sigma}(t),\qquad c:=\Omega a,
$$
其中 $a$ 为测地步长。则：
1. $\mathbf E\perp\mathbf B\perp\hat k$，$\lvert\mathbf B\rvert=\lvert\mathbf E\rvert/c$；
2. $\mathbf E,\mathbf B$ 满足离散波方程 $\ddot{\mathbf E}=\Omega^2\Delta_\gamma\mathbf E$（以及 $\mathbf B$ 同）；
3. 在长波极限 $k\ll n$（固定物理动量 $q=2\pi k/(na)$，$a\to0,n\to\infty$）下，它们满足无源 Maxwell 方程，误差为 $O((qa)^2)$。

*证明.* 由 $J$ 定义，$J e_y=e_z,\ J e_z=-e_y$，故 $J\perp e_\sigma$ 且 $\lvert J\mathbf E\rvert=\lvert\mathbf E\rvert$，得 (1)。(2) 是定义 $A$ 的方程乘以常数。对 (3)，取连续极限 $qa\to0$：$\omega_k=2\Omega\sin(qa/2)\approx\Omega a q=cq$，离散二阶差分 $\Delta_\gamma/a^2\to-\partial_x^2$，代入 $A$ 的波动方程得 $\partial_t^2\mathbf E-c^2\partial_x^2\mathbf E=O(a^2)$。由 $\mathbf B=c^{-1}\operatorname{sgn}(q)J\mathbf E$ 得模式级 Faraday/Ampere 关系 $\partial_t\mathbf B=-\partial_x J\mathbf E$ 与 $\partial_t\mathbf E=c^2\partial_x J\mathbf B$（对右行波即 $\partial_t\mathbf B=-\partial_x J\mathbf E$、$\partial_t\mathbf E=-c\partial_x\mathbf E$，左行波同理由符号吸收），两式组合即横向无源 Maxwell 波方程。$\square$

**说明**：定理 2.4 的离散层是在动量/模层面定义 $\mathbf E,\mathbf B$，并明确以 $Z_-$ 横向模为物理场；它替代了旧 `Maxwell.py` 中不正交的割/环耦合写法（旧写法修正 $C_{\text{cycle}}$ 后 $P_{\mathcal E}C^T=0$，无振荡，不能作波引擎）。B1 的物理场对应不依赖旧脚本。

---

## 3 B2：玻色量子化、单光子与经典波源

### 公理 B2【新增公理】

对每个物理横向模 $\alpha=(k,\sigma)$（$k$ 奇，$\sigma=y,z$），引入正则对 $q_\alpha,p_\alpha$ 与玻色算符
$$
a_\alpha=\sqrt{\frac{\omega_k}{2\hbar}}\,q_\alpha+\frac{i}{\sqrt{2\hbar\omega_k}}\,p_\alpha,\qquad
[a_\alpha,a_\beta^\dagger]=\delta_{\alpha\beta},\quad [a_\alpha,a_\beta]=0 .
$$
定义 Fock 空间 $\mathcal F=\bigotimes_\alpha\mathcal F_\alpha$，真空 $|0\rangle$ 满足 $a_\alpha|0\rangle=0$，并令
$$
H_F=\sum_\alpha\hbar\omega_\alpha\Big(a_\alpha^\dagger a_\alpha+\frac12\Big),
\qquad
N_\alpha=a_\alpha^\dagger a_\alpha .
$$
场算符按定理 2.4 的模展开量子化：
$$
\hat{\mathbf E}=\sum_\alpha i\sqrt{\frac{\hbar\omega_\alpha}{2}}\Big(a_\alpha e^{iq_\alpha x}-a_\alpha^\dagger e^{-iq_\alpha x}\Big)e_\sigma,
\qquad
\hat{\mathbf B}=\sum_\alpha \frac{\operatorname{sgn}(q_\alpha)}{c}J\,\hat{\mathbf E}_\alpha .
$$

### 定理 3.1（单光子的精确表达）

1. **载体层（L1）**：单光子 = $\mathcal H_\gamma$ 中一个模 $\alpha=(k,\sigma)$ 的一份量子：
   $$
   |1_\alpha\rangle=a_\alpha^\dagger|0\rangle,\qquad \alpha=(k,\sigma),\quad k\text{ 奇},\quad \sigma\in\{y,z\}.
   $$
   它属于 $P=-1$ 扇区，有确定奇动量 $k$ 与偏振 $\sigma$。
2. **激发数/统计**：$N=\sum_\alpha N_\alpha$ 有非负整数谱；单光子 $N=1$；多光子由对称张量积给出（玻色统计）。
3. **谱量**：
   $$
   H_F|1_\alpha\rangle=\hbar\omega_k|1_\alpha\rangle,\qquad
   \hat P|1_\alpha\rangle=\hbar q_k|1_\alpha\rangle,\qquad
   q_k=\frac{2\pi k}{na},
   $$
   其中 $\hat P$ 由平移 $S$ 的守恒动量给出。
4. **层间位置**：同一态 $|1_\alpha\rangle$ 在 L0 为"一份开态残差量子"，在 L1 为"$Z_-$ 奇扇区单量子"，在 L4 为"横向 Maxwell 模单量子"，在 L5 以 $\hbar\omega_k$ 赋予能量。

*证明.* $[N_\alpha,a_\alpha^\dagger]=a_\alpha^\dagger$ 给整数谱；$H_F$ 的本征值立即由对易子得 $\hbar\omega_k$；动量由 $S$ 本征值 $e^{2\pi ik/n}$ 的 De Broglie 读法 $q_k=2\pi k/(na)$；层间同一性由公理 B1/B2 的定义直接读出。$\square$

### 定理 3.2（相干态与经典电磁波）

对每个模取 $\alpha_\alpha\in\mathbb C$，定义相干态
$$
|\boldsymbol\alpha\rangle=\bigotimes_\alpha e^{-|\alpha_\alpha|^2/2}\sum_{n_\alpha=0}^{\infty}\frac{\alpha_\alpha^{n_\alpha}}{\sqrt{n_\alpha!}}|n_\alpha\rangle,
\qquad a_\alpha|\boldsymbol\alpha\rangle=\alpha_\alpha|\boldsymbol\alpha\rangle .
$$
则：
1. $\langle N_\alpha\rangle=|\alpha_\alpha|^2$，$\Delta N_\alpha=|\alpha_\alpha|$；总光子数期望 $\sum|\alpha|^2$。
2. $\langle\hat{\mathbf E}\rangle=\sum_\alpha i\sqrt{\hbar\omega_\alpha/2}\big(\alpha_\alpha e^{iq_\alpha x}-\alpha_\alpha^*e^{-iq_\alpha x}\big)e_\sigma$，$\langle\hat{\mathbf B}\rangle=\sum_\alpha \frac{\operatorname{sgn}(q_\alpha)}{c}J\langle\hat{\mathbf E}_\alpha\rangle$；与定理 2.4 的经典场一致（取 $A_{k\sigma}$ 的复振幅相位匹配）。
3. 相对涨落 $\Delta E/\langle E\rangle=O(1/|\alpha|)$；当 $|\boldsymbol\alpha|\to\infty$，回到经典单色电磁波叠加。
4. 能量期望 $\langle H_F\rangle=\sum_\alpha\hbar\omega_\alpha(|\alpha_\alpha|^2+\frac12)$；$\frac12$ 为零点能，与经典对应无关。

*证明.* 由 $a|\alpha\rangle=\alpha|\alpha\rangle$，逐项计算 $a^\dagger a$ 期望与方差；场算符为 $a,a^\dagger$ 线性组合，代入即得；方差相对值 $\sim|\alpha|^{-1}$ 是标准结果。$\square$

### 定理 3.3（源字典与标量 $w$ 的 no-go）

1. **模依赖源**：加入外源
   $$
   H_{\rm int}(t)=-\sum_\alpha\big(J_\alpha(t)a_\alpha^\dagger+J_\alpha^*(t)a_\alpha\big),
   \qquad J_\alpha(t)=\langle u_\alpha,\mathbf J_{\rm edge}(t)\rangle,
   $$
   其中 $\mathbf J_{\rm edge}$ 是沿边流向的电流投影到横向偏振 $e_\sigma$。则相干幅满足受迫方程
   $$
   i\hbar\dot\alpha_\alpha=\hbar\omega_\alpha\alpha_\alpha-J_\alpha(t).
   $$
   单光子发射/吸收由 $\langle 1_\alpha|H_{\rm int}|0\rangle=-J_\alpha$ 给出，且选择定则要求电流含相应奇动量 $k$ 与偏振 $\sigma$。
2. **标量 $w$ 不能作为光子源**：若只用光篇的标量通道 $w(t)$，由引理 1.4，$H_-(t)=L_-(c,0)+2w(t)I_m$，对全部奇模同时作用且与自身对易；它只产生整体相位，不产生 $|1_\alpha\rangle$ 的创生项，也不产生不同 $\alpha$ 之间的相干叠加。因此光篇"源只注入一个标量 $w$"必须重述为"背景偏置"，辐射源须由模依赖电流 $J_\alpha$ 提供。

*证明.* 1 的标准受迫谐振子：$i\hbar d\langle a\rangle/dt=\langle[a,H]\rangle$ 得方程；跃迁矩阵元 $\langle1_\alpha|a^\dagger|0\rangle=1$。2 直接由引理 1.4：$U_-(t)$ 是 $I$ 的标量相位，故任意奇扇区初态 $|\psi\rangle$ 的模占据数与模间相干不变；若初态为真空，则 $U_-(t)|0\rangle$ 仍是真空（仅差整体相位），无光子产生。$\square$

---

## 4 B3：色散、RLC、阈值与正负电子对

### 4.1 色散与能流

**推论 4.1（色散与群速）** 由定理 2.3：
$$
\omega_k=2\Omega\Big|\sin\frac{\pi k}{n}\Big|,
\qquad
q_k=\frac{2\pi k}{na},
\qquad
v_g(k)=\frac{d\omega}{dq}=\Omega a\cos\frac{\pi k}{n}=c\cos\frac{\pi k}{n}\le c,
$$
其中 $c:=\Omega a$。$k\ll n$ 时 $v_g\to c$，且 $\omega_k\approx c|q_k|$；$n\to\infty$ 下谱无隙。能流（Poynting）对应 $\langle\mathbf E\times\mathbf B\rangle\propto v_g |\langle E\rangle|^2$。

*证明.* 直接对 $\omega_k$ 求导：$d\omega_k/dk=2\Omega(\pi/n)\cos(\pi k/n)$，$dq_k/dk=2\pi/(na)$，相除得 $v_g=\Omega a\cos(\pi k/n)$；$c=\Omega a$。$\square$

### 定理 4.2（与 RLC/Fiedler 谱公式的严格同型）

设 $\lambda_k$ 为 $\Delta_\gamma$ 的本征值，$\omega_k^2=\Omega^2\lambda_k$。取
$$
\Omega^2=\frac{\kappa_V}{\kappa_I\Delta\tau^2},
$$
则
$$
\omega_k^2=\frac{\kappa_V}{\kappa_I\Delta\tau^2}\lambda_k,
$$
与《基于离散图拓扑与双向因果性对经典电动力学的基础重构》§5 的
$$
\omega^2=\frac{\kappa_V}{\kappa_I\Delta\tau^2}\lambda_1=\frac1{LC}
$$
逐字同型。特别地最低横向模 $k=1$ 的频率满足
$$
\omega_1^2=\Omega^2\cdot4\sin^2\frac{\pi}{n}=\frac1{LC}
\qquad\Longleftrightarrow\qquad
\frac{2\Omega\sin(\pi/n)}{2\pi}=\frac{1}{2\pi\sqrt{LC}} .
$$
（其中右侧 $1/\sqrt{LC}$ 由观测映射锚 $(\kappa_V,\kappa_I,\Delta\tau,L,C)$ 标定，仍是连续/工程侧输入。）

*证明.* 将 $\omega_k^2=\Omega^2\lambda_k$ 与电学篇公式并排，代入 $\Omega^2$ 的定义即得恒等式；$k=1$ 时 $\lambda_1=4\sin^2(\pi/n)$。$\square$

### 公理 B3【新增公理 / 外部输入】

1. **质量壳与尺度**：Q3 正反电子对为有质量粒子，其连续侧质量壳为
   $$
   E_\pm(\mathbf p)=\sqrt{m_e^2c^4+|\mathbf p|^2c^2},
   $$
   其中 $m_ec^2$ 的绝对值由外部质量尺度 $c_0$ 标定；$c=\Omega a$，$\hbar$ 为普朗克常数。这些量均属连续/观测映射侧（G12 外付），离散拓扑只给无量纲结构。
2. **配对顶点**：允许一个保持拓扑选择定则的有效相互作用
   $$
   H_{\rm pair}=g\sum_{\mathbf p,\mathbf q}\Big(a_{\mathbf p,\sigma}^\dagger b_{\mathbf q,-}^\dagger b_{\mathbf p-\mathbf q,+}+\text{h.c.}\Big),
   $$
   其中 $a$ 为单光子算符，$b_-,b_+$ 分别为 $e^-,e^+$ 的湮灭算符；$g\in\mathbb R$ 是外部无量纲耦合。动量守恒由求和 $\mathbf p=\mathbf q+(\mathbf p-\mathbf q)$ 显式保证。
3. **外部标定**：$c_0,\hbar,\Omega,a,g$ 由观测/实验标定；SRE 拓扑不给出它们的数值。

### 定理 4.3（配对顶点的拓扑选择定则）

$H_{\rm pair}$ 的一项 $\gamma\to e^-+e^+$ 满足 SRE 电荷与反粒子选择定则：
1. 电荷：$Q(e^-)+Q(e^+)=(-e)+(+e)=0=Q(\gamma)$；
2. 环奇偶：$\beta_1(e^-)+\beta_1(e^+)=5+5=10\equiv0\pmod 2$，故 $\deg_{\rm tot}=0$；
3. 荷共轭：$e^+=\mathcal C(e^-)$，$\sigma(e^+)=-\sigma(e^-)$，二者质量在骨架/路径计数层面严格相等；
4. 因 $Q$ 守恒，$[Q,H_{\rm pair}]=0$（在电荷可加的 Fock 张量积空间上）。

*证明.* 1–3 由电荷篇 A0–A3 与 $Q_3$ 骨架（$(8,12,5)$、$\beta_1=5$、$\mathcal C$ 翻边不改骨架与 $N$）直接得到；4：每一项产生总电荷 $(-e)+(+e)=0$ 而湮灭一个 $Q=0$ 光子，故 $H_{\rm pair}$ 与电荷算符对易。$\square$

### 定理 4.4（真空单光子不能产生正负电子对；旁观者必要性）

在公理 B3 的相对论质量壳下，一个真空中传播的单光子（四动量 $P_\gamma$ 满足 $P_\gamma^2=0$）不能衰变为一对有质量 $e^-e^+$（总四动量 $P_{\rm pair}$ 满足 $P_{\rm pair}^2\ge4m_e^2c^2>0$）。因此单光子配对必须伴随第三体（核/外场）或与第二光子共同提供时间/反冲动量；双光子 $\gamma\gamma\to e^+e^-$ 只需满足 $s=P_{\gamma\gamma}^2\ge4m_e^2c^2$，阈值 $E_\gamma\ge m_ec^2$（对撞系）。

*证明.* 四动量守恒若成立则 $P_{\rm pair}=P_\gamma$，两边不变质量平方相等；左 $=0$，右 $\ge(2m_ec)^2>0$（Cauchy–Schwarz：两个正质量壳四动量之和的内积 $\ge(2m_ec)^2$），矛盾。$\square$

**说明**：本定理的"相对论质量壳"属于公理 B3 的连续侧输入；SRE 自身的离散图没有推出洛伦兹质量壳，故本定理是 B1–B3 扩展模型内的严格结论，不能反过来说"已从 SRE 公理导出动量守恒"。

### 定理 4.5（阈值能标的尺度不可导出性）

记 $\rho:=2m_ec^2/(\hbar\Omega)$。在保持全部离散拓扑数据（$M_n$、$P,S,D,Z$、占据数、$k,\sigma$ 选择定则）不变的条件下，可任意缩放外部尺度 $\Omega\mapsto s\Omega$（同时 $c=\Omega a$ 与质量尺度作相应单位变换），则 $\rho\mapsto\rho/s$；因此任何仅由离散拓扑数据给出的无量纲函数都不能固定 $\rho$，从而不能固定有量纲阈值 $2m_ec^2=1.022\ \mathrm{MeV}$。

*证明.* 离散模型只依赖 $S$ 的本征值、$k$ 的奇偶、$Z_-$ 的维数与 $\beta_1$ 奇偶；这些在 $\Omega$ 缩放与重新标定单位下全不变。阈值条件 $E_\gamma\ge2m_ec^2$ 写成无量纲形式为
$$
\frac{\hbar\omega_k}{2m_ec^2}\ge1
\quad\Longleftrightarrow\quad
\frac{\omega_k/\Omega}{\rho}\ge1,
$$
左端 $\omega_k/\Omega=2|\sin(\pi k/n)|$ 由离散数据固定，右端分母 $\rho$ 是自由外部标定。故除非外部给定 $\rho$（或等价 $c_0,\hbar,\Omega$），阈值不可确定。$\square$

**结论（B3）**：在 B1–B3 下，色散、群速、与 RLC 的公式同型、配对顶点的电荷/质量选择定则、真空单光子禁戒以及双光子阈值条件都可严格证明；但阈值数值 $1.022\ \mathrm{MeV}$、耦合 $g$ 和反应率必须由外部标定，不能由现有 SRE 拓扑数据导出。

---

## 5 补全后的层间对照总表

| 层次 | 对象/表达式 | 单光子的严格表达 | 电磁波对应 |
|---|---|---|---|
| **L0 本体残差** | $\Psi_{\text{light}}=\ker\partial_{\text{mutual}}$ | 一份开态残差量子（B1 中具体化为 $Z_-$ 单量子） | 同一残差场的传播投影 |
| **L1 Möbius/奇扇区** | $M_n$，$P=S^{n/2}$，$Z_-$，$P=-1$ | $|1_{k\sigma}\rangle=a_{k\sigma}^\dagger|0\rangle$，$k$ 奇，$\sigma=y,z$；$P=-1$ | 模 $k$ 对应频率 $\omega_k$；双偏振来自 $\mathbb R^3$ 横向补 |
| **L2 档位/同调** | 光 $\mathbb Z_2$、质量 $\mathbb Z_3$；$\delta_A$ | 单光子携带 $\mathbb Z_2$ 奇档、$\deg=0$、无 $c_0$ 质量项 | 连续 $U(1)$ 相位/能量标度由外部映射锚进入 |
| **L3 闭→开/账本** | 一次闭→开发光；$\Delta E=\Delta\beta_1=-1$ | 一次基本跃迁的残差量子；源为 $J_k$（不是 $w$） | 化学/核光源只差账本层级 |
| **L4 离散 Maxwell** | $E_-=C_-\oplus Z_-$；$E/B$ 模展开（定理 2.4） | 横向模单量子；$E\perp B\perp k$，$\lvert B\rvert=\lvert E\rvert/c$；规范纵向 $C_-$ 商掉 | 经典相干态 $|\boldsymbol\alpha\rangle$ 给出单色横向波；双偏振 $y,z$ |
| **L5 连续/SI** | $\omega_k=2\Omega|\sin(\pi k/n)|$；$c=\Omega a$；RLC 同型 | $E=\hbar\omega_k,\ p=\hbar q_k$；可见/射电/γ 仅外部频率窗口 | 连续极限 $\omega=c|q|$；无源 Maxwell；频率波段是外部字典 |

---

## 6 自洽性与不能越过的边界

1. **能严格闭合的部分**：在 B1–B3 下，单光子定义 $\to$ 双偏振 $\to$ 经典波/相干态 $\to$ 色散与 RLC $\to$ 电荷/质量选择定则 $\to$ 真空禁戒/双光子阈值，前后无矛盾；并且上一稿的 no-go 全部保留为"为什么需要 B1–B3"。
2. **不能声称的部分**：
   - 不能把 B1–B3 说成由 SRE-v1.6 原公理推出（无隙色散、双偏振、动量/质量壳均需外部/连续侧输入）；
   - 不能从离散拓扑导出 $1.022\ \mathrm{MeV}$、$g$、反应截面或 $e^+/e^-$ 产生概率；
   - 不能继续使用旧 `Maxwell.py` 作为上述波方程的来源：它修正环基后虽然 $CD=0$、投影正交，但 $P_{\mathcal E}C^T=0$，动力学无振荡；本稿的 $H_\gamma$ 是显式新定义的横向波算符，不是旧脚本的直接输出；
   - 不能把"$\mathbb Z_2$ 两相位 $\{0,\pi\}$"直接当作两个偏振：本稿两偏振来自三维矢量纤维的横向正交补，与 $\mathbb Z_2$ 标量档是两个结构。
3. **若要继续推进为正式论文**：建议按三篇/三节结构撰写：①"横向载体与 $V_-\cong Z_-$ 定理"；②"单光子 Fock 态与模依赖源"；③"色散/RLC 同型与阈值不可导出性 + 配对顶点选择定则"，并把 B1–B3 作为显式"桥接公理"列在正文开头而不是隐藏在推导里。

---

## 附录 数值核对（模型内部）

1. $M_n$（$n=6,8,10,60$）：$\dim V_\pm=m$，$\dim E_+=m$、$\dim E_-=2m$，$\dim C_-=m$、$\dim Z_-=m$、$\dim Z_+=1$；$Z_-$ 上 $S$ 的动量标签为全部奇 $k$（$n=60$：$k=1,3,\dots,59$ 共 30 个）。
2. $\Delta_\gamma$ 在 $Z_-$ 上本征值 $4\sin^2(\pi k/n)$（$k$ 奇各一次）；$n=60$ 时 $\omega_{\min}/\Omega=2\sin(\pi/60)=0.104672$，最大 $\omega<\;2\Omega$；连续极限 $v_g=\Omega a\cos(\pi k/n)\to c$。
3. 规范商：$E_-=C_-\oplus Z_-$ 在 $n=6,8,10,60$ 均数值验证；$V_-\to C_-$ 的 $B^T$ 秩为 $m$。
4. 旧 `Maxwell.py` 修正环基后：$C_{\text{cycle}}D_{\text{edge}}=0$（max $0$）、$P_{\mathcal E}+P_{\mathcal F}=I$、$P_{\mathcal E}P_{\mathcal F}\approx0$，但 $P_{\mathcal E}C_{\text{cycle}}^T\approx2.6\times10^{-16}$，线性化全谱 $\lvert\lambda\rvert=1$（无振荡）；因此本稿采用公理 B1 的 $H_\gamma$，不是旧脚本动力学。
5. 质量/电荷选择定则：$Q_3$ 的 $\beta_1=5$（奇），两 $Q_3$ 并合 $\beta_1=10$（偶），$\deg=0$；$\mathcal C$ 翻 3/12 条边给出非平凡 holonomy 类，同时保持 $V,E,\beta_1,N$ → $m(e^+)=m(e^-)$（模型内骨架/路径计数口径）。

---

**一句话结论：** 在显式新增 B1（$E_-/C_-\cong Z_-$ 横向载体 + 三维矢量纤维取横向二维偏振）、B2（横向模的玻色 Fock 量子化与电流源）、B3（外部质量壳/能标标定与配对顶点）后，单光子、电磁波、色散/RLC 与正负电子对可以在同一个有限维模型中严格、逐层对应；但原 SRE 公理本身不能推出这三条桥接，阈值 $1.022\ \mathrm{MeV}$ 与耦合 $g$ 仍只能外部给定。
