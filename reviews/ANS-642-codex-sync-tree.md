# Review of synchronous push&pull on trees and general graphs

**Verdict: all three theorems are PROVED.** The exact rational solver correctly implements the synchronous protocol. Independent computations agree with it throughout the ranges specified below. No mathematical gap or counterexample was found.

References to `NOTE.md` below mean the submitted note. Graphs are finite, connected, undirected and simple, with \(n\ge3\), as in the background paper.

| Claim | Verdict |
|---|---|
| Trees: \(\mathbb E T_s\le \frac43n-2\), with equality exactly for a path started at an end | **PROVED** |
| General graphs: \(\mathbb E T_s\le(\frac85+\kappa)(n-1)-\frac35d(s)\), where \(\kappa=(1-\sqrt{3/5})^2\) | **PROVED** |
| Pull only: \(\mathbb E T_s\le2(n-1)-d(s)\), with equality at an end of a path | **PROVED** |
| Exact computation: the program computes the synchronous mean as defined | **PROVED** as an algorithmic correctness claim; the finite enumeration has the verification limits stated in Section 4 |

## 1. Tree theorem

### 1.1 Decomposition and local model — CORRECT

**References:** `NOTE.md`, lines 22–26.

Root the tree at \(s\), and write \(\tau(v)\) for the round in which \(v\) becomes informed. Every child becomes informed strictly after its parent: removing their connecting edge separates the child’s entire subtree from the source, and synchronous transmission uses the information available before the round.

Consequently, for every root-to-vertex path, each increment
\[
\tau(v)-\tau(\operatorname{parent}(v))
\]
is bounded by the corresponding \(M_u\). All \(M_u\) are nonnegative, so
\[
T_s\le\sum_{u\text{ internal}}M_u.
\]
Independence between the different \(M_u\) is unnecessary.

At the stopping time when \(u\) becomes informed, all its children are uninformed, and future calls are independent of the preceding calls. Before a child is informed, its descendants cannot inform it. Thus the stated local model depends only on \(D=d(u)\) and the children’s degrees.

Leaf children indeed become informed in the first subsequent round.

### 1.2 Lemma 1, one remaining child — CORRECT

**References:** lines 28–33.

For a child of degree \(x\),
\[
p_x=1-\left(1-\frac1D\right)\left(1-\frac1x\right),
\qquad
g((x))=\frac{Dx}{D+x-1}.
\]
The comparison with \((D+x)/3\) reduces to
\[
x^2-(D+1)x+D^2-D\ge0.
\]

For \(D=2\), this is \((x-1)(x-2)\ge0\), with equality, among \(x\ge2\), only at \(x=2\). For \(D\ge3\), the discriminant is negative. The inequality and its equality statement follow.

### 1.3 Lemma 1, two remaining children — CORRECT

**References:** lines 35–59, especially lines 45–57.

Let the two degrees be \(a,b\), and put \(\sigma=a+b-2\). The probability that both children become informed in one round is
\[
\frac{1}{ab}\left(1+\frac{\sigma}{D}\right).
\]
This counts both children pulling, together with one pulling while the parent pushes to the other; it correctly respects synchronous updating.

Therefore
\[
\delta=\frac{2+F}{3},
\qquad
F=\frac{\sigma}{D}+\frac{D+\sigma}{ab}.
\]

The first-step relation (1.3) is valid. Indeed, if all proper residual states satisfy \(g\le\Phi+\varepsilon\), then, with \(p=1-P_0\),
\[
p\bigl(g(R)-\Phi(R)\bigr)
\le 1-\delta(R)+p\varepsilon.
\]
The empty residual state contributes zero and causes no difficulty.

If \(F\ge1\), the singleton bounds give \(g\le\Phi\).

If \(F<1\), using \(ab\le(\sigma+2)^2/4\) gives
\[
F\ge
\frac{\sigma}{D}+\frac{4D}{(\sigma+2)^2}
+\frac{4\sigma}{(\sigma+2)^2}
\ge 2y+y^2,
\qquad y=\frac{2\sqrt{\sigma}}{\sigma+2}.
\]

The cutoff \(\sigma\ge20\), and hence \(D\ge21\), is correct. An exact replacement for the decimal argument on line 53 is available: \(y\) decreases for \(\sigma\ge2\), and if \(2\le\sigma\le19\), then
\[
2y+y^2\ge\frac{84\sqrt{19}+76}{441}>1,
\]
because
\[
84^2\cdot19=134064>133225=365^2.
\]
This contradicts \(F<1\). Also \(F>\sigma/D\), so \(D>\sigma\).

For the error estimate, put \(r=\sigma/D\in(0,1)\). Since
\[
p\ge\frac{\sigma+1}{ab},
\]
the note correctly obtains
\[
\frac{1-\delta}{p}
\le
\frac{ab(1-r)-D-\sigma}{3(\sigma+1)}
\le
\frac{\sigma(1-r)}{12}
=
\frac{D\,r(1-r)}{12}
\le\frac D{48}.
\]
Thus both the low-degree conclusion and the high-degree correction are justified.

### 1.4 Lemma 1, three or more children — CORRECT

**References:** lines 37–43.

For \(r=|R|\ge3\),
\[
\delta(R)\ge \frac r3+\sum_{x\in R}\frac{x-1}{3D}>\frac r3.
\]
Because \(1-\delta<0\) and \(p\le1\),
\[
\frac{1-\delta}{p}\le1-\delta<-\frac{r-3}{3}.
\]
Induction using the uniform error \(D/48\) on proper residual states therefore gives exactly the stronger estimate in Lemma 1(b).

### 1.5 Lemma 2, including degrees at least 21 — CORRECT

**References:** lines 61–67.

For a nonroot internal vertex with \(i=0\), \(M_u=1\), whereas its proposed bound is \(D-2/3\). The deficit is
\[
D-\frac53\ge\frac13.
\]

For \(i\ge1\), the low-degree cases follow from Lemma 1. For \(D\ge21\), the available compensation exceeds its error:

- If \(i=2\),
  \[
  \frac23(D-3)>\frac D{48}.
  \]
- If \(i\ge3\),
  \[
  \frac23(D-1-i)+\frac{i-3}{3}
  =\frac{2D-5-i}{3}
  \ge\frac{D-4}{3}>\frac D{48},
  \]
  using \(i\le D-1\).

For the root with \(D\ge2\), its bound exceeds \(\Phi\) by at least \((D-1)/3\), which is positive and exceeds \(D/48\) whenever the high-degree correction is needed. For \(D=1\), the root informs its only child in one round, giving the stated equality case.

There is no uncovered high-degree case.

### 1.6 Summation and equality — CORRECT

**Reference:** line 69.

The sum of the Lemma 2 bounds is
\[
\frac23\sum_v d(v)-\frac13
=\frac43n-\frac53.
\]
Unless the root’s children are all leaves, there is a nonroot internal vertex with no nonleaf child. Its deficit is at least \(1/3\), giving
\[
\mathbb E T_s\le\frac43n-2.
\]

For completeness, the equality argument can be stated explicitly. Every terminal internal vertex contributes a deficit at least \(1/3\). Equality therefore requires exactly one such vertex, of degree two, and equality in every remaining local bound. The root must have degree one, and every other internal vertex must have degree two. Hence the tree is a path and the root is an end.

Conversely, along a path started at an end, the first and last edges each require one round, and each of the \(n-3\) intermediate edges has mean crossing time \(4/3\). Their sum is \(\frac43n-2\).

## 2. General-graph theorem

### 2.1 Potential identity — CORRECT, with a clarification

**References:** lines 73–77.

The one-round decrease of
\[
\Phi_c(S)=|B|+(1+c)|R|
\]
is exactly
\[
|H|+c|N(H)\cap R|.
\]
In particular, a vertex of \(R\) adjacent to several newly informed vertices is counted only once.

Equation (2.1) is correct when its sum runs over the **distinct nonterminal informed sets visited by the embedded chain**, with self-loops suppressed. At such a state \(S\), the expected holding time is \(1/p(S)\), while the expected potential decrease conditional on departure is \(D_c(S)/p(S)\). Summation and telescoping give (2.1).

I recommend adding “distinct, with self-loops suppressed” to line 77. This is a clarification of the intended identity, not a gap in the argument.

### 2.2 Lemma 3, including \(k=2\) — CORRECT

**References:** lines 79–89.

For pull only, the events that different boundary vertices become informed are independent. Their probabilities satisfy
\[
\frac{i(v)}{d(v)}\ge\frac1{k+N(v)}.
\]
The potential decrease is increasing in the informed set, so replacing these probabilities by the stated lower bounds is legitimate. Adding push also only increases that set under the common-call coupling.

The union estimate on line 83 is valid. If \(t\) is the sum of the relevant probabilities, then \(0\le t\le1\), and AM–GM followed by concavity gives
\[
1-\prod(1-p_v)
\ge 1-\left(1-\frac tk\right)^k
\ge q_k t.
\]
This proves the stated conclusion for \(k\ge3\). For \(k=1,c=1\), the lowered pull model has expected decrease
\[
\frac{1+N}{1+N}=1.
\]

For the critical case \(k=2,c=3/5\), let \(p_1\le p_2\). The common-neighbor subtraction is exact:
\[
D_c=p_1+p_2+c\bigl(N_1p_1+N_2p_2-mp_1p_2\bigr).
\]
Using \(N_jp_j=1-2p_j\) and \(m\le N_2\) gives
\[
D_c\ge f(p_1,p_2)
=\frac65-\frac45p_1-\frac15p_2+\frac65p_1p_2.
\]

For fixed \(p_2\), this is affine in \(p_1\), so its minimum on \(0\le p_1\le p_2\) occurs at an endpoint. At \(p_1=0\), it is at least \(11/10\). At \(p_1=p_2=p\),
\[
f(p,p)-1=\frac{(3p-1)(2p-1)}5.
\]
The permitted values are \(p=1/(2+N)\): either \(1/2\), \(1/3\), or at most \(1/4\). The expression is nonnegative in every case.

**The integrality restriction is essential.** For arbitrary real probabilities, \(p=5/12\) would give \(f(p,p)=119/120<1\). The note uses the restriction correctly.

### 2.3 Singleton-boundary loss estimate — CORRECT

**References:** lines 93–97.

For \(B=\{v\}\), a departure informs exactly \(v\), so
\[
L(S)=\frac1p-1-\frac35N.
\]
If \(i(v)\ge2\), the pull contribution alone makes this nonpositive.

If \(i(v)=1\), let \(u\) be the informed neighbor and \(e=d(u)-1\). Then
\[
p=1-\frac e{e+1}\frac N{N+1},
\qquad
L=\frac{eN}{e+N+1}-\frac35N.
\]
For \(e>0\), setting \(x=N/e\) yields
\[
L\le e\left(\frac{x}{1+x}-\frac35x\right)
\le \kappa e.
\]
The maximum is \(\kappa=(1-\sqrt{3/5})^2\). If \(e=0\), the loss is nonpositive directly.

### 2.4 Charging, especially case 3 — CORRECT

**References:** lines 99–105.

The argument works for synchronous trajectories even when some departures inform several vertices. From a singleton-boundary state, however, the next departure necessarily informs its unique boundary vertex. Thus \(v_{j-1}\in S_j\), as required.

For a positive loss at \(S_j\), its vertex \(u\) belongs to \(D_j\). Otherwise, \(u\in S_{j-1}\) would force \(v_j=v_{j-1}\), contradicting \(v_{j-1}\in S_j\).

The degree estimates in cases 1 and 2 follow from counting the possible neighbors in the indicated blocks.

In case 3, \(u=v_{j-1}\). For \(j\ge3\), it has no neighbor in \(S_{j-2}\): otherwise uniqueness of the boundary vertex of \(S_{j-2}\) would force \(u=v_{j-2}\), but \(v_{j-2}\in S_{j-1}\), whereas \(u=v_{j-1}\notin S_{j-1}\). For \(j=2\), \(S_0=\varnothing\).

Therefore all neighbors of \(u\) lie in
\[
D_{j-1}\cup(D_j\setminus\{u\})\cup\{v_j\},
\]
and
\[
d(u)\le m_{j-1}+m_j.
\]
This justifies charging both blocks.

A block \(D_h\) can be charged only by \(S_h\) and, in case 3, by \(S_{h+1}\). The latter requires \(i(v_h)\ge2\), which makes \(L(S_h)\le0\). Consequently, those two positive charges cannot coexist.

Hence
\[
\sum_j L(S_j)^+\le\kappa\sum_jm_j\le\kappa(n-1),
\]
proving Theorem 2.

**Exact check that case 3 is necessary.** Take \(K_6\), a vertex \(w\) adjacent to all six clique vertices, and edges \(wv,vz\). When precisely the clique is informed, the singleton boundary is \(w\), with six informed neighbors. After \(w\) becomes informed, the singleton boundary is \(v\), and
\[
L=\frac68-\frac35=\frac3{20}>0.
\]
Here \((m_1,m_2)=(6,1)\). Charging only \(D_2\) would fail, since \(3/20>\kappa\); charging both blocks is valid.

The exact general coefficient is
\[
\frac85+\kappa=\frac{16}5-2\sqrt{\frac35}
=1.65080666\ldots.
\]
The decimal \(1.6508\) should remain explicitly approximate.

## 3. Pull-only theorem — PROVED

**Reference:** line 91.

Use (2.1) with \(c=1\). Lemma 3 makes every loss nonpositive, so
\[
\mathbb E T_s\le\Phi_1(\{s\})=2(n-1)-d(s).
\]

From an end of a path, each of the first \(n-2\) transmissions has mean waiting time two, and the last transmission takes one round. Thus
\[
\mathbb E T_s=2(n-2)+1=2n-3,
\]
attaining the bound.

The equality statement here does not assert uniqueness. It should not be strengthened without further argument: for example, \(K_3\) also attains its degree-dependent bound, with pull-only mean two.

## 4. Exact computations

### 4.1 The exact solver implements the synchronous model — CORRECT

**References:** `exact.py`, lines 15–33.

Fix the informed set \(S\), boundary \(B\), and \(X\subseteq B\). Put \(O=V\setminus(S\cup X)\). The event that no vertex of \(O\) becomes informed requires:

- every informed vertex to call outside \(O\);
- every vertex of \(O\) to call outside \(S\).

Other callers are unrestricted. These conditions refer exclusively to the information available **before** the round. In particular, they do not allow transmission through a newly informed vertex during that round.

With \(D=\prod_vd(v)\), line 23 counts the call vectors satisfying this event. The subset Möbius transform on lines 25–27 consequently produces
\[
f[X]=D\,\mathbb P(H=X).
\]
The nonnegativity and total-mass assertions are appropriate checks.

The remaining recurrence is exactly
\[
E(S)=
\frac{D+\sum_{\varnothing\ne X\subseteq B}f[X]E(S\cup X)}
     {D-f[\varnothing]}.
\]
Descending numerical mask order visits every proper superset before \(S\), so the dynamic program is valid.

All transition weights and mean calculations use integers and exact rational arithmetic. Floating-point conversion is confined to a displayed decimal.

### 4.2 Independent exact spot checks

I wrote `audit_sync.py` in the review workspace. It enumerates **complete vectors of calls**, forms the resulting round update directly from the initial informed set, and solves the resulting rational first-step equations. It does not use the author’s avoidance-probability or Möbius-transform method.

The comparison covered:

- all **141 supplied connected graphs with \(3\le n\le6\)**;
- eight independently constructed eight-vertex examples: a path, cycle, star, double star, balanced tree, \(K_4\) with a pendant path, two copies of \(K_4\) joined by a bridge, and a triangle with a pendant path.

The original solver and the independent solver agreed at **every nonempty state**, including **9,702 nonterminal states and 871 singleton starts**. There were no discrepancies.

Selected exact maxima were:

| Eight-vertex graph | Maximum synchronous push&pull mean |
|---|---:|
| Path | \(26/3\) |
| Cycle | \(30489/6250\) |
| Star | \(2\) |
| Double star with three leaves at each center | \(30/7\) |
| Triangle with a five-edge pendant path | \(179/22\) |

The last example independently reproduces the supplied \(n=8\) nonpath maximum as an attained value. An explicit \(P_3\) check also confirmed that its far endpoint cannot become informed in the first round.

Independent pull-only calculations covered all supplied graphs through five vertices and the same eight examples: **37 graphs and 2,758 nonterminal states**, with no bound violations.

### 4.3 Independent checks of the tree estimates

The second independent program, `audit_local.py`, uses the tail-sum formula
\[
g(D,R)=
\sum_{\varnothing\ne A\subseteq R}
\frac{(-1)^{|A|+1}}
 {1-\frac{D-|A|}{D}\prod_{x\in A}(1-1/x)},
\]
where subsets refer to indexed children. This follows by inclusion–exclusion on the events that children remain uninformed after a given number of rounds.

It checked:

- **29,665 two-child cases**, with
  \[
  D\in\{2,3,7,20,21,22,32,48,64,100,200\},
  \qquad 2\le a\le b\le D+1.
  \]
  These included 9,141 cases with \(F<1\). There were no violations.
- **200 additional high-degree test cases**, with
  \[
  D\in\{21,22,24,32,48,64,100,200\},
  \quad |R|\in\{1,2,3,D-1,D\},
  \]
  using equal and mixed child degrees. Lemma 1’s strengthened bound and both applicable Lemma 2 bounds held throughout.

These computations check actual local means, including high-degree cases, rather than only the error-estimate expression tested by `region.py`.

### 4.4 Reproduced outputs and limits

The ordinary `run_all.sh` suite completed and reproduced every stored output, including its controls. This freshly reproduced the exact graph enumeration through seven vertices, the local tests, region tests, tree summation, charging tests and drift tests.

The exact graph table is:

| \(n\) | Supplied graph count | Path maximum | Largest nonpath value | Full exact rerun completed here |
|---:|---:|---:|---:|:---:|
| 3 | 2 | \(2\) | \(3/2\) | Yes |
| 4 | 6 | \(10/3\) | \(29/11\) | Yes |
| 5 | 21 | \(14/3\) | \(91/22\) | Yes |
| 6 | 112 | \(6\) | \(361/66\) | Yes |
| 7 | 853 | \(22/3\) | \(449/66\) | Yes |
| 8 | 11,117 | \(26/3\) | \(179/22\) | No; supplied output and independent spot checks |

I checked that the catalogue contains 12,111 distinct graph6 encodings, that every encoded graph is connected, and that the order counts are those displayed above. I did **not** independently regenerate or certify the catalogue up to isomorphism.

The environment rejected the requested priority change with `nice: setpriority: Operation not permitted`. The ordinary suite completed; I stopped the separate full \(n=8\) rerun after observing the rejection and did not attempt a workaround. Thus the exhaustive \(n=8\) output was **not independently reproduced in full** during this review.

## 5. Final assessment

No correction to any theorem statement or substantive proof step is required. Two small presentation changes would improve the note:

1. Specify that the sum in (2.1) is over distinct visited states, with self-loops suppressed.
2. Replace the decimal cutoff argument in Lemma 1 by the exact calculation given above.

The independent programs and logs are retained in the designated review workspace as `audit_sync.py`, `audit_local.py`, `audit_sync.log`, `audit_local.log`, `rerun_all.log` and `rerun_exact_8.log`.

This review establishes correctness of the three proofs and of the exact synchronous solver. It makes no novelty claim and includes no independent literature search.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about a working note in Japanese with the theorems of [AMR-2026-069](../papers/push-pull-synchronous-average/paper.md). `NOTE.md`, its line numbers and the number (1.3) refer to that note, which is not published; Theorems 1 to 3 and Lemmas 1 to 3 have the same numbers in the paper, where (1.3) is (2.3) and (2.1) is (3.1), and the parts (a) and (b) of Lemma 1 are (b) and (c). After the report both suggestions were adopted, and the last paragraph of Section 4 and the program `pull_equality.py` were added. The programs written for the review are not included. The request number was removed and an internal name of a version was replaced; nothing else was changed. SHA-256 of the original report: `8a46cf200fd13c1d6d8c43a45a60509f270332be4ea9982b75ccfca8905be8a9`.
