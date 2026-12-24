**REQ-506 — Referee report on the submitted version**

**Verdict: PROVED for Theorems 1 and 2, including uniqueness, Proposition 3, Lemma 4, Section 4, and the power-weight corollary. The Lean correspondence is CORRECT, with the explicitly stated qualification about its unspecified representing measure. Both supplied computations reproduce exactly.**

No mathematical GAP or WRONG claim was found in the frozen paper. However, the **general-weight “iff” in the request heading is WRONG if read literally**: the monotonicity condition is sufficient but is not necessary. The paper itself correctly states only sufficiency for general weights. A counterexample to the stronger wording appears below.

All paper line references refer to the submitted `paper.md`. Lean was not run, as requested; compilation and axiom-output claims remain the coordinator’s supplied evidence.

**1. Threshold decomposition and integral representation — PROVED**

The decomposition at paper lines 41–47 is correct. Set
\[
z(j)=j^{p-1}w(j).
\]
For \(3\le j\le n\),
\[
z(3)+\sum_{s=4}^{j}\bigl(z(s)-z(s-1)\bigr)=z(j).
\]
Multiplication by \(j^{1-p}\) gives exactly the stated decomposition of \(w\). Every coefficient is nonnegative under Theorem 1’s hypotheses. No condition on \(w(2)\) is needed, since a size-two vertex has imbalance zero.

For \(1<p<2\), equation (1), paper lines 55–65, has the correct exponent and normalization:
\[
d^pn^{1-p}
=\frac{\sin(\pi(p-1))}{\pi}
 \int_0^\infty\frac{d^2}{d+un}\,u^{p-2}\,du.
\]
For \(d>0\), substitution \(u=(d/n)v\) reduces this to
\[
\int_0^\infty\frac{v^{p-2}}{1+v}\,dv
=\frac{\pi}{\sin(\pi(p-1))}.
\]
The integrand is integrable at zero because \(p-2>-1\), and at infinity because \(p-3<-1\). For \(d=0\), both sides vanish under the stated convention \(K_u(0,n)=0\).

The endpoint treatment at paper lines 67–71 is valid:

- \(p=1\): \(K_0(d,n)=d\), including \(d=0\).
- \(p=2\): \(uK_u(d,n)\to d^2/n\).

For fixed trees, only finitely many vertex contributions occur. Thus integration for interior \(p\), and passage to the limit for \(p=2\), preserve the threshold-cost inequalities without any additional interchange argument.

**2. Lemma 4 and Proposition 3 — PROVED**

The MB recursion and four parity identities at paper lines 77–117 are correct. In the table, \(n\ge s\) is essential: it explains the subtraction of \(K(1,n)\) in the mixed-parity rows.

The proof is a valid simultaneous strong induction. Every subsidiary slack has smaller total size and ordered arguments. Proving current-size (Q) first and then using it for current-size (P) causes no circularity: the proof of (Q) uses only smaller-size assertions.

The strengthened consequence (Q′), paper lines 134–138, is also correct. When \(x'-y'=2\),
\[
M(x'+y')=M(2(y'+1))=2M(y'+1)=0,
\]
so nonnegativity of the other terms and
\[
K(2,x'+y')\ge Q(x'+y')
\]
supply the required bound.

The boundary \(b=0\) is covered throughout.

**Remainder formulas (2) and (3) — PROVED**

For positive denominators,
\[
\frac{\alpha^2}{A}+\frac{\beta^2}{B}
-\frac{(\alpha+\beta)^2}{A+B}
=\frac{(\alpha B-\beta A)^2}{AB(A+B)}.
\]
With the substitutions at paper line 120, the determinants are respectively
\[
-2uy,\qquad 2ux.
\]
Consequently equation (2), paper line 123, is correct.

For the odd–odd remainder, the determinant is \(2\zeta\), yielding
\[
R_0=
\frac{2\zeta^2}
{(D+\zeta)((D+\zeta)^2-1)}.
\]
The exceptional case \(D=1,u=0\), where the displayed rational expression has a zero denominator, is explicitly and correctly handled at paper line 132: the original remainder is zero.

**Proof of (Q) — PROVED**

The threshold implications at paper line 142 are valid, including \(b=0,1\). In particular, \(y+1<s\), and \(y+2<s\) when \(b\) is odd.

The individual cases close as follows.

| Case | Verification |
|---|---|
| Even, even, line 144 | Here \(D\ge2\). Apply (Q′) and \(2Q(T)\ge Q(2T)\). |
| Odd, odd, lines 146–152 | Here \(D\ge2\). One subsidiary slack contributes \(Q(m)\), and the displayed bound \(R_0\le Q(m)-Q(n)\) is valid. |
| Odd, even, \(D=1\), lines 154–166 | Both threshold subcases are valid; the stated rational identity has the correct numerator. |
| Even, odd, \(D=2\), lines 168–172 | The two smaller MB costs vanish as stated, and \(g(T+1)\le2/(2+\omega)\). The displayed rational identity is correct. |
| Remaining mixed-parity cases, lines 174–186 | Both applications of (Q′), the convexity bound, and remainder estimate (4) are valid. |

For the odd–odd case, the first inequality at line 149 reduces to
\[
(1+\zeta)(3+\zeta)-\zeta(4+\zeta)=3\ge0.
\]
The second follows from \(D\ge2\), which bounds the denominator in (3) below by
\[
(2+\zeta)(1+\zeta)(3+\zeta).
\]

For odd–even \(D=1\), the identity at line 163 is
\[
\frac9{3+\omega}-\frac1{1+\omega}-\frac4{4+\omega}
=
\frac{12+22\omega+4\omega^2}
{(3+\omega)(1+\omega)(4+\omega)}\ge0.
\]
When \(T\ge s\), the facts \(a=T+2\), \(n\le3T\), and \(M(a)\ge K(1,a)\ge K(1,n)\) justify the alternative bound at line 166.

For even–odd \(D=2\), line 171 correctly gives
\[
\frac9{3+\omega}-\frac1{1+\omega}
-\frac2{2+\omega}-\frac4{4+\omega}
=
\frac{18\omega+14\omega^2+2\omega^3}
{(3+\omega)(1+\omega)(2+\omega)(4+\omega)}
\ge0.
\]

**Estimate (4) — PROVED**

The bounds at paper line 180 have the correct directions.

For odd–even inputs with \(D\ge2\),
\[
2y\le T,\quad A\ge2+uT,\quad B\ge3+uT,\quad A+B\ge5+\omega.
\]
Since \(uT\le\omega/2\),
\[
R_+\le
\frac{\omega^2}{(4+\omega)(5+\omega)(6+\omega)}.
\]
This is stronger than (4).

For even–odd inputs with \(D\ge3\),
\[
2x=T+D\le2T,
\]
and the corresponding denominator bounds give
\[
R_-\le
\frac{4\omega^2}{(4+\omega)(5+\omega)(6+\omega)}.
\]
Thus the common estimate (4) is correct.

The final coefficient comparison at line 186 is justified by the explicit identity
\[
\begin{aligned}
&(32+11\omega)(5+\omega)(6+\omega)
 -4\omega(8+\omega)(1+\omega)\\
&\hspace{2cm}=960+650\omega+117\omega^2+7\omega^3\ge0.
\end{aligned}
\]
Together with convexity of \(Q\), this completes the remaining cases of (Q).

**Proof of (P) — PROVED**

The case division at paper line 190 is exhaustive.

For \(b<s\), the only additional case after (Q) and the even–even case is odd–odd imbalance two. Here
\[
M(n)=2M(b+1)=4M((b+1)/2)=0,
\]
because \((b+1)/2<s\).

For \(b\ge s\):

- The odd–odd estimate at line 192 follows from convexity and (3). When \(R_0\ne0\), necessarily \(\zeta>0\), so its cancellation is legitimate.
- The odd–even identity at line 197 is correct:
  \[
  AB-2uy(1+ua)
  =D(D+1)+2uD(T+1)+u^2D(D+1)\ge0.
  \]
- The even–odd identity at line 205 is correct:
  \[
  AB-2ux(1+ub)
  =D(D-1)+2uT(D-1)+u^2D(D-1)\ge0.
  \]

These identities, together with the stated lower bounds on \(A+B\), prove the two gain inequalities.

Lemma 4 is therefore proved. The tree induction at paper line 94 proves Proposition 3. The limiting statements there also correctly recover the linear and quadratic auxiliary bounds.

**3. Theorems 1 and 2, including uniqueness — PROVED**

Theorem 1’s optimality follows from Sections 1–2 above and the nonnegative threshold decomposition.

The uniqueness argument at paper line 73 is correct. A non-MB tree contains an unbalanced vertex of size \(s\ge4\). For threshold \(s\), all proper descendants of that vertex contribute zero. Replacing its subtree by the MB subtree reduces its contribution from
\[
d^ps^{1-p},\qquad d\ge2,
\]
to at most \(s^{1-p}\). Ancestor contributions remain unchanged because the replacement preserves the leaf count.

Proposition 3 and the integral reduction show that the resulting whole tree still costs at least the MB tree. Hence the original tree has a strict threshold gap. Strict increase of \(z(j)\) supplies a positive coefficient for that threshold. Positivity of \(w(3)\) is unnecessary; nonnegativity suffices.

Theorem 2 and its uniqueness proof, paper lines 23–31, are correct. With \(w(j)=h(1,j)\),
\[
C_h(T)\ge C_{p,w}(T)\ge C_{p,w}(B)=C_h(B).
\]
The first inequality holds vertex by vertex, including imbalance zero; the final equality holds because MB imbalances are zero or one.

Under the strict hypothesis, any non-MB tree has at least one strictly positive comparison gap. It therefore cannot attain the MB cost. Strict increase of \(j^{p-1}h(1,j)\) is not additionally required.

**4. Power-weight corollary — PROVED**

The statement at paper line 33 is correct:
\[
\boxed{\quad
\text{MB is optimal for every }n
\iff q\le\min(p-1,1),\qquad p\ge1.
\quad}
\]

For \(1\le p\le2\), sufficiency follows because
\[
j^{p-1}j^{-q}=j^{p-1-q}
\]
is nondecreasing exactly when \(q\le p-1\).

For necessity in this range, the six-leaf comparison at line 35 is correct:
\[
C_{\rm MB}=2\,3^{-q},\qquad
C_{(4,2)}=2^p6^{-q},
\]
and
\[
\frac{C_{(4,2)}}{C_{\rm MB}}=2^{p-1-q}.
\]
This is less than one when \(q>p-1\).

For \(p\ge2\) and \(q\le1\), the quadratic theorem applies through
\[
d^p\ge d^2\quad(d\ge2),\qquad
j\,h(1,j)=j^{1-q}.
\]

I also checked the necessity argument used from the text of AMR-2026-034, paper lines 145–168. For odd \(m_0\ge3\), \(m=m_02^k\), and the alternative root split \((m+1,m-1)\), its excess over MB is
\[
\Delta
=2^p(2m)^{-q}
+\sum_{i=1}^{k}
\left((m_02^i-1)^{-q}+(m_02^i+1)^{-q}\right)
-2m_0^{-q}.
\]
For \(q>1\),
\[
m_0^q\Delta
<
2^p2^{-(k+1)q}
-2\left[
1-\frac{(m_0/(m_0-1))^q}{2^q-1}
\right].
\]
Choose \(m_0\) sufficiently large that the bracket is positive, then choose \(k\) sufficiently large. This gives \(\Delta<0\), and indeed infinitely many failures of MB optimality.

The uniqueness remark at paper line 37 is also correct. At \(q=p-1\), the two six-leaf trees tie and are optimal. For \(q<p-1\), Theorem 1 gives uniqueness.

**Scope correction: the request heading’s general-weight “iff” is WRONG**

The request’s first line says “the MB tree is optimal iff \(j^{p-1}w(j)\) is nondecreasing.” Necessity fails, even for nonnegative weights and optimality for every leaf count.

Fix any \(1\le p\le2\), and define
\[
w(j)=
\begin{cases}
2\,4^{1-p},&j=4,\\
j^{1-p},&j\ne4.
\end{cases}
\]
Then \(j^{p-1}w(j)\) has values \(1,2,1\) at \(j=3,4,5\), so it is not nondecreasing.

Nevertheless, MB is optimal for every \(n\). The baseline \(w_0(j)=j^{1-p}\) satisfies Theorem 1. Increasing only \(w(4)\) cannot decrease any tree’s cost, and does not change an MB tree’s cost: every four-leaf MB subtree has root split \((2,2)\), hence zero contribution.

Thus the heading should use **“if”** for arbitrary weights. The paper’s Theorem 1 already does so correctly.

**5. Section 4 — PROVED**

The mixture statement at paper line 212 is valid.

For each nonnegative nondecreasing \(z_i(j)\), threshold decomposition reduces
\[
K_{u_i}(d,j)z_i(j)
\]
to a nonnegative combination of Proposition 3’s costs. Adding these inequalities proves optimality for finite sums.

The assertion about limits is valid for pointwise limits with finite real values on feasible \((d,j)\). Each fixed tree uses finitely many such values, so its costs converge and the inequality passes to the limit. No uniform convergence or dominated-convergence hypothesis is needed.

The displayed example is correct:
\[
d+un=(1+u)a-(1-u)b,\qquad d=a-b,
\]
and at \(u=1\) the denominator is \(2a\). The zero-imbalance convention is inherited from \(K_u\).

**6. Lean correspondence — CORRECT by static inspection**

The table at paper lines 218–227 accurately describes the two files.

| Paper content | Lean location | Finding |
|---|---|---|
| Generalized rational cost and auxiliary margin | `PBalCore.lean:22–25` | \(d^2/(\nu d+un)\), \(4/(4\nu+un)\); correct |
| Rational inequalities used in the induction | `PBalCore.lean:36–84` | Correct nonnegative-parameter statements |
| Lemma 4 and strengthened consequence | `PBalCore.lean:157–445` | `PQ`, with `IQ` implementing (Q′) |
| Trees, absolute imbalance, costs, MB, swaps | `PBalCore.lean:450–486` | Faithful definitions |
| Proposition 3 | `PBalCore.lean:493–526` | `le_cost`, `cost_mb_eq`, `K_opt` |
| MB existence and uniqueness | `PBalCore.lean:528–559` | Correct for positive leaf counts, up to `Iso` |
| Interior integral reduction and endpoints | `PBal.lean:19–100` | Correct |
| Strict threshold gap | `PBal.lean:103–152` | Correct |
| Threshold decomposition | `PBal.lean:157–226` | Applied to \(j^{p-1}w(j)\) |
| Theorem 1 and uniqueness | `PBal.lean:217–254` | Faithful hypotheses and conclusions |
| Theorem 2 hypotheses | `PBal.lean:259–264` | `Hyp` covers every feasible split |
| Theorem 2 and uniqueness | `PBal.lean:298–332` | Faithful, with uniqueness expressed by `Iso` |

Specific qualifications:

- Lean’s convention \(0/0=0\) makes its rational cost agree with the paper’s explicit zero-imbalance convention.
- `dif` is the absolute difference, not one-sided truncated subtraction.
- The ordered-tree formulation and `Iso` correctly represent unordered shapes.
- Endpoint proofs use \((\nu,u)=(1,0)\) and \((0,1)\) directly.
- The interior proof obtains a representing measure from Mathlib. It does **not** identify that measure explicitly with
  \[
  \frac{\sin(\pi(p-1))}{\pi}\,du.
  \]
  The paper already discloses this at line 222. The explicit normalization of equation (1) is supported by the hand argument.
- The corollary and Section 4 are correctly identified as unformalized.

Static inspection found no `sorry`, `admit`, `native_decide`, or added axiom declaration. I did not independently reproduce compilation or the printed axiom lists.

I additionally checked all **12** rational inequalities at `PBalCore.lean:36–84` symbolically, using `check_core_polynomials.py`. After bringing each difference to a common denominator, every numerator coefficient was nonnegative. The denominators were positive under the stated parameter hypotheses, including either boundary \(\nu=0<u\) or \(u=0<\nu\). This independently confirms the algebra underlying the alternative Lean route.

**7. Computations — reproduced; finite evidence only**

The supplied normal run exited with status **0**:
```text
ALL OK 6292286
```
Its complete output was byte-identical to `data/check_pp.txt`.

The control run exited with status **1**, as intended, and was byte-identical to `data/check_pp_control.txt`:
```text
FAIL (Q) 0 3 4 2
FAIL d^p n^(1-p): split not better than the MB tree p=101/100 s=3 (7, 4)
control: {'(Q)': 48, 'd^p n^(1-p): split not better than the MB tree': 772}
```

The first control failure is appropriate: at \(u=0,s=3,a=4,b=2\), the slack is zero while \(Q(6)=1\).

The ranges described at paper lines 235–239 agree with the program. Its integer-root bounds correctly enclose \(10^{25}d^pn^{1-p}\). The omission of even–even splits is justified in the normal run by homogeneity and the MB even-size recursion.

All five SHA-256 values in `README.md:37–41` match the frozen files.

The separate `independent_check.py` imports no supplied checker code. Its results were:

| Independent calculation | Range and result |
|---|---|
| Rational threshold inequalities, with MB costs computed by expanding actual clades | \(a+b\le125\), \(3\le s\le126\), \(u\in\{0,1/10000,2/7,1,17/3,10000\}\): **2,999,064** checks of (P), **2,438,676** of (Q), **2,452,224** of (Q′); all passed |
| Enumeration of unordered binary trees | Every shape through \(n=14\): **4,012** shapes across all sizes |
| Exact endpoint comparisons | \(p=1,2\), six weight sequences: **48,144** comparisons; all passed |
| Interior-exponent uniqueness comparisons | \(p=3/2\), two strictly increasing transformed weights, all non-MB shapes through \(n=14\): **7,996** strict comparisons certified |
| Hand algebra | The two mixed-parity \(AB\) identities, the displayed special-case identities, and the final polynomial comparison passed symbolic checks |

The six endpoint transformed weights were
\[
1,\quad \mathbf1_{j\ge4},\quad \mathbf1_{j\ge7},
\quad j-3,\quad j^2,\quad
\begin{cases}2&j=4,\\1&j\ne4.\end{cases}
\]
Uniqueness was checked for \(j-3\) and \(j^2\). For \(p=3/2\), integer square-root enclosures at scale \(10^{35}\) certified the comparisons without floating-point arithmetic.

Scripts and outputs remain in the designated working folder:
`independent_check.py`, `independent_check.txt`,
`check_core_polynomials.py`, `check_core_polynomials.txt`,
`supplied_normal.txt`, and `supplied_control.txt`.

The operating system rejected the requested `nice` priority adjustment; the commands nevertheless executed and completed. No permission escalation was attempted.

**8. Citations and editorial points**

Checked on 2026-12-24 JST:

- Paper line 246 accurately attributes unique quadratic-Colless minimization to [Coronado–Mir–Rosselló, Theorem 3](https://arxiv.org/pdf/2007.14731), on printed page 6.
- The characterization attributed to [Coronado–Fischer–Herbst–Rosselló–Wicke](https://arxiv.org/abs/1907.05064) agrees with that paper’s stated scope.
- Paper line 247 correctly summarizes the optimality and strict-increment uniqueness conditions in [Fischer–Hamann–Wicke, Theorem 3.8](https://arxiv.org/html/2506.08614v3#Thmtheorem3.8).

PDF screenshot retrieval was unavailable; the CMR theorem was checked in the accessible PDF text. I did not reproduce the historical DataCite searches or conduct an exhaustive novelty search.

The placeholder `AMR-2026-NNN` remains at paper line 5 and README line 1. This is an editorial item, not a mathematical gap.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about the text of [AMR-2026-036](../papers/colless-imbalance-powers/paper.md) before its last changes; its line numbers refer to that version. After the report the report number, the descriptions of the review and the second remark in Section 1, with the example from the report, were added. These changes were not reviewed. The “request” is not included. The programs written for the review are not included. Names of internal folders and files and links to files on the reviewer's machine were removed or replaced; nothing else was changed. SHA-256 of the original report: `fab7c12c1281fda31966d97736e2a39f4cc423b14f76a7f04226e093af0e62f9`.
