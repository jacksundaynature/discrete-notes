**Referee report**

The main mathematical conclusions are **PROVED**, including the exact finite conditions for minimum degree \(86\). I found one repairable error in the supplementary chain-test orders; it does not affect the theorems or the sharpness construction.

References below are to the submitted `NOTE.md`, `constants.py`, `constants_w.py`, and `steps.py`. The request’s lemma numbering differs from the submitted note: the two-cut inequality is **Lemma 1**, separation of small steps is **Lemma 2(i)**, and the weighted-tree inequality is **Lemma 3**.

| Requested item | Verdict |
|---|---|
| Two-cut inequality; small-step separation and degree bounds | **PROVED** |
| Reduction to a weighted tree and the golden-ratio constant | **PROVED** |
| Cost of the other steps and Theorem B | **PROVED** |
| Theorem A, regular graphs, and the degree-range table | **PROVED**, with exact finite verification |
| Minimum degree at least \(86\) | **PROVED**, with exact finite verification |
| Asymptotic bounds and regular-chain lower examples | **PROVED**, with the limiting interpretation specified below |
| `constants.py` for the documented invocation | **CORRECT** |
| Supplementary chain-test orders | **WRONG as valid growth orders; repairable** |
| Literature attribution | **CORRECT**; completeness and priority remain **GAP / unassessed** |

Throughout, graphs are finite, simple, and connected. An admissible order means that every vertex after the first has an earlier neighbour.

**1. Two-cut inequality — PROVED**

`NOTE.md`, lines 21–24.

Let
\[
M=S_l\setminus S_k,\qquad |M|=m.
\]
Every \(v\in M\) has at most \(m-1\) neighbours in \(M\), and therefore at least
\[
(d(v)-m+1)^+
\]
neighbours outside \(M\).

An edge from \(M\) to \(S_k\) belongs to \(\partial S_k\); an edge from \(M\) to \(V\setminus S_l\) belongs to \(\partial S_l\). These counted edges are distinct, because each has exactly one endpoint in \(M\). Each contributes at least \(1/d(v)\) to the corresponding rate. Consequently,
\[
A_k+A_l
\ge
\sum_{v\in M}\left(1-\frac{m-1}{d(v)}\right)^+,
\]
and
\[
b_k+b_l
\ge
\sum_{v\in M}(d(v)-m+1)^+.
\]

This argument does not require the order to be admissible.

For \(1\le m\le\delta\), these give
\[
A_k+A_l\ge c_m:=\frac{m(\delta+1-m)}{\delta},
\qquad
b_k+b_l\ge m(\delta+1-m).
\]
Also,
\[
c_m-1=\frac{(m-1)(\delta-m)}{\delta}\ge0,
\]
and partial fractions give
\[
P:=\sum_{m=1}^{\delta}\frac1{c_m}
=\frac{2\delta H_\delta}{\delta+1}<2H_\delta.
\]

Both the inequality and its harmonic-sum consequence are correct.

**2. Small-step separation, degree control, and selected edges — PROVED**

`NOTE.md`, lines 30–33.

If two small cuts, including the artificial endpoint cuts, were at distance \(m\le\delta\), the preceding inequality would give
\[
1\le A_k+A_l<2\varepsilon\le1,
\]
a contradiction. Thus
\[
s_i=t_{i+1}-t_i\ge\delta+1.
\]
The strict inequality comes from the definition \(A_{t_j}<\varepsilon\), so the endpoint \(\varepsilon=1/2\) causes no problem.

For \(x\in I_i\), let \(r_-\) and \(r_+\) count its neighbours before and after \(I_i\). Their incident edges contribute at least \(r_-/d(x)\) and \(r_+/d(x)\) to the two endpoint cuts. Hence
\[
r_-+r_+<2\varepsilon d(x).
\]
There are at most \(s_i-1\) neighbours inside \(I_i\), so
\[
d(x)<s_i-1+2\varepsilon d(x).
\]
In particular,
\[
d(x)(1-2\varepsilon)<s_i,
\]
as asserted in Lemma 2(ii).

For Lemma 2(iii), \(w_j=v_{t_j+1}\) has an earlier neighbour \(u_j\in S_{t_j}\), by admissibility. Therefore \(u_j\in I_{a(j)}\) with \(a(j)<j\). The selected edges are distinct: their later endpoints in the order are the distinct vertices \(w_j\). The edge \(u_jw_j\) crosses precisely the small cuts indexed by
\[
a(j)<i\le j.
\]
Summing their rates proves the displayed lower bound in line 33.

**3. Weighted-tree inequality and Cauchy–Schwarz — PROVED**

`NOTE.md`, lines 35–40.

Write
\[
B_i=\sum_{j:a(j)<i\le j}
\left(\frac1{s_{a(j)}}+\frac1{s_j}\right).
\]
The parent relation \(a(j)<j\) defines a rooted tree with root \(0\).

Fix a node of weight \(s\), whose children have increasing labels \(x_1,\ldots,x_c\) and weights \(D_1,\ldots,D_c\). At cut \(i=x_l\), all edges from this parent to \(x_l,\ldots,x_c\) are active. Thus the contribution assigned to this parent is at most
\[
\sum_{m=1}^{c}\frac1{r_m},
\]
where
\[
r_1=\frac1s+\frac1{D_c},
\qquad
r_{m+1}=r_m+\frac1s+\frac1{D_{c-m}}.
\]

For \(0<\beta<1\), set
\[
\alpha=\frac{(1-\beta)^2}{4\beta}.
\]
Then
\[
(\sqrt\alpha+\sqrt\beta)^2=1+\alpha.
\]
Cauchy–Schwarz gives, for positive \(x,y\),
\[
(\alpha x+\beta y)\left(\frac1x+\frac1y\right)
\ge1+\alpha.
\]

The stated induction
\[
\sum_{i=1}^{m}\frac1{r_i}
\le
\alpha s+\beta\sum_{i=c-m+1}^{c}D_i-\frac{\alpha}{r_m}
\]
is valid. Its base case is the preceding inequality with \(x=s,y=D_c\). For the induction step,
\[
\frac{\alpha}{r_m}+\beta D
\ge
\frac{1+\alpha}{r_m+1/D}
\ge
\frac{1+\alpha}{r_{m+1}},
\]
which supplies exactly the required increment.

Each nonroot cut index is assigned once, to the parent of the node with that index. Summing the local estimates and discarding their nonpositive terminal terms gives
\[
\sum_{i=1}^{T}\frac1{B_i}
\le(\alpha+\beta)\sum_{j=0}^{T}s_j.
\]
Finally,
\[
\alpha+\beta
=\frac1{4\beta}+\frac{5\beta}{4}-\frac12
\]
is minimized at \(\beta=1/\sqrt5\), with value
\[
\phi=\frac{\sqrt5-1}{2}.
\]

There is no missing assumption about sibling order or tree shape.

**4. Theorem B — PROVED**

`NOTE.md`, lines 42–44.

By the degree bound in item 2, every selected edge satisfies
\[
\frac1{d(u_j)}+\frac1{d(w_j)}
\ge
(1-2\varepsilon)
\left(\frac1{s_{a(j)}}+\frac1{s_j}\right).
\]
The weighted-tree inequality therefore bounds the small-step cost by
\[
\sum_{j=1}^{T}\frac1{A_{t_j}}
\le\frac{\phi n}{1-2\varepsilon}.
\]

For the other steps, consider one interval of length \(s=s_i\). The first \(\delta\) internal indices satisfy
\[
A_{t_i+m}\ge c_m-\varepsilon
\ge(1-\varepsilon)c_m.
\]
Their reciprocal-rate sum is at most
\[
\frac{P}{1-\varepsilon}\le2P.
\]

Partition the remaining indices into consecutive windows of length at most \(\delta+1\). Their number \(N\) satisfies
\[
N<\frac{s}{\delta+1}.
\]
In one such window, let \(\mu\ge\varepsilon\) be its minimum rate. The two-cut inequality bounds its cost by the full-window expression
\[
f(\mu)=\frac1\mu+
\sum_{m=1}^{\delta}\frac1{\max(\mu,c_m-\mu)}.
\]
For a shorter window, unused nonnegative terms can be added; the symmetry
\(c_m=c_{\delta+1-m}\) justifies the same expression when the minimum lies inside the window.

For \(\varepsilon\le\mu\le1/2\), this expression equals
\[
\frac1\mu+\sum_m\frac1{c_m-\mu}
\]
and is convex. Its endpoint bounds are
\[
f(\varepsilon)\le\frac1\varepsilon+2P,
\qquad
f(1/2)\le2+2P\le\frac1\varepsilon+2P.
\]
For \(\mu\ge1/2\), using \(\max(\mu,c_m-\mu)\ge c_m/2\) gives the same bound.

Thus the ordinary-step cost in this interval is at most
\[
2P+N\left(\frac1\varepsilon+2P\right)
\le
\frac{s}{\delta+1}\left(\frac1\varepsilon+4P\right).
\]
Summing over intervals yields
\[
F\le
\frac{\phi n}{1-2\varepsilon}
+\frac{n(1/\varepsilon+8H_\delta)}{\delta+1}.
\]

The \(O(\log\delta/\delta)\) statement concerns the ordinary-step **cost per vertex for fixed \(\varepsilon\)**. It is not a bound on the number of ordinary indices.

Taking, for example, \(\varepsilon=\delta^{-1/2}\) for sufficiently large \(\delta\) proves
\[
F\le\left(\phi+O(\delta^{-1/2})\right)n.
\]
Hence the asserted \((\phi+o(1))n\) conclusion is proved uniformly over maximum degrees.

**5. Theorem A and regular graphs — PROVED**

`NOTE.md`, lines 7–10 and 26–28.

In a full window of \(\delta+1\) cut indices, choose a minimum cut size \(\beta\). The two-cut inequality gives
\[
b_{p\pm m}\ge
\max\bigl(\beta,m(\delta+1-m)-\beta\bigr).
\]
If the minimum has \(a\) indices to its left and \(\delta-a\) to its right, the symmetry
\[
m(\delta+1-m)=(\delta+1-m)m
\]
identifies the combined distance terms with \(m=1,\ldots,\delta\). Therefore
\[
\sum_{\text{window}}\frac1{A_k}
\le\frac{\Delta w_\delta}{2}
\le\delta+1.
\]

For the initial \(\delta\) indices,
\[
b_m\ge m(\delta+1-m),
\]
so their cost is at most
\[
\frac{\Delta H_\delta}{\delta+1}\le\delta-\frac23.
\]
Writing
\[
n-1=\delta+q(\delta+1)+r,\qquad 0\le r\le\delta,
\]
the final \(r\) indices each cost at most \(\Delta/(2\delta)\le1\). Consequently,
\[
F\le\delta-\frac23+q(\delta+1)+r=n-\frac53.
\]

This proves Theorem A. Its proof actually applies to arbitrary vertex permutations.

The regular-graph verification can be made entirely analytic, eliminating the finite-table dependence in line 28. Put
\[
C_m=m(d+1-m)\ge d,
\qquad
f_d(\beta)=\frac1\beta+\sum_{m=1}^{d}
\frac1{\max(\beta,C_m-\beta)}.
\]
For \(1\le\beta\le d/2\), \(f_d\) is convex, so it suffices to bound its endpoint values. For \(\beta\ge d/2\),
\[
f_d(\beta)\le\frac2d+\frac{4H_d}{d+1}.
\]
Also,
\[
f_d(1)\le1+\frac{2dH_d}{d^2-1}.
\]
The elementary inequality \(2H_d\le d+1\), valid for every \(d\ge2\), gives
\[
\frac2d+\frac{4H_d}{d+1}\le2+\frac2d,
\]
and
\[
1+\frac{2dH_d}{d^2-1}
\le2+\frac1{d-1}\le2+\frac2d.
\]
Thus
\[
w_d\le\frac{2(d+1)}d
\]
for all \(d\ge2\). The endpoint condition follows from
\[
\frac{dH_d}{d+1}\le\frac d2\le d-\frac23.
\]
Every connected \(d\)-regular graph with \(d\ge2\) therefore satisfies the claimed bound.

The window argument also gives
\[
F\le\frac{dw_d}{2(d+1)}\,n+O(d).
\]
Since the preceding estimates imply
\[
w_d=1+O\!\left(\frac{\log d}{d}\right),
\]
this coefficient tends to \(1/2\). At \(d=3\), the exact value \(w_3=7/3\) gives coefficient \(7/8=0.875\).

**6. Degree-range table — PROVED by exact finite verification**

`NOTE.md`, line 9; `constants.py`, lines 8–12; `constants_w.py`, lines 2–3.

The infinite maximum defining \(w_\delta\) is reduced correctly to a finite search. If
\[
C_{\max}=\max_m m(\delta+1-m)
=\left\lfloor\frac{(\delta+1)^2}{4}\right\rfloor,
\]
then for \(\beta\ge C_{\max}\) the objective is
\[
\frac{\delta+1}{\beta},
\]
which decreases. The author’s search includes every necessary value and one redundant final value.

My independent exact computation reproduced all **59 rows**, \(2\le\delta\le60\), and found that \(\beta=1\) is the unique maximizer in every row. It checked all three conditions of Theorem A, not just the window condition.

The stated entries are correct:

| Minimum degree \(\delta\) | Largest \(\Delta\) certified by these conditions |
|---:|---:|
| 3 | 3 |
| 4 | 4 |
| 5 | 6 |
| 6 | 7 |
| 7 | 9 |
| 8 | 10 |
| 10 | 14 |
| 20 | 31 |
| 60 | 105 |

These are sufficient ranges supplied by Theorem A. They are not claims that the conclusion fails outside the table.

**7. Minimum degree at least \(86\) — PROVED**

`NOTE.md`, lines 46–49; `constants.py`, lines 13–30.

Fix \(\varepsilon=2/25\). Use the rational upper bound
\[
\phi<\phi_+:=\frac{6181}{10000},
\qquad
\gamma_+:=1-\frac{\phi_+}{1-2\varepsilon}
=\frac{317}{1200}.
\]
The assertion establishing \(\phi<\phi_+\) is exact.

For an interval of length \(s\), let \(R(s)\) bound its ordinary-step cost. It suffices to prove
\[
R(s)+\frac53\le\gamma_+s.
\]
Indeed, summing this over the \(T+1\) intervals and adding the small-step bound gives
\[
F\le n-\frac53(T+1)\le n-\frac53.
\]

For \(\delta+1\le s\le2\delta+1\), every internal index is within \(\delta\) of an endpoint. The directly checked bound is
\[
R(s)\le
\sum_{i=1}^{s-1}
\min\left\{
\frac1{c_i-\varepsilon},
\frac1{c_{s-i}-\varepsilon}
\right\},
\]
with unavailable terms omitted. This is the correct endpoint estimate.

For \(s\ge2\delta+2\), remove \(\delta\) indices at each end and partition the middle into
\[
N=\left\lceil\frac{s-1-2\delta}{\delta+1}\right\rceil
\]
windows. Define
\[
P_\varepsilon=\sum_{m=1}^{\delta}\frac1{c_m-\varepsilon},
\qquad
E=\max\left(\frac1\varepsilon+P_\varepsilon,\,2+2P\right).
\]
Then
\[
R(s)\le2P_\varepsilon+NE.
\]
The ceiling definition implies
\[
s\ge(N+1)(\delta+1).
\]
Therefore the two conditions
\[
E\le\gamma_+(\delta+1),
\]
\[
2P_\varepsilon+E+\frac53
\le2\gamma_+(\delta+1)
\]
are sufficient for every \(N\ge1\). These are precisely the long-interval conditions checked by the program.

My independent computation verified:

- all \(315\) degrees \(86\le\delta\le400\);
- all \(76{,}860\) short-interval inequalities in that range;
- both long-interval inequalities at every degree;
- failure of the stated sufficient conditions for all \(1{,}452\) grid pairs \(20\le\delta\le85\), \(\varepsilon=k/200\), \(8\le k<30\).

At \(\delta=86\), the positive slacks are approximately:

| Condition | Slack |
|---|---:|
| \(\gamma_+(\delta+1)-E\) | \(0.2332853\) |
| \(2\gamma_+(\delta+1)-2P_\varepsilon-E-5/3\) | \(1.0506892\) |
| Minimum short-interval slack | \(11.0666186\) |

These decimals are diagnostic displays; the comparisons were exact.

For \(\delta\ge401\), the checked crude condition is
\[
\frac{1/\varepsilon+8H_{401}+5/3}{402}
\approx0.166034961
<
\frac{317}{1200}.
\]
Its left-hand side decreases with \(\delta\). In fact, with \(K=1/\varepsilon+5/3\),
\[
\frac{K+8H_{\delta+1}}{\delta+2}
-\frac{K+8H_\delta}{\delta+1}
=
\frac{8-K-8H_\delta}{(\delta+1)(\delta+2)}<0.
\]

Thus the infinite tail is covered analytically. No testing of actual graphs of minimum degree \(86\) is needed for this certificate.

The number \(86\) is a verified threshold for these sufficient conditions, not a proved optimal threshold for either the method or the conjecture.

**8. Exactness and execution of `constants.py` — CORRECT**

For the documented command `constants.py 2/25`, the finite conditions match the proof.

The rounding function in line 16 computes
\[
\frac{\lceil10^{20}x\rceil}{10^{20}}
\]
using integers. All reciprocal bounds are rounded upward. The use of \(\phi_+\) makes the available \(\gamma\) smaller, also conservatively. All pass/fail comparisons use integers or `Fraction`; floating-point conversion is confined to printed displays.

I reran the author’s program. Its **63 result lines matched the submitted output exactly**, including:

- the first successful grid degree \(86\);
- successful parameters \(3/40,2/25,17/200\) at degree \(86\);
- validity of \(\varepsilon=2/25\) throughout \(86,\ldots,400\);
- the crude condition at \(401\).

The independent verifier used separately written integer-ceiling and rational calculations.

There is a minor command-line defect: without an argument, `e` and `v` are undefined when line 30 is reached. The documented invocation supplies the argument, so this does not affect the certificate.

**9. Regular chains and sharpness — PROVED, with a test-harness correction**

`NOTE.md`, lines 53–55.

The end caps exist for every odd \(d\ge3\). On \(d+2\) vertices, take the complement of a three-vertex path and a matching on the remaining \(d-1\) vertices. The path centre has degree \(d-1\), and all other vertices have degree \(d\). Attaching one bridge at the deficient vertex makes the cap \(d\)-regular.

For an internal \(K_{d+1}-ae\) block entered at \(a\) and exited at \(e\), informing \(a\) first and \(e\) last gives
\[
b=m(d+1-m)-1\quad(1\le m\le d),
\]
followed by the single outgoing bridge. Its reciprocal-rate contribution is exactly
\[
\frac d2\left(
1+\sum_{m=1}^{d}\frac1{m(d+1-m)-1}
\right).
\]
When \(\beta=1\) maximizes \(w_d\), this equals \(dw_d/2\).

With valid orders in the two caps, their contribution is independent of the number \(q\) of internal blocks. Hence
\[
\frac Fn\longrightarrow\frac{dw_d}{2(d+1)}
\qquad(q\to\infty).
\]
The coefficient is therefore optimal for orderwise bounds for every odd \(3\le d\le59\), exactly the odd degrees in the verified range \(d\le60\). This does not assert sharpness of the corresponding expected-time coefficient at each fixed degree.

For expected time, start in the left cap. Each of the \(q+1\) bridges must transmit sequentially. Once its left endpoint is informed, transmission has rate \(2/d\), giving mean delay \(d/2\). Thus
\[
\operatorname{ast}_a(G)\ge\frac{(q+1)d}{2},
\]
and
\[
\liminf_{q\to\infty}\frac{\operatorname{ast}_a(G)}n
\ge\frac{d}{2(d+1)}.
\]
Together with the regular-graph upper bound, this proves that these chains have
\[
\frac{\operatorname{ast}_a(G)}n\longrightarrow\frac12
\]
when both the odd degree \(d\) and the number of blocks \(q\) tend to infinity. The unrestricted high-minimum-degree extremal coefficient is therefore bounded below by \(1/2\) and above by \(\phi\), as claimed.

**Supplementary test error — WRONG, repairable.** In `steps.py`, line 60,
```python
B=endblock();e(last,B[0]);o+=B
```
places \(B[1]\) immediately after \(B[0]\). But \(B[0]B[1]\) is a removed edge, and \(B[1]\) has no other earlier neighbour. Thus the four chain permutations counted as orders are not admissible growth orders. Direct extraction of the author’s constructor found the invalid steps \(55,81,107,133\) for \(d=3,5,7,9\), respectively.

A valid right-cap order is
```python
[B[0], B[3], B[1], B[2]] + B[4:]
```
The defect affects the description of those tests, not Theorem A, whose proof works for arbitrary permutations. It also leaves the internal-block identities unchanged.

My independent construction used valid cap orders for all **29 odd degrees \(3,\ldots,59\)** and verified all **1,856 internal-block cut identities** in those finite examples.

**10. Weighted-tree lower observations — distinguish proof from heuristic**

`NOTE.md`, lines 17, 56, and 80.

The assertion that the weighted-tree constant cannot be reduced to \(1/2\) is **PROVED**. For the stated chain with \(41\) unit-weight hubs and \(40\) leaves of weight \(13/100\), independent exact computation gives
\[
\frac{W}{\sum s_j}=\frac{500}{973}>\frac12.
\]

The values approximately \(0.533044\) and \(0.594\), and the proposed transfer of the former to graph orders, remain **NUMERICAL / HEURISTIC**. The note appropriately labels the construction sketch as unproved. The sentence in line 80 suggesting an orderwise range starting near \(0.533\) should retain that qualification: the proved graph lower endpoint established here is \(1/2\).

**11. Independent verification and execution limitations**

The reviewer programs are `independent_constants.py` and `independent_graphs.py`. Both completed with direct Python exit status **0**.

| Independent check | Verified range or count |
|---|---:|
| Exact degree-table rows | \(2\le\delta\le60\), 59 rows |
| Explicit high-degree certificate | \(86\le\delta\le400\), 315 rows |
| Primary short-interval conditions | 76,860 inequalities |
| Unsuccessful lower-degree parameter grid | 1,452 pairs |
| Graph orders tested from edge-set cut definitions | 1,808 admissible orders |
| Two-cut inequalities | 68,786 pairs |
| Vertex degree bounds inside small-cut intervals | 20,058 |
| Ordinary-interval cost bounds | 1,987 |
| Selected-edge cut bounds | 143 |
| Increasing-parent weighted trees, one rational weight assignment each | 5,913 |
| Regular-chain constructions with valid orders | 29 |

The graph checks enumerated connected labelled graphs on \(2,\ldots,5\) vertices, exhausted admissible orders through four vertices, sampled candidate permutations at five vertices, and included \(36\) larger trees of cliques. They are numerical corroboration, not substitutes for the proofs.

All programs were single-threaded. The author-program run took about \(175\) seconds. The `nice` priority change was denied, although the utility continued the computation. The `/usr/bin/time -l` wrapper subsequently failed on denied access to `kern.clockrate` and exited with status \(1\); I therefore do not report that wrapper as a successful exit or claim a measured peak-memory figure. The direct independent runs succeeded.

**12. Literature — CORRECT attribution; completeness and priority unassessed**

Acan, Collevecchio, Mehrabian, and Wormald use the same unit-rate vertex-clock model. Their Theorem 1 gives \(\operatorname{ast}_a(G)<4n\); Open Problem 3 asks for the best constant factors in Theorems 1 and 2. Section 2.3 establishes the endpoint-path value \(n-5/3\). The present conclusions address restricted graph classes within that broader problem; they do not settle its general sharp constant. [Original paper](https://arxiv.org/pdf/1411.0948).

Relevant subsequent work includes Panagiotou–Speidel’s logarithmic bounds for Erdős–Rényi graphs, Angel–Mehrabian–Peres’s comparison of synchronous and asynchronous expected times, and Mans–Pourmiri’s degree- and expansion-sensitive framework for static and dynamic graphs. These have different conclusions from the orderwise bounds reviewed here. [Random graphs](https://arxiv.org/abs/1608.01766), [comparison theorem](https://arxiv.org/abs/1704.00874), [static and dynamic framework](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.OPODIS.2021.31).

**Search record:** searches were conducted on **2026-12-24 JST**; the final recorded clock reading was **21:05:10 JST**. Queries covered asynchronous push&pull, regular graphs, minimum degree, worst-case linear bounds, \(n-5/3\), and the proposed constant. OEIS-restricted web searches supplied no relevant match. Direct GitHub searches for both “rumor spreading” and “rumour spreading” returned no matches in the specified trureturing repository or Left to Solve pull requests. These searches are not exhaustive, and no priority claim is made.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a note in Japanese (`NOTE.md`) and its programs, written before the text of [AMR-2026-057](../papers/push-pull-minimum-degree/paper.md); the note is not included, and the line numbers refer to it and to the programs of that time. Theorem A of the note is Theorem 1.1 of the paper, its case of regular graphs is Theorem 1.2, Theorem B is Theorem 1.3, and the lower bound for the expected time is Theorem 1.5. The corollary for minimum degree 86 is contained in Theorem 1.4, which has 45 in place of 86 and another proof, see [ANS-593](ANS-593-codex-pp7.md); the proof for 86 and the program `constants.py` are not in the paper. Lemma 1, Lemma 2 and Lemma 3 are Lemmas 2.1, 5.1 and 4.1. The number $\varphi$ of the paper is written $\phi$ in the report. The program `constants_w.py` was rewritten as `bounds.py`, and `steps.py` as `check_steps.py`. After the report the order in the last block of the chains was corrected as proposed, the range $3\le d\le59$ was stated, the numerical values about 0.533 and 0.594 were marked as heuristic, and the English text was written. These changes were confirmed in [ANS-596](ANS-596-codex-057-confirm.md) and [ANS-597](ANS-597-codex-057-45-confirm.md). The programs and logs written for the review are not included. The request number was removed, and the word “frozen” was replaced; nothing else was changed. The names of theorems, sections and programs of the paper in this note refer to version 1 of the paper. SHA-256 of the original report: `5c6946238c58596e121193990920bcc61852b246b672670632a117be9aba6572`.
