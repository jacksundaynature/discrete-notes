# REQ-483 — Confirmation review of the Theorem E paper

**Verdict: CORRECT.** The English paper preserves the mathematical argument accepted in ANS-473. The new \(n=5\) characterization, closure under pointwise minimum, example outside Theorem B, and Section 5 remarks are correct. The Lean correspondence table accurately distinguishes the formalized results from the written proofs.

No unresolved mathematical **GAP** or **WRONG** claim was found. Part 2 has one limited testing omission, described below and covered by an independent computation.

References `P:Lx`, `C:Lx`, and `WT:Lx` denote lines of `paper.md`, `programs/check_proof.py`, and `lean/WTree.lean`, respectively. Mathematical arguments are labelled **PROVED**; finite verification is labelled **NUMERICAL**.

## 1. Verdict by requested item

| Item | Verdict | Finding |
|---|---|---|
| Agreement with the proof reviewed in ANS-473 | **CORRECT** | The hypotheses, reduction, induction, margins, and strictness argument agree. The requested clarifications have been incorporated. |
| Lean correspondence table, P:L289–302 | **CORRECT** | The theorem statements match the paper, including ordered trees modulo child exchanges. The stated exclusions are accurate. Lean was not run. |
| Exact characterization for \(n=5\), P:L41 | **CORRECT — PROVED** | The three tree costs yield exactly the two stated inequalities, for arbitrary real weights. |
| Closure under minimum, P:L33 | **CORRECT — PROVED** | All three hypotheses are preserved by pointwise minimum. |
| \(\min(1/10,1/j)\) lies outside Theorem B, P:L33 | **CORRECT — PROVED** | A nonzero positive measure in Theorem B produces a strictly decreasing weight, which cannot have this example’s plateau. |
| Section 5, P:L283–285 | **CORRECT** | The endpoint descriptions, possible nonuniqueness, role of strict concavity in this proof, and exclusion of \(1/(j-2)\) are accurate. |
| Part 2, C:L92–129 | **CORRECT**, with a coverage limitation | The coefficient, optimization, uniqueness, and example checks are valid. The \(n=5\) assertion does not use its computed dynamic-programming result; an independent enumeration repairs that omission. |
| Requested rerun | **CORRECT — NUMERICAL** | Argument `110` exited \(0\), with output byte-identical to the saved output. The negative control exited \(1\) with the saved failure. |

## 2. Agreement with ANS-473

**CORRECT.** Comparing `PROOF.md`, ANS-473, and the present paper gives the following correspondence.

- **Theorem E and the corollary:** P:L21–25 retain the hypotheses and conclusions previously reviewed. The corollary now explicitly states uniqueness for every \(n\) under strict concavity. Its additional small-size wording is justified; see below.
- **Lemma 1:** P:L51–65 now explicitly lists both endpoint coefficients,
  \[
  \lambda_3=6(w(3)-w(4)),\qquad
  \lambda_n=(n-1)(g(n)-g(n-1)),
  \]
  alongside \(\lambda_m=(m-1)\delta_m\). These agree with ANS-473.
- **Telescoping and uniqueness:** P:L75–77 retain the same argument and explicitly include the positive coefficient \(3\delta_4\) needed for a non-GFB four-leaf subtree.
- **Lemmas and induction:** P:L83–192 preserve (V1), (V2), the breakpoint argument, (S), (X), the digit formula, and (G1). The induction still establishes the same-total power-part comparisons in decreasing power order before treating the remaining pairs.
- **C2–C4 and strictness:** P:L206–279 preserve the reviewed margins, endpoint calculations, bounds, and positive defects at \(m=n-1\).
- **Computation:** P:L310–317 appropriately limits the claims to the implemented checks and explicitly excludes the breakpoint argument and some intermediate inequalities.

The converse in Lemma 1 is also correct as a written proof: each \(q_m\) is nonincreasing, and
\[
(j-1)q_m(j)=\min\!\left(\frac{j-1}{m-1},1\right)
\]
is nondecreasing and concave. Nonnegative combinations preserve these inequalities.

For the strengthened all-\(n\) uniqueness wording in P:L23–25, sizes \(1,2,3\) each have one shape. At size \(4\), the competing shape has cost
\[
w(3)+2w(4).
\]
Under nonnegativity, equality with the GFB cost \(0\) forces \(w(3)=w(4)=0\). Concavity and nonnegativity on the infinite domain then force \(g\) to vanish everywhere, contradicting strict concavity. Thus the small-size extension is **PROVED**.

## 3. Lean correspondence

**CORRECT, as a source-level correspondence review.** I did not execute Lean or recompute the axiom reports.

| Paper claim | Source correspondence and scope |
|---|---|
| Cost on unordered shapes | `BT` is ordered, and `BT.Iso` permits recursive child exchanges, WT:L9–40. `BT.Iso.cost_eq` proves invariance. The size-two contribution is zero, so Lean’s cost agrees with P:L16. |
| Lemma 1 | `decomp`, WT:L304–307, proves the displayed decomposition identity. `Hyp.dd_nonneg`, WT:L353–360, gives the interior coefficient signs; the endpoint signs are used in `thmE`, WT:L372–378. The converse is not formalized. |
| Proposition 2 | `main` in `WMain.lean`, L377, proves the split inequality for every real \(\mu>0\). Its `Le` conclusion includes the equality implication under `Sc`; `GFB.eq`, L461–462, proves attainment at GFB splits. |
| Strictness range | `Sc` in `WReal.lean`, L52, is equivalent, for \(n\ge5\), to \(1/(n-1)<\mu\le1/(n-2)\), exactly as stated in P:L295. |
| Theorem E | `Hyp`, WT:L334–338, expresses the three finite-domain hypotheses. `thmE`, WT:L364–365, proves optimality. |
| Uniqueness | `thmE_unique`, WT:L384–388, assumes \(N\ge5\) and strict concavity and characterizes equality of cost by `Iso`. |
| Infinite-domain corollary | `mono_of_nonneg`, WT:L421–446, supplies monotonicity of \(g\). `corE`, WT:L451–459, proves optimality for every size and uniqueness for sizes at least five. |
| GFB existence and uniqueness | `exists_gfb`, `gfb_iso`, and `GFB_unique`, WT:L115–158, supply the stated results. |

The exclusions in P:L293, L297, and L300 are accurate:

- Lemma 1’s converse is not formalized.
- The three counterexamples are not formalized.
- Inclusion of the positive-measure family of Theorem B is not formalized.
- The corollary’s \(n=4\) uniqueness conclusion is not formalized.

The new \(n=5\) characterization and minimum-closure argument are likewise written results, without corresponding formal theorems in these files. The example in `WAxioms.lean`, L13–18, checks the hypotheses for \(w(j)=1/j\) at \(N=6\); it is not a formalization of the counterexamples.

**NUMERICAL/source checks:** All six Lean files are byte-identical to the counterparts submitted earlier. `MidReal.lean` is also byte-identical to the corresponding file of AMR-2026-023. A source scan found no active `sorry`, `admit`, `native_decide`, or added `axiom` declaration. All nine hashes listed in the README match. The reported successful builds and three-axiom outputs remain the coordinator’s verification, not a fresh Lean run by this reviewer.

## 4. The \(n=5\) characterization

**CORRECT — PROVED.** Write
\[
x=w(3),\qquad y=w(4),\qquad z=w(5).
\]

There are exactly three unordered binary shapes with five leaves:

| Shape | Cost |
|---|---:|
| Root split \((3,2)\), the GFB tree | \(x+z\) |
| Root split \((4,1)\), balanced four-leaf subtree | \(3z\) |
| Root split \((4,1)\), unbalanced four-leaf subtree | \(x+2y+3z\) |

Indeed, the only root partitions are \(3+2\) and \(4+1\); the four-leaf subtree has exactly two shapes.

Therefore GFB is optimal exactly when
\[
x+z\le3z,\qquad x+z\le x+2y+3z,
\]
or equivalently,
\[
\boxed{w(3)\le2w(5),\qquad w(4)+w(5)\ge0.}
\]
No sign assumption is needed.

The example \((1,10,1)\) satisfies both inequalities and is not nonincreasing. The convex-cone assertion in P:L41 is also correct: each comparison
\[
C_w(T)-C_w(G_n)\ge0
\]
is a homogeneous linear inequality in the weight vector.

**NUMERICAL:** An independent program generated all three shapes from the tree definition. Their coefficient vectors at sizes \(3,4,5\) were
\[
(1,0,1),\quad(0,0,3),\quad(1,2,3).
\]
It evaluated their actual costs for every integer triple in \([-6,6]^3\), confirming the characterization in all \(13^3=2,197\) cases.

## 5. Pointwise minima and Section 5

### Closure under minimum

**CORRECT — PROVED.** Suppose \(w_1,w_2\) satisfy the hypotheses and let
\[
u(j)=\min(w_1(j),w_2(j)).
\]
The minimum of two nonincreasing sequences is nonincreasing. Also,
\[
(j-1)u(j)=\min(g_1(j),g_2(j)),
\]
which is nondecreasing.

For discrete concavity, choose \(i\) attaining the minimum at an interior index \(m\). Then
\[
\begin{aligned}
2\min(g_1(m),g_2(m))
&=2g_i(m)\\
&\ge g_i(m-1)+g_i(m+1)\\
&\ge \min(g_1(m-1),g_2(m-1))
 +\min(g_1(m+1),g_2(m+1)).
\end{aligned}
\]
This proves the needed closure directly on the discrete domain.

### The example outside Theorem B

**CORRECT — PROVED.** Both \(1/10\) and \(1/j\) satisfy the hypotheses, so their minimum does too.

For a finite-valued weight of Theorem B’s form,
\[
w(3)-w(4)
=\int_{(-\infty,1]}
\frac{d\mu(\theta)}{(3-\theta)(4-\theta)}.
\]
The integrand is strictly positive everywhere on the measure’s domain. Thus \(w(3)=w(4)\) forces \(\mu=0\), leaving a constant weight. But \(\min(1/10,1/j)\) is constant through \(j=10\) and decreases afterward. It cannot have that representation on the infinite domain.

### Section 5 remarks

**CORRECT.**

- P:L283 correctly identifies \(q_3(j)=1/(j-1)\) and the constant restriction of \(q_m\) when \(m\ge n\).
- Both endpoints can have additional minimizers. At \(n=5\), \(q_3\) gives cost \(3/4\) to both the GFB tree and the balanced-\(4\)-plus-\(1\) tree. At \(n=6\), constant weight \(1\) gives cost \(2\) to both the GFB \((4,2)\) tree and the \((3,3)\) tree.
- The strict-concavity discussion accurately describes the sufficient conditions used by this proof. It does not establish that those conditions are necessary for uniqueness.
- P:L285 correctly excludes \(1/(j-2)\), since
  \[
  (j-1)/(j-2)=1+1/(j-2)
  \]
  decreases. GFB already fails at \(n=5\): its unnormalized cost is \(4/3\), against \(1\) for the balanced-\(4\)-plus-\(1\) competitor.

## 6. Program verification

### Supplied checker — NUMERICAL

The requested argument `110` exited with code \(0\):

```text
Part 1: ALL OK 2243296
Part 2: ALL OK 14522
```

The complete output is byte-identical to `data/check_proof.txt`.

Part 2 reported:

| Assertion | Count |
|---|---:|
| Hypotheses | 400 |
| Lemma 1 coefficients | 400 |
| Theorem E optimality | 7,911 |
| Strict-case optimal root split | 3,609 |
| Three counterexamples | 3 |
| Each hypothesis broken once | 1 |
| Minimum-weight example through size 60 | 1 |
| \(n=5\) integer-weight condition | 2,197 |

The recursion in C:L94–101 correctly minimizes over all root splits. For the strictly generated weights, the assertions cover all relevant subtree sizes, so checking the optimal root splits supports the claimed uniqueness tests.

The negative control with arguments `20 21/20` exited with code \(1\):

```text
FAIL C2c B+P (3, 3)
```

Its output is byte-identical to the saved control output.

### Limited omission in the \(n=5\) test

C:L126 computes:

```python
M,R,G=least({3:F(x),4:F(y),5:F(z)},5)
```

but C:L128 asserts only:

```python
(z+x==true)==(x<=2*z and y+z>=0)
```

Thus this assertion checks the algebraic equivalence using the three supplied cost expressions; it does not compare `true` with the computed `M[5]`.

This is a testing limitation, not a mathematical gap. The independent all-shape check in Section 4 covers it. A useful strengthening would add:

```python
ck('n=5 DP', M[5] == true and G[5] == z+x, x,y,z)
```

### Independent checks — NUMERICAL

The separate program `independent_review.py` imports none of the supplied checker. It constructs unordered shapes directly and constructs GFB trees by repeatedly joining two smallest trees.

It confirmed:

- All \(2,197\) integer triples for \(n=5\), using actual shape costs.
- The three counterexamples, by exhaustive enumeration:

  | \(n\) | Shapes | GFB cost | Global minimum |
  |---:|---:|---:|---:|
  | 13 | 983 | \(31/30\) | \(1\) |
  | 5 | 3 | \(5/4\) | \(3/4\) |
  | 6 | 6 | \(8/5\) | \(1\) |

- Reconstruction from the stated coefficients for 400 independently generated admissible weights, with \(4\le n\le40\).
- 7,895 optimality comparisons and 3,540 strict-case unique-shape checks for those weights.
- Preservation of the hypotheses under minimum for 400 generated pairs.
- Optimality of \(\min(1/10,1/j)\) for \(3\le n\le60\).

All checks passed. Outputs are retained in the assigned working folder.

The environment rejected the requested `nice` priority adjustment with `setpriority: Operation not permitted`; the same invocation nevertheless ran Python and completed successfully. No priority workaround was attempted.

## 7. Scope and disposition

This is a confirmation review of the specified additions and their correspondence with ANS-473. I did not run Lean, repeat literature searches, or certify novelty or the historical search account in Section 8.

The requested mathematical claims are **CORRECT**, with complete written proofs for the additions. The computational claims were reproduced within their stated finite ranges. No mathematical repair is required; the additional \(n=5\) assertion above would improve the supplied checker’s coverage.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about the text of [AMR-2026-030](../papers/colless-concave-weights/paper.md) before its last changes; its line numbers refer to that version. `PROOF.md` is the note reviewed in ANS-473. The assertion that the report proposes was added to `check_proof.py`. This and the other changes made after the report are named in Section 9 of the paper and were not reviewed. The programs written for the review are not included. Names of internal folders and files and links to files on the reviewer's machine were removed or replaced; nothing else was changed. SHA-256 of the original report: `a38a353f94bc7d0249fae2a66560e57458a5d5819ed3e8063a62001980c5b256`.
