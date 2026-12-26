**ANS-810 — Fidelity review of `AlphaWidths.lean`**

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about [AlphaWidths.lean](../papers/tree-independence-plus-one/lean/AlphaWidths.lean), which is included unchanged, and about earlier versions of its README and of [AMR-2026-100](../papers/tree-independence-plus-one/paper.md), which are not included; the line numbers R and P refer to those versions. The four documentation points were corrected afterwards and not reviewed again. REQ-798 is the request for the draft of the α-treewidth part. The program of the reviewer is not included. In this copy the request number in the title is replaced, and the paths of two internal files are replaced by "a text file" and "a program". Nothing else was changed. SHA-256 of the original report: `69184133a2ee199ad40bd06a6359a210dd0d8e62ac68b593363af8742286c094`.

The four statements below are read from the Lean definitions and declarations alone, before comparison with the README and paper.

1. **`lemma3`** (`AlphaWidths.lean:307–311`): Let \(G\) be a simple graph on a type `V : Type`, and let \(D\) be a tree decomposition of `C2 G`, indexed by `N : Type`. If some bag contains the images of exactly \(k\) pairwise nonadjacent vertices of \(G\), then some bag contains an independent finite set of exactly \(k+1\) vertices of `C2 G`. Neither vertex type nor decomposition tree is assumed finite. There is no non-emptiness hypothesis on \(V\), and \(k=0\) is allowed.

2. **`alphaTw_C2`** (`AlphaWidths.lean:763–765`): For every finite, nonempty simple graph \(G\), the minimum bound on the sizes of independent subsets of bags, over tree decompositions with finitely many nodes, increases by exactly one under `C2`.

3. **`alphaPw_C2`** (`AlphaWidths.lean:991–992`): For every finite, nonempty simple graph \(G\), the corresponding minimum over path decompositions indexed by `Fin n`, for some natural number \(n\), increases by exactly one under `C2`.

4. **`alphaTd_C2`** (`AlphaWidths.lean:1175–1176`): For every finite, nonempty simple graph \(G\), minimize over partial orders on its vertices in which each principal downset is a chain and adjacent graph vertices are comparable. The minimum bound on independent finite subsets of every principal downset increases by exactly one under `C2`.

**Verdict: ADEQUATE.** These declarations faithfully formalize Lemma 3 and Theorem 1 in their stated mathematical scope. The differences in representation are equivalent on finite graphs. There are minor documentation gaps, identified below, but no mathematical mismatch requiring a change to the four theorem statements.

For references below:

- **L** means `frozen-twlean/lean/AlphaWidths.lean`.
- **R** means its accompanying `lean/README.md`.
- **P** means `frozen-100v1-r2/papers/tree-independence-plus-one/paper.md`.

The inspected Lean file has SHA-256
`3028f93b9b661912a7e66d7a0d3b54c6a42345b47f8c4584fe80d297618d873d`.
Both files matched their supplied checksum manifest.

**Source and review scope.** I read the Lean file before the README and written paper. Direct web access to arXiv failed; the source comparison therefore uses the existing local extraction a text file, whose first page identifies **arXiv:2511.05285v3, 23 September 2026**. The relevant locations are Section 2, p. 3; Sections 3.2–3.3, pp. 6–8; and Question 6.4, p. 29, of [*Awesome graph parameters*, version 3](https://arxiv.org/abs/2511.05285v3). I did not substitute the differently numbered question appearing in another version.

This is a semantic fidelity review, not an independent compilation. I did not run Lean. The two successful compilations and reported axiom lists are supplied evidence from the request. My mathematical conclusions below are supported by explicit arguments; the separate finite enumeration is labelled numerical.

**CORRECT — The graph `C2`.** L147–159 defines the disjoint vertex set
\[
V\;\sqcup\;\{w\}\;\sqcup\;(V\times\{\mathrm{false},\mathrm{true}\}).
\]
The adjacency cases retain precisely the old edges and add
\[
v x_v^i,\qquad x_v^i w
\]
for each old vertex \(v\) and each of the two Boolean labels.

Consequently:

- The two auxiliary vertices belonging to \(v\) are distinct vertices, not parallel edges.
- Every auxiliary vertex has exactly the two neighbours \(v,w\).
- No auxiliary vertices are adjacent to each other.
- \(w\) has no old neighbour.
- There are no additional edges or loops.

This agrees exactly with P15 and R15. L177–199 explicitly records the relevant adjacency facts. The word `apex` does **not** impose universal adjacency: the actual adjacency definition makes \(w\) adjacent only to the auxiliary vertices.

The vertex count is separately formalized at L201–204. The construction has \(3|V|+1\) vertices, including when \(V\) is empty.

**CORRECT — Tree decomposition and running intersection.** L72–79 requires an actual Mathlib tree, vertex coverage, edge coverage, and a walk between any two occurrences of a vertex whose entire support consists of occurrences of that vertex. `Within` is defined at L38–39.

This walk condition is equivalent to the connected-occurrence condition in P13 and the source’s Section 2. A walk confined to an occurrence set proves connectedness of the induced subgraph. Conversely, connectedness supplies such walks. In a tree, erasing repetitions from such a walk gives the unique path between its endpoints, still confined to that set. Thus the condition also implies the usual path-convex running intersection property.

Vertex coverage is a separate requirement at L76, so an empty occurrence set cannot satisfy the decomposition definition.

The decomposition tree is **non-null**. At the pinned Mathlib commit, `IsTree` extends `Connected`, and `Connected` contains a `Nonempty` vertex-type instance: `Acyclic.lean:60–63` and `Connectivity/Connected.lean:308–316`. The file itself uses this consequence at L404–405 and L622–623. A one-node tree is permitted; an empty tree is not.

**CORRECT — Finite node types in the minimum.** `TreeDecomposition` itself does not require finite `N`. The minimum defining `alphaTw` does: `HasAlphaWidth` explicitly quantifies a node type and a `Fintype` instance at L110–111. There is no fixed bound on the number of bags.

This matches the finite decompositions in the source. Even under a convention allowing infinite decomposition trees, the minimum for a finite graph is unchanged. Choose a bag covering each vertex and each edge, then take the finite subtree spanning those finitely many chosen nodes. Restrict the bags to this subtree. Coverage remains true, and running intersection remains true because subtrees of a tree contain the paths between their nodes. No bag independence number increases.

**CORRECT — Finsets, independence numbers, and the minimum.** `Independent` means pairwise nonadjacency of distinct members of a `Finset` (L31–32); L34–35 proves agreement with Mathlib’s `IsIndepSet`.

For finite \(V\), every subset of every bag is finite. Hence
\[
\forall I\subseteq B,\quad I\text{ independent}\Longrightarrow |I|\le k
\quad\Longleftrightarrow\quad
\alpha(G[B])\le k.
\]
The forward implication applies to a maximum independent subset of \(B\); the reverse implication follows from the definition of the independence number. Using Finsets therefore loses no independent subsets relevant to the three finite-graph invariants.

The universal bag bounds occur at L85–86 and L809–810; the treedepth counterpart is L1009–1010. The three `Nat.find` definitions select the least feasible natural number (L119–131, L817–827, L1019–1029). Their existence is established using explicit decompositions, rather than assumed.

There is **no subtraction of one**. This agrees with P13 and with the source’s Section 2, footnote 1, and Section 3.3.

**CORRECT — Path decomposition, including `n = 0`.** L802–806 gives vertex coverage, edge coverage, and the interval condition for occurrences. For the width minimum, the index order is specifically `Fin n` (L809–810).

The definition permits \(n=0\). However, if \(G\) has any vertex, vertex coverage produces an element of `Fin n`, forcing \(n>0\). In particular, every path decomposition of `C2 G` has positive length because it must cover \(w\). The proof explicitly establishes this at L960–962.

For \(n>0\), `PathDecomposition.toTree` constructs the genuine path graph and proves the tree-decomposition conditions (L877–890). Conversely, numbering the nodes of any finite nonempty path consecutively gives the interval condition used here. Thus the finite path decompositions agree with P13 and the source.

For the empty graph, admitting a zero-bag decomposition changes the available witnesses but not the minimum: a single empty bag also gives value zero.

**CORRECT — The treedepth order represents a rooted forest.** L999–1005 requires reflexivity, transitivity, antisymmetry, linearly ordered principal downsets, and comparability of adjacent graph vertices.

On a finite set this is exactly the ancestor order of a rooted forest. To reconstruct the forest, take every minimal element as a root. Every nonminimal element \(v\) has a nonempty finite chain of strict predecessors, so that chain has a unique largest element; make it the parent of \(v\). Repeated parent steps terminate because the order is finite and each step strictly decreases it. The resulting parent structure is a rooted forest, and its ancestors of \(v\) are exactly the elements below \(v\). Conversely, ancestors of a vertex in a rooted forest lie on its root path and form a chain.

The `edge` condition says precisely that each graph edge belongs to the transitive closure of this forest. It does not require graph edges to be parent–child edges, nor does it require all comparable pairs to be graph edges. This agrees with P13 and the source’s treedepth decomposition.

The finiteness qualification matters: these order axioms alone need not represent an ordinary rooted forest on an infinite set. The three width equalities explicitly supply finiteness.

**CORRECT — Root-to-any-vertex paths, root-to-leaf paths, and chains.** The set bounded in L1009–1010 is
\[
\downarrow y=\{v:D.\mathrm{le}(v,y)\},
\]
which includes \(y\), because the order is reflexive.

In a finite rooted forest every vertex \(y\) has a descendant leaf \(\ell\), and
\(\downarrow y\subseteq\downarrow\ell\). Independence number is monotone under inclusion. Therefore bounding all root-to-leaf paths bounds all these principal downsets. The converse holds because leaves are among the vertices quantified over.

The alternative formulation using all chains gives the same bound: every nonempty finite chain has a largest element \(y\) and is contained in \(\downarrow y\), while every \(\downarrow y\) is itself a chain. The empty chain contributes zero.

These arguments establish the equivalence claimed in R19 and R22 and show that `alphaTd` has the intended meaning.

**CORRECT — The four results match the paper.**

| Result | Comparison and relevant proof locations |
|---|---|
| `lemma3` | L307–311 matches P43, with the harmless strengthening that \(k=0\) is included and neither vertex nor node finiteness is required. R29 describes these extensions correctly. |
| `alphaTw_C2` | L763–765 states exactly the tree-independence equality in P19. Restriction and the lower bound occur at L379–420; the upper decomposition and its bound occur at L579–674 and L697–760. |
| `alphaPw_C2` | L991–992 states the pathwidth equality in P19. The lower bound uses the valid conversion to a tree decomposition (L958–974). The upper construction and finite reindexing occur at L912–948 and L976–988. |
| `alphaTd_C2` | L1175–1176 states the treedepth equality in P19. Restriction preserves the forest order (L1040–1046); the upper forest is constructed at L1063–1109; the direct lower and upper bounds occur at L1113–1172. |

For `lemma3`, the \(k=0\) case is mathematically sound: a bag covering \(w\) contains the independent singleton \(\{w\}\). The proof’s nontrivial branch selects a big node minimizing distance to a **fixed** occurrence of \(w\) (L325–333), whereas P45 minimizes distance to the whole occurrence subtree. This variation is valid: its next node cannot be big, and the occurrence subtree of \(w\), which avoids the selected big node, lies across the separating edge (L344–364).

The path upper bound repeats every original bag \(2|V|\) times and places each auxiliary vertex in one designated copy. This preserves interval occurrences and allows at most one auxiliary vertex per bag. Since that auxiliary vertex is adjacent to \(w\), the independence bound increases by at most one. R39 accurately explains this difference from P37.

For the direct treedepth lower bound, choose the largest old vertex \(v\) of the independent set in the restricted ancestor chain. If \(w\) is comparable with \(v\), adding \(w\) gives the larger independent set on one ancestor chain. Otherwise, comparability along the edges incident with each \(x_v^i\), together with the principal-downset chain condition, forces both \(x_v^i\) to be ancestors of \(v\). Replacing \(v\) by those two vertices increases the size by one. This is the argument formalized at L1127–1159 and described in R40.

**CORRECT — Non-emptiness, universes, and instance hypotheses.** Each equality has exactly the graph hypotheses
`{V : Type} [Fintype V] [Nonempty V] (G : SimpleGraph V)`.
These agree with the standing convention in P13. There is no additional connectedness, edge-existence, chordality, decidable-adjacency, or decidable-equality hypothesis. The namespace variables at L43, L83, L568, L874, and L1038 do not introduce hidden substantive assumptions.

The type of `C2 G` is nonempty independently of \(V\), because it contains \(w\). Non-emptiness of a tree’s node type follows from its `IsTree` field.

`Type` is a genuine universe restriction: these declarations are not universe-polymorphic. For the finite-graph equalities it causes no mathematical loss up to isomorphism. Any finite vertex type can be bijected with `Fin n`; transport adjacency, bags, and forest orders along that bijection. Independent-set cardinalities and the feasible bounds are preserved. Finite tree node types can likewise be renumbered. This justifies R23, although general transport theorems are not formalized here.

The source does not explicitly exclude null graphs in Section 2. The named equalities omit that case, consistently with P13. Mathematically, the extension is immediate: all three values on the empty graph are zero, `C2` of the empty graph is a singleton, and all three singleton values are one. This observation is not an additional formal theorem in the file.

**CORRECT — The README’s exclusions.** R35 accurately states that the following are not formalized:

- Theorem 2 concerning one auxiliary vertex per old vertex.
- The edge-count formula.
- Running-time or computational-complexity claims.
- The remarks in Section 5.

The vertex-count formula is covered, as R33 says. The constant-increment part of Question 6.4 is covered by the equality for `alphaTw`; computational efficiency is not machine-verified. P21’s iteration observation is also not presented as a separate formal theorem, although repeated use of the equalities yields it.

The equivalences between the custom definitions and the source’s graph-theoretic formulations are justified mathematically above; the file does not provide general Lean equivalence theorems for all those representations.

**GAP — Minor documentation qualifications, repairable without changing Lean.**

1. R13 says, **“in the theorems V is finite and non-empty.”** This should say “in the three width equalities.” `lemma3` has neither hypothesis (L307–311).
2. R18 says, **“`PathDecomposition.toTree` shows that this is a tree decomposition whose tree is a path.”** Add “when \(0<n\).” The conversion explicitly requires that condition (L877), and it follows automatically for the nonempty graphs in Theorem 1.
3. R7’s claim that the final file **“was compiled only by the instance of Claude that finished it”** is superseded by the request’s report of two compilations. Its review-status sentence also needs updating after this review.
4. P5 says **“Nothing here is formalized.”** That status statement should be updated to identify the now-formalized Lemma 3 and Theorem 1 and retain the exclusions above.

None of these gaps changes the mathematical adequacy verdict.

**Numerical check.** I independently wrote and ran a program, without using the paper’s checking program. For vertex counts \(0\) through \(4\), it enumerated all **243 labelled partial orders** and separately enumerated parent maps. The partial orders satisfying the principal-downset chain condition were exactly the **146 rooted-forest ancestor orders**. Across these orders and all simple graphs on their vertex sets—**8,136 graph/order pairs**—the maximum independence numbers over principal downsets, leaf downsets, and arbitrary chains agreed. The final run exited successfully. These finite checks support the review; the general equivalences rest on the proofs above.

**Authorship and verification limitation.** Part of the file originated in an **OpenAI Codex draft, REQ-798**. R7 discloses the Codex draft of the alpha-treewidth part and the subsequent corrections and additions. This review should not be described as wholly independent of the system that contributed that draft. I independently checked the snapshot hashes and absence of `sorry`, `admit`, and `native_decide`; I did not independently reproduce compilation or the printed axiom dependencies.
