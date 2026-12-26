# ANS-756 — Fidelity review of AMR-2026-083

**Formalization: ADEQUATE. Paper’s formalization-status and literature wording: NEEDS FIX.**

The four requested Lean theorems faithfully express the paper’s Theorem and Corollary. I found no missing hypothesis, unintended vacuity, or discrepancy concerning indexing, displacement bounds, identity output, or wires outside the network.

**Scope.** This is a review of definitions and theorem statements. As requested, I did not run Lean. The reported successful compilation and standard-axiom dependencies were supplied with the request and were not independently rechecked.

The inspected `Comparators.lean` has SHA-256:

```text
3495dc4f4c10995c2d9857e8129e1f55319421baa8db6ba21fc188f8d942317e
```

Below, **L** denotes line numbers in that frozen Lean file, **P** denotes line numbers in the supplied `paper.md`, and **A736** denotes the earlier answer.

**PROVED — Definitions and interpretation: ADEQUATE / CORRECT.**

| Item | References | Fidelity finding |
|---|---|---|
| Networks and size | L15–17; P13 | A network is a finite list of comparators. Its length counts every occurrence, including repeated comparators, exactly as required. |
| Comparator execution | L19–25; P13 | `step (a,b)` places the minimum at `a` and maximum at `b`. `run` executes the list from left to right. |
| Standard validity | L27–28 | `a < b ∧ b < n` puts both endpoints among `0,…,n−1` and gives the paper’s standard orientation. |
| Displaced inputs | L141–145, L325–330; P17 | `moveLeft x z` moves value `z` to position `x`, shifting intervening values right. `moveRight x z` moves value `x` to position `z`, shifting intervening values left. Together with identity, these are precisely the specified insertion permutations. |
| Transposed inputs | L436–437, L485–489; P18 | `transposition x z` exchanges the endpoint values and fixes every other position. Identity is explicitly included. |
| “At most d” | L326, L486; P15–18 | Both predicates use `z-x ≤ d`, not equality. The condition `x < z` makes natural-number subtraction ordinary endpoint distance. |
| Union | L1317–1318; P26 | `RepairsUnion` requires repair of every input satisfying `Displaced ∨ Transposed`, exactly the union of the classes. |
| Either orientation | L1794–1797; P26 | `ValidAny` permits either endpoint order, requires distinct endpoints, and bounds both endpoints by `n`. Reversed comparators have the intended action. |
| Claimed minimum | L1320–1321; P23 | `claimedSize` is exactly \(n-1\), \(n-1+\lfloor(n-1)/2\rfloor\), or \(2n-3\), according to the three cases. Natural-number division supplies the floor. |

The indexing conversion is
\[
\text{paper wire/value }j\quad\longleftrightarrow\quad
\text{Lean wire/value }j-1.
\]
It preserves endpoint distances, insertion operations, transpositions, and comparator counts. In particular, the paper’s even-numbered adjacent edges become odd zero-based edge indices: `parityNetwork = layer n 1 ++ layer n 0 ++ layer n 1` (L568–569, L671) correctly represents its \(E,O,E\) construction.

**PROVED — Identity output and outside wires: ADEQUATE / CORRECT.**

The requirement `run cs v = id` is global equality of functions \(\mathbb N\to\mathbb N\). It does not impose an unintended additional sorting requirement:

- Every `Displaced` or `Transposed` input fixes all indices \(i\ge n\), directly from its definition.
- Valid standard networks leave those indices unchanged; this is explicitly proved by `run_outside` (L1306–1315).
- For `ValidAny`, the same fact follows directly from `step`, since both endpoints are below \(n\).

Thus global identity output is equivalent to the paper’s identity output on its finite wires.

The input predicates are not missing a permutation hypothesis. The insertion maps are explicit permutations, with bijectivity proved at L1280–1293; transpositions are permutations by their definition. Identity is included in every class. Consequently, the identity-preservation hypothesis needed for the reversed-comparator reduction is available rather than silently assumed; see L1857–1859 and L1873–1874.

**PROVED — Main theorem statements: ADEQUATE / CORRECT.**

`main_theorem` (L1884–1890) gives three separate `IsLeast` assertions for networks repairing:

1. `Displaced`;
2. `Transposed`;
3. their union.

`IsLeast` asserts both that the claimed size is attained and that every qualifying size is at least that large. These are exact minima, not merely lower bounds or infima.

`main_theorem_any_direction` (L1902–1908) repeats all three assertions with `ValidAny`. This faithfully expresses P26.

Both statements assume \(n\ge2\) and \(d\ge1\). They omit the paper’s restriction \(d\le n-1\), but this is a harmless strengthening: no displacement within \(n\) wires exceeds \(n-1\). The small cases also agree:

- \(n=2\): every branch applicable to positive \(d\) gives size \(1\).
- \(n=3\): the \(d=2\) and \(d\ge3\) expressions both give size \(3\).

Although `claimedSize n 0` takes its final branch, neither main theorem asserts optimality at \(d=0\). There is no zero-displacement defect.

**PROVED — Corollary statements: ADEQUATE / CORRECT.**

`corollary_class` (L1922–1925) correctly assumes
```lean
(∀ v, Displaced n 3 v → P v) ∨
(∀ v, Transposed n 3 v → P v)
```
and requires the network to repair every member of `P`. This is precisely containment of either complete input class. It does not weaken containment to a condition on selected inputs.

Allowing `P` to be an arbitrary predicate on states is more general than the paper’s formulation for permutation classes. Every finite permutation class can be represented this way by extending its members by identity outside the finite wires.

`corollary_bounded` (L1932–1935) correctly represents bounded-displacement permutations:

- `Equiv.Perm ℕ` supplies bijectivity.
- `∀ i, n ≤ i → p i = i` restricts the permutation to the finite wires. Injectivity then also prevents an inside value from moving outside.
- `p i ≤ i+d ∧ i ≤ p i+d` is exactly \(|p(i)-i|\le d\).
- For outside indices, this inequality is automatic because those indices are fixed.

Neither corollary assumes \(n\ge4\). Again, this is a valid strengthening, not a missing hypothesis: the lower bound remains correct for \(n=2,3\), and natural subtraction makes it zero for \(n=0,1\).

**NEEDS FIX — Paper’s description of formalization.**

P5 says **“Nothing here is formalized.”** P122 says **“Nothing in this report has been checked in a proof assistant.”** These statements must be updated when this formalization is incorporated.

Suggested replacement:

> The Theorem and Corollary have been formalized in Lean for finite permutations, represented by natural-number states with zero-based indexing and identity outside the finite wires. The formalization includes standard comparators and comparators in either orientation. Extensions to arbitrary ordered values with ties, and the interpretation in terms of changing one value in a sorted sequence, are not explicitly formalized. The computational experiments and literature claims are separate from the formal proofs.

In particular:

- **The general correction-network interpretation at P28 is not explicitly formalized.** The file does not define changing one value of an arbitrary sorted sequence or prove the corresponding rank-reduction equivalence, including ties.
- **An arbitrary ordered value type is not formalized.** `State` is specifically `ℕ → ℕ`. The natural-valued monotone-map and threshold results at L395–432 do not themselves state that general extension.
- **Depth claims are not formalized.** The file models sequential comparator lists and their sizes, without a depth or parallel-layer scheduling theory.
- **The experiments, search completeness, citations, and novelty discussion are not formalized.**

Conversely, the earlier omissions listed in A736 L161–165 must **not** be carried forward as current omissions: the completed file now includes the full \(d\ge3\) lower bound, reversed-comparator reduction, and both corollaries. The correction-network/general-values limitation in A736 L166 remains applicable.

**ADEQUATE / CORRECT — Yao–Yao attribution in ANS-736.**

A736 L172 is supported by the report’s indexed text. The February 1979 technical report explicitly defines the same forward/backward adjacent network on printed p. 6. The discussion before Lemma 5 on printed p. 8 states its repair property for binary vectors differing from sorted order by a transposition. Lemma 5 proves a stronger Hamming-distance reduction property. [Technical report, p. 6](https://ftpmirror.your.org/pub/misc/bitsavers/pdf/stanford/Stanford_CS_TR_Collection_2025-12-12/OCR/CS-TR-79-721-ocr.pdf#page=10), [p. 8](https://ftpmirror.your.org/pub/misc/bitsavers/pdf/stanford/Stanford_CS_TR_Collection_2025-12-12/OCR/CS-TR-79-721-ocr.pdf#page=12).

**NEEDS FIX — P111 understates that source.** Suggested replacement:

> Yao and Yao’s 1979 technical report [YY79, Section 3, pp. 6–9] explicitly gives the same \(2n-3\)-comparator two-sweep network used in Section 4 and establishes its binary transposition-repair property. Via the threshold reduction, this supplies the present unrestricted-displacement upper construction. These passages do not establish the bounded-displacement minimum-size formula or its lower bounds.

Add a separate reference for **STAN-CS-79-721, February 1979**, alongside the existing 1985 journal reference. Do not attribute uninspected journal-body wording to the report.

**Evidence limitation.** Direct PDF opens failed in this review. The attribution above was checked against indexed extracted report passages, not a complete visual inspection. Targeted searches were conducted on 2026-12-26 for the report number, title, explicit network, and Lemma 5. No broader novelty finding is claimed.

**NUMERICAL — Independent semantic checks.**

The independent script `check_fidelity.py` completed with all assertions passing:

| Check | Range | Cases |
|---|---|---:|
| Literal Lean input formulas versus independently generated insertion/transposition classes, including outside wires | \(0\le n\le9,\ 0\le d\le n+2\) | 75 parameter pairs |
| Explicit upper constructions and their stated lengths | \(2\le n\le9,\ 1\le d\le n+2\) | 60 parameter pairs |
| Absolute displacement versus the two Lean inequalities | All permutations for \(0\le n\le7,\ 0\le d\le n+1\) | 52,147 cases |

These checks support the semantic interpretation; they are not minimum-size proofs or Lean compilation checks. No conjecture is introduced.

---

*Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the file `lean/Comparators.lean`, which is published unchanged in version 2 of [AMR-2026-083](../papers/comparator-networks-one-displaced-element/paper.md), and about the text of version 1; the line numbers P refer to version 1. After the report the two passages marked NEEDS FIX were changed: the paper describes what is in Lean and what is not (Section 8), and it credits the technical report of 1979 (Section 6). Claude read pp. 6–9 of a scan of that report for this change. The changes of the text were not reviewed again. The script of the review is not included. In this copy the request number in the title is replaced and a link to a local file is replaced by the file name; nothing else was changed. SHA-256 of the original report: `8a70a88efb59162be8f76944f0cfaf64664761905a00d5cf117fd59e77f48526`.
