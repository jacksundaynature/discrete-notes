**ANS-790 — Adversarial audit of AMR-2026-029 through AMR-2026-034**

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is an audit of the published texts of the six reports named in the title. The first line of `programs/lower.py` of [AMR-2026-032](../papers/mstd-dimension/paper.md) is corrected on 2026-12-26. The programs of the reviewer are not included. In this copy the request number in the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `e5379fd5d7ec76e9359c5da6838ae972aaa4798caa583be4f579444953f34100`.

**Outcome:** I found one incorrect description of a verification program, in AMR-2026-032. I found no counterexample to a main theorem and no unrepaired mathematical gap in the six reports.

| Report | Finding |
|---|---|
| AMR-2026-032 | **WRONG, low severity:** `programs/lower.py` overstates which inequalities it checks. Its README describes the narrower scope correctly. No mathematical error found. |
| AMR-2026-029 | No error found. |
| AMR-2026-030 | No error found. |
| AMR-2026-031 | No error found. |
| AMR-2026-033 | No error found. |
| AMR-2026-034 | No error found. |

The inspected repository was at commit `87fb09829ededc866d851a81bca3110ecc1a02f3`, with a clean working tree at the final check, **2026-12-26 11:32:25 JST**. I did not change repository files or consult the earlier review files.

Here **PROVED** means justified by the argument given or audited below; **COMPUTED** means an exact finite calculation, with its range stated; **CONJECTURED** means unproved.

The initial independent program, `audit_exact.py`, was written and run before I opened the supplied programs. Additional independent checks are in `audit_extended.py` and `audit_shifts.py`. The proof review was not blind: extracting statements exposed some adjacent proof text before all re-derivations were complete.

Line references below refer to the named report’s `paper.md`, unless another file is specified.

---

**1. Finding, ordered by severity**

**AMR-2026-032: WRONG description of the coverage of `lower.py` — low severity.**

`mstd-dimension/programs/lower.py:1` says:

> numerical check of every inequality in the proof of m(d) >= 2d - O(sqrt d)

That is broader than the implementation.

**PROVED by source inspection:** the program’s assertions occur only at lines 26, 28, 31, 33–36 and 42. They check the elementary counts, the construction of \(F\), Steps 1 and 2, and Step 3(i). In particular:

- Lines 40–46 calculate triangle and overlap diagnostics, but do not assert the bounds in Steps 3(ii) and 3(iii).
- There is no assertion checking Step 4’s degree estimate.
- The final derivation of the explicit constant \(64\) is not checked.

The final message at line 70, “all assertions passed,” accurately describes the assertions that exist; it does not make the opening description true.

**Repair:** replace the opening comment with, for example:

> Exact checks of Steps 1, 2 and 3(i), with diagnostics for triangle counts and common edges.

`mstd-dimension/README.md:11` already states this narrower coverage correctly. Consequently, this is an error in a program description, **not a gap in the paper’s proof and not an overclaim in its abstract or main README row**.

---

**2. AMR-2026-029 — most frequent subsequences of length-16 periodic words**

**Main theorem, with quantifiers.** Let \(S\) be the closure under reversal and exchange of \(0,1\) of these left shifts:

| Representative | Failing left shifts |
|---|---|
| `0000010011011111` | 8 |
| `0000010101111101` | 0, 7, 14, 15 |
| `0000101101101101` | 0, 2, 4 |
| `0001100011011011` | 1, 2, 3, 4, 5, 6, 7, 12 |

For every binary word \(w\) of length 16:

- If \(w\in S\), then for every nonempty finite word \(v\) and every integer \(B\ge0\), there exists \(M\) such that, for every \(m\ge M\), **no** most frequent subsequence of \(w^m\) has the form \(uv^ru'\), with \(r\ge0\) and \(|u|,|u'|\le B\).
- If \(w\notin S\), there exist a nonempty word \(v\) and \(M\) such that, for every \(m\ge M\), **some** most frequent subsequence has that form with \(|u|,|u'|\le |v|\).

The set \(S\) has 32 words in eight rotation classes; each such rotation class also contains successful words.

**COMPUTED independently from definitions.**

- Enumerating index subsets and independently accumulating subsequence counts agreed for all 64 shifts of the four displayed representatives, at \(m=1\).
- The empty source and the sources `0`, `1`, `00`, `01`, `10`, `11` were included.
- Direct enumeration of primitive words gave **1,144** classes under rotation, reversal and complement.
- The failing-shift list gave **16** words before symmetry closure, **32** after closure, and **8** rotation classes.
- `audit_shifts.py` compared the shifted matrix generating series with direct subsequence counting in **13,888 cases**: all seven exceptional representatives, all 16 shifts, every binary pattern of length \(0\) through \(4\), and \(m=0,1,2,3\). Every coefficient agreed.

These finite occurrence counts do **not** establish the eventual classification. They test the counting conventions, matrix order and shifted endpoint vectors used in its proof.

**Proof audit.**

| Statement or step | Verdict | Re-derivation |
|---|---|---|
| Reduction to primitive classes, lines 36–44 | **CORRECT** | Nonprimitive length-16 words have primitive period \(1,2,4\) or \(8\). For primitive words, the one-cycle and two-cycle cases exhaust the independently counted classes. |
| Shifted endpoint vectors, line 42 | **CORRECT** | Starting at position \(k\) replaces the initial state by \(e_k\). The terminal factor acquires one factor of \(t\) precisely for endpoints beyond \(k\). The 13,888 coefficient comparisons test this convention, including \(k=0\), empty patterns and \(m=0\). |
| Lemma 2, lines 60–63 | **CORRECT** | Append copies of \(v_j\), which preserve \(\alpha_j\). A first exit from the prefix tree invokes F2, and all continuations remain bounded by F1. If no exit occurs, the infinite word belongs to the closure of the \(F_r\). Its only additional limit is \(u_av_i^\infty\), excluded because the primitive cycles are not rotations of one another. Primitivity supplies the phase congruence needed to identify the finite values. |
| Failure implication, line 65 | **CORRECT**, using the cited Theorem D(3) | F3 makes every finite \(\alpha_j\) strictly smaller than its limiting lower bound \(s\le A_j\), so \(A_j\) is unattained. The reversed, transposed argument gives nonattainment of \(B_i\). Thus every critical cycle has an unattained endpoint supremum, regardless of which cycles maximize \(C_j\). |
| Finite F2 reduction, lines 69–70 | **CORRECT** | Once a vector is bounded by \(\kappa y_i\), further full \(v_i\)-cycles preserve that bound. The same applies to the terminal cycle. The longest-common-prefix tests ensure that the relevant exit letters stabilize before the finite cutoffs. |
| F3 identities and invariant cones, lines 72–90 | **CORRECT** | From \(d=X\gamma+e\) and \(\ell_i d=0\), one obtains \(P^9d=XD\gamma+Wd\), then \(\gamma'=D\gamma+ED\gamma+LWd\) and \(e'=Wd-X(ED\gamma+LWd)\). These are exact identities; approximate eigenvectors require no unproved accuracy assumption. Nine consecutive successful vectors cover every residue class modulo 9. |
| Proposition 3(1), lines 96–102 | **CORRECT**, using Theorem D(2) | The hypotheses are the cited strict-transition criterion. |
| Proposition 3(2), lines 99–102 | **CORRECT** | Whichever tied cycle occurs in a limiting maximizing chain, a visit to the other cycle incurs a fixed strict loss. Nontrivial returns incur the certificate loss. Hence maximizers eventually have a single long block. The symmetry fixing \(w\) exchanges the two forms while preserving occurrence counts. |
| Lemma 4, lines 115–125 | **CORRECT** | If a product \(\alpha_i(x)g_{ij}(h)\) exceeded \(s\), Lemma 2 would force \(xv_i^nhv_j^\infty=F_{r_n}\). Bounded \(r_n\) would force the distinct primitive periods to agree; therefore \(r_n\to\infty\), contradicting convergence of the corresponding values to \(s\). Taking independent suprema gives equality and attainment of \(A_i,G_{ij}\). A sequence converging to \(s\) and exceeding \(s\) somewhere attains its maximum at a finite index. |
| Six small-excess cases, lines 127–144 | **CORRECT** | The two endpoint excesses determine the dominance ratio, while the reverse transition inequalities reduce to the two displayed product bounds. Symmetry handles the remaining ties. |
| Theorem 1, lines 21–34 | **CORRECT, computer-assisted** | The class reduction, failure criterion, strict-success criterion and small-excess cases cover every word. |

**COMPUTED replay of supplied certificates.** Both runs exited successfully:

- `onecycle/replay.py 16`: **1,137 accepted certificates**, **1,144 total classes**, exactly seven remaining classes. Both damaged-input controls were rejected.
- `twocycle/verify16b.py`: **112 shifts**, classified as **16 failures**, **88 strict successes**, **2 symmetry successes**, and **6 small-excess successes**.

These are fresh replays of supplied checkers and certificates, not independently generated certificates.

**Abstract/status/README comparison.** Lines 5, 9 and 148–162, the local README, and the main README row at line 30 accurately describe a computer-assisted classification with dependencies on the preceding reports. They do not claim a Lean proof or wholly blind independent verification. I found no overstatement or numerical discrepancy.

---

**3. AMR-2026-030 — concave weights and GFB trees**

**Main theorem, with quantifiers.** For every integer \(n\ge3\) and every real weight sequence \(w(3),\ldots,w(n)\), define
\[
g(j)=(j-1)w(j).
\]
If \(w\) is nonincreasing and \(g\) is nondecreasing and discretely concave, then every unordered rooted binary tree \(T\) with \(n\) leaves satisfies
\[
C_w(T)\ge C_w(G_n),
\]
where \(G_n\) is the GFB tree. If \(n\ge5\) and
\[
2g(m)>g(m-1)+g(m+1)\qquad(4\le m\le n-1),
\]
equality holds only for the GFB shape.

For an infinite nonnegative, nonincreasing weight sequence, concavity of \(g\) suffices for every \(n\); strict concavity gives uniqueness for every \(n\).

**COMPUTED independently.** The minimum was calculated directly by
\[
L(j)=\min_{1\le b\le j/2}
\bigl(L(j-b)+L(b)+(j-2b)w(j)\bigr),
\]
with exact rational arithmetic and counts of optimal unordered shapes.

The checks included:

- Every admissible integer weight sequence in \(\{-1,0,1,2,3\}^{n-2}\), for \(3\le n\le9\): **30 admissible cases**.
- Every generating weight \(q_m(j)=1/(\max(m,j)-1)\), for \(3\le m\le n\le64\).
- Reciprocal examples with parameters \(-7,0,\tfrac12,1\), through \(n=64\).
- **372 rational mixtures** of generating weights, through \(n=64\), with uniqueness checked for the strictly concave mixtures.
- The zero-cost, unique shapes at \(n=1,2\).

No counterexample occurred. Negative \(w(3)\) at the vacuous \(n=3\) boundary was not silently excluded.

**Proof audit.**

| Statement or step | Verdict | Re-derivation |
|---|---|---|
| Lemma 1, lines 51–65 | **CORRECT** | Set \(c=3g(3)-2g(4)\), \(s=g(n)-g(n-1)\), and \(\delta_m=2g(m)-g(m-1)-g(m+1)\). The displayed expansion has the same second differences, final difference and initial value as \(g\). Dividing by \(j-1\) gives exactly the stated coefficients of \(q_m\). This also covers \(n=4\), when the interior sum is empty. |
| V1 and V2, lines 83–85 | **CORRECT** | V1 follows from \(2D+b-1\le2(D+b-1)\), including the capped branch of \(q\). For V2, both \((x-A)\mu\) and \((x-A)/(x+A-1)\) are nondecreasing. |
| Breakpoint reduction, lines 87–92 | **CORRECT** | Each margin is continuous piecewise linear in \(\mu\), vanishes at zero and becomes constant beyond its last breakpoint. Endpoint checks therefore suffice. |
| Lemma S, lines 94–102 | **CORRECT** | Subtracting the two GFB recurrences gives the displayed factorization. V1 makes it nonnegative. At \(m=2D+b-1\), the bracket is \(2/m-1/(m-1)>0\). |
| Exchange lemma X, lines 104–138 | **CORRECT** | The root-term difference is \(\min(2(P-b),2A)q(T)\). The case divisions and breakpoint substitutions give the stated positive margins. The restriction on \(b=1\) in part (iii) is essential. |
| Digit formula and G1, lines 140–171 | **CORRECT** | Following the GFB recursion gives the digit formula. The decreasing term supplies a strict negative contribution, and the remaining geometric sum is \(1/J-1/2^p\). The final reciprocal inequality holds throughout the stated range. |
| Proposition 2, one power-of-two part, lines 175–192 | **CORRECT** | Decreasing induction on the exponent makes the same-total comparison available before it is used. All other induction calls have smaller total size. The type-L case with \(b=1\) is covered by X(iii) or G1. |
| C2, lines 206–228 | **CORRECT** | The three subcases cover both parts below \(P\), both above \(P\), and the mixed case. Coefficient signs justify the monotonicity bounds; zero margins at constant weights are allowed. |
| C3, lines 231–252 | **CORRECT** | The cases \(y\le u\) and \(y\ge u\) cover the range, including their shared boundary. The two displayed rearrangements and breakpoint arguments give nonnegative margins. |
| C4, lines 254–275 | **CORRECT** | For \(r<Q\), the first two positive terms dominate the absolute-difference term. For \(r\ge Q\), \(e\ge2Q\), and the lower bound \(1/5-1/4+2/9\) is strictly positive. |
| Strictness in Proposition 2, lines 277–279 | **CORRECT** | At \(m=n-1\), every smaller size receives the common value \(\mu\), while \(q(n)<\mu\). Every remaining non-GFB case therefore has a strictly positive margin. |
| Theorem E, lines 75–77 | **CORRECT** | Summing the split margins telescopes to \(C_q(T)-C_q(G_n)\). The decomposition extends optimality to \(w\). For uniqueness, a non-GFB split of size \(s\ge5\) is detected by the positive \(q_{s-1}\) coefficient; a size-four split is detected by \(q_4\), whose coefficient is \(3\delta_4\). |
| Infinite-sequence corollary, lines 23–25 | **CORRECT** | A negative increment of a concave nonnegative sequence would persist and eventually make the sequence negative. Thus \(g\) is nondecreasing. The separate \(n=4\) argument correctly resolves uniqueness there. |
| Examples and minimum closure, lines 27–41 | **CORRECT** | Positive mixtures preserve the hypotheses. Pointwise minima preserve all three conditions, because \((j-1)\min(w_1,w_2)=\min(g_1,g_2)\). The displayed counterexamples violate the intended individual hypotheses. |

**PROVED extreme-case check.** Extending X(iii) indiscriminately to \(b=1\) would be wrong. With \(A=3,P=2,b=1,m=3\), its margin is
\[
\frac14+\frac45-\frac23-\frac25=-\frac1{60}.
\]
The paper excludes that case and supplies G1 for it.

**COMPUTED supplied-program replay.** `check_proof.py 110` exited zero and reproduced its saved output byte for byte: Part 1 reported **2,243,296** checks and Part 2 **16,719**.

**Abstract/status/README comparison.** Lines 5, 9 and 287–319, the local README, and main README line 31 agree on the hypotheses, the \(n\ge5\) uniqueness restriction and the role of computation. They correctly identify the corollary’s \(n=4\) uniqueness argument as outside the Lean formalization. **No error found.**

---

**4. AMR-2026-031 — universal optimality for nonincreasing weights**

**Main theorem, with quantifiers.** For every integer \(n\ge3\), the GFB tree minimizes \(C_w\) for **every** nonnegative nonincreasing real sequence \(w(3),\ldots,w(n)\) if and only if
\[
n=2^k\quad\text{or}\quad n=3\cdot2^k
\]
for some integer \(k\ge0\).

The supplementary assertions give exact optimality conditions for arbitrary real weights at \(n=5,6,7\), and characterize simultaneous optimality for all sizes by split inequalities. No finite subset of those inequalities implies the entire infinite system, even under nonnegativity and monotonicity.

**COMPUTED independently.**

- For every \(3\le n\le64\), I tested all downward step weights. These generate the cone of nonnegative nonincreasing weights.
- The resulting universal-optimality list agreed exactly with the theorem.
- For every excluded \(n\) in that range, the theorem’s particular cutoff weight gave minimum zero and strictly positive GFB cost.
- Proposition 2 agreed with exact minimization for all weights in \(\{-2,-1,0,1,2\}^{n-2}\), at \(n=5,6,7\): **125 + 625 + 3,125 cases**.

**Proof audit.**

| Statement or step | Verdict | Re-derivation |
|---|---|---|
| Theorem 1(a), lines 23 and 37 | **CORRECT** | A power-of-two GFB tree has only equal splits, hence cost zero. Every tree has nonnegative cost. |
| Theorem 1(b), lines 24 and 39–43 | **CORRECT** | Only the root is unbalanced in the GFB tree, contributing \(2^kw(n)\). Since \(w(j)\ge w(n)\ge0\), every tree costs at least \(w(n)C_1(T)\ge2^kw(n)\). The weaker stated hypothesis is sufficient. |
| Theorem 1(c), lines 25 and 45–49 | **CORRECT** | A chain above a balanced \(2^k\)-leaf subtree has zero cutoff cost. The excluded GFB tree contains a subtree whose size is strictly between consecutive powers of two, at which the positive cutoff weights force positive cost. |
| Proposition 2, lines 57–89 | **CORRECT** | The lists contain respectively 3, 6 and 11 shapes. Subtracting GFB cost yields the displayed inequalities. The omitted inequalities are the indicated nonnegative combinations. The nonnegative-weight simplifications follow. |
| Equivalent split system, lines 93–99 | **CORRECT** | Necessity compares the GFB tree with a tree having GFB children. Sufficiency sums the split margins and telescopes. |
| Two necessary-condition examples, lines 101–107 | **CORRECT** | The GFB recurrences give the displayed formulas. At \(r=D/2\), the comparison remains valid. |
| Proposition 3, lines 118–126 | **CORRECT** | Choose a cutoff beyond every size occurring in a finite proposed subsystem. Below it, all selected inequalities reduce to constant-weight optimality. The next split \((2^k,1)\) violates its inequality, with left side zero and right side \(k-1>0\). |

The zero weight is a useful boundary: universal optimality does not imply uniqueness, and the report does not assert uniqueness here.

**COMPUTED supplied-program replay.** `check_exact.py` exited zero and reproduced its complete saved output byte for byte, including the table of retained inequalities.

**Abstract/status/README comparison.** The abstract at line 9 correctly restricts the finite-obstruction statement to finite portions of the displayed system. Line 126 explicitly avoids claiming that no short parametrized characterization could exist. The status box, local README and main README line 32 distinguish Theorem 1’s Lean proof from the unformalized supplements. **No error found.**

---

**5. AMR-2026-032 — cardinality versus affine dimension of MSTD sets**

**Main results, with quantifiers.** For each integer \(d\ge1\), let \(m(d)\) be the least cardinality of a finite set of affine dimension \(d\), in a rational vector space, satisfying \(|A+A|>|A-A|\).

The claims are:

\[
m(d)\ge2d-64\sqrt d\qquad(d\ge1),
\]
\[
m(d)\le6d-1\qquad(d\ge2),
\]
and, for every integer \(t\ge1\),
\[
m(3t+1)\le16t+5,\quad
m(3t+2)\le16t+11,\quad
m(3t+3)\le16t+17.
\]

Also:

- \(13\le m(3)\le15\).
- Every MSTD set \(A=P\cup\{e\}\) of dimension \(d\), where \(P=c-P\) and \(e\notin P\), satisfies \(|A|\ge3(d-1)+1\).
- For every integer \(k\ge11\), there are infinitely many rational-affine equivalence classes of MSTD sets of \(k\) integers. This last statement is attributed to Zhu and is the statement formalized in the supplied Lean file.

**COMPUTED independently from definitions.**

| Construction | \(|A|\) | Dimension | \(|A+A|\) | \(|A-A|\) |
|---|---:|---:|---:|---:|
| Planar block | 11 | 2 | 48 | 47 |
| Three-dimensional example | 15 | 3 | 96 | 95 |
| Four-dimensional block | 21 | 4 | 182 | 181 |
| Two glued four-dimensional blocks | 37 | 7 | 566 | 565 |
| Three glued four-dimensional blocks | 53 | 10 | 1,166 | 1,165 |

All dimensions were checked with exact rational elimination.

I also checked:

- The symmetric-plus-one-point criterion on **168** small planar cases.
- Steps 1–4 of the asymptotic lower-bound argument on **400** independently constructed exact configurations in dimensions \(1\) through \(8\). These included configurations deliberately containing midpoint and triple relations.
- The bounds on triangles and common edges that `lower.py` itself does not assert.

The final bound \(2d-64\sqrt d\) is vacuous in these small dimensions. These tests exercise its counting machinery; the general lower bound rests on the proof.

**Proof audit.**

| Statement or step | Verdict | Re-derivation |
|---|---|---|
| Freiman-dimension remark, line 26 | **CORRECT** | The finite system of additive equalities has a rational realization of maximal dimension. Generic rational projections preserve all finitely many required inequalities between distinct sums. Hence projecting to any smaller positive dimension preserves sum and difference cardinalities. |
| Lemma 4, lines 49–56 | **CORRECT** | With \(T=(P+P)\cup(P+e)\), one has \(A+A=T\cup\{2e\}\) and \(A-A=T\cup(P-e)\). Under \(2e\notin P+P\), no element of \(P-e\) can belong to \(P+e\). Thus the criterion is exactly the stated triple condition, and the excess is one. |
| Lemma 5, lines 58–60 | **CORRECT** | Triple representations survive inside each block. A cross-block representation of \(2e\) forces both summands onto the common line, where the shared-line hypothesis reduces it to a forbidden representation within one block. |
| Theorem 1(a), lines 62–86 | **CORRECT** | The blocks satisfy the criterion and span the claimed dimensions. Each four-dimensional block adds three dimensions and 16 new points; each planar block adds one dimension and six new points. This gives all displayed bounds. |
| Three-dimensional example, lines 88–98 | **CORRECT** | The five identities cover the required pairs. Direct exact counting gives \((96,95)\) and rank three. |
| Theorem 3, lines 100–102 | **CORRECT** | In the quotient by \(\mathbb Qe\), every outside pair occurs in a triple. Select triples successively introducing a previously unused pair. Their relations are independent because each introduces a nonzero new coefficient. At least \(m'/3\) relations are selected among \(m'\) pair variables, so \(d-1\le2m'/3\), yielding the claimed cardinality bound. |
| Lower-bound setup, line 106 | **CORRECT** | For \(D=d+1\), \(k\ge D\) already suffices. For \(k=0\), the set is affinely independent and has at least as many differences as sums. Thus \(1\le k<D\) is the remaining range. |
| Step 1, lines 110–112 | **CORRECT** | Inclusion–exclusion on \(I-I,W,-W\) uses overlap bounds \(2k,2k,4\alpha+2k\). The uniqueness assertions follow from affine independence with the coefficient sum fixed. |
| Step 2 and inequality (1), lines 114–118 | **CORRECT** | Count the three sum types and subtract the \(\alpha\) pair sums already represented in \(I+I\). Combining the two cardinality estimates gives exactly (1). |
| Step 3(i), line 123 | **CORRECT** | An edge of \(F\) belongs to a unique fibre. Within a neighbourhood, only fibres associated with a summand of the corresponding pair can contribute edges. Each neighbour contributes to at most two such fibres. |
| Step 3(ii), lines 124–129 | **CORRECT** | The zero-, one- and two-cancellation cases cover the rooted triangles. In the two-cancellation case, an off-root vertex determines the midpoint root; specifying the other off-root vertex therefore identifies the rooted triangle. The resulting count is at most \(k^2\). |
| Step 3(iii), line 130 | **CORRECT** | Without cancellation, a vertex gives at most three choices. In the cancellation case, the other endpoint’s half-integral coordinate pattern identifies the edge. Together these give \(4k\). |
| Step 4, lines 132–140 | **CORRECT** | Remove at most \(4k\) common edges. The ordered overlap count is at most \(6k^2+8\alpha\le10k^2\). Averaging over vertices of \(G\)-degree at least \(\sqrt k\), and discarding at most \(k^{3/2}\) edges, gives \(\sum s(y)\ge2\alpha-12k^{3/2}\). The degree identity then gives the displayed estimate. |
| Completion of Theorem 1(b), lines 143–147 | **CORRECT** | Substitution gives \(\tfrac12(D-k)(D+3k)<12D^{3/2}+16D\), hence \(D-k<24\sqrt D+32\). The final weakening follows from \(24\sqrt{d+1}+30\le(24\sqrt2+30)\sqrt d<64\sqrt d\). |
| Lemma 6, lines 155–162 | **CORRECT** | The representation-multiplicity identities and the two integer quadratic lower bounds give both displayed lower estimates for \(\Sigma\). Twice the first plus the second yields the claimed bound. At \(n=12\), the required total weight is 28, giving the stated centre counts. |
| Theorem 2’s search reduction, lines 164–191 and `SEARCH.md:14–36` | **CORRECT, computer-assisted** | Quotients cannot increase \(|(E+E)\setminus T|\). Marked differences are required to remain distinct and outside \(T\), so their pruning is safe. Coincident points, excessive representation multiplicity and insufficient dimension are also safe rejection conditions. The centre-orbit reduction preserves an admissible representative of every configuration. |
| Modular arithmetic, line 175 and `SEARCH.md:34–36` | **CORRECT** | For the twelve-point searches, existing relations have rank at most six, and an additional equality needs rank at most seven. In the final-direction comparison, two additional rows are considered only when existing rank is at most five. Thus the stated order-seven minor bound suffices. Packing nine 14-bit coordinates also fits in 128 bits. |
| Lean theorem description, lines 193–201 | **CORRECT as a statement match** | `AffEq`, `classes` and `infinite_classes` express rational affine equivalence, cardinality \(k\), MSTD, and infinitude for every \(k\ge11\). I did not compile Lean. |

The condition \(P\ne\varnothing\) in Lemma 4 is necessary: with \(P=\varnothing\), its two conditions would be vacuous while a singleton is not MSTD. The paper includes the condition.

**COMPUTED fresh search replays.** I compiled the supplied C++ programs and obtained byte-for-byte agreement with the saved logs:

| Twelve-point case | Fresh states | Found |
|---|---:|---:|
| \(p=11\) | 2,740 | 0 |
| \(p=10\) | 807,542 | 0 |
| \(p=9\) | 579,505 | 0 |
| \(p=8\), one further centre | 897,686 | 0 |
| \(p=7\), two further centres | 256,049 | 0 |
| \(p=6\), part 0 of 40 | 159,469 | 0 |
| \(p=6\), part 39 of 40 | 127,784 | 0 |

`check_logs.py` and `check_controls.py` also exited zero. The latter reproduced the twelve control settings and the 48/16 split of fifteen-point configurations.

I did **not** rerun the other 38 parts of the \(p=6\) search, the entire eleven-point search, or the redundant \(p=8\) search without imposed centres. Their saved-log checks are not described here as fresh searches.

**Abstract/status/README comparison.** The abstract distinguishes the proved asymptotic bounds, the computer-assisted \(m(3)\) lower bound and the separate Lean theorem. The status box and main README line 33 do not claim that the dimension bounds are formalized. The conjecture \(m(3)=15\) remains explicitly **CONJECTURED**.

Apart from the `lower.py` comment identified above, I found no overstatement. The primary Zhu record was inaccessible during this audit, so its attribution and full classification were not independently reverified from that source.

---

**6. AMR-2026-033 — MB trees for nondecreasing weights**

**Main theorems, with quantifiers.** For every integer \(n\ge3\) and every nonnegative nondecreasing weight sequence on \(\{3,\ldots,n\}\), the MB tree minimizes \(C_w\) among all rooted binary trees with \(n\) leaves.

More generally, for every real split-cost function on the stated finite domain satisfying
\[
h(0,j)=0,\qquad h(1,j)\ge0,
\]
with \(h(1,j)\) nondecreasing, and
\[
h(d,j)\ge d\,h(1,j)\qquad(d\ge2),
\]
the MB tree minimizes the total split cost. If the last inequality is strict for every admissible \(d\ge2\), it is the unique minimizing shape.

**COMPUTED independently.**

- Every upward step weight through \(n=64\), including identically zero weights.
- Lemma 3 for every \(1\le a+b\le96\), \(a\ge b\ge0\), and \(3\le s\le97\): **228,000 cases**.
- **200** separately generated costs satisfying Theorem 2, with \(3\le n\le40\).
- Strict costs with identically zero baseline \(h(1,j)\), verifying that the uniqueness argument does not need a positive baseline.

No counterexample occurred.

**Proof audit.**

| Statement or step | Verdict | Re-derivation |
|---|---|---|
| Threshold decomposition, lines 42–48 | **CORRECT** | The coefficients are the nonnegative first differences of \(w\). Summation recovers each weight value. |
| MB recursion, lines 50–54 | **CORRECT** | An even node contributes zero imbalance; an odd node contributes one precisely when it reaches the threshold. |
| Lemma 3 parity identities, lines 67–82 | **CORRECT** | Substituting the even/odd recurrences gives all four rows, with the equal-parts case handled separately. |
| Lemma 3(P), lines 84–88 | **CORRECT** | The only problematic parity case is even/odd below the threshold. Adjacent parts give the MB split; larger differences invoke Q. |
| Lemma 3(Q), lines 90–103 | **CORRECT** | Smaller differences of two provide two units when the smaller part plus one remains below threshold. Differences of at least three invoke the smaller-sum Q hypothesis. The four parity cases supply the required unit without circular induction. |
| Theorem 1, line 61 | **CORRECT** | Induction on subtree size and P establish optimality for each threshold, then the nonnegative decomposition establishes the result for all weights. |
| Theorem 2, lines 21–29 | **CORRECT** | Every tree’s \(h\)-cost dominates its linear baseline cost, with equality on MB trees. Under strictness, equality forbids every imbalance of at least two, characterizing the MB shape. |
| Proposition 4(a), lines 109–114 | **CORRECT** | At \(2^k-1,2^k,2^k+1\), the GFB and MB shapes agree recursively. Otherwise the root-only weight gives GFB cost at least two and MB cost at most one. |
| Proposition 4(b), lines 112–116 | **CORRECT** | The cutoff construction has a zero-cost competitor. Outside powers of two and the exceptional size three, the MB children cannot both be powers of two, forcing positive cutoff cost. |
| Examples, lines 31–38 and 118–120 | **CORRECT** | Their costs follow directly from the indicated splits. |

**PROVED extreme-case check.** The stronger claim Q with \(a-b\ge2\) would be false: for \(s=3,a=4,b=2\), \(M(6)=2\) and \(M(4)=M(2)=0\), so \(S(4,2)=0\). The paper correctly requires \(a-b\ge3\).

**COMPUTED supplied-program replay.** `check_mb.py` exited zero, reproduced the saved output byte for byte and reported **1,418,375** checks.

**Abstract/status/README comparison.** The abstract does not claim uniqueness for arbitrary nondecreasing linear weights. Its uniqueness assertion is attached to strict domination in the generalized theorem. The status box, local README and main README line 34 correctly distinguish Proposition 4 and the finite reciprocal-weight experiment from the formalized theorems. **No error found.**

---

**7. AMR-2026-034 — weighted quadratic Colless costs**

**Main theorems, with quantifiers.** For every integer \(n\ge3\) and every real weight sequence with \(w(3)\ge0\) and \(jw(j)\) nondecreasing on \(\{3,\ldots,n\}\), the MB tree minimizes
\[
Q_w(T)=\sum_v(a_v-b_v)^2w(n_v).
\]
If \(jw(j)\) is strictly increasing, it is the unique minimizing shape.

For every admissible split-cost function with \(h(0,j)=0\), \(h(1,3)\ge0\), \(jh(1,j)\) nondecreasing and
\[
h(d,j)\ge d^2h(1,j),
\]
the MB tree is optimal. Strict domination for every admissible \(d\ge2\) implies uniqueness.

For every real \(q>1\) and every real-valued \(f\) with \(f(0)=0,f(1)>0\), MB fails to minimize the cost \(f(d)j^{-q}\) for infinitely many leaf counts. Consequently, for every real \(p\ge2\), MB is optimal for \(d^pj^{-q}\) for every leaf count exactly when \(q\le1\).

**COMPUTED independently.**

- Every reciprocal threshold weight through \(n=64\), including zero weights.
- Lemma 4(P), Q and Q′ for every \(1\le a+b\le96\), \(a\ge b\ge0\), \(3\le s\le97\): **228,000 cases**.
- **200** separately generated generalized costs through \(n=40\), including strict cases and zero-baseline strict cases.
- The reciprocal-weight tie at \(n=6\): both MB and the \((4,2)\) tree cost \(2/3\).
- All three rational examples in Section 4:
  \[
  -\frac19,\qquad-\frac{559}{11025},\qquad-\frac{4751}{245025}.
  \]

**Proof audit.**

| Statement or step | Verdict | Re-derivation |
|---|---|---|
| Threshold decomposition, lines 56–62 | **CORRECT** | Apply first-difference decomposition to \(jw(j)\), then divide by \(j\). Its initial coefficient is \(3w(3)\). |
| Lemma 4 identities, lines 94–114 | **CORRECT** | The square-completion identity gives the two mixed-parity losses \(L(y)\), \(L(x)\), and the odd/odd loss is \(4/n\). Equal and adjacent parts are correctly separated. |
| Q′, lines 116–120 | **CORRECT** | A difference of two gives \(M(x'+y')=2M(y'+1)=0\). Larger differences use Q. |
| Lemma 4(Q), lines 122–133 | **CORRECT** | Q′ supplies the positive terms needed to absorb the parity losses. The smallest odd/even boundary has \(T=1\), where \(4/(T+1)=6/n\); the nonstrict inequality is therefore appropriate. |
| Lemma 4(P), lines 135–141 | **CORRECT** | The below-threshold exceptional cases are handled separately. Above threshold, the mixed-parity comparisons reduce to \(D(D+1)\ge0\) and \(D(D-1)\ge0\), and the odd/odd comparison is the reciprocal AM–HM inequality. |
| Theorem 1 optimality, line 81 | **CORRECT** | Induction on subtree size proves optimality for threshold weights; decomposition proves the general case. |
| Theorem 1 uniqueness, line 83 | **CORRECT** | A deepest non-MB split has MB children and size \(s\ge4\). At threshold \(s\), its cost is at least \(4/s\), while the MB subtree costs at most \(1/s\). Strictly positive threshold coefficients preserve this strict difference up to the root. |
| Theorem 2, lines 23–31 | **CORRECT** | Comparison with the quadratic baseline proves optimality. Strict domination makes every non-MB split incompatible with equality. |
| Lemma 5, lines 145–155 | **CORRECT** | The odd base gives \(A_0=-2f(1)w(m_0)\); doubling adds exactly the two neighbouring weights. This telescopes to the stated formula. |
| Proposition 3, lines 157–169 | **CORRECT** | The finite geometric sum is strictly smaller than its infinite upper bound. This supplies a strict negative cost difference even when condition (1) is an equality. For sufficiently large odd \(m_0\), the bracket is positive; all sufficiently large \(k\) then qualify. |
| Corollary, lines 43–45 | **CORRECT** | For \(q\le1\), \(jh(1,j)=j^{1-q}\) is nondecreasing and \(d^p\ge d^2\). For \(q>1\), Proposition 3 applies. |
| Necessary conditions and bound (2), lines 47–52 and 181–193 | **CORRECT** | The \(k=0\) formula gives the stated odd-size necessary condition. Convexity supplies the geometric lower bound for \(\Delta\); rearrangement gives (2). |

**PROVED extreme-case checks.**

- Strict increase cannot be discarded from the linear-weight uniqueness conclusion: \(w(j)=1/j\) gives the \(n=6\) tie above.
- Q cannot be extended to imbalance two: at \(s=3,(a,b)=(4,2)\), the quadratic margin is zero.
- The \(k=0\) case in Proposition 3 is valid. Its finite sum is zero and is strictly below the positive infinite-series bound.

**COMPUTED supplied-program replay.** `check_sq.py` exited zero and reproduced its saved output byte for byte, reporting **2,198,416** checks. This includes the certified first failures at \(n=1280\) for \(d^3j^{-1.01}\) and \(n=4608\) for \(d^4j^{-1.01}\).

The first-failure method is sufficient for a global claim: at the smallest counterexample size, every proper subtree has an MB minimizer, so considering root splits with MB children loses no candidate.

**Abstract/status/README comparison.** The abstract correctly allows decreasing \(w\) while requiring monotonicity of \(jw(j)\). It states the \(q>1\) failure for infinitely many sizes, rather than for every size. The status box and main README line 35 correctly say that the optimality theorems are formalized but the infinite failure statement is not. **No error found.**

---

**8. Prior-work search during the last six months**

The target publication window was **2026-06-26 through 2026-12-26**. Searches were performed on 2026-12-26. Date-filtered searches sometimes returned older material; I checked publication dates where available rather than treating every result as recent.

| Reports | Topic queries used across web, arXiv, Zenodo and GitHub searches |
|---|---|
| 029 | “most frequent subsequences”, “maximal number of subword occurrences”, Fang, “Conjecture 5.5”, periodic, cyclic |
| 030 | Colless, concave weights, greedy from the bottom |
| 031 | Colless, nonincreasing, monotone weights, greedy from the bottom |
| 032 | MSTD, affine dimension, Freiman dimension, “more sums than differences”, Zhu, \(2d\) |
| 033 | Colless, maximally balanced, weighted, nondecreasing |
| 034 | weighted quadratic Colless, quadratic Colless, minimum |

I also searched `the-omega-institute/trureturing` and Left to Solve pull requests using Colless, MSTD, subsequence and Fang’s paper identifier.

**Results relevant to report 029.** Bruda’s June 2026 paper concerns enumeration with a **fixed pattern and fixed occurrence count**; its abstract does not identify the eventual maximizer classification studied here. The related trureturing record likewise concerns maximum polynomial degree in that enumeration problem. I found no retrievable record containing the length-16 classification. [Bruda, *Enumerating binary words restricted by subsequence frequency*](https://arxiv.org/abs/2607.02578)

Fang’s cited source and its journal reference match the report. Care is needed with version numbering: an older conference version assigns “Conjecture 5.5” to a different conjecture. The report cites the later paper whose periodic-maximizer statement has the intended number. [Fang, *Maximal number of subword occurrences in a word*](https://arxiv.org/abs/2406.02971)

**Results relevant to reports 030, 031, 033 and 034.** I found no retrievable recent record stating their general weighted optimality theorems. A recent related record, *Basis statistics for phylogenetic tree shape*, describes means, variances and covariances; I reached its abstract through an index, not its full primary text. That is insufficient to certify absence of overlap throughout the paper. [Indexed abstract](https://papers.cool/arxiv/2610.40894)

The accessible background sources support the distinctions made in the reports:

- Fischer–Hamann–Wicke’s Theorem 3.8 treats a function of imbalance alone and gives the stated convexity/uniqueness criterion. [*Metaconcepts of rooted tree balance*, Theorem 3.8](https://arxiv.org/html/2506.08614v3#S3.Thmtheorem3.8)
- Cleary–Fischer–St. John study subtree-size functionals and GFB trees. [*The GFB Tree and Tree Imbalance Indices*](https://arxiv.org/abs/2502.12854)
- Coronado–Mir–Rosselló introduce the unweighted quadratic index cited by report 034. [*Squaring within the Colless index yields a better balance index*](https://arxiv.org/abs/2007.14731)

These background papers are older than the requested window. GitHub hits also included software implementations and conditional-moment calculations; I did not identify a duplicate of the four weighted theorems.

**Results relevant to report 032.** Recent retrievable material included Chu’s work on Fibonacci discrepancy of MSTD sets. Its stated question differs from minimizing cardinality at a specified affine dimension. [Chu, *When Undergraduates Become Discoverers*](https://arxiv.org/abs/2612.25432)

The Left to Solve MSTD hit examined a different sum–difference inequality and used product constructions; its description did not state the dimension bounds under audit. [Pull request 217292](https://github.com/lefttosolve2/open-math-agents/pull/217292)

I did not identify a new duplicate of Theorems 1 or 3, or of the \(13\le m(3)\le15\) result. This is a bounded search result, not a novelty certification.

**Unreachable sources and search limitations.**

- Zenodo records **25297494** and **25128305** could not be opened.
- The attempted Zenodo records API, DataCite queries and arXiv export API returned retrieval errors.
- The primary arXiv pages for **2608.22189** and **2610.40894** could not be opened directly. Search indexes exposed abstract-level information.
- Therefore Zhu’s full classification and attribution were **not independently checked from its primary record** in this audit.
- GitHub search results and accessible abstracts do not constitute an exhaustive literature review.

---

**9. Verification limits and retained evidence**

The independent programs and logs retained in the working folder are:

- `audit_exact.py`, `audit_exact.log`
- `audit_extended.py`, `audit_extended.log`
- `audit_shifts.py`, `audit_shifts.log`

Fresh supplied-program outputs are retained under `replay_029_*.log`, `rerun_check*.log` and `rerun_032_*`.

Numerical workers were run serially and single-threaded. Every completed individual checker/search invocation finished within five minutes. The recorded peak child RSS for the C++ compilation/search batch was below 156 MB. An optional address-space-limit setup failed with `ValueError` before executing a checker; that failed setup is not counted as verification evidence.

I inspected the principal Lean statements but did not run Lean or independently reproduce their axiom reports. I also did not complete a fresh replay of every MSTD search partition. These limitations do not supply counterexamples or mathematical gaps, but they limit the independence of the computational confirmation.

**The only correction I recommend from this audit is the coverage comment in `mstd-dimension/programs/lower.py:1`. No main theorem needs correction on the evidence obtained here.**
