# ANS-1020 — Lean fidelity review of report 175

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the published file `QuadTranspose.lean` of [AMR-2026-175](../papers/quad-array-transposes/lean/README.md) and about an earlier README of the Lean folder; lines of `paper.md` refer to the first draft of version 1 of the paper. The condition that it asks for in line 27 of the README was added, and the review status there was updated; this was not reviewed again. In this copy the request number in the title is replaced. Apart from this, this note and a newline at the end of the file, nothing was changed. SHA-256 of the original report: `8db17c0e6c0ed45b68edc70377e69a22a4a254161299c1ebe90e8af7af6308ce`.

**Overall verdict — ADEQUATE.** All requested Lean definitions and results faithfully express the report on their intended domains. Figure 1 supplies a non-trivial witness for the array, unordered-array and parameter forms of Corollary 2. I found one **INADEQUATE** sentence in the README about the lower bound on \(e\). The Lean proof derives that bound with the required divisibility hypothesis.

I reviewed `QuadTranspose.lean` with SHA-256 `4b1423186ab40fc71027e795916ef29f43665e97db529882177f72130a3e82c9` and the accompanying `README.md`. Both hashes match `SHA256SUMS`. This was a static fidelity review. Compilation and the output of `#print axioms` belong to the separate compilation check.

Line references below use **L** for `QuadTranspose.lean`, **R** for `README.md`, **P** for the frozen report’s `paper.md`, and **S** for the local text extraction `2512.08681.txt` of [Gordeev and Öhman, *Resolvable Triple Arrays*, arXiv:2512.08681v2](https://arxiv.org/abs/2512.08681v2).

## Definitions

| Item | Verdict | Line references and finding |
|---|---|---|
| Triple array | **ADEQUATE** | L126, 140–152, R20–22, P15, S180–195, Definition 2.5. Injectivity along each row and each column enforces binarity. Replication counts cells for every symbol of \(V\). The three intersection sizes are separately constant, with distinct indices required for RR and CC. |
| Unordered triple array | **ADEQUATE** | L128–134, R24, S234–243, Definition 3.1. The indexed sets have sizes \(c\) and \(r\). A single \(e\) governs both incidence counts for every symbol. Distinctness concerns indices, so equal sets at different indices are permitted. |
| Quad array, ordered and unordered | **ADEQUATE** | L136–138, 154–156, R23–24, P21–25, S602–609, Definition 5.8. Each predicate requires the corresponding triple array and one common intersection size for all \(i\ne s\) and all \(j\). Neither imposes the transposed condition. Natural-number witnesses suffice for cardinalities, including vacuous families where zero is available. |
| Admissible triple and quad parameters | **ADEQUATE** | L15–23, R17–18, P15–25, S208–226, 458–464, 608–609. The three divisibilities have the correct factors. Quad admissibility adds exactly \((r-1)\mid e(e-1)\). The first divisibility makes \(e=rc/v\) exact for \(v>0\). The orientation matters only in the added condition. |
| Non-trivial and trivial | **ADEQUATE** | L25–26, 243–254, 336–337, R19, P15, 45, S190–195. `Nontrivial` uses both strict inequalities. For a positive-dimensional triple array, set sizes give \(v\ge\max(r,c)\), and \(rc=ve\) with \(e>0\) gives \(v\le rc\). Thus its negation picks out exactly \(v=r\), \(v=c\) or \(v=rc\). |
| Transpose and passage to unordered arrays | **ADEQUATE** | L181–186, 275–328, 331–333, R25, P39–45, S252–255. Matrix transposition exchanges the indices. Swapping \(R,C\) exchanges the two indexed families. Row injectivity makes projection from occurrences of a symbol to rows containing it bijective. Applying this to the transpose gives the column count with the same replication number. |

## Results

| Item | Verdict | Line references and finding |
|---|---|---|
| `theorem_1` | **ADEQUATE** | L29–92, R33, 45–46, P37, 49–63. The five hypotheses are exactly the two bounds and three divisibilities. Positivity follows from the bounds. The proof splits \(e=ab\) with \(a=\gcd(e,r)\), derives \(b\mid c\), and applies `factor_lt` in opposite orders to obtain \(a<b\) and \(b<a\). |
| `corollary_2` | **ADEQUATE** | L94–121, R34, P39–43. The conclusion excludes simultaneous admissibility of \((r,c,v)\) and \((c,r,v)\). The proof derives a common integer \(e\) from \(rc=ve\), proves \(1<e<\min(r,c)\), and uses both oriented quad divisibilities. |
| Double counting and admissibility | **ADEQUATE** | L158–179, 188–231, R40, 47, 55, P25, S208–224, 458–464. `sum_card_inter` counts incidences. `params` gives \(rc=ve\) and \(r\lambda_{rc}=re\), hence \(\lambda_{rc}=e\). For fixed \(i\), `card_pairs` counts \((s,x)\) with \(s\ne i\) and \(x\in R_i\cap R_s\cap S\). Taking \(S=V\) gives the RR condition and swapping gives CC. Taking \(S=C_j\) gives \((r-1)\lambda_{rrc}=e(e-1)\), equivalent to the report’s count for \(r\ge2\). |
| `corollary_2_unordered` | **ADEQUATE** | L233–240, R36, P43. The conclusion denies the quad property for the exchanged families. Both admissibility statements follow from the actual arrays. |
| `corollary_2_array` | **ADEQUATE** | L319–333, R35, P39–43. The conclusion is `¬ IsQuadArray T.transpose` for the given non-trivial quad array. The transpose’s RRC condition applies to the original columns and a row. |
| `remark_3_unordered` and `remark_3` | **ADEQUATE** | L242–271, 335–346, R37–38, P45. The unordered lemma handles \(v=rc,c,r\) with respective RRC witnesses \(0,r,\lambda_{rr}\). Applying it in both orientations and using Corollary 2 proves the ordered equivalence. Positive dimensions extend the report’s \(r,c\ge2\) to singleton dimensions, where a missing pair of distinct indices makes the corresponding condition vacuous as expected. |
| `remark_4` | **ADEQUATE** | L352–353, R39, P65. The existential statement retains every hypothesis except \(e\mid rc\). Its explicit witness \((7,4,3)\) has \(6\mid6\), \(3\mid6\) and \(3\nmid28\). The last fact also follows from `theorem_1` and the retained conditions. |
| `figure1_quad` | **ADEQUATE** | L355–362, R41, 50, P73, S256–276. The theorem asserts both non-triviality and the full quad predicate for the displayed matrix. The witnesses are \(e=3\) and \((\lambda_{rc},\lambda_{rr},\lambda_{cc},\lambda_{rrc})=(3,6,1,2)\). The negative transpose conclusion follows immediately from `corollary_2_array`. |

## Independent numerical check and non-vacuity

**Numerical — all 36 cells of Figure 1.** I read the four rows from S258–261 and compared every entry with L357 after subtracting one from each source symbol. All entries matched. Each row contained nine distinct symbols, each column four, and each of the twelve symbols occurred three times.

| Intersection | Cases checked | Common symbols |
|---|---:|---|
| Row and column | 36 | 3 in all 36 |
| Two distinct rows | 6 | 6 in all 6 |
| Two distinct columns | 36 | 1 in all 36 |
| Two distinct rows and a column | 54 | 2 in all 54 |
| Two distinct columns and a row | 144 | 0 in 36 and 1 in 108 |

Using the source’s one-based labels, \(R_1\cap C_1\cap C_2=\varnothing\) while \(R_1\cap C_1\cap C_3=\{6\}\). This directly witnesses the failure of RRC after transposition. Also \(9<12<36\), and the two orientations require respectively \(3\mid6\) and \(8\mid6\). The first holds and the second fails. The definitions therefore admit a genuine non-trivial example in one orientation.

## README qualification

**INADEQUATE — R27, final sentence.** The claim that non-trivial parameters alone force \(e\ge2\) omits \(v\mid rc\). For \((r,c,v)=(2,3,5)\), L26 gives \(3<5<6\), while Lean’s natural quotient is \(6/5=1\). L17 excludes this example from `AdmissibleTriple`, and L98–109 correctly uses exact replication to prove \(e>1\).

A precise replacement is “If `Nontrivial r c v` holds and \(v\mid rc\), then \(r,c,e\ge2\).” For singleton dimensions, L16–23 use divisibility by zero under Lean’s convention. The quotient interpretation of R18 requires \(r>1\). The proof of Remark 3 handles singleton dimensions directly through intersections, so this boundary convention causes no gap in the requested results.
