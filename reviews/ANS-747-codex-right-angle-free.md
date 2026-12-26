# REQ-747: Referee report on right-angle-free sets over finite fields

**Theorem 1 and Lemma 2 are PROVED. All exact values in Table 1 were independently reproduced, including both forms at \(q=23\). The conjecture that maximum sets are lines for every \(q\ge13\) is FALSE. Literature novelty remains provisional: the strongest published uniform planar bound I could verify is Bennett’s \(2q-2\), but the Pham–Sang–Tardos manuscript was inaccessible.**

The same incidence counts also yield the stronger coefficient
\[
7-\sqrt{29}=1.6148351928\ldots<\varphi.
\]

All line references below refer to the frozen `NOTE.md`.

| Claim or step | Verdict | Finding |
|---|---|---|
| Theorem 1, lines 30–35 | **PROVED / CORRECT** | The stated inequality and elliptic bound hold. |
| Direction bound, lines 37–40 | **PROVED / CORRECT** | Fixed directions are counted correctly. |
| Tangent/rich-line identities, lines 42–46 | **PROVED / CORRECT** | No double-counting error. |
| Cauchy–Schwarz and substitution, lines 48–52 | **PROVED / CORRECT** | Both inequality directions are correct. |
| \(O(1)\) conclusion, line 55 | **GAP in exposition, repaired below** | Taking a limit alone gives \(o(q)\), rather than \(O(1)\). The exact quadratic proves the stronger statement. |
| Lemma 2, lines 73–80 | **PROVED / CORRECT** | The two fixed points in the hyperbolic case are correctly allowed. |
| Table 1, lines 88–104 | **ADEQUATE — NUMERICAL** | Every maximum was independently reproduced. |
| Maximum-set conjecture, line 130 | **FALSE / WRONG** | Counterexamples occur at \(q=16\), and in odd characteristic at \(q=27\). |
| Unqualified novelty, lines 133–140 | **NEEDS FIX** | No earlier matching bound was located, but inaccessible material prevents an unconditional novelty certification. |

The 16 entries in `SHA256SUMS` all matched. Independence disclosure: I read the frozen note, including its proofs, before reconstructing the arguments. I wrote the independent search before inspecting the supplied search implementations. Thus this is independently implemented computation, but not a blind proof review.

**1. Complete verification of Theorem 1**

Let \(E\) be right-angle-free, \(n=|E|\ge2\), and let
\[
s=\frac{q+1+f}{2}.
\]
Write \(a_L=|E\cap L|\), and define
\[
N_1=\#\{L:a_L=1\},\qquad
K=\#\{L:a_L\ge2\},\qquad
S=\sum_{a_L\ge2}a_L,\qquad
T=n(n-1).
\]

For a point \(P\in E\), let \(D_P\) be the directions from \(P\) to the other points of \(E\), and put \(\delta_P=|D_P|\).

*Directions — lines 39–40.* Nondegeneracy and symmetry make \(d\mapsto d^\perp\) an involution on the \(q+1\) directions. If two different, perpendicular directions are both visible from \(P\), their two witnessing points form a right angle at \(P\). Therefore at most one member of each two-element orbit is visible. Allowing all \(f\) fixed directions gives
\[
\delta_P\le\frac{q+1-f}{2}+f=s.
\]

A fixed direction is isotropic. It can be visible through one other point without violating the definition. Thus counting it once is correct.

*Tangents and rich lines — lines 42–44.* Exactly \(\delta_P\) of the \(q+1\) lines through \(P\) contain another point of \(E\). A tangent contains exactly one point of \(E\), so
\[
N_1=\sum_{P\in E}(q+1-\delta_P),
\qquad
S=\sum_{P\in E}\delta_P
  =n(q+1)-N_1
  \le sn.
\tag{1}
\]

*The total number of lines — line 46.* Since there are \(q(q+1)\) affine lines,
\[
N_1+K\le q(q+1).
\]
Substituting \(N_1=n(q+1)-S\) gives
\[
S-K\ge(n-q)(q+1).
\tag{2}
\]

*Pairs and Cauchy–Schwarz — lines 48–49.* Every ordered pair of distinct points determines exactly one line, including when that line is isotropic. Hence
\[
T=\sum_La_L(a_L-1),
\qquad
T+S=\sum_{a_L\ge2}a_L^2.
\]
Because \(n\ge2\), we have \(K\ge1\). Cauchy–Schwarz gives
\[
S^2\le K(T+S),
\qquad
K\ge\frac{S^2}{T+S}.
\tag{3}
\]

*Combining the inequalities — lines 51–52.* Equations (2) and (3) imply
\[
(n-q)(q+1)
\le S-K
\le S-\frac{S^2}{T+S}
=\frac{ST}{T+S}.
\]
Here \(T>0\), and the last expression increases with \(S\), its derivative being \(T^2/(T+S)^2\). Using (1),
\[
(n-q)(q+1)
\le\frac{snT}{T+sn}
=\frac{s\,n(n-1)}{n-1+s}.
\]
Multiplication by the positive denominator proves exactly
\[
\boxed{(n-q)(q+1)(n-1+s)\le s\,n(n-1).}
\]

No step divides by \(n-q\). Sets with \(n\le q\), and the boundary case \(n=2\), are therefore covered.

For \(f=0\), this becomes
\[
(n-q)(2n+q-1)\le n(n-1),
\]
equivalently
\[
n^2-qn-q^2+q\le0.
\]
Consequently
\[
\boxed{n\le\frac{q+\sqrt{5q^2-4q}}2<\varphi q.}
\]

To make the \(O(1)\) assertion explicit, expand the general inequality as
\[
G_f(n):=(q+1-f)n^2+
\bigl[f(q+2)-q(q+1)\bigr]n
-q(q+1)(q-1+f)\le0.
\tag{4}
\]
For \(0\le f\le2\), its leading coefficient is positive and its constant coefficient is negative, so it has exactly one positive root. At \(x=\varphi q+2\),
\[
G_f(x)\ge G_2(x)
=(4\varphi-5)q^2+5q+4>0.
\]
Thus
\[
\boxed{n<\varphi q+2\qquad(f=0,1,2).}
\]
This repairs the short limiting argument at line 55.

**2. Forms, characteristic two, and isotropic degeneracies**

The proof above uses no division by \(2\). It works for every nondegenerate symmetric bilinear form.

In odd characteristic, the two similarity classes have \(f=0\) and \(f=2\). For the standard form in characteristic two,
\[
B(v,v)=(v_1+v_2)^2,
\]
so there is exactly one isotropic direction and \(f=1\).

If an isotropic affine line contained three distinct points \(P,Q,R\), then
\[
B(Q-P,R-P)=0.
\]
Thus such lines contain at most two points of a right-angle-free set. The main proof does not require this additional restriction; omitting it only weakens the bound.

The scope should nevertheless be clarified at line 7. In characteristic two there is also a nondegenerate **alternating** symmetric form. Every direction is then fixed, so \(f=q+1\). Theorem 1 still holds, but simplifies merely to \(n\le q^2\). The golden-ratio discussion and the nonisotropic-line construction concern nonalternating forms, as line 64 eventually states. Move that exclusion to the initial definition.

**3. Complete verification of Lemma 2**

Let \(L\) be nonisotropic and contain \(a\ge2\) points of \(E\). Since \(E\) is not collinear, choose \(Z\in E\setminus L\).

Choose an orthogonal basis \(v,w\) with \(L=\mathbb F_qv\), and write
\[
B(v,v)=c\ne0,\qquad B(w,w)=c'\ne0,\qquad
Z=xv+yw,\quad y\ne0.
\]
Write \(E\cap L=\{t_iv\}\).

First, \(x\ne t_i\) for every \(i\): otherwise \(Z-t_iv=yw\) is perpendicular to the direction from \(t_iv\) to any other point of \(E\cap L\), producing a right angle at \(t_iv\).

Therefore
\[
s_i=x-t_i
\]
are distinct nonzero field elements. A right angle at \(Z\), using \(t_iv,t_jv\), would mean
\[
c(x-t_i)(x-t_j)+c'y^2=0.
\]
Hence distinct selected \(s_i,s_j\) cannot satisfy
\[
s_is_j=\lambda,\qquad \lambda=-c'y^2/c.
\]

The map \(s\mapsto\lambda/s\) is an involution of \(\mathbb F_q^\times\).

- In the elliptic case, \(\lambda\) is nonsquare. There are no fixed points, giving \(a\le(q-1)/2\).
- In the hyperbolic case, \(\lambda\) is square. Its two fixed points may both be selected; the other \(q-3\) elements form pairs. Thus
  \[
  a\le\frac{q-3}{2}+2=\frac{q+1}{2}.
  \]

The fixed points do not themselves create a forbidden triple: that would require selecting the same point twice. Lemma 2 is correct under its stated odd-characteristic hypothesis.

**4. A false conjecture: maximum sets need not be lines**

Line 130 asserts, without restricting \(q\) to primes, that maximum sets are lines for \(q\ge13\). This is false.

Consider the standard dot product over \(\mathbb F_{27}\), and set
\[
E=\{(t,t^3):t\in\mathbb F_{27}\}.
\]
For three distinct parameters \(a,b,c\), put \(u=b-a\), \(v=c-a\). Frobenius is additive, so the dot product at the point indexed by \(a\) is
\[
uv+u^3v^3=w+w^3=w(1+w^2),\qquad w=uv\ne0.
\]
Since \(27\equiv3\pmod4\), \(-1\) is nonsquare in \(\mathbb F_{27}\). This expression never vanishes. Thus \(E\) is right-angle-free and has 27 points.

It is noncollinear. For example, realize
\[
\mathbb F_{27}=\mathbb F_3[\alpha]/(\alpha^3-\alpha+1).
\]
The points \((0,0),(1,1)\) lie on \(y=x\), whereas
\[
(\alpha,\alpha^3)=(\alpha,\alpha-1)
\]
does not.

This disproves the maximum-set assertion regardless of the unknown value of \(R(2,27)\): if \(R(2,27)=27\), this graph is a noncollinear maximum set; if \(R(2,27)>27\), every maximum set exceeds the size of a line.

More generally, for every nonprime odd prime power \(q=p^m\), the elliptic form
\[
B((x,y),(x',y'))=xx'+dyy'
\]
admits the noncollinear right-angle-free \(q\)-point graph
\[
\{(t,t^p):t\in\mathbb F_q\}.
\]
Indeed, a putative zero dot product would give
\[
w^{p-1}=-1/d,
\]
whose left side is square and whose right side is nonsquare.

There is also a counterexample inside the computed range. In
\[
\mathbb F_{16}=\mathbb F_2[\alpha]/(\alpha^4+\alpha+1),
\]
take
\[
E_{16}=\{(t,\alpha t^4):t\in\mathbb F_{16}\}.
\]
Here \(\alpha\) is primitive, and
\[
B((u,\alpha u^4),(v,\alpha v^4))
=uv\bigl(1+\alpha^2(uv)^3\bigr)\ne0
\]
for nonzero \(u,v\), because \(\alpha^{-2}\) is not a cube. Frobenius additivity makes this a right-angle-free graph. It is noncollinear and, since the independently computed maximum is 16, is a maximum set.

Both graphs were also checked directly by `independent_counterexample.py`. Restricting line 130 merely to odd characteristic does **not** repair it. Restricting it to primes would produce a different, still unproved conjecture.

**5. Independent exact computations**

I wrote `independent_search.cpp` using
\[
B_d((x,y),(x',y'))=xx'+dyy'.
\]
The program marks a triple forbidden precisely when one of its three vertex dot products is zero. It does not use the direction-count inequality as its acceptance criterion.

For odd \(q\), \(d=1\) represents the standard form, and a second \(d\) was selected with the opposite square status of \(-d\). The extension fields used were
\[
\begin{aligned}
\mathbb F_4&=\mathbb F_2[X]/(X^2+X+1),\\
\mathbb F_8&=\mathbb F_2[X]/(X^3+X+1),\\
\mathbb F_9&=\mathbb F_3[X]/(X^2+1),\\
\mathbb F_{16}&=\mathbb F_2[X]/(X^4+X+1).
\end{aligned}
\]

The independently reproduced values are:

| \(q\) | Standard form | Other odd-characteristic class |
|---:|---:|---:|
| 2 | 2 | — |
| 3 | 3 | 4 |
| 4 | 4 | — |
| 5 | 5 | 5 |
| 7 | 7 | 8 |
| 8 | 8 | — |
| 9 | 9 | 11 |
| 11 | 11 | 11 |
| 13 | 13 | 13 |
| 16 | 16 | — |
| 17 | 17 | 17 |
| 19 | 19 | 19 |
| 23 | 23 | 23 |

These are **NUMERICAL results from exhaustive search**. The general \(q\)-point lower bound follows from a nonisotropic line. The exceptional larger witnesses were found and checked, followed by exhaustive exclusion of the next size.

For \(q=23\), the completed exclusions of size 24 used:

| Form | \(d\) | Search nodes | Result |
|---|---:|---:|---|
| Elliptic, standard | 1 | 3,688,210,628 | NONE |
| Hyperbolic | 5 | 7,283,033,926 | NONE |

Initial capped runs timed out and are recorded as `TIMEOUT`; these were not used as upper-bound evidence. The completed runs are in `independent_q23_complete.log`.

The search normalization is valid. For a nonisotropic vector \((a,b)\), the matrix
\[
M=\begin{pmatrix}a&-db\\ b&a\end{pmatrix}
\]
satisfies
\[
M^{\mathsf T}\operatorname{diag}(1,d)M
=(a^2+db^2)\operatorname{diag}(1,d)
\]
and is invertible. Thus translation and a similitude normalize a nonisotropic pair to \((0,0),(1,0)\).

Every right-angle-free set with at least three points contains such a pair. Otherwise, in odd characteristic its differences must all lie on one isotropic line; in the characteristic-two nonalternating case there is only one isotropic direction. Three points on that line are forbidden.

Additional checks were performed with a separately written Python implementation:

- **Without any symmetry normalization**, all subsets were enumerated for \(q=2,3,4\). The numbers of right-angle-free subsets, including the empty set, were respectively 11, 58 for the standard \(q=3\) form, 97 for the other \(q=3\) form, and 505 for \(q=4\). Their maxima agree with the table.
- Every counting step of Theorem 1 was checked on those subsets.
- All theorem-bound entries in Table 1, and the larger examples at lines 68–69, were recomputed with integer arithmetic.
- The supplied \(q=9\) elliptic 11-point witness was verified directly. Its statistics are
  \[
  S=55,\quad K=20,\quad N_1=55,\quad N_0=15.
  \]
  All 11 points see five directions; rich-line multiplicities are five 4-secants, five 3-secants, and ten 2-secants.
- Its stabilizer among affine \(\mathbb F_9\)-linear similitudes has order 10.
- The claims about the existence or nonexistence of noncollinear \(q\)-point sets were independently reproduced through \(q=19\). The separate noncollinearity classification at \(q=23\) was not rerun; its supplied algorithm was inspected.

The inspected `ex3.cpp`, `ex2.cpp`, and field construction contain no identified correctness defect affecting the reported table.

**6. A stronger consequence of the same incidence counts**

For every integer \(a\ge2\),
\[
(a-4)(a-5)\ge0,
\]
so
\[
a(a-1)\ge8a-20.
\]
Summing over rich lines gives
\[
T\ge8S-20K.
\]
Combining this with \(K\le S-(n-q)(q+1)\) and \(S\le sn\),
\[
T\ge20(n-q)(q+1)-12sn.
\]
Equivalently,
\[
\boxed{
n^2-\bigl[14(q+1)-6f+1\bigr]n+20q(q+1)\ge0.
}
\tag{5}
\]

Set \(A=14(q+1)-6f+1\). For the nonalternating forms under discussion, the elementary row/column argument gives \(n\le2q\). Since \(A/2>2q\), equation (5) forces the lower-root bound
\[
\boxed{
n\le
\frac{A-\sqrt{A^2-80q(q+1)}}2
=(7-\sqrt{29})q+O(1).
}
\]

This is a complete proof, rather than a numerical suggestion. It also explains why the nonintegral rich-line size \(4.236\ldots\) discussed at lines 57–59 cannot asymptotically saturate the Cauchy–Schwarz relaxation. No separate novelty claim is made here for this refinement.

**7. Literature findings and limits**

The search was conducted on **2026-12-26 JST**, with final local verification at **10:38 JST**.

The strongest published uniform planar upper bound I could verify is
\[
\boxed{R(2,q)\le2q-2}
\]
for the standard dot product over odd finite fields. Bennett’s Theorem 6.6 states:

> “If \(A\subset\mathbb F_q^2\) and \(|A|\ge2q-1\) then \(A\) generates all spreads.”

Taking spread 1 gives the required right angle with nonisotropic legs. The reference is Michael Bennett, *Occurrence of Right Angles in Vector Spaces Over Finite Fields*, **European Journal of Combinatorics 70 (2018), 155–163**. [Theorem 6.6, arXiv version](https://arxiv.org/pdf/1511.08942)

The main related bounds inspected were:

| Source | Relevant result | Consequence for this review |
|---|---|---|
| Ge–Shangguan | \(R(d,q)\le\binom{d+q}{q-1}+3\) | Does not improve the planar linear coefficient. |
| Pham–Sang–Tardos | Ge–Shangguan report \(O(q\log q)\) in dimension two | Weaker than \(2q-2\) asymptotically; original manuscript inaccessible. |
| Naslund | \(R(d,q)\le\binom{d+q}{q-1}+2-\binom{d+q-2}{q-3}\) | At \(d=2\), this gives \(q^2+2\), not a planar linear improvement. |
| Bursics–Matolcsi–Pach–Schrettner | \(R(d,q)=O_q(d^{q-2})\) | Addresses fixed \(q\), growing dimension; no matching planar coefficient found. |

The Ge–Shangguan paper explicitly records the Pham–Sang–Tardos estimate and its manuscript link. [Ge–Shangguan, introduction and reference 15](https://arxiv.org/pdf/1612.08255) The Naslund formula above is taken from his original Theorem 1. [Naslund](https://arxiv.org/pdf/1701.04475) The Bursics–Matolcsi–Pach–Schrettner work was published in **Linear Algebra and its Applications 677 (2023), 71–87**. [Preprint](https://arxiv.org/abs/2012.08232)

I also checked the right-angle section of Pach’s 2025 dissertation and the geometric applications in Omar’s *Partition Rank and Partition Lattices*. These concern dimension-dependent bounds or configurations with all angles right; neither supplied the claimed planar coefficient. [Pach, §7.2](https://real-d.mtak.hu/1768/7/pachpp_312_25_doktori_mu.pdf), [Omar](https://arxiv.org/pdf/2208.06932)

Broader searches included random-pattern thresholds, dense finite-field rectangle results, and the older Euclidean right-angle-free literature. Those settings do not establish this planar extremal bound. [Chen–Greenhill](https://web.maths.unsw.edu.au/~csg/papers/ChenGreenhill-patterns.pdf), [Koh–Lee–Pham–Shen](https://arxiv.org/abs/2103.11419), [Gamble–Pulleyblank–Reed–Shepherd](https://ir.cwi.nl/pub/1426/1426D.pdf)

Representative queries included:

- `"right angles" "finite fields" plane bound Bennett`
- `"right-angle-free" "finite"` and `"right angle free sets" finite plane`
- `"R(2,q)" "angles"`
- `"right angles" "finite fields" "golden ratio"`
- `"right angles" "finite fields" "2q"`
- `"Right angles in vector spaces" Pham Sang Tardos`
- Bennett’s thesis title, citation searches, and successor-paper searches
- Elliptic, hyperbolic, tangent, and local-direction variants

I also searched OEIS-indexed pages, relevant GitHub issue/PR searches in `the-omega-institute/trureturing` and `lefttosolve2/open-math-agents`, and the local `upstream/main` snapshot at commit `382e5f7d5de983d98dfb7e2d3a0f6595284f2c6e`. No relevant earlier matching bound was located in that scope.

**Remaining bibliographic gap:** both cited EPFL manuscript URLs for Pham–Sang–Tardos, and an attempted archived copy, were inaccessible through the web tool. Bennett’s thesis metadata and indexed chapter excerpts were available, but its complete PDF was not retrieved. Full citation-graph API retrieval also failed. Therefore the defensible wording is:

> No earlier matching planar bound was located in the sources and searches inspected.

An unconditional statement that the bound is new is not yet supported.

**8. Required corrections and reproducibility**

Before publication:

1. Replace the false maximum-set conjecture at line 130; excluding only even characteristic is insufficient.
2. State the characteristic-two nonalternating restriction at the beginning.
3. Add the finite-\(q\) argument establishing the \(O(1)\) term.
4. Keep novelty explicitly provisional pending the missing manuscript check.
5. Consider including the proved \(7-\sqrt{29}\) refinement.

The independent programs and logs remain in the assigned working folder:

- `independent_search.cpp`
- `independent_verify.py`
- `independent_counterexample.py`
- `independent_results.log`
- `independent_large.log`
- `independent_q23_complete.log`
- `independent_noncollinear.log`
- `verification.log`
- `counterexample_results.log`

One search process ran at a time; neither `nice` nor Lean was used. The largest pair-mask allocation was **20,148,552 bytes**, with small additional search storage. The attempted `/usr/bin/time -l` resource measurement failed with `sysctl kern.clockrate: Operation not permitted` after both searches completed. Peak RSS was therefore not measured, and that blocked measurement was not worked around.

---

*Editorial note (2026-12-26; added on publication, not part of the report).* The report is about an earlier note (`NOTE.md`, not included), written before the text of [AMR-2026-095](../papers/right-angle-free-plane-sets/paper.md). Theorem 1 of the note is now only a remark after Theorem 3 of the paper. Lemma 2 is Lemma 7. The conjecture that the report refutes was withdrawn; its counterexamples are cases of Theorem 3. The programs of the report are not included. The report above is unchanged. SHA-256 of the original report: `72e48b635585ac33294f5638b058ffc5126fa0e6eb3db4b3d09f796e676da9f5`.
