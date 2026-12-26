# Review of report 103: outer mutual visibility under vertex deletion

> Editorial note (not part of the review): in this copy the number of the request is replaced and links to local files are removed; those files are not in this repository. The line numbers belong to the draft that was reviewed. The two corrections asked for in Section 10 are made in the published text.

**Overall verdict: the stated mathematical results are CORRECT.** Theorems 1 and 3, the general form of Lemma 4, and Proposition 5 are **PROVED**, subject to correcting two locally false sentences in the exposition. Neither correction changes a theorem.

The requested independent exact computations confirm Theorem 1 for all eight choices
\[
k\in\{6,7,8,9\},\qquad L\in\{4,6\}.
\]
The prior-work search described below makes **no novelty or priority claim**.

## 1. Reviewed version and verdicts

All line references refer to the frozen `paper.md`.

The reviewed files match their manifest:

- `SHA256SUMS`: `995735b88dde7bd94771c830fc9ecd23504a5ec54435ec5ddea5240513828539`
- `paper.md`: `5641710954906c87dc0c1e6d8d708226ba5d231c06f3416fec71837822c35461`

Every entry passed `shasum -a 256 -c SHA256SUMS`.

| Result or step | Lines | Verdict | Evidence |
|---|---:|---|---|
| Construction and connectivity of \(G_{k,L}\) and \(G_{k,L}-x\) | 19, 43–47 | **CORRECT** | PROVED below |
| Theorem 1: upper bound, including (c) and (d) | 49–90 | **CORRECT** | PROVED |
| Theorem 1: five-vertex lower bound | 92 | **CORRECT**, after correcting one sentence | PROVED |
| “for \(t=q\) for both routes” | 92 | **WRONG literally; repairable** | Explicit counterexample below |
| Arbitrarily large values after deletion with \(\mu_o(G)=5\) | 21–23 | **CORRECT** | PROVED; admissible lengths given below |
| General Lemma 4 | 98–114 | **CORRECT** | PROVED |
| Construction-specific optimality up to logarithms | 116 | **CORRECT** | PROVED |
| Theorem 2 and its shortened argument | 120–128 | **CORRECT**, with a terminology correction | PROVED |
| Nonorthogonal points have a “common neighbour” that is a point | 128 | **WRONG in the incidence graph; repairable** | Explicit connecting path below |
| Theorem 3 | 132–150 | **CORRECT** | PROVED, including the probability bounds |
| Proposition 5 | 154–156 | **CORRECT** | PROVED using the cited edge-deletion theorem |
| Definitions and Problem 6.1 | 13–17 | **CORRECT** | Checked against the source |
| \(\mu_o(G_{12,4})=6\) | 94 | **CORRECT as a computed statement** | Independently COMPUTED |

The author programs were not read or executed. The computational implementation is independent. The proof review was not fully blind: the initial text inventory displayed some proof excerpts before the detailed audit.

## 2. Theorem 1

### 2.1 Construction, connectivity, and deletion

**CORRECT — PROVED.**

There are \(k\) disjoint sets of vertices
\[
\{(i,p):0\le p\le L-1\},
\]
with consecutive heights adjacent, consecutive height-zero vertices adjacent along the spine, and each \((i,L-1)\) adjacent to \(x\).

Thus \(G\) has \(kL+1\) vertices. Deleting \(x\) leaves a connected graph with \(kL\) vertices and
\[
(k-1)+k(L-1)=kL-1
\]
edges, hence a tree. Its leaves are exactly \((i,L-1)\), one for each leg.

Those leaves form an outer mutual-visibility set. Conversely, two selected vertices on one leg cannot occur: the higher vertex blocks the continuation upward, or the lower vertex blocks access from the leaf to another leg. Consequently
\[
\mu_o(G-x)=k.
\]

### 2.2 Distances

**CORRECT — PROVED.**

For vertices on different legs,
\[
d_G((i,p),(j,q))
=\min\{p+q+|i-j|,\;2L-p-q\}.
\]

A path avoiding \(x\) is the unique path in the comb. A path using \(x\) has length at least
\[
d_G((i,p),x)+d_G(x,(j,q))=2L-p-q,
\]
attained by the two direct leg segments. Reaching \(x\) through another leg costs strictly more than reaching it directly.

On one leg the direct path is uniquely shortest, and the direct path to \(x\) is uniquely shortest. This justifies the blocking arguments in (a) and (b).

### 2.3 Upper-bound parts (a) and (b)

**CORRECT — PROVED.**

If \(x,(i,p)\in S\), choose \(j\) with \(|i-j|\ge3\), possible for \(k\ge6\). For target \((j,L-1)\), the spine route exceeds the route through \(x\) by
\[
2p+|i-j|-2>0.
\]
Thus every shortest path contains the selected interior vertex \(x\), a contradiction.

Two selected vertices on the same leg are impossible because the higher one blocks the next vertex toward \(x\). Therefore any nontrivial outer mutual-visibility set excludes \(x\) and uses at most one vertex per leg.

### 2.4 Part (c), including its endpoint cases

**CORRECT — PROVED.**

Write
\[
D=|i-j|,\qquad r_i=L-2p,\qquad r_j=L-2q.
\]

Visibility beyond the selected vertex \((j,q)\), toward \(x\), forces
\[
2L-p-q-1\le p+q+1+D,
\]
equivalently
\[
D\ge r_i+r_j-2.
\]
When \(q=L-1\), this inequality holds automatically.

Visibility immediately below \((j,q)\), when \(q\ge1\), forces
\[
p+q-1+D\le2L-p-q+1,
\]
equivalently
\[
D\le r_i+r_j+2.
\]

If \(q=0<p\), interchange the selected vertices to obtain the latter inequality. If \(p=q=0\), it becomes
\[
D\le2L+2,
\]
which follows precisely from \(D\le k-1\le2L+2\).

Hence every selected pair on distinct legs satisfies
\[
|D-r_i-r_j|\le2.
\]

The restriction \(k\le2L+3\) is used legitimately in the case of two selected spine vertices. It is not an extraneous assumption.

### 2.5 Part (d): excluding six selected vertices

**CORRECT — PROVED.**

Suppose six selected vertices lie on legs \(i_1<\cdots<i_6\), and put
\[
\delta_{ab}=i_b-i_a,\qquad r_a=L-2p_a.
\]
All \(r_a\) are even. The pair inequalities give
\[
|\delta_{ab}-r_a-r_b|\le2.
\]

Since \(\delta_{25}\ge3\),
\[
r_2+r_6+2
\ge\delta_{26}
=\delta_{25}+\delta_{56}
\ge3+r_5+r_6-2,
\]
so \(r_5\le r_2+1\). Similarly,
\[
r_1+r_5+2
\ge\delta_{15}
=\delta_{12}+\delta_{25}
\ge r_1+r_2-2+3,
\]
so \(r_2\le r_5+1\).

Parity therefore forces \(r_2=r_5=r\). Now
\[
r_1+r_6+2
\ge\delta_{16}
\ge(r_1+r-2)+3+(r+r_6-2),
\]
which gives \(2r\le3\). Since \(r\) is even, \(r\le0\). But
\[
3\le\delta_{25}\le2r+2\le2,
\]
a contradiction.

Heredity excludes larger sets as well. Thus \(\mu_o(G)\le5\).

### 2.6 Lower bound and the required correction

The proposed set
\[
S=\{(1,L/2-1),(6,L/2-1),(2,L/2),(3,L/2),(4,L/2)\}
\]
is an outer mutual-visibility set.

Its heights are positive, so its spine routes contain no selected spine vertices. Its ten selected pairs satisfy the displayed pair inequalities. For a selected target leg:

- Above its selected vertex, the route through \(x\) is shortest and avoids that selected vertex.
- Below it, the spine route is shortest and avoids it.
- At the selected vertex itself, both candidate routes have clean interiors; choose whichever is shorter.

Own-leg targets, \(x\), and targets on unselected legs are also visible by a shortest candidate route with clean interior.

**WRONG local sentence, line 92:** the assertion “for \(t=q\) for both routes,” if it means both routes are shortest, is false. For \(L=4\), from \((1,1)\) to \((2,2)\), the spine route has length \(4\), while the upper route has length \(5\). Independent BFS confirms distance \(4\).

**Repair:** replace that clause with:

> For \(t=q\), both candidate routes have no selected interior vertex, so choose a shortest one.

After this correction, the lower bound is complete, and
\[
\boxed{\mu_o(G_{k,L})=5}.
\]

### 2.7 Length choices and quantifiers

For every integer \(k\ge6\), an admissible choice is
\[
L=2\max\!\left\{2,\left\lceil\frac{k-3}{4}\right\rceil\right\}.
\]
This is even, at least \(4\), and satisfies \(k\le2L+3\).

Thus the construction proves the claimed statement for **every** \(k\ge6\). Any finite-valued proposed bound \(f\) fails by choosing \(k>f(5)\). In particular, every proposed affine bound fails.

For \(k=2L+3\),
\[
N=kL+1=(L+1)(2L+1),\qquad
\frac{\mu_o(G-x)}{\mu_o(G)}=\frac{2L+3}{5}
\sim\frac{\sqrt{2N}}5.
\]
These calculations are correct.

## 3. Independent exact computations

**COMPUTED, not a substitute for the proofs above.**

The implementation is `exact_visibility.py`; its output is `exact_results.jsonl`.

For a candidate \(S\), the program first computes ordinary graph distances. From each \(s\in S\), it traverses the shortest-path directed acyclic graph, allowing another selected vertex to be reached as a target but never expanded as an interior vertex. All vertices must be reachable in this traversal. This is exactly the source definition.

The maximum is found by exhaustive depth-first search, with only generic hereditary pruning: every valid set must have valid two-element subsets. No comb inequalities or asserted theorem values are used to prune the search.

| \(k\) | \(L\) | \(|V(G)|\) | Computed \(\mu_o(G)\) | Computed \(\mu_o(G-x)\) |
|---:|---:|---:|---:|---:|
| 6 | 4 | 25 | 5 | 6 |
| 7 | 4 | 29 | 5 | 7 |
| 8 | 4 | 33 | 5 | 8 |
| 9 | 4 | 37 | 5 | 9 |
| 6 | 6 | 37 | 5 | 6 |
| 7 | 6 | 43 | 5 | 7 |
| 8 | 6 | 49 | 5 | 8 |
| 9 | 6 | 55 | 5 | 9 |

The candidate-set predicate was also compared with a separate literal deletion-and-BFS predicate on **all 646 vertex subsets of all 44 connected labelled graphs of orders 1–4**. The exact optimizer agreed with exhaustive subset maximization throughout.

Additional independent checks, recorded in `supplemental_results.json`, found:

- \(\mu_o(G_{12,4})=6\), confirming line 94.
- Lemma 4’s unconditional conclusions held for all **771 connected labelled bases \(F\) of orders 2–5**.
- Its conditional upper bound held for the four such bases satisfying (P). These are complete graphs, so this particular check has limited force.
- Proposition 5 held for all **2,973 connected vertex deletions** from those graphs.

For nonvacuous instances of (P), the bases \(C_7,C_8,C_9,C_{10}\) were checked separately. Each satisfies (P), and each gives \(\mu_o(G_F)=5\); see `cycle_results.json`.

Computations ran sequentially, each below ten minutes. The largest recorded peak resident memory was **11,943,936 bytes**, below 3 GB. A finite `RLIMIT_AS` setting was rejected by the platform before computation; the completed runs recorded actual peak memory instead. Neither `nice` nor `ps` was used.

## 4. General Lemma 4

**CORRECT — PROVED.**

The distinction between the paper’s \(\alpha(F)\), a distance-three packing number, and the ordinary independence number is respected throughout.

The \(n\) pendant leaves establish \(\mu_o(H_F)\ge n\). A selected set in \(H_F\) cannot contain both \(v\) and \(s_v\): since \(F\) is connected and \(n\ge2\), \(v\) has a neighbour that it blocks from \(s_v\). Partitioning into these \(n\) pairs proves equality.

For the two lower bounds in \(G_F\):

- If \(A\subseteq V(F)\) has pairwise distances at least three, a shortest path of length at most three starting at \(u\in A\) cannot contain another element of \(A\) internally. For distance four, use \(u,s_u,x,s_w,w\). Pendant targets are handled either by a length-two path through their adjacent original vertex or by \(u,s_u,x,s_w\). Thus \(A\) is outer-visible.
- If \(B\subseteq V(F)\) has pairwise distances at most two, select its pendant vertices. Pendant-to-pendant paths through \(x\) are clean. For an original target \(w\in B\), use a path through \(F\), of total length at most three. For \(w\notin B\), both candidate types have clean interiors, and one is shortest.

For the upper bound, let
\[
A=S\cap V(F),\qquad B=\{v:s_v\in S\}.
\]
Adjacent original vertices cannot both be selected, because one blocks the other’s pendant target. If two selected originals have distance two, condition (P) supplies a target \(w\) for which all shortest paths, of length at most three, lie in \(F\) and pass through the other selected original. Hence \(|A|\le\alpha(F)\).

If \(u,v\in B\) have \(d_F(u,v)\ge3\), then
\[
s_u,x,s_v,v
\]
is the unique shortest path from \(s_u\) to \(v\), contradicting visibility. Hence \(|B|\le\beta(F)\). Accounting for \(x\) proves the bound.

Line 102 is also correct: minimum degree at least two supplies a neighbour extending the length-two path, and girth at least seven excludes an alternative path of length at most three.

## 5. Theorem 3

**CORRECT — PROVED.** The argument works for each sufficiently large integer \(n\), giving every sufficiently large odd \(N=2n+1\).

Put
\[
d=\tfrac12(n\ln n)^{1/3},\qquad p=d/n.
\]
The degree bounds follow from Chernoff inequalities and \(d/\ln n\to\infty\). Connectivity follows, for example, by summing
\[
\binom na e^{-pa(n-a)}
\]
over \(1\le a\le n/2\).

### 5.1 Condition (P)

The exploration in line 134 is valid when understood as conditioning on the **exploration history**, rather than conditioning the entire graph on its maximum degree.

For fixed \(u\ne v\), explore the radius-two ball of \(u\) in \(F-v\), stopping if its size exceeds \(1.2d^2\). The global upper-degree event guarantees no such stop for large \(n\).

Conditional on any remaining exploration history, edges from the distance-two layer to undiscovered vertices are unexposed. Their absence events are independent for distinct undiscovered vertices, with probability at least
\[
(1-p)^{1.2d^2}=n^{-0.15+o(1)}.
\]
There are \(n-o(n)\) undiscovered vertices, so the expected number at distance greater than three is at least \(n^{0.85+o(1)}\). Chernoff therefore bounds the probability of fewer than \(n^{0.8}\) by \(\exp(-n^{0.8})\), eventually.

The edges incident with \(v\) are independent of \(F-v\). The probability that \(v\) misses all these vertices is at most
\[
e^{-pn^{0.8}}\le e^{-n^{0.13}}.
\]
Union bounds over ordered pairs, together with the degree exception, give (P) with probability tending to one. The displayed exponents are consistent.

### 5.2 The packing bound

For
\[
s=\left\lceil4n\ln n/d^2\right\rceil=\lceil32d\rceil,
\]
a distance-three packing cannot have an outside vertex adjacent to two of its members.

For fixed \(A\), the relevant events for distinct outside vertices are independent. Their probability is at least
\[
\binom s2p^2(1-p)^{s-2}
=(\tfrac12+o(1))s^2p^2.
\]
Thus
\[
\mathbb E[\#A]
\le
\exp\!\left(s\ln n-(\tfrac12+o(1))ns^2p^2\right)
\le e^{-(1+o(1))s\ln n}.
\]
Replacing \(n-s\) by \(n\) is absorbed by \(o(1)\). Therefore \(\alpha(F)<s\) with high probability.

### 5.3 The bound for \(\beta(F)\)

All three exceptional-event estimates in lines 146–148 are valid for fixed \(B\), where \(s=\lceil300d\rceil\).

1. The internal-edge estimate is
   \[
   (esp/14)^{7s}=n^{-(7/3+o(1))s}.
   \]

2. For dyadic \(t\ge4\) and \(m=\lfloor25s/t\rfloor+1\), independence of outside neighbourhoods gives
   \[
   \Pr(\text{at least }m\text{ witnesses})
   \le n^m(sp)^{tm}
   \le n^{-(25/12-o(1))s}.
   \]
   The error is uniform over the relevant \(t\). Summing over \(O(\log n)\) values preserves a bound below \(n^{-1.5s}\) for large \(n\).

3. The count of outside vertices with at least two neighbours in \(B\) has mean at most
   \[
   n(sp)^2=(37.5+o(1))s\ln n.
   \]
   A sufficiently large fixed \(C\) gives the stated exponential tail by the binomial upper-tail bound.

On the complementary events, count pairs in \(B\) using edges and common neighbours:

\[
\binom s2
\le7s+7.35sd+3Cs\ln n+105sd.
\]

The last term is justified by
\[
\sum_{\substack{t=4,8,\ldots\\t\le1.05d}}50st
<105sd.
\]
Overcounting pairs is harmless. Dividing by \(s\) gives
\[
\frac{s-1}{2}\le7+112.35d+3C\ln n
\le7+113d+3C\ln n,
\]
contradicting \(s=\lceil300d\rceil\), since \(\ln n=o(d)\).

The union bound over at most \(n^s\) sets succeeds. Hence \(\beta(F)<\lceil300d\rceil\) with high probability.

Lemma 4 now gives \(\mu_o(G_F)\le332d+3\), while \(\mu_o(G_F-x)=n\). This proves the asserted ratio. For example, a sufficiently conservative eventual constant is \(c=1/1000\).

### 5.4 Optimality within this construction

**CORRECT — PROVED.**

For every connected base \(F\) of maximum degree \(\Delta\),
\[
\beta(F)\ge\Delta+1,\qquad
\alpha(F)\ge\frac{n}{\Delta^2+1}.
\]
The second inequality follows by greedily deleting radius-two balls. Therefore
\[
\alpha(F)\beta(F)^2\ge n,
\qquad
\mu_o(G_F)\ge n^{1/3}.
\]
Since the numerator is exactly \(n\), the ratio is at most \(n^{2/3}\).

Theorem 3 is consequently within a factor \((\log N)^{1/3}\) of the best possible ratio **for the family \(G_F\)**. This does not establish global optimality over arbitrary graphs.

## 6. Theorem 2: one wording correction

The shortened proof retains the correct neighbourhood-packing and girth arguments.

**WRONG wording, line 128:** nonorthogonal points do not have a common neighbour in the incidence graph. Their neighbours there are isotropic lines, and no such line contains both points.

**Repair:** choose a point \(R\) in \(P^\perp\cap Q^\perp\). For nonorthogonal \(P,Q\), it is distinct from both, and
\[
P,\ \langle P,R\rangle,\ R,\ \langle R,Q\rangle,\ Q
\]
is an incidence-graph path. Orthogonal distinct points share an isotropic line. Every line vertex is incident with a point, so the graph is connected.

Thus Theorem 2 remains **CORRECT — PROVED**.

## 7. Proposition 5

**CORRECT — PROVED.**

The cited source theorem supplies
\[
\mu_o(J-e)\le2\mu_o(J)+1
\]
when deletion of \(e\) preserves connectivity. This is the upper inequality in [Dokyeesun–Bujtás, Theorem 3.3](https://arxiv.org/html/2505.19340v1).

Let \(d=\deg_G(x)\). Delete \(d-1\) incident edges while retaining one. Every intermediate graph remains connected because \(G-x\) stays intact. Iteration gives
\[
\mu_o(G')+1\le2^{d-1}(\mu_o(G)+1).
\]

If \(z\) is the remaining neighbour of the leaf \(x\), and \(Y\) is outer-visible in \(G'-x\), then \(Y\setminus\{z\}\) is outer-visible in \(G'\). Old shortest paths are unchanged, and a clean shortest path to \(z\) extends to \(x\), with \(z\) unselected.

Hence
\[
\mu_o(G-x)\le\mu_o(G')+1
\le2^{d-1}(\mu_o(G)+1).
\]
There is no missing factor or additive term.

## 8. Faithfulness to the source

**CORRECT.**

Against [arXiv:2505.19340v1](https://arxiv.org/html/2505.19340v1), I verified:

- Line 13 has the correct outer-visibility definition: selected vertices must see every vertex, including other selected vertices.
- Line 15 agrees with Problem 6.1, including its connectivity qualification.
- The source’s standing assumptions are simple connected graphs.
- The report correctly identifies the question as the remaining one among the sixteen basic bound questions considered there.

Theorem 1 answers the source question with the right quantifiers and a stronger fixed-value obstruction. Both \(G\) and \(G-x\) are connected. Theorem 3 correctly restricts its order statement to sufficiently large odd \(N\).

## 9. Prior-work search and limitations

Searches were completed by **2026-12-26 11:46:07 JST**, the time read from `TZ=Asia/Tokyo date`.

### DataCite

All returned records were saved and their titles and abstracts inspected:

| Query | Returned records |
|---|---:|
| `"outer mutual visibility"` | 10 |
| `"mutual-visibility vertex deletion"` | 0 |
| `"mutual-visibility" AND (deletion OR removal)` | 4 |

The [outer-visibility query](https://api.datacite.org/dois?query=%22outer%20mutual%20visibility%22) included Zenodo records on [independent mutual-visibility problems](https://doi.org/10.5281/zenodo.24615576) and [discrete tori](https://doi.org/10.5281/zenodo.23805765), alongside arXiv records. Their abstracts concern different questions.

The [removal query](https://api.datacite.org/dois?query=%22mutual-visibility%22%20AND%20%28deletion%20OR%20removal%29) returned the source, work on reconfiguration graphs, work on total visibility in Cartesian prisms, and an unrelated software record. No figshare record was returned by these queries.

Responses are preserved as `datacite_outer.json`, `datacite_deletion.json`, and `datacite_removal.json` in the working folder.

### arXiv and web searches

Queries included the source identifier and title, `"outer mutual-visibility" "vertex removal"`, `"mutual-visibility" "Problem 6.1"`, and `"mutual-visibility" "vertex deletion"`.

Related later works inspected at abstract or selected-text level included:

- [Independent mutual-visibility sets and distance edge-critical graphs](https://arxiv.org/abs/2602.23403).
- [A variety of the mutual-visibility coloring problem for graphs](https://arxiv.org/abs/2609.31427).
- [Reconfiguration graphs of mutual-visibility sets](https://arxiv.org/abs/2610.24324).

These concern independence, colouring, or reconfiguration. The inspected material did not supply a settlement of this particular deletion question. The source’s accessible arXiv submission history listed only version 1.

### GitHub

Read-only code, issue, and pull-request searches covered `the-omega-institute/trureturing` and `lefttosolve2/open-math-agents`, using the source identifier and combinations of outer mutual visibility, removal, and deletion.

No source-identifier match was returned. Broader searches found related Kneser fault-tolerant visibility and reconfiguration work; for example, [trureturing PR 22110](https://github.com/the-omega-institute/trureturing/pull/22110) concerns connectivity of reconfiguration graphs.

A separate search of the cached `open-math-agents` `upstream/main`, commit
`382e5f7d5de983d98dfb7e2d3a0f6595284f2c6e`,
found no matching source identifier, outer-mutual-visibility phrase, or source title fragment.

These are bounded searches, not an exhaustive citation audit. Metadata and search indexing can miss relevant material. Full texts of all related deposits were not reviewed, and the historical search claims in line 162 were not independently reconstructed. **No novelty or priority conclusion follows from this review.**

## 10. Required changes

1. **Line 92:** replace the claim that both routes are shortest at \(t=q\) with the instruction to choose a shortest candidate route; both have clean interiors.
2. **Line 128:** replace “common neighbour” in the incidence graph with the explicit path through an orthogonal point \(R\).

With these corrections, the reviewed mathematical statements are **CORRECT and PROVED**. The finite computations listed above are separately **COMPUTED** evidence.
