# ANS-997 — Lean fidelity review of AMR-2026-096, Theorem 2

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the first version of the Lean file of [AMR-2026-096](../papers/grundy-packing-well-covered-trees/lean/README.md). The published file contains that version unchanged, except that further theorems (lines 1074–2208) and commands at the end that print their axioms are added; these are the subject of [ANS-1005](ANS-1005-codex-lean-fidelity-096b.md) and [ANS-1010](ANS-1010-codex-lean-fidelity-096c.md). Lines of the README of the Lean folder refer to its first version, and lines of `paper.md` to version 1 of the paper. The copy named `pub096` is an earlier draft; the review uses the published text. The review status in the README was updated afterwards. In this copy the request number in the title is replaced. Apart from this, this note and a newline at the end of the file, nothing was changed. SHA-256 of the original report: `b939f87aef8293405551becd1b143e52ae1eb20aebdd5aab65283c7fda00e3b7`.

**Overall verdict — ADEQUATE.** The Lean statements express the claimed strict inequality for every finite tree with at least three vertices, prove that every finite corona is well-covered, and give a connected counterexample to the second question of Problem 6.3. I found no vacuous hypothesis or trivialising definition in these results.

**Version check.** `GrundyPacking.lean` matches the requested SHA-256 prefix `bac62e0a`. The `paper.md` in `pub096` has prefix `8edf2a89`. I used the public `discrete-notes` copy matching the requested `6ea13839` for all report line references. This matters for the README review because the matching version places the additional graph results in Section 5 and the computations in Section 6. I reviewed the source without compiling. Compilation and the resulting axiom lists are outside this review.

## Definitions and attainment

The reference points are the report, lines 13–17, and Gözüpek and Peterin, [§1, Algorithm 1 and §3 of arXiv:2409.00697v2](https://arxiv.org/html/2409.00697v2#S2).

| Item | Verdict | Lean lines | Fidelity finding |
|---|---|---:|---|
| Packing colouring | **ADEQUATE** | 19–21 | Colours are positive. For distinct vertices of the same colour \(i\), the strict inequality \(i<d(u,v)\) is required. `edist` allows infinite distance between components. Colour 0 cannot occur in a full packing colouring. |
| \(\chi_\rho\) and its minimum | **ADEQUATE** | 23–24, 166–172 | The infimum ranges over bounds \(k\) on all colours of a packing colouring. An injection into \(1,\ldots,|V|\) makes the set nonempty. `Nat.sInf_mem` supplies a colouring at the least bound. On a nonempty finite graph its largest colour must equal that bound, since a smaller largest colour would itself be admissible. |
| Greedy step and vertex order | **ADEQUATE** | 26–35, 67–75 | `greedy` starts at zero and updates one vertex at a time. `nextColor` takes the least positive \(i\) for which all vertices already carrying \(i\) are farther than \(i\). `Nodup` and full coverage in `gammaRho` ensure each vertex is processed exactly once. |
| Grundy packing colourings and partial orders | **ADEQUATE** | 77–136, 149–164, 260–278 | `exists_order` requires positive equal-colour classes to satisfy packing and each smaller positive colour \(\ell\) to have a witness within distance \(\ell\). Removing a highest-coloured vertex and appending it after the induction step realises the prescribed colouring. `le_gammaRho` appends all remaining vertices, preserving the witnessed colour. `le_gammaRho_corona` supplies colour 1 on the attached leaves. |
| \(\Gamma_\rho\) and its maximum | **ADEQUATE** | 33–35, 138–147, 174–179 | The supremum ranges over colours actually assigned to vertices in complete orders. Every such list has length \(|V|\), so the set of outputs is finite. On a nonempty finite graph, `univ.toList` and a vertex witness nonemptiness. `Nat.sSup_mem` gives an order and vertex attaining the supremum. |
| Corona \(H\circ K_1\) | **ADEQUATE** | 42–58, 213–259 | The left copy induces \(H\). Each right vertex is adjacent exactly to its matching left vertex. There are no right–right edges. The distance lemmas give the bounds needed for original vertices, mixed pairs and distinct leaves, with connectedness where `H.dist` is used. |
| Well-covered | **ADEQUATE** | 37–40, 676–677, 1015–1045 | `Maximal` uses inclusion on independent finsets. On a finite vertex type these represent every independent set, and the definition compares the cardinalities of every pair of inclusion-maximal independent sets. This agrees with [GP, §6](https://arxiv.org/html/2409.00697v2#S6). |

**Why the greedy maximum counts colours correctly.** After \(t\) steps of a vertex order, at most \(t\) positive colours have occurred. Some colour in \(1,\ldots,t+1\) is unused and hence available. Thus `nextColor` always has a candidate and agrees with the finite array in Algorithm 1. Each chosen colour preserves packing against all earlier assignments. If a vertex receives \(i\), every positive \(j<i\) was blocked by an earlier vertex of colour \(j\) within distance \(j\). Earlier assignments persist, so the final colours have no gaps. Consequently the largest label equals the number of colours used. These observations justify the definitions directly. The file proves the realisation direction needed for its lower bounds and gives no separate general theorem stating that every complete greedy run is a packing colouring.

**Boundary cases.** On the empty graph, the least feasible bound is 0 and the set of vertex outputs is empty, giving `sSup ∅ = 0` in \(\mathbb N\). `gammaRho_spec` correctly requires a vertex. The finite hypotheses on the results also matter for the finset formulation of well-coveredness and for the extrema. All three requested conclusions have the relevant hypotheses.

## Theorems

| Item | Verdict | Lean lines | Fidelity finding |
|---|---|---:|---|
| `theorem_2` | **ADEQUATE** | 676–677, 969–1012 | The assumptions are `H.IsTree` and \(3\le\mathrm{Fintype.card}\,V\). The conclusion is exactly \(\chi_\rho(H\circ K_1)<\Gamma_\rho(H\circ K_1)\), as in the report, line 25. The case split includes stars. `DecidableEq` supports the updates and can be supplied classically on any finite vertex type. |
| `isWellCovered_corona` | **ADEQUATE** | 1014–1045 | For arbitrary finite \(H\), projection onto \(V\) is a bijection from each maximal independent set of the corona. Adjacency excludes taking both members of a pair. If the original vertex is absent, its leaf can be inserted, so maximality forces the leaf to be present. Every such set has size \(|V|\), as claimed in the report, line 15. |
| `not_forall_wellCovered` | **ADEQUATE** | 1047–1070 | The witness is \(P_3\circ K_1\). Lines 1051–1058 establish connectivity, lines 1059–1067 establish that the base is a tree, and lines 1068–1070 combine the strict inequality and well-coveredness. A connected counterexample refutes the universal equality for all well-covered graphs. The diameter-two condition belongs to Corollary 6.2, while the second question in Problem 6.3 asks about all well-covered graphs. [GP, §6, Problem 6.3](https://arxiv.org/html/2409.00697v2#S6) |

### Theorem 2 proof correspondence — ADEQUATE

- **Upper bound and small case.** `Col` restricts the auxiliary colouring to the chosen side and excludes 3 (lines 363–369). `chiRho_le` extends it to the corona (lines 376–422). `four_le_gammaRho` constructs a greedy lower bound from a vertex and two neighbours (lines 679–732). Together these handle the least allowed bound 3 and the star case (lines 973–984 and 989–1012). This covers the report’s \(q=2\) case because \(S_3=\{2\}\).
- **Critical set and lower bound.** The least feasible bound exists by an injective colouring (lines 735–757 and 975–981). If it is \(Q+1>3\), minimality supplies infeasibility at \(Q\) (lines 985–987). `main_step` derives the critical set and its deletion colourings (lines 760–788). Least total colour sum forces every available smaller colour to be blocked, and infeasibility forces the blockers at the deleted vertex (lines 424–488). `finish` constructs the colour-3 class and the last two colours, then applies the greedy realisation result (lines 526–652). This gives \(\chi_\rho\le Q+1<Q+2\le\Gamma_\rho\).
- **Choice of vertices and cases.** The farthest pair in \(R\) replaces the spanning subtree in the report (lines 789–818, 881–906). The all-neighbours case and the remaining branches use `case_one`, a colour exchange, or `finish` directly (lines 491–523, 655–670, 819–880, 908–967). The hypotheses of `main_step` are discharged inside `theorem_2`. The theorem requires no auxiliary colouring, prescribed order or non-star assumption from the caller.

## README accuracy

| Item | Verdict | References and finding |
|---|---|---|
| Definitions and principal results | **ADEQUATE** | README lines 11–33 agree with Lean lines 19–58, 138–179 and 969–1070. The README correctly qualifies attainment of the greedy maximum by nonemptiness. |
| Proof outline | **ADEQUATE** | README lines 35–56 accurately describe the proof steps and the changes to the report’s argument. At line 51, `exists_order` proves existence of a suitable order. Its statement at Lean lines 78–81 does not explicitly assert sortedness. The induction at lines 90–117 removes a maximum and appends it last, which supports the stated construction. |
| Theorem 1 values and unboundedness | **ADEQUATE** | README lines 47 and 56 correctly exclude the exact values and unbounded gap in report lines 19–21. Lean lines 680–732 and 989–1012 give the bounds needed for strict inequality. Lines 1048–1070 use \(P_3\circ K_1\) without proving both exact values. |
| Corollary 3, Proposition 4 and Lemma 7 | **ADEQUATE** | README line 47 correctly excludes the classifications, complete and diameter-two formulas, and tree characterisation in report lines 27–29 and 116–122. Lean lines 1015–1045 establish the well-coveredness direction for coronas. |
| Section 5 and computations | **ADEQUATE** | README line 47 matches the hash-identified report, lines 124–163 and 164–173. Section 5 contains Theorem 8, Lemma 9 and Propositions 10–11. Section 6 contains the computations. Neither group is formalised in this file. |

**Verification limits.** README line 5 agrees with the source scan for `sorry` and `native_decide`. Lean lines 1076–1080 request five axiom reports. Their actual output, the build and the performance figures in README lines 58–69 remain unverified in this source-only review. README line 7 records the review status before this round and will need updating if presented as current.

## Independent numerical check

I enumerated the coronas of \(P_n\) for \(n=1,2,3\) directly from their edges. I computed shortest paths, tested every map into \(1,\ldots,k\) through the first feasible \(k\), ran first-fit on every permutation, and tested every vertex subset for independence and inclusion-maximality.

| Base | Valid maps by successive \(k\), starting at 1 | Greedy maximum and number of orders | Maximal independent sets |
|---|---|---|---|
| \(P_1\) | 0, 2 | 2 in both orders | 2 of size 1 |
| \(P_2\) | 0, 0, 8 | 3 in all 24 orders | 3 of size 2 |
| \(P_3\) | 0, 0, 5 | 3 in 312 orders, 4 in 408 orders | 5 of size 3 |

The \(P_3\) calculation independently confirms the witness. The two smaller paths show that dropping the three-vertex threshold would make the strict inequality false.
