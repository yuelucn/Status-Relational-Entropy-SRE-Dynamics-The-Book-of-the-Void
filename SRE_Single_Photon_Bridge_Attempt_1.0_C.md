# SRE 单光子—电磁波三层桥接的严格化尝试：可证部分、否证结果与最小修补

版本：1.0（讨论稿 / 形式化审查）
日期：2026-12-28

> 性质声明：本文按"尝试补齐三个缺口并严格证明"的要求执行。结论分为三类并明确标记：
> **【定理】**＝在本文列出的定义下给出证明；
> **【否证/障碍】**＝由现有定义推出的否定性结论（反例或不可行证明）；
> **【新增公理】**＝现有 SRE 公理推不出、必须显式补入的桥接前提。
> 本稿不修改既有正文，也不把新增公理伪装成既有结论。

---

## 摘要

上次讨论留下三个待补桥接：（1）$P=-1$ 奇扇区与 Maxwell 横向/辐射子空间的投影对应；（2）经典 Maxwell 场到玻色 Fock 空间的量子化字典，以及标量源 $w$ 的定位；（3）同一色散/能流与阈值 $2m_ec^2$ 的对齐。本文逐一尝试严格化，结果如下：

1. **桥 1（载体—横向投影）**：【定理】在带定向的 Möbius 阶梯 $M_n$（$n=2m$）上，边空间奇扇区恰好分解为
   $$
   E_-=\mathrm{cut}_-\oplus\mathrm{cycle}_-,\qquad \dim\mathrm{cut}_-=\dim\mathrm{cycle}_-=m ,
   $$
   且顶点奇扇区与横向环扇区作为 $\langle S,P\rangle$ 模同构：$V_-\cong\mathrm{cycle}_-$（每个奇动量 $k$ 各出现一次）。因此"奇残差量子"可以严格对应到 $\mathrm{cycle}_-$ 的横向模；但**不能说整个 $P=-1$ 边扇区就是横向的**——其中一半是纵向/规范部分 $\mathrm{cut}_-$，必须商掉。【否证/障碍】`Maxwell.py` 的 `C_cycle` 现已修正为 `D_edge` 的真环基（$C_{\text{cycle}}D_{\text{edge}}=0$、$P_{\mathcal E}\perp P_{\mathcal F}$），但这使 $P_{\mathcal E}C_{\text{cycle}}^T=0$，线性化更新无振荡（$\lvert\lambda\rvert=1$），仍不是自伴 Maxwell 波引擎。
2. **桥 2（量子化与源）**：【定理】$w$ 扰动在奇扇区恒等于标量：$L(c,w)=L(c,0)+2w\Pi_-$，$[L,\partial_wL]=0$；任意标量 $w(t)$ 在奇扇区只产生整体相位，不产生模间跃迁或粒子产生。因此现有"源只注入标量 $w$"**不能**定义单光子或相干电磁波源；它只是背景偏置（类似化学势）。【新增公理 Q】在显式引入每个横向模的玻色对易关系后，单光子 $|1_k\rangle$、相干态 $|\alpha_k\rangle$ 与经典波对应可严格证明；但源的驱动项必须是模依赖的电流投影 $J_k=\langle u_k,J_{\text{edge}}\rangle$，不能是标量 $w$。
3. **桥 3（色散与阈值）**：【定理】若把 $M_n$ 的顶点图拉普拉斯当作光子哈密顿量，奇扇区谱为 $\mu_k=2c(1-\cos\frac{2\pi k}{n})+2w$（$k$ 奇），存在质量隙 $\ge 2w>0$（$n=60,c=w=1$ 时 $\mu_{\min}=2.010956$），不能给出无质量线性色散；偶扇区虽无隙但被光篇称为电子扇区，标签冲突。【新增公理 W】在 $\mathrm{cycle}_-$ 上显式取横向波算符 $H_\gamma=\hbar\Omega\sqrt{\Delta_\gamma}$（$\Delta_\gamma=2I-S-S^{-1}$），可得严格谱 $\omega_k=\Omega\cdot2|\sin(\pi k/n)|$，$k$ 奇，连续极限 $\omega=c|q|$ 且与 RLC 的 Fiedler 谱公式可对接；但绝对频率尺度 $\Omega$（或 $c,\Delta\ell$）是外部输入。【否证/障碍】阈值 $2m_ec^2=1.022\ \mathrm{MeV}$ 不可能由现有离散拓扑数据导出：能量可整体缩放而拓扑/邻接数据不变，任何有量纲阈值必须由外部标度 $c_0,\hbar\Omega$ 标定；这符合 G12，但意味着"严格证明阈值"在当前公理内不可能完成。

**总判定：** 三个缺口不能全部由现有 SRE 公理闭合。能严格证明的是：①$V_-\cong\mathrm{cycle}_-$ 的模对应与 $E_-$ 的纵横分解；②$w$ 标量源不能产生光子的 no-go；③现有 $M_n$ 图拉普拉斯奇扇区有隙、修正环基后的 Maxwell.py 线性化无振荡而非自伴波引擎；④在显式新增公理 Q 与 W 后，单光子 Fock 态、相干电磁波、无隙色散与 RLC 对应可条件性闭合。阈值与 $c_0$ 仍是不可消除的外部输入。

---

## 1 公共记号与基本对象

### 1.1 带定向的 Möbius 阶梯

设 $n=2m$ 为偶数。$M_n$ 的顶点集 $V=\{0,\dots,n-1\}$，边为：

- 环边 $R_i=(i\to i+1\bmod n)$，$i=0,\dots,n-1$（$n$ 条，带方向）；
- 横档边 $T_j=(j\to j+m)$，$j=0,\dots,m-1$（$m$ 条，带方向）。

共 $E=3m$ 条边。定义循环移位 $S:i\mapsto i+1\bmod n$ 与对合 $P:=S^m$，$P^2=I$。

权拉普拉斯：
$$
L(c,w)=cL_{\mathrm{ring}}+wL_{\mathrm{rung}},
$$
其中 $L_{\mathrm{ring}}$ 为环边图拉普拉斯，$L_{\mathrm{rung}}$ 为横档边图拉普拉斯。

**注意定向**：$P T_j=(j+m\to j)=-T_j$。若忽略方向（把无向边当基），会得到错误的 $P$ 奇偶维数；下文全部用带定向的边空间。

### 1.2 链复形与分解

定义边—顶点关联矩阵 $B:\mathbb R^E\to\mathbb R^V$（$V\times E$），$B e_{(i\to j)}=e_j-e_i$。记
$$
Z:=\ker B\quad(\text{环空间}),\qquad C:=(\ker B)^\perp=\operatorname{im}B^T\quad(\text{割空间}).
$$
有 $\mathbb R^E=C\oplus Z$，$\dim Z=\beta_1=E-V+1=m+1$，$\dim C=V-1=2m-1$。

光篇离散 Maxwell 引擎的两个投影写作：
$$
P_{\mathcal E}=P_C\quad(\text{割/纵向投影}),\qquad P_{\mathcal F}=P_Z\quad(\text{环/横向投影}),
$$
并令
$$
E_S=P_{\mathcal E}\Psi_{\text{light}},\qquad B_{S+1/2}=P_{\mathcal F}\Psi_{\text{light}} .
$$

### 1.3 待桥接的三层

- **L2 档位层**：光＝$\mathbb Z_2$（$U(1)$ 的 2 阶子群），质量＝$\mathbb Z_3$；载体对合 $P=S^{n/2}$ 的奇本征空间称光子扇区。
- **L4 离散 Maxwell 层**：$E/B$ 链投影、离散 Faraday–Ampère、$P_{\mathcal E}$ 锁规范。
- **L5 连续层**：连续极限、$c_e$、RLC、$\hbar\omega$ 与 SI 映射锚。

---

## 2 桥 1：奇 $P$ 扇区与横向 Maxwell 子空间

### 定理 1.1（顶点谱与 $P$ 本征值）

在 $M_n$ 上，复 Fourier 向量 $u_k(i)=e^{2\pi i k i/n}$（$k=0,\dots,n-1$）满足
$$
P u_k=S^m u_k=e^{\pi i k}u_k=(-1)^k u_k,
$$
$$
L(c,w)u_k=\left[2c\left(1-\cos\frac{2\pi k}{n}\right)+2w\,\mathbf 1_{k\ \mathrm{odd}}\right]u_k .
$$
因此顶点空间分解为 $V=V_+\oplus V_-$：
- $V_+$：$k$ 偶，共 $m$ 个复模（实维数 $m$，含常值零模 $k=0$）；
- $V_-$：$k$ 奇，共 $m$ 个复模（实维数 $m$，无零模，最低特征值 $\mu_{\min}=2c(1-\cos\frac{2\pi}{n})+2w$）。

*证明.* 环边作用给 $2c(1-\cos\frac{2\pi k}{n})$；横档边把 $i$ 连到 $i+m$，对 $u_k$ 有 $u_k(i+m)=(-1)^k u_k(i)$，故 $L_{\mathrm{rung}}$ 的特征值为 $w(1-(-1)^k)$，即 $2w$（$k$ 奇）或 $0$（$k$ 偶）。$\square$

### 定理 1.2（边、割、环空间的 $P$ 分解）

$P$ 在带定向边空间上满足
$$
P R_i=R_{i+m},\qquad P T_j=-T_j .
$$
于是：
$$
\dim E_+=m,\quad \dim E_-=2m;\qquad
\dim C_+=m-1,\quad \dim C_-=m;\qquad
\dim Z_+=1,\quad \dim Z_-=m .
$$
并且
$$
E_-=C_-\oplus Z_-,\qquad \dim C_-=\dim Z_-=m .
$$

*证明.* 环边在 $P$ 下分成 $m$ 对 $\{R_i,R_{i+m}\}$，每对给出一个 $+$ 与一个 $-$；横档边 $T_j$ 被 $P$ 映到自身且反向，故全部属于 $E_-$。所以 $\dim E_+=m,\ E_-=2m$。

割空间 $C\cong V/\mathbb R\mathbf 1$（由 $B^T$ 同构）。因 $P\mathbf 1=\mathbf 1$ 属 $V_+$，故 $\dim C_+=\dim(V_+/\mathbf 1)=m-1$，$\dim C_-=\dim V_-=m$。

环空间 $Z=(\text{割})^\perp$ 同样 $P$-不变，故
$$
\dim Z_+=\dim E_+-\dim C_+=m-(m-1)=1,\qquad
\dim Z_-=\dim E_--\dim C_-=2m-m=m .
$$
$\square$

**读法.** $P=-1$ 的边扇区 $E_-$ 不是"全横向"，而是**纵向（梯度/规范）$C_-$ 与横向（环/辐射候选）$Z_-$ 的直和，各占一半**。要定义光子的一粒子空间，必须取 $Z_-$ 并商掉 $C_-$；直接说"奇扇区＝横向"是不准确的。

### 定理 1.3（$V_-\cong Z_-$ 的 $\langle S,P\rangle$-模同构）

在复化后，$S$ 在 $V_-$ 上的本征值为 $\{e^{2\pi i k/n}:k\ \text{奇}\}$，每个恰一次；$S$ 在 $Z_-$ 上也是同一组本征值，每个恰一次。故存在实线性同构
$$
J:V_-\xrightarrow{\ \sim\ }Z_-,\qquad JS=SJ,\quad JP=PJ,
$$
且 $J$ 在每个动量对 $\{k,n-k\}$ 上仅差一个复相位（即偏振/规范约定），除此之外唯一。

*证明.* 对顶点：$u_k$（$k$ 奇）给出 $S$ 特征值 $e^{2\pi ik/n}$，共 $m$ 个。对边空间：环边 Fourier 模在每个 $k=0,\dots,n-1$ 上各出现一次；横档边在 $S$ 下按 $j\mapsto j+1\bmod m$ 平移，但 $S^mT_j=-T_j$，故其 $S$-本征模只落在 $k$ 奇（因 $e^{\pi ik}=-1$），每个奇 $k$ 一次。于是 $E_-$ 中每个奇 $k$ 的重数为 2。割空间 $C\cong V/\mathbf 1$ 在每个 $k\ne0$ 上各一次，故 $C_-$ 在奇 $k$ 上每个恰一次。相减得 $Z_-$ 在奇 $k$ 上每个恰一次。两边 $S$-特征标相同，故作为实 $S$-模同构；$P=S^m$ 为 $S$ 的多项式，自动保持。每个复特征空间一维，故同构只差非零复标量，实结构下即每对共轭模一个相位。$\square$

**结论（桥 1 的可证部分）.** 单光子的一粒子载体应定义为
$$
\mathcal H_\gamma:=Z_-\quad(\text{或再张量一个横向偏振纤维，见 §4.3}),
$$
而不是整个 $E_-$ 或 $V_-$。载体层到横向场的对应有严格线性代数根据：$V_-$ 与 $Z_-$ 作为 $\langle S,P\rangle$-模同构。纵向部分 $C_-$ 是规范/库仑部分，必须在物理态中商掉。

### 障碍 1.4（`Maxwell.py` 环基已修正；引擎仍不是 Maxwell 波引擎）

`5-Appendixs/SRE_Light_Origin_Paper/code/Maxwell.py`（与 `Rigorous_Reconstruction_of_Maxwell/Maxwell.py` 同步）原先的 `C_cycle` 不是 `D_edge` 的环基（$C_{\text{cycle}}D_{\text{edge}}\ne0$）。本次已将其替换为由 `D_edge` 的 BFS 生成树得到的基本环基并验证：

- $D_{\text{edge}}$ 为 $12\times8$、$\mathrm{rank}=7$；新的 $C_{\text{cycle}}$ 为 $5\times12$、$\mathrm{rank}=5$；
- 环条件 $C_{\text{cycle}}D_{\text{edge}}=0$（实测 $\max\lvert C_{\text{cycle}}D_{\text{edge}}\rvert=0$）；
- $P_{\mathcal E},P_{\mathcal F}$ 严格正交：$\lVert P_{\mathcal E}+P_{\mathcal F}-I\rVert\approx5\times10^{-15}$，$\lVert P_{\mathcal E}P_{\mathcal F}\rVert\approx2\times10^{-16}$。

但修正后暴露下一个结构事实：

- 由于 $P_{\mathcal E}$ 投影到割空间、$C_{\text{cycle}}^T$ 落在环空间，严格有 $P_{\mathcal E}C_{\text{cycle}}^T=0$（实测 $\approx2.6\times10^{-16}$）。因此线性化更新中电场反馈项 $P_{\mathcal E}C_{\text{cycle}}^T B$ 恒为零：无阻尼时 $E$ 不变、$B$ 线性积累，全部特征值 $\lvert\lambda\rvert=1$ 但并无振荡；加阻尼后 $\lvert\lambda\rvert\le1$。它是同调记账程序，不是自伴/振荡的 Maxwell 波生成元；
- 引擎作用在 $8$ 节点 $12$ 边图（$\beta_1=5$），不是光载体的 $M_n$（例如 $n=60,\beta_1=31$），两者之间没有给出图同构或模态映射。

**判定**：修正环基只解决了"$C$ 是否为环基"的问题；要成为 Maxwell 波引擎，还需在严格 Hodge 分解下引入非平凡动力（如给图补 2-胞腔/对偶图并定义自伴波算符），不能沿用当前把 $B$ 当环坐标、再与正交割投影耦合的写法。另需注意：`_sre_light_origin_paper_check.py` 与 `_sre_light_mass_correspondence.py` 内仍嵌有旧 `C_cycle` 副本，尚未同步。

### 缺失 1.5（算子级波传播仍未证明）

即使有 $V_-\cong Z_-$，图上的 1-阶 Hodge 拉普拉斯（无 2-胞腔）在环空间 $Z$ 上为零（环是调和零模），因此 $Z_-$ 上**没有内禀的非零动力学**。要得到传播的横向波，必须二选一：
- 给图补 2-胞腔/对偶图，使余闭（coexact）部分有非零上拉普拉斯；或
- 显式定义 $Z_-$ 上的波算符（见 §4.3 的公理 W）。

这一点是从现有 Möbius 载体推到 Maxwell 波的必要新增结构。

---

## 3 桥 2：Fock 量子化与源字典

### 定理 2.1（$w$ 扰动是奇扇区标量）

在顶点空间上，
$$
L_{\mathrm{rung}}=2\Pi_-,
$$
其中 $\Pi_-=\frac12(I-P)$ 是到 $V_-$ 的投影。因此
$$
L(c,w)=L(c,0)+2w\Pi_-,\qquad
\frac{\partial L}{\partial w}=2\Pi_-,\qquad
[L(c,w),\Pi_-]=0 .
$$
若 $w=w(t)$ 随时间变化，则 $H(t)=L(c,w(t))$ 在 $V_-$ 上为
$$
H_- (t)=L_- (c,0)+2w(t)I_m,
$$
不同时刻的 $H_-(t)$ 彼此对易，演化算符为
$$
U_-(t)=\exp\!\left[-\frac{i}{\hbar}\left(L_-(c,0)\,t+2\int_0^t w(s)\,ds\right)\right],
$$
只是对**所有奇模同时**乘一个整体相位。它不改变各奇模之间的占据数，也不产生不同奇模之间的跃迁。

*证明.* $L_{\mathrm{rung}}u_k=w(1-(-1)^k)u_k$：$k$ 奇为 $2w$，$k$ 偶为 $0$，即 $L_{\mathrm{rung}}=2w\Pi_-$。其余由 $[L_-,I]=0$ 直接得到。$\square$

### 推论 2.2（$w$ 不能作为单光子/相干源）

1. 若把奇扇区按通常方式量子化为谐振子，则 $w$ 只把每个奇模频率整体平移 $2\delta w$（光篇表 12 的实测正是这个）；它不改变占据数 $n_k$，也没有模选择驱动。
2. 因此"源只注入一个标量 $w$"不能等同于"单光子态"或"经典电磁波相干振幅"。$w$ 的角色是**载体的背景偏置/化学势型参数**，不是电磁源。
3. 光篇原文"在光侧，源不可见；只可闻其声（振幅）"若指"辐射振幅"，则与定理 2.1 冲突；若指"载体谱整体平移的量"，则一致。需要作者在语义上二选一并修订。

### 公理 Q（玻色量子化字典：新增）

取任一自伴、非负、在横向空间 $\mathcal H_\gamma$（如 $Z_-$ 张量偏振纤维）上有离散谱的波算符 $H_\gamma$，本征基 $\{u_\alpha\}$，本征频率 $\omega_\alpha>0$（$\alpha=(k,\text{pol})$）。定义：
- 玻色产生/湮灭算符：$[a_\alpha,a_\beta^\dagger]=\delta_{\alpha\beta}$，其余对易为零；
- 场哈密顿量：$H=\sum_\alpha\hbar\omega_\alpha(a_\alpha^\dagger a_\alpha+\frac12)$；
- 横向场算符：$\hat{\mathbf E},\hat{\mathbf B}$ 由 $u_\alpha$ 与偏振向量 $\boldsymbol\epsilon_\alpha$ 的模展开给出，并强制 $\mathbf k\cdot\boldsymbol\epsilon_\alpha=0$、$\hat{\mathbf B}=\hat{\mathbf k}\times\hat{\mathbf E}/c$（离散侧用相应的 $Z_-$ 投影定义）；
- **单光子态**：$|1_\alpha\rangle=a_\alpha^\dagger|0\rangle$，总占据数 $N=\sum_\alpha a_\alpha^\dagger a_\alpha=1$；
- **经典电磁波**：相干态 $|\boldsymbol\alpha\rangle=\bigotimes_\alpha|\alpha_\alpha\rangle$，$a_\alpha|\boldsymbol\alpha\rangle=\alpha_\alpha|\boldsymbol\alpha\rangle$，$|\alpha_\alpha|\gg1$。

**命题 2.3（量子化字典的内部一致性）.** 在公理 Q 下：

1. $N$ 的本征值为非负整数；单光子是 $N=1$ 的本征态；多光子态由 $a_\alpha^\dagger$ 的对称多项式张成（玻色统计自动成立）。
2. 对相干态，$\langle N_\alpha\rangle=|\alpha_\alpha|^2$，且 $\langle\hat{\mathbf E}\rangle_{\boldsymbol\alpha}=\sum_\alpha\sqrt{\hbar\omega_\alpha/2}\,(\alpha_\alpha u_\alpha\boldsymbol\epsilon_\alpha+\text{c.c.})$ 正是经典横向 Maxwell 模的复振幅叠加；$|\alpha_\alpha|\to\infty$ 时相对量子涨落 $\Delta E/\langle E\rangle\to0$，回到经典单色电磁波。
3. 单光子态能量 $E_\alpha=\hbar\omega_\alpha$，动量 $p_\alpha=\hbar k$（动量由平移 $S$ 的量子数 $k$ 定义，见 §4.3）。

*证明.* 前两条为标准谐振子代数：$[N_\alpha,a_\alpha^\dagger]=a_\alpha^\dagger$ 给整数谱；相干态满足 $a|\alpha\rangle=\alpha|\alpha\rangle$，故 $\langle a^\dagger a\rangle=|\alpha|^2$，场期望即模展开；方差/均值 $\sim|\alpha|^{-1}\to0$。第三条是 $H$ 的本征值定义与 $S$ 本征值 $e^{2\pi i k/n}$ 的 De Broglie 读法。$\square$

### 公理 Q 下的源字典（修补现有 $w$ 源）

若要在该字典中描述发光/吸收，需加入模依赖的外源，而不是标量 $w$：
$$
H_{\text{int}}(t)=-\sum_\alpha\left(J_\alpha(t)a_\alpha^\dagger+J_\alpha^*(t)a_\alpha\right),\qquad
J_\alpha(t)=\langle u_\alpha,\mathbf J_{\text{edge}}(t)\rangle .
$$
此时相干幅满足受迫振子方程
$$
i\hbar\dot\alpha_\alpha=\hbar\omega_\alpha\alpha_\alpha-J_\alpha(t),
$$
经典 Maxwell 波由 $\mathbf J_{\text{edge}}$ 的横向投影驱动；单光子吸收/发射由 $J_\alpha$ 的矩阵元控制。由定理 2.1，标量 $w$ 给出的 $J_\alpha$ 对所有奇 $\alpha$ 相同且与 $u_\alpha$ 无关，不能产生模间相干或单模单光子；因此 $w$ 源假设必须让位于边缘电流源（或至少补充模依赖）：$w$ 只能充当背景偏置，不能充当辐射振幅。

---

## 4 桥 3：色散、能量账本与阈值

### 定理 3.1（奇扇区图拉普拉斯有隙）

由定理 1.1，$V_-$ 上的谱为
$$
\mu_k=2c\left(1-\cos\frac{2\pi k}{n}\right)+2w,\qquad k\ \text{奇},
$$
其最小值为
$$
\mu_{\min}=2c\left(1-\cos\frac{2\pi}{n}\right)+2w\ \xrightarrow[n\to\infty]{}\ 2w .
$$
当 $w>0$ 时 $\mu_{\min}\ge2w>0$；$n=60,c=w=1$ 时 $\mu_{\min}=2.010956$。

若把光子的单粒子哈密顿量取为 $H=\hbar\Omega\sqrt{L}$，则奇扇区最低频率为 $\Omega\sqrt{2w}>0$，无质量线性色散不成立；只有偶扇区（$k$ 偶）含零模或小 $k$ 时 $\mu_k\approx(2\pi k/n)^2\to0$，但偶扇区在光篇中被命名为电子扇区。**标签与无隙性冲突。**

### 推论 3.2（"无质量"的两种含义不能混用）

光篇"光无质量"的形式依据是：光载体对合 $P$ 的谱恒为 $\{\pm1\}$、谱均值 $\equiv0$、无加性标度（命题 8/表 16）。这是**载体对称性**的陈述，不是**哈密顿量无色散隙**的陈述。若把单光子等同于 $M_n$ 图拉普拉斯的奇扇区量子，则后者有隙；若要无质量，则必须另行指定无隙波算符（公理 W），而不能同时说"由 $P$ 直接得无隙色散"。

### 障碍 3.3（现有 Maxwell 引擎无稳定色散）

同障碍 1.4：修正 `C_cycle` 后 $C_{\text{cycle}}D_{\text{edge}}=0$ 且 $P_{\mathcal E}\perp P_{\mathcal F}$，但这使 $P_{\mathcal E}C_{\text{cycle}}^T=0$，线性化更新全部特征值 $\lvert\lambda\rvert=1$（无振荡，$B$ 仅线性积累），含阻尼后收缩；它不是自伴/振荡的 Maxwell 波生成元，仍不能用于定义 $\omega=ck$ 或实频率谱。必须重建（补 2-胞腔/对偶图的 Hodge 链复形 + 自伴波算符）后才能谈色散。

### 公理 W（最小无隙横向波算符：新增）

在 $Z_-$ 上定义平移波算符（限制于环边/边空间的平移拉普拉斯）
$$
\Delta_\gamma:=2I-S-S^{-1}\big|_{Z_-},
\qquad
H_\gamma:=\hbar\Omega\,\sqrt{\Delta_\gamma}\quad(\Omega>0\ \text{为外部频率尺度}) .
$$

**命题 3.4（谱、连续极限与 RLC 对接）.** $\Delta_\gamma$ 在 $Z_-$ 上自伴、正定；其本征值（按动量 $k$ 奇）为
$$
\lambda_k=4\sin^2\frac{\pi k}{n},\qquad
\omega_k=\Omega\cdot2\left|\sin\frac{\pi k}{n}\right|,\qquad k\ \text{奇}.
$$
最低 $\omega_1=2\Omega\sin(\pi/n)\sim2\pi\Omega/n\to0$（$n\to\infty$），所以**无隙**；固定物动量 $q=2\pi k/(na)$（$a$ 为测地步长）时，小 $q$ 下
$$
\omega_k\approx \Omega a\,|q|,\qquad c:=\Omega a .
$$
选 $\Omega=c/a$ 即得 $\omega=c|q|$。这正是与连续波动方程 $\partial_t^2\Psi=c^2\nabla^2\Psi$ 的色散对应；在有限图上，最低模 $\omega_1$ 与图拉普拉斯 Fiedler 值 $\lambda_1$ 满足 $\omega_1^2=4\Omega^2\sin^2(\pi/n)$，与《经典电动力学重构》§5 的 $\omega^2=(\kappa_V/(\kappa_I\Delta\tau^2))\lambda_1=1/(LC)$ 在选定映射锚后同型（$\kappa_V,\kappa_I,\Delta\tau,C,L$ 均为外部/工程层量）。

*证明.* $S$ 在 $Z_-$ 上的本征值为 $e^{2\pi ik/n}$（$k$ 奇，各一次，定理 1.3）；$\Delta_\gamma$ 本征值 $2-2\cos(2\pi k/n)=4\sin^2(\pi k/n)$。自伴性来自 $S$ 为正交变换；正定性因 $k$ 奇不含 $k=0$（有限 $n$ 时 $\lambda_k>0$）。连续极限见上式；RLC 对照直接代入《经典电动力学重构》的谱恒等式。$\square$

**两偏振的补法（同属公理 W）.** $Z_-$ 是标量空间；要得到光子两个横向偏振，需张量一个 3 维偏振纤维 $\mathbb R^3$，并按动量 $\mathbf k$ 取横向约束 $\mathbf k\cdot\boldsymbol\epsilon=0$，留下 2 维横向偏振；于是 $\mathcal H_\gamma=Z_-\otimes\{\text{横向偏振}\}$，每个 $k$ 有 2 个偏振自由度。此 3 维纤维来自连续侧 3 维空间/矢量势假设，不能从标量 $M_n$ 自动导出。反对称双片自旋 $1/2\otimes1/2\to1$ 的候选解释仍为启发式，未列入定理。

### 定理 3.5（阈值不可由离散拓扑导出的尺度障碍）

设任一由离散图数据决定的量子系统具有能量标度 $\varepsilon_0$（由 $\hbar\Omega$ 或质量尺度 $c_0$ 给出）。把全部能量本征值整体乘以任意 $s>0$ 只改变时间/能量单位，不改变任何邻接、同调、$P$ 奇偶、$\beta_1$、$\sigma$ 与占据数；而阈值条件 $E_\gamma\ge 2m_ec^2$ 在缩放后变为 $sE_\gamma\ge 2s\,m_ec^2$ 或需相应改变 $s$。故若没有外部标定，无量纲拓扑数据无法固定有量纲阈值 $1.022\ \mathrm{MeV}$，甚至无法固定比值 $2m_ec^2/(\hbar\Omega)$。

*证明.* 模型离散方程只含无量纲矩阵 $L,D,C$；将 $H\mapsto sH$ 后所有概率幅/谱权重不变，仅能量/频率读数乘 $s$。任何从离散数据到有量纲阈值的映射都必须选单位/标度，属外部输入（G12）。此外，$Z_2$ 光档与 $Z_3$ 质量档之间没有导出的耦合算符，因此即使尺度已定，配对矩阵元/分支也尚未闭合。$\square$

**结论（桥 3）.** 在新增公理 W（及偏振纤维、映射锚）后，色散 $\omega_k$ 与连续极限、RLC 对应可严格证明；但阈值 $2m_ec^2$ 只能作为外部标定输入，不能由现有 SRE 拓扑"严格证明"出来。

---

## 5 总表：哪些补上了，哪些只是条件成立，哪些被否证

| 缺口 | 严格可证（现有定义） | 否证/障碍 | 需新增公理或外部输入 |
|---|---|---|---|
| **桥 1：奇扇区→横向 Maxwell** | ① $V_-\cong Z_-$ 作为 $\langle S,P\rangle$-模（定理 1.3）② $E_-=C_-\oplus Z_-$，各维 $m$（定理 1.2）③ $Z_-$ 为横向候选、$C_-$ 为纵向/规范 | "整个 $P=-1$ 边扇区即横向"为假（仅一半）；`Maxwell.py` 环基已修正（$C_{\text{cycle}}D_{\text{edge}}=0$、投影正交），但仍有 $P_{\mathcal E}C_{\text{cycle}}^T=0$、线性化无振荡（$\lvert\lambda\rvert=1$）；图上无 2-胞腔时环空间为调和零模，无内禀波传播 | 修正/重建 Hodge–Maxwell 链复形（或给图补 2-胞腔/对偶图）；偏振纤维 $\mathbb R^3\to$ 横向 2 维 |
| **桥 2：Fock 量子化与源** | ① $L(c,w)=L(c,0)+2w\Pi_-$、$[L,\partial_wL]=0$（定理 2.1）② 标量 $w(t)$ 只给奇扇区整体相位、无粒子产生（定理 2.1/推论 2.2）③ 公理 Q 下单光子/相干态/经典波对应（命题 2.3） | "源只注入标量 $w$"作为辐射源/单光子源不成立；$w$ 是背景偏置，不是相干振幅 | 新增公理 Q（玻色对易关系）；源必须是模依赖电流 $J_\alpha$，不能是标量 $w$ |
| **桥 3：色散/能量/阈值** | ① $M_n$ 奇顶点 Laplacian 有隙 $\mu_{\min}\ge2w$（定理 3.1）② 公理 W 下 $\omega_k=\Omega\cdot2|\sin(\pi k/n)|$、连续 $\omega=c|q|$、RLC 可对接（命题 3.4）③ 阈值尺度不可导出（定理 3.5） | 把 $H=L$ 当光子哈密顿量时奇扇区有质量隙，与无质量冲突；偶扇区无隙但标为电子扇区；`Maxwell.py` 不稳定无法给色散；阈值 $1.022\ \mathrm{MeV}$ 不可由无量纲拓扑数据导出 | 新增公理 W（无隙 $H_\gamma$ + 偏振纤维）；外部 $c_0,\hbar,\Omega,a$ 标定；$Z_2\to Z_3$ 质量耦合仍缺 |

---

## 6 最小修补清单（若要让三个桥同时闭合）

1. **B1（载体/投影）**：明确单光子一粒子空间取 $Z_-$（横向 coexact 部分），$C_-$ 为纵向/规范并商掉；在图上补 2-胞腔或对偶图，或直接采用公理 W 的 $\Delta_\gamma$；重建 Maxwell 链复形，确保 $C D=0$、$P_C+P_Z=I$、自由生成元自伴/稳定。
2. **B2（量子化与源）**：引入公理 Q；把"单光子"定义为横向模 $n_\alpha=1$；把经典电磁波定义为相干态 $|\boldsymbol\alpha\rangle$；把 $w$ 重新归类为背景偏置/化学势型参数，辐射源改写为边缘电流投影 $J_\alpha$。
3. **B3（尺度与阈值）**：显式引入外部映射锚 $c_0,\hbar,\Omega,a$（或 $c,\Delta\ell$），把阈值 $2m_ec^2$ 作为外部标定输入并标注 G12 外付；如要谈配对过程，还需补 $\mathbb Z_2$ 光档到 $\mathbb Z_3$ 质量档的耦合算符（目前不存在）。

---

## 7 数值核对记录

以下核对均在模型内部/矩阵层，不构成现实物理验证。

1. **$M_n$ 的 $P$ 分解**（带定向边）：
   - $n=6,8,10,60$ 均有 $\dim E_+=m,\ \dim E_-=2m,\ \dim V_\pm=m$，且 $C_-\!=\ m,\ Z_-=\!m,\ Z_+=1$；
   - $Z_-$ 上 $S$ 的动量标签为全部奇 $k$（$n=6$: $k=1,3,5$；$n=8$: $k=1,3,5,7$ 等）。
2. **奇顶点谱隙**（$c=w=1$）：$\mu_{\min}(n=6,8,10,60)=(3.000,\ 2.585786,\ 2.381966,\ 2.010956)$，均 $>2w$ 附近且 $n\to\infty$ 趋于 $2$；与定理 3.1 一致。
3. **`Maxwell.py` 审计（`C_cycle` 修正后）**：
   - $D_{\text{edge}}$: $12\times8$, $\mathrm{rank}\,7$；新 $C_{\text{cycle}}$: $5\times12$, $\mathrm{rank}\,5$；
   - $C_{\text{cycle}}D_{\text{edge}}=0$（$\max\approx0$）；$P_{\mathcal E}+P_{\mathcal F}=I$、$P_{\mathcal E}P_{\mathcal F}\approx0$；
   - $P_{\mathcal E}C_{\text{cycle}}^T\approx2.6\times10^{-16}$，故线性化自由更新全部特征值 $\lvert\lambda\rvert=1$（无振荡），加 $\sigma$ 后 $\lvert\lambda\rvert\le1$；引擎输出 Gauss 残差仍为机器 eps（$\max\approx7.1\times10^{-15}$）。
4. 以上数值核对由临时脚本完成，未写入既有复算脚本；如需，我可把核对脚本固定到 `5-Appendixs/SRE_Light_Origin_Paper/code/` 并重跑。

---

**一句话结论：** 三个缺口里，**载体—横向投影的模对应（$V_-\cong Z_-$）与 $w$ 标量源 no-go 可以严格证明；但"整个奇扇区＝横向"、"标量 $w$ 是光子源"、"$M_n$ 奇 Laplacian 无隙"、"现有 `Maxwell.py` 给出色散"、"阈值可由拓扑导出"均被否证或不可证**。要闭合三桥，必须显式新增：横向/偏振载体定义（B1）、玻色量子化公理 Q 与模依赖电流源（B2）、外部尺度/阈值标定与 $\mathbb Z_2\!-\!\mathbb Z_3$ 耦合（B3）。
