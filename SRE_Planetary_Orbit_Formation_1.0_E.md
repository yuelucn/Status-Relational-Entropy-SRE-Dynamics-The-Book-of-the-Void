# The Formation of Planetary Orbits from the SRE Perspective

Author: Yue Lu  
Version: 1.0

[Resource & Availability Statement] This framework is built on Status–Relational Entropy (SRE) Dynamics. All theoretical materials are archived in the open Zenodo repository. **This document suite includes systematic papers, application development, scientific hypotheses, complete algebraic derivations of the operators, and simulation code, all fully open-source.**

> Author's GitHub repository:
>
> https://github.com/yuelucn/Status-Relational-Entropy-SRE-Dynamics-The-Book-of-the-Void
>
> AI-assisted reading space on Tencent Docs (accessible on PC and WeChat mobile):
>
> https://docs.qq.com/space/DUkRjYUtNWFdyV253
>
> Under the SRE principle, the foundations of classical physics originate from information statistics.

**Abstract**: This paper uses the language of Status–Relational Entropy (SRE) Dynamics to explain why planetary orbits appear elliptical. The central claim is that the ellipse is not a geometric shape placed into space in advance; it is the result of the periodic evolution of the “dissipation–compensation spectral distance” between a central body and an orbiting body in a Rank=4 central field. Starting from the definition of spectral distance, the paper first explains what SRE internal time means, then derives the relation between the radial variable and the angular phase, obtains the Binet equation and its solution, explains how the closed trajectory corresponds to an elliptical orbit, and gives Kepler's third law. The corresponding Lean 4 machine-verification files and boundary conditions are listed at the end.

---

## 0 In one sentence

In SRE, a planetary orbit is not “an ellipse in a pre-existing Euclidean space”; it is the stable periodic oscillation formed by the dissipation–compensation distance between two spectral states as it evolves. Under the condition that the spectral distance can be approximated by a two-dimensional Euclidean metric on the orbital scale, this closed trajectory appears as an ellipse.

---

## 1 The question: where does the ellipse come from?

Classical mechanics usually specifies positions and velocities in space first, and then proves that under a central inverse-square gravitational force the orbit is an ellipse. In that account the ellipse is “a solution of the equations of motion”, but space itself is presupposed.

SRE reverses the order: spatial distance itself is a product of dissipation–compensation settlement. Therefore three questions must be answered first:

1. What determines the “distance” between two nodes?
2. How does this distance change with evolution?
3. Under what conditions does its trajectory close into an ellipse?

The discussion below follows these three steps.

---

## 2 How two spectra form a single scalar spectral distance

Let the spectral measurement states of two nodes $i,j$ be $\sigma_i,\sigma_j$. SRE defines the dissipation scalar

$$
D_{ij}=\ln\left(1+\frac{\sigma_i\sigma_j}{\varepsilon_{\mathrm{mach}}}\right),
$$

the compensation operator

$$
C(D)=\alpha^{-1}\sin^2(\pi\alpha D),
$$

and the squared macroscopic spectral distance

$$
R_{ij}^2
=
\operatorname{Tr}\!\big(\hat{\mathcal D}_{ij}\hat{\mathcal C}_{\mathrm{comp}}\big)
e^{-\gamma\mu_{\mathrm{loss}}}.
$$

In the radial scalar sector the trace inner product reduces to $D_{ij}C(D_{ij})$, so that

$$
R_{ij}^2
=
D_{ij}\,C(D_{ij})\,e^{-\gamma\mu_{\mathrm{loss}}}.
$$

When $D_{ij}\ge0$ and $\alpha>0$, $R_{ij}$ is a non-negative real number, and we may define

$$
R_{ij}=\sqrt{R_{ij}^2}.
$$

The meaning of this step is: **the distance between two points is no longer an “a priori coordinate difference”; it is a scalar distance $R$ obtained from the two nodes' spectral states through dissipation and compensation.**

Furthermore, in a spherically symmetric central radial sector, if the dissipation and compensation operators are written on the radial mode $v$ as

$$
(\hat{\mathcal D})_{ij}=D\,v_i v_j,\qquad
(\hat{\mathcal C})_{ij}=C\,v_i v_j,
\qquad \sum_i v_i^2=1,
$$

then the trace inner product of these non-diagonal matrices still reduces to a scalar:

$$
\operatorname{Tr}\!\big(\hat{\mathcal D}\hat{\mathcal C}\big)=D C.
$$

This part corresponds to the Lean files `SRE_Kepler_SpectralDistance_1.0.lean` and `SRE_Kepler_SphericalReduction_1.0.lean`; `SRE_Kepler_RotationAction_1.0.lean` supplies the group-theoretic statement that a matrix commuting with sign reflections and permutations is scalar.

---

## 3 How SRE derives time: what “time” means here

In SRE, time is not an external coordinate that exists from the outset. It is a quantity read out from each evolution step. A network has no pre-given “seconds”; it has only the number of evolution steps $n$, and the amount of change that occurs in the world at each step.

For step $n$, define the average amount of change at that step by

$$
\Omega(n)=\frac{1}{n^2}\sum_{i,j} a_{ij}(n),
$$

where $a_{ij}(n)\in[0,1]$ measures the activation/settlement of the relation at step $n$. Accumulating the change over all steps gives the **emergent time**

$$
T_{\mathrm{em}}(n)
=
\sum_{k=1}^{n-1}\Omega(k).
$$

The SRE saturation law gives $\Omega(n)\to1$, with

$$
1-\Omega(n)
=
c(\lambda)\frac{\ln n}{\sqrt n}\bigl(1+o(1)\bigr),
$$

so

$$
T_{\mathrm{em}}(n)=n-O(\sqrt n\,\ln n).
$$

This means that when one calibrates a clock by “how much change has happened in the world”, $n$ becomes a uniform time asymptotically, but at finite step number the two are not exactly equal.

SRE has another clock as well: the memory-horizon clock

$$
\tau_{\mathrm{mem}}(n)\propto\sqrt n.
$$

It is not proportional to $T_{\mathrm{em}}$, and the two cannot both be rescaled to run uniformly. Hence “time” in SRE is not an absolute property carried by the system; it is a derived quantity obtained after choosing a way to read a clock. This paper takes $T_{\mathrm{em}}$, calibrated by world change, as the dynamical time; all dotted derivatives (such as $\dot R$ and $\dot\theta$) are with respect to this internal time, not with respect to a pre-given external second.

Therefore:

- the orbital period $T$ is a period in internal time, i.e. the number of steps / amount of change required for one closed evolution cycle;
- to convert $T$ into seconds, an external time anchor $\tau_0$ is required;
- but the ratio in Kepler's third law,
  $$
  \frac{T_1^2/a_1^3}{T_2^2/a_2^3},
  $$
  is independent of the external time anchor and length anchor: $\tau_0$ and $\ell$ cancel between numerator and denominator. SRE can therefore discuss this ratio directly without using “seconds” or “metres”.

This is why the paper can build $h=R^2\dot\theta$, radial kinematics, and the Binet equation on SRE internal time: time is first read out from evolution, and the radial distance $R$ and angular phase $\theta$ then unfold on this clock.

---

## 4 The angular phase $\theta$ and the radial variable $u$

We now consider only planar motion in a central field. Let the spectral distance be $R$, the angular phase be $\theta$, and time be parametrized by the evolution step.

### 4.1 Conservation of angular momentum

A central force acts only along the radial direction, so angular momentum is conserved:

$$
h=R^2\dot\theta=\text{constant}.
$$

If $R\ne0$, this can be written as

$$
\dot\theta=\frac{h}{R^2}.
$$

### 4.2 Setting $u=1/R$

Define

$$
u=\frac1R.
$$

Then

$$
\dot\theta=h u^2.
$$

Differentiate $R$ once with respect to time:

$$
\frac{dR}{d\theta}
=
\frac{d}{d\theta}(u^{-1})
=
-\frac{u'}{u^2},
\qquad
u'=\frac{du}{d\theta}.
$$

Hence

$$
\dot R
=
\frac{dR}{d\theta}\dot\theta
=
\left(-\frac{u'}{u^2}\right)(h u^2)
=
-h u'.
$$

Differentiating once more with respect to time:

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

The angular term is

$$
R\dot\theta^2
=
\frac1u (h u^2)^2
=
h^2u^3.
$$

Therefore the radial acceleration is

$$
a_R=\ddot R-R\dot\theta^2
=
-h^2u^2u''-h^2u^3
=
-h^2u^2(u''+u).
$$

This is the key step through which the angular phase $\theta$ enters the Binet equation: **the second derivative of $u=1/R$ with respect to $\theta$ is not an extra assumption; it follows term by term from $\dot\theta=h u^2$ and radial kinematics.**

---

## 5 The Rank=4 central acceleration and the Binet equation

In the Rank=4 branch of SRE, neglecting the constant correction term and the chiral correction term, the central inverse-square acceleration is

$$
a_{\mathrm{SRE}}(R)
=
-\frac{2\alpha_{\mathrm{scale}}\mathcal W}{R^2}.
$$

Set

$$
\mu\equiv 2\alpha_{\mathrm{scale}}\mathcal W,
\qquad
u=\frac1R,
$$

so that

$$
a_{\mathrm{SRE}}
=
-\mu u^2.
$$

Equating this with the radial acceleration formula

$$
a_R=-h^2u^2(u''+u)
$$

gives

$$
-h^2u^2(u''+u)=-\mu u^2.
$$

For $u\ne0$ and $h\ne0$, cancelling $-u^2$ yields the Binet equation:

$$
\boxed{\;u''+u=\frac{\mu}{h^2}\;}
$$

where primes denote differentiation with respect to $\theta$. This step is formalized in the Lean file `SRE_Kepler_BinetDerivation_1.0.lean` as the theorem `sre_rank4_binet_equation`.

---

## 6 Solutions of the Binet equation and the periodic oscillation of spectral distance

For the Binet equation

$$
u''+u=A,\qquad A=\frac{\mu}{h^2},
$$

one solution is

$$
\boxed{
u(\theta)=A\left(1+e\cos(\theta-\theta_0)\right)
}
$$

where $e$ and $\theta_0$ are integration constants. Substituting back verifies

$$
u''(\theta)+u(\theta)=A.
$$

This verification corresponds to `binet_solution` and `binet_equation_solution` in the Lean file `SRE_Kepler_Binet_1.0.lean`.

Restoring $R=1/u$:

$$
\boxed{
R(\theta)
=
\frac{1/A}{1+e\cos(\theta-\theta_0)}
=
\frac{p}{1+e\cos(\theta-\theta_0)}
}
$$

where

$$
p=\frac{1}{A}=\frac{h^2}{2\alpha_{\mathrm{scale}}\mathcal W}
=\frac{h^2}{\mu}.
$$

Therefore, **the spectral distance $R$ oscillates periodically with the angular phase $\theta$**:

- when $e=0$, $R$ is constant and the orbit is a circle;
- when $0<e<1$, $R$ oscillates between
  $$
  R_{\min}=\frac{p}{1+e},\qquad
  R_{\max}=\frac{p}{1-e};
  $$
- when $e\ge1$, the motion is no longer a bounded closed ellipse.

This is what “the formation of the ellipse” means precisely in SRE language: **there is no ellipse in advance; rather, the spectral distance $R(\theta)$ forms a bounded periodic oscillation for $0<e<1$ and closes into a conic section in the $(R,\theta)$ plane.**

---

## 7 Why this closed curve is an ellipse

In two-dimensional polar coordinates, the equation

$$
R=\frac{p}{1+e\cos(\theta-\theta_0)}
\qquad(0<e<1)
$$

is the equation of an ellipse with its focus at the origin. Its geometric parameters are:

- semi-latus rectum $p=a(1-e^2)$;
- semi-major axis
  $$
  a=\frac{p}{1-e^2};
  $$
- semi-minor axis
  $$
  b=a\sqrt{1-e^2};
  $$
- the two extreme radii
  $$
  R_{\min}=a(1-e),\qquad
  R_{\max}=a(1+e).
  $$

The Lean file `SRE_Kepler_Third_Law_1.0.lean` verifies the algebraic relations $p=a(1-e^2)$ and $b^2=a^2(1-e^2)$, as well as the elimination from $h^2=\mu a(1-e^2)$ to $T^2=4\pi^2a^3/\mu$; `SRE_Kepler_EuclideanEllipse_1.0.lean` further verifies that in two-dimensional Euclidean coordinates $(x,y)=(R\cos\theta,R\sin\theta)$ this polar equation satisfies the ellipse equation $(x+ae)^2/a^2+y^2/b^2=1$.

### 7.1 The effective spectral-metric condition

What is called an “ellipse” here requires an explicit coordinate condition, not a vague “observational projection”. More precisely, on the orbital scale near the central body the spectral distance between two points must be approximately expressible in two-dimensional Euclidean polar coordinates:

$$
ds^2\simeq dR^2+R^2d\theta^2,
$$

equivalently, the spectral distance between any two points approximately satisfies the Euclidean law of cosines:

$$
R_{ij}^2
\simeq
R_i^2+R_j^2-2R_iR_j\cos(\theta_i-\theta_j).
$$

Moreover, $\theta$ must be the angular coordinate of this effective metric. If this condition holds, then $R(\theta)=p/(1+e\cos(\theta-\theta_0))$ is an ellipse in these two-dimensional coordinates; if the spectral metric is curved, anisotropic, or drifts non-negligibly with evolution on the orbital scale, the trajectory will precess or deform and cannot strictly be called an ellipse.

The three-dimensional case requires one more step: one must first use the spherically symmetric spectral metric and conservation of angular momentum to show that the orbit lies in a two-dimensional plane, and only then may the above polar equation be used within that plane. The paper currently treats this as a central-field approximation condition; it is an “effective spectral-metric condition”, not an automatically established observational conclusion.

---

## 8 Orbital period and Kepler's third law

By conservation of angular momentum, the areal velocity is

$$
\frac{dA}{dt}=\frac12 R^2\dot\theta=\frac h2.
$$

The area of the ellipse is

$$
\mathcal A=\pi ab
=
\pi a^2\sqrt{1-e^2}.
$$

Hence the period is

$$
T
=
\frac{\mathcal A}{h/2}
=
\frac{2\pi a^2\sqrt{1-e^2}}{h}.
$$

Squaring and using $h^2=\mu a(1-e^2)$:

$$
T^2
=
\frac{4\pi^2a^4(1-e^2)}{h^2}
=
\frac{4\pi^2a^4(1-e^2)}{\mu a(1-e^2)}
=
\frac{4\pi^2}{\mu}a^3.
$$

That is,

$$
\boxed{
T^2=\frac{4\pi^2}{2\alpha_{\mathrm{scale}}\mathcal W}a^3
}
$$

For the same central body, $\alpha_{\mathrm{scale}}\mathcal W$ is fixed, so

$$
\frac{T_1^2/a_1^3}{T_2^2/a_2^3}=1.
$$

This is a purely dimensionless ratio independent of external length or time anchors; this is precisely the form of Kepler's third law that SRE can provide.

---

## 9 What SRE contributes and the limits of applicability

### 9.1 Specific contributions

1. **Distance is not a presupposed coordinate**: $R$ is defined by the dissipation–compensation trace inner product of the two nodes' spectral states;
2. **The ellipse is not a presupposed geometry**: the periodic oscillation of $R(\theta)$ is forced jointly by the Rank=4 central acceleration and conservation of angular momentum;
3. **Ratios are predictable**: the dimensionless ratio $T^2/a^3$ requires no external scale;
4. **Phases are distinguishable**: the Rank=2 branch gives $T^2\propto a^2$, while the Rank=4 branch gives $T^2\propto a^3$; if a phase transition occurs, the exponent should change.

### 9.2 Limits of applicability

The derivation above uses the following conditions:

1. The Rank=4 branch, with the central inverse-square term dominant;
2. Neglect of the constant term $-\gamma c_{\mathrm{eff}}^2/4$ and the chiral correction $\Gamma_{\mathrm{chiral}}$, or their treatment as small perturbations;
3. The spectral distance reduces to a single radial variable $R$ on the orbital scale;
4. The central field is approximately spherically symmetric and quasi-static;
5. The effective spectral metric on the orbital scale is approximately the two-dimensional Euclidean metric $ds^2\simeq dR^2+R^2d\theta^2$, and the three-dimensional orbit has already been restricted to that two-dimensional plane by angular-momentum conservation.

Without these conditions, the conclusion must weaken to: the spectral distance exhibits periodic radial evolution; whether it strictly closes into an ellipse and whether $T^2\propto a^3$ holds must be re-examined.

In particular, the constant term in the SRE Rank=4 acceleration exceeds the $1/R^2$ term at sufficiently large radius, so Kepler's law has an upper limit of validity; the chiral term produces logarithmic corrections and orbital precession. These are topics requiring further formalization.

---

## 10 Lean 4 verification checklist

The machine-verification files relevant to this paper are listed below. Each can be checked in a Mathlib environment with `lake env lean <file>`:

| File | What is verified |
|---|---|
| `SRE_Kepler_SpectralDistance_1.0.lean` | Definitions and positivity of dissipation $D$, compensation $C$, squared spectral distance $R^2$, and radial coordinate $R$; diagonal/radial reduction of matrix traces |
| `SRE_Kepler_SphericalReduction_1.0.lean` | Multiplication, trace, and trace-product reduction of non-diagonal rank-one radial matrices $A v_i v_j$ |
| `SRE_Kepler_RotationAction_1.0.lean` | Conjugation action, commutators under orthogonal transformations, and the derivation of scalar matrices from commutation with sign reflections and permutations |
| `SRE_Kepler_BinetDerivation_1.0.lean` | $a_R=-h^2u^2(u''+u)$ for $u=1/R$, and derivation of $u''+u=(2\alpha_{\mathrm{scale}}\mathcal W)/h^2$ from the Rank=4 central acceleration |
| `SRE_Kepler_Binet_1.0.lean` | Proof that $u=A(1+e\cos(\theta-\theta_0))$ satisfies the Binet equation, and the general solution form |
| `SRE_Kepler_Third_Law_1.0.lean` | Scaling exponents, ratio invariance, the $T^2$ exponents for Rank=2/4, and the cross-product relation $T_1^2 r_2^3=T_2^2 r_1^3$ for a fixed central body |
| `SRE_Kepler_EuclideanEllipse_1.0.lean` | Verification that in effective two-dimensional Euclidean coordinates $(x,y)=(R\cos\theta,R\sin\theta)$, $R=p/(1+e\cos\theta)$ satisfies the ellipse equation $(x+ae)^2/a^2+y^2/b^2=1$ |

Core Lean theorem names:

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

## 11 Conclusion

In SRE language:

> **A planetary orbit = the stable periodic oscillation formed by the dissipation–compensation spectral distance $R$ between two spectral states in a Rank=4 central field; when $0<e<1$ and the effective spectral metric is approximately two-dimensional Euclidean on the orbital scale, $R(\theta)$ closes into an ellipse in those two-dimensional coordinates; its period satisfies $T^2\propto a^3$.**

The ellipse is not an a priori geometry; it is the coordinate expression of spectral-distance dynamics under the effective two-dimensional Euclidean metric condition. What SRE provides is not a rephrasing of the classical formula, but a reduction of “distance”, “time”, and “gravitational acceleration” alike to spectral evolution and dissipation–compensation.
