# SRE-Dynamics-Inspired Multipath Topological Flow Purification Architecture and Local Operator Implementation

**Version**: 1.1 (criterion revision)

> Revision note: This version keeps the local $2\times2$ cross-spectral matrix and streaming architecture of version 1.0, but replaces the normalized eigenvalue spacing $s$ by the magnitude-squared coherence $\gamma^2$ as the primary single-path/multipath discriminator. $s$ and the condition number $\kappa$ are retained only as auxiliary features. The RMT/GUE/Poisson mapping is downgraded to a heuristic; the scope where local methods can outperform global ones is made explicit; an experimental validation protocol is supplied. No experimental validation is claimed.

## Abstract

Using the conceptual framework of Status–Relational Entropy (SRE) Dynamics, this paper presents a local, low-latency architecture for multipath topological flow purification. The complex responses of two adjacent channels are used to form a $2\times2$ complex Hermitian cross-spectral matrix $M(f)$. The single-path coherent flow is separated from multipath/incoherent superposition by the rank–coherence criterion

$$
\gamma^2(f)
=
\frac{|\langle X_0X_1^*\rangle|^2}
{\langle|X_0|^2\rangle\langle|X_1|^2\rangle},
\qquad
\det M(f)=AB(1-\gamma^2(f)).
$$

When $\gamma^2\to1$, $\det M\to0$ and the matrix is rank‑1; when $\gamma^2<1$, the matrix is full rank. This criterion is invariant under channel gain scaling and directly corresponds to matrix rank. The normalized eigenvalue spacing $s$ used in version 1.0 is affected by power imbalance and ensemble normalization and is no longer the primary discriminator. The closed-form solution, streaming mask, and local processing architecture are retained; the applicability limits of localization and an experimental validation protocol are given.

**Keywords**: SRE dynamics; multipath purification; local cross-spectral matrix; magnitude-squared coherence; matrix rank; streaming operator; coherence detection

## 0 Revision Summary (1.0 → 1.1)

1. **Primary criterion**: single-path/multipath is determined by $\gamma^2$ or the equivalent $\det M$, not by $s$.
2. **Auxiliary features**: $s=\Delta\lambda/E[\Delta\lambda]$ and $\kappa$ are auxiliary only; $\kappa$ is monotone in coherence only after channel power normalization.
3. **RMT bridge**: the $s$-to-GUE/Poisson mapping of version 1.0 is retained only as a heuristic, not as a primary decision rule.
4. **Local vs global**: the conditions under which localization has an advantage (low latency, nonstationarity, large arrays) are stated; the advantages of the global coherence matrix (multi-source resolution, statistical efficiency) are also stated.
5. **Validation boundary**: claims of “robust verification” are removed; a reproducible validation protocol is given, without claiming measured results.

---

## 1 Introduction and Multipath Mapping

### 1.1 Difficulty of Global Processing

SRE Dynamics views a propagation network as a statistical structure formed by many local relations. In engineering, constructing and inverting a full $N\times N$ propagation matrix has three costs:

- dimension explosion;
- loss of transient/nonstationary multipath structure due to global averaging;
- distributed/edge nodes cannot obtain globally synchronized data.

Thus a local $2\times2$ cross-spectral matrix between adjacent channels is a low-latency, streaming-friendly approximation. However, **localization is not universally better than globalization**; it sacrifices global statistical efficiency and multi-source resolution. Its advantage holds only under the conditions in §5.

### 1.2 Multipath Mapping

- **Direct causal path**: adjacent channels are approximately linearly coherent; the local cross-spectral matrix is approximately rank‑1.
- **Complex multipath**: incoherent reflections, scattering, or feedback introduce uncorrelated components; the matrix becomes full rank.

---

## 2 Local Complex Feature-Space Operator and Rank Change

### 2.1 Cross-Spectral Matrix

Let $X_0(f),X_1(f)$ be the complex responses of two adjacent channels. Define

$$
M(f)=E\left[
\begin{pmatrix}X_0\\ X_1\end{pmatrix}
\begin{pmatrix}X_0^* & X_1^*\end{pmatrix}
\right]
=
\begin{pmatrix}
A & C\\
C^* & B
\end{pmatrix},
$$

with

$$
A=\langle|X_0|^2\rangle,\quad
B=\langle|X_1|^2\rangle,\quad
C=\langle X_0X_1^*\rangle.
$$

$M$ is Hermitian, $A,B\ge0$, and $|C|^2\le AB$.

### 2.2 Correct Criterion: Coherence and Determinant

Define the magnitude-squared coherence

$$
\boxed{
\gamma^2(f)
=
\frac{|C|^2}{AB}
=
\frac{|\langle X_0X_1^*\rangle|^2}
{\langle|X_0|^2\rangle\langle|X_1|^2\rangle}
}
$$

For $A>0,B>0$, $\gamma^2\in[0,1]$, and

$$
\det(M)=AB-|C|^2=AB(1-\gamma^2).
$$

Thus

| State | $\gamma^2$ | $\det M$ | Rank(M) |
|---|---|---|---|
| Ideal single coherent path | $\gamma^2=1$ | $0$ | 1 |
| Partially coherent/multipath | $0<\gamma^2<1$ | $>0$ | 2 |
| Fully incoherent | $\gamma^2=0$ | $AB$ | 2 |

Hence

$$
\boxed{
\text{single coherent path}\iff \gamma^2\approx1
\iff \det M\approx0;
}
$$

$$
\boxed{
\text{multipath/incoherent}\iff \gamma^2<1
\iff \det M>0.
}
$$

### 2.3 Basic Properties of $\gamma^2$

1. **Gain invariance**: if $X_0\to cX_0$, $X_1\to dX_1$ with $c,d>0$, then $A\to c^2A$, $B\to d^2B$, $|C|^2\to c^2d^2|C|^2$, so $\gamma^2$ is unchanged.
2. **Finite-sample bias**: finite-window estimates $\hat\gamma^2$ are biased upward at true $\gamma^2=0$. Use Welch/time smoothing and optionally
   $$
   \gamma^2_{\mathrm{corr}}
   =
   \max\!\left(0,\,
   \frac{\hat\gamma^2-1/N_w}{1-1/N_w}
   \right),
   $$
   where $N_w$ is the number of independent averaged segments.
3. **Denominator protection**: when $A$ or $B$ is near zero, use
   $$
   \gamma^2
   =
   \frac{|C|^2}{AB+\varepsilon}
   $$
   or reject the pair if channel energy is below the noise floor.

---

## 3 Auxiliary Statistics: $\Delta\lambda$, $\kappa$, and $s$

### 3.1 Eigenvalues and Condition Number

For the $2\times2$ Hermitian matrix,

$$
\lambda_{\pm}
=
\frac{A+B\pm\Delta\lambda}{2},
\qquad
\Delta\lambda
=
\sqrt{(A-B)^2+4|C|^2}.
$$

The closed-form solution of version 1.0 remains valid, but

$$
\Delta\lambda
=
\sqrt{(A-B)^2+4AB\gamma^2}
$$

depends on both power imbalance $(A-B)$ and coherence $\gamma^2$; it is not a pure coherence measure.

The condition number

$$
\kappa
=
\frac{\lambda_{\max}}{\lambda_{\min}}
=
\frac{\operatorname{Tr}M+\Delta\lambda}
{\max(\operatorname{Tr}M-\Delta\lambda,\varepsilon)}
$$

also depends on power imbalance. Only after channel power normalization (e.g. $A=B$) does

$$
\lambda_\pm=A(1\pm\gamma),\qquad
\kappa=\frac{1+\gamma}{1-\gamma},
$$

hold, making $\kappa$ monotone in coherence. Therefore **$\kappa$ is auxiliary only and cannot replace $\gamma^2$ equivalently.**

### 3.2 Normalized Spacing $s$

Version 1.0 defined

$$
s(f)=\frac{\Delta\lambda(f)}{E_f[\Delta\lambda]}.
$$

This may remain an auxiliary feature for spectral-spacing shape, but cannot be the sole rank/coherence criterion. Counterexample:

- coherent single path: $A=100,B=1,C=10$ gives $\gamma^2=1$, $\Delta\lambda=101$;
- incoherent full rank: $A=100,B=1,C=0$ gives $\gamma^2=0$, $\Delta\lambda=99$.

Their $s$ values are almost identical while their ranks differ. Therefore the thresholds $s<0.4$ and $0.4\le s\le1.6$ are no longer used as primary classification boundaries.

### 3.3 Positioning of the RMT/GUE/Poisson Mapping

The 1.0 mapping from $s$ to GUE Wigner surmise or Poisson statistics is retained only as a heuristic:

1. whether a single-frequency $2\times2$ matrix is a random-matrix ensemble sample needs additional assumptions;
2. the distribution of $s$ depends on channel power, window length, noise, and band selection;
3. the thresholds $0.4$ and $1.6$ are not universal constants derived from first principles.

Thus $s$ and RMT features are auxiliary visualization/gating quantities; the primary criterion is $\gamma^2$.

---

## 4 Streaming Operator Protocol

| Stage | Action | Output |
|---|---|---|
| Step 1 | Input complex time-frequency streams of $M$ channels | local channel pairs |
| Step 2 | Estimate $A,B,C$ on a sliding window | $2\times2$ cross-spectral matrix per pair |
| Step 3 | Compute $\gamma^2(f)$ and $\det M$ | primary criterion |
| Step 4 | Optionally compute $\Delta\lambda,\kappa,s$ | auxiliary features |
| Step 5 | Build a smooth mask from $\gamma^2$ | purification mask |
| Step 6 | Apply mask and inverse transform | purified signal flow |
| Step 7 | Boundary smoothing and energy protection | output |

### 4.1 Mask Construction

$$
\mathrm{Mask}(f)=
\begin{cases}
1, & \gamma^2(f)\ge \gamma_{\mathrm{hi}}^2,\\
T(\gamma^2(f)), & \gamma_{\mathrm{lo}}^2<\gamma^2(f)<\gamma_{\mathrm{hi}}^2,\\
g_{\min}, & \gamma^2(f)\le \gamma_{\mathrm{lo}}^2,
\end{cases}
$$

where $0\le g_{\min}\le1$, $T$ is a monotone transition, and $\gamma_{\mathrm{lo}}^2,\gamma_{\mathrm{hi}}^2$ must be calibrated from a noise model or development set, not treated as universal constants. One simple choice:

$$
T(\gamma^2)
=
g_{\min}+(1-g_{\min})
\frac{\gamma^2-\gamma_{\mathrm{lo}}^2}
{\gamma_{\mathrm{hi}}^2-\gamma_{\mathrm{lo}}^2}.
$$

$\kappa$ and $s$ may form an auxiliary branch (e.g. a more conservative attenuation when $\gamma^2$ is near threshold and $s$ is anomalous), but must not alone trigger the main mask.

---

## 5 Scope of Local vs Global Processing

| Scenario | Local $2\times2$ | Global $N\times N$ |
|---|---|---|
| Large array, streaming, real-time | low complexity, easy parallelism | eigen-decomposition expensive, high latency |
| Nonstationary/rapidly varying multipath | short window tracks local change | global averaging smooths transients |
| Distributed/edge nodes | only adjacent-channel communication | requires global synchronization and aggregation |
| Weak signals, multiple sources, long-range coherence | limited two-channel information | resolves more sources, higher statistical efficiency |
| Need globally consistent topology | local decisions may conflict | yields global coherence structure |

Localization is advantageous when the local correlation time is shorter than the global window, the array is large enough that $O(N^3)$ decomposition is unacceptable, and multipath is approximately locally stationary. Conversely, if multi-source separation or a global coherence tensor is required, a local $2\times2$ block contains insufficient information.

---

## 6 Experimental Validation Protocol

No measured results are claimed here. Validation should include:

### 6.1 Synthetic Data

1. Coherent single path:
   $$
   X_1(f)=\alpha e^{-j\Delta\theta(f)}X_0(f);
   $$
2. Multipath:
   $$
   X_1(f)=\alpha e^{-j\Delta\theta(f)}X_0(f)
   +\sum_k \beta_k e^{-j\phi_k}X_k(f)+\eta(f).
   $$

Vary SNR, channel power ratio $\alpha$, number of multipaths/reverberation time, window length, and averaging segments $N_w$.

### 6.2 Comparison Metrics

Compare primary $\gamma^2/\det M$, auxiliary $s$, raw and power-normalized $\kappa$, and the 1.0 $s$-threshold method. Report ROC/AUC, detection probability vs false alarm, robustness to channel gain scaling, and sensitivity to SNR and $N_w$.

### 6.3 Local vs Global

On the same data, compare local $2\times2$ decisions with the full $N\times N$ coherence matrix: accuracy, runtime, memory, and decision consistency.

### 6.4 Real Multipath Data

Suggested data: underwater acoustic/fjord multipath recordings, room impulse responses/microphone arrays, controlled reverberation experiments. If used for downstream denoising, report SNR, STOI/PESQ, transient distortion, and latency in addition to classification accuracy.

---

## 7 Limitations and Conclusion

### 7.1 Limitations

1. Finite-sample $\gamma^2$ is biased; need bias correction or sufficient averaging.
2. When $A$ or $B$ is near zero, coherence needs regularization.
3. Local $2\times2$ cannot by itself resolve multiple sources.
4. Thresholds $\gamma_{\mathrm{lo}}^2,\gamma_{\mathrm{hi}}^2$ depend on the noise environment; they are not universal constants.
5. The RMT/GUE/Poisson mapping is heuristic, not a rigorous universal theory.
6. No complete experimental results are provided here; “robustly verified” is not claimed.

### 7.2 Conclusion

This revision retains the local $2\times2$ cross-spectral matrix, closed-form solution, and streaming architecture of version 1.0, while establishing that:

- the primary single-path/multipath criterion is the magnitude-squared coherence $\gamma^2$ or equivalently $\det M$;
- $s$ and $\kappa$ are auxiliary features only;
- localization has conditional advantages over globalization;
- synthetic and real multipath experiments are required before claiming efficacy.

This version therefore presents a self-consistent, testable architecture proposal, not a completed engineering validation.
