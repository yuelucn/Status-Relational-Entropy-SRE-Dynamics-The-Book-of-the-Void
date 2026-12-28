# A Bridge Model for Single Photons, Electromagnetic Waves and Electron–Positron Pairs in the SRE Framework

## — Rigorous Closure under Extended Axioms B1–B3

**Version**: 1.0  
**Date**: 2026-12-28

---

## Abstract

**Background and problem.** In the existing SRE literature, "light" appears at several different levels: the residual axiom, the involutive odd sector of a weighted Möbius ladder, the $\mathbb Z_2/\mathbb Z_3$ homological grading, the closed→open ledger transition, and a discrete Maxwell engine. To connect these levels rigorously with single photons, classical electromagnetic waves, and electron–positron pairs, three gaps remain open: (i) the projection correspondence between the $P=-1$ odd sector and the transverse/polarization subspace of Maxwell fields; (ii) the quantization dictionary from classical Maxwell fields to a bosonic Fock space, together with the identification of the radiation source; (iii) a unified dispersion relation, energy scale, and pair-production threshold $2m_ec^2$.

**Method.** We first provide purely algebraic preliminaries: on the oriented Möbius ladder $M_n$ ($n=2m$), we compute exactly the spectral decomposition of $P=S^{n/2}$ on vertex, edge, cut and cycle spaces, proving $V_-\cong Z_-$ and $E_-=C_-\oplus Z_-$ with each dimension equal to $m$. We then introduce three explicit bridging axioms: **B1** (transverse carrier, a rank-two transverse polarization from a three-dimensional vector fibre, and the wave operator $\Delta_\gamma$), **B2** (bosonic Fock quantization of transverse modes and a mode-dependent current source), and **B3** (continuum-side mass shell, external energy scale, and a pair vertex obeying topological selection rules). Every statement is proved rigorously in the theory "original SRE axioms + B1–B3", with derivable parts and newly postulated parts clearly separated.

**Results.** (1) A single photon is rigorously defined as an odd-momentum one-particle quantum $|1_{k\sigma}\rangle=a_{k\sigma}^\dagger|0\rangle$ in the transverse cycle sector $Z_-$. It lies in the $P=-1$ sector, carries two transverse polarizations and an integer photon number, with definite energy $\hbar\omega_k$ and momentum $\hbar q_k$; the longitudinal/gauge part $C_-$ is strictly quotiented out. In the long-wavelength limit the classical fields satisfy source-free Maxwell equations. (2) Coherent-state expectation values reproduce classical monochromatic transverse electromagnetic waves, with relative fluctuations $O(|\alpha|^{-1})$; the radiation source must be a mode-dependent edge-current projection $J_\alpha$, whereas the original scalar $w$ channel is proved to produce only a common phase on the odd sector and therefore cannot create a single photon or a coherent wave. (3) Under B1–B3, the dispersion $\omega_k=2\Omega|\sin(\pi k/n)|$, group velocity $v_g=c\cos(\pi k/n)$, and continuum limit $\omega=c|q|$ are proved, and are strictly of the same form as the RLC/Fiedler formula. The pair vertex satisfies the topological selection rules $Q=0$, even $\beta_1$ ($5+5=10$), opposite $\sigma$, and equal masses. Pair creation by a single photon in vacuum is forbidden by an invariant-mass argument; a spectator or a second photon is required.

**Boundary and conclusion.** The three bridging axioms cannot be derived from the existing SRE axioms: the $w$ scalar-source no-go, the $2w$ gap of the odd vertex Laplacian of $M_n$, and the scale non-derivability of the absolute threshold are all stated as strict propositions. The threshold $1.022\ \mathrm{MeV}$, the coupling constant, and reaction rates require external calibration (G12, continuous-side external input). The paper therefore provides an extended model that is rigorously derivable, internally consistent, and explicitly bounded; it does not disguise newly postulated structures as consequences of existing SRE axioms.

**Keywords**: Status–Relational Entropy (SRE); single photon; electromagnetic wave; Möbius ladder; involution $P$; transverse polarization; bosonic quantization; coherent state; electron–positron pair; extended axioms

---

## 1 Introduction

### 1.1 Problem background

SRE dynamics starts its account of light from the residual axiom: light is the mutually non-annihilating topological residual at the causal intersection of joint execution chains, $\Psi_{\text{light}}=\ker(\partial_{\text{mutual}})$. In subsequent work, several interrelated but not yet fully connected levels of expression for light and electromagnetic waves have been developed:

1. **Carrier/spectral level**: the involution $P=S^{n/2}$ on a weighted Möbius ladder $M_n$, whose odd eigenspace is called the photon sector;
2. **Grading/homology level**: light belongs to the $\mathbb Z_2$ grade and mass to the $\mathbb Z_3$ grade, with $\delta_A=w^*-1$ being the continuous coupling strength of the $\mathbb Z_2$ holonomy channel;
3. **Transition/ledger level**: one emission = one closed→open transition, with $\Delta E=\Delta\beta_1=-1$, invariant spectral quantities, and a source that injects only one scalar $w$;
4. **Discrete Maxwell level**: projecting the residual field onto cut/cycle chain spaces, defining $\mathbf E,\mathbf B$, and studying the discrete Maxwell update and its continuum limit;
5. **Continuum/engineering level**: light speed in the continuum limit, RLC resonance, $\hbar\omega$, and SI observation mapping anchors.

There are three explicit gaps in matching these levels to single photons, classical electromagnetic waves, and $\gamma\to e^-+e^+$:

- **Bridge 1 (carrier–transverse projection)**: Is the $P=-1$ odd sector itself the transverse radiation subspace of Maxwell theory? Where do the two polarizations come from? How is the longitudinal gauge part removed?
- **Bridge 2 (quantization and source)**: How can the classical continuum field be promoted to a bosonic Fock space? How do single photons, coherent states, and classical electromagnetic waves correspond? Can the original statement "the source injects only a scalar $w$" serve as a radiation source?
- **Bridge 3 (dispersion and threshold)**: How do the frequency $\omega_k$, group velocity, RLC/continuum limit of the same carrier align? Can the pair-production threshold $2m_ec^2=1.022\ \mathrm{MeV}$ be derived from discrete topological data?

### 1.2 The three gaps in existing work

The following facts have already been established in the existing literature and are used directly here:

- On the weighted Möbius ladder, the involution $P=S^{n/2}$ commutes with the weighted Laplacian, and the spectrum on the two sectors has the form $\mu_k=2c(1-\cos\frac{2\pi k}{n})+2w\,\mathbf 1_{k\ \text{odd}}$;
- Light and mass correspond to the $\mathbb Z_2/\mathbb Z_3$ grades, respectively, and $\mathbb Z_2$ cannot accommodate three generations (capacity criterion);
- The light carrier $P$ has spectrum $\{\pm1\}$ and spectral mean $0$, whereas the mass carrier has an additive scale $c_0$ (outside SRE);
- The charge functional is $Q(K)=\sigma(K)\deg(K)e$, with $\deg=\beta_1\bmod 2$ and $\sigma\in H^1(G;\mathbb Z_2)$; the $Q_3$ electron skeleton $(8,12,5)$ has $\beta_1=5$; the positron is given by charge conjugation $\mathcal C:\sigma\mapsto-\sigma$ without changing the skeleton;
- §10.1 of the light paper explicitly registers "the $\mathbb Z_2$ discrete grade of the residual axiom" and "the $U(1)$ continuous gauge of the discrete Maxwell engine" as **same name, different meanings, forbidden to cross-validate**.

Hence, without adding explicit bridging structure, the three gaps cannot close automatically. The task of this paper is to **explicitly axiomatize and prove the internal consistency** of the three missing pieces: whatever follows from the original SRE axioms is stated as a lemma or proposition; whatever does not is explicitly listed as a new bridging axiom B1–B3, on top of which testable theorems are proved.

### 1.3 Contributions and organization

1. **Algebraic preliminaries (Section 2)**: on the oriented $M_n$, we prove $V_-\cong Z_-$ and $E_-=C_-\oplus Z_-$ (each of dimension $m$), and prove that perturbations of the scalar channel $w$ act as a scalar on the odd sector; a time-dependent $w(t)$ produces only a common phase (Lemma 2.4).
2. **B1 and the transverse Maxwell correspondence (Section 3)**: we define the gauge quotient $E_-/C_-\cong Z_-$, two transverse polarizations from a three-dimensional vector fibre, and the transverse wave operator $\Delta_\gamma$; we prove $\omega_k=2\Omega|\sin(\pi k/n)|$, two transverse polarizations, the discrete wave equation, and the continuous Maxwell limit.
3. **B2 and the single-photon/classical-wave dictionary (Section 4)**: in the bosonic Fock space we define the single-photon state $|1_{k\sigma}\rangle$ and coherent states $|\boldsymbol\alpha\rangle$; we prove the energy, momentum and occupation number of single photons, show that coherent states reproduce classical waves, derive the driven equation $i\hbar\dot\alpha=\hbar\omega\alpha-J$, and give the strict no-go for the scalar $w$ source versus a mode-dependent current source.
4. **B3, dispersion/threshold/pair creation (Section 5)**: we prove the dispersion, group velocity, and the isomorphism with the RLC/Fiedler formula; under the mass shell and pair vertex of B3 we prove the topological selection rules, the vacuum single-photon no-go, the two-photon threshold condition, and the non-derivability of the absolute threshold scale.
5. **Discussion and tests (Sections 6–7)**: we clarify the correspondence with existing SRE documents, distinguish which conclusions belong to the original axioms and which to the new axioms, and state the testable qualitative content of the model.

### 1.4 Notation

Throughout, $n=2m$; $S$ is the cyclic shift of vertices and $P=S^m$. Let $\mathbb R^E$ be the oriented edge space and $B:\mathbb R^E\to\mathbb R^V$ the boundary/incidence matrix; the cut space is $C=\operatorname{im}B^T$ and the cycle space is $Z=\ker B$. Subscripts $\pm$ denote the $P=\pm1$ eigenspaces. The status of continuous/external quantities $\hbar,\Omega,a,c_0$ is specified in axiom B3.

---

## 2 Preliminaries: the oriented Möbius ladder and basic lemmas

### 2.1 Graph and Laplacian

Let $n=2m$. The vertex set of $M_n$ is $V=\{0,\dots,n-1\}$, and its oriented edges are

- ring edges $R_i=(i\to i+1\bmod n)$, $i=0,\dots,n-1$ ($n$ edges);
- rung edges $T_j=(j\to j+m)$, $j=0,\dots,m-1$ ($m$ edges).

There are $E=3m$ edges. Define $S:i\mapsto i+1\bmod n$ and $P:=S^m$, so $P^2=I$. The vertex Laplacian is
$$
L(c,w)=cL_{\mathrm{ring}}+wL_{\mathrm{rung}} .
$$

**Lemma 2.1 (Vertex spectrum and $P$ eigenvalues).** The complex vectors $u_k(i)=e^{2\pi i k i/n}$ ($k=0,\dots,n-1$) satisfy
$$
P u_k=(-1)^k u_k,\qquad
L(c,w)u_k=\left[2c\left(1-\cos\frac{2\pi k}{n}\right)+2w\,\mathbf 1_{k\ \text{odd}}\right]u_k .
$$
Hence the vertex space decomposes as $V=V_+\oplus V_-$, both of real dimension $m$; $V_+$ corresponds to even $k$ (including the constant zero mode $k=0$), and $V_-$ corresponds to odd $k$ (no zero mode).

*Proof.* The ring Laplacian gives eigenvalue $2c-c(e^{2\pi ik/n}+e^{-2\pi ik/n})=2c(1-\cos\frac{2\pi k}{n})$ on $u_k$. The rung connects $i$ to $i+m$, and $u_k(i+m)=e^{\pi ik}u_k(i)=(-1)^k u_k(i)$; hence $L_{\mathrm{rung}}u_k=w(1-(-1)^k)u_k$, i.e., $2w$ for odd $k$ and $0$ for even $k$. $\square$

**Lemma 2.2 ($P$-decomposition of edge, cut and cycle spaces).** On the oriented edge space, $P R_i=R_{i+m}$ and $P T_j=-T_j$. Therefore
$$
\dim E_+=m,\quad \dim E_-=2m;\qquad
\dim C_+=m-1,\quad \dim C_-=m;\qquad
\dim Z_+=1,\quad \dim Z_-=m,
$$
and
$$
\mathbb R^E=C\oplus Z,\qquad E_-=C_-\oplus Z_- .
$$

*Proof.* The ring edges form $m$ pairs $\{R_i,R_{i+m}\}$ under $P$, each contributing one $+$ and one $-$; every rung $T_j$ is mapped to itself with reversed orientation and thus belongs to $E_-$. Hence $\dim E_+=m$ and $\dim E_-=2m$. The cut space satisfies $C\cong V/\mathbb R\mathbf 1$; since $P\mathbf 1=\mathbf 1$, we have $\dim C_+=\dim(V_+/\mathbf 1)=m-1$ and $\dim C_-=\dim V_-=m$. The cycle space $Z=C^\perp$ is also $P$-invariant, so $\dim Z_+=\dim E_+-\dim C_+=1$ and $\dim Z_-=\dim E_--\dim C_-=m$. $\square$

**Lemma 2.3 ($V_-\cong Z_-$).** After complexification, the eigenvalues of $S$ on both $V_-$ and $Z_-$ are $\{e^{2\pi ik/n}:k\ \text{odd}\}$, each with multiplicity one. Hence there exists a real linear isomorphism
$$
J:V_-\xrightarrow{\ \sim\ }Z_-,\qquad JS=SJ,\quad JP=PJ,
$$
unique up to one complex phase on each conjugate momentum pair $\{k,n-k\}$ (a phase/polarization convention).

*Proof.* In $V_-$, the vectors $u_k$ with odd $k$ give the eigenvalues $e^{2\pi ik/n}$, $m$ in total. In the edge space: ring Fourier modes occur once for every $k=0,\dots,n-1$; rung edges shift as $j\mapsto j+1\bmod m$, but $S^mT_j=-T_j$, so their $S$-modes occur only at $e^{\pi ik}=-1$, i.e., odd $k$, once each. Thus every odd $k$ has multiplicity two in $E_-$. The cut space $C\cong V/\mathbf 1$ contains every $k\ne0$ once, so every odd $k$ occurs once in $C_-$. Subtracting gives exactly one copy of every odd $k$ in $Z_-$. The characters on both sides agree, so they are isomorphic as $S$-modules; $P=S^m$ is a polynomial in $S$ and is preserved automatically. $\square$

**Lemma 2.4 (No-go for the scalar $w$ channel).** On $V$, $L_{\mathrm{rung}}=2w\Pi_-$, where $\Pi_-=\frac12(I-P)$. Therefore
$$
L(c,w)=L(c,0)+2w\Pi_-,\qquad [L,\Pi_-]=0 .
$$
If $w=w(t)$ is a time-dependent scalar, the evolution on $V_-$ is
$$
U_-(t)=\exp\left[-\frac{i}{\hbar}\left(L_-(c,0)t+2\int_0^t w(s)\,ds\right)\right],
$$
which is only a common phase for all odd modes; it does not change the occupation number of any mode and creates no inter-mode transition.

*Proof.* By Lemma 2.1, $L_{\mathrm{rung}}$ is $0$ on $V_+$ and $2wI$ on $V_-$, i.e., $2w\Pi_-$. Since $\Pi_-$ commutes with $L$ and the Hamiltonians $H_-(t)=L_-(c,0)+2w(t)I$ at different times commute with each other, the evolution accumulates only a common phase. $\square$

**Remark 2.1.** Lemma 2.4 agrees exactly with the measured fact in the light paper that the $w$ channel uniformly shifts all odd modes by $2\delta w$: this is a **carrier-parameter shift**, not particle creation in Fock space.

---

## 3 Bridging Axiom B1: transverse carrier, gauge quotient, and two polarizations

### 3.1 Axiom B1 [New Axiom]

> **B1 (transverse carrier, gauge quotient, and vector polarization fibre)**
> 1. $C_-\subset E_-$ is regarded as the gauge/longitudinal part, and the physical transverse one-particle space is taken to be
>    $$
>    \mathcal H_{\mathrm{trans}}:=E_-/C_-\;\cong\;Z_- .
>    $$
> 2. Attach a three-dimensional real vector fibre $W\cong\mathbb R^3$ to transverse edge chains; take the propagation direction of $M_n$ (the momentum axis of $S$) as the $x$ axis and define
>    $$
>    W_{\mathrm{trans}}:=\{v\in\mathbb R^3:v_x=0\}\cong\mathbb R^2,\qquad
>    \mathcal H_\gamma:=Z_-\otimes_{\mathbb R} W_{\mathrm{trans}} .
>    $$
>    The longitudinal component $v_x$ is absorbed by $C_-$ gauge orbits.
> 3. On $Z_-$, define
>    $$
>    \Delta_\gamma:=2I-S-S^{-1}\big|_{Z_-},\qquad
>    H_\gamma:=\hbar\Omega\,\sqrt{\Delta_\gamma}\otimes I_{W_{\mathrm{trans}}},
>    $$
>    where $\Omega>0$ is an external frequency scale (calibrated with $c,a$ in B3).

**Remark.** The three-dimensional vector fibre and propagation axis $x$ in B1 are new structures that cannot be generated by the scalar $M_n$ alone. They define "two transverse polarizations" as the dimension of the orthogonal complement of the propagation direction in a three-dimensional vector potential, while the longitudinal/gauge part is strictly assigned to $C_-$. Without B1, the scalar chain of $M_n$ cannot simultaneously yield two polarizations and gapless transverse dynamics.

### 3.2 Gauge quotient and module isomorphism

**Theorem 3.1 (Gauge quotient).** $\mathcal H_{\mathrm{trans}}=E_-/C_-\cong Z_-$, and $V_-\cong Z_-$ as $\langle S,P\rangle$-modules. Every physical transverse mode lies in the $P=-1$ sector and occurs once for each odd momentum $k$ (real dimension $m$).

*Proof.* The map $B^T|_{V_-}:V_-\to C_-$ is injective: if $B^T v=0$, then $v$ is a constant vector, which is fixed by $P=+1$ and hence intersects $V_-$ trivially. Both sides have dimension $m$, so it is an isomorphism. Therefore $E_-=C_-\oplus Z_-$ implies $E_-/C_-\cong Z_-$. The rest follows from Lemma 2.3. $\square$

**Theorem 3.2 (Two transverse polarizations).** In $\mathcal H_\gamma=Z_-\otimes W_{\mathrm{trans}}$, every transverse mode $k$ has exactly two orthogonal polarizations $\sigma\in\{y,z\}$, both in the $P=-1$ sector.

*Proof.* $\dim W_{\mathrm{trans}}=2$. The operator $P$ acts only on the $Z_-$ factor and trivially on $W_{\mathrm{trans}}$; since $Z_-$ lies entirely in $P=-1$, the tensor product also lies entirely in $P=-1$. The longitudinal component $v_x\notin W_{\mathrm{trans}}$, and its physical equivalence class is absorbed by $C_-$ gauge orbits. $\square$

**Theorem 3.3 (Spectrum and gaplessness of $\Delta_\gamma$).** $\Delta_\gamma$ is self-adjoint and positive definite on $Z_-$. With the modes $v_k\otimes e_\sigma$ at odd momentum $k$ as eigenvectors,
$$
\Delta_\gamma\, v_k\otimes e_\sigma=4\sin^2\frac{\pi k}{n}\, v_k\otimes e_\sigma,\qquad
H_\gamma\, v_k\otimes e_\sigma=\hbar\omega_k\, v_k\otimes e_\sigma,
$$
where
$$
\omega_k:=2\Omega\left|\sin\frac{\pi k}{n}\right|,\qquad k\in\{1,3,\dots,n-1\},\quad \sigma\in\{y,z\}.
$$
Each odd $k$ occurs once (double degeneracy from polarization). For finite $n$, $\omega_{\min}=2\Omega\sin(\pi/n)>0$; as $n\to\infty$, $\omega_{\min}\to0$, so the spectrum is gapless.

*Proof.* $\Delta_\gamma=2I-S-S^{-1}$ is a real symmetric matrix ($S$ is orthogonal), hence self-adjoint. By Lemma 2.3, $S$ has eigenvalues $e^{2\pi ik/n}$ (each odd $k$ once) on $Z_-$, so $\Delta_\gamma$ has eigenvalues $2-2\cos(2\pi k/n)=4\sin^2(\pi k/n)>0$ (since $k$ is odd and never $0$). Multiplying by $\hbar\Omega$ and taking the square root gives $\omega_k$. The minimum occurs at $k=1$, with $\omega_{\min}=2\Omega\sin(\pi/n)\to0$. $\square$

### 3.3 Classical transverse Maxwell field correspondence

On $W_{\mathrm{trans}}$, choose the orthonormal basis $e_y,e_z$ and the complex structure $J$: $Je_y=e_z$, $Je_z=-e_y$ (a $90^\circ$ rotation). For each signed momentum $q_k=2\pi k/(na)$ and polarization $\sigma$, let the real amplitude $A_{k\sigma}(t)$ satisfy
$$
\ddot A_{k\sigma}+\Omega^2\lambda_k A_{k\sigma}=0,\qquad \lambda_k=4\sin^2\frac{\pi k}{n}.
$$
Define the classical fields
$$
\mathbf E_{k\sigma}(t):=-\dot A_{k\sigma}(t)\,e_\sigma,\qquad
\mathbf B_{k\sigma}(t):=\frac{\operatorname{sgn}(q_k)}{c}\,J\,\mathbf E_{k\sigma}(t),\qquad c:=\Omega a,
$$
where $a$ is the geodesic step length.

**Theorem 3.4 (Classical Maxwell correspondence).** The fields above satisfy:

1. $\mathbf E\perp\mathbf B\perp\hat k$, $\lvert\mathbf B\rvert=\lvert\mathbf E\rvert/c$;
2. $\mathbf E,\mathbf B$ satisfy the discrete wave equation $\ddot{\mathbf E}=\Omega^2\Delta_\gamma\mathbf E$ and $\ddot{\mathbf B}=\Omega^2\Delta_\gamma\mathbf B$;
3. in the long-wavelength limit $k\ll n$ (fixed physical momentum $q=2\pi k/(na)$, $a\to0$, $n\to\infty$),
   $$
   \omega_k=2\Omega\sin\frac{qa}{2}\approx c|q|+O((qa)^3),
   $$
   and $\mathbf E,\mathbf B$ satisfy the one-dimensional transverse source-free Maxwell equations up to $O((qa)^2)$ corrections.

*Proof.* (1) $J$ is a $90^\circ$ rotation in $W_{\mathrm{trans}}$, so $J\mathbf E\perp\mathbf E$ and $\lvert J\mathbf E\rvert=\lvert\mathbf E\rvert$; the propagation direction $x$ is orthogonal to $W_{\mathrm{trans}}$. (2) follows directly from the equation for $A$ and the constant-coefficient definitions. (3) For $qa\to0$, $\sin(qa/2)\approx qa/2$, so $\omega_k\approx\Omega a|q|=c|q|$; the discrete second difference satisfies $\Delta_\gamma/a^2\to-\partial_x^2$, and substituting into the equation for $A$ gives $\partial_t^2\mathbf E-c^2\partial_x^2\mathbf E=O(a^2)$. With $\mathbf B$ defined using the signed momentum, the mode-level Faraday/Ampere relations are
$$
\partial_t\mathbf B=-\partial_x J\mathbf E,\qquad
\partial_t\mathbf E=c^2\partial_x J\mathbf B,
$$
whose combination yields the transverse source-free Maxwell wave equation. $\square$

**Remark 3.1 (Relation to the discrete Maxwell engine).** The transverse field correspondence above is not obtained directly from the old cut/cycle update in `Maxwell.py`. After fixing the cycle basis, the old script satisfies $C_{\text{cycle}}D_{\text{edge}}=0$, $P_{\mathcal E}+P_{\mathcal F}=I$, and $P_{\mathcal E}P_{\mathcal F}=0$, but consequently $P_{\mathcal E}C_{\text{cycle}}^T=0$, and the linearized update has all eigenvalues $\lvert\lambda\rvert=1$ with no oscillation (without damping, $B$ accumulates linearly). It therefore cannot serve as a strict self-adjoint wave generator. Here we define the transverse wave operator $H_\gamma$ explicitly via B1; the old engine retains only its cohomological bookkeeping meaning (Gauss constraint/projector idempotence).

---

## 4 Bridging Axiom B2: bosonic quantization, single photons, and classical wave sources

### 4.1 Axiom B2 [New Axiom]

> **B2 (bosonic quantization of transverse modes and source dictionary)**
> 1. For every physical transverse mode $\alpha=(k,\sigma)$ ($k$ odd, $\sigma\in\{y,z\}$), introduce a canonical pair $q_\alpha,p_\alpha$ and bosonic operators
>    $$
>    a_\alpha=\sqrt{\frac{\omega_k}{2\hbar}}\,q_\alpha+\frac{i}{\sqrt{2\hbar\omega_k}}\,p_\alpha,\qquad
>    [a_\alpha,a_\beta^\dagger]=\delta_{\alpha\beta},\quad
>    [a_\alpha,a_\beta]=0 .
>    $$
> 2. The Fock space is $\mathcal F=\bigotimes_\alpha\mathcal F_\alpha$, with vacuum $|0\rangle$ satisfying $a_\alpha|0\rangle=0$;
>    $$
>    H_F=\sum_\alpha\hbar\omega_\alpha\left(a_\alpha^\dagger a_\alpha+\frac12\right),\qquad
>    N_\alpha=a_\alpha^\dagger a_\alpha .
>    $$
> 3. The field operators are the mode expansion of Theorem 3.4:
>    $$
>    \hat{\mathbf E}=\sum_\alpha i\sqrt{\frac{\hbar\omega_\alpha}{2}}\Big(a_\alpha e^{iq_\alpha x}-a_\alpha^\dagger e^{-iq_\alpha x}\Big)e_\sigma,\qquad
>    \hat{\mathbf B}=\sum_\alpha\frac{\operatorname{sgn}(q_\alpha)}{c}J\hat{\mathbf E}_\alpha .
>    $$
> 4. The radiation source is given by a mode-dependent edge-current projection, not by the scalar $w$ (see Theorem 4.3).

### 4.2 Precise definition of a single photon

**Theorem 4.1 (Layer-wise expression and spectral quantities of a single photon).** Under B1–B2, for $\alpha=(k,\sigma)$ ($k$ odd, $\sigma\in\{y,z\}$):

1. **Single-photon state**:
   $$
   |1_\alpha\rangle:=a_\alpha^\dagger|0\rangle,\qquad \alpha=(k,\sigma)\in\{1,3,\dots,n-1\}\times\{y,z\}.
   $$
2. **Occupation number and statistics**: $N=\sum_\alpha N_\alpha$ has a non-negative integer spectrum; $|1_\alpha\rangle$ is an $N=1$ eigenstate; multi-photon states are the symmetric states generated by $\prod_\alpha (a_\alpha^\dagger)^{n_\alpha}|0\rangle$ (bosonic statistics automatically).
3. **Energy and momentum**:
   $$
   H_F|1_\alpha\rangle=\hbar\omega_k|1_\alpha\rangle,\qquad
   \hat P|1_\alpha\rangle=\hbar q_k|1_\alpha\rangle,\qquad
   q_k=\frac{2\pi k}{na}.
   $$
4. **Layer correspondence** (the strict reading of the same state at different levels):

| Expression level | Strict expression of a single photon |
|---|---|
| L0 ontological residual | one irreducible open-state residual quantum of $\Psi_{\text{light}}$ (concretized in B1 as a one-particle quantum in $Z_-$) |
| L1 Möbius carrier | one quantum on odd momentum $k$ of $Z_-$, $P=-1$, polarization $E_\sigma$ |
| L2 grading/homology | odd $\mathbb Z_2$ grade, $\deg=0$, no $\mathbb Z_3$ mass torsion |
| L3 closed→open/ledger | elementary residual unit left by one closed→open transition; energy given by the ledger difference (external $\hbar\omega_k$) |
| L4 discrete Maxwell | one quantum of the transverse cycle mode $Z_-$; $\mathbf E\perp\mathbf B\perp\hat k$, $|\mathbf B|=|\mathbf E|/c$; longitudinal gauge part $C_-$ quotiented out |
| L5 continuum/SI | external dictionary gives $E=\hbar\omega_k$, $p=\hbar q_k$; visible/radio/$\gamma$ are merely external frequency windows |

*Proof.* $[N_\alpha,a_\alpha^\dagger]=a_\alpha^\dagger$ gives a non-negative integer spectrum, and $|1_\alpha\rangle$ satisfies $N|1_\alpha\rangle=|1_\alpha\rangle$. $H_F|1_\alpha\rangle=\hbar\omega_k|1_\alpha\rangle$ follows directly from the commutator. Momentum is read from the eigenvalue $e^{2\pi ik/n}$ of $S$ as $q_k=2\pi k/(na)$. The layers in the table follow by juxtaposing B1, Theorems 3.1–3.4, and the definitions of B2. $\square$

### 4.3 Coherent states and classical electromagnetic waves

**Theorem 4.2 (Coherent-state–classical-wave correspondence).** For each mode let $\alpha_\alpha\in\mathbb C$, and define the coherent state
$$
|\boldsymbol\alpha\rangle=\bigotimes_\alpha e^{-|\alpha_\alpha|^2/2}\sum_{n_\alpha=0}^{\infty}\frac{\alpha_\alpha^{n_\alpha}}{\sqrt{n_\alpha!}}|n_\alpha\rangle,
\qquad a_\alpha|\boldsymbol\alpha\rangle=\alpha_\alpha|\boldsymbol\alpha\rangle .
$$
Then:

1. $\langle N_\alpha\rangle=|\alpha_\alpha|^2$, $\Delta N_\alpha=|\alpha_\alpha|$, and the total mean photon number is $\sum_\alpha|\alpha_\alpha|^2$;
2. $\langle\hat{\mathbf E}\rangle=\sum_\alpha i\sqrt{\hbar\omega_\alpha/2}\big(\alpha_\alpha e^{iq_\alpha x}-\alpha_\alpha^*e^{-iq_\alpha x}\big)e_\sigma$, and $\langle\hat{\mathbf B}\rangle=\sum_\alpha\frac{\operatorname{sgn}(q_\alpha)}{c}J\langle\hat{\mathbf E}_\alpha\rangle$, agreeing with the classical fields of Theorem 3.4;
3. the relative field fluctuation is $\Delta E/\langle E\rangle=O(|\alpha|^{-1})$, and as $|\boldsymbol\alpha|\to\infty$ the classical superposition of monochromatic electromagnetic waves is recovered;
4. the energy expectation is $\langle H_F\rangle=\sum_\alpha\hbar\omega_\alpha(|\alpha_\alpha|^2+\frac12)$; the $\frac12$ is the zero-point energy.

*Proof.* Since $a_\alpha|\boldsymbol\alpha\rangle=\alpha_\alpha|\boldsymbol\alpha\rangle$, we have $\langle a^\dagger a\rangle=|\alpha|^2$ and $\langle(a^\dagger a)^2\rangle=|\alpha|^4+|\alpha|^2$, giving variance $|\alpha|^2$. The field operator is a linear combination of $a,a^\dagger$, so substitution yields the expectation values and the $\mathbf B$ relation; the relative fluctuation decays as $|\alpha|^{-1}$. The energy expectation follows directly from the definition of $H_F$. $\square$

### 4.4 Source dictionary and the $w$ no-go

**Theorem 4.3 (Mode-dependent source and impossibility of the scalar $w$).**

1. **Mode-dependent external source**: introduce
   $$
   H_{\mathrm{int}}(t)=-\sum_\alpha\big(J_\alpha(t)a_\alpha^\dagger+J_\alpha^*(t)a_\alpha\big),\qquad
   J_\alpha(t)=\langle u_\alpha,\mathbf J_{\mathrm{edge}}(t)\rangle,
   $$
   where $\mathbf J_{\mathrm{edge}}$ is the edge current projected onto the transverse polarization $e_\sigma$. In the interaction picture the coherent amplitude satisfies
   $$
   i\hbar\dot\alpha_\alpha=\hbar\omega_\alpha\alpha_\alpha-J_\alpha(t).
   $$
   The single-photon emission/absorption matrix element is $\langle 1_\alpha|H_{\mathrm{int}}|0\rangle=-J_\alpha$; the selection rule requires $\mathbf J_{\mathrm{edge}}$ to contain the odd momentum $k$ and polarization $\sigma$.
2. **No-go for scalar $w$**: if only the scalar channel $w(t)$ of the light paper is used, then by Lemma 2.4, $H_-(t)=L_-(c,0)+2w(t)I$ produces only a common phase on all odd modes. It contains no mode-dependent creation term $a_\alpha^\dagger$ and changes neither any $N_\alpha$ nor inter-mode coherence. Hence $w$ can only be reinterpreted as a **background bias/chemical-potential-type parameter**, not as a radiation source for single photons or coherent electromagnetic waves; the light paper's statement "the source injects only a scalar $w$" must be distinguished from this.

*Proof.* (1) The Heisenberg equation $i\hbar\frac{d\langle a_\alpha\rangle}{dt}=\langle[a_\alpha,H]\rangle$ gives the driven equation; the single-photon matrix element follows from $\langle1_\alpha|a_\alpha^\dagger|0\rangle=1$. (2) By Lemma 2.4, $U_-(t)$ acts on the odd sector as $e^{-i\Phi(t)}$ times the identity: if the initial state is the vacuum, $U_-(t)|0\rangle=e^{-i\Phi(t)}|0\rangle$ with no photon creation; if the initial state is an arbitrary odd-sector state, every mode occupation and inter-mode phase relation is preserved. $\square$

---

## 5 Bridging Axiom B3: dispersion, RLC, threshold, and electron–positron pairs

### 5.1 Dispersion and group velocity

**Corollary 5.1 (Dispersion relation and group velocity).** By Theorem 3.3, for $k=1,3,\dots,n-1$,
$$
\omega_k=2\Omega\left|\sin\frac{\pi k}{n}\right|,\qquad
q_k=\frac{2\pi k}{na},\qquad
v_g(k):=\frac{d\omega}{dq}=\Omega a\cos\frac{\pi k}{n}=c\cos\frac{\pi k}{n}\le c,
$$
where $c:=\Omega a$. For $k\ll n$, $v_g\to c$ and $\omega_k\approx c|q_k|$; as $n\to\infty$, the lowest frequency $\omega_{\min}=2\Omega\sin(\pi/n)\to0$. The Poynting expectation satisfies $\langle\mathbf E\times\mathbf B\rangle\propto v_g\,|\langle\mathbf E\rangle|^2$.

*Proof.* $d\omega_k/dk=2\Omega(\pi/n)\cos(\pi k/n)$ and $dq_k/dk=2\pi/(na)$; their ratio gives $v_g=\Omega a\cos(\pi k/n)$; substituting $c=\Omega a$ gives $v_g\le c$. The long-wavelength limit follows from $\sin x\approx x$. $\square$

### 5.2 Exact isomorphism with the RLC/Fiedler spectral formula

**Theorem 5.2 (RLC correspondence).** Let $\lambda_k$ be the eigenvalues of $\Delta_\gamma$ and set $\omega_k^2=\Omega^2\lambda_k$. If the external mapping anchors satisfy
$$
\Omega^2=\frac{\kappa_V}{\kappa_I\Delta\tau^2},
$$
then
$$
\omega_k^2=\frac{\kappa_V}{\kappa_I\Delta\tau^2}\lambda_k,
$$
which is term-by-term identical to the relation in §5 of *Foundational Reconstruction of Classical Electrodynamics via Discrete Graph Topology and Bidirectional Causality*:
$$
\omega^2=\frac{\kappa_V}{\kappa_I\Delta\tau^2}\lambda_1=\frac1{LC}.
$$
In particular, for the lowest transverse mode $k=1$ ($\lambda_1=4\sin^2(\pi/n)$),
$$
\omega_1^2=\Omega^2\cdot4\sin^2\frac{\pi}{n}=\frac1{LC},
\qquad
\frac{2\Omega\sin(\pi/n)}{2\pi}=\frac{1}{2\pi\sqrt{LC}} .
$$
Here $(\kappa_V,\kappa_I,\Delta\tau,L,C)$ remain observation/engineering continuum-side inputs.

*Proof.* Comparing $\omega_k^2=\Omega^2\lambda_k$ with the spectral identity of the electrical paper and substituting the definition of $\Omega^2$ yields the identity; for $k=1$, $\lambda_1=4\sin^2(\pi/n)$. $\square$

### 5.3 Axiom B3 [New Axiom / External Input]

> **B3 (mass shell, external energy scale, and pair vertex)**
> 1. **Mass shell and scales**: the $Q_3$ electron–positron pair is treated as massive particles with the continuum-side mass shell
>    $$
>    E_\pm(\mathbf p)=\sqrt{m_e^2c^4+|\mathbf p|^2c^2},
>    $$
>    where the numerical value of $m_ec^2$ is calibrated by the external mass scale $c_0$; $c=\Omega a$, and $\hbar$ is Planck's constant. All these belong to the continuum/observation mapping side (G12 external input).
> 2. **Pair vertex**: allow the effective interaction
>    $$
>    H_{\mathrm{pair}}=g\sum_{\mathbf p,\mathbf q}\Big(a_{\mathbf p,\sigma}^\dagger b_{\mathbf q,-}^\dagger b_{\mathbf p-\mathbf q,+}+\text{h.c.}\Big),
>    $$
>    where $a$ is the single-photon operator and $b_-,b_+$ annihilate $e^-,e^+$; $g$ is an external dimensionless coupling; momentum conservation is explicit in the summation indices.
> 3. **External calibration**: $c_0,\hbar,\Omega,a,g$ are calibrated by observation/experiment; discrete topology does not fix their numerical values.

### 5.4 Topological selection rules of the pair vertex

**Theorem 5.3 (Topological selection rules for the $e^-e^+$ vertex).** The term in $H_{\mathrm{pair}}$ for $\gamma\to e^-+e^+$ satisfies:

1. charge: $Q(e^-)+Q(e^+)=(-e)+(+e)=0=Q(\gamma)$;
2. first Betti parity: $\beta_1(e^-)+\beta_1(e^+)=5+5=10\equiv0\pmod 2$, hence total $\deg=0$;
3. charge conjugation: $e^+=\mathcal C(e^-)$, $\sigma(e^+)=-\sigma(e^-)$, and $\mathcal C$ only flips edge polarities without changing the $Q_3$ skeleton $(8,12,5)$, $\beta_1$, or internal path count $N$, so $m(e^+)=m(e^-)$ in the structural sense;
4. $[Q,H_{\mathrm{pair}}]=0$ (on the Fock tensor-product space with additive charge).

*Proof.* Statements 1–3 follow directly from the charge paper's $Q=\sigma\cdot\deg\cdot e$, $\deg=\beta_1\bmod2$, axioms A0–A3, the $Q_3$ tuple $(V,E,\beta_1)=(8,12,5)$, and the explicit implementation of $\mathcal C$ on $Q_3$ flipping $3/12$ edges. For 4: each term annihilates a $Q=0$ photon and creates a pair with total charge $(-e)+(+e)=0$, so it commutes with $Q$. $\square$

### 5.5 Vacuum no-go and two-photon threshold

**Theorem 5.4 (Vacuum single-photon no-go and necessity of a spectator).** Under the mass shell of axiom B3, a single massless photon in vacuum (four-momentum $P_\gamma$ with $P_\gamma^2=0$) cannot decay into a massive $e^-e^+$ pair (total four-momentum $P_{\mathrm{pair}}$ with $P_{\mathrm{pair}}^2\ge4m_e^2c^2>0$). Thus single-photon pair creation requires a third body (nucleus/external field) to absorb recoil, or a second photon in $\gamma\gamma\to e^+e^-$; the threshold condition for the latter is
$$
s=P_{\gamma\gamma}^2\ge4m_e^2c^2
\quad\Longleftrightarrow\quad
E_\gamma\ge m_ec^2\ \text{(center-of-momentum frame)}.
$$

*Proof.* If four-momentum were conserved, $P_{\mathrm{pair}}=P_\gamma$, so the invariant-mass squares would be equal. However, the left-hand side has $P_\gamma^2=0$, while for the sum of two on-shell massive four-momenta $P_{\mathrm{pair}}^2\ge(2m_ec)^2>0$ (in the center-of-momentum frame $P_{\mathrm{pair}}=(E_1+E_2,\mathbf 0)$ with $E_i\ge m_ec^2$), a contradiction. $\square$

**Remark 5.1.** The mass shell and four-momentum conservation in Theorem 5.4 belong to the continuum-side input of B3; the discrete graph of SRE itself does not derive Lorentz invariance. The theorem is therefore a rigorous result in the extended model "original SRE + B1–B3", and must not be read as a derivation of momentum conservation from the original SRE axioms.

### 5.6 Scale non-derivability of the absolute threshold

**Theorem 5.5 (Absolute threshold cannot be derived from topological data).** Define
$$
\rho:=\frac{2m_ec^2}{\hbar\Omega}.
$$
Keeping all discrete topological data fixed ($M_n$, $P,S,D,Z$, $\beta_1$ parity, momentum labels $k$, occupation numbers and polarization selection rules) and rescaling $\Omega\mapsto s\Omega$ ($s>0$) sends $\rho\mapsto\rho/s$. Hence no function determined only by discrete dimensionless data can fix $\rho$, and therefore cannot fix the dimensional threshold $2m_ec^2=1.022\ \mathrm{MeV}$.

*Proof.* The discrete model depends only on the eigenvalues $e^{2\pi ik/n}$ of $S$, the parity of $k$, the dimension of $Z_-$, and the parity of $\beta_1$; all are invariant under rescaling $\Omega$ and relabeling units. Writing the threshold condition $E_\gamma\ge2m_ec^2$ in dimensionless form gives
$$
\frac{\hbar\omega_k}{2m_ec^2}=\frac{\omega_k/\Omega}{\rho}\ge1 .
$$
The numerator $\omega_k/\Omega=2|\sin(\pi k/n)|$ is fixed by discrete data, while the denominator $\rho$ is a free external calibration; hence unless $\rho$ (equivalently $c_0,\hbar,\Omega$) is supplied externally, the threshold is undetermined. $\square$

**Corollary 5.2 (What SRE can and cannot give).** Under B1–B3, SRE rigorously yields the layer dictionary for single photons/two polarizations/coherent states; the dispersion, group velocity, and RLC isomorphism; the charge/mass/Betti-parity selection rules of the pair vertex; and the vacuum single-photon no-go plus two-photon threshold condition. SRE does not yield the numerical value $1.022\ \mathrm{MeV}$, the value of $g$, cross sections or branching ratios, nor B1–B3 themselves.

---

## 6 Discussion

### 6.1 Relation to existing SRE documents

1. **Residual axiom and the light carrier**: this paper retains the ontological statement "light = mutually non-annihilating topological residual" and concretizes its free/physical part on $M_n$ as $Z_-$; $C_-$ is the gauge/longitudinal part. The difference from the light paper is that the $P=-1$ vertex odd sector ($V_-$) is not itself the transverse subspace of edge space; one must pass through the module isomorphism $V_-\cong Z_-$ (Lemma 2.3) and the decomposition $E_-=C_-\oplus Z_-$ (Lemma 2.2) to reach the transverse carrier $Z_-$.
2. **The $\mathbb Z_2/\mathbb Z_3$ grades**: the single photon $|1_\alpha\rangle$ here is a discrete quantum of the $\mathbb Z_2$ odd grade; mass, $c_0$, and the $\mathbb Z_3$ cyclic operator remain on the mass side. The pair vertex of B3 is the first explicitly written $\mathbb Z_2\to\mathbb Z_3\times\mathbb Z_3$ bridge (in the form of an effective $g$ vertex); its dynamical coefficient is not locked by topology.
3. **Reinterpretation of the $w$ channel**: the light paper calls $w$ a source scalar; Lemma 2.4 and Theorem 4.3 show that, after Fock quantization, $w$ is a common bias on the odd sector (chemical-potential-like) producing only a common phase; the actual radiation source is the mode-dependent current projection $J_\alpha$. This is a necessary correction to the existing semantics.
4. **Discrete Maxwell engine**: `C_cycle` in the old `Maxwell.py` has now been corrected to a genuine cycle basis of `D_edge` ($C_{\text{cycle}}D_{\text{edge}}=0$, $P_{\mathcal E}\perp P_{\mathcal F}$), but this implies $P_{\mathcal E}C_{\text{cycle}}^T=0$ and the linearized update has no oscillation. This paper therefore adopts the $H_\gamma$ definition of B1 for transverse dynamics; the old engine retains only its cohomology/gauge-projection bookkeeping meaning.

### 6.2 Why B1–B3 are necessary: three no-go statements

**Proposition 6.1 (If one insists on $H=L$, the odd photon sector is gapped).** If the vertex graph Laplacian $L(c,w)$ of $M_n$ is taken directly as the photon Hamiltonian, then by Lemma 2.1, on $V_-$,
$$
\mu_k=2c\left(1-\cos\frac{2\pi k}{n}\right)+2w,\quad k\ \text{odd},
\qquad
\mu_{\min}=2c\left(1-\cos\frac{2\pi}{n}\right)+2w\xrightarrow[n\to\infty]{}2w>0 .
$$
Thus the odd sector has a mass gap $\ge2w$ and cannot give a massless linear dispersion. The even sector ($k$ even) contains a zero mode and is gapless for small $k$, but is called the electron sector in the light paper. Therefore "odd sector = massless photon" and "$H=L$" cannot both hold; one must introduce the transverse wave operator $H_\gamma$ of B1 or otherwise specify another gapless wave operator.

**Proposition 6.2 ($w$-source no-go).** Lemma 2.4: an arbitrary scalar $w(t)$ produces only a common phase on the odd sector and creates no particles; hence the source→single-photon/classical-wave bridge cannot be completed with $w$ alone.

**Proposition 6.3 (Absolute threshold non-derivability).** Theorem 5.5: rescaling $\Omega\mapsto s\Omega$ leaves all discrete data unchanged while changing $\rho$, so $1.022\ \mathrm{MeV}$ cannot be uniquely determined by discrete dimensionless topological data.

The role of B1–B3 is therefore to supply **explicit bridging axioms / continuum-side inputs**: B1 provides the transverse two-polarization gapless carrier, B2 provides quantization and the mode-dependent source, and B3 provides the mass shell, scale calibration, and pair vertex. Removing any one of them breaks the corresponding bridge, as stated in Propositions 6.1–6.3.

### 6.3 Testable content and boundaries

Within B1–B3, the model yields the following checkable qualitative/structural criteria:

1. **Two polarizations and transversality**: every odd momentum mode has exactly two transverse polarizations; the longitudinal gauge part $C_-$ does not enter physical states.
2. **Linear dispersion and small-$k$ gaplessness**: $\omega_k=2\Omega|\sin(\pi k/n)|$, $v_g=c\cos(\pi k/n)\le c$, and $\omega\approx c|q|$ at long wavelengths; the non-relativistic lattice dispersion receives $O((qa)^2)$ corrections.
3. **Single photon vs classical wave**: a single photon is the $N=1$ Fock state; a classical electromagnetic wave is a coherent state with Poissonian $N$ statistics and relative field fluctuations $O(|\alpha|^{-1})$.
4. **Topological selection rules for pair creation**: $e^-+e^+$ has total charge $0$, even total $\beta_1$, opposite $\sigma$, and equal mass structure; single-photon pair creation in vacuum is forbidden, requiring a spectator or a second photon; the threshold inequality $E_\gamma\ge2m_ec^2$ holds, while its numerical value is set by the external $\rho$.
5. **Boundaries**: the model does not predict $c_0,g,1.022\ \mathrm{MeV}$, cross sections or branching ratios; nor can it claim that B1–B3 follow from the original SRE-v1.6 axioms. These negative statements are guaranteed rigorously (under the definitions of this paper) by Propositions 6.1–6.3 and Theorem 5.5.

---

## 7 Conclusion

This paper has addressed the three bridging gaps among "single photon—electromagnetic wave—electron–positron pair" in SRE and presented an explicitly axiomatized, internally consistent, and verifiable extended model:

1. **Algebraic skeleton**: on the oriented $M_n$, we rigorously proved $V_-\cong Z_-$, $E_-=C_-\oplus Z_-$ (each dimension $m$), the odd-momentum spectrum of $S$, and $L_{\mathrm{rung}}=2w\Pi_-$; the scalar $w$ produces only a common phase on the odd sector (Lemmas 2.1–2.4).
2. **B1 transverse carrier**: the physical transverse space is $E_-/C_-\cong Z_-$; two polarizations come from the transverse two-plane of a three-dimensional vector fibre; $H_\gamma=\hbar\Omega\sqrt{\Delta_\gamma}$ yields the exact spectrum $\omega_k=2\Omega|\sin(\pi k/n)|$, gaplessness in the continuum, the discrete wave equation, and the continuous Maxwell limit (Theorems 3.1–3.4).
3. **B2 quantization and source**: in bosonic Fock quantization, a single photon is $|1_{k\sigma}\rangle$ ($N=1$, $E=\hbar\omega_k$, $p=\hbar q_k$), coherent states reproduce classical transverse waves, and the radiation source must be a mode-dependent current $J_\alpha$; the scalar $w$ cannot serve as a source (Theorems 4.1–4.3).
4. **B3 dispersion, threshold, and pair creation**: $\omega_k$, the group velocity $v_g=c\cos(\pi k/n)$, and the RLC isomorphism (Theorem 5.2); the pair vertex satisfies $Q=0$, even $\beta_1$, opposite $\sigma$, and equal mass (Theorem 5.3); the vacuum single-photon no-go and two-photon threshold (Theorem 5.4); the absolute threshold $1.022\ \mathrm{MeV}$ cannot be derived from dimensionless topological data (Theorem 5.5).

In summary, when B1–B3 are accepted as new bridging axioms and continuum-side external inputs, the chain "residual—$\mathbb Z_2$ odd sector—transverse two polarizations—single-photon Fock state—classical coherent wave—dispersion/RLC—pair-creation selection rules" is internally closed and corresponds layer by layer. At the same time, strict propositions (Propositions 6.1–6.3 and Theorem 5.5) preserve the negative boundary on what the original axioms can do, preventing external inputs from being misreported as derivations of the original theory.

---

## References

[1] Yue Lu. Positioning of Light and Electromagnetic Waves in the SRE Framework: the Involutive $\mathbb Z_2$ Sector, the Cohomological Ladder, and "One Emission as One Closed→Open Transition". v1.0, 2026.

[2] Yue Lu. Emergence of Positive and Negative Electric Charge in the SRE Framework: Magnitude, Sign, and Numerical Verification. v1.1, 2026.

[3] Yue Lu. A Complete Characterization of the Electron within the SRE Framework: A Unified Account of Axiomatization, the Fine-Structure Constant, Molecular Computation, and Orbital Assignment. v1.0, 2026.

[4] Yue Lu. Mass Origin in the State–Relational–Entropy Framework: A Cyclic-Operator Formulation on Three-Ring $\mathbb Z_3$ Torsion. v1.0, 2026.

[5] Yue Lu. Foundational Reconstruction of Classical Electrodynamics via Discrete Graph Topology and Bidirectional Causality. v1.1-rev, 2026.

[6] Yue Lu. Rigorous Reconstruction of Maxwell's Field Equations via Purely Dimensionless Graph Cohomology and Global Evolution Steps. v2.1, 2026.

[7] Yue Lu. Emergence of Classical Mechanics from Discrete Causal-Information Networks: Ontological Mapping and Effective-Theory Limits within Status–Relational–Entropy (SRE) Dynamics. v1.0, 2026.

[8] Yue Lu. Status–Relational Entropy (SRE) Dynamics: Usage Specification and Theoretical Context (v1.6 Suite Edition). v1.6, 2026.

[9] Yue Lu. SRE Dynamics Topological Paradigm for Composite Elementary Particles and Emergent Relational Space. v1.1-rev, 2026.

[10] M. E. Peskin, D. V. Schroeder. An Introduction to Quantum Field Theory. Addison-Wesley, 1995.

---

## Appendix A Notation

| Symbol | Meaning |
|---|---|
| $n=2m$ | vertex count/edge parameter of $M_n$ |
| $S$, $P=S^m$ | cyclic shift, involution |
| $L(c,w)$ | weighted graph Laplacian |
| $B$, $D_{\mathrm{edge}}$ | edge–vertex incidence/boundary matrix |
| $C=\mathrm{im}B^T$, $Z=\ker B$ | cut space, cycle space |
| $V_\pm,E_\pm,C_\pm,Z_\pm$ | $P=\pm1$ eigenspaces |
| $\Delta_\gamma=2I-S-S^{-1}$ | transverse translation wave operator on $Z_-$ |
| $H_\gamma=\hbar\Omega\sqrt{\Delta_\gamma}$ | transverse photon wave operator |
| $q_k=2\pi k/(na)$ | physical momentum |
| $\omega_k=2\Omega|\sin(\pi k/n)|$ | mode frequency |
| $|1_{k\sigma}\rangle=a_{k\sigma}^\dagger|0\rangle$ | single-photon state |
| $J_\alpha$ | mode-dependent edge-current projection source |
| $\beta_1=5$ ($Q_3$) | first Betti number of the electron skeleton |
| $\sigma\in H^1(G;\mathbb Z_2)$ | charge-sign channel/holonomy class |

## Appendix B Numerical checks (within the model)

1. $M_n$ ($n=6,8,10,60$), with oriented edges: $\dim E_+=m$, $\dim E_-=2m$, $\dim V_\pm=m$, $\dim C_-=m$, $\dim Z_-=m$, $\dim Z_+=1$; the momentum labels of $S$ on $Z_-$ are all odd $k$ ($n=60$: $1,3,\dots,59$, 30 in total).
2. Eigenvalues of $\Delta_\gamma$: $4\sin^2(\pi k/n)$; for $n=60$, $\omega_{\min}/\Omega=2\sin(\pi/60)=0.104672$ and $\omega_{\max}<2\Omega$; $v_g=\Omega a\cos(\pi k/n)\le c$.
3. Gauge quotient: $E_-=C_-\oplus Z_-$ holds for all the above $n$; $B^T|_{V_-}$ has full rank $m$.
4. Old `Maxwell.py` (for comparison only, not used for the wave equation here): after fixing the cycle basis, $C_{\text{cycle}}D_{\text{edge}}=0$, $P_{\mathcal E}+P_{\mathcal F}=I$, $P_{\mathcal E}P_{\mathcal F}\approx0$, and $P_{\mathcal E}C_{\text{cycle}}^T\approx2.6\times10^{-16}$; the linearized spectrum has $\lvert\lambda\rvert=1$ (no oscillation); the Gauss bookkeeping residual is about $7.1\times10^{-15}$.
5. Charge/pairing: for $Q_3$, $V=8,E=12,\beta_1=5,\deg=1$; for two $Q_3$'s merged (disjoint/bridged/shared vertex), $\beta_1=10$ and $\deg=0$; $\mathcal C$ flips $3/12$ edges, preserves the skeleton, and yields a nontrivial holonomy class.

## Appendix C Axiom–theorem dependencies

| Result | Depends on |
|---|---|
| Lemmas 2.1–2.4 | original SRE structures $M_n$, $P,S$, Laplacian definitions (pure algebra) |
| Theorems 3.1–3.4 | Lemmas 2.2–2.3 + Axiom B1 |
| Theorems 4.1–4.3 | Theorems 3.3–3.4 + Axioms B1,B2; Theorem 4.3(2) uses Lemma 2.4 |
| Corollary 5.1, Theorem 5.2 | Theorem 3.3 + external mapping anchors $\kappa_V,\kappa_I,\Delta\tau$ |
| Theorem 5.3 | original SRE charge/electron papers (charge functional, $\mathcal C$, $Q_3$ skeleton) + Axiom B3 vertex |
| Theorem 5.4 | Axiom B3(1) mass shell + four-momentum conservation |
| Theorem 5.5 | scale-invariant structure of the discrete model (Lemmas 2.1–2.3, Theorem 3.3) |
| Proposition 6.1 | Lemma 2.1 (odd-sector gap when $H=L$) |
| Proposition 6.2 | Lemma 2.4 |
| Proposition 6.3 | same as Theorem 5.5 |
