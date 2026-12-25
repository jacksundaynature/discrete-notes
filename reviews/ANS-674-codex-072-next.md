# Review of a working note for AMR-2026-072, version 2: thresholds and connected realizations

**Verdict:** Theorems A, B and C are **PROVED**, subject to making the convention for \(n_0(d)\) explicit. I found no substantive counterexample.

There are two useful additions:

- The case \(d=7,n=26\) admits a short hand proof, given below. Theorem A therefore need not depend on computation.
- The constructions of Theorem A can also be made connected, including the cubic cases. This resolves the first connectedness question left open in `NOTE.md`, line 118.

The literature search remains **GAP** as a determination of priority: several relevant full texts were unavailable. The specified 2022 paper concerns a different domination parameter, and an extremal double-domination formula alone would not imply Theorem A.

Line references below are to the frozen `NOTE.md`, unless another file is named.

**Independence limitation:** I read the frozen note before completing my own derivations, so the requested derive-before-reading discipline was not fully maintained. This is an informed referee review. The independent nonexistence program imports none of the submitted programs.

## 1. Preliminary correction: the definition of \(n_0(d)\)

**GAP — wording, readily repaired.** Line 4 defines \(n_0(d)\) as the “least number” from which the formula holds at every admissible order, but does not require \(n_0(d)\) itself to be admissible.

For odd \(d\), this matters: if the last failing even order is \(L\), the least unrestricted integer threshold is \(L+1\), whereas the least even threshold is \(L+2\). Thus the odd-\(d\) value in Theorem A requires the latter convention.

**Repair:** add:

> If \(d\) is odd, \(n_0(d)\) is required to be even.

This is exactly the convention already stated in AMR-2026-058, line 66. All threshold statements below use it. Without it, the odd-\(d\) values in Theorem A decrease by one.

## 2. Item 1: constructions for Theorem A

### 2.1 The \(Q,H,(*)\) reformulation

**PROVED — lines 34–38.**

Write \(B_u=N_H(u)\) for a detector \(u\), and give each edge of \(Q\setminus H\) one outside vertex with that edge as its two-element trace.

Distinct outside traces have symmetric difference at least two. For a two-element trace \(A\), failure of the detector–outside condition means
\[
A\triangle B_u\subseteq\{u\}.
\]
Since \(u\notin B_u\), precisely two possibilities exist:

1. \(A=B_u\). Then \(\deg_H(u)=2\), and condition \((*)\) excludes \(A\).
2. \(A=B_u\cup\{u\}\). Then \(\deg_H(u)=1\), and \(A\) is an edge of \(H\), so cannot be an edge of \(Q\setminus H\).

Minimum degree at least one in \(H\) supplies the detector domination requirement. There is no detector–detector separation condition for RED:LD.

Thus the reformulation is both sufficient and necessary for this two-element-trace construction.

### 2.2 Every row of the table in Section 2.1

**PROVED — lines 41–60.** The following explicit choices remove any ambiguity about the consecutive blocks.

Let \(h=\lfloor d/2\rfloor\). For a star with \(m\) leaves, use
\[
I_m=\{-\lfloor m/2\rfloor,\ldots,\lceil m/2\rceil\},
\]
with centre \(0\) and leaves \(I_m\setminus\{0\}\).

| Table row | Verification |
|---|---|
| \(\delta=0\) | Match consecutive vertices. Then \(2|E(H)|-s=0\), and no vertex has degree two. |
| \(\delta=1\) | Use the path \(-1,0,h\). Its endpoints are nonadjacent in \(Q\) when \(s\ge d+3\). The remaining matching is verified below. |
| \(2\le\delta\le2h-1\) | Put \(m=\delta+1\) and use the star on \(I_m\). Every leaf lies within distance \(h\) of \(0\), and its excess is \(m-1=\delta\). The centre has degree at least three. |
| \(2h\le\delta\le d\), \(\delta\ge4\) | In the admissible cases this row has \(\delta=2h\). Use the star on \(\{-h+1,\ldots,h\}\), adding \(12\). Its excess is \((2h-1)-1+2=2h\). |
| \(\delta=d+1\), \(d\) odd | On \(\{-h+1,\ldots,h\}\), use the star with \(d-2\) leaves and add \(12\) and \((-1)(-2)\). The excess is \(d-3+4=d+1\). |
| \(\delta=d+2\), \(d\ge6\) even | Use the same interval, now with \(d-1\) leaves, and the same two added edges. The excess is \(d-2+4=d+2\). |
| \(d=4,s=6,\delta=6\) | Both indicated triangles lie in the circulant with differences \(1,2\). Every vertex has degree two and its two neighbours are joined in \(H\), so \((*)\) holds. |

In the rows with added leaf–leaf edges, each affected leaf \(x\) has neighbours \(0,y\), and \(0y\in E(H)\). Consequently its neighbourhood pair is excluded from \(Q\setminus H\), exactly as required by \((*)\).

The unused vertices form a consecutive block of even size in every star row, so consecutive matching edges belong to \(Q\).

For \(\delta=1\), the unused intervals are
\[
1,\ldots,h-1
\quad\text{and}\quad
h+1,\ldots,s-2.
\]
Their sizes are both even when \(h\) is odd. When \(h\) is even, match \(h-1\) to \(h+1\), an edge of difference two, and match the remaining vertices consecutively. Here \(h\ge2\).

The restriction on the \(\delta=d+1\) row is correct. Such an exceptional order requires
\[
n=\frac{(d+1)s_0}{2},\qquad s_0\ \text{odd}.
\]
Since \(n\) is even, \(d\equiv3\pmod4\). After separating \(d=3\), we have \(d\ge7\), so both \(-2\) and \(2\) are available leaves.

At \(s=d+1,\delta=1\), the endpoints of the proposed path would be adjacent. This is precisely the even-\(d\) exceptional order \(n=d(d+2)/2\); replacing \(s\) by \(d+2\) and using the \(\delta=d+2\) row repairs it.

**Minor clarification:** line 31 should describe the permitted target pairs \((s,\delta)\), rather than suggest that the original order \(n\) must be nonexceptional. The table correctly handles exceptional orders after increasing \(s\).

### 2.3 The cubic cases

**PROVED — line 62.**

For \(\delta=0\), take \(K_4\) when \(s=4\), and the prism
\[
C_{s/2}\square K_2
\]
when \(s\ge6\), with its rung matching as \(H\).

For \(s=4\), the stated star, with or without one leaf–leaf edge, satisfies \((*)\). For \(s\ge8\), its disjoint union with a cubic graph on \(s-4\) vertices having a perfect matching works.

For \(s=6\), label the prism triangles \(012\) and \(345\), with rungs \(03,14,25\). The two choices are explicitly
\[
H=\{01,02,03,45\},
\]
and
\[
H=\{01,02,12,03,45\}.
\]
The first has no degree-two vertex. In the second, the degree-two vertices have their neighbourhood pairs already in \(H\).

For actual admissible cubic targets,
\[
\delta=4s-2n
\]
is divisible by four. Thus \(\delta=2\) and the odd-\(s\) cubic branch never arise for \(s=F(3,n)\). Their inclusion does not invalidate the construction, but this observation simplifies the cubic discussion.

### 2.4 Section 2.2: odd \(d\) and odd \(s\)

**PROVED — lines 65–72.**

Put \(s=2t+1\), \(d=2h+1\). Since \(\gcd(t,s)=1\), the difference-\(t\) edges form a Hamilton cycle. Removing \(0,t,-1\) leaves an even path, whose perfect matching avoids all three vertices.

The resulting \(Q\) has degree \(d-1\) at
\[
A=\{0,t,-1\}
\]
and degree \(d\) elsewhere. Adding the outside vertex with trace \(A\) supplies exactly the missing incidences.

For \(\delta=2\), the path construction has excess one. For \(\delta\ge4\), the star has \(\delta\) leaves and excess \(\delta-1\). The triple contributes the remaining one. The residual matchings exist by the same interval and bridging-edge argument used above.

All interactions with the triple are valid:

- Of its three pairs, \(0(-1)\) belongs to \(H\); \(0t\) and \((-1)t\) do not belong to \(Q\). Hence no ordinary pair trace is contained in \(A\).
- Therefore, for every ordinary pair trace \(B\),
  \[
  |A\triangle B|=5-2|A\cap B|\ge3.
  \]
- A detector conflict would require \(A=B_u\) or \(A=B_u\cup\{u\}\). The first needs degree three in \(H\), which never occurs. The second needs degree two; only the path centre can qualify, and its closed detector neighbourhood is \(\{-1,0,h\}\ne A\), because \(t>h\).

For the path centre, the endpoints \(-1,h\) are not adjacent in the base circulant. They are not joined by the added matching either, because \(-1\) was excluded from it. Thus \((*)\) remains valid.

The outside count is also exact:
\[
|E(Q)\setminus E(H)|+1
=\frac{(d-1)s-\delta}{2}
=n-s.
\]

### 2.5 Completing the outside degrees

**PROVED — lines 41 and 72.**

In Section 2.1 all outside vertices require degree \(d-2\) among themselves. The inequalities \(N\ge d-1\) and \(N(d-2)\) even suffice for a simple regular realization. The stated estimates establish these conditions, including the separate even-\(d\) exceptional order.

In Section 2.2 the required degrees are \(d-3\) once and \(d-2\) otherwise. Their sum is even. For \(d\ge5\), Lemma 3 of [P] applies because
\[
\frac{(d-2)^2}{d-3}
=d-1+\frac1{d-3}\le d,
\qquad N\ge d.
\]
The stated cubic matching argument is valid whenever its parity hypotheses hold; as noted above, this branch is unnecessary for actual cubic targets.

## 3. Item 2: failure immediately below the threshold

### 3.1 The pair bound and the odd-\(s\) inequality

**PROVED — lines 76–79.**

Let \(b\) be the number of traces of size at least three. Then \(b\le Y\), while the remaining \(N-b\) traces are distinct pairs. Every edge incident with a leaf of \(H\) is forbidden as an outside pair trace. Consequently
\[
N-b\le\binom{s}{2}-e_1,
\]
which gives
\[
Y\ge N-\binom{s}{2}+e_1.
\]

For the auxiliary inequality, let \(t\) count nonleaves. Then
\[
X\ge t,\qquad e_1\ge\left\lceil\frac{s-t}{2}\right\rceil.
\]
For \(t\ge3\), these imply the claim. For \(t=0\), a graph of minimum degree one consisting entirely of leaves has even order.

For \(t=1\), the unique nonleaf has \(k\ge2\) leaf neighbours; all remaining leaves form matching edges. Thus
\[
X+e_1=(k-1)+k+\frac{s-1-k}{2}
=\frac{s+3k-3}{2}\ge\frac{s+3}{2}.
\]
For \(t=2\), \(X\ge2\) and \(e_1\ge(s-1)/2\). Hence, in every case,
\[
\boxed{X+e_1\ge\frac{s+3}{2}}.
\]

### 3.2 Even \(d\), \(n=d(d+2)/2\)

**PROVED — line 81.**

Here \(F=d+1\) and \(\delta=1\). Since \(s=d+1\) is odd,
\[
X=2|E(H)|-s
\]
is odd. Nonnegativity of \(X,Y\) forces \(X=1,Y=0\). Therefore
\[
H=P_3\sqcup\frac{d-2}{2}P_2,
\]
and every outside trace is a pair.

There are \(N=(d^2-2)/2\) outside vertices. Excluding the \((d+2)/2\) leaf-incident edges leaves exactly \(N\) candidate pairs. But the pair consisting of the two endpoints of \(P_3\) is additionally forbidden: it equals the trace of its centre. Thus at most \(N-1\) pairs are available.

Size \(d+1\) is impossible, and Section 2 constructs size \(d+2\). The claimed minimum is correct.

### 3.3 Odd \(d\): both residue classes

**PROVED — lines 83–88**, using either the exhaustive computation or the hand proof below.

At the largest even order below \(d(d+1)/2\), the proposed size is \(s=d\). Combining the pair bound with the preceding lemma gives
\[
n\le\frac{d^2}{2}+\frac d3-\frac12.
\]

- If \(d\equiv1\pmod4\), substitute \(n=d(d+1)/2-1\). The result is \(d\le3\), contradicting \(d\ge5\).
- If \(d\equiv3\pmod4\), substitute \(n=d(d+1)/2-2\). The result is \(d\le9\). After \(d=3\) is handled separately, only \(d=7,n=26\) remains.

For \(d=3,n=4\), the graph is \(K_4\), and two outside vertices have equal traces for every two-detector choice. Thus \(F=2\) is unattainable.

Together with the constructions, these exclusions prove the exact admissible threshold.

### 3.4 Audit of `src/below.py`

**PROVED as an exhaustive necessary-condition exclusion for the cases run.**

The relevant steps are:

- **Lines 11–12:** every minimum-degree-one \(H\) has
  \[
  \lceil s/2\rceil\le |E(H)|\le\lfloor(s+D)/2\rfloor.
  \]
  The vertex-union test enforces minimum degree one.
- **Line 15:** removing all relabellings retains one representative of every isomorphism class. Subsequent tests are invariant under relabelling.
- **Lines 16 and 32–36:** the partitions enumerate every possible multiset of excesses \(|A|-2\) of the large traces.
- **Lines 26–29:** every candidate large-trace family is tested against the RED conditions. Ordering equal-sized traces removes only duplicate enumeration.
- **Lines 21–24:** the remaining pair capacity is computed using the actual detector condition
  \[
  (q\triangle B_u)\setminus\{u\}\ne\varnothing.
  \]
  It does **not** incorrectly forbid every edge of \(H\).

The program omits some necessary conditions, including the exact remaining incidence requirements at detectors. This enlarges the search space and is safe for proving impossibility. A surviving configuration would not by itself prove existence.

**Numerical — reproduced:** the submitted program reports 7,258 configurations and zero survivors for \((d,n,s)=(7,26,7)\).

I also wrote `independent_below.py`, using labelled graphs and integer masks, with no isomorphism reduction or submitted imports.

**Numerical — independently computed:**

- \(315\) labelled graphs \(H\) with \(X=1\);
- \(4,410\) labelled graphs \(H\) with \(X=3\);
- \(2,366,910\) admissible large-trace families;
- zero survivors.

The independently computed capacities are:

| \(X\) | Large-trace sizes | Maximum remaining pair capacity | Required pair traces |
|---:|---|---:|---:|
| 1 | \(5\) | 16 | 18 |
| 1 | \(3,4\) | 14 | 17 |
| 1 | \(3,3,3\) | 13 | 16 |
| 3 | \(3\) | 15 | 18 |

The independent control \((d,n,s)=(4,11,5)\) has surviving necessary-condition configurations, while \((4,12,5)\) has none.

### 3.5 A hand proof for \(d=7,n=26,s=7\)

**PROVED — this removes the computational dependency in line 86.**

Here \(N=19\), \(\delta=4\), and \(X\) is odd. Hence \(X=1\) or \(X=3\).

**Case \(X=1\).** We have
\[
H=P_3\sqcup2P_2,\qquad Y=3.
\]
The four leaf-incident edges and the neighbourhood pair of the \(P_3\) centre forbid five pairs, leaving at most sixteen.

If there are at most two large traces, at least seventeen pair traces are required, impossible. Otherwise there are exactly three large traces, all triples, and all sixteen remaining pairs would be needed.

The five already forbidden pairs form a triangle on \(V(P_3)\), together with two disjoint edges. Their only triangle is \(V(P_3)\), which cannot itself be an outside trace: its symmetric difference with the centre’s trace is just the centre.

Thus every allowed triple contains a pair outside those five forbidden pairs. That pair becomes unavailable as an outside pair trace. At most fifteen pair traces remain, again impossible.

**Case \(X=3\).** Then \(|E(H)|=5\), \(Y=1\), so there is exactly one triple and eighteen pair traces are needed.

If \(H\) has at most two nonleaves, at most one edge joins two nonleaves. Hence at least four edges are leaf-incident, leaving at most seventeen pair traces.

Otherwise exactly three vertices have degree two and all other vertices have degree one. Let \(U\) be those three degree-two vertices.

- If \(H[U]\) has at most one edge, again at least four edges are leaf-incident.
- If \(H[U]\) has two edges, then \(H=P_5\sqcup P_2\). Its three leaf-incident edges and three distinct degree-two neighbourhood pairs forbid six pairs.
- If \(H[U]\) has three edges, then \(H=C_3\sqcup2P_2\). The two matching edges and the three triangle edges, which are degree-two neighbourhood pairs, forbid five pairs.

None permits eighteen pair traces. This completes the exclusion.

## 4. Item 3: Theorem B

### 4.1 Lower bounds

**PROVED — lines 92–96.**

For DET:LD with \(\delta=0\), equality throughout [P], Section 2 forces every detector to be a leaf, eliminates pair traces, and makes every outside trace a triple. Thus \(H\) is a perfect matching, with
\[
\frac{(d-1)s}{3}
\]
outside triples. Distinct triples share at most one element, so
\[
3\frac{(d-1)s}{3}\le\binom{s}{2},
\qquad s\ge2d-1.
\]

For ERR:LD with \(\delta=0\), \(H\) is two-regular and all outside traces are triples. Triangles and four-cycles in \(H\) violate the detector conditions. Therefore \(H\) has exactly \(s\) distinct distance-two pairs. Such a pair cannot lie in an outside triple, since it is \(B_u\) for some detector \(u\). Consequently
\[
3\frac{(d-2)s}{3}\le\binom{s}{2}-s,
\qquad s\ge2d-1.
\]

An explicit choice for the failing order is obtained by setting
\[
s_*=6\left\lfloor\frac{d-1}{3}\right\rfloor.
\]
For \(d\ge4\),
\[
6\le s_*,
\qquad 2d-6\le s_*\le2d-2.
\]
The corresponding orders are even and have \(F=s_*\). Hence the slightly stronger explicit bounds
\[
n_{0,\mathrm{DET}}(d)>
2(d+2)\left\lfloor\frac{d-1}{3}\right\rfloor,
\]
\[
n_{0,\mathrm{ERR}}(d)>
2(d+1)\left\lfloor\frac{d-1}{3}\right\rfloor
\]
hold. In particular, both displayed lower bounds in line 12 are correct.

### 4.2 Reduction to a limiting density

**PROVED — lines 98 and 106.**

If there were no uniform constant \(C\) guaranteeing a realization whenever \(s\ge2d+C\), choose failing targets with \(s-2d\to\infty\).

By [P], every failing target has \(n<6(d+2)^2\). Therefore \(s=O(d)\); bounded \(d\) is impossible along this sequence. Passing to a subsequence gives
\[
d\to\infty,\qquad \frac{2d}{s}\to P\in(0,1].
\]
The exclusion of \(P=0\) is essential and follows from \(s=O(d)\).

### 4.3 Four-element traces and their incidence requirements

**PROVED — lines 99–101.**

For the chosen \(H\), each detector belongs to at most four forbidden pairs. This includes the special pair: an endpoint of \(P_5\) has only two vertices within distance two, and adding its special-pair partner still gives at most four.

The number \(X\) of four-element traces satisfies \(X\le d+3\). At any stage, at most
\[
\frac{4X}{8}\le\frac{d+3}{2}
\]
detectors are saturated at eight incidences.

While choosing a four-set, each previously selected vertex excludes at most four forbidden neighbours, at most twenty-four partners from earlier four-sets, and itself. Thus only a bounded number of choices is excluded at each step. Since the available pool tends to infinity linearly with \(d\), the greedy choice succeeds.

The resulting graph \(\Phi\) has maximum degree at most \(28\). The stated estimates
\[
d-11\le g'(u)\le d-1
\]
are valid, although loose. Also,
\[
\sum_u g'(u)=3(N-X),
\]
where \(N\) excludes the special-pair vertex when present. In particular, this sum is divisible by three.

### 4.4 Lemmas 12 and 13 of AMR-2026-058

**PROVED — line 102.** Their hypotheses are satisfied.

For \(P<1\), apply Lemma 12 with
\[
t(u)=2g'(u).
\]
These are integers with even sum, differ by at most twenty, satisfy
\[
t(u)=(P+o(1))s,
\]
and must avoid a graph of maximum degree at most twenty-eight. A common fixed constant, for example \(C=50\), covers all bounded-degree and bounded-spread requirements.

For \(P=1\), define
\[
m(u)=s-1-2g'(u)-\deg_\Phi(u).
\]
The explicit bounds
\[
s-2d-27\le m(u)\le s-2d+21
\]
show that \(m(u)\ge1\) eventually. Since \(2d/s\to1\), we also have \(m(u)=o(s)\). Their spread is at most forty-eight, and
\[
\sum_u m(u)
=s(s-1)-2\sum_u g'(u)-2|E(\Phi)|
\]
is even.

Lemma 13 therefore supplies \(M'\) edge-disjoint from \(\Phi\). Taking
\[
\Gamma=K_s-(\Phi\cup M')
\]
gives exactly the degrees \(2g'(u)\). Every vertex misses only \(o(s)\) neighbours, so every fixed-size set has \((1-o(1))s\) common neighbours.

### 4.5 Triangle decomposition

**PROVED — line 103.**

The primary source’s Theorem 1.1 permits a fixed density \(P\in(0,1]\), including \(P=1\), and requires typicality and the relevant divisibility conditions. For triangles these are even vertex degrees and an edge count divisible by three. [Glock–Kühn–Lo–Osthus, Theorem 1.1](https://arxiv.org/pdf/1611.06827)

Here
\[
\deg_\Gamma(u)=2g'(u),
\qquad
|E(\Gamma)|=\sum_u g'(u)\equiv0\pmod3.
\]
For its fixed typicality parameter \(k\), Lemma 12 or the complement construction gives, uniformly over \(|A|\le k\),
\[
\left|\bigcap_{u\in A}N_\Gamma(u)\right|
=(1+o(1))P^{|A|}s.
\]
Eventually this satisfies the theorem’s fixed positive error tolerance. The multiplicity is \(\lambda=1\), so its multiplicity restriction also holds eventually.

A triangle decomposition gives exactly \(g'(u)\) triples through each detector. Edge-disjointness prevents two triples from sharing two vertices. Avoidance of \(\Phi\) prevents forbidden pairs and overlap of two vertices with a four-set. Thus all four properties of [P], Section 3.2 hold.

The residual outside graph exists as in [P], Section 4, because \(N=\Theta(d^2)\), hence \(N\ge d+9\) eventually.

The contradiction proves a uniform constant \(C\). Since \(q/3=d/3+O(1)\), this yields
\[
n_0(d)\le\frac23d^2+O(d).
\]
Combined with the lower bounds, Theorem B follows.

## 5. Item 4: Theorem C

### 5.1 A nonbridge cross edge in every component

**PROVED — line 22.**

For RED:LD and DET:LD, delete all cross edges and contract the resulting connected pieces. In each original connected component this gives a connected bipartite multigraph.

Every contracted outside piece has at least two incident cross edges, since each outside vertex has at least two detector neighbours. Every contracted \(H\)-component has at least
\[
2(d-1)\ge4
\]
incident cross edges, contributed by its two endpoints.

If every cross edge were a bridge, the contracted graph would be a tree with an edge, hence would have a leaf. The preceding incidence bounds exclude a leaf. Therefore some cross edge is not a bridge.

For ERR:LD, \(H\) is connected and every outside vertex has a detector neighbour, so the original construction is already connected.

### 5.2 The exchange and the special pair

**PROVED — line 24.**

Choose \(K_1\) without the special vertex \(w\), when it exists, and a nonbridge cross edge \(uv\) in \(K_1\). In another component choose \(u'v'\), with \(v'\ne w\).

If that component does not contain \(w\), any cross edge qualifies. If it does, a special-pair endpoint \(a\) has \(d-2\ge2\) cross edges other than \(aw\), so a qualifying edge exists.

The new edges \(uv'\) and \(u'v\) were absent, because they join different components. The switch is simple and degree-preserving.

Deleting \(uv\) leaves \(K_1\) connected. Every component of \(K_2-u'v'\) contains \(u'\) or \(v'\), and the two new edges attach both to \(K_1\). Exactly two components merge into one.

### 5.3 Preservation of the trace properties

**PROVED — line 26.**

The changed traces are
\[
A_{\mathrm{new}}=(A\setminus\{u\})\cup\{u'\},
\qquad
A'_{\mathrm{new}}=(A'\setminus\{u'\})\cup\{u\}.
\]
Trace sizes and detector incidence counts are unchanged.

Every newly created pair crosses between the two former components. Hence it:

- occurred in no old trace;
- has infinite distance in the unchanged graph \(H\);
- is not the special pair, whose endpoints lie in one component.

The two changed traces cannot create the same new pair: one uses \(u'\) and a vertex of \(A\setminus\{u\}\); the other uses \(u\) and a vertex of \(A'\setminus\{u'\}\).

The special trace is unchanged because neither exchanged outside vertex is \(w\). Thus properties 1–4 survive, and [P], Section 3.3 still applies. The argument can be repeated until the graph is connected.

### 5.4 Additional result: Theorem A also holds for connected graphs

**PROVED — resolves the open point in line 118.**

For \(d\ge4\), every \(Q\) in Section 2 contains the difference-one cycle and is connected. Each edge of \(Q\) is represented in the constructed graph either by an edge of \(H\) or by a two-edge path through its outside vertex. Thus all detectors lie in one component. Every outside vertex has detector neighbours, so the whole graph is connected.

For \(d=3\), choose connected prisms whenever a cubic graph with a perfect matching is needed. The only disconnected auxiliary \(Q\) that arises is the \(\delta=4,s\ge8\) construction consisting of \(K_4\) and a connected cubic graph on \(s-4\) vertices.

Those two pieces have respectively two and \(s-4\) outside pair-trace vertices, both positive even numbers. Choose the required outside perfect matching with two edges crossing between the pieces; match the remaining vertices internally. The resulting graph is connected, and every trace is unchanged.

Therefore the exact RED thresholds, and the exceptional minimum \(d+2\), remain valid when the minimum is restricted to connected regular graphs.

## 6. Item 5: literature

### 6.1 The specified 2022 paper

**PROVED distinction; GAP concerning any uninspected ancillary results.**

Carlos Hoppen and Giovane Mansan, *Minimum 2-dominating sets in regular graphs*, studies sets \(D\) for which every vertex **outside** \(D\) has two neighbours in \(D\). Its abstract reports asymptotic upper bounds for random regular graphs and corresponding bounds for regular graphs of sufficiently large girth. [Publisher abstract and section excerpts](https://www.sciencedirect.com/science/article/pii/S0166218X22000063)

This differs from double domination, which requires
\[
|N[v]\cap D|\ge2
\quad\text{for every }v,
\]
including vertices of \(D\). The distinction between these parameters is explicit in Cabrera Martínez and Rodríguez-Velázquez’s paper. [*A note on double domination in graphs*, Sections 1–2](https://arxiv.org/pdf/2102.10584)

I obtained the Hoppen–Mansan abstract and section excerpts, but **not its full text**. Its advertised results do not establish Theorem A; I cannot exclude relevant subsidiary results in the unread text.

### 6.2 Double domination alone cannot imply Theorem A

**PROVED.** There is a direct separation at the exceptional even-\(d\) order.

For every even \(d\ge4\), take
\[
s=d+1,\qquad
H=P_3\sqcup\frac{d-2}{2}P_2,\qquad Q=K_{d+1}.
\]
Give every edge of \(Q\setminus H\) an outside pair-trace vertex. There are
\[
N=\frac{d^2-2}{2}
\]
such vertices. Add a \((d-2)\)-regular graph on them; its order and parity permit this.

The resulting graph is \(d\)-regular, has
\[
n=s+N=\frac{d(d+2)}2,
\]
and \(S\) is double dominating. Since \(\lceil2n/(d+1)\rceil=d+1\), its double-domination number is exactly \(d+1\).

But Section 3.2 proves that no \(d\)-regular graph at this order has a RED:LD set of size \(d+1\). Its extremal RED:LD minimum is \(d+2\).

Thus even an exact extremal double-domination result cannot supply the exceptional part of Theorem A without an additional locating argument.

### 6.3 What the search establishes

**GAP — priority remains undetermined. No novelty claim is justified.**

The searches were performed on **2026-12-25 JST**. They covered:

- the exact Hoppen–Mansan title, DOI, authors, and possible PDF/preprint copies;
- redundant, error-detecting and error-correcting locating domination with “regular”, “connected”, “minimum” and “extremal”;
- double domination in regular graphs, including minimum-order and attained-lower-bound searches;
- arXiv-indexed results;
- OEIS-indexed searches for double domination and redundant locating domination;
- issues and pull requests in `the-omega-institute/trureturing`;
- Left to Solve pull requests in `lefttosolve2/open-math-agents`.

No matching general threshold theorem was identified in the inspected results. The repository hits examined concerned other domination or locating problems. This is a bounded negative search result.

Relevant earlier work includes Jean and Seo’s cubic extremal results and their RED:LD and ERR:LD papers. The cubic extremal paper’s abstract explicitly reports sharp density bounds and graphs attaining them; its full text is needed before assessing priority for individual cubic orders. [*Extremal cubic graphs for fault-tolerant locating domination*](https://www.sciencedirect.com/science/article/pii/S0304397522001591)

For double domination, the accessible Cabrera Martínez–Rodríguez-Velázquez paper gives upper bounds and relations among domination parameters, rather than the fixed-\((d,n)\) RED threshold problem. Harary and Haynes’s foundational paper concerns double domination and its extensions. [Cabrera Martínez–Rodríguez-Velázquez](https://arxiv.org/pdf/2102.10584), [Harary–Haynes repository abstract](https://dc.etsu.edu/etsu-works/14544/)

**Full texts not obtained or not read in this review:**

- Hoppen–Mansan, *Minimum 2-dominating sets in regular graphs*.
- Jean–Seo, *Progress on fault-tolerant locating-dominating sets*.
- Jean–Seo, *Extremal cubic graphs for fault-tolerant locating domination*.
- Slater, *Fault-tolerant locating-dominating sets*.
- Harary–Haynes, *Double domination in graphs*.
- The complete Hansberg–Volkmann chapter *Multiple Domination*.
- The complete Harant–Henning paper *On double domination in graphs*; only excerpts were available.

The direct OEIS search endpoint was inaccessible, so the OEIS component remains incomplete. The relevant statement and definitions of GKLO Theorem 1.1 were readable in its primary arXiv PDF.

## 7. Verification record

The following are **numerical checks**, separate from the general proofs above.

| Check | Completed result |
|---|---|
| Submitted `red.py 3 14 160` | 1,443 admissible cases; six even-\(d\) exceptional orders; zero failures |
| Independent `check_red_deletions.py` | For all 1,443 graphs, deleting each detector leaves an ordinary locating-dominating set; zero failures |
| Connectedness of those realizations | All 1,443 were connected in this run |
| Forced disconnected cubic residual matching | Constructed, repaired, and independently checked |
| Submitted `below.py` | All five claimed exclusions reproduced; both positive controls survived |
| Independent labelled enumeration | \(4,725\) graphs \(H\), \(2,366,910\) large-trace families for \((7,26,7)\); zero survivors |
| Submitted `connect.py` | 69 initially disconnected unions; 139 exchanges; zero failures |
| Double-domination separation witness | \((d,n,s)=(4,12,5)\) checked directly |

The independent programs are in the requested working folder:

```text
independent_below.py
check_red_deletions.py
```

Run them there with:

```sh
PYTHONDONTWRITEBYTECODE=1 python3 independent_below.py
PYTHONDONTWRITEBYTECODE=1 python3 check_red_deletions.py
```

The substantive mathematical claims are proved above; no conjectural step is needed after replacing the \(d=7\) computation by Section 3.5. The remaining gaps concern the threshold-definition wording and incomplete literature coverage.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* This report is about a working note in Japanese; the note is not published, so the line numbers do not refer to a published file. Theorems A, B and C of the note are Theorems 2, 3 and 4 of AMR-2026-072, version 2, and [P] is version 1. The English text was written after the report. It contains the convention for n₀(d) that the report asks for, the argument of Section 3.5 for d = 7 and the argument of Section 5.4 for connected graphs. The programs written for the review are not included. In the title the number of the request was replaced; nothing else was changed. SHA-256 of the original report: `84836a9639c0825e2c42ad3d1e2b08ca10e46929c57d20900d807ebdde097582`.
