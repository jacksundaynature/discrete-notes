**REQ-806 — Referee report and further analysis**

**Theorems A and B are PROVED.** Their substantive steps are correct. The asymptotic conclusion in Theorem A needs a short finite-\(q\) argument, supplied below. The notation \(t\notin\mathbb F_4\) in Theorem B should be clarified when \(k\) is odd.

The attack produced an exact stability identity, a finite-\(q\) strengthening for \(R(q)\), and obstructions to several construction strategies. **I did not obtain a smaller universal leading coefficient for \(R(q)\), or sets of size greater than \(q+1\) for infinitely many \(q\).**

No novelty is claimed for any statement in this report.

Line references refer to the two frozen notes specified in the request. Computations below were written from the dot-product definition without importing the supplied programs. I also read the earlier report `ANS-747`; this is not a blind review.

**1. Theorem A: line-by-line verdict**

Write
\[
D=q+1-f,\qquad r=D/2.
\]

| Location in `NOTE2.md` | Verdict | Finding |
|---|---|---|
| Lines 6–8: definitions and \(R(q)\le W(q)\) | **CORRECT / PROVED** | The distinction is exactly whether isotropic collinear triples are forbidden. If \(f=0\), the definitions coincide. |
| Line 12: \(q<n\Rightarrow n\le2q-2\) | **CORRECT / PROVED** | The argument at line 22 establishes this. |
| Line 14: \(2r\,g(n,2q-n)\le n(n-1)\) | **CORRECT / PROVED** | Components, isolated edges, and unused vertices are handled correctly. |
| Lines 19–20: bipartite incidence graph | **CORRECT / PROVED** | Each selected point gives one edge between its two coordinate lines. |
| Lines 20–21: every edge has a degree-one endpoint | **CORRECT / PROVED** | Otherwise that selected point is the vertex of a noncollinear right angle. |
| Line 21: nonempty components are stars | **CORRECT / PROVED** | A connected graph with this edge property has at most one vertex of degree greater than one. |
| Line 22: \(n+k\le2q\), and \(k\ge2\) when \(n>q\) | **CORRECT / PROVED** | A star with \(m\) edges has \(m+1\) vertices. Both bipartition classes contain a vertex of degree at least two; these cannot belong to the same star. |
| Line 23: a star contributes \(\binom m2\) point pairs | **CORRECT / PROVED** | These are precisely its pairs on the central coordinate line. An isolated edge contributes zero. |
| Line 24: padding with zero-size stars | **CORRECT / PROVED** | This proves \(g(n,k)\ge g(n,2q-n)\) in the required direction. |
| Lines 24–25: summing over orthogonal direction pairs | **CORRECT / PROVED** | Each unordered pair of distinct points has one direction, so it is counted at most once. |
| Lines 25–26: \(\binom m2\ge4m-10\) | **CORRECT / PROVED** | The difference is \((m-4)(m-5)/2\), nonnegative for every nonnegative integer \(m\). |
| Line 26: “\(n=\beta q\)” and the \(O(1)\) conclusion at line 16 | **GAP in exposition, repaired below** | The limiting quadratic identifies the leading coefficient. A finite quadratic establishes the stated \(O(1)\) remainder. |

Here is the complete bound, including that repair.

For one orthogonal pair, let the nonempty star components have edge counts \(m_1,\dots,m_k\). Then
\[
\sum_i m_i=n,\qquad k\le2q-n,
\]
and the number of selected point pairs in those two directions is
\[
\sum_i\binom{m_i}{2}\ge g(n,2q-n).
\]
Summing over the \(r\) pairs gives
\[
D\,g(n,2q-n)\le n(n-1).
\tag{1}
\]
Moreover,
\[
g(n,2q-n)\ge4n-10(2q-n)=14n-20q.
\]
Consequently,
\[
F(n):=n^2-(14D+1)n+20qD\ge0.
\tag{2}
\]

Set
\[
U(q,f)=
\frac{14D+1-\sqrt{(14D+1)^2-80qD}}2.
\tag{3}
\]
The larger-root branch is impossible: \(n\le2q-2\), while
\[
F(2q)=2q(2q-4D-1)<0
\]
for the nonalternating forms under consideration. Thus \(n\le U(q,f)\). Since \(D=q+O(1)\),
\[
U(q,f)=(7-\sqrt{29})q+O(1).
\]
The case \(n\le q\) is immediate. Therefore
\[
\boxed{R(q)\le W(q)\le(7-\sqrt{29})q+O(1).}
\]

**2. Theorem B: line-by-line verdict**

| Location in `NOTE2.md` | Verdict | Finding |
|---|---|---|
| Line 30: \(W(2^k)\ge3q/2\), \(k\ge3\) | **CORRECT / PROVED** | The construction and all possible locations of a right-angle vertex check out. |
| Lines 32–33: choice of \(t\) and \(\kappa\) | **CORRECT, with a notation clarification** | Choose \(t\) of degree greater than two over \(\mathbb F_2\). When \(k\) is odd, \(\mathbb F_4\) is not a subfield of \(\mathbb F_q\). |
| Line 33: independence and trace pairing | **CORRECT / PROVED** | The three independent trace functionals make the specified system surjective. There are exactly \(q/8\) choices of \(\kappa\). |
| Lines 34–35: three sets of size \(q/2\) | **CORRECT / PROVED** | Their columns are distinct, and each defining trace functional is nonzero. |
| Line 37: inner-product formula and slope criterion | **CORRECT / PROVED** | Both formulas are correct in characteristic two. |
| Line 38: treatment of the isotropic direction | **CORRECT / PROVED** | A leg in the vertex’s own column cannot be perpendicular to a leg going to another column. |
| Lines 39–40: three trace identities | **CORRECT / PROVED** | The relevant products are \(t\), \(1+t\), and \(t+t^2\), each having trace one after multiplication by \(\kappa\). |
| Line 41: both remaining points in one other column | **CORRECT / PROVED** | The forbidden difference is exactly the difference between the two column labels. |
| Lines 42–43: remaining points in different columns | **CORRECT / PROVED** | Multiplication and the trace cancellation are correct. |
| Lines 45–46: construction tests and negative controls | **COMPUTED — confirmed** | Independently checked through \(q=128\); the four reported negative-control counts were reproduced. |
| Line 46: maximality at \(q=8,16\) | **COMPUTED — confirmed** | Every outside point was tested. |
| Line 47: \(W(8)=12\) | **CORRECT / PROVED** | Follows from A and B, without relying on the exhaustive search. |
| Line 48: \(24\le W(16)\le25\) | **CORRECT / PROVED** | Again follows from A and B. |
| Line 48: \(W(4)=4\) | **COMPUTED — confirmed** | All \(2^{16}\) subsets were independently enumerated. |
| Lines 49–50: limitation of arguments valid for \(W\) | **CORRECT / PROVED** | A uniform coefficient below \(3/2\) for \(W\) is impossible. An odd-characteristic argument is not ruled out. |

For completeness, here is a self-contained verification.

Choose \(t\in\mathbb F_q\) satisfying no nonzero polynomial of degree at most two over \(\mathbb F_2\). Such an element exists for \(q\ge8\). Nondegeneracy of the trace pairing gives \(\kappa\) with
\[
\operatorname{Tr}(\kappa)=0,\qquad
\operatorname{Tr}(\kappa t)=1,\qquad
\operatorname{Tr}(\kappa t^2)=0.
\tag{4}
\]
These conditions also imply \(\kappa\ne0\).

Use
\[
P(x,y)=(x+y,y).
\]
Then
\[
B(P(x,y),P(x',y'))=xx'+xy'+x'y.
\tag{5}
\]
For \(\{a,b,c\}=\{0,1,t\}\), select
\[
E_a=\{P(a,y):\operatorname{Tr}(\kappa(b+c)y)=0\}.
\]
Each column contributes \(q/2\) points.

Consider a possible right-angle vertex \(P(a,y_a)\). If one other point is in column \(a\) and another is outside it, their leg dot product is the product of two nonzero field elements. If both other points are in column \(a\), the triple is collinear and allowed for \(W\).

It remains to consider points in columns \(b,c\). Put
\[
u=b+c,\qquad v=a+c,\qquad w=a+b.
\]
Then \(u=v+w\), and
\[
\operatorname{Tr}(\kappa uv)
=\operatorname{Tr}(\kappa uw)
=\operatorname{Tr}(\kappa vw)=1.
\tag{6}
\]

If both points lie in column \(b\), orthogonality says
\[
y_b+y_b'=w.
\]
Their membership conditions instead give
\[
\operatorname{Tr}(\kappa v(y_b+y_b'))=0,
\]
contradicting (6). The same argument applies to column \(c\).

If one point lies in each column, orthogonality says
\[
\frac{y_a+y_b}{w}+\frac{y_a+y_c}{v}=1.
\]
Multiplying by \(\kappa vw\) gives
\[
\kappa(uy_a+vy_b+wy_c)=\kappa vw.
\]
The left side has trace zero by the three membership conditions; the right side has trace one. This excludes every noncollinear right angle and proves
\[
\boxed{W(2^k)\ge3\cdot2^{k-1}\quad(k\ge3).}
\]

**3. Checks on the supporting `NOTE.md`**

| Location | Verdict | Finding |
|---|---|---|
| Lines 19, 24–26 | **CORRECT / PROVED** | The nonisotropic-line lower bound and row/column upper bound are valid. |
| Lines 30–40 | **CORRECT / PROVED** | The direction bound \(\delta_P\le(q+1+f)/2\) counts fixed directions correctly. |
| Lines 42–46 | **CORRECT / PROVED** | The tangent and rich-line identities have no double-counting problem. |
| Lines 48–52 | **CORRECT / PROVED** | Cauchy–Schwarz and the monotone substitution have the stated inequality directions. |
| Line 54 | **CORRECT / PROVED** | The elliptic quadratic and its root are correct. |
| Line 55 | **GAP in exposition, repairable** | As in A, the finite quadratic supplies the \(O(1)\) remainder. |
| Lines 73–80, Lemma 2 | **CORRECT / PROVED** | The involution \(s\mapsto\lambda/s\), including its two allowed fixed points in the split case, is correct. |
| Line 129 | **CONJECTURED** | The asserted exact values for all larger fields are not established by the notes. |
| Line 130: “for \(q\ge13\), maximum sets are lines” | **WRONG** | The noncollinear \(27\)-point example below disproves it. This correction was already identified in `ANS-747`. |

The finite quadratic behind the original Theorem 1 is
\[
(q+1-f)n^2
-\bigl[q(q+1)-f(q+2)\bigr]n
-q(q+1)(q-1+f)\le0.
\]
Its positive root is \(\varphi q+O(1)\).

For the counterexample to line 130, over \(\mathbb F_{27}\) with the standard dot product take
\[
H=\{(t,t^3):t\in\mathbb F_{27}\}.
\]
For distinct parameters, the dot product at any vertex has the form
\[
uv+u^3v^3=w(1+w^2),\qquad w=uv\ne0.
\]
It cannot vanish because \(-1\) is nonsquare in \(\mathbb F_{27}\). The graph is noncollinear: otherwise \(t^3=\alpha t\) for all \(t\), which is impossible for a degree-three polynomial on 27 elements.

If \(R(27)=27\), this is a noncollinear maximum set. If \(R(27)>27\), a maximum set is necessarily noncollinear. Either way, line 130 is false.

I did not rerun the large exhaustive searches at \(q=19,23,25\) in this review.

**4. Attack results**

**4.1. PROVED: optimizing \(g\) cannot improve A’s leading coefficient**

Balancing two parts whose sizes differ by at least two strictly decreases their contribution to \(g\). Hence, if
\[
n=ak+b,\qquad 0\le b<k,
\]
then
\[
g(n,k)=(k-b)\binom a2+b\binom{a+1}{2}.
\tag{7}
\]

In particular, whenever
\[
\frac85q\le n\le\frac53q,
\]
the optimal parts for \(k=2q-n\) have sizes four and five, and
\[
\boxed{g(n,2q-n)=14n-20q.}
\tag{8}
\]
Indeed, their numbers are
\[
\#\{\text{size }4\}=10q-6n,\qquad
\#\{\text{size }5\}=5n-8q.
\]

Since
\[
\frac85<7-\sqrt{29}<\frac53,
\]
the linear estimate used in A is already exact near its asymptotic obstruction. A better evaluation of the same integer optimization, followed by the same pair-count sum, cannot decrease the coefficient.

This is a limitation of that relaxation, not a construction realizing it geometrically.

**4.2. PROVED: an exact identity isolates the missing geometric information**

For a \(W\)-admissible set \(E\), define:

- \(S\): incidences of selected points with rich nonisotropic lines;
- \(Z\): empty nonisotropic affine lines;
- \(I\): unordered selected pairs in isotropic directions;
- \(\Delta=rn-S\);
- \[
  H=\sum_{\substack{L\text{ nonisotropic}\\a_L=|E\cap L|\ge2}}
       (a_L-4)(a_L-5).
  \]

All five quantities are nonnegative. In particular, \(\Delta\ge0\) is the pointwise restriction that at most one direction in each orthogonal pair is seen.

Then
\[
\boxed{
n(n-1)-D(14n-20q)
=12\Delta+20Z+H+2I.
}
\tag{9}
\]

To prove it, let \(K\) and \(N_1\) count rich and singleton nonisotropic lines. Counting incidences and lines gives
\[
S+N_1=nD,\qquad K+N_1+Z=qD,
\]
so
\[
K=S-(n-q)D-Z.
\]
Also,
\[
\begin{aligned}
n(n-1)-2I
&=\sum_{\text{rich nonisotropic }L}a_L(a_L-1)\\
&=8S-20K+H\\
&=D(14n-20q)+12\Delta+20Z+H.
\end{aligned}
\]
This proves (9).

Consequently, any sequence approaching
\[
n=(7-\sqrt{29}+o(1))q
\]
must satisfy
\[
\Delta=o(q^2),\qquad Z=o(q^2),\qquad
H=o(q^2),\qquad I=o(q^2).
\tag{10}
\]
Thus almost all rich nonisotropic lines must be 4- or 5-secants, almost all point/orthogonal-pair choices must be used, and only \(o(q^2)\) nonisotropic lines can be empty.

A concrete route to a smaller coefficient would be a uniform positive lower bound
\[
12\Delta+20Z+H+2I\ge\eta q^2
\]
for relevant sets, with fixed \(0<\eta<7\). Equation (9) would then give
\[
\frac nq\le7-\sqrt{29+\eta}+o(1).
\tag{11}
\]

**CONJECTURED / unresolved:** I have not proved such a uniform gap. The simultaneous realizability of the near-equality conditions (10) is the remaining geometric issue.

**4.3. PROVED: a finite-\(q\) strengthening specifically for \(R\)**

For \(R\)-admissible sets, every isotropic line contains at most two points. In each isotropic direction, if \(n>q\), at least \(n-q\) lines contain two points. Therefore
\[
I\ge f(n-q).
\]
Retaining these omitted pairs in the proof of (1) yields
\[
\boxed{
D\,g(n,2q-n)+2f(n-q)\le n(n-1).
}
\tag{12}
\]

Its linear-envelope consequence is
\[
\boxed{
n^2-\bigl[14(q+1)-12f+1\bigr]n
+20q(q+1)-18fq\ge0.
}
\tag{13}
\]
For \(f>0\), this strengthens A at finite \(q\). It does not change the leading coefficient, because \(f\) is bounded.

**4.4. PROVED: additive constructions cannot exceed \(q\), and saturated ones cannot simply be augmented**

Let \(H\) be an additive subgroup of \(\mathbb F_q^2\) containing no noncollinear right angle, for a nonalternating nondegenerate symmetric form. Then
\[
\boxed{|H|\le q.}
\tag{14}
\]

If \(H\) contains a nonisotropic vector \(u\), the additive map
\[
h\longmapsto B(u,h)
\]
is injective on \(H\): a nonzero kernel element would be independent of \(u\) and would form a forbidden right angle with \(0,u\). Hence \(|H|\le q\).

If all elements of \(H\) are isotropic, then \(H\) lies on an isotropic line. In odd characteristic this follows by polarization; in characteristic two the isotropic locus of a nonalternating binary symmetric form is one line. Again \(|H|\le q\).

There is also an augmentation obstruction. Suppose \(|H|=q\) and \(H\) contains a nonisotropic \(u\). The preceding map is then bijective. For every \(z\notin H\), choose \(a\in H\) with
\[
B(u,a)=B(u,z).
\]
The three points
\[
a,\quad a+u,\quad z
\]
form a noncollinear right angle at \(a\). Thus \(H\) is inclusion-maximal even for \(W\).

This applies to the known right-angle-free additive Frobenius graphs. Such graphs provide noncollinear \(q\)-point examples, but neither taking a larger additive subgroup nor adding a point to an intact saturated graph produces the requested larger family.

For odd \(q\), Lemma 2 also shows that a noncollinear \(R\)-admissible set contained in two lines has size at most \(q+1\): each nonisotropic supporting line contributes at most \((q+1)/2\), and an isotropic line contributes at most two. A construction exceeding \(q+1\) must leave this two-line family.

**4.5. PROVED: the three-column characteristic-two construction does not transfer at the same density to odd prime fields**

Here is a restricted odd-characteristic result.

Let \(p\) be an odd prime, use the split form
\[
B((x,y),(x',y'))=xy'+x'y,
\]
and suppose a \(W\)-admissible set lies on at most three parallel isotropic lines. Then
\[
\boxed{|E|\le p+3.}
\tag{15}
\]

Write the nonempty columns as \(\{a_i\}\times A_i\), with \(s_i=|A_i|\). For \(i\ne j\), a right angle at \((a_j,z)\) between two distinct points \((a_i,u),(a_i,v)\) occurs exactly when
\[
u+v=2z.
\]
Thus
\[
(A_i\mathbin{\dot+}A_i)\cap2A_j=\varnothing,
\tag{16}
\]
where the dotted sum requires distinct summands.

Fixing \(z\in A_j\), the reflection \(u\mapsto2z-u\) first gives
\[
s_i\le(p+1)/2.
\]
The restricted-sum estimate
\[
|A_i\mathbin{\dot+}A_i|\ge2s_i-3
\tag{17}
\]
then gives
\[
2s_i+s_j\le p+3.
\]
Summing over ordered pairs of the \(t\ge2\) nonempty columns gives
\[
3(t-1)|E|\le t(t-1)(p+3),
\]
so \(|E|\le t(p+3)/3\). This implies (15); one nonempty column has at most \(p\) points.

For completeness, (17) has a short polynomial proof in the range used here. If \(A\) has size \(a\ge2\) and its restricted sumset had size at most \(2a-4\), enlarge that sumset to a set \(C\) of size \(2a-4\). The polynomial
\[
F(X,Y)=(X-Y)\prod_{c\in C}(X+Y-c)
\]
vanishes on \(A\times A\). On \(A\times A'\), where \(A'\subset A\) has size \(a-1\), its degree is
\[
(a-1)+(a-2).
\]
The coefficient of \(X^{a-1}Y^{a-2}\) is
\[
\binom{2a-4}{a-2}-\binom{2a-4}{a-1}
=\frac1{a-1}\binom{2a-4}{a-2}\ne0
\]
in \(\mathbb F_p\), since \(2a-4<p\). But the grid interpolation identity expresses this coefficient as a weighted sum of the values of \(F\) on \(A\times A'\), all zero. This contradiction proves (17).

This restricted result does not establish a universal bound for odd \(q\). For \(R\), three isotropic columns contain at most six selected points anyway.

**5. Independent computations**

**COMPUTED: characteristic-two construction.** I used polynomial-basis arithmetic with moduli
\[
X^3+X+1,\quad X^4+X+1,\quad X^5+X^2+1,\quad
X^6+X+1,\quad X^7+X+1.
\]
For each field, \(t=2\) denotes the polynomial-basis element \(X\), and the first valid \(\kappa\) was selected. Every unordered triple was checked at all three possible right-angle vertices.

| \(q\) | Selected points | Noncollinear right triangles | Collinear isotropic right triples | Right triangles with control \(\kappa=1\) |
|---:|---:|---:|---:|---:|
| 8 | 12 | 0 | 12 | 64 |
| 16 | 24 | 0 | 168 | 384 |
| 32 | 48 | 0 | 1,680 | 1,024 |
| 64 | 96 | 0 | 14,880 | 6,144 |
| 128 | 192 | 0 | 124,992 | 16,384 |

The isotropic-triple count is \(3\binom{q/2}{3}\). In particular, these are not \(R\)-admissible sets. Any \(R\)-admissible subset of this three-column construction has at most six points.

At \(q=8\), all 52 outside points were tested; each addition created at least 20 noncollinear right triangles. At \(q=16\), all 232 outside points were tested; each addition created at least 40.

**PROVED consequence:** At \(q=8\), a hypothetical 13-point set would violate A because
\[
g(13,3)=22,\qquad 8\cdot22=176>13\cdot12.
\]
Hence \(W(8)=12\). Similarly,
\[
g(26,6)=44,\qquad16\cdot44=704>26\cdot25,
\]
so \(24\le W(16)\le25\).

**COMPUTED: exhaustive small fields.** The table includes the empty set.

| Field and form | Subsets examined | \(R\)-admissible subsets | \(W\)-admissible subsets | \(R\) | \(W\) |
|---|---:|---:|---:|---:|---:|
| \(q=2\), standard | 16 | 11 | 11 | 2 | 2 |
| \(q=3\), standard elliptic | 512 | 58 | 58 | 3 | 3 |
| \(q=3\), split \(\operatorname{diag}(1,2)\) | 512 | 97 | 103 | 4 | 4 |
| \(q=4\), standard | 65,536 | 505 | 525 | 4 | 4 |

For every \(W\)-admissible subset in these enumerations, I verified A and identity (9). For every \(R\)-admissible subset, I also checked (12).

**COMPUTED: other checks.**

- The supplied elliptic \(q=9\) 11-point witness was verified in \(\mathbb F_3[X]/(X^2+1)\), using \(B=\operatorname{diag}(1,7)\) in base-three element encoding. All 495 vertex/unordered-endpoint-pair choices had nonzero dot product. This is the existing finite \(q+2\) example for the nonstandard form, not an infinite family.
- Exhaustive searches within three parallel isotropic columns, for every normalized column choice \(\{0,1,t\}\), gave maximum sizes \(4,5,9\) at \(p=3,5,7\), respectively.
- Formula (7) agreed with an independent dynamic-programming recurrence for all \(0\le n\le100\), \(1\le k\le50\): 5,050 comparisons.
- Identity (8) was checked for all applicable integer \(n\) with \(2\le q\le500\): 8,482 comparisons. The algebraic form of (13) was checked over the same \(q\)-range.

Reproducibility files are confined to the assigned working folder:

- `verify_char2.py` and `char2_results.jsonl`
- `verify_small.py` and `small_results.jsonl`
- `verify_odd.py` and `odd_results.jsonl`
- `verify_scalar.py` and `scalar_results.txt`

One computation ran at a time. Every successful run completed in under two seconds. The largest field multiplication table was \(128\times128\); no large-memory search was used. Peak RSS was not measured. Neither `nice`, `ps`, nor Lean was used.

**6. Prior work: what was actually readable**

Searches were conducted on **2026-12-26 JST**.

**Bennett.** I read Definition 2.1 and the planar spread argument in §6, especially Theorem 6.6. The paper assumes odd characteristic. Its \(2q-1\) all-spreads threshold implies the published planar benchmark \(R(q)\le2q-2\); the proof for spread one produces nonisotropic perpendicular legs, so also bounds \(W(q)\). [Bennett, arXiv:1511.08942v3](https://arxiv.org/pdf/1511.08942)

**Pham–Sang–Tardos.** I could read their result as quoted in Ge–Shangguan, including the \(O(q\log q)\) specialization to dimension two. I could not read their original manuscript: both cited EPFL URLs returned access errors through the web tool. I also checked Tardos’s publication list without locating it. Thus the manuscript remains an explicit bibliographic gap. [Ge–Shangguan, introduction and reference 15](https://arxiv.org/pdf/1612.08255), [Tardos’s publication list](https://www.renyi.hu/~tardos/publications.html)

**EPFL thesis 7787.** The complete 127-page PDF was accessible. It is Van Thang Pham’s *Erdos Distinct Distances Problem and Extensions over Finite Spaces* (2017). I inspected the contents, Chapter 6 on spreads, Chapter 10, the bibliography, and the publication list. Chapter 6, Theorem 6.1.1, repeats Bennett’s \(2q-1\) all-spreads threshold. Theorem 6.1.3 gives a positive proportion of spreads once \(|E|\ge(1+\varepsilon)q\) in dimension two; it does not force the particular spread one. The publication list records the Pham–Sang–Tardos work as submitted in 2017, but it is not a thesis chapter. [Repository record](https://infoscience.epfl.ch/entities/publication/5b1f7ff4-628e-4d67-a83c-820bc9d34ec1), [full thesis](https://infoscience.epfl.ch/server/api/core/bitstreams/fb52018c-b10d-411e-90ce-d47164c91a89/content)

The following genuine citing papers were readable:

| Source | Parts inspected and relevance |
|---|---|
| **Ge–Shangguan**, *Maximum subsets … containing no right angles* | Introduction, theorem, proof, and references. Their bound \(\binom{d+q}{q-1}+3\) concerns fixed \(q\), growing dimension; it gives no planar linear improvement. [Paper](https://arxiv.org/pdf/1612.08255) |
| **Naslund**, *The partition rank of a tensor and \(k\)-right corners* | Theorem 1 and its proof in §4. The original formula is \(\binom{d+q}{q-1}+2-\binom{d+q-2}{q-3}\), which becomes \(q^2+2\) at \(d=2\). [Paper](https://arxiv.org/pdf/1701.04475) |
| **Bursics–Matolcsi–Pach–Schrettner**, *Avoiding right angles and certain Hamming distances* | Introduction, Theorem 2, its proof, and references. The \(O_q(d^{q-2})\) improvement is again for fixed field size and growing dimension. [Paper](https://arxiv.org/pdf/2012.08232) |
| **Omar**, *Partition rank and partition lattices* | Introduction and geometric application statements. The applications address acute-angle conditions and right configurations; I found no planar linear coefficient improving the benchmark in the statements inspected. [Paper](https://arxiv.org/pdf/2208.06932) |

For Naslund’s result, the original source matters: some later summaries omit the \(-2\) in the upper entry of the second binomial coefficient.

I also inspected the current pinned-direction statements of Bright–Lund–Pham. Their stated large-set application requires \(|E|>30q\) in the plane and guarantees \(q/4\) pinned directions; it does not enter the \(q\)-to-\(2q\) range or exceed the half-direction obstruction needed here. [arXiv:2311.05127v2](https://arxiv.org/pdf/2311.05127)

Shparlinski’s acute-angle paper and Vinh’s fixed-spread-among-directions paper were readable as related background. The inspected versions predate Bennett and contain no Bennett reference; I did not treat them as genuine citing papers merely because they appeared in citation-related search results. [Shparlinski](https://arxiv.org/pdf/0903.2520), [Vinh](https://arxiv.org/pdf/0809.4214)

The search scope included exact-title and author searches, planar/right-angle-free queries, OEIS-indexed queries, and indexed GitHub searches for `the-omega-institute/trureturing` and Left to Solve pull requests. I also inspected relevant filenames in the local Left to Solve `upstream/main` snapshot
`382e5f7d5de983d98dfb7e2d3a0f6595284f2c6e`; the matching right-triangle proof concerned Euclidean Ramsey theory. No matching earlier coefficient was located in this scope. No MathOverflow access was used.

**Bibliographic limitation:** the inaccessible Pham–Sang–Tardos manuscript and incomplete citation-graph retrieval prevent an exhaustive prior-work conclusion. The defensible statement is that no earlier matching planar coefficient was found in the sources inspected. The universal improvement for \(R(q)\) and the requested infinite family remain unresolved.

---

*Editorial note (2026-12-26; added on publication, not part of the report).* The report is about two earlier notes (`NOTE.md` and `NOTE2.md`, not included), written before the text of [AMR-2026-095](../papers/right-angle-free-plane-sets/paper.md). Theorems A and B are Theorems 1 and 2 of the paper. Identity (9) is Proposition 4, (12) and (13) are Proposition 5, 4.4 is Proposition 6, and 4.5 is Proposition 8. The programs of the report are not included. Links to files on the reviewer's machine were replaced by the file names; nothing else was changed. SHA-256 of the original report: `914ece87df9b4308d5ff5f1c0cf20cb72e4dece8ba5efdf038491bbcd91e627a`.
