# ANS-1005 — Lean fidelity review of AMR-2026-096, additions

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the second version of the Lean file of [AMR-2026-096](../papers/grundy-packing-well-covered-trees/lean/README.md) and about the README of that version. The published file contains that version unchanged, except that further theorems (lines 1585–2208) and six commands at the end that print their axioms are added; these are the subject of [ANS-1010](ANS-1010-codex-lean-fidelity-096c.md). In the report, lines of `paper.md` refer to version 1 of the paper. The wording that it suggests for line 50 of the README was used, and the review status there was updated; this was not reviewed again. In this copy the request number in the title is replaced. Apart from this, this note and a newline at the end of the file, nothing was changed. SHA-256 of the original report: `18101d28fbf7dd6e6492858af60d274878201a98321431b44dff39d2c66a21ed`.

**Overall verdict — ADEQUATE.** The earlier definitions and theorems are unchanged. All three additions faithfully express the requested results. I found no vacuous or trivialising definition.

I verified the SHA-256 prefixes of the earlier Lean file (`bac62e0a`), the revised file (`f1406fa6`) and the public `paper.md` (`6ea13839`). Both entries in the revised `SHA256SUMS` matched. This was a source review. I did not compile Lean or independently verify the compiler output, axiom dependencies or performance figures.

## 1. Preservation of the earlier file — ADEQUATE

A byte-for-byte comparison recovered the entire earlier file by concatenating revised `GrundyPacking.lean` lines 1–1073 and 1585–1591. The only insertions are lines 1074–1584 and the three additional `#print axioms` commands at lines 1592–1594. All earlier definitions, theorem statements and proof bodies are identical.

## 2. `chiRho_le_gammaRho` — ADEQUATE

**Lean lines 1077–1141. Report line 13.** The statement at line 1136 covers every finite simple graph, including disconnected graphs and the empty graph. It requires no nonemptiness hypothesis.

Lines 1080–1084 establish that an admissible positive color always exists by taking one greater than the sum of the current colors. Lines 1087–1130 prove that a duplicate-free list colors precisely its members and preserves the packing distance condition for positive colors. Applying this to `univ.toList` gives a packing coloring of the whole graph. Each assigned color belongs to the set defining `gammaRho` and hence is bounded by its supremum (lines 1132–1141). This supplies a witness for the bound defining `chiRho`. The argument also works when there are no vertices, since the pointwise bounds then hold automatically.

## 3. `exists_corona` — ADEQUATE

**Lean lines 1240–1451. Report lines 116–118.** Lines 1253–1254 assume exactly a finite well-covered tree with at least two vertices. They produce a finite vertex set `A`, a tree `H` on it and a graph isomorphism `corona H ≃g G`. The choice of `A` as an index set allows the retained endpoint of each matching edge to lie in either bipartition class.

- **Bipartition and matching, lines 1243–1250 and 1256–1331.** Both distance-parity classes are maximal independent sets because every vertex has a neighbor. Well-coveredness gives equal class sizes and, by maximal extension, bounds every independent set by \(|B|\). For \(S\subseteq A\), the independent set \(S\cup(B\setminus N(S))\) therefore gives \(|S|\le |N(S)|\). Hall’s theorem supplies an injection into \(B\), and equal cardinalities make it surjective.
- **Leaf condition, lines 1332–1372.** Every maximal independent set meets every matching edge by independence and cardinality. If both endpoints had other neighbors, those neighbors would be at distance three in the tree. Extending them to a maximal independent set would miss the matching edge.
- **Reconstruction, lines 1373–1451.** The proof selects one leaf per matched pair, builds a bijection and checks adjacency in both directions. It proves connectivity of the retained graph by projecting walks and acyclicity by injectivity of the retained-vertex map. The selection also works for \(K_2\), where both endpoints are leaves.

This is the well-covered-to-corona direction of Lemma 7. The unchanged `isWellCovered_corona` at lines 1014–1045 supplies the converse for coronas. The README accurately identifies the direction proved by `exists_corona`.

## 4. `corollary_3` — ADEQUATE

**Lean lines 1185–1234 and 1459–1581. Report lines 27 and 120–122.** Lines 1520–1522 state the tree part of the corollary as a biconditional under `G.IsTree` and `IsWellCovered G`. Each alternative requires an actual graph isomorphism to `SimpleGraph.pathGraph` on 1, 2 or 4 vertices. The finite enumeration and decidable equality instances impose no mathematical restriction on finite trees.

- **Forward implication, lines 1524–1577.** Connectedness supplies a vertex, so the case of at most one vertex gives \(P_1\). Otherwise `exists_corona` supplies a nonempty tree \(H\). Isomorphism invariance and `theorem_2` at line 970 exclude \(|V(H)|\ge3\). The proof constructs explicit path isomorphisms for the one- and two-vertex bases, using connectedness to establish the edge in the latter case.
- **Reverse implication, lines 1467–1516 and 1578–1581.** The proof transports equality along each isomorphism. For \(P_4\), attaining four greedy colors would force all four colors to occur exactly once. Every vertex of color greater than 1 would then have to be adjacent to the unique vertex of color 1 (lines 1143–1176). No vertex of \(P_4\) is universal. Conversely, a packing coloring with at most two colors would have to alternate along the path, repeating color 2 at distance two. Thus \(3\le\chi_\rho\le\Gamma_\rho\le3\).
- **Isomorphism invariance, lines 1185–1234.** The proof preserves extended distances, transports packing colorings, and maps the entire greedy order while preserving each assigned color. The nonempty hypothesis of `gammaRho_congr` follows from tree connectedness at line 1524.

The forest assertion at report line 122 lies outside `corollary_3`, as documented.

## 5. README additions — ADEQUATE

- **Lines 3, 32–34 and 53.** The statement table and exclusions correctly distinguish the tree part of Corollary 3, the direction of Lemma 7 proved by `exists_corona`, and the general finite-graph inequality. The forest classification remains excluded.
- **Lines 49–51.** The listed helpers match Lean lines 1087–1130, 1143–1176, 1204–1234 and 1480–1516. The isomorphism summary is accurate in the finite-tree application. For exact agreement with the standalone signature, line 50 could say “Isomorphic nonempty finite graphs have the same two numbers,” since `gammaRho_congr` explicitly requires a nonempty source.
- **Lines 63–64.** The Hall versus König distinction and the direct \(P_4\) proof agree with Lean lines 1292–1331 and 1491–1516 and report lines 118–120.
- **Lines 5 and 77–79.** There are exactly eight `#print axioms` commands at Lean lines 1587–1594. The source contains no `sorry`, `native_decide` or explicit axiom declaration. The independent compilation covers the actual output and resource claims.

## 6. Vacuity and independent checks — ADEQUATE

**Source assessment.** The definitions at Lean lines 19–58 remain substantive. `IsWellCovered` compares inclusion-maximal independent sets, and lines 1243–1250 prove maximal extensions exist. The greedy maximum ranges over complete duplicate-free orders. The new proof establishes admissibility of each greedy step and uses genuine packing constraints. The classification requires graph isomorphisms and derives the corona structure from the stated hypotheses.

**Numerical cross-check.** I independently enumerated all 76 labeled simple graphs on 0–4 vertices and verified \(\chi_\rho\le\Gamma_\rho\) by searching packing colorings and enumerating all greedy orders. I also enumerated all 1,442 labeled trees on 1–6 vertices by Prüfer sequences and tested well-coveredness by enumerating maximal independent sets. For every well-covered tree of order at least two, the leaf edges covered all vertices in disjoint pairs. The well-covered trees gave the following results.

| Vertices | Well-covered labeled trees | \((\chi_\rho,\Gamma_\rho)\) |
|---:|---:|---:|
| 1 | 1 | (1, 1) |
| 2 | 1 | (2, 2) |
| 3 | 0 | — |
| 4 | 12 | (3, 3) |
| 5 | 0 | — |
| 6 | 360 | (3, 4) |

All equality cases in this range were precisely the labeled copies of \(P_1,P_2,P_4\).
