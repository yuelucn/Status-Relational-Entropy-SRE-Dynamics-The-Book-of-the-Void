# SRE Dynamics: A Hypothesis on the 0-1 Mechanism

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

**Scope**: a supplementary note to the book, not part of the main corpus. It concerns the deepest gap in SRE and proposes a hypothesis about it. No specialised mathematics is required; only addition, multiplication, and "flipping a sign".

---

## 0 In one sentence

Every time the first operator of SRE grows a new vertex, it has to fill in the relation between that vertex and the older ones with $+1$ or $-1$; and it has to decide which of the old relations take part in "settlement" at this step. Of these two, the first has already been answered by logical degeneration. The second has not — and that is the real 0-1 problem.

The hypothesis of this note is:

> **0-1 is not a physical mechanism waiting to be explained; it is a gauge freedom.**
> It has to be *fixed*, and the act of fixing it does not lie inside the theory.

---

## 1 What the problem looks like

Imagine a pendulum. Ask why it swings, and the answer is "someone pushed it." Ask where that push came from, and the answer may be "another device." Keep asking, and sooner or later you reach a place that can no longer be answered.

SRE has the same place. Its evolution runs as follows:

1. It begins with a single point;
2. Each step adds one new point;
3. The new point establishes a "relation" with every older point, each relation taking $+1$ (cooperative) or $-1$ (antagonistic);
4. Which of the old relations take part in "settlement" at this step is decided by a probabilistic rule.

These two steps are usually merged into one complaint: "0-1 is unexplained." But looked at closely, step 3 and step 4 are entirely different:

- step 3 asks **which value to take**;
- step 4 asks **whether to act at all**.

The answer to the former is already present in the theory, merely unwritten. The latter is the gap.

---

## 2 First, what SRE is

Before going further, three judgments of the author must be stated, because the whole argument rests on them.

> **Judgment one**: SRE is not a particular physical model but a **mathematical mode of expression for all that exists** — the world described as a network of binary tuples obtained after logical degeneration.
>
> **Judgment two**: being an "expression", **the source cannot be expressed inside the system**. An expression always needs a position standing outside it; the theory has no such position internally.
>
> **Judgment three**: every vertex added by Operator 1 should be **causal**; therefore the $\pm1$ between a new vertex and old ones is, from the author's point of view, not entirely random — some regularity should exist.

The five characters "after logical degeneration" in judgment one are the hinge of this note. The next section uses them to the full.

---

## 3 First-level answer: degeneration already fixes the value range

Perform logical degeneration on all that exists, and only one question remains askable: **are these two things the same?**

That question admits only two answers. The value range is therefore forced to be binary:

$$\text{degeneration}\;\Longrightarrow\;\text{binary}\;\Longrightarrow\;\{+1,-1\}$$

It is worth pausing to say what this dissolves:

- "Why not $0.37$?" — there is no third setting to offer; the question does not arise;
- "Why not a continuous value?" — after degeneration there is no continuous quantity left to carry it;
- "Why two and not three?" — because "same or not" is a two-valued judgment, not a three-valued one.

**So half of the question "why $+1$" is answered by: because it can only be $+1$ or $-1$, and the value range is fixed by degeneration, which needs no mechanism.**

This is stronger than "the axiom stipulates the range $\{\pm1\}$": an axiom is a convention, whereas degeneration is a consequence.

---

## 4 Second level: 0-1 is not a label, it is "do / do not do"

The value range is explained, but the 0-1 problem does not thereby disappear — because in step 4, $0$ and $1$ are not two names.

There is a reliable test for "are these merely two names":

> **If they are only labels, then some renaming exists which interchanges them while leaving the physics unchanged.**

Apply it to both cases:

| Object | Physics after interchange? | Verdict |
|---|---|---|
| the $+1/-1$ of $M_{ij}$ (vertex-wise flipping) | **unchanged**: frustration fraction identical bitwise ($10^{-16}$) | a label; the degeneration argument holds |
| the $0/1$ of $\chi_{ij}$ (settle all vs settle none) | **completely different**: $0.0297$ vs frozen at $0.004$ | not a label; no renaming removes it |

$\chi=1$ changes the boundary value; $\chi=0$ does not. The two consequences are asymmetric, so no "renaming makes them the same" operation exists.

### One precision that must be added

**Global negation $M\to-M$ is not a gauge transformation.** It flips every triangle product and is a physically different configuration. Only **vertex-wise** flipping is an equivalence.

That is to say, the gauge freedom of $+1/-1$ is **pointwise and local**, not "freely interchangeable globally". This matters: precisely because it is pointwise rather than global, non-trivial structure on closed loops survives.

### Hence the question should be rewritten

The old form was "why is it 1". The accurate form is:

> **Why does this position take part in settlement, and that one not?**

The former is a labelling question, already answered by degeneration. The latter is a selection question, still unanswered.

---

## 5 Five experiments: trying them one by one

Judgment three demands "regularity". So we tried every regularity we could find. The method is simple: change only the rule for "which relations take part in settlement", leave everything else untouched, and see what the system becomes.

Two measures are used:

- **Activity rate**: what fraction of relations is settled at each step (controlled by $\lambda$ in the original system);
- **Negative fraction** $P(-1)$: the balance of $+1$ and $-1$ in the matrix. The original system sits at $0.5$.

| Rule | Basis of the rule | $P(-1)$ | Outcome |
|---|---|---|---|
| Toss a coin (original) | external randomness | 0.50 | normal, but needs a random source |
| Threshold on depth | existing matrix | 0.002–0.11 | frozen |
| Settle the most "contradictory" first | existing matrix | 0.004–0.085 | frozen |
| Settle whenever a triangle is frustrated | existing matrix | 0.004 | frozen |
| First half of a linear extension of the partial order | vertex labels + depth | 0.33 | half frozen |
| Fixed phase field | **vertex labels only** | 0.49–0.50 | normal, and no random numbers |

Only one thing needs noticing: **every rule that reads the existing matrix freezes the system; only the rule that reads labels alone survives.**

The frozen state is easy to picture: $P(-1)$ collapses from $0.5$ to $0.004$ — almost all relations become $+1$, and the system degenerates into an undifferentiated mass of total cooperation. In other words, as soon as a deterministic regularity is installed in 0-1, the entropy is gone.

The first conclusion:

> **A deterministic causal regularity cannot replace randomness; it kills the entropy of the system.**

---

## 6 The turn: why "reading the matrix" must fail

The first round left a puzzle: why exactly does "reading labels only" survive?

The answer comes from a very plain observation. Take three vertices $i,j,k$ whose pairwise relations are $a,b,c$ (each $+1$ or $-1$). The "verdict" of the triangle is the product $abc$.

Now do one thing: **flip one vertex over** — say, put the "reverse" label on $i$. Then the two relations touching $i$, namely $a$ and $c$, both change sign, while $b$ does not. The new verdict is $(-a)\cdot b\cdot(-c)$, which is $abc$ itself.

**The verdict has not changed.**

The reason is that in a triangle **every vertex appears on exactly two edges.** Flip it, and two edges change sign at once; two minus signs multiply to nothing. Hence:

> However you flip each vertex individually, the sign product of a triangle stays the same.

This "flipping" operation is called a **gauge transformation**. It has a direct consequence:

- the sign product of a triangle is a **gauge invariant**: it describes the real structure;
- whereas "how many $-1$ are in the matrix" is **not** a gauge invariant: it changes with however you flip.

We performed 200 random flips (measured on a $24\times24$ matrix):

| Quantity | Before flipping | After 200 flips |
|---|---|---|
| Frustrated-triangle fraction | 0.48715 | **0.48715** (bitwise unchanged, fluctuation $10^{-16}$) |
| Negative fraction $P(-1)$ | 0.4826 | drifts between $0.413$ and $0.583$ |
| Sum of matrix entries | $+20$ | drifts between $-96$ and $+100$ |

The second conclusion, and the core of this note:

> **$P(-1)$ is not a gauge invariant. It depends on "which representative was chosen".**
>
> **Therefore it cannot be determined by any rule that reads the matrix.** Such a rule is blind to the difference — it reads the same structure in different clothes.

This also explains the ranking in §5: every "read the matrix" rule stops at the same blind spot.

---

## 7 The hypothesis

Putting the two rounds together yields a reading that needs no extra assumption:

> **0-1 is a gauge freedom. It does not belong to "mechanism"; it belongs to "choice of representative".**

The question then splits into three levels, each with a different respondent:

| Level | Question | Answered by | Needs a mechanism? |
|---|---|---|---|
| Value range | Why only two values? | **logical degeneration** | no |
| Equivalence class | Why is this triangle frustrated? | gauge invariant | no (computable) |
| Representative | Why does this position take part? | **gauge fixing** | yes, one external choice |

And the theory already contains a device for choosing a representative — the **global valve**: at each step it decides the sign of the diagonal element from the total sum over all relations. The total sum is precisely a gauge-dependent quantity, so what the valve does is exactly "fix one representative". It fixes **one bit per step**.

The trouble is that $n$ new bits appear per step. **The theory provides 1; the other $n-1$ have no internal grounding whatsoever.**

This also explains why the original implementation has to toss a coin: the coin is not "producing randomness", it is **filling the gap of gauge fixing**.

### 7.1 How far "there is no perfect zero" can take us

One reductive direction in the book must be connected here: **absolute nothingness does not exist, therefore a relation cannot take the value $0$.** This is the "binary value-range axiom" — no $0$ value, and no "no-edge" state.

What it explains is "why there must be a 1": the system cannot come to rest at "nothing at all".

But it cannot explain "why *this* position". And pushed to the end it runs into a trap:

> If $0$ is truly impossible, then every relation is always already realised, and there is no such thing as "pending";
> that would block change, and the system would lock into a static state.

So the correct reading of $0$ is not "does not exist" but "**not yet settled**":

- the relation value always exists ($\pm1$ always has a value) — satisfying "no perfect zero";
- but "has this relation completed its mutual measurement in the current step" is two-valued — that is the 0-1.

Three reductions then each govern one level, without overstepping:

| Question | Answered by |
|---|---|
| Why can there not be nothing? | "There is no perfect zero" |
| Why only two values? | logical degeneration |
| Why is there change? | read-only inheritance: settlement cannot be undone |
| Why does *this* position take part? | this hypothesis: gauge fixing |

In one sentence: **the book explains "why there is anything", degeneration explains "why only two", and this note explains "why this one".** The three do not conflict and cannot replace each other.

---

## 8 Theorem statements

The following three can be formalised; the machine verification of the third is in the attached Lean program.

**Theorem 1 (gauge invariance)**
Let $M$ be a $\pm1$ symmetric matrix and let $s_i\in\{+1,-1\}$ be arbitrary. Put $M'_{ij}=s_iM_{ij}s_j$. Then for any distinct $i,j,k$,

$$M'_{ij}M'_{jk}M'_{ki}=M_{ij}M_{jk}M_{ki}.$$

*Proof*: $s_i^2=s_j^2=s_k^2=1$, and each $s$ occurs twice in the product.

**Theorem 2 ($P(-1)$ is not gauge invariant)**
There exist $M$ and $s$ such that $P(-1)$ changes under $M\mapsto M'$.

*Proof*: take a $3\times3$ example in which $M$ contains four $-1$; after one flipping it contains none. See the concrete counterexample in the Lean program.

**Theorem 3 (blindness)**
Let $F$ be a functional that depends only on the entries of $M$ and is invariant under gauge transformations. Then on any gauge orbit $F$ takes the same value for all representatives; hence $F$ cannot determine the representative, and therefore cannot determine 0-1.

*Corollary*: 0-1 **cannot** be determined endogenously by any "consistency functional that reads the matrix".

**Empirical proposition 4 (maximal frustration; not a theorem)**
In the presence of a decorrelating source, the frustrated-triangle fraction is constantly $1/2$, independent of $\lambda$ ($N=100$, $\lambda$ from $0.05$ to $8$, a factor of 160; measured $0.499\pm0.002$; no drift with system size from $N=30$ to $100$). As a control, the deterministic "settle everything" rule gives $0.0297$.

---

## 9 What this hypothesis means

**First, it moves the question from "physics" to "expression".**
0-1 is not a missing law of physics but a missing choice of representative. This agrees with judgment two: an expression needs a position outside itself.

**Second, it draws the line between what the theory can and cannot predict.**

| Quantity | Gauge invariant? | Usable as a prediction? |
|---|---|---|
| Frustrated-triangle fraction | yes | **yes** (measured constant at $1/2$) |
| Sign product around a closed loop | yes | **yes** (the basis of *Observable Channels of Light*) |
| $\beta_1$, $\beta_1/V=d-1$ | yes | **yes** |
| Negative fraction $P(-1)$ | no | **no** |
| Sum of matrix entries | no | **no** |

**Third, it yields a negative but substantive structural result: this system has no phase transition.**
The activity rate changes by a factor of 14 ($0.733\to0.052$), while the frustration fraction does not move at all ($0.500$). $\lambda$ regulates "how many relations are moving", not "which phase the system is in". The system always sits in the maximally frustrated phase; there is no room for spontaneous symmetry breaking.

**Fourth, it locates entropy in this system.**
Randomness is not noise; it is the carrier of entropy. Make it deterministic and the system freezes at once — so any scheme that tries to "remove randomness entirely" is in fact trying to remove entropy.

---

## 10 Boundaries and falsifiability

This note does not claim:

- that the 0-1 problem "does not exist". It exists; it simply lies not in physics but in expression;
- that a random source is the only way out. The hypothesis rules out only the class of "deterministic rules that read the matrix";
- that the frustration fraction $=1/2$ is a theorem. It is a numerical fact (proposition 4), not a proof.

The ways to falsify it are clear:

1. If someone constructs a rule that **reads only the matrix yet gives different results on the same gauge orbit**, and that rule sustains $P(-1)\approx0.5$, then the corollary of Theorem 3 fails;
2. If in a larger system or under a different growth rule the frustration fraction departs systematically from $1/2$ as $\lambda$ varies, then proposition 4 fails and the system has a phase transition after all;
3. If an endogenous mechanism is found that **generates** decorrelating phase by itself (rather than importing it), the hypothesis is weakened — and this is the largest opening this note leaves.

The third is the direction the author considers most worth pursuing. Judgment three (that causal growth must have regularity) may still be right; the regularity simply does not live in the matrix, but in some as yet unwritten rule belonging to the "symbolic layer".

---

## Appendix: machine verification

The file `SRE_0-1_Mechanism_Hypothesis_1.0.lean` verifies Theorem 1, Theorem 2 and the corollary of Theorem 3 in Lean 4. It needs no external mathematical library — only the Lean standard library. It does three things:

1. It encodes $\pm1$ multiplication as Boolean xor and proves that the sign product of a triangle is invariant under flipping;
2. It gives a concrete $3\times3$ counterexample: the machine computes four negative signs before flipping and none after;
3. It thereby shows that any gauge-invariant reading gives the same answer for both of these dresses.

The reader may check it directly with `lean SRE_0-1_Mechanism_Hypothesis_1.0.lean`. Compilation has been verified on Lean 4.35.0.
