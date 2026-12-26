# Referee report: ANS-800

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the text of [AMR-2026-098](../papers/potts-product-image-convexity/paper.md) before its last corrections; the line numbers refer to that text. The corrections in its Section 7 were made afterwards and not reviewed again. The programs of the reviewer are not included. In this copy the request number in the title is replaced; nothing else was changed. SHA-256 of the original report: `175b843e034cdb7d846bbdb02d40927e345b03f9d2a7d1256da8bbf2ab29bad6`.

**Manuscript:** *The product image of belief propagation for the antiferromagnetic Potts model: when it is convex, and why universal fields do not exist*, version 1, frozen candidate 2.

**Manuscript SHA-256:** `5316783e144b6b3a3246f229a0f41b47cd2b6ed21705998eeb502c0bc5f64c1a`.

**Audit date:** 2026-12-26 JST. Final clock reading: 11:15:14 JST.

Line references below refer to `paper.md`. References to the source’s TeX refer to the locally available `draft.tex` for [Liu–Mani–Pernice, arXiv:2411.06541v2](https://arxiv.org/abs/2411.06541v2), abbreviated LMP.

## Verdict

**PROVED: Theorem 1 and both parts of Theorem 2 are CORRECT with their stated domains and hypotheses.** I found no remaining gap in their mathematical proofs.

The manuscript nevertheless needs corrections to its source comparison and literature discussion:

| Location | Verdict | Finding |
|---|---|---|
| Line 27 | **GAP, readily repaired** | At zero temperature, the convex-hull formula must omit point masses with zero normalization denominator. |
| Line 56; related wording at line 142 | **WRONG as an unqualified statement under this manuscript’s definition** | Universal fields need not exist for two colours at \(\beta=0\) if every tilt must be defined for every admissible input. An exact counterexample is given below. |
| Lines 11, 146–147 | **Qualification needed** | The zero-temperature field conclusions concern the explicit all-defined convention of Theorem 2(1). They do not settle conventions allowing undefined boundary tilts to be treated by limits. |
| Line 160 | **GAP in attribution/scope** | Several higher-degree conclusions are immediate consequences of [D] by adding uniform factors. They should be distinguished from genuinely additional parameter cases. |

**COMPUTED:** Independent exact checks passed for 35 exposed-face cases, including 1,575 rational target points, and for 160 exact algebraic product-measure certificates with three colours.

**CONJECTURED:** No novelty or exhaustive-priority claim is certified by this report.

The supplied manuscript was read before coding. None of its programs, nor the pre-existing independent checking program in the working folder, was read or imported. The computational implementation is independent of those programs.

## 1. Definitions and the convex-hull reduction

### Lines 15–25: CORRECT

The identities
\[
G_c(\mu)=\mathbb E_\mu\beta^{n_c(\tau)},\qquad
G_c(u_1\otimes\cdots\otimes u_d)
=\prod_i(1-(1-\beta)u_i(c))
\]
follow directly from the Potts matrix.

The convention \(0^0=1\) is appropriate. At \(\beta=0\), \(G_c(\delta_\tau)\) indicates that \(\tau\) omits colour \(c\). Thus every input is admissible when \(d<q\), while inadmissible inputs can occur when \(d\ge q\).

### Line 27: GAP in the endpoint formulation; repair available

The phrase “the points \(F(\delta_\tau)\)” needs an admissibility qualifier: some of those points are undefined at \(\beta=0\), \(d\ge q\).

Here is the complete corrected argument. Put
\[
Z_\tau=\sum_cG_c(\delta_\tau).
\]
For every admissible \(\mu\),
\[
F(\mu)=
\sum_{\tau:Z_\tau>0}
\frac{\mu(\tau)Z_\tau}{\sum_\sigma\mu(\sigma)Z_\sigma}
F(\delta_\tau).
\]
Words with \(Z_\tau=0\) contribute the zero raw vector and can be discarded.

Conversely, a convex combination with coefficients \(a_\tau\) of admissible pure-input outputs is obtained by taking input masses proportional to \(a_\tau/Z_\tau\). Therefore
\[
\mathcal F
=\operatorname{conv}\{F(\delta_\tau):Z_\tau>0\}
=\operatorname{conv}(\mathcal F^{\mathrm{prod}}).
\]
Consequently, convexity of the product image is equivalent to equality of the two images, including at zero temperature.

This repairs the wording without changing any theorem.

## 2. Audit of Theorem 1

### 2.1. Lemma 2.1: CORRECT

**Chart, line 69.** The map
\[
p\longmapsto (p_1/p_3,p_2/p_3)
\]
is valid at every point under consideration because \(\beta>0\). It is a projective chart, rather than an affine chart, but it preserves lines and sidedness on this positive-coordinate region. Thus it can be used to identify supporting edges.

For a count vector \((a,b,c)\), the chart coordinates satisfy
\[
x=\beta^{a-c},\quad y=\beta^{b-c},\quad
xy=\beta^{d-3c}.
\]
Both the formula and \(xy\ge\beta^d\) are correct.

**Points with \(c=0\), line 69.** These lie on \(y=\beta^d/x\), a strictly convex graph. For two adjacent sampled points, every other sampled point on that graph lies strictly above their chord line.

**Exclusion of \(c\ge1\), line 69.** A positive point below that chord line with \(xy\ge\beta^d\) must lie in the region between the chord and the intervening hyperbola arc. The largest product on the chord is
\[
\frac{\beta^d(1+\beta)^2}{4\beta},
\]
attained at its midpoint. Meanwhile, \(c\ge1\) gives
\[
xy\ge\beta^{d-3}.
\]
The required strict comparison is exactly
\[
\beta^2(1+\beta)^2<4,
\]
which holds for every \(0<\beta<1\).

**Vertices and the \(3d\)-cycle, lines 67–69.** Distinct count vectors give distinct normalized points: proportional raw vectors would make all three count differences equal, and their sum is zero.

There are \(3d\) count vectors having a zero coordinate. Their three arcs are
\[
(d-k,k,0),\qquad (0,d-k,k),\qquad (k,0,d-k).
\]
The exposed segments proved above form one cycle through these vertices. Every proposed edge has all other points strictly on one side. Hence these are the entire polygon boundary.

The lemma also works for \(d=1\), when the polygon is a triangle.

### 2.2. Proposition 2.2: CORRECT

**Domain and continuity, line 73.** The product-parameter space \(X=(\Delta_3)^d\) is convex. Positive \(\beta\) ensures that \(F\) is continuous everywhere on \(X\).

**Closure of the labelled loop, line 73.** The path passes through
\[
e_1^{\otimes d}\longrightarrow e_2^{\otimes d}
\longrightarrow e_3^{\otimes d}\longrightarrow e_1^{\otimes d}.
\]
It is a closed loop in the actual labelled product space. No quotient by permutations, or identification of differently ordered factors, is needed.

**Traversal of each edge, line 75.** If the raw endpoint normalizers are \(Z_0,Z_1>0\), normalization of the affine raw segment gives
\[
F(t)=(1-\alpha(t))F(0)+\alpha(t)F(1),\qquad
\alpha(t)=\frac{tZ_1}{(1-t)Z_0+tZ_1}.
\]
Its derivative is positive. Thus each boundary edge is traversed once, in order, without reversal.

**Winding argument, line 77.** If an interior point \(p\) were omitted, contracting the parameter loop inside convex \(X\) would contract its image in the plane minus \(p\). This contradicts the boundary loop’s winding number \(\pm1\). The boundary itself is already attained.

There is no missing permutation or homotopy step.

### 2.3. Proposition 3.1: CORRECT

#### Both choices of weights, lines 85–92

For positive \(\beta\),
\[
m=1+2\beta.
\]
The successive decreases for colour 2 consist of \(d-2\) values strictly greater than \(s=1-\beta\), followed by \(s\), followed by smaller values. Colours 3 and 4 each contribute one initial decrease \(s\); all other decreases are smaller.

The minimum therefore selects the \(d-2\) mandatory decreases and two of the three tied decreases. These selections are feasible prefixes for the colour counts and give precisely
\[
k+e_2+e_3,\quad k+e_2+e_4,\quad k+e_3+e_4.
\]
There are no additional equality cases.

If \(n_1>0\), replacing a 1 by a 2 strictly decreases
\[
\frac{\sum_{c\ge2}w_cG_c}{G_1}.
\]
The denominator increases by the factor \(\beta^{-1}>1\), while the positive numerator does not increase. Iterating reaches a word without colour 1, proving the required strict inequality.

For \(\beta=0\), the set \(T\) exists because \(d-2\le q-4\). There are \(d+1\) relevant colours in \(S\cup T\), so a word of length \(d\) omits at least one of them. Missing weight is at least 1. Equality requires omitting exactly one weight-1 colour in \(S\), using all remaining relevant colours exactly once, and using no other colour. This is precisely \(W\), and \(m=1\).

If a 1 occurs, at least two relevant colours are missing, while \(G_1=0\), so \(\Phi>0\).

Thus the exposed-face claim is correct for both weightings.

#### Construction of \(z\), line 94

Normalizing a sum of raw vectors is not generally the arithmetic mean of their normalized outputs. Nevertheless, it is a convex combination, with coefficients proportional to the raw normalizers. This proves the assertion used here.

All three raw vectors satisfy \(\Phi=0\), so any product attaining \(z\) also satisfies \(\Phi=0\).

#### Support reduction, line 94

The pointwise inequality \(\Phi(\delta_\tau)\ge0\) implies that a product with \(\Phi=0\) is supported entirely on \(W\).

For a support rectangle \(A_1\times\cdots\times A_d\):

1. Every non-singleton \(A_i\) lies in \(S\), since counts outside \(S\) are constant on \(W\).
2. Two non-singleton supports would intersect, because they are subsets of a three-element set.
3. Choosing their common colour at both positions, or at neither, changes its count by two. Its allowed counts in \(W\) differ by only one.

Hence at most one factor is non-deterministic.

If that factor is non-deterministic, removing it leaves counts \(n'\ge k\), with
\[
\sum_c(n'_c-k_c)=1.
\]
Thus \(n'=k+e_b\), where \(b\in S\), and the variable support excludes \(b\). Therefore \(n_b=k_b+1\) throughout the rectangle.

If every factor is deterministic, either of the two incremented colours provides such a \(b\).

The support argument is complete.

#### Final contradiction, line 94

On the hypothetical product support, \(n_1=0\), so \(G_1=1\), and
\[
\frac{G_b}{G_1}=\beta^{k_b+1}.
\]
For the proposed point,
\[
\frac{z_b}{z_1}
=\frac{\beta^{k_b}(1+2\beta)}3.
\]
For positive \(\beta\), their difference is
\[
\frac{\beta^{k_b}(1-\beta)}3>0.
\]
At \(\beta=0\), \(b\in S\) implies \(k_b=0\), and the ratios are respectively \(0\) and \(1/3\). Thus the endpoint contradiction is also valid.

#### Boundary cases

| Case | Verdict and reason |
|---|---|
| \(d=2\) | **CORRECT:** the list of mandatory decreases is empty; two of three tied decreases are selected. |
| \(q=4\) | **CORRECT:** \(S\) uses all non-reference colours. |
| \(\beta\downarrow0\) | **CORRECT for each positive \(\beta\):** no uniform gap is claimed. The positive-temperature weights may diverge, so this proof should not be passed to the endpoint by continuity. |
| \(\beta\uparrow1\) | **CORRECT for each \(\beta<1\):** the strict gap tends to zero. At \(\beta=1\), the construction degenerates, as expected. |
| \(\beta=0,\ d=q-2\) | **CORRECT:** \(T\) has exactly \(q-4\) elements. |
| \(\beta=0,\ d\ge q-1\) | Correctly excluded; Proposition 4.1 gives convexity there. |

**Additional PROVED observation.** The argument establishes more than one omitted point: the product image intersects this exposed triangular face in exactly its three edges. Every product supported on \(W\) lies on an edge, and every edge is attained by fixing \(d-1\) letters and varying the last letter.

**Example, lines 96–108: CORRECT.** For \(q=4,\beta=1/2\), the displayed points follow from
\[
z=\frac{(3,\ 2^{3-d},\ 2,\ 2)}{7+2^{3-d}}.
\]
This verifies the table through \(d=8\). Compactness at positive temperature also justifies the relatively open set of missed points asserted at line 108.

### 2.4. Proposition 4.1: CORRECT

The construction uses exactly
\[
r+(q-2)=d
\]
positions. Its raw outputs are as stated.

Explicitly,
\[
a_1(t)=1-(tx_1)^{1/r},\qquad
a_i(t)=1-tx_i\quad(2\le i<q).
\]
These functions are continuous and remain in \([0,1]\) on the specified interval.

If \(x\ne e_q\), then \(T\) is finite and positive. At \(t=0\), \(G_q-tx_q=1\). At \(t=T\), at least one \(a_i\) vanishes, so the value is \(-Tx_q\le0\). The resulting root is strictly positive, giving \(G=tx\ne0\).

All boundary cases are covered:

- \(x=e_q\): the separate construction works.
- Some \(x_i=0\): the corresponding \(a_i=1\), which is allowed.
- \(x_q=0\): a root at \(T\) remains admissible.
- \(q=2\): the empty product is 1 and the formulas remain valid.
- \(d\ge q\): although some other inputs are inadmissible, the constructed input has positive normalization.

### 2.5. Assembly of Theorem 1, line 116: CORRECT

Every case is covered:

| Parameters | Reason |
|---|---|
| \(\beta=1\) | Every raw coordinate equals 1. |
| \(0<\beta<1,\ q=2\) | A continuous image of connected parameter space in a one-dimensional simplex is an interval. |
| \(0<\beta<1,\ q=3\) | Proposition 2.2. |
| \(0<\beta<1,\ q\ge4\) | Proposition 3.1. |
| \(\beta=0,\ q\le3\) | Proposition 4.1, since \(d\ge2\ge q-1\). |
| \(\beta=0,\ q\ge4,\ d\le q-2\) | Proposition 3.1. |
| \(\beta=0,\ q\ge4,\ d\ge q-1\) | Proposition 4.1. |

No classification case is left open.

## 3. Audit of Theorem 2

### Balanced counts and the strict obstruction, lines 120–128: CORRECT

The set \(B\) must mean that **every pair** of non-reference colour counts differs by at most one. Replace “two of these colours” with “any two of these colours” to remove ambiguity.

The smoothing identity is correct:
\[
R(\tau')-R(\tau)
=(1-\beta)(\beta^{n_a-1}-\beta^{n_b})\le0.
\]
Repeated smoothing terminates because it decreases the sum of squared counts. It reaches a balanced count vector, proving that \(B\) attains the minimum.

Writing \(d=(q-1)a+r\), \(0\le r<q-1\), gives
\[
m=(q-1-r)\beta^a+r\beta^{a+1}.
\]
This also holds at \(\beta=0\) with the stated convention.

For \(2^d\), moving one 2 to a previously unused colour strictly decreases \(R\), including at \(\beta=0\), because \(d\ge2\). Thus \(R(2^d)>m\).

Every position-colour pair with colour in \(\{2,\ldots,q\}\) occurs in some balanced word, by colour and position permutations. Positive tilts therefore produce marginals charging every non-reference colour. Their product charges \(2^d\), giving
\[
F_1(\nu)<\frac1{1+m}=F_1(\mu_0).
\]

### Part 1, line 130: CORRECT

Every constant point mass is admissible. For its tilt to be defined,
\[
\prod_j\lambda^{(i)}_{j,c}>0.
\]
Since entries are finite and nonnegative, every factor is positive.

There are only finitely many \(i,j,c\), so these conditions hold on one probability-one event. The strict obstruction at \(\mu_0\) therefore applies almost surely.

For increasing \(\varphi\),
\[
\varphi(F_1(\nu))<\varphi(F_1(\mu_0))
\quad\text{almost surely}.
\]
A finite-valued monotone function on \([0,1]\) is bounded. Hence taking expectations preserves a strict inequality here. No uniform positive gap is needed.

For decreasing \(\varphi\), replace it by \(-\varphi\).

**Strict monotonicity is essential. Continuity is not used in Part 1.** Arbitrary dependence among the random fields is allowed; the proof is pointwise in the entire field tuple.

### Part 2: unique extremum, lines 134–138: CORRECT

The inequalities imply
\[
F_a(\mu)\ge f:=\frac{\beta^d}{\beta^d+q-1}.
\]
Equality for a pure word requires that word to be \(a^d\). Equality for a general measure likewise forces all its mass there, because the pointwise inequality has nonnegative slack and is strict at every other word.

Thus the minimizer is uniquely \(\delta_{a^d}\).

### Part 2: first limit and positivity, lines 132–138: CORRECT

Definedness of the tilt of the uniform input \(\eta\) ensures that every field row has positive row sum.

For fixed fields, the stated two alternatives for the tilted marginal of
\[
(1-\varepsilon)\delta_{a^d}+\varepsilon\eta
\]
are exact: either its constant-word multiplier is positive and the marginal tends to \(e_a\), or that multiplier is zero and only the \(\eta\)-part remains.

At positive \(\beta\), \(F\) is continuous everywhere. Continuity and boundedness of \(\varphi\) permit bounded convergence:
\[
\varphi(f)=\mathbb E_\xi\varphi(F_a(\nu^0)).
\]
Every integrand is at least \(\varphi(f)\), so strict monotonicity and uniqueness of the minimizer force
\[
\nu^0=\delta_{a^d}
\quad\text{almost surely}.
\]

The ensuing positivity argument is valid. If a column product for colour \(a\) vanishes, the \(i\)-th row marginal of the tilted uniform law must be \(e_a\). Its entries for every \(b\ne a\) are therefore zero. The column product for \(b\) then vanishes too, and the same argument forces that very row marginal to equal \(e_b\), a contradiction.

Taking a finite intersection over colours and factors supplies the common probability-one event required by this argument.

### Part 2: second limit, line 140: CORRECT

Once all field entries are positive, every tilt is continuous along
\[
(1-\varepsilon)\mu_0+\varepsilon\eta.
\]
Continuity of \(F\) and \(\varphi\), and boundedness of \(\varphi\), pass the identity to \(\mu_0\). The strict obstruction then contradicts it.

The hypotheses have distinct roles:

| Hypothesis | Use |
|---|---|
| Strict monotonicity | Converts strict coordinate inequalities and extremal equality into contradictions. |
| Continuity of \(\varphi\) | Passes both limits in Part 2. |
| \(\beta>0\) | Gives global continuity of \(F\) and the unique minimum at the constant point mass. |
| Universality in \(\mu\) | Uses one field distribution for all test measures and limiting sequences. |

Part 2 does **not** establish the analogous full-support result at \(\beta=0\), and the manuscript correctly excludes that case.

## 4. Comparison with LMP

The source comparison used the full local v2 TeX, not just the browser abstract.

### Questions and quantifiers

| Source item | Source location | Comparison |
|---|---|---|
| Question 1 | TeX lines 148–156 | The field distribution may depend on \(A,d\) and the chosen potential, but must be independent of \(\mu\). The fields may be random and jointly dependent. The manuscript captures these quantifiers. |
| Meaning of “monotone” | TeX line 155 | LMP explains that the potential is intended to be invertible. Thus strict monotonicity is consistent with the intended question. Without invertibility, a constant potential trivializes the identity. |
| Question 3 | TeX lines 554–557 | This asks for fixed fields as in Proposition 1.2, under equality of images for the specified \(A,d\). A random-field obstruction is a strengthening, rather than part of the original fixed-field conclusion. |
| Question 4 | TeX lines 561–563 | Its range is \(\max\{0,1-q/(d+1)\}\le\beta\le1\). Lines 35–46 correctly specialize the classification to that range. |

In particular, \(\beta=0\) belongs to Question 4’s range exactly when \(d\le q-1\). The exceptions listed in the manuscript are correct.

### The zero-temperature convention: a substantive correction

**Line 56 is WRONG if “which exist for \(q=2\)” is read using this manuscript’s all-defined convention at \(\beta=0\).**

Take \(q=d=2,\beta=0\), and
\[
\mu=\frac13\bigl(\delta_{(1,1)}+\delta_{(1,2)}+\delta_{(2,1)}\bigr).
\]
Then
\[
G(\mu)=(0,1/3),\qquad F(\mu)=(0,1).
\]

Any proposed universal fields whose tilts are defined on both \(\delta_{(1,1)}\) and \(\delta_{(2,2)}\) have every entry positive. Every tilt of the displayed \(\mu\) then has both colours in both marginals. Their product gives positive probability to \((2,2)\), so its first output coordinate is positive. It cannot equal \(F(\mu)\).

The same argument excludes randomized all-defined fields for every strictly monotone potential. For the all-one fields, the exact discrepancy is
\[
F\!\left(\bigotimes_i\mu_i\right)=(1/5,4/5).
\]

This does not refute the usual positive-interaction Weitz identity. It identifies a boundary-convention issue: the explicit Weitz fields in LMP’s proof, TeX lines 587–591, can have zero entries when the interaction has zeros, and their tilts can be undefined on boundary inputs.

**Repair:** Restrict the unqualified two-colour comparison to positive Potts interactions, or explicitly discuss the boundary conventions. Line 142 should inherit the same qualification.

Consequently, the zero-temperature random-field result should be described as the result for the all-defined notion stated in Theorem 2(1). The manuscript has not ruled out every interpretation involving limits of undefined boundary tilts. Its caveat at line 146 is necessary and should also govern the abstract’s wording.

### Audit of “What this means for the questions of [LMP]”

**Question 1 paragraph, line 146.**

- **CORRECT:** Universality means independence from \(\mu\).
- **CORRECT:** Allowing the distribution to depend on \(\mu\) permits an identity-potential mixture, by the convex-hull construction.
- **CORRECT:** Theorem 2 excludes all-defined universal fields for each stated Potts matrix and degree.
- **CORRECT with qualification:** The Appendix B consequences cannot be obtained using this unrestricted universal identity. At positive temperature, Part 2 also excludes the full-support formulation for continuous potentials. At zero temperature, the assertion must retain the boundary-convention qualification above.
- **CORRECT:** The final sentence expressly leaves undefined zero-field tilts at \(\beta=0\) unstudied.

**Question 3 paragraph, line 147.**

The equality-of-images examples and failure of fixed fields are correct. The random-field extension is correct under Theorem 2’s stated convention. It should not be read as a full-support zero-temperature random-field theorem.

**Jerrum paragraph, line 148.**

The source’s Conjecture 1 concerns polynomial-time approximate counting, sampling, and marginal computation for proper colourings at \(q\ge\Delta+1\); see TeX lines 68–78.

The manuscript’s use of the internal degree is correct:
\[
2\le d\le\Delta-1,\quad q\ge\Delta+1
\quad\Longrightarrow\quad d\le q-2.
\]
Thus Proposition 3.1 applies at zero temperature. At \(q=\Delta+1\), the root degree \(d=\Delta=q-1\) has a convex image; the manuscript correctly uses the smaller internal degrees.

The positive-answer route through both Questions 3 and 4 is unavailable. This proves no negative result about the conjectured algorithms themselves.

**Theorem 1.4 paragraph, line 149.**

**CORRECT.** LMP assumes \(d\ge2q\) and lower-tail bounds for every colour; see TeX lines 188–194. The Section 3 witness omits colour 1 with probability one, violating its tail condition. There is no contradiction.

**Question 2 paragraph, line 149.**

**CORRECT.** LMP’s Question 2 is a pseudometric inequality involving two input laws, rather than the vector identity studied here; see TeX lines 545–552.

**Appendix E comparison, line 160.**

**CORRECT.** Its matrix has diagonal \((1,\beta,\beta)\), with off-diagonal entries 1; see TeX lines 1042–1049. This differs from the three-colour Potts matrix, whose diagonal is \((\beta,\beta,\beta)\).

## 5. Independent exact computation

The programs and results are in the assigned working folder:

- `referee800_check.py`
- `referee800_zero.py`
- `referee800_verify.py`
- `referee800_faces.json`
- `referee800_q3_d3.json` through `referee800_q3_d6.json`
- `referee800_zero.json`
- `referee800_verification.json`

### 5.1. Rational points on the exposed face

**COMPUTED, exact rational arithmetic.**

Parameters:

- \(q=4,5\);
- \(d=2,3,4,5\);
- \(\beta=1/1000,1/3,1/2,999/1000\);
- additionally \(\beta=0\) for \((q,d)=(4,2),(5,2),(5,3)\).

This gives **35 parameter cases**.

The program:

1. Evaluates the raw output directly from each count vector.
2. Checks nonnegativity of the proposed supporting functional and identifies all equality count vectors.
3. Enumerates every word on the face.
4. Exhaustively constructs every support rectangle contained in those words, by growing singleton rectangles.
5. Inspects the outputs on each rectangle.
6. Tests all 45 rational face points with barycentric coordinates
   \[
   (i/8,j/8,k/8),\qquad i+j+k=8.
   \]
7. Constructs rational product marginals for every attained point and verifies their outputs exactly from the product formula.

In every case:

| Targets per case | Result |
|---|---:|
| Boundary points | 24 attained |
| Strict interior points | 21 excluded |

Totals: **840 attained, 735 excluded, zero discrepancies**.

These exclusions are not failures of a numerical optimizer. The exhaustive rectangle enumeration reduces every possible attaining product on the face to one of the checked segments.

Selected independently reproduced missing points at \(\beta=1/2\):

| \(q\) | \(d\) | Missing point |
|---|---:|---|
| 4 | 2 | \((1/3,2/9,2/9,2/9)\) |
| 4 | 3 | \((3/8,1/8,1/4,1/4)\) |
| 4 | 4 | \((2/5,1/15,4/15,4/15)\) |
| 4 | 5 | \((12/29,1/29,8/29,8/29)\) |
| 5 | 2 | \((1/4,1/6,1/6,1/6,1/4)\) |
| 5 | 3 | \((3/11,1/11,2/11,2/11,3/11)\) |
| 5 | 4 | \((2/7,1/21,4/21,4/21,2/7)\) |
| 5 | 5 | \((12/41,1/41,8/41,8/41,12/41)\) |

### 5.2. Products for random three-colour targets

**COMPUTED, with exact algebraic certificates.**

For every \(d=3,4,5,6\), I generated eight random rational targets at each of
\[
\beta=1/1000,\quad1/3,\quad1/2,\quad999/1000.
\]
Targets were rational convex combinations of independently selected pure-input outputs; no generating product measure was used.

The construction cones the boundary parameter loop to the uniform product. On each strip,
\[
G_c(r,t)=A_c(r)+tB_c(r)
\]
with rational-coefficient polynomials. The target equations eliminate \(t\), giving a univariate polynomial in \(r\).

Each saved certificate contains an isolated real root in a rational interval, a rational-function expression for \(t\), and bounds proving \(0<r,t<1\). A separate replay reconstructs the raw outputs from the original definition and checks the target equations modulo the root polynomial.

**All 128 certificates passed.**

At \(\beta=0\), another eight random rational simplex targets for each degree were attained using exact root certificates for the Section 4 construction.

**All 32 additional certificates passed.**

| \(d\) | Positive-temperature certificates | Zero-temperature certificates |
|---:|---:|---:|
| 3 | 32 | 8 |
| 4 | 32 | 8 |
| 5 | 32 | 8 |
| 6 | 32 | 8 |
| **Total** | **128** | **32** |

The maximum error of the printed floating approximations was \(2.23\cdot10^{-16}\) at positive temperature and \(4.45\cdot10^{-16}\) at zero temperature. The existence certificates themselves use exact arithmetic.

### 5.3. Additional checks and resource use

**COMPUTED:**

- All asserted supporting edges for \(q=3,\ 1\le d\le10\), at the four positive rational temperatures above: **40 polygon cases passed**.
- Balanced minima and strict inequality for the constant word for \(3\le q\le7,\ 2\le d\le8\), at \(\beta=0,1/1000,1/3,1/2,999/1000\): **175 cases passed**.
- The two-colour zero-temperature diagnostic above was reproduced exactly.

Mathematical verification programs ran sequentially. The largest recorded duration was **3.98 seconds**, and peak recorded resident memory was **62,537,728 bytes**. Neither `nice` nor `ps` was used.

An attempted reduction of `RLIMIT_AS` raised `ValueError` on this host; the reported memory bound is measured resident use, rather than an installed hard address-space cap.

Reproduction:

```sh
python3 referee800_check.py faces
python3 referee800_check.py q3 --d 3
python3 referee800_check.py q3 --d 4
python3 referee800_check.py q3 --d 5
python3 referee800_check.py q3 --d 6
python3 referee800_zero.py
python3 referee800_verify.py
```

The zero-temperature generator creates its result file exclusively; replaying existing certificates requires only the final command.

The manuscript’s own numerical totals in Section 7 were not independently reproduced in full and should not be described as checked by this report.

## 6. Prior work and attribution

### 6.1. Known records

**[H]: attribution is substantively fair, with documentary limits.**

The locally available DataCite metadata for [10.5281/zenodo.24701498](https://doi.org/10.5281/zenodo.24701498) describes:

- nonconvexity for \(q=4,d=2,0\le\beta<1\);
- equality with the simplex for proper three-colouring at degree two;
- failure of fixed universal fields there, including on full-support inputs;
- randomized fields and other classification parameters as outside its result.

This agrees with lines 7 and 157. Only the metadata abstract was available for inspection; I did not verify an unavailable full proof.

The metadata records registration on December 1 and an update on December 18. Registration date alone does not establish that every sentence of the current description was present on December 1.

**[D]: attribution is fair, but its immediate consequences need fuller recognition.**

I read the available manuscript and freshly fetched its [public GitHub TeX](https://github.com/DannyExperiments/convex-bp-no-universal-fields/blob/main/paper/main.tex). It proves precisely the two stated families:

1. proper colouring with \(q=d+1,\ d\ge2\);
2. three-colour positive-temperature Potts at degree two.

Its proper-colouring construction and its boundary-loop/winding proof are correctly credited at lines 79, 114 and 158. The current public manuscript does not claim the general classification or the random-field theorem. Its DOI is [10.5281/zenodo.24722110](https://doi.org/10.5281/zenodo.24722110).

The wording “theirs” at line 7 could be made more precise: [H] supplies the stated negative answer to Question 4; [H] and [D] supply the stated fixed-field counterexamples to Question 3.

### 6.2. Immediate consequences of [D] omitted from the scope discussion

**PROVED: uniform padding preserves every Potts output.**

Appending a uniform factor multiplies every raw coordinate by the same positive number:
\[
G_c(\nu\otimes\mathrm{Unif}[q])
=\left(1-\frac{1-\beta}{q}\right)G_c(\nu).
\]
Thus it preserves \(F\).

Consequently, [D]’s simplex result at \(\beta=0,d=q-1\) already implies
\[
\mathcal F^{\mathrm{prod}}=\Delta_q
\qquad\text{for every }d\ge q-1.
\]
This includes \(q=3,\beta=0\) in every degree considered here. Proposition 4.1 remains correct, but its higher-degree conclusion should be called an immediate consequence of [D], with an explicit extended construction supplied here.

There is also a fixed-field consequence.

**PROVED: under the all-defined convention, existence of fixed universal Potts fields in degree \(D\) implies their existence in every smaller degree \(d_0\), for \(q\ge3\).**

Test the higher-degree rule on
\[
\mu\otimes\mathrm{Unif}[q]^{\otimes(D-d_0)}.
\]
All fields are positive, by constant-point-mass tests. The first \(d_0\) tilted marginals come from fixed truncated fields applied to \(\mu\). The remaining marginals are fixed independently of \(\mu\); their contribution is a positive factor \(h_c\) multiplying each raw output coordinate.

For positive \(\beta\), a deterministic lower-degree input forces all \(h_c\) to be equal. At \(\beta=0\), the constant input of colour \(b\) forces equality of \(h_c\) for \(c\ne b\); varying \(b\), and using \(q\ge3\), again forces all \(h_c\) equal. The factors therefore cancel, leaving fixed universal fields in degree \(d_0\).

It follows that [D] already implies the all-admissible-input fixed-field obstruction for:

- \(q=3\), every \(d\ge2\), every \(0\le\beta<1\);
- \(\beta=0\), every \(q\ge3,\ d\ge q-1\).

**Required correction to line 160:** distinguish these consequences from additional results. The full-support assertion of Theorem 2(2) is a separate strengthening and should be discussed separately from the fixed-field, all-input conclusion.

### 6.3. Search coverage and limits

**COMPUTED/DOCUMENTARY: searches were performed on 2026-12-26 JST.**

| Channel | Scope inspected | Outcome |
|---|---|---|
| DataCite | Existing responses for `"antiferromagnetic Potts" AND convex`, `"belief propagation" AND Potts`, `"Liu, Mani and Pernice"`, and the arXiv identifier | Identified [H], [D], LMP and other records; no additional matching general result identified in those responses. |
| Zenodo | Both known records and a topic API request | Fresh requests were inaccessible. Existing responses report deletion of [H] and provide [D] metadata. |
| GitHub | Topic and identifier searches; `the-omega-institute/trureturing` issues; `lefttosolve2/open-math-agents` pull requests | No additional relevant classification or random-field result identified among returned results. |
| GitHub, direct follow-up | DannyExperiments’ index and linked result repository | Freshly confirmed [D]’s stated scope and manuscript. |
| arXiv | Existing topic-query feeds; fresh source and related-paper abstract pages | No additional matching theorem identified. Fresh API requests were inaccessible. |
| General web | Product-image convexity, classification, product-message representations, universal/randomized fields, source identifier and known titles | Found the public [D] repository; no additional matching result identified. |

The accessible abstracts of [arXiv:2603.17858](https://arxiv.org/abs/2603.17858) and [arXiv:2608.25491](https://arxiv.org/abs/2608.25491) do not advertise the classification or random-field result. Their full texts were not freshly verified in this audit, so I do not certify the manuscript’s historical claim about inspection of Remark 6.

Live DataCite, Zenodo and arXiv API retrievals were blocked or inaccessible. Shell networking also failed at name resolution; that line was not pursued further. Existing metadata copies and the accessible GitHub manuscript supplied the usable evidence.

**No exhaustive priority conclusion follows from these searches.**

## 7. Wording and status changes recommended

1. **Abstract, line 11:** retain the classification, but qualify the field statement with the all-defined convention. State separately the stronger positive-temperature full-support result for continuous potentials.

2. **Setting, line 27:** write the convex hull over admissible pure inputs, as proved above.

3. **Two-colour comparison, lines 56 and 142:** restrict the existence claim to positive interactions or explain the zero-temperature conventions. The unqualified claim is false under the manuscript’s own definition.

4. **Definition of \(B\), line 120:** replace “two” by “any two.”

5. **Question 1 discussion, line 146:** explain that LMP intends an invertible potential. Attach the zero-temperature qualification directly to the Appendix B statement, rather than leaving readers to infer it from a later caveat.

6. **Literature, lines 155–160:** distinguish registration dates from verified result dates; retain the abstract-only limitation for [H]; identify uniform-padding consequences of [D]; separate Theorem 2(1)’s fixed-field conclusion from Theorem 2(2)’s full-support strengthening.

7. **Status, line 5:** the disclosure is appropriately cautious. Once this report accompanies the manuscript, “have not been reviewed” should be updated to identify an AI referee report and its remaining source/wording corrections. This audit does not constitute human peer review or Lean verification.

8. **Search description, line 162:** preserve the distinction between historical searches, accessible evidence, and unavailable sources. This audit does not independently certify exhaustive citation coverage, the thesis text, the unavailable [H] proof, or all reported numerical runs.