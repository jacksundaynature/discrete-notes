# The certificates for Theorem 4

This note describes the proof of Theorem 4 of [paper.md](paper.md), for $k\in\lbrace2,4,6,8,10\rbrace$. Notation: $h=(k+1)a$ and $c=hq+ja+s$ with $0\le j\le k$, $0\le s<a$. The method was reviewed by Codex in ANS-474 ($k\le8$) and ANS-494 ($k=10$). This English text is a translation of the reviewed notes; ANS-519 found it correct.

## 1 The records

For each $j$, the pairs $(a,s)$ are divided into regions

```math
a\ge a_0,\qquad l_1a+m_1\le s\le l_2a+m_2,
```

with rational $l_1,m_1,l_2,m_2$. A line such as $s=2a/3$ is a region with equal bounds. For each region, `data/fam_k*.jsonl` contains words $U$ (preperiod) and $V$ (period). A word is a sequence of runs of equal letters and of blocks that are repeated. The length of a run is $Ba+Cs+D$ with integers $B,C,D$. The number of repetitions of a block is linear in $q$, and the length of a block is $h$. The program `provefam.py` finds the words from samples; how they were found does not matter for the proof. The claim is $g=UV^\infty$ for all integer points $(a,s)$ of the region and all $q\ge q_{\min}$.

## 2 The recurrence

**Fixed $q$.** For each $q$ with $q_{\min}\le q\le Q_0$, the program `param.py` writes out $UVV$ and checks $g(n)=\operatorname{mex}\lbrace g(n-a),g(n-b),g(n-c)\rbrace$ on every interval between the cuts, that is, the ends of the runs and their translates by the three moves. This is done for the whole region at once. If the sign of a form $F$ in $a$ and $s$ is not determined, the region is split into $F\le-1$, $F=0$ and $F\ge1$. The forms have integer coefficients, so each integer point lies in one of the three parts. The inequalities are proved on real polyhedra, which is sufficient for the integer points. Since $|V|\ge c$, the check of $UVV$ proves the recurrence for $UV^\infty$.

**Regions without integer points** are dropped. Let $D$ be the least common multiple of the denominators of $l_1$ and $l_2$. If $a$ grows by $D$, the width $\lfloor l_2a+m_2\rfloor-\lceil l_1a+m_1\rceil$ changes by the constant $D(l_2-l_1)$. So in each class of $a$ modulo $D$ it is enough to look at both ends of a bounded range, or at the first value and the sign of the slope for an unbounded range. This decides exactly whether there is an integer point.

**A uniform bound $Q_0$.** The cuts have the form $Ahq+K(a,s)$. Two cuts with $A_1<A_2$ are at least $h$ apart as soon as $q\ge(h+K_1-K_2)/((A_2-A_1)h)$. With $t=1/a$ and $v=s/a$, the quotient of a form $Ba+Cs+D$ by $h$ is $(B+Cv+Dt)/(k+1)$, which is linear in $(t,v)$. So its maximum over the region is attained at a vertex or at an end point with $t=0$. The number $Q_0$ is this maximum, rounded up.

**All $q\ge Q_0$.** Fix $(a,s)$. The distance of two cuts with the same $A$ does not depend on $q$, and cuts with different $A$ keep their order and are at least $h$ apart. Between neighbouring cuts, the letter and the letters at the three differences are constant or have period $h$, with a phase that does not depend on $q$, because everything that changes with $q$ is a multiple of $h$. Intervals of constant width keep their form, and intervals of growing width already contain all residues modulo $h$ at $Q_0$. So the check at $Q_0$ covers all $q\ge Q_0$.

The lengths of the runs are at least 1, the slopes of the exponents are at least 0, and $|V|\ge c$ holds at $q_{\min}$ and has a slope in $q$ that is not smaller than that of $c$.

## 3 The least period and the least preperiod

**$p$ linear in $c$.** Let $q^{\ast}=Q_0+10$. We consider $V$ as a cyclic sequence of maximal runs, and windows of $w\le24$ consecutive runs.

- For each $q$ with $q_{\min}\le q\le q^{\ast}$ there is a window that occurs exactly once. It may depend on $q$.
- For $q>q^{\ast}$ we use the window $W$ found at $q^{\ast}$. There, each block with a growing exponent is repeated at least $w+2$ times, and it has at least two different letters. A window inside the periodic part of such a block has a translate, so the unique window $W$ meets the boundary of a block. If more copies of the block are inserted, the $w$ runs near the boundary stay the same, and the new windows are translates of windows inside the block. So $W$ occurs exactly once for all $q\ge q^{\ast}$.

A cyclic word with a window that occurs once has no non-trivial rotation symmetry. So $p=|V|$.

**$p$ constant.** Here $V$ is a power of a block that is not constant. A rotation symmetry maps boundaries of maximal runs to boundaries. So $p$ is the least rotation that preserves the letters and the lengths of the runs.

**The preperiod.** The last letter of $U$ differs from the letter $p$ places later, so $\ell=|U|$.

## 4 The regions cover everything

For each $j$ the regions are ordered by the slope and the constant of the lower bound. Let $L_i(a)=\lceil\lambda_ia+\mu_i\rceil$ and $H_i(a)=\lfloor\rho_ia+\nu_i\rfloor$ be the integer ends of region $i$. The program `coversym.py` checks:

- all regions are unbounded in $a$, and $\lambda_i\le\rho_i$;
- $\rho_i=\lambda_{i+1}$, and the first and the last slope are 0 and 1;
- for $A_0\le a<A_0+2D$, where $D$ is the least common multiple of all denominators: $L_0=0$, $H_{\mathrm{last}}=a-1$, $H_i+1=L_{i+1}$ and $H_i\ge L_i-1$, before empty regions are removed.

Since $\rho_i=\lambda_{i+1}$, the number $L_{i+1}(a)-H_i(a)-1$ has the period $D$ in $a$. Since $\lambda_i\le\rho_i$, the width $H_i-L_i$ does not decrease when $a$ grows by $D$. So the conditions hold for all $a\ge A_0$. A region with $H_i=L_i-1$ is empty and leaves no gap.

## 5 Small a

| $k$ | regions cover | separate certificates | certificates of AMR-2026-028 ($a+b\le52$) |
|---:|---|---|---|
| 2 | $a\ge3$ | – | $a\le2$ |
| 4 | $a\ge5$ | – | $a\le4$ |
| 6 | $a\ge8$ | – | $a\le7$ |
| 8 | $a\ge10$ | $6\le a\le9$: 270 classes, `data/proof_k8small.jsonl` | $a\le5$ |
| 10 | $a\ge12$ | $5\le a\le11$: 616 classes, `data/proof_k10small.jsonl` | $a\le4$ |

The separate certificates have fixed $a$ and $s$ and are linear in $q$ only. They use the method of AMR-2026-028 (`prover.py`, `certlib.py`). For them, the threshold $q_0$ is at most 12 for $k=8$ and at most 16 for $k=10$. The thresholds are sufficient and not always the least possible ones.

## 6 The tables

`data/logs/table_k*.txt` contains $\ell$ and $p$ for each region. On a line such as $s=a/2$ the value of $s$ is inserted. The table for a line has a meaning only for the integer points on it.
