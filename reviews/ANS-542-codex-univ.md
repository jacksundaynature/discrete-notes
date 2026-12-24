# Referee report

**Verdict: the principal mathematical claims are PROVED, with the finite assertions understood as computer-assisted results.** I found no counterexample or unsound induction. Two small gaps in presentation are repairable: unary vertices should be explicitly suppressed in Lemma 1, and the decimal bound in Corollary 5 should receive an error certificate.

Line references below refer to the submitted `paper.md`, unless another file is named.

| Item | Verdict |
|---|---|
| Lemma 1: \(b(n)=u(n)\) | **PROVED after a minor repair** to line 29 |
| Lemmas 2 and 3 | **PROVED** |
| Theorem 1 | **PROVED**; attribution to GL Lemma 4 is correct |
| Theorem 2, including induction for \(n\ge26\) | **PROVED**, using the finite computations |
| Theorem 3 | **PROVED by computation**; the critical exclusions for \(n=14,17\) were rerun |
| Proposition 4 and Corollary 5’s formula | **PROVED** |
| Numerical bound \(1.0179\) | **PROVED using the recorded finite lower bounds and the interval certificate below** |
| Corollary 6 | **PROVED** |

The upper-bound checker described below is my own implementation. The lower-bound reruns use the submitted C++ program after source review; they are not an independent implementation of its search. I read the draft’s proofs before rederiving them, so this was not a blind proof review.

**1. The definitions and Lemmas 1–3**

**Lemma 1 — minor GAP in the written proof, repaired here.** Line 29 says:

> “The new tree \(T'\) is binary with the same leaves”

after resolving vertices having at least three children. This leaves unary vertices untreated. GL permits such vertices in the containing tree; its restriction excluding degree-one vertices concerns the target trees, and “degree” there means number of children.

Insert before the resolution step:

> First suppress every unary vertex, including a unary root. This preserves the number of leaves and containment of subdivisions of full binary target trees.

To justify preservation, internal target vertices map to branching vertices and therefore survive suppression. Target leaf images can be extended downward to surviving vertices; their incomparability prevents collisions.

The remaining argument is correct. At each resolved vertex, a binary target uses only two outgoing branches. Map its branching vertex to the last common ancestor of those two attachment points in the resolving caterpillar. Gadgets replacing different host vertices are disjoint, so injectivity and the required branching relations persist. Finally extend target leaf images to host leaves. Thus \(u(n)\le b(n)\), and the reverse inequality is immediate.

The source conventions are confirmed in GL’s preliminaries and Section 4.1. [GL, arXiv PDF; first page identifies version 1](https://arxiv.org/pdf/1707.06011).

**Lemma 2 — PROVED, lines 35–39.** The necessary points all hold:

- The height-\(\ge h\) vertices form an ancestor-closed tree whose leaves have height exactly \(h\).
- Every binary tree with at most \(n\) leaves occurs in an \(n\)-leaf binary tree: repeatedly split a leaf.
- Subdivision embeddings preserve strict ancestry and last common ancestors, and cannot decrease descendant-path lengths.
- Moving each inflated leaf image down to height exactly \(h\) preserves the last common ancestors between different inflated branches.

Consequently, suppressing unary vertices in \(T_h\) gives a \(\lfloor n/(h+1)\rfloor\)-universal binary tree with \(N_h(T)\) leaves. This also covers \(h=0\) and \(k=1\).

**Lemma 3 — PROVED, lines 55–57.** Here “contains” must mean the injective rooted subdivision embedding used by the programs: ancestor relations are preserved, and two target children enter different host-child branches.

For sufficiency, complete an embedding \(S_1\to T_1\) as follows. Each terminal vertex of \(S_1\) receives two leaves from the two child branches of its image. At each unary vertex of \(S_1\), choose the missing leaf from the host-child branch not used by the continuing target edge. These selected leaves are distinct, and their induced tree is \(S\).

I recommend explicitly defining this containment relation before Section 4.

**2. Theorems 1 and 2**

**Theorem 1 — PROVED, lines 15 and 41.** For a full binary tree,
\[
|L(T)|=1+\sum_{h\ge1}N_h(T).
\]
Applying Lemma 2 for \(1\le h\le n-1\) gives the claimed recurrence inequality. Induction against equation (1) then yields \(u(n)\ge F(n)\).

GL Section 4.1, Lemma 4 states precisely the corresponding inequality for \(b(n)\). The attribution is correct once Lemma 1 identifies the extremal functions. [GL, Lemma 4](https://arxiv.org/pdf/1707.06011).

**Theorem 2 — PROVED, with a sound induction.** Subtracting equation (1) from Theorem 1 gives
\[
u(n)-F(n)\ge
\sum_{s=2}^{n}
\left(u(\lfloor n/s\rfloor)-F(\lfloor n/s\rfloor)\right).
\]
Every summand is nonnegative. Hence any strict quotient makes \(n\) strict.

For \(n\ge26\),
\[
13\le\lfloor n/2\rfloor<n.
\]
Strong induction therefore propagates the finite strictness interval \(13\le n\le25\) to every larger integer. The exceptional equality at \(12\) never enters this induction.

The finite argument in line 49 is also valid. Writing
\[
L(n)=1+\sum_{s=2}^{n}u(\lfloor n/s\rfloor),
\]
we already know \(u(n)\ge L(n)\ge F(n)\). Excluding a universal tree with exactly \(L(n)\) leaves therefore suffices.

I reran `check_univ.py` in its default mode. It exited successfully with `ALL OK`, reproducing the equality candidates for \(3\le n\le10\) and the exclusions for \(11,13,\ldots,25\). Its \(n\le400\) recurrence checks also passed. Sampled target families are sufficient for these negative conclusions because every sampled target is a valid \(n\)-leaf tree.

**3. Exhaustiveness of the search**

**Sections 4–5 — PROVED as an exhaustive enumeration method.** The argument can be made explicit as follows.

Put
\[
\ell_h=
\begin{cases}
u(\lfloor n/(h+1)\rfloor),&1\le h\le n-1,\\
0,&h\ge n.
\end{cases}
\]
For a candidate with \(L(n)+\sigma\) leaves,
\[
\sum_{h\ge1}(N_h-\ell_h)=\sigma,
\]
with every summand nonnegative.

If its height is \(H\), then \(H\ge n-1\), because it contains the \(n\)-leaf caterpillar. Moreover, every level \(n,\ldots,H\) contributes at least one unit of excess. Therefore
\[
H\le n-1+\sigma.
\]
This justifies the search’s height cutoff.

Given \(T_{h+1}\), every possible \(T_h\) is obtained by:

- adding one mandatory child below each leaf, with an optional second child;
- optionally adding the missing child at each unary vertex;
- leaving existing binary vertices without additional children.

The new vertices are exactly the height-\(h\) vertices. If \(T_{h+1}\) has \(k\) leaves and \(e\) optional positions are used, then \(N_h=k+e\). These are exactly the counts in `exact_univ.cpp`, lines 40–56 and 87–90.

Every genuine universal tree passes the necessary tests \(S_h\hookrightarrow T_h\). The optional-position pruning is safe because containment is monotone when optional children are added. In particular, failure with all remaining positions enabled excludes every smaller completion; failure after disabling one position proves that position mandatory.

The growing core does not compromise exhaustiveness: every core target is necessary, and successful candidates are checked against the full target family. At \(h=1\), Lemma 3 makes the full test sufficient. Completing \(T_1\) to a full binary tree is unique.

One implementation detail deserves explanation. Line 83 also seeds singleton states below height \(n-1\). Such states cannot produce false final solutions: they fail the truncated \(n\)-leaf caterpillar test at \(h=1\). Genuine candidates are seeded at their actual height and are retained.

**4. Exact values and independent upper checks**

I rebuilt `programs/exact_univ.cpp` from source and reran the critical searches:

| \(n\) | Candidate leaf counts and surviving universal trees |
|---|---|
| 14 | \(32:0,\quad33:0,\quad34:4\) |
| 17 | \(44:0,\quad45:0,\quad46:0,\quad47:48\) |

These match `data/exact.txt`. Thus the additional exclusions needed for \(u(14)\ge34\) and \(u(17)\ge47\) were reproduced.

For the other requested values, the fresh zero-excess exclusions from the Python run, together with Theorem 1 and the independently checked upper trees, suffice.

My `independent_upper.cpp` generates all unordered full binary target shapes through 17 leaves. It then computes containment bottom-up over target shapes and host vertices, directly from the subdivision definition. It shares no implementation with the submitted programs.

Every tree in `data/minimal_trees.txt` passed. For the larger cases:

| \(n\) | Host leaves | All \(n\)-leaf target shapes | Missing |
|---|---:|---:|---:|
| 11 | 21 | 207 | 0 |
| 12 | 28 | 451 | 0 |
| 13 | 30 | 983 | 0 |
| 14 | 34 | 2,179 | 0 |
| 15 | 36 | 4,850 | 0 |
| 16 | 44 | 10,905 | 0 |
| 17 | 47 | 24,631 | 0 |

As a negative control, replacing the first cherry in the 28-leaf witness by a leaf produced a 27-leaf tree missing 28 of the 451 targets. The submitted `control` mode also produced exactly its two intended failures.

Accordingly, the complete values through 17 are
\[
\boxed{
u(1),\ldots,u(17)=
1,2,3,5,6,9,10,14,16,19,21,28,30,34,36,44,47.
}
\]

The counts of smallest trees at \(n=14,17\) were reproduced. I did not separately recount every other entry in line 66, including the 535 trees at \(n=12\).

**5. The defect formula and constant**

**Proposition 4 — PROVED, lines 74–76.** The ordered-factorization identity
\[
H(m)=\sum_{\substack{s\mid m\\s\ge2}}H(m/s)
\qquad(m\ge2)
\]
and the nested-floor identity give
\[
G(n)=1+\delta(n)+\sum_{s=2}^{n}G(\lfloor n/s\rfloor).
\]
This recurrence uniquely determines \(G\), proving the formula.

**Corollary 5’s formula — PROVED, lines 80–84.** For fixed \(k\), the integers with \(\lfloor n/m\rfloor=k\) contribute exactly
\[
\delta(k)\left[
F(\lfloor n/k\rfloor)-F(\lfloor n/(k+1)\rfloor)
\right].
\]
Divide by \(F(n)\), use \(F(n)\sim cn^\rho\), and retain finitely many nonnegative terms. No interchange of an infinite sum and a limit is needed. The stated asymptotic is recorded in [OEIS A173382](https://oeis.org/A173382).

There is no invalid subtraction of uncertain lower bounds in the current constant calculation. Every positive defect bound used has \(k\le25\), so every argument \(\lfloor k/s\rfloor\le12\), where \(u\) is exact. In particular,
\[
L(22)=68,\qquad L(23)=69,
\]
rather than \(F(22)=67,F(23)=68\).

The nonzero defect lower bounds used are
\[
\begin{array}{c|rrrrrrrrrrrrr}
k&11&13&14&15&16&17&18&19&20&21&22&23&24&25\\ \hline
d_k&1&1&2&1&1&3&2&3&3&2&3&4&1&2
\end{array}
\]

**Decimal certification — a small GAP in the draft, repaired here.** `constant.py`, lines 3–9, does not provide a remainder bound for its zeta approximation.

My `constant_interval.py` instead uses interval arithmetic and the elementary integral bounds
\[
\sum_{j=1}^{N}j^{-s}+\frac{(N+1)^{1-s}}{s-1}
\le\zeta(s)\le
\sum_{j=1}^{N}j^{-s}+\frac{N^{1-s}}{s-1}.
\]
With \(N=10000\), these certify
\[
1.7286472<\rho<1.7286473.
\]
Interval evaluation then gives
\[
1.0179383737721396
<
1+\sum_{k\le25}d_k\bigl(k^{-\rho}-(k+1)^{-\rho}\bigr)
<
1.0179384793798792.
\]
Thus the finite lower-bound coefficient exceeds \(1.0179\).

The stronger lower bounds for \(18\le n\le25\) used here come from the submitted computation records and the audited search; I did not rerun all those additional-slack searches. The arithmetic certificate is independent. The displayed upper endpoint bounds the finite coefficient, not \(u(n)/F(n)\).

**Corollary 6 — PROVED, lines 86–88.** Replace \(\beta\) by \(\gamma=\max(\beta,0)<\rho\), if necessary. Proposition 4 gives
\[
u(n)\le Cn^\gamma\sum_{m\le n}H(m)m^{-\gamma}.
\]
Partial summation using \(F(x)=O(x^\rho)\) yields
\[
\sum_{m\le n}H(m)m^{-\gamma}=O(n^{\rho-\gamma}),
\]
hence \(u(n)=O(n^\rho)\). The necessary condition stated in line 90 follows by contraposition.

**6. Attribution and wording**

The substantive attribution is correct. C2 Section 4.3 contains the comparison with A173382, \(u(12)\le28\), the coincidence remark, and the quoted polynomial bounds. It cites the five-author SODA paper. [C2, Section 4.3](https://arxiv.org/pdf/2311.02255v1).

Two bibliographic refinements are appropriate:

- The comparison table, coincidence remark, and \(u(12)\le28\) already appear in C1’s introduction and Table 1. Credit C1 there as well as C2. [C1, introduction and Table 1](https://arxiv.org/pdf/2308.06580v1).
- In line 100, the two-author arXiv title begins **“Better Labeling Schemes…”**; the SODA title omits “Better.”

Line 21’s “the agreement is not a coincidence” is stronger rhetorically than the proved explanation. Prefer:

> The recurrence explains why \(F\) is a natural lower bound for \(u\); the finite computations determine exactly when equality holds.

No priority conclusion is offered here; this review did not undertake a comprehensive novelty search.

**Verification record.** Scratch programs and logs remain in the assigned working folder, notably `independent_upper.cpp`, `independent_upper.txt`, `independent_controls.txt`, `rerun14.txt`, `rerun17.txt`, `rerun_python.txt`, and `constant_interval.txt`. The independent checker’s measured peak RSS was approximately 6.95 MB; the C++ reruns used its internal 1.8 GB threshold.

The environment rejected `nice`’s priority adjustment, although it still launched and completed the requested programs. No permission escalation or workaround was attempted.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a draft of [AMR-2026-045](../papers/universal-binary-trees/paper.md); its line numbers refer to that draft. The theorems, lemmas, propositions and corollaries that it names have the same numbers in the published text. The draft did not contain Theorem 7, Proposition 9 and the paragraph on the form of the smallest trees. The repairs that the report asks for were made afterwards and are the subject of the report ANS-551. The programs `check_univ.py` and `exact_univ.cpp` and the files `minimal_trees.txt` and `exact.txt` are published as they were submitted; `constant.py` was rewritten with error bounds. The programs and logs of the review are not included. The request number was removed and the word “frozen” was replaced; nothing else was changed. SHA-256 of the original report: `39211f4add42cf154e9cda4593e63c3cd2ba22476186c69c26e3d37a2afbe982`.
