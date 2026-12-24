# Referee report: REQ-485

**Verdict: Theorem 1 and Lemma W are PROVED.** The triangle classification and the averaging argument are correct. Making their constants explicit gives, for example,
\[
\boxed{m(d)\ge 2d-64\sqrt d\qquad(d\ge1).}
\]
The constant is not optimized.

The explanation of the coefficient \(2\) is correct as an obstruction to improving the **leading-order counting argument**. The assertion that an improvement necessarily requires a stability theorem, and the suggested coefficient \(3\), should remain **heuristic/conjectural**.

The literature search found relevant dimension-dependent difference-set bounds, but did not locate Theorem 1 or a stronger general MSTD cardinality bound. **This is not a novelty claim.**

All line references below refer to the frozen `NOTE3.md`.

## 1. Findings by location

| Location | Verdict | Assessment |
|---|---|---|
| Lines 10–16: affine basis, graphs and classes | **PROVED** | The coordinate uniqueness assertions hold, and \(F\) is simple with \(b\) edges. |
| Lines 18–21: difference-set lower bound | **PROVED** | All three intersection estimates are valid, including repeated summands. |
| Lines 23–24: sumset upper bound | **PROVED** | Removing the \(\alpha\) unordered pairs already represented in \(I+I\) is legitimate. |
| Lines 26–27: comparison | **PROVED** | An exact version is given below. |
| Lines 30–32: Step 4(i) | **PROVED** | Restricting each chosen tree to a neighborhood gives a forest; the total vertex-incidence count is at most \(2|N(x)|\). |
| Lines 33–36: Step 4(ii) | **PROVED** | The cancellation cases are exhaustive. The argument below supplies a uniform bound \(T_G\le k^2\). |
| Lines 37–38: Step 4(iii) | **PROVED** | One may use \(|G\cap F|\le4k\). |
| Lines 40–45: averaging | **PROVED** | The directed incidence sum is uniformly \(O(k^2)\); low-degree endpoints cost at most \(k\sqrt k\) edges. |
| Line 47: conclusion | **PROVED** | The explicit estimates below give \(C=64\). |
| Line 49: coefficient \(2\) | **PROVED at leading order; HEURISTIC beyond that** | Balanced cross-polytopes explain the obstruction. “Stability is necessary” is not established as a general logical necessity. |
| Lines 55–63: Lemma W | **PROVED** | The parity, energy and exposed-vertex arguments are correct. |
| Lines 65–72: number of large centres and table | **PROVED** | Every displayed entry agrees with the closed formula, including the \(p\ge10\) column. |
| Lines 51 and 74: original computational checks | **Not independently replayed** | The frozen directory contains only the note. Fresh independent checks are reported in §6. |

The asymptotic conclusion
\[
2\le\liminf_{d\to\infty}\frac{m(d)}d
\le\limsup_{d\to\infty}\frac{m(d)}d
\le\frac{16}{3}
\]
follows from Theorem 1 and the previously reviewed construction in ANS-469.

## 2. Theorem 1: complete quantitative verification

Put \(D=d+1\), choose an affine basis \(I\subset A\), and write
\[
X=A\setminus I,\qquad k=|X|.
\]
If \(k\ge D\), the desired conclusion is immediate. If \(k=0\), affine independence gives
\[
|A-A|-|A+A|=\frac{(D-1)(D-2)}2\ge0,
\]
so \(A\) is not MSTD. Hence assume \(1\le k<D\).

Use barycentric coordinates relative to \(I\). The points of \(I\) become the standard basis vectors \(e_1,\ldots,e_D\), and every point under consideration has coordinate sum one. Below, letters denoting elements of \(I\) also denote their basis vectors.

### The preliminary counts

A nonzero difference between two basis points determines its ordered pair uniquely. Consequently, two distinct points of \(X\) belong together to at most one class \(C_w\). Thus the trees chosen on the classes have disjoint edge sets, and
\[
|F|=\sum_w(|C_w|-1)=kD-|X-I|=b.
\]

The note’s intersection bounds give
\[
|A-A|\ge D(D-1)+1+2kD-2b-4\alpha-6k. \tag{1}
\]

For completeness, if \(x-i=a-c\), then \(x=i+a-c\). Since \(x\notin I\), the negative coordinate at \(c\) cannot cancel. The positive multiset \(\{i,a\}\) is therefore determined by \(x\), leaving at most two choices for \(i\). This proves the \(2k\) bound for \((X-I)\cap(I-I)\).

Likewise, an element of \((X-I)\cap(I-X)\) gives
\[
x+x'=i+i'.
\]
For \(x\ne x'\), the pair is an edge of \(G\), and contributes at most four values. For \(x=x'\), it contributes at most two. This proves the remaining intersection bound in (1).

The sumset estimate is
\[
|A+A|\le \frac{D(D+1)}2+kD+\frac{k(k+1)}2-\alpha. \tag{2}
\]

Since \(A\) is MSTD, (1) and (2) imply the exact comparison
\[
\frac{D^2}{2}+kD-\frac{k^2}{2}
<
3\alpha+2b+\frac{3D}{2}+\frac{13k}{2}-1. \tag{3}
\]

### Step 4(i): mixed triangles

Fix \(x\in X\). Each \(y\in N_G(x)\) has a unique representation
\[
x+y=a+c,
\]
where \(\{a,c\}\) is an unordered multiset.

Suppose \(y\in C_w\), so \(y-w=i\in I\). Then
\[
w+x=a+c-i.
\]

If \(i\notin\{a,c\}\), the coordinates determine the multiset \(\{a,c\}\) and \(i\), so this \(w\) admits at most one point of \(N_G(x)\).

Otherwise \(w+x\in I\). Write \(w+x=c\). The points in \(C_w\cap N_G(x)\) correspond precisely to neighbor sums containing \(c\). Each neighbor sum contains at most two distinct basis points.

For every \(w\), the restriction of its chosen tree to \(C_w\cap N_G(x)\) is a forest. Therefore
\[
e_F(N_G(x))
\le\sum_{c\in I}|C_{c-x}\cap N_G(x)|
\le2g(x). \tag{4}
\]

This argument applies to any choice of spanning trees.

### Step 4(ii): triangles of \(G\)

Let \(T_G\) be the number of unordered triangles of \(G\). Consider a triangle rooted at \(x\), and put
\[
U=x+y,\qquad V=x+z,\qquad R=y+z.
\]
Each is a two-element multiset of basis points, and
\[
2x=U+V-R.
\]

Let \(t\) be the multiset intersection size between \(R\) and \(U+V\). There are exactly three cases.

**Case \(t=0\).** The negative part of \(2x\) determines \(R\), and the positive part determines \(U+V\). A four-element multiset has at most three unordered partitions into two two-element multisets. Hence there are at most three rooted triangles of this kind for each \(x\).

**Case \(t=1\).** Write
\[
R=h+a,
\]
where \(h\) is the uncancelled negative basis point and \(a\) is the cancelled occurrence. The point \(h\) is determined by \(x\).

The occurrence \(a\) belongs to \(U\) or \(V\). Choose a corresponding neighbor, say \(y\), so \(a\in U=x+y\). For fixed \(x,y\), there are at most two choices for \(a\). Each determines \(R\), then \(V=2x+R-U\), and then \(z\).

Thus this case gives at most \(2g(x)\) rooted triangles.

**Case \(t=2\).** Now
\[
2x=c+e.
\]
We have \(c\ne e\), since otherwise \(x\in I\).

Neither \(U\) nor \(V\) can equal \(R\), since that would identify two triangle vertices. Consequently, after interchanging labels if necessary,
\[
U=f+c,\qquad V=g+e,\qquad R=f+g.
\]
It follows that
\[
y=f+\frac{c-e}{2}. \tag{5}
\]

Because \(y\ne x\), we have \(f\ne e\). If \(f=c\), the coordinates of \(y\) have coefficients \(3/2,-1/2\). Otherwise they have coefficients \(1,1/2,-1/2\). In either case, \(y\) uniquely determines \(c,e\), and hence \(x=(c+e)/2\).

Choose one neighbor of each rooted triangle by a fixed ordering. Mapping the rooted triangle to its ordered neighbor pair \((y,z)\) is injective, because \(y\) determines the root. There are at most \(k(k-1)\) such pairs.

Summing all three cases, and remembering that each triangle has three roots, gives
\[
3T_G\le3k+2\sum_xg(x)+k(k-1)
=3k+4\alpha+k(k-1)\le3k^2.
\]
Therefore
\[
\boxed{T_G\le k^2.} \tag{6}
\]

This supplies the uniform constant implicit in lines 33–36.

### Step 4(iii): common edges

For an edge common to \(G\) and \(F\), write
\[
x+x'=a+c,\qquad x-x'=i-j,
\]
where \(i\ne j\). Then
\[
2x=a+c+i-j.
\]

If \(j\notin\{a,c\}\), the coordinates of \(x\) determine \(j\) and the positive multiset \(\{a,c,i\}\). Choosing \(i\) among at most three possibilities determines \(x'\). These edges number at most \(3k\).

If cancellation occurs, say \(j=a\), then
\[
x=\frac{c+i}{2},\qquad
x'=a+\frac{c-i}{2}.
\]
Here \(c\ne i\), and the coordinate-pattern argument used in (5) shows that \(x'\) uniquely determines \(a,c,i\), hence the edge. These edges number at most \(k\).

Thus
\[
\boxed{h:=|G\cap F|\le4k.} \tag{7}
\]

### Step 5: averaging with explicit errors

Let \(F'=F\setminus G\), with \(b'=|F'|=b-h\). Put
\[
g(y)=\deg_G(y),\qquad f(y)=\deg_{F'}(y),\qquad
s(y)=k-g(y)-f(y)\ge0.
\]

For an **ordered** edge \((x,y)\) of \(G\), define
\[
T(x,y)=|N_G(x)\cap(N_G(y)\cup N_{F'}(y))|.
\]
The union bound gives
\[
s(y)\ge g(x)-T(x,y). \tag{8}
\]

The total error is controlled as follows:
\[
\begin{aligned}
\sum_{(x,y)\in\vec E(G)}T(x,y)
&=6T_G+2\sum_xe_{F'}(N_G(x))\\
&\le6k^2+4\sum_xg(x)\\
&=6k^2+8\alpha\\
&\le10k^2. \tag{9}
\end{aligned}
\]

Take \(\tau=\sqrt k\), and call \(y\) large when \(g(y)\ge\tau\). Average (8) over \(x\in N_G(y)\), then sum over large \(y\). Equation (9) bounds the total error by \(10k^2/\tau\).

At most \(k\tau\) edges have a nonlarge endpoint. Each edge whose two endpoints are large contributes
\[
\frac{g(x)}{g(y)}+\frac{g(y)}{g(x)}\ge2.
\]
Since all omitted terms and all \(s(y)\) are nonnegative,
\[
\sum_y s(y)\ge2(\alpha-k\tau)-\frac{10k^2}{\tau}
=2\alpha-12k^{3/2}. \tag{10}
\]

Finally,
\[
3\alpha+2b'
=k^2-\sum_y s(y)+\alpha
\le k^2-\alpha+12k^{3/2}.
\]
Using (7),
\[
\boxed{3\alpha+2b\le k^2-\alpha+12k^{3/2}+8k.} \tag{11}
\]

This verifies the averaging in lines 43–45, including its orientation and denominator factors.

### Step 6: an explicit \(C\)

Combining (3) and (11),
\[
\frac{(D-k)(D+3k)}2+\alpha
<
12k^{3/2}+\frac{29k}{2}+\frac{3D}{2}-1
\le12D^{3/2}+16D-1.
\]
Because \(D+3k\ge D\),
\[
D-k<24\sqrt D+32.
\]
Hence
\[
n=D+k>2D-24\sqrt D-32
=2d-24\sqrt{d+1}-30.
\]
For \(d\ge1\),
\[
24\sqrt{d+1}+30
\le(24\sqrt2+30)\sqrt d<64\sqrt d.
\]
Therefore
\[
\boxed{|A|\ge2d-64\sqrt d.}
\]

## 3. What the coefficient \(2\) means

Line 49 should use a precise example in place of the unfinished expression “\(2(d+1)-\cdots\).”

Take the cross-polytope
\[
P_d=\{\pm e_1,\ldots,\pm e_d\}.
\]
It has affine dimension \(d\), cardinality \(2d\), and
\[
|P_d+P_d|=|P_d-P_d|=2d^2+1.
\]

Choose
\[
I=\{e_1,-e_1,e_2,\ldots,e_d\},\qquad
X=\{-e_2,\ldots,-e_d\}.
\]
Then
\[
D=d+1,\qquad k=d-1,\qquad
\alpha=0,\qquad b=\binom{k}{2}.
\]
Both sides of the principal comparison have leading term \(d^2\).

Equivalently, if \(k=\lambda D\), the leading expression in Step 6 is
\[
\frac{D^2}{2}(1-\lambda)(1+3\lambda).
\]
Its relevant zero is \(\lambda=1\), corresponding to \(n=D+k\sim2d\).

Thus **the displayed leading-order inequalities cannot yield a coefficient larger than \(2\)**. The balanced examples are not counterexamples to a stronger theorem for strictly MSTD sets. They show that additional information is required to distinguish strict sum dominance from balance.

A stability theorem is a plausible way to obtain that information. Its necessity, and the proposed coefficient at least \(3\), remain **heuristic/conjectural**.

## 4. Lemma W

Write
\[
Q=\sum_{r(s)\ge6}w(r(s)),\qquad
S=|A+A|,\qquad E=\sum_sr(s)^2.
\]

### Parity and the upper energy bound

Off-diagonal ordered representations occur in reversed pairs. Since doubling is injective in a torsion-free group, exactly \(n\) sums have odd multiplicity.

For \(1\le r\le5\),
\[
r^2\le6r-8+3\mathbf1_{\{r\text{ odd}\}},
\]
and for \(r\ge6\), the difference between the two sides is exactly \(w(r)\). Summing gives
\[
E\le6n^2+3n-8S+Q. \tag{12}
\]

### Three singleton difference pairs

Let \(K=\operatorname{conv}(A)\). The polytope \(K-K\) is full-dimensional and centrally symmetric. In dimension at least three, it has at least three opposite pairs of vertices.

Every vertex \(v\) of \(K-K\) has a unique representation \(v=a-b\) with \(a,b\in A\). Indeed, choose a linear functional exposing \(v\). Its maximizing and minimizing faces on \(K\) must both be singletons; otherwise their differences would give more than one maximizer on \(K-K\).

Therefore at least three opposite difference pairs have multiplicity one. This justifies line 60.

### Lower energy bounds

Choose one representative from each opposite nonzero difference pair, with multiplicities \(\delta_1,\ldots,\delta_t\). Then
\[
\sum_i\delta_i=N=\frac{n(n-1)}2,\qquad
E=n^2+2\sum_i\delta_i^2.
\]
MSTD implies
\[
2t+1<S,\qquad t\le\frac{S-2}{2}. \tag{13}
\]

Remove three singleton multiplicities. For integer \(\delta\),
\[
\delta^2\ge5\delta-6,\qquad
\delta^2\ge7\delta-12.
\]
Consequently,
\[
\begin{aligned}
E&\ge n^2+6+2[5(N-3)-6(t-3)],\\
E&\ge n^2+6+2[7(N-3)-12(t-3)].
\end{aligned}
\]
Combining these with (12)–(13) yields
\[
Q\ge2S-8n+24,\qquad
Q\ge2n^2-10n+60-4S.
\]
Twice the first inequality plus the second gives
\[
\boxed{Q\ge\frac{2n^2-26n+108}{3}.}
\]

This proves Lemma W.

The same argument, using at least \(d\) singleton difference pairs, also gives
\[
Q\ge\frac{2n^2-26n+48+20d}{3}
\]
in affine dimension \(d\ge3\).

### Number of large centres

The numerator is always positive:
\[
2n^2-26n+108
=2\left(n-\frac{13}{2}\right)^2+\frac{47}{2}.
\]
Thus \(p=\max_s r(s)\ge6\). Since \(w(r)\) increases for integers \(r\ge6\), the number of sums having multiplicity at least six is at least
\[
\left\lceil\frac{2n^2-26n+108}{3w(p)}\right\rceil.
\]

The table is correct:

| \(n\) | \(p=6\) | \(p=7\) | \(p=8\) | \(p=9\) | \(p\ge10\) |
|---:|---:|---:|---:|---:|---:|
| 11 | 3 | 2 | 1 | 1 | 1 |
| 12 | 4 | 3 | 2 | 1 | 1 |
| 13 | 5 | 3 | 2 | 2 | 1 |
| 14 | 6 | 4 | 2 | 2 | 1 |

For these four rows, the final column remains one when \(p>10\), so its stated heading is valid.

## 5. Literature assessment

Searches were conducted on **2026-12-24 JST**, completed by **12:04:49 JST**.

### Classical dimension bounds

Freiman’s sumset lemma and the Freiman–Heppes–Uhrin difference-set analogue state
\[
|A+A|,\ |A-A|
\ge(d+1)n-\frac{d(d+1)}2.
\]
Ruzsa’s asymmetric generalization also appears in the introduction of Conlon–Lim. These results are explicitly recorded there. [Conlon–Lim, *Difference sets in \(\mathbb R^d\)*, pp. 1–2](https://arxiv.org/pdf/2110.09053).

These separate lower bounds do not give Theorem 1 by comparison with the trivial sumset upper bound: the gap is
\[
\frac{n(n+1)}2-
\left((d+1)n-\frac{d(d+1)}2\right)
=\frac{(n-d)(n-d-1)}2.
\]
For \(n>d+1\), this leaves room for strict sum dominance.

### Stronger difference-set estimates

Mudgal proves, for fixed \(d\ge4\),
\[
|A-A|\ge
\left(2d-2+\frac1{d-1}\right)n
-O_d(n^{1-\delta}),
\]
where the constants and exponent depend on \(d\). This is a different asymptotic regime from the uniform \(n\asymp d\) regime needed here. [Mudgal, *New lower bounds for cardinalities of higher dimensional difference sets and sumsets*](https://arxiv.org/abs/2110.11300).

Conlon–Lim’s Theorem 1.2 gives the sharp expression
\[
|A-A|\ge
\left(2d-2+\frac1{d-1}\right)n-(2d^2-4d+3),
\]
**provided \(n\) is sufficiently large in terms of \(d\)**. That qualification must be retained; the editorial introduction is less explicit about it. [Conlon–Lim, Theorem 1.2](https://arxiv.org/pdf/2110.09053).

Moreover, even granting this expression for all sizes would not derive the present MSTD bound using only \(|A+A|\le n(n+1)/2\). For \(d\ge3\), twice the gap between that upper bound and this lower bound is
\[
n^2-\left(4d-5+\frac2{d-1}\right)n+4d^2-8d+6.
\]
Its discriminant is
\[
17-8d-\frac4{d-1}+\frac4{(d-1)^2}<0,
\]
so the gap is always positive.

Theorem 1 instead uses a **joint comparison of sums and differences**, retaining their shared collision structure.

### MSTD-specific sources and dimension conventions

Nathanson’s *MSTD sets and Freiman isomorphisms* proves the eight-element minimum and rigidity of the eight-element equality pattern. It does not supply the general bound under review. Its Theorems 6–7 are relevant to the distinction between affine realizations and Freiman equivalence. [Nathanson, Theorems 6–7](https://arxiv.org/pdf/1609.04578).

The inspected higher-dimensional construction paper concerns generalized MSTD constructions rather than a general minimum-cardinality lower bound in terms of dimension. [Kim–Miller, *Constructions of generalized MSTD sets in higher dimensions*](https://web.williams.edu/Mathematics/sjmiller/public_html/math/papers/MSTD_Generalized_d_Dim.pdf).

The distinction recorded in ANS-471 remains necessary: the affine dimension of a particular realization can be smaller than the universal Freiman dimension. The proof above also applies to the universal torsion-free realization, so it gives the analogous bound in terms of Freiman dimension. The earlier paper-specific comparison with Zhu was not fully repeated in this review.

### Search scope and limitations

Search phrases included:

- `MSTD sets affine dimension minimum cardinality dimension difference sets lower bound`;
- `"MSTD sets" "affine dimension"`;
- `"MSTD" "Freiman dimension"`;
- `"sum-dominant sets" "dimension"`;
- `"more sums than differences" "Freiman dimension"`;
- `"Sum of sets in several dimensions" Ruzsa exact bound`.

I also searched:

- **OEIS:** a site-restricted dimension query; direct `MSTD` search retrieval failed. No successful comprehensive OEIS check is claimed.
- **the-omega-institute/trureturing:** repository searches for `MSTD`, `"MSTD" "dimension"`, and `"MSTD" "affine"`. The first returned Fibonacci-discrepancy and finite-group material; the latter searches returned no matches. The Fibonacci item concerns proportions of non-Fibonacci elements, not affine dimension. [Inspected repository item](https://github.com/the-omega-institute/trureturing/blob/3d907412960a2574a4f16411df0e523256cd8203/Problems/chu-2026-fibonacci-discrepancy-sharpness.md).
- **Left to Solve pull requests:** searches for `MSTD`, `"sum-dominant"`, and `"Freiman" "dimension"`. Returned material did not establish the requested general dimension bound.

**Literature conclusion:** no prior theorem establishing this bound, or a stronger general bound, was located in this bounded search. Priority remains unestablished.

## 6. Independent numerical checks

The fresh script `verify485.py` completed successfully; its output is in `verify485.log`.

**Numerical, with the tested ranges stated:**

- **47,677 configurations** were checked.
- For \(D=2,3\), the script exhaustively tested every \(X\) of size at most four from the integer-coordinate pool
  \[
  \sum_i x_i=2,\qquad -2\le x_i\le4,
  \]
  excluding the basis \(I=\{2e_i\}\).
- It additionally tested 100 generated configurations for each \(D=2,\ldots,8\), cross-polytopes, and the previously reviewed fifteen-point MSTD example.
- Across these configurations, it verified the two set-size bounds, simplicity and size of \(F\), Step 4(i), \(T_G\le k^2\), \(|G\cap F|\le4k\), the directed-incidence bound (9), and the explicit graph bound (11).
- Independently enumerating all three two-element basis sums for \(D=2,\ldots,8\) produced **73,296 valid ordered triangle identities**. These exercised all cancellation cases, including repeated labels.
- The energy identities and Lemma W were checked on the fifteen-point example and 200 generated full-dimensional subsets of \(\mathbb Z^3\).

For the fifteen-point example, the computed values were
\[
n=15,\quad |A+A|=96,\quad |A-A|=95,\quad E=747,\quad Q=128.
\]
Every entry of the centre-count table was recomputed exactly.

These finite checks support the audit; the unrestricted conclusions rest on the hand proofs above.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a note (`NOTE3.md`, not included), written before the text of [AMR-2026-032](../papers/mstd-dimension/paper.md). Theorem 1 of the note is Theorem 1(b) of the paper, with the constant 64 from the report, and Lemma W is Lemma 6; Steps 4(i) to 4(iii) are Step 3 in Section 5. The programs written for the review are not included. The report above is unchanged. SHA-256 of the original report: `56c8922f7caa999fb4805844e464053fd62434205181053016a8a8b3f88f265e`.
