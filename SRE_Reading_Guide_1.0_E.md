# How to Read SRE

Author: Yue Lu  
Version: 1.0  

[Resource & Availability Statement] This framework is built on Status–Relational Entropy (SRE) Dynamics — *The Book of the Void* (https://doi.org/10.5281/zenodo.23720861). All theoretical materials are archived in the open Zenodo repository. **This document suite includes systematic papers, application development, scientific hypotheses, complete algebraic derivations of the operators, and simulation code, all fully open-source.**

> Author's GitHub repository:
>
> https://github.com/yuelucn/Status-Relational-Entropy-SRE-Dynamics-The-Book-of-the-Void
>
> AI-assisted reading space on Tencent Docs (accessible on PC and WeChat mobile):
>
> https://docs.qq.com/space/DUkRjYUtNWFdyV253
>
> Under the SRE principle, the foundations of classical physics originate from information statistics.

## — Three Markers, Two Views, One Criterion

**Scope**: a note on reading method. It introduces no new physics and restates no part of the theory. It answers one question: given this body of text, how should a single sentence be read?

---

## 0 In one sentence

SRE is hard to read not because there is much mathematics, but because its claims belong to **three different levels**, and the text never marks which is which. Readers treat sentences from three levels as if they came from one, and then see contradictions everywhere.

This note supplies three rulers. Any sentence of SRE can be located with them.

---

## 1 Diagnosis: where the discomfort comes from

Three real phenomena, to begin with:

- **One word, two meanings.** "Wavelength" is a mode index $n/k$ in one place, and in another it is flatly declared a quantity this theory does not possess.
- **One quantity, two values.** $\Phi_0$ is quoted in the book as $0.9395/0.9568/0.9533$; change $\lambda$ and it becomes $0.9771/0.8147/0.9466$.
- **One conclusion, two strengths.** $E=mc^2$ is presented as a "topological theorem", yet the section contains no momentum and no dispersion relation.

None of these is an error. They are **level confusions**: sentences from different levels placed in the same paragraph.

What is needed is therefore not more explanation, but labels.

---

## 2 First ruler: three markers

Every quantity in SRE falls into exactly one of the three classes below.

### 【Snapshot】

A quantity readable at fixed $n$. It does not require knowing how the history grew.

**Test: invariant under parameter sweeps.** Change $\lambda$, change the random seed, change the shape of the graph — it stays essentially put.

**Examples**: the loop sign product $\mathrm{prod}(C)=\pm1$; $\beta_1/V=d-1$ on a regular lattice; $Q=\frac13+\frac23\eta^2$; $\alpha=\lambda_2/\lambda_{\max}$.

### 【Process】

A quantity that depends on the growth history. It holds only for one particular run.

**Test: changes under parameter sweeps or reseeding.**

**Examples**: the order-parameter limit $\Phi_0$; the effective dimension $d_{\text{eff}}$; the activity rate; any point on a λ-scan curve.

### 【Anchor】

An externally supplied quantity. It cannot be derived inside the theory, only measured or stipulated.

**Test: changes only when units change, and has no internal origin.**

**Examples**: $c_0$ (the absolute scale of mass); $\ell$ (the physical length of a lattice step); the $1/4$ in black-hole entropy; conventions such as $\hbar\equiv1$, $e\equiv1$.

### Three rules of reading

1. **Only what is 【Snapshot】 may be cited as a "result of the theory".**
2. **A 【Process】 quantity must travel with its parameters and seed**; otherwise it is not a conclusion, merely one observation.
3. **An 【Anchor】 is not a prediction**, only a calibration. Demanding that it be derived is demanding that a ruler prove itself.

> A quick-reference table:
>
> | Marker | Test | If misread as |
> |---|---|---|
> | 【Snapshot】 | invariant under sweeps | — |
> | 【Process】 | changes under sweeps | "a theoretical constant" → any sweep makes you think the theory is broken |
> | 【Anchor】 | changes only with units | "a prediction" → always right, and always useless |

---

## 3 Second ruler: two views, mutually irreversible

SRE has two ways of looking. They are not two descriptions of one object; they are **two different objects**.

| | Snapshot view (information coupling) | Process view (derivation) |
|---|---|---|
| Looks at | the spectrum of $M_n$, $\beta_1$, holonomy | the operator chain $\mathcal O_3\circ\mathcal O_2\circ\mathcal O_1$ |
| Time | does not appear | is simply $n$ |
| Can read | integer invariants, ratios, the closure criterion | the frontier row, $p_{ij}$, valve flips, growth history |
| Cannot read | how it grew | global quantities (only available after convergence) |
| Typical products | $\mathrm{prod}(C)=\pm1$, $\beta_1/V=d-1$ | $\Phi_0$, $d_{\text{eff}}$, activity rate |

### Why you must switch back and forth

Because neither direction has a map:

- **Process → Snapshot**: the read-only inheritance of Operator 1 discards the process. The same $M_n$ can arise from different growth histories; the path cannot be recovered.
- **Snapshot → Process**: the next step depends on the random realisation of $p_{ij}$; the same matrix can have different futures.

**Neither direction is invertible**, so there is no "correct view". There is only "which view is called for right now".

### A practical rule of thumb

- Asking **"what is it"** (classification, conservation, integers) → use the snapshot view;
- Asking **"how did it come about"** (growth, parameter dependence, stability) → use the process view.

Ask the wrong one and you get answers that look contradictory.

---

## 4 Third ruler: one criterion — can the global factor be cancelled?

SRE's evolution is globally coupled: the valve at the bottom-right corner takes the sum over the whole matrix, and the step length depends on the global frontier. Hence

$$\text{local constant}=F\big[\text{global structure}\big]$$

Without knowing the whole, $F$ cannot be computed. This yields a very practical criterion:

> **If it can be written as a ratio, it can be computed inside the theory; if it must carry units, it can only be anchored.**

### Testing it

| Proposition | Contains an absolute scale? | Conclusion |
|---|---|---|
| $\beta_1/V=d-1$ | no | computable inside the theory |
| ratio of wavelengths $=k_2/k_1$ | no | computable inside the theory |
| a wavelength itself | yes (contains $\ell$) | anchor only |
| medium refractive index $n_{\text{eff}}$ | no (a ratio) | computable inside the theory |
| Schwarzschild radius $r_s$ | yes | anchor only |

This criterion explains a stable pattern across the whole book: **what it can state is always a ratio; what it cannot state is always a scale.**

---

## 5 Five frequent misreadings

None of the following is hypothetical. These are the misreadings most likely in practice, and the most costly.

### Misreading 1: taking $\beta_1$ for a photon number

**What goes wrong**: $\beta_1$ counts loops, not energy shares. Both being written as integers does not make them the same integer.

**How to read it**: see the explicit warning in *Observable Channels of Light* §0.3 — "$\beta_1$ counts loops, not photons."

### Misreading 2: taking $\Phi_0$ for a theoretical constant

**What goes wrong**: it is a 【Process】 quantity. Sweeping $\lambda$ from $0.05$ to $8$, $\Phi_0$ moves from $1.0000$ through $0.8887$ and back to $0.9981$, with no plateau.

**How to read it**: it is the product of one run. When citing it, carry $N$, $\lambda$ and the seed.

### Misreading 3: taking "derived" for "predicted"

**What goes wrong**: the $E=mc^2$ section has no momentum and no dispersion relation, only a qualitative narrative about "forward plus backward reconciliation". It is an **ontological reading**, not a quantitative derivation.

**How to read it**: to decide whether a "derivation" is a prediction, ask one thing only — **does it still stand once the anchor is removed?**

### Misreading 4: taking "discrete" for "quantum"

**What goes wrong**: SRE's discreteness comes from the integrality of graph invariants; physical quantisation comes from energy shares. They share an adjective, not a mechanism.

**How to read it**: every time you meet an integer, first ask what it counts.

### Misreading 5: taking "absent" for "defective"

**What goes wrong**: *Observable Channels of Light* states plainly that its correspondence table has no column for "speed of light, wavelength, frequency", and adds that "this is not an omission but the core difficulty of this paper".

**How to read it**: distinguish two kinds of absence — a labelled gap is a deliberate boundary; an unlabelled gap is a defect.

---

## 6 Reading three passages in practice

The three examples below use three terms, defined once here. All three come from the SRE source texts; they are restated in the shortest possible form, and no prior reading of any chapter is assumed.

- **Residue**: the part that, after two execution chains cancel against each other on their causal intersection, remains closed and therefore cannot be cancelled. SRE uses it to define light.
- **Twisted face (defect)**: a face whose four edge signs multiply to $-1$. A loop encircling it has product $-1$, corresponding to a phase difference of $\pi$.
- **Depth**: $d=n-\max(i,j)$, the topological step distance from a new node $n$ to a historical node. It is an integer and is bounded above by $n$ — a point used in Example 2.

### Example 1: double slit and single slit

What SRE can give is a **null condition**: the paths through the two slits together form a loop; if that loop encircles an odd number of twisted faces, the two paths differ by a single sign and therefore **cancel exactly**, producing a null. What it cannot give is the **fringe width**, because width requires continuous phase and wavelength.

**How to read it**: the moment you see "interference", switch to the snapshot view (a two-valued criterion); the moment the text starts discussing "how wide the fringes are", be on guard — that step needs $U(1)$ phase, whereas SRE has only $\mathbb{Z}_2$.

### Example 2: black holes

This is the longest example, because it best demonstrates how the three rulers work together.

**The objects under discussion: three passages.**

**Passage 1: the text as published.** SRE has no dedicated treatment of black holes; the relevant statement occurs exactly once (*Stellar Spin* §2.1, §3.1):

> Galactic nucleus (black hole, bulge): a highly rigid core, $\Delta\beta_1=0$, a large number of coherent closed loops, carrying a global net topological charge.
>
> Only extreme high-energy events such as supernova explosions or compact-star mergers puncture the rigid boundary, producing $\Delta\beta_1\neq0$ and recombining and annihilating the core loops; only then is the topological charge fully released.

**Passage 2: one condensed statement by the author.** Shorter than the original and more usable, but currently in no chapter — it occurs only in discussion:

> Put another way, the information residue is almost zero.

**Passage 3: the expansion given here.** Pushing one step further along the axioms, the same object can be described more completely:

| Claim | Marker | Basis | What dies if it falls |
|---|---|---|---|
| Horizon = the surface where the residue tends to zero | definitional | light = the residue that cannot be cancelled after mutual measurement | the definition of "light" |
| No curvature singularity | 【Snapshot】 | depth $d=n-\max(i,j)$ is bounded | discrete counting itself |
| $S\propto A$ (coefficient is an anchor) | 【Snapshot】 structure + 【Anchor】 coefficient | the interior cannot be read out ⇒ only the horizon shell contributes visible degrees of freedom | the structural reason for the area law |
| Hawking radiation = that "almost" | 【Process】 | the residue is not strictly zero | none (not yet computed) |
| Merger = recombination of topological charge | 【Process】 | loops annihilate when $\Delta\beta_1\neq0$ | the morphology mapping |

The three passages do not have the same standing, and this must be kept in mind: **Passage 1 is published text, Passage 2 is the author's condensation (not yet in any chapter), Passage 3 is inference.**

The original text commits to exactly three things — rigid core, conservation, net charge. The remaining four rows of the table are all inferred; and phrases such as "almost zero" and "that 'almost'" come from Passage 2. Both reading criteria below are drawn from Passage 3.

**Step one: rewrite the formulation once, and see whether the criterion bites.**
One seemingly natural formulation runs as follows: the dormancy mechanism gives a per-edge transmission rate $t=1/\big(1+\lambda d/(E+1)\big)$, which decreases with depth; define the horizon as "the surface where the product of transmissions along a path falls below $1/N$" — here $N$ is the system size and $1/N$ the resolution floor of a single observation.

This formulation is computable but **does not qualify**: it ties the horizon to $N$. Change the observer, change the system size, and the horizon moves — whereas a horizon must be intrinsic.

Rewrite it as "the horizon is the surface where the residue tends to zero" — that is, Passage 2's sentence — and three things hold at once:

- it uses the theory's own primitive word (light = residue) and needs no extra definition;
- it does not depend on an observer;
- it explains "black" directly — black is not "light cannot get out" but "no residue is produced at all".

> **Reading criterion 1: if a definition invokes an observer, a resolution, or an instrument, suspect that it is not intrinsic.**

**Step two: look for a pseudo-contradiction.**
Every reader stalls here at least once: "If a black hole carries net topological charge and has spin, how can it be black?"

This is a pseudo-contradiction, because "net topological charge" and "black" refer to two different quantities:

| Quantity | Value for a black hole | Meaning |
|---|---|---|
| Stock ($\beta_1$, net topological charge) | large | spin, entropy |
| Outflow (residue $R$) | $\approx 0$ | black |

In one sentence: **the ledger is still there; it simply stops producing new entries.**

> **Reading criterion 2: when two quantities of the same object appear to conflict, first ask which is stock and which is flow.**

**A tidy closing note.**
Turn Passage 2's "residue" into a number: $R=$ the uncancelled part $/$ the incident part, taking values in $[0,1]$. The "almost" in "almost zero" is then no rhetorical hedge — it is Hawking radiation:

| $R$ | Object | Behaviour |
|---|---|---|
| $\sim 1$ | ordinary matter, stars | emits, scatters |
| $\ll 1$ but $\neq 0$ | black hole | black, but not absolutely |
| $=0$ | ideal horizon | classical limit |

A single number explains blackness, explains the radiation, and explains why that radiation is so weak.

**Finally: the boundary.**
In this example, what can be said stops at the stock/outflow split; beyond it, everything is empty:

- no metric can be written (this needs a continuous $U(1)$ field);
- no $r_s=2GM/c^2$ (all of $G,c,M$ are anchors);
- no $1/4$ (the coefficient is an anchor);
- no gravitational-wave waveform (a waveform is continuous dynamics).

One **undecidable** difference is worth recording: GR says the horizon is a causal boundary and that infalling information can be encoded on it; SRE says the horizon is a surface of complete cancellation and that infalling information is settled into the ledger. The two agree on "no reflection" and disagree on "the fate of information", and at present no experiment separates them.

**The teaching value of this example**: a single short qualitative description can be expanded into five layered claims, can be rewritten into a better definition, can dissolve a pseudo-contradiction, and can mark out four hard boundaries. A reader who can handle any passage of SRE in the same way has understood it.

### Example 3: the gravitational-lensing $2\to4$ step

When a photon passes a massive centre, the deflection coefficient jumps from $2\mathcal W/b$ to $4\mathcal W/b$ ($\mathcal W$ is the compensation-channel weight of the source text, $b$ the impact parameter), and the step occurs at the critical redshift $z^*$ of the spectral-rank transition.

**How to read it**: the amplitude (the factor 2) is a pure ratio at the 【Snapshot】 level — the hardest class of claim in the book; the position ($z^*$) is at the 【Process】 level — it depends on model parameters. Within a single prediction, the two halves carry completely different credibility, and must be read separately.

---

## 7 Self-check list

After reading any passage of SRE, ask, one by one:

1. Does this quantity change if $\lambda$ changes? (yes → 【Process】)
2. Does it carry a physical unit? (yes → 【Anchor】)
3. Can it be written as a pure ratio? (yes → computable inside the theory)
4. Am I asking "what is it" or "how did it come about"?
5. What object does this integer count?
6. In this conclusion, which half is structure and which half is calibration?
7. Is this absence labelled, or merely ignored?
8. If this claim were refuted, which piece of structure would die?
9. Does it require me to know the whole universe in advance? (yes → anchor only)
10. Did the author write "derives", "is equivalent to" — or "corresponds to", "maps onto"? (the latter two are analogies, not proofs)
11. Does this definition depend on an observer or a resolution? (yes → not intrinsic)
12. When one object has two quantities, which is stock and which is flow?

Pass nine of the twelve, and the passage has been read correctly.

---

## 8 Closing: the right expectation

Under this reading, what SRE delivers can be listed exhaustively:

- **Integers**: loop counts, defect counts, sign products;
- **Ratios**: $\beta_1/V=d-1$, $Q=\frac13+\frac23\eta^2$, wavelength ratios, deflection-coefficient ratios;
- **Two-valued criteria**: closed or not, with zero tolerance;
- **Structural absences**: no absolute scale, no continuous phase, no vacuum dispersion.

What it does not deliver: absolute scales, continuous fields, waveforms, or any quantity that requires $U(1)$.

**Read with this expectation, it is self-consistent, and in places genuinely elegant** (the closure criterion, defect pairing, the $2\to4$ step). **Read with the expectations of textbook physics, it is full of holes** — not because there are many holes, but because those places were empty to begin with, and were already marked as empty.

Reading SRE always comes down to the same thing: **first determine which level the sentence stands on, then decide whether to believe it.**
