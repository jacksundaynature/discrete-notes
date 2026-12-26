# ANS-787: Adversarial audit of six published reports

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the published texts of AMR-2026-037, AMR-2026-052, AMR-2026-068, AMR-2026-070, AMR-2026-078 and AMR-2026-082 before the corrections of 2026-12-26; the line numbers refer to these texts. The two corrections for [AMR-2026-068](../papers/common-quartets-caterpillars-and-a-tree/paper.md) and the one for [AMR-2026-037](../papers/goddard-bar-packings/paper.md) are made, and [AMR-2026-020](../papers/maximal-bar-packings/paper.md) now names the repository on trominoes that the report found. The programs of the reviewer are not included. In this copy the request number in the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `716e5b0bd844ef31d7d3d36736bf0d68d7510eaaffc7f85e8c1e96fd72e425d6`.

**Audit date:** 2026-12-26 JST.

**Result:** I found no false main theorem. I found two definite textual errors and one minor boundary-case omission. The latter is readily repairable. None invalidates a principal result.

This is not a blanket certification: some large computer-assisted conclusions were not independently recomputed in this audit. Those limitations are identified below.

## Findings ordered by severity

| Finding | Location | Verdict | Effect |
|---|---|---|---|
| An explicit rooted tree has unmatched parentheses | AMR-2026-068, `paper.md:97` | **WRONG display** | The printed witness is malformed. The repaired witness passes an independent exhaustive quartet check. |
| The rooting instruction omits the permitted singleton case | AMR-2026-068, `paper.md:147` | **GAP in exposition, repaired below** | No change to the theorem or bound. |
| “All programs … [use] integers or exact fractions only” is literally false | AMR-2026-037, `paper.md:315` | **WRONG description** | Floating-point operations occur in example generation and diagnostics. The proof-critical comparisons remain exact. |

**No error found:** AMR-2026-052, AMR-2026-070, AMR-2026-078 and AMR-2026-082.

A recent repository concerning trominoes was also found during the literature search. It overlaps the \(m=3\) counterexample discussion, but does not contain AMR-2026-037’s main theorem.

## Scope and evidence labels

- **PROVED:** a mathematical argument has been checked or supplied here. Where a theorem depends on finite computation, that dependency is stated.
- **COMPUTED:** an executed calculation, with its actual range.
- **CONJECTURED:** an unproved generalization or heuristic conclusion.

No earlier review file was read or used as evidence. Independent initial tests were written from definitions before opening the corresponding report programs. Repository files were not changed. Programs and scratch files were written only in the designated working folder. No answer file was written.

Computations were serialized through a common exclusive lock. No Lean process was run. The large SAT/LRAT verifications for AMR-2026-068 and the full strip-potential computations for AMR-2026-070 were not repeated.

Unless otherwise indicated, line references below refer to the named report’s `paper.md`.

# 1. AMR-2026-037 — Goddard bar packings

**Verdict: no mathematical error found in Theorems A or B. One minor false description of the programs was found.**

## Main theorem, with quantifiers

For every integer \(m\ge4\):

1. There exists a periodic maximal packing of \(\mathbb Z^2\) by pairwise disjoint horizontal or vertical bars of \(m\) consecutive cells, with covered-cell density
   \[
   d_m=\frac{2m}{m^2+1}.
   \]

2. For every maximal packing \(P\), every pair of integers \(r,c\), and every integer \(N\ge0\), the number \(X\) of covered cells in
   \[
   \{r,\ldots,r+N-1\}\times\{c,\ldots,c+N-1\}
   \]
   satisfies
   \[
   X\ge d_mN^2-2864N.
   \]

Thus every maximal packing, including one without an ordinary density limit, has lower density at least \(d_m\), and the minimum is attained periodically.

The exact value \(24/41\) for \(m=3\) is imported from AMR-2026-020; it is not proved anew here.

## Independent exact tests

The independent programs are:

```text
audit037/independent.py
audit037/windows.py
audit037/boundaries.py
```

They enumerate legal transitions and labelled windows from their definitions, rather than importing the author’s enumerators.

**COMPUTED — transition certificates:**

| \(m\) | Legal steps | Zero scores | Minimum score |
|---:|---:|---:|---:|
| 5 | 42,591 | 485 | 0 |
| 6 | 55,544 | 598 | 0 |
| 7 | 71,725 | 772 | 0 |
| 8 | 91,536 | 985 | 0 |
| 9 | 115,379 | 1,241 | 0 |
| 10 | 143,656 | 1,544 | 0 |
| 11 | 176,769 | 1,898 | 0 |
| 12 | 215,120 | 2,307 | 0 |
| 14 | 309,144 | 3,306 | 0 |
| 16 | 428,944 | 4,573 | 0 |

All **258,437** shrinking comparisons from \(m=11\) to \(m=10\) were nonnegative. Their minimum was zero; 7,091 attained zero.

The independently expanded certificate had 5,324 initial patterns, 41,216 symmetry images and 3,267 state types. Symmetry assignments were consistent. The exact maxima gave
\[
11+\frac{2(a+b)}{3D}
=\frac{343562137}{120000}<2864.
\]

**COMPUTED — separate window certificates:**

| \(m\) | Legal windows | Zero scores | Minimum score | Boundary constant |
|---:|---:|---:|---:|---:|
| 4 | 154,039 | 2,021 | 0 | \(239597/1020<235\) |
| 5 | 2,137,010 | 16,436 | 0 | \(22049711/8125<2714\) |

Additional tests included:

- The explicit periodic construction for every \(2\le m\le30\), checking disjointness and every possible window.
- Exhaustive packings on the quotient \(c+mr\bmod(m^2+1)\), for \(m=2,3,4\). The minimum covered-cell counts were respectively \(4,6,8\), on quotients of sizes \(5,10,17\). These are minima on those particular quotients.
- The finite-square inequality on selected constructions, including \(N=0,1,m-1,m,2m,10000,100000\), with translated corners.
- Lemma 7 on 756 squares from four maximal packings for each \(4\le m\le12\). The largest normalized error was exactly \(7/2\), below the asserted bound 14.

## Proof audit

| Claim and lines | Verdict | Derivation and boundary checks |
|---|---|---|
| Theorem A(a), 37–43 | **CORRECT — PROVED** | The covered residue sets are disjoint and identify unique bar anchors. Horizontal empty runs have length at most \(m-1\). Multiplication by \(-m\) transfers the same verification to the vertical direction. |
| Proposition 1, 49–58 | **CORRECT — PROVED** | Counting empty cells twice gives \(2(C-mn)=M\rho-\delta\). Counting right/down incidences gives \(\rho=(m+1)n-c\). Substitution yields \(T=(m^2+1)n-2C\). Quotient incidences must retain multiplicity, including contacts with translated copies; the argument does. |
| Lemma 2, 68–74 | **CORRECT — PROVED** | A connected component with \(v\ge2\) has at least \(v-1\) positive-weight edges. Equality requires precisely the stated tree and contact conditions. An isolated long side must have an end contact, excluding equality at \(v=1\). |
| Bad chains and Proposition 3, 76–86 | **CORRECT — PROVED** | At most two disjoint length-\(m\) intervals meet a given long side. Equality components are therefore paths, and weight-one overlaps give the stated bad chains. Summing the component identity gives Proposition 3. |
| Corollary 4, 88–90 | **CORRECT — PROVED** | Each bar has two long sides requiring contact; a contact serves at most two sides. Thus \(c\ge n\), giving the stated weaker density bound. Boundary terms are \(O(N)\) for fixed \(m\). |
| Strip encoding, 100–124 | **CORRECT — PROVED** | The local clocks and charges correctly represent actual packings, including clocks 0 and \(M-1\). A converse extension of arbitrary local states is unnecessary. |
| Proposition 5, 128–155 | **CORRECT — COMPUTED** | Independent exhaustive enumeration reproduced the base cases and all shrinking comparisons. |
| Shrinking and Proposition 6, 157–170 | **CORRECT — computer-assisted PROVED** | At \(M=10\), four gaps bounded by 2 cannot sum to 9. Shrinking a gap of size at least 3 preserves all relevant clock and difference classes. Affineness reduces every induction comparison to one represented at the finite base. |
| Shift inequality, 174–181 | **CORRECT — PROVED** | A unit shift exchanges \(N\) positions, giving \(2NG\). Iteration remains valid when the shift exceeds the square size. |
| Lemma 7, 192–219 | **CORRECT — PROVED** | The cancellation gives \(2M(X_v+e_v)-2E-2e_1-Mu\). The three boundary contributions have the asserted bounds. Bars crossing both boundaries without an internal end are covered by the small-\(N\) case. Transposition gives the required coefficient. |
| Theorem A(b), \(m\ge5\), 221–241 | **CORRECT — computer-assisted PROVED** | The three-row sums, antisymmetry and telescoping potentials give the stated boundary coefficient. The exact certificate constant is below 2864. |
| Proposition 8, 251–276 | **CORRECT — COMPUTED** | Independent enumeration reproduced both complete window sets and their nonnegative scores. Continuations beyond the tested window are allowed. |
| Theorem B, 278–305 | **CORRECT — computer-assisted PROVED** | Symmetry gives antisymmetric potentials; horizontal and vertical terms telescope. The LR terms contribute the displacement \(m-3\). The resulting exact constants are below 235 and 2714. |
| Theorem A and density corollary, 17–31, 307 | **CORRECT — computer-assisted PROVED** | The \(m=4\) certificate and induction for every \(m\ge5\) cover the entire statement. Dividing by \(N^2\) gives the lower-density conclusion. At \(N=0\), the finite inequality is \(0\ge0\). |

## Error and presentation comparison

**WRONG — line 315:**

> “All programs use the Python standard library and integers or exact fractions only.”

Counterexamples in the source:

- `programs/test_all_m.py:128,149` uses `0.0` and floating-point division for a diagnostic ratio.
- `programs/check_contacts.py:125` uses `rng.random() > 0.02`.

The certificate comparisons and asserted inequalities inspected here remain exact. Replace the sentence with:

> All proof-critical checks use integers or exact fractions; example generation and diagnostic output also use floating-point arithmetic.

The abstract, status box, report README and repository README row 38 otherwise match the proved mathematical scope. Historical Lean compilation claims were not independently verified.

## Recent prior work

The search found [Serigne Saliou Lo’s `jammed-trominoes`](https://github.com/saliou33/jammed-trominoes/blob/main/README.md), created on 2026-12-23. It claims a periodic maximal straight-tromino packing of density \(35/59<3/5\). This is relevant to the \(m=3\) discussion, but supplies neither the exact \(24/41\) value nor the all-\(m\ge4\) theorem. Its proof was not audited here.

A December repository on [clumsy \(3\times6\) rectangle packings on an \(18\times18\) board](https://github.com/discrete-proof-notes/proof-clumsy-rectangle-packing/blob/main/README.md) also concerns a different problem.

No accessible recent record containing the full main theorem was found. This does not establish priority.

# 2. AMR-2026-052 — Common subtrees of several trees

**Verdict: no error found in the main theorems, handwritten proofs or principal summary claims.**

## Main theorems, with quantifiers

Let \(\operatorname{mast}_k(n)\) be the largest \(m\) such that every \(k\)-tuple of unrooted binary trees on the same \(n\) labelled leaves agrees on some \(m\)-element subset. Let \(G_r(n)\) be the corresponding guarantee for \(r+1\) trees, at least one a caterpillar. All logarithms are binary.

For every fixed integer \(k\ge2\), there exist \(c_k,C_k>0\) and \(N_k\) such that, for every integer \(n\ge N_k\),
\[
c_kf_k(n)\le\operatorname{mast}_k(n)\le C_kf_k(n),
\]
where
\[
f_k(n)=
\begin{cases}
(\log n)^{2/k},&k\text{ even},\\[2mm]
(\log n/\log\log n)^{2/(k-1)},&k\ge3\text{ odd}.
\end{cases}
\]
The same orders hold for \(G_{k-1}(n)\). Thus the lower statement concerns **every** tuple, and the upper statement supplies **some** tuple, which can include a caterpillar.

The uniform theorem applies to every pair of integers \(k,m\ge2\). Define
\[
a_0(m)=\log m,\qquad a_1(m)=2m,
\]
\[
a_r(m)=2m\big((r-1)(a_{r-2}(m)+2)+\log(r+1)\big),\quad r\ge2.
\]
Then
\[
\log M_k(m)\le
1+2^{k-1}\big(
3a_{k-1}(m)+(11+4\log k)\lceil\log m\rceil+2+\log k
\big).
\]
In particular,
\[
\log\log M_k(m)\le4k\log(km).
\]

The asymptotic assertions do not evaluate \(\log n/\log\log n\) at small \(n\).

## Independent exact tests

Artifacts:

```text
audit052/exact_definitions.py
audit052/product_checks.py
```

Trees were generated by edge subdivision and leaf attachment. Agreement was tested by restricted edge splits, independently of the report’s depth-array representation.

**COMPUTED:**

| \(n\) | Labelled unrooted binary trees | \(\operatorname{mast}_2(n)\) | \(\operatorname{mast}_3(n)\) | \(G_1(n)\) | \(G_2(n)\) |
|---:|---:|---:|---:|---:|---:|
| 1 | 1 | 1 | 1 | 1 | 1 |
| 2 | 1 | 2 | 2 | 2 | 2 |
| 3 | 1 | 3 | 3 | 3 | 3 |
| 4 | 3 | 3 | 3 | 3 | 3 |
| 5 | 15 | 3 | 3 | 3 | 3 |
| 6 | 105 | 4 | 3 | 4 | 3 |
| 7 | 945 | 4 | — | 4 | 3 |

Repeated trees were allowed in exhaustive tuples. Relabelling permits a fixed caterpillar in the \(G_r\) tests.

Further exact checks:

- Lemma 1 for every pair of rooted plane trees on a common order with \(1\le n\le6\): 45,721 qualifying agreement subsets, no failure.
- Lemma 2 for all 36 ordered products of two-coordinate tuples with factor sizes \(1\le n,m\le3\), checking all four signatures.
- Section 7’s exact LL/RR/LR/RL maxima for \((q,h)=(2,2),(2,3),(3,2)\).

These computations support finite cases; they do not prove the asymptotic statements.

## Proof audit

| Claim and lines | Verdict | Derivation and extreme cases |
|---|---|---|
| Lemma 1, 68–72 | **CORRECT — PROVED** | A gap minimum with a smaller gap on both sides yields the wrong quartet for the ordered caterpillar. The gap sequence therefore decreases and then increases. One cut per tree gives at most \(r+1\) chains. Sets with at most three leaves require no quartet argument. |
| Lemma 2, 76–82 | **CORRECT — PROVED** | A mixed chain meeting several substitution blocks has at most one leaf in each block. For a pure chain only the last, respectively first, occupied block can contribute multiple leaves. This gives the maximum and sum-minus-one bounds, including singleton factors. |
| Proposition 3, 84–94 | **CORRECT — PROVED** | A comb in a balanced tree of height \(h\) has at most \(h+1\) leaves. Substitution adds at most one to a pure-chain bound, while mixed-chain bounds do not increase. The \(r=2\) boundary is handled by the empty tuple. |
| Lemma 4, 98–113 | **CORRECT — PROVED** | The longest root-cut interval has the required size. The replacement count matches the exponent in \(\Lambda\). In the greedy argument, the two current intervals contain the same selected leaf; their forward tails are nested. Thus the discarded forward interval is bounded by the larger tail, not the sum of the two interval sizes. The claimed \(2M\) count is valid. Cases \(r=1\) and \(M=1\) cause no failure. |
| Proposition 5, 115–123 | **CORRECT — PROVED** | The least admissible integer \(M\) satisfies \(\log M\le a_{r-2}(m)+1\). The strict size hypothesis permits all \(2m\) applications of Lemma 4. Opposite rooted combs give the same unrooted caterpillar. Otherwise at least \(m\) selected endpoints come from the same side. |
| Heavy classes/groups, 127–131 | **CORRECT — PROVED** | Terminal heavy clades are disjoint. Their skeleton has \(b-1\) branching vertices and at most \(2b-1\) nonbranching chains. Splitting by attachment side gives fewer than \(4|X|/\tau\) groups, without omitting terminal vertices. |
| Proposition 6, 133–174 | **CORRECT — PROVED** | Tiny classes lose at most \(|X|/4\), and small cells at most another \(|X|/4\). A selected large cell’s containing classes cover at most \(|X|/4\), leaving a second separated large cell. In the descent, grouping the weighted tiny mass preserves the required size invariant and strictly lowers the level. At termination, greedy selection gives \(q\ge |X'|/(2k\tau_i)\), permitting Proposition 5 and substitution of agreement subtrees. |
| Proposition 7, 176–186 | **CORRECT — PROVED** | The costs form the asserted geometric sum, at most \(3a_{k-1}(m)\), plus the stated additive costs. The monotonicity used is for \(a_r(x)/x\) with \(r=k-1\ge1\); the problematic \(a_0(x)/x\) is not used. |
| Theorem 3, 39–53, 188 | **CORRECT — PROVED** | Iterated Erdős–Szekeres retains \(n^{1/2^{k-1}}\) leaves. Reflections handle reversed orders. Proposition 7 and rounding yield the displayed uniform bound. |
| Theorems 1–2, 190–194 | **CORRECT — PROVED** | The recurrence has the stated fixed-\(k\) orders. Proposition 5 supplies caterpillar lower bounds; Proposition 7 supplies general-tree lower bounds. The substitution examples supply matching upper bounds. The monotonicity argument for the least \(h\) with enough leaves has the correct direction. |
| Section 7, 204–223 | **CORRECT — PROVED** | First differing word positions force the stated increasing/decreasing pure signatures. LR chains share one first-difference position; RL chains cannot have three leaves. Restriction to two letters gives the asserted \(2^h\)-leaf common subtree. |

For the critical size calculation in Proposition 6, expanding the level differences gives the retained factor
\[
\frac{2^{\lambda_{i+1}-1}}{512k^4}
=2^{a_{k-1}(\lceil m/2^i\rceil)+1}.
\]
Thus the constants in the descent close; the argument is not merely an asymptotic suppression of losses. The \(j=0\) case is treated separately, and intermediate targets remain at least two.

The constant 4 in Theorem 3’s last inequality is also safe: with \(b=km\ge4\), the recurrence bounds \(a_{k-1}(m)\) by \(b^k\), and the displayed estimate then gives \(\log M_k(m)\le b^{4k}\).

## Programs, abstract and status

The abstract, status box, local README and repository README row 53 match the theorem statements. Their limitations on priority and the Humphries comparison are appropriate.

`programs/check_scales.py:78` checks triples only among the first 25 selected representatives. This is a coverage limitation of that diagnostic test, not a defect in the handwritten proof.

The full author test suite and Lean formalization were not independently rerun.

## Recent prior work

[Currie et al., arXiv:2607.12778v2](https://arxiv.org/html/2607.12778v2) contains the tower bound quoted at line 55 and the recursion through \(M_2\). The accessible text did not contain the fixed-\(k\) asymptotic theorem asserted here.

No accessible recent record already containing the main result was found. Humphries Chapter 7 and the cited Yorke–Valyu manuscript were not independently verified in this audit.

# 3. AMR-2026-068 — Common quartets of caterpillars and a tree

**Verdict: no substantive error found in the handwritten main theorems. The displayed 18-leaf witness contains a definite typographical error.**

## Main theorems, with quantifiers

Let \(P_k(m)\) be the least \(N\) such that every unrooted binary tree and every collection of \(k-1\) caterpillars on the same \(N\) labelled leaves have an agreement set of \(m\) leaves.

For every integer \(k\ge2\),
\[
2^k+2\le P_k(4)\le5\cdot2^{k-2}+1.
\]

For every pair of integers \(k\ge2,m\ge4\), put \(q=2^{k-2}\). Let the Pell numbers satisfy
\[
p_1=1,\quad p_2=2,\quad p_{i+1}=2p_i+p_{i-1},
\]
and define
\[
x_1=p_{m-1},\qquad x_j=p_{m-3}x_{j-1}+2.
\]
There exists a tree and \(k-1\) caterpillars on \(x_q\) leaves without an \(m\)-leaf agreement set. Hence
\[
P_k(m)\ge x_q+1.
\]

The additional computer-assisted claims are
\[
P_4(4)=19,\qquad 34\le P_5(4)\le39.
\]

## Errors and repairs

### Malformed witness — WRONG display, line 97

The second rooted component is printed as

```text
((((7,12),11),8),9),10)
```

There are four opening parentheses and five closing parentheses. The evident repair is

```text
(((((7,12),11),8),9),10)
```

**COMPUTED:** With exactly this repair, the displayed 18-leaf tree and three orders have zero common quartets among all **3,060** four-element subsets. The lower-bound witness therefore works after this typographical repair.

### Singleton rooting — GAP in exposition, line 147

The text permits the singleton base tree and then instructs the reader to subdivide an edge to root any such tree. A singleton has no edge.

Repair:

> Root a singleton at its only vertex; for a base tree with an edge, subdivide an edge and use the new vertex as root.

This supplies the \(m=4\) boundary convention without changing the construction.

## Independent exact tests

Artifacts:

```text
audit068/independent068.py
audit068/independent_types068.py
```

Tree quartets were computed directly from graph edge splits; caterpillar quartets from their restricted orders.

**COMPUTED:**

| Test | Scope | Result |
|---|---:|---|
| Arbitrary labelled tree against one fixed caterpillar | All 3, 15, 105 trees on 4, 5, 6 leaves | Respectively 2, 2, 0 without a common quartet |
| Repaired printed witness | All 3,060 quartets | No common quartet |
| Theorem 2 construction, \(m=4\) | \(k=2,3,4,5\), on 5, 7, 11, 19 leaves | No common quartet |
| Caterpillar lower construction | \(k=2,3,4,5\), on 5, 9, 17, 33 leaves | No common quartet |
| First-threshold cut | All 90 words of sizes \((2,2,2)\) | No failure |
| First-threshold cut | All 11,550 words of sizes \((4,4,3)\) | No failure |
| Boundary control at \(n=5q\) | All 4,200 words of sizes \((4,3,3)\) | 540 failures |
| Lemma 4, one order, sets of size 3 | All 720 orders | No failure |

The second script independently reproduced the five size triples for 19 leaves, twelve for 39 leaves, the type/family counts \(26/14,74/37,86/24\), and all six comparison-table rows.

It also counted 90 records reporting both UNSAT and VERIFIED. **Counting records does not verify their proofs.**

## Proof audit

| Claim and lines | Verdict | Derivation and boundary checks |
|---|---|---|
| Lemma 4, 74–76 | **CORRECT — PROVED** | Comparing middle elements leaves separated subsets of size \(t+1\) from sets of size \(2t+1\). Repetition reduces \(2^j+1\) to two. For \(j=0\), no operation is required. |
| Theorem 1(i), 82 | **CORRECT — PROVED** | An edge with at least \(2q+1\) leaves on each side supplies two pairs separated in every order after Lemma 4. |
| Theorem 1(ii), 84 | **CORRECT — PROVED** | If no such edge exists, orient each edge toward its larger side. Since \(n>4q\), that side is unique. A sink is internal and has three branches of size at most \(2q\). |
| Theorem 1(iii), 86 | **CORRECT — PROVED** | Stop at the first \(q+1\) leaves of a branch \(A\). If the suffix had at most \(q\) outside \(A\), counting prefix and suffix gives \(n\le5q\), a contradiction. The strict threshold is necessary for this argument, as the boundary control confirms. |
| Theorem 1(iv), 88 | **CORRECT — PROVED** | The first order already separates the chosen sets. Lemma 4 on the other \(k-2\) orders produces pairs while preserving that separation. This includes \(k=2\). |
| Known lower bound, 25–33 | **CORRECT implication** | A family of \(k\) caterpillars is permitted in the mixed problem. Its no-common-quartet construction therefore gives the mixed lower bound. |
| Theorem 2 base and construction, 147–155 | **CORRECT after singleton convention — PROVED relative to the cited base extremal result** | Substitution and two sentinels give exactly \(x_j=p_{m-3}x_{j-1}+2\). There are \(q\) distinct direction vectors with first component 1. |
| Theorem 2, claim (1), 157 | **CORRECT — PROVED** | A duplicated coordinate strictly between two occupied coordinates gives incompatible tree and order quartets. Duplications occur only at extremes. |
| Theorem 2, claim (2), 159 | **CORRECT — PROVED** | Three leaves in a copy and one outside require one distinguished leaf to be uniformly first or uniformly last. Distinct direction vectors reverse its relative order at a first differing inner level, contradicting this requirement. |
| Theorem 2, claim (3), 161–163 | **CORRECT — PROVED** | At most \(m-3\) ordinary coordinates are occupied. Extreme duplication and sentinel contributions are mutually exclusive at each end, leaving at most two additional leaves. |
| Closed form/comparison, 37–43, 57–68 | **CORRECT — PROVED** | Solving the affine recurrence gives the stated closed form. The \(p_{m-3}=1\) case is separated, avoiding division by zero. The comparisons with \((m-3)^2\) have the claimed direction. |
| Theorem 3 lower bound, 94–108 | **CORRECT after display repair — COMPUTED** | The repaired witness was independently tested on every four-set. |
| Theorem 3 upper reduction, 110–136 | **CORRECT reduction** | The sink argument and five branch-size triples are exhaustive. The subdivisions give \(3+31+18=52\) formulas. The final upper bound additionally requires their UNSAT certificates. |
| Lemma 6, 255–257 | **CORRECT — PROVED** | Already separated intersections need only be separated in the remaining orders. At \(r=s\), the threshold is two and no further halving is needed. |
| Lemma 7, 263–267 | **CORRECT — PROVED** | Permuting orders transfers an offending type to the first order; reversal and equal-size class exchanges preserve existence. Sequential exclusions require, and the code checks, exclusion of previously established families only. |
| Lemma 8, 269–273 | **CORRECT — PROVED** | Reversal closure permits representative types, then sorting of orders. The text correctly removes the additional normalization that would reuse this reversal freedom. |
| Theorem 5 reduction, 244–296 | **CORRECT reduction** | The twelve size triples, reversal rule and independently reproduced type counts give the stated 90 formulas. The upper bound additionally requires their UNSAT certificates. |

Inspection of the SAT encodings found no soundness error in converting a hypothetical counterexample into a satisfying assignment. In particular, the order clauses impose total orders, separation clauses exclude common quartets, and the threshold counters have the needed implication direction.

**Audit limitation:** Neither set of LRAT proofs was regenerated or rechecked here. Thus this audit does not supply fresh independent verification of the computational premises for \(P_4(4)\le19\) and \(P_5(4)\le39\). This is not a demonstrated defect in the report’s existing certificates.

## Abstract, status, README and literature

The abstract, status box and repository README row 69 correctly distinguish handwritten bounds, computational exact values and checker limitations. The disclosed DIMACS-reader limitation is not concealed.

[Snir and Yuster, Section 5](https://arxiv.org/html/2602.23096v1#S5) states the cited caterpillar threshold. Recent [Currie et al.](https://arxiv.org/html/2607.12778v2) concerns general-tree tower bounds; [Jandhyala’s common-quartet work](https://hexagonmath.org/2612.02594v1) concerns general-tree thresholds. No accessible recent record containing this report’s mixed upper bound or exact \(P_4(4)\) result was found.

# 4. AMR-2026-070 — Triangular-lattice bar packings

**Verdict: no error found. The main asymptotic certificate and its geometric incidence data were checked again. The large strip certificates were not regenerated.**

## Main theorem, with quantifiers

For integer \(k\ge2\), a bar consists of \(k\) consecutive lattice points in one of
\[
(1,0),\quad(0,1),\quad(1,1).
\]
Let \(t(k)\) be the infimum covered-cell density among periodic maximal packings by disjoint bars.

For every integer \(k\ge2\),
\[
\frac{3k}{2k^2+1}\le t(k)\le\frac{2k}{k^2+1},
\qquad t(2)=\frac23.
\]

Moreover,
\[
\liminf_{k\to\infty}kt(k)\ge\frac{54341}{31250}=1.738912.
\]
For every positive \(k\) divisible by 4,
\[
t(k)\ge\frac{106975k}{62500k^2+300222k-150111},
\]
and for every even \(k\ge2\),
\[
t(k)\ge\frac{420k}{255k^2+748k-374}.
\]

The finite table asserts lower bounds
\[
0.542961,\ 0.410256,\ 0.331320,\ 18/67,\ 3/13,\ 12/59,\ 27/149
\]
for \(k=3,\ldots,9\), respectively, with the listed constructive upper bounds.

For every integer \(2\le k\le60\),
\[
t(k)\ge\frac{3k}{2k^2+2k-1-D_k},
\qquad
D_k=(k-1)+\sum_{\substack{i\ge3\\F_i\le k}}(k+1-F_i).
\]

## Independent exact tests

Artifacts:

```text
independent070.py
geometry070.py
```

**COMPUTED from cells and finite definitions:**

- The general upper construction for every \(2\le k\le100\).
- All five small explicit packings, giving densities \(2/3,5/9,4/9,25/67,10/31\).
- Exhaustive square-torus packings:

  | \(k\) | Torus side | Maximal packings | Minimum density |
  |---:|---:|---:|---:|
  | 2 | 2 | 3 | 1 |
  | 2 | 3 | 342 | \(2/3\) |
  | 3 | 3 | 3 | 1 |
  | 3 | 4 | 1,360 | \(9/16\) |
  | 4 | 4 | 3 | 1 |

- Direct searches over bar intersections in \(R_k\): \(d_2=2,d_3=5,d_4=8\).
- Independent label optimization for every \(2\le k\le9\): \(2,5,8,12,16,20,25,30\).
- All comparisons identifying when Theorem 1(d) is strongest for \(10\le k\le60\).
- Lemma 5’s incidence table against actual cell intersections in **1,944** cases: \(m=2,4\), mesh \(q=1,\ldots,4\), three orientations, and starts in \([-4,4]^2\).

The independent incidence enumeration also gave:

| Certificate | Positions | Distinct incidence patterns | \(S\) | Each \(\Lambda_t\) |
|---|---:|---:|---:|---:|
| 21 windows | 96 | 90 | 30 | 8 |
| 57 windows | 198 | 192 | 510 | 187 |
| 111 windows | 606 | 552 | 1,000,000 | 150,111 |
| 141 windows | 708 | 642 | 1,000,000 | 190,426 |

All six weight sums in each certificate were checked exactly. Independent orbit checks verified the three covering families of Proposition 15, giving \(16/9,96/49,576/289\).

**COMPUTED using the inspected author programs, after the independent tests:**

- The 111-window search found no family of weight below 106975.
- The 141-window search found no family below 108682.
- Raising the latter threshold to 108683 found a family of weight 108682.
- `labels.cpp` reproduced \(r_k=D_k\) in all **59** cases \(2\le k\le60\), including \(r_{60}=406\).

These author-program reruns are distinguished from the independent programs.

## Proof audit

| Claim and lines | Verdict | Derivation and extreme cases |
|---|---|---|
| Lemma 2, 67–75 | **CORRECT — PROVED** | For each direction, gaps account for every empty cell. Summing the three identities and counting each gap at its two exits gives \(3=h(3k^2-(k-1)^2-\Delta/2)\). Zero-length contact gaps are included. |
| Proposition 3, 79–83 | **CORRECT — PROVED** | Restricting an actual packing to the one-side region gives an admissible configuration. Both sides contribute at least \(d_k\), while end deficiencies are nonnegative. |
| Corollary 4, 85–94 | **CORRECT — PROVED** | The first row forces either an inner contact or both end contacts, totaling deficiency \(2(k-1)\). For \(k=3\), either three contacts occur or a second-row contact adds one, giving \(d_3\ge5\). |
| Lemma 5, 115–129 | **CORRECT — PROVED and COMPUTED** | Each pair of direction vectors has determinant \(\pm1\), so intersections reduce to integer inequalities. The floors, ceilings and tie-breaking offsets match direct cell intersections, including \(q=1\) and negative starts. |
| Theorem 6, 138–148 | **CORRECT — computer-assisted PROVED for the checked certificates** | Each missed window is charged a cheapest crossing position. Averaging over translations gives \(q^2S\) per bar and \(mq+k-1\) possible same-direction intersections. The correction is \(O(1/k)\), yielding \(m^2T/S\). |
| Corollary 7, 181–199 | **CORRECT — computer-assisted PROVED** | The real-coordinate incidence formulas are separately derived. Both bit values occupy area \(1/2\). Unblocked length-\(m\) windows occur only on a measure-zero translation set. Integration gives \(\varrho S/m^2\ge T\). |
| Proposition 8, 220–230 | **CORRECT — PROVED** | The potential inequality telescopes along a strip. A periodic configuration’s eventual states are reachable: removing left-crossing bars and filling the finite damaged region leaves the configuration unchanged sufficiently far right. |
| Strip numbers, 234–250 | **No error found in reduction/checker inspection; computation not rerun** | The checker verifies state closure and every potential inequality. The three large potential files are not included and were not regenerated here. |
| Proposition 9, 256–264 | **CORRECT — PROVED** | The two covered residue bars are disjoint. From every empty residue, steps \(1,k-1,k\) reach a covered residue within \(k-1\) steps. This includes \(k=2\). |
| Lemma 11, 317–322 | **CORRECT — PROVED** | A covered central cell gives condition (B). Otherwise the nearest covered cells on the two ends have gap at most \(k\), giving condition (A), with the required \(t+1\). |
| Theorem 10(a), 326–332 | **CORRECT — PROVED** | Alternating vertical and diagonal bars at Fibonacci heights are disjoint and block every row. Their first exit hits give exactly \(D_k\). |
| Lemma 12, 336–340 | **CORRECT — PROVED** | Between consecutive labels, condition (A) fails after \(e_j+e_{j-1}-1\); the remaining rows are charged to \(\mu_j\). The Fibonacci recurrence follows by induction. |
| Lemma 13, 342–344 | **CORRECT — PROVED** | A pair satisfies (B) for at most one row, so \(\sum\mu_j\le|U||W|\le\lfloor n^2/4\rfloor\). |
| Lemma 14, 346–360 | **CORRECT — PROVED** | The large/small-label split gives the two displayed functions \(A(g)\) and \(B(g,c)\). Their ratios decrease beyond the finite boundaries. The remaining maxima are \(5-\sqrt5\) and \(27-7\sqrt5\), both below 12. |
| Theorem 10(b), 362–366 | **CORRECT — PROVED** | Summing the label-count lower bounds gives \(\sum\nu(t)\). Applying Lemma 14 through \(\lfloor k/2\rfloor\), then monotonicity, gives the logarithmic lower bound; the stated numerical coefficient below 7.65 is sufficient for 7.7. |
| Theorem 10(c), 368–374 | **CORRECT — computer-assisted PROVED** | A missing pair may be added at the first unsatisfied row without increasing its optimum cost. This makes the label search exhaustive. The search was rerun for all \(k\le60\). |
| Proposition 15, 428–434 | **CORRECT — PROVED and COMPUTED** | Averaging over the \(D\) cosets gives \(DT\le nS\). The three finite covering families were independently checked. |

**CONJECTURED:** \(d_k=D_k\) for every \(k\ge2\) remains a conjecture. Neither the finite \(k\le60\) search nor the asymptotic estimate proves it.

## Presentation and prior work

The abstract, status box, report README and repository README row 71 preserve the distinction between periodic packings, proved bounds, exact finite computations and heuristic searches. No overclaim was found.

Topic searches for triangular-lattice bars, clumsy packings, jammed rods, minimum density and Fibonacci one-side bounds found no accessible recent record containing the main result. The result remains a negative search outcome, not a priority determination.

# 5. AMR-2026-078 — Subtraction games and overlapping defects

**Verdict: no error found. The handwritten argument is correct relative to the explicitly quoted results from the preceding reports.**

## Main theorem, with quantifiers

Fix integers \(1\le a<b\) with \(\gcd(a,b)=1\), and a residue \(0\le r<h=a+b\). Put
\[
w=b-a,\qquad N_1=\frac{w(h+1)}2+h.
\]

For large \(c\equiv r\pmod h\), the quoted earlier theorem assigns the class one stable type: least eventual period \(a+c\), \(b+c\), or a constant divisor of \(h\).

For every class not of the last type and having at least one surviving kink, every cycle \(C\) containing survivors, and every survivor \(x\in C\), the principal new inequality is
\[
2U(x)\le M(x)\le I(C)+F_1(C)
\le\Lambda-L_0+F_1(C).
\]
Here \(U(x)\) counts rows in which \(x\) has the wrong final sign; \(M(x)\) is its initial maximum height; \(I(C)\) is initial reversed length; and \(F_1(C)\) counts initial forward kinks of value 1.

Consequently:

- If the first row has no overlap, then \(\Delta\le\Lambda\).
- If the final sign is \(+1\), then \(\Delta\le\Lambda\).
- If \(\kappa=1\), or every survivor satisfies \(M(x)\le L_0+I\), then \(\Delta\le\Lambda\).

In particular, every type-\((A)\) class has least eventual period \(a+c\) for every integer \(c>b\) in that class satisfying \(c\ge N_1\).

Writing \(b=2aq+\beta\), Theorem 5 additionally proves the stated conclusion for
\[
\beta\ge a,\quad 0<h-r<\beta-a,
\]
or
\[
\beta<a,\quad 0<r<a-\beta,\quad(q+1)r<qa+\beta.
\]
The remaining type-\((B)\) classes are explicitly left open except where the criterion applies.

## Independent exact tests

Artifact:

```text
independent078.py
```

It starts from
\[
z(n)=1
\iff
z(n-d)=0\quad\text{for every legal }d\in\{a,b,c\}.
\]
Exact eventual periods are detected by repetition of the complete last-\(c\)-bit state, rather than by observing a long apparently periodic prefix.

**COMPUTED:**

- All **1,456** residue classes with coprime \(a<b\) and \(3\le a+b\le24\).
- **3,001** exact period computations at the boundary range beginning at \(\lceil N_1\rceil\).
- Stable types: 584 A, 388 H and 484 B.
- The first-row cycle-height inequalities for **1,897** survivors.
- No failure of the theorem consequences, overlap characterization or applicable Theorem 5 formulas.

After these tests, the author’s `words.cpp` was inspected, compiled and run for \(3\le a+b\le160\).

**COMPUTED using the author program:** all 416,966 triples completed with `RESULT ok`. The reported counts were reproduced, including:

- 340,824 non-H histories with \(\kappa>0\);
- 58,982 classes with \(\Delta>0\);
- 34,824 such classes without (K);
- the disjoint table \(12,642+18,292+3,890=34,824\);
- 8,562 classes left open by Corollary 6;
- zero failures of Corollary 4’s criterion in those 8,562 classes.

## Proof audit

The following verdicts are relative to the report’s explicitly imported facts (K0)–(K3), eventual stabilization and the period criterion from [I] and [II].

| Claim and lines | Verdict | Derivation and extreme cases |
|---|---|---|
| Displacement identity, 84–88 | **CORRECT — PROVED** | A survivor’s displacement is \(\sigma(T-2U(x))\). Differences give \(2(\max U-\min U)\), including \(\Delta=0\) for one survivor. |
| Lemma 2.1, 92–103 | **CORRECT — PROVED** | A newly adjacent pair came from distance 3 with signs \(+1,-1\). Testing both possible predecessors of an overlapping mark gives the exclusions and previous-overlap statement. |
| Early removal, 105–107 | **CORRECT — PROVED** | Adding the middle point removes exactly the adjacent kink pair. It preserves the remaining signs and alternation. Nothing is removed in the initial or terminal row, so \(L_0,\Lambda\) remain unchanged. |
| Lemma 2.2, 111–115 | **CORRECT — PROVED** | Comparing membership on either side of a v mark proves the In-side rule. Alternating membership gives parity. Counting nonzero Out segments gives the loss lower bound with exactly the needed overlap subtraction. |
| Lemma 2.3, 117–126 | **CORRECT — PROVED** | Marks move one step. A v mark moves into its In segment. The only surviving order exchange is a length-one mixed-mark In segment; the stated length/sign changes follow. |
| Lemma 2.4, 130–143 | **CORRECT — PROVED** | Neighbor pairs and early-removal pairs exhaust the cases. Distance and parity force the listed local configurations. A nested pair is of type (b), preventing unaccounted deeper nesting. |
| Lemma 2.5, 145–154 | **CORRECT — PROVED** | Local path replacement preserves cycle order. Pairing \([v,v]\) and \([p,p]\) contributions gives the ordinary losses; case (c2) adds exactly one extra unit. Vanishing cycles have nonnegative total decrease. |
| Lemma 3.1, 162–164 | **CORRECT — PROVED** | Direction of traversal at a v mark is direct exactly when the defined value is zero, for both forward and backward kinks and either final sign. |
| Lemma 3.2, 176–194 | **CORRECT — PROVED** | Surviving endpoint displacement changes by \(\sigma(s_t(n)-s_t(j))\). Vanishing F/B contributions cancel, including nested pairs. Summing yields the height update and invariant \(\rho\). |
| Lemma 3.3, 196–198 | **CORRECT — PROVED** | At the terminal row all letters are F and every segment is direct, so every height increment is \(-l+1\le0\). Invariance transfers the conclusion backwards. |
| Lemma 3.4, 200–206 | **CORRECT — PROVED** | An F of value 1 has a following reversed segment, giving a height at least two larger. For a B of value 0, the preceding segment supplies this increase; length one is excluded because the kink survives. |
| Theorem 2, 208–218 | **CORRECT — PROVED** | Telescoping Lemma 3.4 gives \(2U\le M\). Summing positive initial height increments gives \(M\le I+F_1\). The invariant direct-minus-reversed length gives \(I=\sum q_t(C)\le\Lambda-L_0\). |
| Theorem 1 and corollary, 220–222 | **CORRECT — PROVED** | With no initial overlap, \(F_1\le|K_0|\le L_0\). Two intervals of \(\delta\) consecutive residues are disjoint exactly for \(\delta\le r\le h-\delta\). H and zero-survivor classes are separately covered in the corollary. |
| Corollary 3, 224 | **CORRECT — PROVED** | For final sign \(+1\), a forward value-one kink has sign \(-1\), so cannot be an overlap. Hence \(F_1\le L_0\). |
| Corollary 4, 226 | **CORRECT — PROVED** | For one survivor, \(\Delta=0\). Otherwise summing reversed-length losses gives \(I\le\Lambda-L_0\), and the criterion implies \(2U\le\Lambda\). |
| Theorem 5, 230–244 | **CORRECT — PROVED relative to the cited earlier classification** | The explicit initial intervals give the claimed signs. There is no initial In \([v,v]\) segment, preventing annihilation. The remaining classification uses the quoted odd-band theorem with matching strict inequalities. |
| Corollary 6, 246 | **CORRECT — PROVED** | The no-overlap, positive-sign, one-survivor and \(r=0\) cases are removed first. The remaining formulas reduce to Theorem 5 or the cited H classification. |

**CONJECTURED:** \(\Delta\le\Lambda\) for all remaining classes is not proved by this report. Its finite verification through \(a+b=160\) must remain labelled computational.

## Presentation and prior work

The abstract’s “maximum never increases” wording is correct: the height maximum need not decrease at every step. The status box, local README and repository README row 79 accurately preserve the open type-\((B)\) cases and finite computational scope.

[Low’s December 2026 paper](https://arxiv.org/abs/2612.36820) states equality of least eventual outcome and Grundy periods for at most three moves, supporting the quoted transfer. [Zhang’s November manuscript](https://github.com/Z-bitlance/three-move-subtraction-periods/blob/main/main.tex) treats pair-sum periods from heap zero; it does not supply the present kink-height inequality or general stable-range argument.

No accessible recent record containing the main new inequality was found.

# 6. AMR-2026-082 — Extremal word waiting times

**Verdict: no error found in the theorems, equality classifications, handwritten proofs or reproduced program outputs.**

## Main theorems, with quantifiers

For every alphabet size \(q\ge2\), every length \(k\ge2\), and every nonempty set \(S\) of \(s\) distinct length-\(k\) words:

1. **Proposition 1:**
   \[
   \mathbb ET_S\ge q^k/s,
   \]
   with equality exactly when there is no proper nonempty prefix–suffix overlap between any ordered pair of words, including a word with itself.

2. **Theorem 2:** For every pair of distinct words \(A,B\),
   \[
   \mathbb ET_{\{A,B\}}\le\frac{q+\cdots+q^k}{2}.
   \]
   Equality occurs exactly for the four listed families: two constant words; a constant word with its one-end modification; or the two alternating words. Their total number is \(3q(q-1)\).

3. **Theorem 3:**
   \[
   \mathbb ET_S\le
   \frac1s\sum_{m=1}^k\min(sq^m,q^k)
   \le\frac{q^k}{s}\left(\lceil\log_qs\rceil+\frac q{q-1}\right).
   \]
   For every integer \(2\le s\le q^k\), some \(S\) of size \(s\) satisfies
   \[
   \mathbb ET_S\ge\frac1{8q}\frac{q^k}{s}\log_qs.
   \]

For a biased binary source, take \(0<p<1\) and write \(q=1-p\). For every pair of integers \(r\ge2,N\ge0\), put
\[
b=\left\lceil\frac N{r+1}\right\rceil,
\qquad
m=\left\lfloor\frac{N-(r-1)b}{2}\right\rfloor.
\]
Provided \((r-1)b\le N\), **Theorem 4** determines the maximum over every word with \(r\) ones and \(N\) zeros:
\[
\max_w\mathbb ET_w
=\sum_{i=0}^{r-1}p^{-(r-i)}q^{-(N-ib)}
+\frac{q^{-m}-1}{p}.
\]
Exactly the words with all internal zero gaps equal to \(b\) and the two end gaps as balanced as possible attain it. There is one such word when the remaining number of end zeros is even and two reversals when it is odd.

## Independent exact tests

Artifact:

```text
independent082.py
```

The program constructs the prefix-state automaton directly, then solves its first-step equations over rational numbers. It does not use the report’s correlation formula to compute expectations.

**COMPUTED:**

- All **1,157 pairs** for:
  - binary \(2\le k\le5\);
  - ternary \(2\le k\le3\);
  - four-letter \(k=2\).
- Every nonempty set for \((q,k)=(2,2),(2,3),(3,2)\): **781 sets**.
- All triples in those ranges and binary \(k=4\): **704 triples**.
- Theorem 4’s maximum and complete equality set for every admissible \(r\ge2,N\ge0\) with \(r+N\le10\), at
  \[
  p=\frac1{100},\frac15,\frac12,\frac45,\frac{99}{100}.
  \]
  This gave **145 parameter/bias groups** and **6,585 exact word expectations**.

No failure occurred. The tests include \(N=0\), zero end gaps, unique maximizers, reversal pairs and biases near both excluded endpoints.

Some exact set maxima were:
\[
\max_{|S|=3,\ q=2,k=2}\mathbb ET_S=\frac52,
\]
\[
\max_{|S|=3,\ q=2,k=3}\mathbb ET_S=\frac{25}{4},
\]
\[
\max_{|S|=3,\ q=3,k=2}\mathbb ET_S=\frac{33}{7}.
\]

After these independent tests, the full published reproduction script was run with output directed into the working folder. It returned **`ALL OK`**, and every output matched the stored output.

## Proof audit

| Claim and lines | Verdict | Derivation and extreme cases |
|---|---|---|
| Linear system, 61–67 | **CORRECT — PROVED** | Fair betting on each target word leaves terminal wealth equal to its overlap sum. The stopping time has a geometric tail, and the stopped betting process has bounded increments, justifying expectation at stopping. |
| Proposition 1, 69 | **CORRECT — PROVED** | Summing the system gives the bound. Each winning-word probability is strictly positive, so equality forces every row’s extra overlap mass to vanish. This gives exactly the stated characterization. |
| Pair reduction, 75–83 | **CORRECT — PROVED** | Solving the two equations gives the displayed rational expectation. Its denominator is positive. Expanding gives \(F\), whose strict monotonicities follow from \(R>2\rho\). |
| Theorem 2, constant case, 87–90 | **CORRECT — PROVED** | End runs give \(b=R_i,d=R_j\). The \(k-1\) cases give equality. Otherwise the geometric bounds, and for the binary case \(XY\le t\), give strict positivity. |
| Theorem 2, Cases 2–3, 94–100 | **CORRECT — PROVED** | Mutual \(k-1\) overlaps force two alternating words and equality. With neither overlap, substitution of \(x=t-b,y=t-d>0\) makes \(F\) strictly positive. |
| Theorem 2, Case 4a, 104 | **CORRECT — PROVED** | A constant shared block leaves \(F=(\rho-d)(R-2\rho)>0\). The possible equality at \(k=2\) would restore the excluded reverse overlap. |
| Theorem 2, Case 4b, 106–119 | **CORRECT — PROVED with the stated finite cases COMPUTED** | Monotonicity yields (2). For \(q\ge3\), geometric estimates suffice. For binary \(k\ge6\), period-2 and non-period-2 cases give the stated bounds on \(u,d\); Fine–Wilf applies at length \(2+3-1=4\). Binary \(3\le k\le5\) was independently included in the exhaustive pair test. |
| Equality count, 119 | **CORRECT — PROVED** | The four disjoint families have sizes \(q(q-1)/2,q(q-1),q(q-1),q(q-1)/2\). The assumption \(k\ge2\) matters. |
| Theorem 3 upper bound, 123 | **CORRECT — PROVED** | For overlap length \(m\), at most \(\min(s,q^{k-m})\) words qualify. Summation and a geometric tail give both bounds. The case \(s=q^k\) is allowed. |
| Sizes \(s_j\), 125–131 | **CORRECT — PROVED** | Classifying the first long zero run gives the exact size. Its waiting time bounds the set’s waiting time below. The \(O(\log j)\) error is uniform in \(k\ge2j\). |
| Theorem 3 lower bound, 133–141 | **CORRECT — PROVED** | For \(\pi\ge1/4\), \(T\ge k\) suffices. Otherwise the second moment gives \(\mu<4\pi\). A subset of the run-containing words then has the required delay. The \(i=0\) case is separately handled, rather than dividing by an invalid run length. |
| Border formula, 145–151 | **CORRECT — PROVED** | The single-word betting argument sums reciprocal probabilities of border prefixes, including the full word. |
| Border classification, 155–163 | **CORRECT — PROVED** | For each \(i\), the first matched one determines the shift uniquely. Periodicity of internal gaps and the two endpoint inequalities characterize existence. Covering the \(r+1\) gaps by blocks gives (4). |
| Theorem 4, words with \(i=1\), 167–173 | **CORRECT — PROVED** | The internal gaps are equal. Increasing their common value strictly decreases the excess, while balancing the end gaps maximizes their contribution. The stated condition is exactly what ensures the extremal construction exists. |
| Theorem 4, \(r=2\), 177–179 | **CORRECT — PROVED** | Without the one-containing border, only zero borders remain, whose total is strictly below \(Y\). |
| Theorem 4, \(r\ge5\), 181–191 | **CORRECT — PROVED** | All exponents in (5) are positive, reducing the sum to the displayed expression strictly below 1. The split at \(p=1/2\) covers the entire open bias interval. |
| Theorem 4, \(r=4\), 192 | **CORRECT — PROVED** | The exceptional equality \(L_2=b,N=3b\) forces \(g_1=g_3=0,a=c=g_2=b\), excluding the \(i=3\) border. Then \(p+p^2q<1\). |
| Theorem 4, \(r=3\), 193 | **CORRECT — PROVED** | The only exceptional boundary is \(b=1,N=2\). Its possible positive-one borders and zero-only border cannot combine to reach \(Y\). |
| Observation 5, 57 | **CORRECT as a finite computational statement** | Independent triple enumeration confirmed smaller stated ranges. The all-\(q,k\) assertion remains unproved. |

At \(N=0\), the only candidate is \(1^r\); the formula reduces correctly to its run-waiting expectation. Values \(p=0,1\), \(q=1\) for the uniform alphabet, and \(k=1\) are excluded by the theorem hypotheses and cannot be used as counterexamples.

## Presentation and prior work

The abstract, status box, local README and repository README row 81 match the proved scope. In particular:

- “right order” for arbitrary set size is for fixed alphabet size;
- the fixed-composition condition is retained;
- the pair theorem’s finite binary enumeration is disclosed;
- the unrestricted three-word claim remains computational/conjectural.

A July 2026 [pattern-waiting-time repository](https://github.com/caiqian0523/pattern-waiting-times-and-penneys-game/blob/main/README.md) implements standard absorbing-chain calculations, but its accessible description contains none of these extremal classifications.

The accessible [Maeda–Unten article preview](https://www.sciencedirect.com/science/article/pii/S0167715223000329) concerns formulas for waiting until several words have appeared. Its full text, and Blom–Thorburn’s full text, were not read in this audit. No accessible recent record containing the principal extremal theorems was found.

# 7. Literature-search coverage and unresolved verification

Searches were performed on **2026-12-26 JST**, targeting **2026-06-26 through 2026-12-26**, with older sources inspected where necessary to check attribution.

| Report | Topic terms searched | Outcome |
|---|---|---|
| 037 | Goddard, mistiling, clumsy packing, bars, density formula | Relevant recent tromino overlap found; no full all-\(m\ge4\) theorem found. |
| 052 | agreement subtree, several trees, maximum agreement subtree, logarithmic bounds | July Currie et al. source checked; no matching main theorem found. |
| 068 | common quartets, caterpillars, one binary tree, \(P_4(4)\), 19 | Related general-tree results found; no matching mixed theorem found. |
| 070 | triangular lattice, maximal/clumsy packings, bars, jammed rods, minimum density, Fibonacci | No matching recent result found. |
| 078 | subtraction games, stable range, periods, kinks, height, overlapping defects | Related period papers found; no matching height inequality found. |
| 082 | word/pattern waiting times, extremal pairs, sets, prescribed ones, bias, Penney | Standard formula/software records found; no matching extremal theorem found. |

Searches included general web queries, arXiv- and Zenodo-restricted queries, GitHub repository/file searches, and relevant searches of `the-omega-institute/trureturing` and Left to Solve material.

**Access limitations:**

- Direct arXiv search/API requests were inaccessible, although specific abstracts and HTML papers were reachable.
- Direct Zenodo and DataCite query endpoints were inaccessible.
- Some cited Zenodo records and full-text publications could not be read.
- Direct GitHub web searches sometimes failed; the connected GitHub search and file-fetch tools did work.
- Search-index results do not constitute exhaustive database searches.

**Verification not completed:**

- Lean compilation and full formal-proof audits.
- Regeneration and checking of AMR-2026-068’s 142 LRAT proofs.
- Regeneration and full transition verification of AMR-2026-070’s three large strip-potential files.
- Independent repetition of every published random or large-range diagnostic.

The completed computations, inspected reductions and handwritten proofs revealed **no false principal theorem**. The demonstrated corrections are the malformed tree display and singleton-root convention in AMR-2026-068, and the inaccurate arithmetic-description sentence in AMR-2026-037.
