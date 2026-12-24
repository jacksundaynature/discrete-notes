# REQ-490 — Confirmation review of AMR-2026-031

**Verdict: CORRECT.** Theorem 1, Proposition 2, the equivalent inequality system, both families of examples, and the exact table are correct. The Lean correspondence table accurately describes `WExact.lean` at source level. Both requested Python executions reproduced the saved outputs exactly.

No unresolved mathematical **GAP** or **WRONG** claim was found. The statement labelled **Conjecture** in Section 4 is clearly distinguished from proved results; moreover, it follows from Theorem 1(c), as proved below.

References `P:Lx`, `W:Lx`, and `C:Lx` mean line \(x\) of the frozen `paper.md`, `lean/WExact.lean`, and `programs/check_exact.py`. This is a confirmation review with independently written computational checks, not a blind review. Lean was not run.

## 1. Verdict by requested item

| Item | Verdict | Finding |
|---|---|---|
| Theorem 1(a), P:L23, L37 | **CORRECT — PROVED** | Every split is balanced, so GFB has cost zero. Nonnegative weights give nonnegative cost to every competitor. |
| Theorem 1(b), P:L24, L39–43 | **CORRECT — PROVED** | Theorem E for constant weight \(1\) gives the required Colless minimum. The weaker hypothesis stated in (b) suffices. |
| Theorem 1(c), P:L25, L45–47 | **CORRECT — PROVED** | The proposed competitor has zero cost; GFB contains a subtree of positive cost. |
| Classification for every \(n\ge1\) | **CORRECT — PROVED** | The paper states \(n\ge3\); sizes \(1,2\) each have one shape and are powers of two. Lean includes them explicitly. |
| Proposition 2, P:L55–89 | **CORRECT — PROVED** | All tree costs, necessary and sufficient conditions, redundancy identities, and nonnegative-weight reductions are correct. |
| Equivalent system, P:L93–99 | **CORRECT — PROVED** | Necessity follows by comparison; sufficiency follows by telescoping. |
| Two inequality families, P:L101–107 | **CORRECT — PROVED** | Both formulas have the correct coefficients and parameter ranges. |
| Exact table, P:L109–114 | **CORRECT — NUMERICAL, exact arithmetic** | Reproduced, with independent rational implication certificates and witnesses for retained inequalities. |
| Thirteen-leaf example, P:L116 | **CORRECT — PROVED** | The inequality is violated by \(1/30\); the two relevant costs are \(31/30\) and \(1\). |
| Conjecture wording, P:L118–120 | **CORRECT as labelled** | Explicitly marked conjectural, with limited evidence acknowledged. A proof is available below. |
| Lean correspondence, P:L124–133 | **CORRECT at source level** | Statements and proof dependencies match. No compilation or fresh axiom report is claimed. |
| Requested checker and control | **CORRECT — NUMERICAL** | Normal execution exited \(0\); control exited \(1\) with eight failures. Both outputs match the saved files byte for byte. |

## 2. Theorem 1

### (a) Powers of two

**CORRECT — PROVED.** For \(n=2^k\), the recursive GFB split is
\[
(2^{k-1},2^{k-1}),
\]
and the same property holds recursively below the root. Thus every imbalance coefficient is zero:
\[
C_w(G_{2^k})=0.
\]
For \(w\ge0\), every summand in every tree is nonnegative. This proves P:L37 without any monotonicity assumption.

Sizes \(1\) and \(2\) also have cost zero and a unique shape.

### (b) Three times a power of two

**CORRECT — PROVED.** For \(n=3\cdot2^k\), GFB has root split
\[
(2^{k+1},2^k),
\]
with balanced subtrees. Therefore
\[
C_w(G_n)=2^k w(n).
\]

The constant weight \(1\) satisfies Theorem E: \((j-1)w(j)=j-1\) is nondecreasing and concave. Consequently,
\[
C_1(T)\ge C_1(G_n)=2^k.
\]
Under precisely the weaker hypothesis in P:L24,
\[
0\le w(n)\le w(j)\qquad(3\le j\le n),
\]
we obtain
\[
C_w(T)\ge w(n)C_1(T)\ge2^k w(n)=C_w(G_n).
\]
Both inequalities have the required sign.

The familiar identity \(c(2m)=2c(m)\) is consistent with this argument. Doubling every leaf of \(G_m\) into a cherry produces \(G_{2m}\): existing split sizes and imbalance coefficients double, and the new cherries contribute zero. Since Theorem E makes both GFB trees Colless minimizers, their minimum costs satisfy that identity. In particular,
\[
c(3\cdot2^k)=2^k.
\]
The paper’s direct argument does not require a separate invocation of this recurrence.

### (c) All other sizes

**CORRECT — PROVED.** Write
\[
n=2^k+r,\qquad 0<r<2^k,\qquad r\ne2^{k-1},
\]
and put \(w(j)=\mathbf1_{\{j\le2^k\}}\).

Attach \(r\) single leaves successively above a balanced tree of size \(2^k\). Its unbalanced vertices all have size greater than \(2^k\), where the weight vanishes. Hence its cost is zero.

Any zero-cost tree of size at most \(2^k\) must have balanced splits everywhere, since every relevant weight is \(1\). Induction then makes its leaf count a power of two.

For GFB:

- If \(r<2^{k-1}\), one child has size \(2^{k-1}+r\).
- If \(r>2^{k-1}\), one child has size \(r\).

In either case that child’s size lies strictly between consecutive powers \(2^{k-1}\) and \(2^k\). Its cost is therefore positive. All remaining contributions are nonnegative, so GFB has positive cost and loses to the zero-cost competitor.

The claim \(k\ge2\) in P:L45 is correct: the only intervening integer for \(k=1\) is the excluded size \(3\).

## 3. Proposition 2

**CORRECT — PROVED.**

Let \(\mathcal C_m\) denote the multiset of costs of all unordered shapes with \(m\) leaves. Exhaustion by root splits gives
\[
\mathcal C_3=\{w_3\},\qquad
\mathcal C_4=\{0,\ w_3+2w_4\},
\]
and
\[
\mathcal C_5=
\{w_3+w_5,\ 3w_5,\ w_3+2w_4+3w_5\}.
\]
This also verifies the four-leaf assertion in P:L55.

For six and seven leaves, the complete root decompositions are:

| Size | Root split | Costs contributed |
|---:|---|---|
| 6 | \((5,1)\) | \(4w_6+\mathcal C_5\) |
| 6 | \((4,2)\) | \(2w_6+\mathcal C_4\) |
| 6 | \((3,3)\) | \(2w_3\) |
| 7 | \((6,1)\) | \(5w_7+\mathcal C_6\) |
| 7 | \((5,2)\) | \(3w_7+\mathcal C_5\) |
| 7 | \((4,3)\) | \(w_3+w_7+\mathcal C_4\) |

Thus there are exactly \(3,6,11\) shapes for \(n=5,6,7\), respectively. Expanding these expressions reproduces every cost in P:L65–78.

### Five leaves

The GFB cost is \(w_3+w_5\). Its two competitor differences are
\[
2w_5-w_3,\qquad 2(w_4+w_5).
\]
These give exactly P:L59.

### Six leaves

The GFB cost is \(2w_6\). The five differences are
\[
\begin{aligned}
&2(w_3-w_6),\\
&w_3+2w_4,\\
&w_3+w_5+2w_6,\\
&3w_5+2w_6,\\
&w_3+2w_4+3w_5+2w_6.
\end{aligned}
\]
The last expression is the sum of the second and fourth. Hence the four conditions in P:L60 are necessary and sufficient.

### Seven leaves

Write the six left sides, with every condition expressed as nonnegativity, as
\[
\begin{aligned}
J_1&=-w_3+3w_5+2w_7,\\
J_2&=-w_3+2w_6+4w_7,\\
J_3&=-w_3+3w_5+4w_6+4w_7,\\
J_4&=w_3+2w_4,\\
J_5&=w_3+4w_7,\\
J_6&=w_5+4w_6+4w_7.
\end{aligned}
\]
The first six competitors in P:L75–76 give precisely these differences from \(w_3+w_7\).

The remaining four differences are
\[
J_3+J_4,\qquad
J_1+J_4,\qquad
J_2+J_4,\qquad
\frac{J_1+J_5}{3}.
\]
This verifies every redundancy identity in P:L84–87.

For nonnegative weights, the stated reductions follow immediately. In the seven-leaf case,
\[
J_3=J_1+4w_6+2w_7,
\]
so \(J_3\ge0\) follows from \(J_1\ge0\). No monotonicity assumption is needed in Proposition 2.

## 4. Section 4

### Equivalent inequality system

**CORRECT — PROVED.** Put \(F(m)=C_w(G_m)\), including \(F(1)=F(2)=0\).

Necessity follows by comparing \(G_{a+b}\) with the tree whose children are \(G_a,G_b\).

For sufficiency, apply the displayed inequality at every vertex of an arbitrary tree. At a vertex with child sizes \(a,b\), it reads
\[
(a-b)w(a+b)\ge F(a+b)-F(a)-F(b).
\]
Summing cancels every internal subtree value except the root value. Leaves contribute \(F(1)=0\); omitted size-two vertices have zero contribution and \(F(2)=0\). Thus
\[
C_w(T)\ge F(n).
\]
This works for arbitrary real weights.

### First inequality family

**CORRECT — PROVED.** The GFB recursion gives
\[
F(2^k+1)=\sum_{i=1}^{k}w(2^i+1).
\]
The competitor with split \((2^k,1)\) has cost
\[
(2^k-1)w(2^k+1).
\]
Subtracting the GFB cost yields exactly P:L104:
\[
(2^k-2)w(2^k+1)\ge
\sum_{i=1}^{k-1}w(2^i+1).
\]

### Second inequality family

**CORRECT — PROVED.** For \(D/2\le r<D\),
\[
F(D+r)=(D-r)w(D+r)+F(r),
\]
and
\[
F(2D+r)=r\,w(2D+r)+F(D+r).
\]
The split \((2D,r)\) gives competitor cost
\[
(2D-r)w(2D+r)+F(r).
\]
Its difference from GFB is
\[
(D-r)\bigl(2w(2D+r)-w(D+r)\bigr).
\]
Since \(D-r>0\), the resulting condition is exactly P:L107.

The interpretation about falling by at most a factor two uses the nonnegative-weight setting under discussion.

### Exact table

**CORRECT — NUMERICAL, exact arithmetic.** Both the supplied computation and an independent certificate-based computation gave:

| \(n\) | Nonzero tree inequalities | Retained inequalities |
|---:|---:|---:|
| 5 | 2 | 1 |
| 6 | 4 | 1 |
| 7 | 6 | 2 |
| 8 | 9 | 2 |
| 9 | 12 | 2 |
| 10 | 16 | 3 |
| 11 | 20 | 4 |
| 12 | 25 | 4 |
| 13 | 30 | 6 |
| 14 | 36 | 7 |
| 15 | 42 | 9 |
| 16 | 49 | 9 |

The independent computation constructed GFB costs by repeatedly merging two smallest trees. It then generated the root-split inequalities directly.

For each row, I verified:

- Every removed inequality is an exact nonnegative rational combination of monotonicity, nonnegativity, and the final retained inequalities.
- Each retained inequality has a rational weight satisfying all the other retained inequalities and the background assumptions, while violating that inequality.

There were **201 exact redundancy identities** and **50 exact necessity witnesses**. All were checked again from the saved certificates. Floating-point linear programming only located candidate certificates; acceptance used exact rational arithmetic.

The table is correctly described as the result of the stated deletion procedure.

### Thirteen-leaf example

**CORRECT — PROVED.** Here
\[
F(13)=F(5)+3w_{13}=w_3+w_5+3w_{13},
\]
while the \((7,6)\) competitor has cost
\[
F(7)+F(6)+w_{13}
=w_3+w_7+2w_6+w_{13}.
\]
The comparison is therefore
\[
w_5+2w_{13}\le2w_6+w_7.
\]

For \(w(j)=\max(1/j,1/6)\), its left side exceeds its right side by \(1/30\). The GFB cost is \(31/30\), while the competitor costs \(1\).

### The conjecture can be promoted to a proposition

**CORRECT as a conjectural presentation; the statement is in fact PROVED by the preceding results.**

P:L118 explicitly says “Conjecture,” and P:L120 explicitly limits the evidence. There is no misleading presentation as a theorem. However, the following proof removes the need for conjectural status.

Take any finite subset of the displayed root-split inequalities. Let \(M\) bound every total size \(a+b\) occurring in that subset. Choose \(k\ge2\) with \(2^k\ge M\), and define
\[
w(j)=
\begin{cases}
1,&j\le2^k,\\
0,&j>2^k.
\end{cases}
\]
This weight is nonnegative and nonincreasing. Every selected inequality holds: it uses only weights equal to \(1\), and constant-weight GFB optimality follows from Theorem E.

But the inequality for the split \((2^k,1)\) fails:
\[
0=(2^k-2)w(2^k+1)
<
\sum_{i=1}^{k-1}w(2^i+1)=k-1.
\]
Thus no finite subset implies all the inequalities, even in the presence of the entire background monotonicity and nonnegativity system.

This concerns finitely many individual inequalities. It does not rule out a concise parameterized characterization.

## 5. Lean correspondence

**CORRECT at source level.** I inspected `WExact.lean` and the relevant imported tree definitions and Theorem E statements. I did not run Lean.

| Paper claim | Source correspondence |
|---|---|
| Theorem 1(a) | `cost_pow`, W:L27–38, proves zero GFB cost for every weight; `opt_pow`, W:L83–85, adds exactly the finite-domain nonnegativity assumption. |
| Theorem 1(b) | `cost_three`, W:L41–60, gives the stated cost. `opt_three`, W:L88–95, assumes precisely the weaker hypothesis of (b), invokes `thmE` with `hyp_one`, and applies `ge_colless`. |
| Counterexample weight | `step`, W:L98, is \(1\) up to the threshold and \(0\) above. W:L100–103 proves nonnegativity and monotonicity. |
| Zero-cost competitor | `exists_zero`, W:L106–115, constructs the balanced base followed by successive single-leaf attachments. |
| Zero-cost obstruction | `pow_of_zero`, W:L118–131, proves the power-of-two conclusion below the threshold. `shape_of_zero`, W:L134–175, derives the two permitted GFB size families. |
| Full classification | `exact_iff`, W:L179–204, states and proves the equivalence for \(N\ge1\). |

The global weight quantification in `exact_iff` is equivalent to the paper’s finite-domain formulation: any nonnegative nonincreasing weight on \(\{3,\ldots,N\}\) extends constantly beyond \(N\), and the cost depends only on its restriction.

The imported `BT.cost` includes size-two vertices, whose imbalance is zero, so it agrees with the paper’s cost. Ordered trees also cause no discrepancy: exchanging children preserves cost, and every unordered shape has an ordered representative.

The source contains no `sorry`, `admit`, `native_decide`, or new axiom declaration. W:L208–210 requests axiom reports for the three named theorems. Their actual reported axiom lists were not recomputed in this review. The statement that Proposition 2 and Section 4 are not formalized is accurate.

## 6. Computation and reproduction

### Supplied checker

**CORRECT — NUMERICAL.**

| Execution | Exit code | Result |
|---|---:|---|
| `check_exact.py` | 0 | Ends with `ALL OK`; byte-identical to `data/check_exact.txt`. |
| `check_exact.py control` | 1 | Reports eight failures; byte-identical to `data/check_exact_control.txt`. |

The control detects the altered seven-leaf condition through the tree-inequality, combination, coverage, and sampled-condition checks. Removing \(12\) from the special-size list produces:
```text
FAIL Theorem 1 12
FAIL counterexample 12
```
The latter is expected because the altered classification wrongly treats \(12\) as requiring the counterexample.

The normal run covers the ranges described in P:L139–145, including the 1,660 weights under the weaker hypothesis of (b).

### Independent checks

**NUMERICAL, with exact arithmetic for accepted results.** The independent program imports none of the supplied checker. It confirmed:

- All \(3,6,11\) unordered shapes for \(n=5,6,7\), including every cost vector.
- Proposition 2 on every signed integer weight in \([-3,3]^{n-2}\): respectively \(343\), \(2,401\), and \(16,807\) cases.
- The shortened conditions on every weight in \(\{0,1,2,3\}^{n-2}\): respectively \(64\), \(256\), and \(1,024\) cases.
- The classification using **39,204** size/threshold comparisons with \(3\le n,s\le200\), comparing Huffman-constructed GFB costs with independent minimization over all root splits.
- The stated counterexamples throughout the applicable sizes up to \(200\).
- Every table row and the thirteen-leaf example.
- All four SHA-256 values listed in the README.

The programs, rerun outputs, independent output, and rational certificates are retained in the assigned working folder as `independent_review.py`, `rerun_exact.txt`, `rerun_control.txt`, `independent_review.txt`, and `table_certificates.json`.

## 7. Disposition

The requested mathematical claims are **CORRECT**, and the computational results were reproduced. No mathematical repair is required.

The substantive improvement is to replace P:L118–120’s conjecture with the proved finite-subset obstruction above. Literature searches were not repeated, and this review makes no novelty claim.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about the text of [AMR-2026-031](../papers/colless-monotone-weights/paper.md) before its last changes; its line numbers refer to that version. The statement that was a conjecture there is now Proposition 3 in Section 4 of the paper, with the proof given in the report. This change and the other changes made after the report, which concern the abstract and the descriptions of the review, were not reviewed. The programs written for the review are not included. The report above is unchanged. SHA-256 of the original report: `84e3db3197c115dc4f60f80c1515a1842a6de9a8aae82d2dc5c41377ef44dd5f`.
