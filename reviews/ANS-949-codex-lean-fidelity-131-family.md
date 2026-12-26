# ANS-949: AMR-2026-131, Lean fidelity review of Theorem 1 and the infinite family

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the file `CoverTimeFamily.lean` of [AMR-2026-131](../papers/cover-time-equal-after-edge/lean/README.md), which is published unchanged, and about an earlier README of the Lean folder. Afterwards the review status and the description of the solution in that README were corrected, as the report asks. Line numbers of the paper refer to an earlier text, which was not published. The title was changed to the form used here; nothing else was changed. SHA-256 of the original report: `31dd26612200a792042fcff5a4731029c3bbcff20c3b9c576409a51b5593ef69`.

**Overall verdict: ADEQUATE.** Every requested declaration matches the paper and Si’s fixed-start conjecture. The only differences are harmless extensions outside the parameter range, equivalent formulations, and documentation details. I found no harmful difference.

I reviewed the frozen sources by reading and comparing them, without running Lean. All three entries in `SHA256SUMS` matched. The SHA-256 of `CoverTimeFamily.lean` is `e1b02b74e021d294304abdd81b1ee42da5582034a8ab883e0753ed8a9dded02b`. The digest of `CoverTime.lean` matches the one recorded in ANS-920. I rely on the supplied compilation and axiom report for the build results.

Line references below use **F** for `CoverTimeFamily.lean`, **C** for `CoverTime.lean`, **R** for the accompanying `README.md`, and **P** for the specified version of `paper.md`.

## 1. Common definitions and Si’s conjecture

**Text comparison — ADEQUATE.** I compared the following ranges as bytes, including comments and line endings.

| `CoverTime.lean` | `CoverTimeFamily.lean` | Result |
|---|---|---|
| C1–5 | F1–5 | Identical imports |
| C21–77 | F23–79 | Identical through `Conjecture62` |
| C83–339 | F81–337 | Identical through the end of the general expectation argument |

The namespaces differ at C19 and F21. The family file omits C79–82, the comment and declaration for `Conjecture63`. The module introductions also differ. All six requested declarations and the proof of `isSRW_srw` are included in the identical blocks.

Si defines the fixed-start response as the expected cover time **after insertion minus before insertion**. Conjecture 6.2 quantifies over every finite connected simple graph, every genuine nonedge and every start. Equation (6.4) uses uniform neighbour probabilities and stops when the visited set is the full vertex set. [Si, §1, equation (1.1)](https://arxiv.org/html/2608.27474v1#S1) · [Si, §6, Conjecture 6.2 and equation (6.4)](https://arxiv.org/html/2608.27474v1#S6)

| Declaration | Lines | Verdict | Reason |
|---|---:|---|---|
| `nbrs`, `nbrs_nonempty` | F31–41 | ADEQUATE | The choices are all neighbours, with a singleton fallback at an isolated vertex. A connected graph admitting a genuine nonedge has no isolated vertex. |
| `stepP` | F43–44 | ADEQUATE | Uniform probability on that finite set. |
| `kern`, `IsMarkovKernel` instance | F48–54 | ADEQUATE | The transition uses the last vertex of the history through time \(n\). |
| `srw` | F56–58 | ADEQUATE | The trajectory measure starts at \(s\) at time zero. |
| `coverTime` | F60–61 | ADEQUATE | The infimum counts steps through the first visit to every vertex, including the initial vertex at time zero. An empty infimum gives infinity. There is no return requirement. |
| `tcov` | F63–64 | ADEQUATE | The nonnegative integral of that time against the walk law gives the expected cover time. |
| `IsSRW` | F66–73 | ADEQUATE | Probability, measurability, almost-sure start and the joint probability identity for every finite history specify the walk law, including histories of probability zero. |
| `isSRW_srw` | F86–122 | ADEQUATE | The coordinate process under `srw` satisfies `IsSRW`. |
| `Conjecture62` | F77–79 | ADEQUATE | Connectedness, distinct endpoints, nonadjacency and the universal quantifier over starts all appear explicitly. The same start occurs on both sides. |

**Proved.** Relabelling a finite graph by `Fin n` preserves neighbours, uniform transition probabilities, the inserted edge and the event of coverage by each time \(n\). It therefore preserves the expected cover time. Ordered pairs test both orientations of each undirected nonedge. The join with `SimpleGraph.edge` adds precisely the specified undirected edge, as the adjacency rewrite at F455–457 also shows.

## 2. The tree, the added edge and the start

The reference is P19. For \(R\ge2\) and \(\ell\ge0\), the correspondence is
\[
c\longleftrightarrow R,\qquad
a_j\longleftrightarrow R-j,\qquad
b_j\longleftrightarrow R+j,\qquad
c_i\longleftrightarrow 2R+i.
\]
Here \(1\le j\le R\) and \(1\le i\le\ell\).

| Declaration | Lines | Verdict | Reason |
|---|---:|---|---|
| `Edge` | F419–420 | ADEQUATE | Consecutive labels are joined except for \(2R,2R+1\). The extra clause joins \(R\) to \(2R+1\) when that vertex exists. |
| `spider` | F422–427 | ADEQUATE | Symmetrizing `Edge` on `Fin (2 * R + ℓ + 1)` gives exactly the three paths attached to the centre. |
| `vA` | F429–430 | ADEQUATE | \(R-1\) is \(a_1\). Natural subtraction is exact on the stated domain. |
| `vB` | F432–433 | DIFFERENT (harmless) | \(\min(R+1,2R)=R+1\) for every \(R\ge1\). At \(R=0\) the definition returns vertex \(0\), keeping it in bounds even for \(\ell=0\). The paper’s \(b_1\) is only needed for \(R\ge2\). |
| `start` | F435–436 | ADEQUATE | It selects \(R=c\) for \(\ell=0\) and \(2R+\ell=c_\ell\) otherwise. |
| `IsT` | F438–441 | ADEQUATE | It records the two orientations of the base edges and adds exactly the pair \(R-1,R+1\) when \(e=1\). |
| `isT_spider` | F443–446 | ADEQUATE | It identifies the base adjacency with the \(e=0\) case. |
| `isT_edge` | F448–457 | ADEQUATE | It proves the \(e=1\) adjacency for the actual graph join, including the simplification of `min` at F450–452. |

**Proved.** The labels \(0,\ldots,2R\) form a path with midpoint \(R\). For \(\ell>0\), removing the consecutive pair \(2R,2R+1\) from the labelling rule prevents a spurious edge from \(b_R\) to \(c_1\). The second clause attaches the remaining path to the centre. For \(\ell=0\), the label \(2R+1\) is out of range, so both clauses involving it have no effect. This gives a connected tree with \(2R+\ell+1\) vertices in both boundary cases. The endpoints of the inserted edge differ by two and lie on opposite sides of the centre.

## 3. Theorem 1 and the coercions

Write
\[
B=\ell^2+3\ell R+5R^2,\qquad D=\frac{R-7-4\ell}{3}.
\]
P19–27 gives the original value \(B\), the change \(D\), and equality at \(R=4\ell+7\). P57–59 confirms the sign convention. F752–753 quantifies \(R,\ell\) over the naturals, and all four public theorems require only \(2\le R\).

| Declaration | Lines | Verdict | Reason |
|---|---:|---|---|
| `tcov_spider` | F761–805 | ADEQUATE | Its right side is \(B\) computed in `ℕ` and then cast to `ℝ≥0∞`. Only sums, products and powers occur. |
| `tcov_spider_edge` | F807–881 | ADEQUATE | It gives `ENNReal.ofReal (B + D)` for the graph with \(a_1b_1\) added, from the same `start`. The argument of `ofReal` is real throughout. |
| `value_nonneg` | F883–886 | ADEQUATE | It proves \(0\le B+D\) on the full domain, so `ofReal` preserves the stated value. |
| `tcov_diff` | F888–893 | ADEQUATE | It subtracts the original expectation from the augmented expectation after converting each to `ℝ`. The numerator explicitly begins with `(R : ℝ)`. |
| `tcov_eq_iff` | F895–910 | ADEQUATE | It gives equality of the original `ℝ≥0∞` expectations exactly when \(R=4\ell+7\) in `ℕ`. This includes the converse implied by the paper’s difference formula. |

**Proved.** The cast on F762 is exact because \(B\) is a natural number. At F808–809 the expected argument type of `ENNReal.ofReal` is `ℝ`, so both subtractions and division in \(D\) use real arithmetic. In particular, a negative numerator survives. An independent positivity check is
\[
3(B+D)=3\ell^2+(9R-4)\ell+15R^2+R-7\ge55
\quad(R\ge2,\ \ell\ge0).
\]
Both values are finite. F891 uses `value_nonneg` to recover the real augmented value, and F906–908 explicitly discharges both finiteness obligations when lifting equality back from `toReal`. Thus neither clipping a negative total nor mapping infinity to zero can produce a false equality.

The sign is negative for \(R<4\ell+7\), zero at equality and positive for \(R>4\ell+7\). The expression `R - 7 - 4 * ℓ` has exactly the paper’s order of subtraction.

### Check of the expectation argument

| Declaration | Lines | Verdict | Reason |
|---|---:|---|---|
| `IsSol`, `IsSRW.expected_eq`, `IsSol.of_real` | F180–184, 268–333, 345–362 | ADEQUATE | The bounded solution is connected to the walk integral. The real-valued construction requires nonnegativity on invariant states and checks the one-step equations there. |
| `pos`, `Eqs`, `Eqs.harm` | F462–463, 484–494, 509–581 | ADEQUATE | The coordinates agree with the three legs. The equations distinguish the centre with and without a third leg, and the two vertices whose degrees change after insertion. |
| `Forced`, `Inv`, `inv_start`, `inv_insert` | F588–620 | ADEQUATE | They record the vertices forced by reaching a given position from the prescribed start and preserve this property under each allowed move. |
| `eA`, `eB`, `Inv.eq_univ` | F622–639 | ADEQUATE | The two endpoints are \(0\) and \(2R\). Under the invariant, visiting both entails full coverage, even with the chord. |
| `solT`, `tcov_eq` | F641–646, 658–746 | ADEQUATE | The solution uses the current position and two endpoint flags. The initial value is \(q(\ell)+u(R)\), including the centre case at F742–744. F745–746 applies the expectation theorem to `srw`. |

**Proved.** From the prescribed start, reaching either long leg forces the entire third leg and the centre to have been visited. Reaching either long endpoint forces its whole leg, since the new edge touches only the two first vertices. Thus the terminal condition used by `solT` is exact on reachable states. Before either end has been visited, the solution adds the time to reach an end to the crossing time. After one end has been visited, the solution targets the other end.

The functions at F769–771 give \(q(\ell)=\ell^2+R(R+\ell)\) and \(u(R)=4R^2+2R\ell\). At F816 and F821–825, the first quantity increases by \(R-1\), and the second changes by \(-(2R+4\ell+4)/3\). Their sum changes by \(D\), agreeing independently with P33–57.

## 4. Counterexamples and quantifiers

| Declaration | Lines | Verdict | Reason |
|---|---:|---|---|
| `spider_connected` | F912–937 | ADEQUATE | Every vertex reaches the centre. This includes the jump from \(2R+1\) to \(R\) at F930–931. |
| `vA_ne_vB` | F939–941 | ADEQUATE | The two endpoints are distinct under \(2\le R\). |
| `not_adj_vA_vB` | F943–947 | ADEQUATE | The endpoints form a genuine nonedge of the original graph. |
| `Counterexample` | F951–954 | ADEQUATE | It requires a connected simple graph on `Fin n`, distinct nonadjacent vertices and some start giving equality before and after insertion. |
| `counterexample` | F956–962 | ADEQUATE | For every natural \(\ell\), it supplies the tree, the nonedge and the prescribed start at \(R=4\ell+7\), with order \(9\ell+15\). |
| `infinitely_many_counterexamples` | F964–965 | ADEQUATE | For every \(N\), it exhibits an order \(n>N\) with a counterexample. |
| `not_conjecture_6_2` | F967–970 | ADEQUATE | It specializes `counterexample` to \(\ell=0\) and contradicts the universal inequality using exactly the supplied witnesses. |

**Proved.** The witness satisfies \(4\ell+7\ge2\), and
\[
2(4\ell+7)+\ell+1=9\ell+15.
\]
Taking \(\ell=N\) gives \(9N+15>N\). Distinct orders imply pairwise nonisomorphic graphs, so unbounded order suffices for the paper’s infinitude claim. A single equality at some start refutes the universal fixed-start inequality. The family theorem makes no assertion about maxima over starts. [Si, Conjectures 6.2 and 6.3](https://arxiv.org/html/2608.27474v1#S6)

## 5. Independent exact numerical check

**Numerical.** I built the graph from the three paths in P19, enumerated reachable pairs of full visited set and current vertex from the specified start, and solved the first-step equations over the rationals in decreasing order of visited-set size. The computation retained the full visited set and used zero remaining time at full coverage.

Both values, their signed difference and the equality criterion matched for all **19 parameter pairs** in
\[
\{2,3,4,5\}\times\{0,1,2,3\}
\ \cup\ \{(7,0),(8,0),(11,1)\}.
\]

| \(R\) | \(\ell\) | Original | With edge | Change |
|---:|---:|---:|---:|---:|
| 2 | 0 | 20 | \(55/3\) | \(-5/3\) |
| 2 | 1 | 27 | 24 | \(-3\) |
| 7 | 0 | 245 | 245 | 0 |
| 8 | 0 | 320 | \(961/3\) | \(1/3\) |
| 11 | 1 | 639 | 639 | 0 |

## 6. README accuracy

| README lines | Verdict | Finding |
|---|---|---|
| R3, report link | DIFFERENT (harmless) | `../paper.md` is absent in the frozen Lean-only folder. The relative link works when `lean/` is placed beside the report’s `paper.md`. |
| R5–6, R36–57 | ADEQUATE | The theorem names, values, scope and order formula agree with C499–561 and F762–970. The family result is correctly confined to Conjecture 6.2. |
| R8, R74–83 | ADEQUATE for the source claims | Both files import only Mathlib. I found no `sorry`, `admit`, `native_decide` or added axiom declaration. C565–572 and F974–980 contain eight and seven `#print axioms` commands respectively. All three checksums match. The axiom output and clean build are supplied results. I did not independently reproduce the toolchain, timings or memory figures. |
| R10 | DIFFERENT (harmless) | The family review and build status is stale. The request reports a successful independent rebuild, and this review supplies the fidelity assessment. |
| R14–29, R33–34 | ADEQUATE | The walk, expectation, vertex labels, conjecture quantifiers and supporting theorems agree with F31–87, F420–436 and C76–81, C344–347, C541–548. The maximum and Conjecture 6.3 belong to the companion file. |
| R59 | ADEQUATE | The stated exclusions agree with the scope of the two Lean files. |
| R63–64, R67 | ADEQUATE | The bounded-solution argument, table dimensions, scaling and kernel checks agree with F180–184, F268–333 and C379–416, C423–443, C499–514. P63–84 gives the path formula and the augmented values. |
| R65 | DIFFERENT (harmless) | “On each leg it is a polynomial of degree 2 in the position” needs a qualification about the centre and the completed state. The endpoint invariant and the description of the proof method are accurate. |

At R65, the added-edge formula for \(p\) at F821 is \((R-j)(R+\ell+1+j)\) for \(j\ge1\). Its extension to \(j=0\) gives \(R(R+\ell+1)\), whereas the actual centre value is one less. The functions \(u,w\) also have separate centre branches at F823–824. Once both ends have been visited, F645 gives zero. A precise replacement is “For each unfinished state of the two endpoint flags, the remaining time is quadratic in the distance along each leg away from the centre. The centre is handled separately.”

The specified paper is the earlier version. P116 still lists Theorem 1 as unformalized, accurately describing the scope of `CoverTime.lean` alone. When distributing both files together, update P5, P102–116 and the review status at R10 to reflect the family proof and its review.

**Final verdict: ADEQUATE.** The frozen family file expresses Theorem 1 and gives genuine fixed-start counterexamples of unbounded order. The documentation corrections do not affect any mathematical declaration.
