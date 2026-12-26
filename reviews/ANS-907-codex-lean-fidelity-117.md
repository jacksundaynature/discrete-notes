# ANS-907 — Lean fidelity review of report 117

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about [NearOptimal.lean](../papers/near-optimal-matchings/lean/NearOptimal.lean), which is included unchanged, and about an earlier version of its README. The line numbers of the text refer to a version of AMR-2026-117 without the section on the Lean proof. The two places of the README were changed afterwards. In this copy the request number in the title is replaced. Nothing else was changed. SHA-256 of the original report: `6621e038dcadfe3aa6be51a4d343bd9100829c53e601ce6b5a30f9681d52ed04`.

**Overall verdict — ADEQUATE.** `near_optimal` states Theorem 1 with the exact constant, and `near_optimal_linear_forest` states Corollary 2 with a single constant uniform over all finite graphs for each \(a,b,n\). I found no harmful difference, unintended vacuity, or coercion issue. The README accurately describes the mathematical scope. Two wording details merit updates.

I read the frozen `NearOptimal.lean`, its README, the version 1 paper, and the relevant Mathlib sources at the README’s commit. Both frozen files matched their `SHA256SUMS` entries. I did not run Lean. The successful compilation and standard-axiom result are the coordinator’s reported checks.

## 1. Definitions and numerical examples

Line numbers in the tables refer to `NearOptimal.lean`. The paper’s graph conventions and target statements are at `paper.md` lines 9, 13, and 17–29.

| Declaration or usage | Lines | Verdict | Reason |
|---|---:|---|---|
| `mP2` | 26–29 | **ADEQUATE** | For each \(i\in\mathrm{Fin}\,m\), the two vertices \((i,0),(i,1)\) form one edge. Different first coordinates preclude every cross-edge. For \(m=0\) the vertex type is empty. |
| `KnE` | 32–35 | **ADEQUATE** | Among distinct vertices, the excluded pairs have both underlying natural values below 2. For \(n\ge4\) this removes exactly the unordered pair \(\{0,1\}\). The comparisons use the natural values of the indices, so there is no reduction of the numeral 2 modulo \(n\). |
| `⊴` and the two exclusions | 21, 93–116, 572, 655 | **ADEQUATE** | `H ⊴ G` requires an injective map from \(H\) into \(G\) with adjacency equivalent in both directions. Each negation excludes an induced copy of the specified pattern in the host. |
| `g` on the paper’s domain | 37–41 | **ADEQUATE** | The base value is \(g_1(w)=1\). With \(j=m+2\), the recursive clause gives \(g_j(w)=w+\binom w2g_{j-1}(w)\), including \(j=2\). |
| `g` outside the paper’s domain | 38–41, 562–565 | **DIFFERENT (harmless)** | Lean defines \(g_0(w)=1\) and permits \(w=0\). Recursion from a positive index stops at 1. Theorem 1 uses \(w=3(m-1)(n-3)+1\ge4\). The auxiliary positivity lemma does cover index 0. |
| `bound` | 43–44, 574–581 | **ADEQUATE** | Writing \(d=n-3\) and \(E=(m-1)d\) gives exactly \((E+1)g_m(3E+1)\). The hypotheses ensure natural subtraction agrees with ordinary subtraction. |
| `bound_examples` | 46–47 | **ADEQUATE** | The conjunction proves both equalities in paper line 25 by `decide`. |
| `G.cliqueNum`, `G.chromaticNumber`, and `max` | 573, 582–584, 600, 619–624, 655 | **ADEQUATE** | Both conclusions take the maximum in \(\mathbb N\), then cast the entire maximum to \(\mathbb N_\infty\). This gives the intended finite bound. |

**Independent arithmetic.** For \(n=4\), \(d=1\). At \(m=2\), \(E=1\), so \(g_2(4)=4+6=10\) and \(c(2,4)=2\cdot10=20\). At \(m=3\), \(E=2\), so \(g_2(7)=7+21=28\), \(g_3(7)=7+21\cdot28=595\), and \(c(3,4)=3\cdot595=1785\).

**Numerical cross-check.** An independent Python enumeration checked all unordered vertex pairs for \(0\le m\le6\) and \(4\le n\le10\), and checked injectivity and every induced adjacency of the corollary’s embedding for \(0\le a,b\le5\) with \(m=\max(a+b,2)\). All checks passed. The recurrence also reproduced both constants.

## 2. Main statements and edge cases

### `near_optimal` — ADEQUATE, lines 49 and 572–573

`V : Type*`, `G : SimpleGraph V`, and `[Fintype V]` cover arbitrary finite simple graphs, including the null graph. The only further hypotheses are \(2\le m\), \(4\le n\), and the two forbidden induced subgraphs. No nonemptiness, lower bound on the graph order, or extra structural hypothesis is present.

The Mathlib definitions resolve the possible interpretation issues.

- `SimpleGraph/Copy.lean` lines 408–410 define `IsIndContained` as `Nonempty (G ↪g H)` in source-to-target order. `SimpleGraph/Maps.lean` lines 299–300 and 460–461 give the embedding and adjacency equivalence. Thus extra edges among image vertices are forbidden.
- `SimpleGraph/Clique.lean` lines 250 and 722–739 define `cliqueNum` through attainable finite clique sizes. For finite \(V\) these sizes are bounded, and the supremum is attained. This is \(\omega(G)\), including 0 for the null graph.
- `SimpleGraph/Coloring/Vertex.lean` lines 167, 219, and 342–343 identify `G.chromaticNumber ≤ (k : ℕ∞)` with proper colorability by `Fin k`. Lines 493 and 503 give finiteness and the empty-graph convention. In the reviewed proof, lines 619–624 explicitly construct this coloring on all vertices. The right-hand side is always a finite natural cast, so \(\top\) cannot make the inequality automatic.

For every admissible \(m,n\), complete graphs of every finite order satisfy both exclusions. In particular, \(\omega(G)\) can exceed `bound m n`, and the maximum then gives exactly the clique number.

### `linear_forest_isIndContained` — ADEQUATE, lines 633–650

The bottom graph on `Fin a` has \(a\) isolated vertices. Mathlib’s graph sum keeps the two summands disjoint and adds no cross-edges (`SimpleGraph/Basic.lean` line 333 and `SimpleGraph/Sum.lean` lines 36–55). The map at line 635 sends isolate \(i\) to \((i,0)\) and edge endpoint \((j,t)\) to \((a+j,t)\). The index ranges are disjoint and fit whenever \(a+b\le m\). This gives exactly the induced pattern in paper line 29, including when either summand is empty.

### `near_optimal_linear_forest` — ADEQUATE, lines 654–657

For each \(a,b\in\mathbb N\) and \(n\ge4\), the existential quantifier for \(c\) precedes the quantifiers for the vertex type, its finite enumeration, and the graph. The witness is
\[
c=\operatorname{bound}(\max(a+b,2),n).
\]
The embedding above followed by any induced matching embedding into \(G\) would contradict the first exclusion. This proves the required implication in the correct direction.

The cases \(a+b=1\) use \(m=2\) legitimately. When \(a=b=0\), the empty graph embeds inducedly into every graph, including itself. The forbidden class is therefore empty, exactly as in the paper’s definition. This is the only parameter pair with an empty class, since for \(a+b>0\) the null host avoids both patterns.

## 3. Supporting declarations and README scope

| Declaration | Lean lines | Verdict | Correspondence |
|---|---:|---|---|
| `MaxClique`, `exists_maxClique` | 52, 548–560 | **ADEQUATE** | Every outside vertex has a non-neighbor in the clique, precisely inclusion-maximality. Every finite clique extends to one. |
| `Col`, `Col.mono`, `Col.union`, `Col.biUnion`, `Col.of_card` | 55–56, 239–276 | **ADEQUATE** | The color bound and properness apply only on the specified vertex set. A coloring there extends arbitrarily outside it. These are the restriction, palette combination, and cardinality bounds used in the proof. |
| `Mat`, `Mat.mono`, `Mat.exists_edges`, `Mat.isIndContained` | 59–61, 65–116 | **ADEQUATE** | Each step removes both endpoints because they are adjacent to each other, along with all their neighbors. The proof establishes adjacency equivalence and injectivity. The forward implication suffices by contraposition at line 576. |
| `nbr_le`, `inter_le` | 124–178, 180–193 | **ADEQUATE** | Both parts of Lemma 3 with \(n=d+3\). Allowing \(d=0\) also covers \(n=3\). |
| `mat_of_cliques` | 196–233, 590–597 | **ADEQUATE** | The induction uses distinct maximal cliques with \(|Q\cap R|\ge3(i-1)d+2\). Taking \(R=V(G)\) gives Lemma 4. Each remaining clique loses at most \(2d\) vertices in the recursive step. |
| `wagon` | 279–343 | **ADEQUATE** | Lemma 5 on \(G[R]\), with positive matching size indexed by \(m+1\). The clique hypothesis bounds every clique in \(R\). |
| `extend` | 347–416 | **ADEQUATE** | The Hall step uses an auxiliary bound \(e\) and \(3e\le k\). Line 364 invokes Mathlib’s Hall theorem. |
| `col_cliques` | 419–500 | **DIFFERENT (harmless)** | The shared-vertex argument assumes \(\ell^2d\le k\) and uses \(3e\le k\) with \((\ell-1)d\le e\). This suffices for Theorem 1 and strengthens the palette requirements of Proposition 6. |
| `col_rest` | 503–546 | **ADEQUATE** | The final coloring step assumes at most \(s\) neighbors in the colored union per remaining vertex and \(r(s+1)\le k\). Lines 617–630 use \(s=(m-1)d\). |
| `g_pos`, `sq_le_choose` | 562–569 | **ADEQUATE** | The auxiliary estimates give \(g_m(w)>0\) for positive \(w\) and \(E^2\le\binom{3E+1}{2}\), as needed at lines 585–588. |

**README lines 13–30 and 32–39 — ADEQUATE on scope.** The file proves Theorem 1, Corollary 2, and the indicated forms of Lemmas 3–5. The distinction concerning Proposition 6 is accurate. Lines 422–434 count ordered pairs to obtain \(|S|\le\ell(\ell-1)d\), then relax this to \(\ell^2d\). Lines 598–607 verify the stronger budget using \(\ell\le m-1\), \(d\ge1\), and \(\ell^2d\le E^2\le r\le k\). The README correctly excludes the full statement of Proposition 6, Proposition 7 and its lower bound, the Section 4 remark, prior-work classifications, and the Section 5 experiments. It separately records the two formal constant evaluations at line 20.

**README line 19 and Lean line 37 — DIFFERENT (harmless).** The phrase “is not used” needs a scope qualifier. `g_pos` explicitly proves the \(m=0\) case at lines 562–563. A precise replacement is “The auxiliary value \(g_0(w)=1\) occurs in the positivity lemma. The recurrence for positive indices and the constants in Theorem 1 and Corollary 2 are independent of it.”

**README line 7 — DIFFERENT (harmless), review status.** The statement that no other AI system has reviewed the file becomes stale with this review. The request also reports a coordinator compilation. The status should distinguish the author’s run, the reported compilation, and this source-level fidelity review.

**README lines 5 and 43–54 — ADEQUATE for the source and version claims checked.** The source contains no `sorry` or `native_decide`, and lines 661–662 request the two axiom reports. The local Mathlib revision and toolchain match the README. I relied on the supplied compilation and axiom results. I did not independently verify warnings, runtime, memory use, or historical authorship.
