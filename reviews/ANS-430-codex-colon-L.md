**REQ-430 — Referee report**

**Theorem L is CORRECT. Theorem K2 and Corollary K3 are CORRECT. Proposition 6.3 of the release paper is CORRECT.** I found no substantive gap requiring a change to any statement.

The delicate arguments work: Lemma B uses an absorption-hazard estimate; Section 4 uses genuinely disjoint sets of independent edge variables; Section 7 uses fresh clocks after a stopping time; and K2(ii) has the required cancellation. Detailed justifications follow.

This was not a blind review. Fresh verification programs were written independently from the transition rules and do not import the author’s programs.

Line references below mean:

- **L:** `NOTE4.md`.
- **K:** `NOTE6.md`.
- **P:** `paper.md`.

**1. Theorem L: verdicts by step**

| Claim or step | Lines | Verdict |
|---|---:|---|
| Statement and scope of Theorem L | L7–10 | **CORRECT** |
| Directed exponential first-passage model; \(T=n\mathbb E\tau\); monotonicity | L12 | **CORRECT** |
| Parameters and division into three regimes | L14–16, L34 | **CORRECT** |
| Universal-vertex case, including strictness | L20 | **CORRECT** |
| Shortest-path degree sum (2.1) | L24 | **CORRECT** |
| Exponential-moment estimate (2.2) | L26 | **CORRECT** |
| Large-\(m\) tail bound and comparison | L28–32 | **CORRECT** |
| Lemma B(i) | L40–46 | **CORRECT** |
| Lemma B(ii) | L48 | **CORRECT** |
| Decomposition through \(h\) | L50 | **CORRECT** |
| Independence of \(X,Y\), padding to \(X_k\), and (4.1)–(4.2) | L54–58 | **CORRECT** |
| Exceptional set \(R''\) and (4.3) | L60–62 | **CORRECT** |
| Direct and alternative-path bounds (4.4)–(4.6) | L64–66 | **CORRECT** |
| Harmonic-number comparison | L70 | **CORRECT** |
| Case \(a\le N/4\), including constants | L74–80 | **CORRECT** |
| Case \(a>N/4\): \(R''\) and \(R'\) | L84–88 | **CORRECT** |
| Huge-vertex hitting-time moment bound | L89–90 | **CORRECT** |
| Restart at the last huge vertex | L91 | **CORRECT**, with the stopping-time construction detailed below |
| Uniform \(o(N)\) error and final strict inequality | L92–96 | **CORRECT** |

All paths used in these estimates must be **ordinary graph shortest paths**, chosen from the graph before revealing passage times. That is the interpretation used in the note.

**PROVED — exact agreement of time models.**

Give each vertex an independent rate-one Poisson clock and each ring an independent uniformly chosen neighbour. Ignore rings at unoccupied vertices. The superposed clock has rate \(n\), and its successive vertex labels are independent and uniform. Thus its embedded discrete process is exactly the stated process, including unsuccessful steps.

If \(K\) is its discrete completion step, the inter-ring times are independent of the vertex labels and neighbour choices. Consequently
\[
\mathbb E\tau=\frac{\mathbb EK}{n},
\qquad T(G,v)=n\mathbb E\tau.
\]

Splitting each vertex clock by its neighbour labels gives independent directed-edge Poisson streams of rates \(1/d(x)\). Starting these streams when their source becomes occupied yields independent exponential first-passage variables of means \(d(x)\). The minimum-path construction therefore has exactly the required law.

This also matches the original paper’s modified Moran convention: it selects uniformly among **all** vertices and counts steps in which an unoccupied vertex is selected. [Kopfová–Tkadlec, Model section](https://arxiv.org/html/2410.09476v1).

Monotonicity in the initial occupied set follows by using the same directed-edge Poisson streams.

**PROVED — Lemma B.**

For \(v\in R\), suppress transmissions outside \(R\cup\{h\}\), retaining the original degrees in the edge rates. This can only delay reaching \(h\).

Before \(h\) is occupied, let \(r\ge1\) be the number of occupied vertices in \(R\). For an occupied \(x\), write \(o(x)\) for its unoccupied neighbours in \(R\).

If \(o(x)\ge r+m\), then
\[
d(x)\le 1+o(x)+(r-1)+m\le2o(x).
\]
Thus this vertex generates births in \(R\) at rate at least \(1/2\).

Otherwise, using integrality,
\[
d(x)\le1+(r+m-1)+(r-1)+m\le2(r+m),
\]
so its transmission rate to \(h\) is at least \(1/[2(r+m)]\).

Partition the states before absorption into two types.

- If at least half the occupied vertices are large, births in \(R\) occur at total rate at least \(r/4\). Each value of \(r\) occurs in at most one visited state, so expected time in these states is at most \(4H_a\).
- Otherwise, the total absorption rate into \(h\) is at least
  \[
  \frac{r}{4(r+m)}\ge\frac1{4(m+1)}.
  \]
  The expected integral of the absorption rate before absorption is one. Hence expected time in these states is at most \(4(m+1)\).

This proves
\[
\mathbb E_vt_h\le4H_a+4m+4
\qquad(v\in R).
\]

For \(v\in Z\), choose a shortest path to \(M\),
\[
x_0=v,\ldots,x_j\in Z,\quad x_{j+1}\in M.
\]
Every \(x_i\), \(i<j\), has all its neighbours in \(Z\). Closed-neighbourhood counting inside \(Z\) gives
\[
\sum_{i<j}d(x_i)\le3m.
\]
If \(x_j\) has \(k\ge1\) neighbours in \(M\), transmitting to any of them has mean
\[
\frac{d(x_j)}k\le\frac{m-1+k}{k}\le m.
\]
Thus the expected first arrival in \(M\) is at most \(4m\). Every possible first arrival belongs to \(R\): it is adjacent both to \(h\) and to a vertex in \(Z\). Strong Markov and monotonicity now give
\[
\mathbb E_vt_h\le8m+4H_a+4.
\]
The cases \(v=h\) and \(v\in\Lambda\) are immediate. This proves Lemma B for arbitrary \(h\), without assuming maximal degree.

The phrase “one state for each \(r\)” in L46 concerns the successive **distinct occupied sets** of the restricted process; unsuccessful attempts do not create additional holding states.

**PROVED — Section 4 independence and tail estimates.**

A shortest weighted path can be chosen simple because all weights are positive. A pendant leaf cannot be an internal vertex of such a path. Therefore
\[
Y=\max_{y\in R\cup Z}\operatorname{dist}(h,y)
\]
does not depend on any \(W_{h\lambda}\), \(\lambda\in\Lambda\). These variables determine \(X\), so \(X\) and \(Y\) are independent. Independent padding preserves that independence.

In particular,
\[
\begin{aligned}
\mathbb E\max(X_k,Y)-\mathbb EX_k
&=\int_0^\infty\Pr(X_k\le s,\ Y>s)\,ds\\
&\le\sum_{y\in R\cup Z}
\int_0^\infty
(1-e^{-s/D})^k
\Pr(\operatorname{dist}(h,y)>s)\,ds.
\end{aligned}
\]
This proves (4.1). Substitution \(u=e^{-s/D}\) proves (4.2), including both displayed integer cases.

For \(y\in R'\), choose the alternative path in \(G-h\). Its initial vertex differs from \(y\), and its edges do not involve \(h\). Thus
\[
W_{hy},\qquad W_{hx_1},\qquad Q
\]
use disjoint directed edges and are independent. The two-route estimate in (4.5) is valid.

Its degree bound also holds: closed-neighbourhood counting along that path in the \(N\)-vertex graph \(G-h\) gives
\[
\sum_i d_G(x_i)
\le\sum_i\bigl(d_{G-h}(x_i)+1\bigr)\le3N.
\]
For \(z\in Z\), conditioning on \(Q\) proves (4.6).

Finally, different vertices of \(R''\) belong to different components of \(G-h\), and each such component contains a vertex in \(Z\). Hence \(|R''|\le m\).

**PROVED — Section 7, including several huge vertices.**

Fix \(\eta=1/100\). Lemma B and monotonicity imply that, for every huge vertex \(w\), its expected remaining hitting time from any nonempty occupied state is at most
\[
8\eta N+4H_N+4\le B:=9\eta N
\]
for sufficiently large \(N\).

Applying conditional Markov inequalities in successive blocks of length \(2B\) gives
\[
\Pr(\operatorname{dist}(h,w)>2jB)\le2^{-j}.
\]
Since \(2B/D\le0.2\) eventually,
\[
\mathbb E e^{\operatorname{dist}(h,w)/D}
\le
\sum_{j\ge0}2^{-j}e^{0.2(j+1)}
=
\frac{e^{0.2}}{1-e^{0.2}/2}<4.
\tag{1}
\]

For a fixed \(z\in Z\), choose an ordinary shortest path from \(h\) to \(z\), and let \(w=x_i\) be its last huge vertex.

If \(w=z\), (1) immediately gives the claimed tail bound.

Otherwise let \(T_w\) be the first occupation time of \(w\). It is a stopping time. Conditional on the history at \(T_w\), the occupied set contains \(w\). Restart a comparison process with only \(w\) occupied, using the future Poisson streams and allowing only successive transmissions along the remaining path. By monotonicity this comparison process reaches \(z\) no earlier than the original process.

The future streams are independent of the history at \(T_w\). Their successive path waiting times are independent exponentials. Hence
\[
\operatorname{dist}(h,z)
\le_{\mathrm{st}}T_w+W+Q,
\]
where the three variables on the right are independent, \(W\) has mean \(d(w)\le D\), and every source degree in \(Q\) is at most \((1-\eta)N\).

This is a **fresh-clock comparison**. Independence of \(T_w\) from the original preassigned suffix weights is unnecessary and should not be asserted.

For sufficiently large \(N\),
\[
D\ge(1-\eta/2)N,
\qquad
\frac{d(x)}D\le1-\eta/2
\]
for every source in \(Q\). Its source-degree sum is at most \(3N\). Equation (2.2) therefore gives, for example,
\[
\mathbb E e^{Q/D}\le K_\eta,
\qquad K_\eta=(\eta/2)^{-4}.
\]
The exponent \(4\) is a valid uniform overestimate. Conditioning on \(T_w,Q\), and replacing \(W\) by a larger exponential of mean \(D\), yields
\[
\Pr(\operatorname{dist}(h,z)>s)
\le
e^{-s/D}\mathbb Ee^{T_w/D}\mathbb Ee^{Q/D}
\le4K_\eta e^{-s/D}.
\tag{2}
\]

There is no restriction on how many huge vertices occur.

The resulting asymptotic estimates are uniform over graphs. Indeed, with
\[
k=\lceil3N/4\rceil,\qquad
C_R=16\Gamma(11/8)(4/3)^{11/8},
\]
the bounds give
\[
\mathbb E\tau
\le
DH_k+
\left(8+\frac43+\frac{16K_\eta}3\right)m
+4H_N+4+C_RN^{5/8}.
\tag{3}
\]
Here one may use
\[
B(\alpha,k+1)\le\Gamma(\alpha)k^{-\alpha}.
\]
Because \(m<4N\ln\ln N/\ln N\), the entire error in (3) is uniformly \(o(N)\). Also
\[
D-k=N/4-m+O(1)=N/4+o(N).
\]
Thus
\[
\mathbb E\tau\le DH_D-N/4+o(N)<NH_N
\]
for all sufficiently large \(N\), with one common threshold.

**PROVED — remaining comparisons and conclusion.**

The closed-neighbourhood argument in L24 gives the stated \(3N\) bound. The monotonicity used in (2.2) gives the printed exponential moment, and tail integration gives
\[
\mathbb E\tau\le
\frac{D(\ln N+1)+3N\ln(1/\varepsilon)}{1-\varepsilon}.
\]
For \(\varepsilon=1/\ln N\) and \(m\ge4N\ln\ln N/\ln N\), this is
\[
N\ln N-N\ln\ln N+O(N)<NH_N,
\]
uniformly over that regime.

In the small-\(a\) case, \(m=o(N)\) implies eventually
\[
\ell\ge N/2,\qquad d(x)\le a+m\le D/2\quad(x\ne h).
\]
The moment constant \(256\) is valid. The contributions \(256\), \(2m\), and \(512m\) in L76–78 follow. Consequently
\[
\mathbb E\tau\le DH_D+(4H_a-a)+522m+260
\le DH_D+787m.
\]
The exact maximum of \(4H_a-a\), for integer \(a\ge0\), is \(13/3\), attained at \(a=3,4\). Since
\[
NH_N-DH_D\ge m(H_D+1),
\]
the condition \(H_D>786\) suffices.

When \(m=0\), the diameter-two bound applies. For a nonstar, choose an edge \(xy\) avoiding \(h\) and an endpoint \(y\ne v\). The graph \(G-y\) is connected because \(h\) is universal, so an admissible order ending at \(y\) exists and has positive probability. Its last rate is strictly greater than \(1/N\), proving strictness.

These arguments exhaust all regimes and prove Theorem L. The threshold is extremely large; the proof does not establish the unrestricted all-\(n\) conjecture or either orderwise conjecture.

**2. Theorem K2 and Corollary K3**

| Claim or step | Lines | Verdict |
|---|---:|---|
| Definitions and condition (C) | K3–9 | **CORRECT** |
| Reduction to a core start; \(C'=0\) | K17 | **CORRECT** |
| Rate bound (2.1) and elementary products | K19–25 | **CORRECT** |
| Costs before \(h\) | K28 | **CORRECT** |
| Core costs after \(h\) | K29 | **CORRECT** |
| Costs of \(h\)-leaves before the final phase | K30 | **CORRECT** |
| Costs of other leaves before the final phase | K31 | **CORRECT** |
| Final-phase exchange argument | K32 | **CORRECT** |
| Case (i), including (2.2) | K34–40 | **CORRECT** |
| Case (ii), including cancellation and (2.3) | K42–48 | **CORRECT** |
| Deduction of K2 from (C) | K50 | **CORRECT** |
| Monotonicity and infinite part of K3 | K54–57 | **CORRECT** |
| Exhaustive exceptional cases for K3 | K58 | **CORRECT**, using finite exact computation independently reproduced below |

A leaf-start order begins with that leaf followed by its core neighbour. Swapping these first two vertices produces a core-start admissible order with the same total cost: the first rate is \(1\) in either order, and all occupied sets from the second stage onward agree.

For \(h\) occupied, direct summation gives
\[
DA\ge b+r+\kappa\bigl((p-1)b+R\bigr).
\]
The five stage estimates follow as printed. In the final phase, exchanging an \(h\)-leaf followed by another leaf changes the intermediate denominator from
\[
r-1+\kappa R
\quad\text{to}\quad
r+\kappa(R-1).
\]
The latter is no larger because \(\kappa\ge1\). Thus taking other leaves first maximizes the upper-bound sum.

**PROVED — the cancellation in case (ii).**

Put
\[
q=\frac{D}{r_0+a},\qquad
s_j=\frac{D}{r_0+j},\qquad
u=M+1-p_0,\qquad v=p_0-1.
\]
Then \(u+v=M\). Apart from \(DH_D\) and the harmonic correction \(2c_2H_M/m\), the core and \(h\)-leaf estimate is
\[
-\sum_{j=1}^M s_j+uq+v.
\tag{4}
\]

Let \(t=\min(R_0,M)\). The first \(t\) final-phase other-leaf terms satisfy
\[
\frac{D}{r_0+\kappa R}\le s_R
\qquad(1\le R\le t),
\]
so they cancel \(s_1,\ldots,s_t\).

Every remaining \(s_j\) is at least both \(q\) and \(1\), because
\[
j\le M\le a,\qquad r_0+j\le c_1+M=D.
\]
Regard \(uq+v\) as a list of \(M\) positive terms: \(u\) copies of \(q\) and \(v\) copies of \(1\). The remaining \(M-t\) negative terms cancel any \(M-t\) members of this list. At most \(t\) members remain, each bounded by
\[
\max(q,1)\le\frac{d_2}{M-1}.
\]
Thus the remainder of (4), after accounting for these leaves, is at most
\[
t\frac{d_2}{M-1}.
\]
All further other-leaf costs are at most \(d_2/M\), proving (2.3). This argument also covers \(p_0=m\), when \(u=0\).

For case (i), the same argument uses \(M-1\) subtraction terms and \(M-1\) copies of \(q\), giving (2.2).

Finally,
\[
NH_N-DH_D\ge C'(H_D+1)
\]
and \(c_2\le C'\), so condition (C) proves K2 exactly as stated.

**PROVED / EXACT COMPUTATION — Corollary K3.**

For fixed \(c_2\), increasing \(c_1\) improves (C). Setting \(c_1=c_2=x\), the left side minus right side increases with \(x\), with increment
\[
\frac1{M-1}-\frac1{M+x+1}>0.
\]

For \(M\ge4\), it therefore suffices to take \(x=M\). Both terms of
\[
\frac{2M}{M-1}+\frac{2H_M}{M+1}
\]
decrease with \(M\), whereas \(H_{2M}+1\) increases. At \(M=4\),
\[
\frac72<1+H_8=\frac{1041}{280}.
\]
For \(M=3,c_2=1\), the claimed inequality also holds.

The remaining cases are exactly:

| \(M\) | \(c_2\) | Exceptional \(c_1\) | Number of sorted leaf-count shapes |
|---:|---:|---|---:|
| 2 | 1 | \(1,\ldots,8\) | 16 |
| 2 | 2 | \(2,\ldots,28\) | 81 |
| 3 | 2 | \(2\) | 6 |
| 3 | 3 | \(3,\ldots,6\) | 40 |
| **Total** | | | **143** |

Independent rational dynamic programming verifies (I) for every one of these shapes and every core start. The leaf-start reduction completes the proof.

Thus K3 is correct with a finite exact-computation component. It includes the superseded Theorem K, since \(C\le m\) implies \(c_2\le m/2\le m-1\). No claim about (II) follows from this argument.

**3. Proposition 6.3 and release-paper changes**

**PROVED — Proposition 6.3 is CORRECT throughout P190–204.**

Global minimality over **all graphs and orders** is essential and is explicitly stated.

If \(A_k\ge j/N\), deleting that factor from a violating product produces a violation with \(j-1\) factors. The one-factor case is impossible because every nonempty proper occupied set has rate at least \(1/N\).

Suppose the unoccupied boundary consists only of \(w\). Write \(S=S_k\), \(s=|S|\), \(U=V\setminus S\), \(u=|U|\), and let \(E\ge1\) count the edges from \(S\) to \(w\). Their source degrees are at most \(s\), so \(A_k\ge E/s\).

The graph \(G[U]\) is connected: a component avoiding \(w\) could have no edge to \(S\), contradicting connectivity of \(G\). Replacing the \(E\) occupied neighbours of \(w\) by \(E\) pendant leaves preserves its degree and every relevant later rate. The printed leaf–\(w\)–remaining-leaves prefix is admissible.

Put
\[
a=u+E-1,\qquad \delta=s-E,\qquad N=a+\delta.
\]
Global minimality gives the later selected product at least
\[
\frac{(j-1)!}{a^{j-1}}.
\]
Also \(j\le u\), hence \(a\ge j+E-1\), and
\[
N^j\ge a^{j-1}(a+j\delta),
\]
\[
E(a+j\delta)-js
\ge(E-1)(E+j\delta)\ge0.
\]
Therefore the full selected product is at least \(j!/N^j\), a contradiction.

There must consequently be at least two unoccupied boundary vertices. Their combined rate is at least \(2/N\), forcing \(j\ge3\). Corollary 4.2 excludes diameter at most two.

I compared the release text directly with the frozen paper reviewed in ANS-420.

| Release change | Lines | Verdict |
|---|---:|---|
| Review-status and provenance updates | P5, P253–257 | **CORRECT** |
| Abstract distinguishes continuous-time distribution and arithmetic ranges | P9 | **CORRECT** |
| Pendant representatives count in piece diameters | P19 | **CORRECT** |
| Continuous-time qualification of stochastic domination | P29 | **CORRECT** |
| Added proof of Proposition 6.3 | P190–204 | **CORRECT** |
| Corrected spanning-tree-obstruction description | P206 | **CORRECT**; existence independently verified exactly |
| Program locations and specified control range | P221–223 | **CORRECT** as descriptions of the supplied files and outputs |
| Base-two logarithm for FPRU | P245 | **CORRECT**, consistent with the correction established in ANS-420 |

For the spanning-tree obstruction, the supplied six-vertex graph has edges
\[
01,02,03,05,12,13,14,23,24,34.
\]
I independently enumerated all **75** spanning trees and computed their continuous-time expectations exactly, keeping the original graph’s degrees as source means. From vertex \(4\), the minimum over all spanning trees is
\[
\frac{136531}{11858}>\frac{137}{12}=5H_5.
\]
The other five starts have minima below \(5H_5\). This verifies the stated obstruction. The full census asserting one exceptional pair through six vertices and two at seven was inspected in the supplied program and output, but was not independently rerun.

**4. Fresh verification record**

All programs and scratch files were written only in the designated working folder. Computation was sequential; no Lean process was run.

**EXACT COMPUTATION — general graphs.**

`verify.py` enumerates connected graphs up to isomorphism using its own graph enumeration and derives rational transition rates directly from
\[
a_y(S)=\sum_{\substack{x\in S\\x\sim y}}\frac1{d(x)}.
\]
It computes expected completion and hitting times by finite-state recursion.

| Check | Range/count | Violations |
|---|---|---:|
| Connected graph classes | \(n=2,\ldots,6\): \(1,2,6,21,112\) classes | — |
| Lemma B | 4,675 graph–\(h\)–start triples, including start \(h\) | 0 |
| Sharper \(v\in R\) bound | 2,111 triples | 0 |
| First arrival from \(Z\) to \(M\) | 1,642 triples | 0 |
| \(\mathbb E\tau_v\le\mathbb Et_h+\mathbb E\tau_h\) | 4,675 triples | 0 |
| Shortest-path degree sum | 3,866 ordered distinct endpoint pairs | 0 |
| Alternative-path degree sum | 1,952 applicable pairs | 0 |
| \(|R''|\le m\) | 809 graph–\(h\) pairs | 0 |
| Hitting-time exponential-moment bound at \(\theta=1/(2\Delta)\) | 3,866 pairs | 0 |

The same computation checks star equality and strict nonstar inequality for all 809 graph–start pairs. This small-size check does not validate the asymptotic threshold; that conclusion rests on the proof above.

**NUMERICAL — tail estimates.**

`auxiliary.py` uses a separately implemented continuous-time uniformization calculation for all connected graph classes with \(3\le n\le6\), at
\[
s=D/2,D,\ldots,6D.
\]
For chosen shortest paths whose internal source degrees are below \(D\), it checked:

- 3,696 instances of the \(R'\) tail bound;
- 768 instances of the \(Z\) tail bound.

There were no violations at tolerance \(10^{-9}\) relative plus \(10^{-12}\) absolute. Uniformization truncates each Poisson series with omitted mass below \(10^{-16}\). Increasing the claimed decay exponent by one produced violations in both families for \(n\le5\).

An initial matrix-exponential calculation emitted numerical-library warnings. The reported verification uses the replacement uniformization implementation, which completed without those warnings.

**EXACT COMPUTATION — K2 and K3.**

The independent DP keeps labelled core vertices, with state coordinate \(-1\) for an unoccupied core and a nonnegative remaining-leaf count otherwise. Its rate is
\[
A=\sum_{\text{occupied cores }i}\frac{b+r_i}{M+c_i}.
\]
It maximizes over every admissible next core or leaf birth.

It reproduced:

- all **380** shapes in K62, with no violation of (2.3);
- the sharper case-(i) bound for all 380 shapes;
- **350** violations when both correction terms are deleted;
- maximum used fraction of the correction terms
  \[
  \frac{559}{1245}\approx0.448996;
  \]
- all **143** exceptional shapes needed for K3, with no violation of (I).

**EXACT COMPUTATION — supplementary observations in L103–107.**

The false strengthened version of (b) has exactly **2** violations at \(n=5\) and **9** at \(n=6\), independently reproducing those counts.

For example, take order \(0,1,2,3,4\) and edges
\[
01,02,03,13,23,34.
\]
The admissibly deletable vertices are \(1,2,4\), and
\[
C(G)=\frac{185}{28},\qquad
\sum_{y\text{ valid}}C(G-y)=\frac{353}{28}
=\frac{1412}{112},
\]
whereas the proposed strengthened right side is
\[
\frac{3\cdot3}{4}\left(C(G)-1\right)=\frac{1413}{112}.
\]
Thus the strengthened inequality fails by \(1/112\), as the note asserts. This does not refute the original condition (b).

The exclusion observation was independently checked through six vertices: among **93,107** tuples, all **788** positive losses had the additionally excluded vertex occupied and adjacent to an unoccupied vertex.

The reported seven-vertex counts in L105–106 were not independently rerun. These observations do not enter Theorem L.

Reproduction commands, from the assigned working folder:

```text
python3 verify.py
python3 auxiliary.py
python3 -c 'from auxiliary import exclusions; exclusions()'
python3 tree_example.py
```

**5. Scope and limitations**

**PROVED:** Theorem L, Theorem K2, and Proposition 6.3 have valid arguments. Corollary K3 is valid using the independently reproduced finite exact computations.

**UNRESOLVED:** The unrestricted all-size star-extremality conjecture and general conjectures (I) and (II) remain open here. Theorem L supplies no practically accessible common threshold. K2 and K3 establish (I) for their specified families.

No new novelty claim is made. The external check in this review concerned the original time-model definition; the broader searches recorded in ANS-407 and ANS-420 were not repeated. No Lean compilation or axiom audit was performed.

Final clock reading: **2026-12-24 10:25:22 JST**.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* `paper.md`, with the lines P, is version 1 of [AMR-2026-024](../papers/colonization-times/paper.md), which was not published separately; Section 3 of the report confirms its Proposition 6.3 and the changes made to it after ANS-420. `NOTE4.md` and `NOTE6.md` are working notes that are not included. Theorem K2 and Corollary K3 (Section 2 of the report) are Theorem 6.4 and Corollary 6.5 of the paper. Theorem L (Section 1 of the report) is not stated in the paper; Theorem 7.1 there has an explicit bound for n and is the subject of ANS-443 and ANS-446. The programs written for the review are not included. Names of internal folders and files and links to files on the reviewer's machine were removed or replaced; nothing else was changed. SHA-256 of the original report: `9e0763d9af54556f521e686a825317e5b3d53af72f3763bba50aaba846c1c7b3`.
