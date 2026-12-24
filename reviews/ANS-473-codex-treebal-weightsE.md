# REQ-473 — Referee report on Theorem E

**Verdict: PROVED.** Theorem E, its uniqueness assertion, and the all-\(n\) corollary are correct. The reduction coefficients, breakpoint argument, type-L \(b=1\) argument, and the specified C2 and C4 calculations all work. The citation to paper 023 covers the required \(\theta=1\) cases.

The three counterexamples are correct and each violates exactly the stated hypothesis. The supplied checker passed its requested rerun. Its description as checking “every displayed margin formula, every sign claim” is too broad and should be narrowed.

References `E:Lx` below mean line \(x\) of `PROOF.md`; `023:Lx` means line \(x\) of `paper.md` of AMR-2026-023. This is an informed review, not a blind reconstruction. Mathematical conclusions are **PROVED**; finite computations are explicitly marked **NUMERICAL**. No novelty claim is made.

## 1. Verdict by item

| Item | Verdict | Finding |
|---|---|---|
| Theorem E, E:L5 | **PROVED** | Optimality and the stated sufficient condition for uniqueness hold. |
| Inclusion of Theorem B, E:L7 | **PROVED** | Includes constants and the positive-measure mixtures of 023, including measures of infinite total mass when the weights are finite. |
| Three counterexamples, E:L8–11 | **PROVED** | All costs and all retained hypotheses are correct. Independently reproduced. |
| All-\(n\) corollary, E:L13 | **PROVED** | Nonnegativity on the infinite domain forces the concave sequence \(g\) to be nondecreasing. The four-leaf exception is correct. |
| Lemma 1, E:L19–23 | **PROVED** | Both endpoint coefficients are nonnegative and have the correct normalization; explicit formulas appear below. |
| Proposition 2 and telescoping, E:L25–29 | **PROVED** | The induction proves the required split defects. Summing them gives the tree comparison. |
| V1 and V2, E:L31 | **PROVED** | Both inequalities hold for every generator. |
| Breakpoints and \(\theta=1\) citation, E:L33 | **PROVED** | Piecewise linearity is sufficient. The cited exchange-margin results cover all required parameter ranges. |
| (S), E:L37–38 | **PROVED** | The dyadic increment is correct; its final increment gives the required strictness. |
| (X), E:L40–52 | **PROVED** | All three cases and the stated breakpoint calculations are correct. |
| (G1), E:L54–61 | **PROVED** | Includes \(r=1\) and the boundary \(r+1=J\). |
| Type L with \(b=1\), E:L63 | **PROVED** | The ranges \(m\le a+1\) and \(m\ge a\) cover every integer \(m\ge3\). |
| Induction and case division, E:L67–74 | **PROVED** | The same-total comparisons respect decreasing power order; no case is missing. |
| C2, E:L76–82 | **PROVED** | In particular, the mixed case at \(m=A+B\) is strictly positive. |
| C3, E:L84–91 | **PROVED** | Both subcases, including \(y=u\), work. |
| C4, E:L93–98 | **PROVED** | In particular, the bound at \(r\ge Q,\ m=z\) is correct. |
| Strictness at \(m=n-1\), E:L100 | **PROVED** | Every non-GFB root split has positive defect at this generator. |
| Universal wording about checker coverage, E:L104 and checker:L3 | **WRONG as a literal coverage description** | The program checks the implemented assertions, not every displayed intermediate statement. This does not affect the mathematical proof. |

## 2. Reduction and endpoint coefficients

For \(n\ge4\), define
\[
d_j=g(j+1)-g(j),\qquad
\delta_m=d_{m-1}-d_m.
\]
The assumptions give
\[
d_j\ge0,\qquad \delta_m\ge0.
\]
Also,
\[
c=3g(3)-2g(4)=6\bigl(w(3)-w(4)\bigr)\ge0,
\qquad
s=d_{n-1}\ge0.
\]

The identity in E:L22 is correct:
\[
g(j)=c+s(j-1)+
\sum_{m=4}^{n-1}\delta_m\min(j-1,m-1).
\]
For example,
\[
s+\sum_{m=4}^{n-1}\delta_m=d_3,
\]
so the right side at \(j=3\) is \(c+2d_3=g(3)\). Its successive differences agree with those of \(g\).

Consequently, the full coefficient formula is
\[
\boxed{
w=c\,v_3+
\sum_{m=4}^{n-1}(m-1)\delta_m\,v_m+
(n-1)s\,v_n.
}
\]
Thus the endpoint coefficients are
\[
\boxed{\lambda_3=6(w(3)-w(4)),\qquad
\lambda_n=(n-1)(g(n)-g(n-1)).}
\]
For \(n=4\), the middle sum is empty, and the same formula remains valid.

Conversely,
\[
(j-1)v_m(j)=\min\!\left(\frac{j-1}{m-1},1\right)
\]
is nondecreasing and concave, while \(v_m\) is nonincreasing. Nonnegative combinations preserve all three conditions.

This also shows that the finite-domain hypotheses imply \(w\ge0\) when \(n\ge4\); no extra nonnegativity assumption is missing. For \(n=3\), the hypotheses need not imply nonnegativity, but there is only one tree shape, so Theorem E is immediate.

## 3. Breakpoints and the citation to 023

For fixed sizes \(j_i\), each function
\[
\mu\longmapsto \min\!\left(\mu,\frac1{j_i-1}\right)
\]
is continuous and piecewise linear. Hence every margin under consideration is affine between consecutive breakpoints.

Checking all breakpoints proves nonnegativity throughout: the margin is zero at \(\mu=0\), and constant beyond the largest breakpoint. When all positive breakpoints have strictly positive margins, interpolation gives strict positivity for every \(\mu>0\).

At the smallest-size breakpoint, all relevant weights equal \(1/(j-1)\). Thus the citation needs statements about the **exchange margin itself**, rather than only optimality of a complete tree. Paper 023 supplies them:

| Needed statement | Location in 023 | Why the range is covered |
|---|---|---|
| (X)(ii), strict for \(b\ge1\) | L159, L176–196 | Its condition \(b\ge\theta\) becomes \(b\ge1\). |
| (X)(iii), strict for \(b\ge2\) | L160–166, L198 | Explicitly covers \(0<\theta\le1,\ b\ge2\). |
| C2 | L315–346 | All three orderings of \(A,B,P\) are treated. |
| C3 | L348–381 | At \(\theta=1\), the allowed range includes \(y=1\). |
| C4 | L383–410 | Both ranges of \(r\) are covered, including unit remainders. |

The cited margins are exactly the margins reused in E. The type-U restrictions in 023 apply only to \(\theta=2\), so they do not remove any cases needed here.

A harmless corner is \(A=B=1,\ P=2\) in C2: the nominal size \(A+B=2\) has zero coefficient because \(h(1,1)=0\). It causes no undefined weight contribution.

**Verdict: the citation covers what is needed.** It would be helpful to replace “paper 023” in E:L33 with these specific lemma and case references.

## 4. The split inequalities and induction

### (S) and (X)

The identity in E:L38 follows directly:
\[
h(2D,b)-h(D,b)-b\,v(2D+b)
=(D-b)\bigl(2v(2D+b)-v(D+b)\bigr).
\]
V1 proves nonnegativity. The digit formula supplies the initial dyadic case, where the split is GFB.

For a non-GFB split with power part \(2^k\), the final increment has \(D>b\). At \(m=2D+b-1\), its bracket is
\[
\frac2m-\frac1{m-1}
=\frac{m-2}{m(m-1)}>0.
\]
This gives the required strictness.

For (X), the root difference is
\[
h(A+P,b)-h(A+b,P)
=\min\{2(P-b),2A\}\,v(T)>0.
\]
Part (i) follows from V2. In part (ii), the breakpoint calculations at \(m=A+P\) are correct. In the second branch, \(P>A+b\) gives \(2A<T-1\), justifying the strict bound in E:L47. The calculation at \(m=T\) is obtained by setting \(\beta=0\).

In part (iii),
\[
(A+P-1)E=(P-b)(1-2\beta)
\quad\text{at }m=A+P,
\]
and \(2b<T-1\). Together with the positive constant-weight endpoint, this proves positivity for \(m\ge A+P\). For \(b\ge2\), the cited \(\theta=1\) result supplies the remaining endpoint.

### (G1) and type L with \(b=1\)

The digit formula in E:L56 is valid for arbitrary \(v\): it is obtained by following the GFB splits. Its sum runs over
\[
K=2J,4J,\ldots,2^p.
\]
It remains valid at \(r=J\), so applying it at \(r+1=J\) is legitimate.

The two bounds in E:L57–58 give
\[
f(a+1)-f(a)
<
f(r+1)-f(r)+\frac1J-\frac1{2^p}.
\]
The smaller-total induction hypothesis gives
\[
f(r+1)-f(r)\le h(r,1)\le1-\frac1r,
\]
including \(r=1\), where both sides of the last comparison are zero.

For \(m\le a+1\),
\[
h(a,1)=1-\frac1a.
\]
Finally,
\[
\frac1r-\frac1a
\ge
\frac1J-\frac1{2^p+J}
\ge
\frac1J-\frac1{2^p}.
\]
These inequalities prove \(F(a,1)>0\).

For \(m\ge a=A+P\), (X)(iii) applies. Its conversion into a lower bound for \(F\) uses the already established same-total comparison with power part \(P>1\). Thus E:L63 is valid and introduces no circular dependence.

### Exhaustiveness and induction order

For each total \(n\), the proof first establishes
\[
U(n,s):\quad F(n-2^s,2^s)\ge0
\]
in decreasing \(s\).

In the \(b<P\) exchange, the same-total comparison uses power part \(P>b\), so it is already available. The other comparison has smaller total.

After the power-part cases, all same-total power comparisons are available. In the remaining cases:

- C2 uses the comparison with power part \(2P\).
- C3 uses the comparison with power part \(2Q\) or \(4Q\).
- C4 uses the comparison with power part \(4Q\).

All other comparisons have smaller total. The inherited H/L case table is exhaustive once type U is removed.

## 5. The specified C2 and C4 breakpoints

### C2: \(A>P>B,\ m=A+B\)

Set
\[
x=A-P>0,\qquad y=P-B>0,\qquad
t=\min(x,y),\qquad M=\max(x,y).
\]
At this breakpoint,
\[
E=
-\frac{xy}{(A+P-1)(A+B-1)}
+\frac{2t}{T-1},
\]
as stated in E:L80.

Because
\[
M<A+B-1,\qquad
T-1\le2(A+P-1),
\]
we obtain
\[
E=t\left[
\frac2{T-1}
-\frac{M}{(A+P-1)(A+B-1)}
\right]>0.
\]
The second inequality follows from \(A\ge B+1\). Both are valid throughout this mixed case.

At \(m=A+P\) and \(m=T\), the first three terms cancel, leaving the strictly positive root bracket. The smallest-size endpoint is covered by 023. Hence the entire mixed case is proved.

### C4: \(r\ge Q,\ m=z\)

At \(m=z=2Q+r+y\), direct cancellation gives
\[
E=\frac{r}{4Q+r-1}
-\frac{y}{z-1}
+\frac{e}{T-1}.
\]
The bounds in E:L98 are correct:
\[
\frac{r}{4Q+r-1}>\frac15,\qquad
\frac{e}{T-1}>\frac29,\qquad
\frac{y}{z-1}<\frac14.
\]
For the last inequality, \(1\le y\le Q-1\), so
\[
4y<3Q+y-1\le z-1.
\]
Therefore
\[
E>\frac15+\frac29-\frac14
=\frac{31}{180}>0.
\]

The other endpoint calculations and interpolation complete C4.

## 6. Strictness and uniqueness

At \(m=n-1\), write
\[
\mu=\frac1{n-2},\qquad v(n)=\frac1{n-1}<\mu.
\]
Every smaller size has weight \(\mu\). The strictness assertions in E:L100 follow:

- (S) has a strictly positive final increment for a non-GFB split.
- The applicable (X) margins are strict.
- The type-L \(b=1\) case is strict by (G1).
- The type-L \(b=P\) formula is strict.
- The first C2 case has lower bound
  \[
  2(B-P)(\mu-v(n))>0.
  \]
- The mixed C2 case is strict.
- The third C2 case gives
  \[
  2(P-A)(\mu-v(n))>0.
  \]
- The two C3 cases have respective positive lower bounds
  \[
  y(\mu-v(n)),\qquad 2u(\mu-v(n)).
  \]
- Both C4 cases are strict.

For four leaves,
\[
F_{v_m}(3,1)=v_m(3)+2v_m(4)>0
\]
for every \(m\ge3\).

For any weight, summing split defects gives
\[
C_w(T)-f_w(n)=\sum_{v\text{ internal}}F_w(a_v,b_v).
\]
If \(T\) differs from the GFB tree, it has a vertex with \(s\ge4\) leaves whose split is not GFB.

If \(s\ge5\), strict concavity gives the positive coefficient
\[
\lambda_{s-1}=(s-2)\delta_{s-1}>0,
\]
and Proposition 2 gives a positive local defect for \(v_{s-1}\).

If \(s=4\), the coefficient of \(v_4\) is
\[
\lambda_4=3\delta_4>0
\]
because the ambient \(n\ge5\). Its local defect is positive by the four-leaf calculation.

All other contributions are nonnegative. Therefore \(C_w(T)>f_w(n)\).

**Uniqueness is proved.** E:L29 would be clearer if it explicitly stated \(\lambda_4=3\delta_4>0\).

For the all-\(n\) corollary, a negative slope of a concave sequence would force all subsequent slopes to be at least as negative, eventually making \(g\) negative. Thus nonnegative \(g\) on the infinite domain is nondecreasing. At four leaves the competing tree costs \(w(3)+2w(4)\), which vanishes exactly when both weights vanish.

## 7. Inclusion of Theorem B

For \(\theta\le1\),
\[
g_\theta(j)=\frac{j-1}{j-\theta}
=1-\frac{1-\theta}{j-\theta}
\]
is nondecreasing and concave. Its discrete concavity difference is
\[
2g_\theta(j)-g_\theta(j-1)-g_\theta(j+1)
=
\frac{2(1-\theta)}
{(j-1-\theta)(j-\theta)(j+1-\theta)}.
\]
This is strictly positive for \(\theta<1\).

A nonnegative constant weight contributes an affine \(g\). Positive-measure mixtures preserve the inequalities. If the measure assigns positive mass to \((-\infty,1)\), every interior concavity difference is strictly positive. Finiteness of the weights justifies these finite linear combinations of integrals even when the measure has infinite total mass.

Hence Theorem E implies the optimality and uniqueness conclusions of Theorem B. The sizes below five follow directly from the tree shapes and, at four leaves, positivity of the nonzero mixture.

## 8. Three counterexamples

These cost comparisons are **PROVED** directly. They were also independently reproduced by exhaustive enumeration.

### Dropping concavity: \(n=13\)

For \(w(j)=\max(1/j,1/6)\),
\[
g(j)=
\begin{cases}
1-1/j,&j\le6,\\
(j-1)/6,&j\ge6.
\end{cases}
\]
The weight is nonincreasing and \(g\) is nondecreasing. Concavity fails at \(j=6\):
\[
2g(6)=\frac53<\frac95=g(5)+g(7).
\]

The GFB tree has nonzero contributions at sizes \(13,5,3\):
\[
C_w(G_{13})=\frac36+\frac15+\frac13=\frac{31}{30}.
\]
The competitor with root split \((7,6)\), GFB children, and subsequent splits \((4,3)\), \((4,2)\), costs
\[
\frac16+\frac16+\frac26+\frac13=1.
\]

### Dropping monotonicity of \(g\): \(n=5\)

Here \(w=(1,2/3,1/4)\) is nonincreasing, and \(g=(2,2,1)\) is concave:
\[
2g(4)=4\ge3=g(3)+g(5).
\]
It is not nondecreasing.

The GFB tree costs
\[
w(5)+w(3)=\frac54.
\]
A balanced four-leaf subtree joined to one leaf costs
\[
3w(5)=\frac34.
\]

### Dropping monotonicity of \(w\): \(n=6\)

For \(w(j)=(j-2)/(j-1)\), the sequence \(g(j)=j-2\) is increasing and affine, hence concave. The weight is increasing.

The GFB split \((4,2)\) costs
\[
2w(6)=\frac85,
\]
whereas two three-leaf subtrees cost
\[
2w(3)=1.
\]

**NUMERICAL:** Exhaustive enumeration gave:

| \(n\) | Unordered shapes | GFB cost | Competitor cost | Global minimum |
|---:|---:|---:|---:|---:|
| 13 | 983 | \(31/30\) | \(1\) | \(1\) |
| 5 | 3 | \(5/4\) | \(3/4\) | \(3/4\) |
| 6 | 6 | \(8/5\) | \(1\) | \(1\) |

## 9. Computation and its limits

### Supplied checker — NUMERICAL

I reran the unmodified program with argument `110`. It exited with code \(0\):
```text
ALL OK 2243296
```

Selected assertion counts were:

| Assertion | Count |
|---|---:|
| `Prop2 F>=0` | 665,445 |
| `Prop2 strict` | 5,933 |
| `G1 chain` | 3,198 |
| `C2b mid` | 651 |
| `C4 r>=Q` | 33,945 |
| `F>=E` | 376,475 |

All comparisons use exact rational arithmetic.

The direct coverage is
\[
1\le b\le a\le110,\qquad 3\le m\le a+b.
\]
The program computes GFB costs through size \(220\). It tests every root split for totals \(3\le n\le111\); for \(112\le n\le220\), it tests only splits whose larger part is at most \(110\).

It checks the overall split defects, required strictness at \(m=n-1\), the four-leaf strictness, and the implemented case formulas and bounds. It does **not** directly verify:

- Lemma 1 or its endpoint coefficients;
- the general breakpoint interpolation argument;
- every intermediate inequality in (G1);
- every intermediate endpoint identity or estimate in C2–C4;
- the three counterexamples;
- arbitrary admissible weights or arbitrary tree shapes;
- \(m>a+b\);
- the all-\(n\) corollary or literature claims.

For \(m>n\), the weights on all relevant subtree sizes are constant, so nonnegativity follows mathematically by scaling the \(m=n\) case. That is an argument, not an additional numerical test.

Accordingly, E:L104 and checker:L3 should replace the universal coverage wording with:

> The program checks Proposition 2, the specified strictness conditions, and the implemented case formulas and bounds, using exact rational arithmetic for \(1\le b\le a\le110\) and \(3\le m\le a+b\).

### Negative control — NUMERICAL

The requested command with arguments `20 21/20` exited with code \(1\):
```text
FAIL C2c B+P (3, 3)
```
This confirms that this altered denominator is detected. It does not establish failure for every possible parameter greater than \(1\).

### Independent program — NUMERICAL

I wrote `independent_check.py` in the assigned working folder. It does not import the supplied checker. It constructs GFB trees by repeatedly merging two smallest trees and compares their costs with an independent optimization over every root split.

For
\[
3\le n\le120,\qquad 3\le m\le130,
\]
it used exact integer scaling of the rational weights and made **460,672 split comparisons**, with no discrepancy. It also checked **3,480 non-GFB root comparisons** for strictness at \(m=n-1\), with no failure.

The same program exhaustively enumerated the three counterexamples and confirmed uniqueness for \(w(j)=1/j\) among all unordered shapes for \(5\le n\le13\).

I did not rerun `family_m.py 260 270`, and I did not run Lean.

The environment rejected the requested `nice` priority adjustment with `setpriority: Operation not permitted`. The command nevertheless executed the supplied checker successfully. No workaround or alternative priority operation was attempted.

## 10. Literature checked

On **2026-12-24 JST**, I inspected the arXiv abstracts and relevant HTML passages of:

- Cleary, Fischer and St. John, *The GFB Tree and Tree Imbalance Indices*, specifically Theorem 4.1. It proves unique GFB minimization of \(\sum_v f(n_v)\) for strictly increasing, strictly concave \(f\). [arXiv:2502.12854v3](https://arxiv.org/html/2502.12854v3#S4.SS1)
- Fischer, Hamann and Wicke, *Metaconcepts of rooted tree balance*, specifically the definitions, Proposition 2.10 and Theorem 3.8. The latter concerns minimization of \(\sum_v f(|a_v-b_v|)\) by the maximally balanced tree for strictly increasing convex \(f\). These cited results do not state Theorem E’s general weighted product functional. [arXiv:2506.08614v3](https://arxiv.org/html/2506.08614v3)

I also issued these two web searches:

```text
"Colless" "concave" "weights"
"greedy from the bottom" "weighted" "Colless"
```

I did not repeat the author’s DataCite searches, arXiv listing search, or searches of OEIS, GitHub, or Left to Solve. I do not certify the historical search account in E:L106. The searches above are limited checks and support no novelty claim.

**Final disposition:** The mathematical result is **PROVED**, with no unresolved mathematical **GAP** found. Narrow the computational-coverage wording; explicitly listing the endpoint coefficients and the positive \(v_4\) coefficient would improve clarity.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a note with the proof (`PROOF.md`, not included), written before the text of [AMR-2026-030](../papers/colless-concave-weights/paper.md); the line numbers marked E refer to that note, those marked 023 to the text of [AMR-2026-023](../papers/equal-weights-colless/paper.md). Theorem E, Lemma 1, Proposition 2, (S), (X), (G1) and the cases C2 to C4 have the same names in the paper; the weights v with index m of the report are the weights q with index m there. The program that was rerun is Part 1 of [`check_proof.py`](../papers/colless-concave-weights/programs/check_proof.py), whose description was narrowed as the report asks; Part 2 was added later. The program written for the review and `family_m.py` are not included. Names of internal folders and files and links to files on the reviewer's machine were removed or replaced; nothing else was changed. SHA-256 of the original report: `fc3c0d82b2d136d5b1c5c3bd7a08917972a3c2bebb1996b936f0411be46e707f`.
