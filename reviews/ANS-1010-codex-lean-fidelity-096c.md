# ANS-1010 — Lean fidelity review of report 096, third snapshot

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the published file `GrundyPacking.lean` of [AMR-2026-096](../papers/grundy-packing-well-covered-trees/lean/README.md) and about an earlier README of the Lean folder; lines of `paper.md` refer to version 1 of the paper. The text that it suggests for line 76 of the README was used, and the review status there was updated; this was not reviewed again. In this copy the request number in the title is replaced. Apart from this, this note and a newline at the end of the file, nothing was changed. SHA-256 of the original report: `1de85499c4544436c98560c12cbb2f4ddaba0ca36c9c67fc9a2a78901a322301`.

**Overall verdict — ADEQUATE for all six new theorems and the README’s statement of scope.** The earlier Lean source is unchanged. I found no vacuous hypothesis or trivialising definition. **README line 76 is INADEQUATE** as a description of the report’s spanning-tree argument. The correction is given below.

## 1. Preservation of the earlier results — ADEQUATE

The SHA-256 prefixes of `GrundyPacking.lean` and the public `paper.md` match the request. Both entries in `SHA256SUMS` match the files in the third snapshot.

I reconstructed each earlier Lean file from the following lines of the third snapshot and compared the resulting bytes with the original.

| Earlier review | Lines of the third snapshot, concatenated in order | Result |
|---|---|---|
| ANS-997 | 1–1073 and 2209–2215 | **ADEQUATE** — all 1,080 lines identical |
| ANS-1005 | 1–1584 and 2209–2218 | **ADEQUATE** — all 1,594 lines identical |

This includes all earlier definitions, statements, proof bodies and axiom-report commands. The additions occupy lines 1585–2208 and 2219–2224.

## 2. New statements

Line references in this section are to `GrundyPacking.lean` and the public `paper.md`.

| Item | Verdict | Lean lines | Report lines | Fidelity finding |
|---|---|---:|---:|---|
| `theorem_1` | **ADEQUATE** | 1713–1750 | 19–21, 47 | `starGraph` has centre \(0\) on `Fin (m + 1)`, hence exactly \(m\) leaves. For every \(m\ge2\), the two conjuncts give \(\chi_\rho=3\) and \(\Gamma_\rho=m+2\) on its corona. |
| `unbounded` | **ADEQUATE** | 1752–1792 | 9, 21 | For every natural \(N\), the witness is a finite well-covered tree with \(\chi_\rho=3\) and \(\chi_\rho+N\le\Gamma_\rho\). Choosing \(m=N+2\) gives gap \(N+1\). The diameter-four assertion in the abstract is outside the conclusion. |
| `proposition_4_complete` | **ADEQUATE** | 1794–1840 | 29, 49–51 | `⊤ : SimpleGraph V` is the complete graph on the given finite vertex type. The hypothesis is \(n=|V|\ge2\), and both numbers of its corona are exactly \(n+1\). |
| `proposition_4_diameter_two` | **ADEQUATE** | 1842–1864 | 29, 49, 53 | Connectedness, all distances at most 2, and distinct nonadjacent \(p,q\) express diameter exactly 2. The witnesses imply \(n\ge3\). The conclusion gives \(\chi_\rho\le n\) and \(\Gamma_\rho=n+1\), with the intermediate strict inequality following from \(n<n+1\). |
| `theorem_8` | **ADEQUATE** | 1870–1871, 2105–2146 | 31–33, 130–140 | The finite base \(H\) is connected and satisfies \(H\ne\top\). The existence of \(r\) with \(d_H(r,v)\le6\) for every \(v\) is equivalent to radius at most 6. The strict inequality concerns the corona. |
| `theorem_8_small` | **ADEQUATE** | 2148–2205 | 33, 142 | The bound \(|V(H)|\le13\) applies to the base graph. `radius_le` derives the required centre from connectedness and the cardinality bound. The theorem retains non-completeness and applies `theorem_8`. The 14-vertex extension belongs to Proposition 11, report line 150. |

### Proof correspondence and non-vacuity

- **Corona bounds and stars — ADEQUATE.** Lines 1590–1619 show that at least one member of each original-vertex/leaf pair receives colour 1. Since greedy colours have no gaps, at most \(n\) further colours occur. Lines 1621–1635 realise \(2,\ldots,n+1\) on the original vertices when all base distances are at most 2. For the star, lines 1719–1741 use the independent set of noncentral vertices for the upper bound and a four-vertex path for the lower bound. Lines 1753–1786 establish that the corona of a tree is a tree.
- **Proposition 4 — ADEQUATE.** Under a bound of \(n\) colours, the original clique must use every colour from 1 to \(n\). The leaf attached to the vertex of colour 1 cannot use 1, and every other available colour already occurs within distance 2 of that leaf (lines 1804–1840). For diameter 2, the independent pair \(\{p,q\}\) leaves \(n-2\) original vertices for the \(n-2\) colours in \(\{2,\ldots,n\}\setminus\{3\}\) (lines 1846–1864). The extension assigns 3 to the two corresponding leaves, which are at distance 4 (lines 1662–1711).
- **Theorem 8 — ADEQUATE.** `Stage` records the packing constraints, witnesses blocking smaller colours, coverage of uncoloured vertices by earlier classes, and the restrictions at \(s\) (lines 1873–1880). Lines 2108–2146 construct the initial stage, including the case of a universal centre. Lines 1882–1949 and 2016–2103 build successive classes and strictly reduce the number of uncoloured vertices. At the last stage, lines 1952–2014 derive \(\Gamma_\rho\ge i+1\) and \(\chi_\rho\le i\) by assigning the last colour to \(s\) and using \(X_3\cup\{s\}\) as the independent set for recolouring. The caller supplies neither a greedy order nor a partial colouring.
- **Small graphs — ADEQUATE.** Lines 2151–2160 transfer a distance bound from a spanning tree to \(H\). If the tree diameter is at most 6, an endpoint suffices (lines 2161–2164). Otherwise a longest path has at most 12 edges, and the proof bounds every vertex’s distance from its midpoint by 6 (lines 2165–2201).

The definitions at lines 19–58 retain positive packing colours, strict distance constraints, complete duplicate-free greedy orders, inclusion-maximal independent sets and one attached leaf per original vertex. The new results use connectedness wherever ordinary finite graph distances enter the diameter and radius hypotheses. The distinct nonadjacent pair in Proposition 4 and \(H\ne\top\) in Theorem 8 exclude complete graphs. The finite enumeration and decidable equality instances impose no restriction on the finite graphs under review.

## 3. README additions

| README lines | Verdict | Finding |
|---|---|---|
| 3, 31–32, 35–38 | **ADEQUATE** | The overview and six new rows agree with the Lean statements, including the star parameter, the fixed value \(\chi_\rho=3\) in `unbounded`, and the 13-vertex limit in Theorem 8. |
| 57–60 | **ADEQUATE** | The upper bound, construction of the colour classes, application of Lemma 9 to the final colouring, and radius bound correspond to Lean lines 1590–1619, 1873–1949, 1951–2014, 2033–2103 and 2148–2201. |
| 63 | **ADEQUATE** | Theorem 1(a) follows by taking \(m=2\) in (b), with \(K_{1,2}\cong P_3\). The file gives no separate statement of (a) or of the diameter-four property. The forest classification, standalone Lemma 9, Propositions 10–11 and Section 6 computations are correctly excluded. See report lines 9, 19–21, 27, 122, 126, 146, 150 and 164–173. |
| 75 | **ADEQUATE** | The two finite checks at Lean lines 2028 and 2030 test all assignments of colours \(2,3\) to four positions and \(2,3,4\) to five positions. `Stage.exists_near` applies them to a shortest path at lines 2034–2083. |
| 76 | **INADEQUATE** | “The report takes a path in a spanning tree of the same radius.” Report line 142 uses only \(\operatorname{rad}(T)\ge\operatorname{rad}(H)\) for an arbitrary spanning tree. For example, \(K_4\) has radius 1 and its spanning tree \(P_4\) has radius 2. Lean lines 2163–2164 also allow an endpoint when the diameter is at most 6. |
| 5, 89–91 | **ADEQUATE** for the source and checksum claims | Lean lines 2211–2224 contain 14 `#print axioms` commands. The source scan found no `sorry`, `native_decide` or explicit axiom declaration. Both checksums match. |

**Suggested replacement for README line 76**

> *At most 13 vertices.* The report uses the fact that a spanning tree has radius at least that of the graph. The Lean proof chooses an endpoint of a longest path if the tree has diameter at most 6, and a middle vertex of that path otherwise.

README line 7 records the review status before this round. Its statement that no other AI system has reviewed the file is now out of date.

## 4. Independent numerical checks

I computed distances directly from the edges, searched for the first feasible packing bound, and explored all greedy orders, merging identical partial colourings. The search covered all **44 connected labelled simple base graphs on 1–4 vertices** and the stars with **1–4 leaves**. Every applicable equality and inequality passed.

| Base graph | \((\chi_\rho,\Gamma_\rho)\) of the corona |
|---|---:|
| \(K_{1,1}=K_2\) | \((3,3)\) |
| \(K_{1,2}\) | \((3,4)\) |
| \(K_{1,3}\) | \((3,5)\) |
| \(K_{1,4}\) | \((3,6)\) |

I also enumerated all \(2^4=16\) and \(3^5=243\) assignments in the two path checks. Neither range contained a valid full packing with the indicated colours. Direct distance calculations gave radius 6 for \(P_{13},C_{13}\) and radius 7 for \(P_{14},C_{14}\). These examples distinguish the radius implication used in `theorem_8_small` from the additional 14-vertex result.

**Verification limits.** This was a source fidelity review. As requested, I did not compile Lean. Compiler diagnostics, actual axiom dependencies, runtime and memory figures remain for the separate compilation check.
