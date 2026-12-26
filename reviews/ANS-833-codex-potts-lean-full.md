# ANS-833: the Lean file of AMR-2026-098, version 2

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about `PottsProductImage.lean` of [AMR-2026-098](../papers/potts-product-image-convexity/paper.md), version 2. P is version 1 of the text, and R an earlier version of the Lean README, which was corrected afterwards. The program of the reviewer is not included. In this copy only a title and this note are added. SHA-256 of the original report: `7ef5b1370756a1393fb161ba1e565a5b2a798c7181604d89059959e0f13fc0a6`.

**Verdict: ADEQUATE for the complete convexity classification.** The new three-colour argument is **CORRECT**, including its converse construction, induction, and positivity requirements. The principal differences from the paper are explicitly identified below: convexity replaces Proposition 2.2’s equality of images, and `convex_iff` does not itself state the singleton conclusion at \(\beta=1\).

References use **L** for `PottsProductImage.lean`, **R** for its README, and **P** for the specified paper. The verified SHA-256 of L is:

```text
ddb688a209d295594ab0d3ddc9bb75ab54473fbc74b0291a11ade7e146fd5e4e
```

I did not run Lean. Compilation and axiom information are taken from the request. I did not re-review the nonconvexity proof already covered by ANS-813.

Procedural limitation: the initial signature search also displayed short adjacent proof prefixes. I recorded the statements’ meanings before reading the paper and the substantive three-colour proof, but cannot claim a perfectly blinded statement-only pass.

**1. What the statements say, and their fidelity to the paper**

The following readings concern the declarations themselves.

| Declaration | Meaning |
|---|---|
| `FprodDef`, L:548–549 | Take all product probability measures on \(d\) positions whose normalization denominator \(\sum_bG_b\) is nonzero, apply \(F\), and collect their outputs. Different positions may have different marginal distributions. |
| `FprodDef_eq`, L:596–601 | For \(q>0\), \(\beta\ge0\), and either \(\beta>0\) or \(d<q\), excluding zero denominators does not change the image: `FprodDef = Fprod`. |
| `FprodDef_zero`, L:634 | For \(q\ge2\), \(\beta=0\), and \(q\le d+1\), the defined product image is the entire probability simplex. |
| `Good`, L:786–787 | For every ordering \(a,b,c\) of the three colours and every pair of nonnegative integers \(i+j=e\), require \((1+\beta)x_c\le x_a/\beta^i+x_b/\beta^j\). The predicate itself imposes no normalization or positivity conditions. |
| `FprodDef_three`, L:1013–1014 | For \(0<\beta<1\) and \(d=e+1\), the three-colour product image consists exactly of probability vectors with strictly positive coordinates satisfying `Good β e`. |
| `convex_three`, L:1032 | For three colours, \(d\ge1\), and \(0<\beta<1\), the defined product image is convex. |
| `convex_iff`, L:1049–1050 | For \(q,d\ge2\) and \(0\le\beta\le1\), the defined product image is convex exactly when \(\beta=1\), or \(q\le3\), or both \(\beta=0\) and \(q-1\le d\). |

The comparisons are as follows.

| Paper claim | Assessment |
|---|---|
| Definition of the product image, P:15–25 | **ADEQUATE.** For the nonnegative Potts matrix, \(G_c\ge0\), so \(\sum_cG_c\ne0\) is equivalent to the paper’s \(\sum_cG_c>0\). Thus `FprodDef` excludes exactly the undefined inputs. It does not introduce outputs with negative denominators. |
| Theorem 1’s convexity classification, P:29–33 | **ADEQUATE.** L:1049–1050 has precisely the required parameter range and alternatives. Since \(q\ge2\), `q ≤ 3` means exactly \(q=2\) or \(q=3\). Natural-number subtraction in `q - 1 ≤ d` has the ordinary intended meaning under this hypothesis. |
| Theorem 1(3): at \(\beta=1\) the image is a point | **DIFFERENT in literal statement.** `convex_iff` states convexity, while `convex_one`, L:623–629, proves that every member equals the uniform vector and consequently proves convexity. Neither declaration explicitly states equality with a singleton. There is no mathematical gap: a product measure exists for \(q\ge2\), and every such input has \(G_c=1\), denominator \(q>0\), and output \((1/q,\ldots,1/q)\). |
| Proposition 2.2, P:71 | **DIFFERENT literally; ADEQUATE for its convexity consequence.** The paper states \(\mathcal F^{\mathrm{prod}}=\mathcal F\); `convex_three` states convexity of \(\mathcal F^{\mathrm{prod}}\). The paper’s convex-hull identity, P:27, makes these equivalent mathematically. The general image \(\mathcal F\) and its equality with the product image are not formalized, as R:33 correctly acknowledges. The Lean statement also covers \(d=1\), whereas Proposition 2.2 assumes \(d\ge2\). |
| Proposition 3.1, P:83 | **ADEQUATE.** The previously reviewed `not_convex` uses `Fprod`, but `FprodDef_eq` transfers it to the defined image throughout the relevant ranges. At \(\beta=0\), \(d\le q-2\) implies \(d<q\); at \(\beta>0\), no degree restriction is needed. |
| Proposition 4.1, P:123 | **ADEQUATE.** `q ≤ d + 1` is equivalent to \(d\ge q-1\). Unlike the earlier totalized definition, `FprodDef` remains faithful when \(d\ge q\), where undefined inputs actually occur. |
| Explicit three-colour description | **ADEQUATE as an additional result.** The parameterization \(d=e+1\) covers every positive degree and excludes degree zero. It loses none of Theorem 1’s degrees. |

The degree restriction is substantive. For \(d=0\), the image is the uniform singleton; substituting truncated `d - 1 = 0` into the displayed inequalities would instead give the degree-one region.

The remaining classification branches also fit together correctly:

- **CORRECT:** `convex_two`, L:720–763. The product-parameter space is connected, the normalization is continuous and positive for \(\beta>0\), and the first-coordinate image is therefore an interval. In the two-colour simplex, this gives convexity.
- **CORRECT:** `FprodDef_zero`, L:634–716. Its intermediate-value construction produces \(G=tx\) with \(t>0\), so the attained input has a nonzero denominator, including for boundary targets.
- **CORRECT:** `convex_iff`, L:1051–1078. For \(\beta=0\), if \(q\le d+1\), use the full-simplex result. Otherwise \(q\ge d+2\ge4\), so the earlier nonconvexity theorem applies. For \(0<\beta<1\), use the two- and three-colour results when \(q\le3\), and the earlier nonconvexity theorem otherwise.

**2. Human proof of the three-colour description**

Everything in this section is **PROVED**. Fix \(0<\beta<1\), put \(s=1-\beta\), and write \(H_m(x)\) for

\[
(1+\beta)x_c\le \frac{x_a}{\beta^i}+\frac{x_b}{\beta^j}
\quad
\text{for every ordering }a,b,c
\text{ and every }i,j\ge0,\quad i+j=m.
\]

We prove, for every \(d\ge1\),

\[
\mathcal F^{\mathrm{prod}}_{3,d}
=
\left\{x\in\Delta_3:
x_c>0\ \forall c,\ H_{d-1}(x)\right\}.
\tag{1}
\]

The converse is most conveniently proved for positive vectors without requiring their coordinates to sum to one: we construct a product input whose \(G\)-vector is a positive multiple of the prescribed vector. This is exactly the role of `Att`, L:909–910.

**Necessity — CORRECT** (L:773–811 and L:1017–1026).

For every integer \(h\),

\[
\beta^h\ge 1-sh.
\tag{2}
\]

For \(h\ge0\), this follows from the geometric sum, or Bernoulli’s inequality. For \(h=-r<0\),

\[
\beta^{-r}=(1+s/\beta)^r
\ge1+rs/\beta>1+rs.
\]

Thus (2) is a bound on integer exponents; it is not a global lower bound for arbitrary real exponents between zero and one.

Suppose nonnegative integers satisfy

\[
n+I+J=i+j+1.
\]

Applying (2) to \(I-i\) and \(J-j\) gives

\[
\begin{aligned}
\frac{\beta^I}{\beta^i}+\frac{\beta^J}{\beta^j}
&\ge 2-s\bigl((I-i)+(J-j)\bigr)\\
&=1+\beta+sn\\
&\ge1+\beta\\
&\ge(1+\beta)\beta^n.
\end{aligned}
\tag{3}
\]

For a word of length \(d\), take \(I,J,n\) to be the counts of colours \(a,b,c\), and \(i+j=d-1\). Its \(G\)-vector is \((\beta^{n_1},\beta^{n_2},\beta^{n_3})\), so (3) proves all required inequalities.

Averaging over any probability measure preserves these linear inequalities. In particular, they hold for every product input. Every \(G_c\) is positive, so division by the positive normalization preserves them and gives a positive probability vector.

Notice that this necessity argument works for arbitrary probability measures, not only product measures.

**Only the inequalities for a largest coordinate need checking — CORRECT** (L:814–849).

Let \(p,r,z>0\), with \(p,r\le z\), and suppose

\[
(1+\beta)z\le p/\beta^i+r/\beta^j
\qquad(i+j=m).
\tag{4}
\]

We show the inequalities targeting \(p\); those targeting \(r\) follow by exchanging \(p,r\).

The endpoint \(i=0,j=m\) gives

\[
r/\beta^m\ge(1+\beta)z-p.
\]

For any \(i+j=m\), put \(v=\beta^j\in(0,1]\). Then

\[
\begin{aligned}
r/\beta^i+z/\beta^j-(1+\beta)p
&\ge v((1+\beta)z-p)+z/v-(1+\beta)p\\
&\ge z\bigl(\beta v+v^{-1}-1-\beta\bigr)\\
&=z\,\frac{(1-v)(1-\beta v)}v\\
&\ge0.
\end{aligned}
\]

The second inequality uses \(p\le z\). This proves the reduction.

**The central construction and the degree-one base — CORRECT** (L:925–949).

Let \(x>0\), \(S=x_a+x_b+x_c\), and suppose

\[
(2+\beta)x_y\le S\qquad\text{for every }y.
\]

Set

\[
\lambda=\frac{2+\beta}{S},
\qquad
u_y=\frac{1-\lambda x_y}{1-\beta}.
\tag{5}
\]

Every \(u_y\ge0\), and

\[
\sum_yu_y=\frac{3-\lambda S}{1-\beta}=1.
\]

Hence \(u\) is a probability distribution, and

\[
1-su_y=\lambda x_y.
\tag{6}
\]

For \(d=1\), \(H_0(x)\) is exactly the condition \((2+\beta)x_y\le S\). Thus (6) proves the base case.

More generally, choose \(x_c\) largest. If

\[
(1+\beta)x_c\le x_a+x_b,
\tag{7}
\]

then \((2+\beta)x_c\le S\), hence the same bound holds for every coordinate. Formula (5) applies, and

\[
\frac{x_y}{1-su_y}=\lambda^{-1}
\]

is constant.

The remaining \(d-1\) positions can all be uniform. Each contributes the same factor \((2+\beta)/3\) in every output coordinate. Consequently the final \(G\)-vector is a positive multiple of \(x\). This explains precisely the README’s “\(g\) is constant” branch.

**The two-colour weight construction — CORRECT** (L:852–906).

Suppose \(d\ge2\), put \(m=d-1\), and write

\[
p=x_a,\quad r=x_b,\quad z=x_c=\max_yx_y.
\]

Consider the other branch,

\[
p+r<(1+\beta)z,
\tag{8}
\]

and assume \(H_m(x)\). We find \(w\) and integers \(I,J\ge0\) such that

\[
\begin{gathered}
\beta\le w\le1,\qquad
p\le wz,\qquad r\le(1+\beta-w)z,\\
I+J=m,\qquad
\beta^Izw\le p,\qquad
\beta^Jz(1+\beta-w)\le r.
\end{gathered}
\tag{9}
\]

The endpoint inequality with exponents \(m,0\), together with \(r\le z\), gives

\[
p\ge\beta^{m+1}z.
\]

Choose the least \(i\in\{0,\ldots,m\}\) satisfying

\[
\beta^{i+1}z\le p.
\]

Minimality and \(p\le z\) give \(p\le\beta^iz\). Define

\[
w=\frac p{\beta^iz}.
\]

Then \(\beta\le w\le1\), \(p=\beta^izw\le zw\), and the inequality with exponents \(i,m-i\) gives

\[
r\ge\beta^{m-i}z(1+\beta-w).
\tag{10}
\]

If \(r\le z(1+\beta-w)\), retain this \(w\) and take \(I=i,J=m-i\).

Otherwise replace it by

\[
w'=1+\beta-r/z.
\]

Since \(r\le z\) and \(r>z(1+\beta-w)\),

\[
\beta\le w'<w\le1.
\]

Condition (8) gives \(p\le zw'\), while \(r=z(1+\beta-w')\). Take \(I=m,J=0\). The remaining certificate follows from

\[
\beta^mzw'\le\beta^izw=p.
\]

Thus both branches establish (9). In particular, the adjustment branch is necessary and valid; it cannot simply be omitted from a human proof of `exists_weight`.

**Removing one position and completing the induction — CORRECT** (L:967–1010).

With \(w\) from (9), put \(h=1+\beta-w\). Define

\[
u_a=\frac{1-w}{1-\beta},
\qquad
u_b=\frac{w-\beta}{1-\beta},
\qquad
u_c=0.
\]

These entries are nonnegative and sum to one. The three interaction factors are \(w,h,1\), respectively, with \(w,h\ge\beta>0\).

Set

\[
g_a=p/w,\qquad g_b=r/h,\qquad g_c=z.
\]

Every coordinate is positive. Conditions (9) imply

\[
g_a,g_b\le z,
\qquad
g_a\ge\beta^Iz,\quad
g_b\ge\beta^Jz,
\quad I+J=m.
\]

For \(i+j=m-1\), inequality (3), with \(n=0\), gives

\[
\begin{aligned}
g_a/\beta^i+g_b/\beta^j
&\ge z\left(\beta^I/\beta^i+\beta^J/\beta^j\right)\\
&\ge(1+\beta)z.
\end{aligned}
\]

Thus all the inequalities targeting the largest coordinate of \(g\) hold. The largest-coordinate reduction proves \(H_{m-1}(g)\).

By induction, \(d-1\) positions have \(G=tg\) for some \(t>0\). Appending the distribution \(u\) multiplies these coordinates by \(w,h,1\), giving \(G=tx\). This is the multiplication implemented by `Att.cons`, L:912–922.

If \(x\in\Delta_3\), its normalization denominator is \(t\sum_cx_c=t>0\), and its output is exactly \(x\). This finishes the converse and proves (1).

**Strict positivity and convexity — CORRECT** (L:1013–1043).

There are no unlicensed divisions in this proof: powers of \(\beta\), \(1-\beta\), the largest coordinate, and both chosen factors are strictly positive.

For an actual product input,

\[
\beta\le1-su_i(c)\le1,
\]

so \(G_c\ge\beta^d>0\). Every output coordinate is therefore positive.

Furthermore, strict positivity is redundant once \(x\in\Delta_3\) and \(H_{d-1}(x)\) hold. If \(x_a=0\), choose the exponent \(d-1\) on that zero coordinate and exponent zero on the other coordinate. The two remaining target inequalities give

\[
(1+\beta)x_b\le x_c,
\qquad
(1+\beta)x_c\le x_b.
\]

Nonnegativity then forces \(x_b=x_c=0\), contradicting normalization. Thus the description is a closed polytope despite explicitly mentioning positive coordinates.

Finally, its simplex condition, positivity conditions, and linear inequalities are preserved by convex combinations. This proves `convex_three`.

The human argument also proves \(\mathcal F=\mathcal F^{\mathrm{prod}}\): necessity holds for all probability measures, and sufficiency constructs product measures. That equality remains absent as a formal Lean declaration.

**3. Other symmetric \(3\times3\) matrices**

The following are **PROVED** extensions and an exact counterexample. No general classification is claimed.

**A family with an exact transferred description.**

Let \(D=\operatorname{diag}(r_1,r_2,r_3)\), with every \(r_c>0\), and let

\[
A'=\kappa D\,\operatorname{potts}(3,\beta)\,D,
\qquad \kappa>0,\quad 0<\beta<1.
\]

These are symmetric interaction matrices. For each input distribution \(u\), define

\[
v=\frac{Du}{\mathbf1^\top Du}.
\]

This is a bijection of the simplex. Writing \(P=\operatorname{potts}(3,\beta)\),

\[
A'u=\kappa(\mathbf1^\top Du)\,DPv.
\]

Consequently the degree-\(d\) normalized images satisfy

\[
\mathcal F^{\mathrm{prod}}_{A',d}
=
T\!\left(\mathcal F^{\mathrm{prod}}_{P,d}\right),
\qquad
T(y)_c=\frac{r_c^dy_c}{\sum_b r_b^dy_b}.
\]

Using the inverse transformation and homogeneity of `Good`, the exact image consists of the positive probability vectors satisfying

\[
(1+\beta)\frac{x_c}{r_c^d}
\le
\frac{x_a}{r_a^d\beta^i}
+
\frac{x_b}{r_b^d\beta^j},
\qquad i+j=d-1.
\tag{11}
\]

These are again linear inequalities in \(x\), so the image is convex. Thus a suitably weighted version of the description extends beyond the Potts matrices themselves.

**A strictly positive symmetric matrix with a nonconvex image.**

Take \(d=2\) and

\[
A=
\begin{pmatrix}
\sqrt{10}&\sqrt5&\sqrt5\\
\sqrt5&1&2\\
\sqrt5&2&1
\end{pmatrix}.
\]

Let \(w=(1,-1,-1)\). For point masses at words \((i,j)\), define

\[
B_{ij}=\sum_cw_cA_{ci}A_{cj}.
\]

Direct exact calculation gives

\[
B=
\begin{pmatrix}
0&h&h\\
h&0&1\\
h&1&0
\end{pmatrix},
\qquad
h=5\sqrt2-3\sqrt5>0,
\]

where positivity follows from \(50>45\).

For any product input \(u\otimes v\),

\[
w\cdot G=\sum_{i,j}u_iv_jB_{ij}\ge0.
\]

Equality forces its support rectangle to lie in \(\{(1,1),(2,2),(3,3)\}\). A nonempty product rectangle contained in this diagonal must be a single diagonal point. Hence the only product outputs on the supporting line \(w\cdot x=0\) are

\[
P_1=(1/2,1/4,1/4),\qquad
P_2=(1/2,1/10,2/5),\qquad
P_3=(1/2,2/5,1/10).
\]

But

\[
\frac{P_1+P_2}{2}
=
(1/2,7/40,13/40)
\]

lies on that line and differs from all three points. It is unattainable, whereas its endpoints are attainable. The product image is therefore **nonconvex**.

Thus symmetry and strict positivity alone do not imply the three-colour convexity theorem. The original convex inequality description cannot describe every symmetric \(3\times3\) interaction matrix.

**4. Wrong or unclear README sentences**

| Location and quotation | Assessment and repair |
|---|---|
| R:3, link `[the report](../paper.md)` | **WRONG as a link in the supplied snapshot.** That target does not exist in this frozen directory. Supply a working report link or package the report at the stated location. |
| R:7, “The Lean file has not been reviewed by another AI system.” | **STALE after this review; provenance also incomplete concerning the reused portion.** Record ANS-813 for the earlier portion and this review for the full classification. The request reports two compilations of the full file; that information can also be recorded, without attributing a fresh compilation to this review. |
| R:39, “The set consists of the points …” with exponents summing to \(d-1\) | **UNCLEAR scope.** Explicitly prefix the sentence with “For \(0<\beta<1\) and \(d\ge1\).” The table supplies the temperature restriction, but the standalone description should also state the positive-degree restriction. |
| R:40, “since βⁿ⁻ᵏ ≥ 1 − s(n − k)” | **UNCLEAR notation.** Write \(\beta^n/\beta^k\ge1-s(n-k)\), with ordinary signed differences, or state the integer-exponent inequality explicitly. Natural-number truncated subtraction does not express the cancellation used in the proof. |
| R:41, “\(g_y=x_y/(1-su_y)\) satisfies the inequalities for \(d-1\)” | **UNCLEAR normalization.** This \(g\) need not be a probability vector. State that the induction concerns positive vectors up to positive scale, as formalized by `Att`; alternatively normalize \(g\), using homogeneity. |
| R:41, “If … then … \(g\) is constant. Otherwise … `exists_weight` gives its weights.” | **GAP if intended as a standalone proof; repairable.** Explain the degree-one base, why checking the largest coordinate suffices, and the weight certificates that imply the preceding-degree inequalities. The proof above supplies all three. This is an omission in the exposition, not a gap in the Lean argument. |
| R:45, “The report builds up a word letter by letter for β > 0, and counts missing colours for β = 0.” | **WRONG for the specified paper version.** P:92–103 already uses the common-slope inequalities \(w_c\beta^n\ge\alpha_c-rn\). P:193 explicitly records that replacement. Say that the selected report and Lean file use the same common-slope argument. |
| R:50, “For β = 1 the set has at most one point.” | **CORRECT, but incomplete as an explanation of Theorem 1(3).** Add that for \(q\ge2\) it is nonempty and equals the uniform singleton. |

R:20’s distinction between `Fprod` and `FprodDef` is correct and essential. R:33’s statement that the general image and equality of images are not formalized is also correct.

**Verification record**

The following are **computed checks**, separate from the proofs above.

- Both files matched their entries in `SHA256SUMS`.
- Static inspection found zero `sorry` tokens and zero `native_decide` tokens in L. I did not independently verify its compiled axiom dependencies.
- `check_exact.py` checked every three-colour count vector for \(1\le d\le7\) and \(\beta\in\{1/5,1/2,4/5\}\): **357 count-vector cases**, all satisfying the necessary inequalities.
- For the same parameters, it examined positive simplex grid points \((a,b,c)/40\), \(a+b+c=40\). Every one of the **7,416 admissible parameter–target cases** was reconstructed and verified with exact rational arithmetic. Recursive calls exercised both weight branches: **11,057 initial-weight** and **1,993 adjusted-weight** calls.
- Exact arithmetic in \(\mathbb Q(\sqrt2,\sqrt5)\) verified the displayed counterexample’s supporting matrix, its three face outputs, and the missing midpoint.

No novelty claim is made.
