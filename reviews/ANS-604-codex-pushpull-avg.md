# Review

**Verdict: Theorem A, its corollary, and Theorem B are PROVED.** The Gomory–Hu argument, the \(1/4\) correction in the potential, and the passage between successive thin states are valid.

There is one ancillary correction: **52 is not the minimum threshold for the scalar conditions discussed in Section 6.** Those conditions already hold at \(\delta=51\), with \(\varepsilon=23/250\). The supplied grid search misses this parameter range.

All line references below refer to the submitted `NOTE.md`, unless another file is named.

## 1. Verdicts by item

| Item | Lines | Verdict |
|---|---:|---|
| Equivalence classes and thin cuts being unions of classes | 13–15 | **PROVED** |
| Lemma 1: \(\sum_C D_C\le n/(1-2\varepsilon)\) | 17–20 | **PROVED** |
| Lemma 2(i): monotonicity of the potential | 25–29 | **PROVED** |
| Lemma 2(ii): boundary drift at least one | 27–32 | **PROVED** |
| Bound for the states with \(A_k\ge\varepsilon\) | 35–36 | **PROVED**, using the cited window argument |
| Containment of \(C'\) in the next thin state | 37 | **PROVED** |
| Conditional expectation inequality and telescoping | 38–40 | **PROVED** |
| Theorem A and the asymptotic corollary | 6–8, 34–41 | **PROVED** |
| Theorem B, including the quantifier “for every \(\delta\)” | 10, 43–44 | **PROVED** |
| Claimed outputs of the supplied checks | 47–49 | **PROVED as finite computational statements**; outputs reproduced |
| 52 as the minimum threshold suggested in Section 6 | 52 | **WRONG under that interpretation**; the minimum for these scalar conditions is 51 |

If line 52 merely asserts that 52 is a sufficient threshold, that assertion remains correct. The error is treating the coarse-grid result as the minimum.

## 2. Lemma 1: the Gomory–Hu edge count

**PROVED.**

The required Gomory–Hu theorem supplies both the path-minimum representation of pairwise minimum-cut values and the fundamental-cut property. The latter is essential: a tree representing only pairwise values would not justify \(A(B_C)<\varepsilon\). These properties are stated in the [Gomory–Hu lecture notes, Definition 1 and Theorem 1](https://cse.iitkgp.ac.in/~palash/Courses/2025SelectedTopicsInAlgorithms/Files/lec6-Gomory-Hu.pdf).

Contracting tree edges of value at least \(\varepsilon\) gives precisely the equivalence classes defined by \(\lambda(x,y)\ge\varepsilon\). Each remaining edge has value below \(\varepsilon\), and its fundamental cut remains the same vertex partition after contraction.

Root the contracted tree. For a nonroot class \(C\), let \(B_C\) be the union of the classes in its rooted subtree. Then
\[
A(B_C)<\varepsilon.
\]
Every graph edge from \(C\) to \(V\setminus B_C\) has rate at least \(1/D_C\). Consequently,
\[
m_C\le D_CA(B_C)<\varepsilon D_C.
\]

Every graph edge between distinct classes is counted in at least one \(m_C\). Indeed, two distinct nodes of a rooted tree cannot each belong to the other’s subtree. Thus, if \(m\) denotes the number of graph edges between classes,
\[
m\le\sum_Cm_C\le\varepsilon\sum_CD_C.
\]

Choose one vertex of degree \(D_C\) in each class. Its internal degree is at most \(|C|-1\). Across the chosen vertices, every interclass edge contributes at most twice. Hence, writing \(r\) for the number of classes,
\[
\sum_CD_C\le n-r+2m\le n+2m.
\]
It follows that
\[
(1-2\varepsilon)\sum_CD_C\le n.
\]

This argument does not require a class to induce a connected subgraph, or to have size comparable to its maximum degree. Singleton classes cause no problem.

## 3. Lemma 2 and the \(1/4\) term

**Both parts are PROVED.**

Write
\[
M(I)=\max\{D_C:C\in I,\ C\text{ has a }Q\text{-neighbour outside }I\},
\]
with \(M(I)=0\) when \(I\) is the whole class set. Then
\[
\Phi(I)=\frac12\sum_{C\notin I}D_C+\frac14M(I).
\]

### Monotonicity

When a class \(C'\) of weight \(y=D_{C'}\) is added, every newly exposed frontier class is \(C'\) itself. Therefore
\[
M(I\cup\{C'\})\le\max(M(I),y),
\]
and
\[
\Phi(I\cup\{C'\})-\Phi(I)
\le-\frac y2+\frac14(y-M(I))^+\le0.
\]
Adding classes successively proves monotonicity for arbitrary \(I\subseteq J\).

### Boundary drift

Consider a boundary edge \(CC'\) of \(Q\), with \(C\in I\), and put
\[
x=D_C,\qquad y=D_{C'},\qquad M=M(I).
\]
The rate of its actual graph edge is at least \(1/x+1/y\).

If this is the only boundary edge, then \(M=x\). After adding \(C'\), the new frontier maximum is at most \(y\). Hence
\[
\Phi(I)-\Phi(I\cup\{C'\})\ge\frac{x+y}{4},
\]
and its contribution is at least
\[
\left(\frac1x+\frac1y\right)\frac{x+y}{4}
=\frac{(x+y)^2}{4xy}\ge1.
\]

If there are at least two boundary edges, every edge contributes at least \(1/2\):

- If \(y\le M\), the potential decrease is at least \(y/2\), giving contribution at least \(1/2\).
- If \(y>M\), the decrease is at least \((y+M)/4\). Since \(x\le M\), its contribution is at least
  \[
  \left(\frac1M+\frac1y\right)\frac{y+M}{4}\ge1.
  \]

Summing proves Lemma 2(ii). Larger actual graph-edge rates preserve these inequalities because all potential decreases are nonnegative.

The correction term has a real role. Without it, a two-node weighted tree with weights \(4,1\), started at the weight-\(4\) node, has drift
\[
\left(\frac14+1\right)\frac12=\frac58<1.
\]
Thus \(\frac12\sum_{C\notin I}D_C\) alone does not satisfy the asserted drift inequality.

## 4. Successive thin states and Theorem A

### The containment statement

**PROVED.**

The sentence at line 37 says that “the next thin state … contains all of \(C'\).” The justification is:

1. At a thin state, the infected set is a union of complete classes.
2. If the next infection occurs through the selected \(Q\)-edge into \(C'\), at least one vertex of \(C'\) becomes infected.
3. Infection is permanent.
4. Every later thin state is again a union of complete classes.

Therefore the next thin state contains all of \(C'\). If no later proper thin state exists, the chosen terminal state \(V\) also contains it.

The argument does **not** require the process to fill \(C'\) before entering other classes.

### Conditional expectation inequality

**PROVED.**

At a thin state \(S_k\), let \(I\) be its class set and let \(I'\) correspond to the next thin state, or to \(V\) if none exists.

Label the next infection by the boundary edge whose clock event causes it. An edge \(e\) is selected with probability \(w_e/A_k\).

On selection of a boundary \(Q\)-edge entering \(C'\), the preceding containment argument and monotonicity give
\[
\Phi(I')\le\Phi(I\cup\{C'\}).
\]
On every other event, monotonicity still gives \(\Phi(I')\le\Phi(I)\). Consequently,
\[
\begin{aligned}
\mathbb E[\Phi(I)-\Phi(I')\mid S_k]
&\ge
\frac1{A_k}
\sum_{\substack{e=CC'\in Q\\C\in I,\ C'\notin I}}
w_e\bigl(\Phi(I)-\Phi(I\cup\{C'\})\bigr)\\
&\ge\frac1{A_k}.
\end{aligned}
\]
Different selected-edge events are disjoint even when several enter the same class, so this sum does not double-count probabilities.

### Telescoping

**PROVED.**

Along each sample path, potential decreases between consecutive thin states telescope to the potential at the first thin state, because the terminal potential is zero. There are at most \(n-1\) proper states, so finite summation and conditional expectation suffice; no unbounded stopping-time argument is needed.

The first thin state contains the starting vertex’s class \(C_0\). Thus
\[
\mathbb E\sum_{k:A_k<\varepsilon}\frac1{A_k}
\le\Phi(\{C_0\})
\le\frac12\sum_CD_C-\frac14D_{C_0}
\le\frac{n}{2(1-2\varepsilon)}.
\]
If there are no thin states, the left side is zero. If there is only one class, its potential is zero, which also causes no difficulty.

### The remaining states

**PROVED.**

The cited argument in AMR-2026-057, Section 5.1, applies to each realised admissible order. Between consecutive thin indices, including endpoints \(0,n\), the interval size \(s_i\) is at least \(\delta+1\). With
\[
P=\sum_{m=1}^{\delta}\frac{\delta}{m(\delta+1-m)}
=\frac{2\delta H_\delta}{\delta+1}<2H_\delta,
\]
the cited equation (5.3) bounds the contribution from that interval by
\[
\frac{s_i}{\delta+1}\left(\frac1\varepsilon+4P\right).
\]
Summing gives
\[
\sum_{k:A_k\ge\varepsilon}\frac1{A_k}
\le\frac{n}{\delta+1}\left(\frac1\varepsilon+8H_\delta\right).
\]

Adding the two contributions proves Theorem A exactly as stated.

### The corollary

**PROVED.**

For each fixed minimum-degree lower bound \(\delta\), AMR-2026-057, Theorem 1.5 applies to every sufficiently large fixed odd \(d\ge\delta\). Hence
\[
\kappa(\delta)\ge
\sup_{\substack{d\ge\delta\\d\text{ odd}}}\frac{d}{2(d+1)}
=\frac12.
\]
This establishes the lower bound with the required order of quantifiers.

The upper bound follows from Theorem A. For example, the admissible choice
\[
\varepsilon=\frac1{\sqrt{\delta+1}+2}
\]
gives the explicit estimate
\[
\kappa(\delta)\le
\frac12+\frac2{\sqrt{\delta+1}}
+\frac{2+8H_\delta}{\delta+1}.
\]
In particular, \(\kappa(\delta)\to1/2\).

## 5. Theorem B: exact value and all degree bounds

**PROVED.**

Let
\[
(x_1,\ldots,x_5)
=\left(\frac1{1000},\frac3{1000},\frac{11}{1000},
\frac{39}{1000},\frac{71}{500}\right).
\]
The mass per decorated-hub period is
\[
M=1+\sum_{j=1}^5x_j=\frac{299}{250}.
\]

After completing the hub and then successively its five leaves, the six weighted boundary rates are
\[
B_i=2+\sum_{j=i+1}^5\left(1+\frac1{x_j}\right),
\qquad 0\le i\le5.
\]
The constant \(2\) is the edge to the next weight-\(1\) hub. Independently summing these reciprocal rates gives
\[
R=\sum_{i=0}^5\frac1{B_i}
=\frac{8120776994280994565979374571}
{12739285056423156972621328280},
\]
and therefore
\[
K:=\frac RM
=\frac{203019424857024864149484364275}
{380904623187052393481377715572}
=0.532992808431541\ldots>0.5329.
\]

This is an exact rational comparison. The floating search value \(0.533003\) in `rows.out` does not certify a lower bound of \(0.533\); the stated \(0.5329\) is certified.

### Realisation by simple graphs

Fix any required integer degree lower bound \(\delta\). Choose an integer
\[
N\ge\max(2,\delta+1)
\]
and keep it fixed as the number of hubs increases.

Replace every weight-\(s\) node by a clique of size \(1000Ns\). These sizes are integers. For every skeleton edge, use a fresh endpoint in each incident clique. There are enough vertices for these choices: an interior hub needs only seven bridge endpoints.

A bridge endpoint in a clique of size \(r\) has degree exactly \(r\), while an unused vertex has degree \(r-1\). Every clique has size at least \(N\), so the graph has minimum degree at least \(N-1\ge\delta\).

The clique-by-clique order is admissible: start each new clique at its endpoint adjacent to the previously filled clique, then fill its remaining vertices. At a completed-clique boundary, all crossing edges are skeleton bridges, and their rates are exactly the weighted rates divided by \(1000N\).

For \(q\) decorated hubs followed by one undecorated terminal hub,
\[
n=1000N(1+qM),\qquad F\ge1000NqR.
\]
Thus
\[
\liminf_{q\to\infty}\frac Fn
\ge\lim_{q\to\infty}\frac{qR}{1+qM}
=K>0.5329.
\]

This proves the claim for **every** fixed \(\delta\). No simultaneous limit in \(N\) is necessary.

## 6. Correction to the Section 6 threshold

Line 52 reports “52以上” from `thresh.py`. That script tests only \(\varepsilon=k/200\). Its output is reproduced, but the grid misses feasible parameters at \(\delta=51\).

For the older scalar conditions with \(\varphi\) replaced by \(1/2\), set
\[
\delta=51,\qquad \varepsilon=\frac{23}{250},\qquad
\gamma=1-\frac1{2(1-2\varepsilon)}=\frac{79}{204}.
\]
Writing
\[
c_m=\frac{m(52-m)}{51},\quad
P_\varepsilon=\sum_{m=1}^{51}\frac1{c_m-\varepsilon},\quad
E=\max\left(\frac1\varepsilon+P_\varepsilon,\,
2+2\sum_{m=1}^{51}\frac1{c_m}\right),
\]
exact arithmetic gives
\[
P_\varepsilon<\frac{921}{100},\qquad E<\frac{201}{10}.
\]
These bounds imply both long-interval conditions:
\[
E<\gamma\cdot52,\qquad
2P_\varepsilon+E+\frac53<2\gamma\cdot52.
\]
They also imply all short-interval conditions, since their reciprocal-rate sum is at most \(2P_\varepsilon\), and
\[
2P_\varepsilon+\frac53<\gamma\cdot52\le\gamma s
\qquad(52\le s\le103).
\]

I also certified failure below 51 for these scalar conditions. A necessary first condition is \(f_d(\varepsilon)\le0\), where
\[
f_d(\varepsilon)=
\frac1\varepsilon+\sum_{m=1}^d\frac1{c_m-\varepsilon}
-(d+1)\left(1-\frac1{2(1-2\varepsilon)}\right).
\]
This function is strictly convex on \(0<\varepsilon<1/4\). For each integer \(2\le d\le50\), an exact rational tangent certificate gives
\[
f_d(t)-\frac{|f_d'(t)|}{4}>0,
\]
which proves \(f_d(\varepsilon)>0\) throughout that interval. For \(\varepsilon\ge1/4\), the necessary condition is impossible because its right-hand side is nonpositive.

Thus **51 is the minimum for these scalar conditions**. This correction does not improve the already established threshold 45 from the more detailed argument.

## 7. Computational verification and limitations

All four supplied scripts completed with exit status zero. Their outputs match the submitted outputs exactly after excluding timing footers.

| Supplied check | Reproduced result |
|---|---|
| `lemma_tree.py` | 3,000 weighted-tree instances; 203,592 drift and expectation checks; 720,146 monotonicity checks; zero failures |
| `steps8.py` | 217 nontrivial graph/threshold cases; 868 simulated orders; 1,006 thin-state drift checks; zero failures |
| `rows.py` | All eight search/output rows reproduced |
| `thresh.py` | Grid successes beginning at 52 reproduced |

The controls also reproduced their intended failures, including 11,165 failures without the \(1/4\) term in the weighted-tree drift check.

The separately written `independent_check.py` used exact arithmetic and checked:

- 2,261 weighted labelled-tree instances, with 44,898 nontrivial states and 102,660 monotonicity comparisons;
- nine graph/threshold cases on clique chains of sizes \((5,5)\), \((5,6)\), and \((4,5,6)\), obtaining classes by exhaustive cut enumeration;
- 107,502 state recurrences, including direct expectations of the potential at the **next thin state**, with 12 thin-state drift checks and 108 starting-vertex bounds;
- Theorem B’s rational constant and a concrete bridge-degree/boundary-rate realisation.

All completed with zero assertion failures. `threshold_check.py` separately certifies the correction in Section 6 above.

These are **finite computational checks** over the stated ranges. The general conclusions rest on the proofs above, rather than extrapolation from those checks.

**Procedural limitation:** I read the supplied proof before reconstructing its arguments, so this review does not satisfy the instruction to derive each step before reading its justification. The additional verification programs were separately implemented from definitions and Markov recurrences.

The original Gomory–Hu paper PDF could not be opened through the web tool; the needed theorem statement was verified against the linked lecture notes. No mathematical part of the requested review remains blocked. No novelty claim or priority assessment is made.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a third note in Japanese (`NOTE.md`) and its programs, written before version 2 of [AMR-2026-057](../papers/push-pull-minimum-degree/paper.md); the note is not included, and the line numbers refer to it and to the programs of that time. Theorem A of the note is Theorem 1.6 of version 2, its corollary is the statement about $\rho(\delta)$ after Theorem 1.6, written $\kappa(\delta)$ in the report, and Theorem B is Theorem 1.8. Lemma 1 and Lemma 2 of the note are not in the paper, because the proof of Theorem 1.6 was replaced by a shorter one (Lemma 7.1), which is reviewed in ANS-608 and ANS-611. The report corrects a remark in Section 6 of the note: the simple conditions considered there hold from minimum degree 51 on, not only from 52 on. The paper does not use this remark; Theorem 1.7 has another proof, for minimum degree at least 28. “AMR-2026-057” in the report means version 1. The program `rows.py` was replaced by `order_constant.py`. The programs and logs written for the review are not included. The request number was removed, and the word “frozen” was replaced; nothing else was changed. SHA-256 of the original report: `b0c490e7b86e84cc0182d70c2783f03d8ad5ce57005fd40cc50bc771de46ed8d`.
