# ANS-727 — Full mathematical review

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-089](../papers/bethe-trees-algebraic-connectivity/paper.md). The line numbers and `SHA256SUMS` refer to its folder, which is not included. After the review the statements about the preprint of Z. He were rewritten from its registration at DataCite, and a few words on the tests were changed; these changes were not reviewed. The programs and data of the reviewer are not included. In this copy the request number in the title is replaced, and the name of an internal folder in Section 9 is left out. Nothing else was changed. SHA-256 of the original report: `b1d7f4df9ee4df6288494d1b8dfd5e06343f619e4217e25043b841292b9a919e`.

**Mathematical verdict: PROVED.** Theorem 1 is correct for every integer \(d\ge3\) and \(h\ge1\), including the claim for trees with **more** than \(|B_h|\) vertices and the uniqueness of equality. I found no mathematical gap in Sections 2–5.

**Editorial verdict: ADEQUATE for the proof; NEEDS FIX for the independently unverifiable details about the deleted Zenodo record.** Those bibliographic limitations do not affect the proof.

All line references below refer to the frozen `paper.md`, whose SHA-256 is

```text
b44e457e50338106e400e0f4e97d833f4bd4be3d66c744d97d9eae9b1eadf229
```

All four files listed in `SHA256SUMS` matched their recorded hashes.

| Item | Lines | Verdict |
|---|---:|---|
| Dirichlet ground state and identity (1) | 21–31 | **PROVED** |
| Lemma 2, including strictness | 33–39 | **PROVED** |
| \(\alpha(B_h)=\mu\) by interlacing | 41 | **PROVED** |
| Case 1, including its strict inequality | 45–47 | **PROVED** |
| Case 2 and inequalities (2)–(3) | 49–55 | **PROVED** |
| Lemma 3(a)–(c) | 61–71 | **PROVED** |
| Lemma 3(d), including \(b=2,3\) | 67–73 | **PROVED** |
| Optimization and equations (4)–(5) | 77–93 | **PROVED** |
| Equation (6) and its final verification | 93–101 | **PROVED** |
| Computational summary | 103–111 | **ADEQUATE**, with numerical qualifications below |
| Kolokolnikov attribution | 17, 115 | **ADEQUATE** |
| Specific Zenodo abstract/deletion assertions | 17, 116 | **NEEDS FIX: evidence not independently retrieved** |

**1. Lemma 2: the comparison by level counts is valid.**

Write
\[
a_j=(f_j-f_{j-1})^2+\mu(f_h^2-f_j^2).
\]
Every vertex on level \(j\ge2\) has exactly one edge to level \(j-1\). Edges below level \(h\) contribute zero energy because the function is constant there. Consequently,
\[
Q_R(f)=\sum_{j=1}^{h}n_j a_j-\mu r f_h^2.
\]
This is precisely the identity at line 37; it includes the mass of vertices below level \(h\).

Since \(f\) is nonnegative and increasing, \(a_j\ge0\). Since every vertex has at most \(b\) children, \(n_j\le b^{j-1}\). Hence
\[
\begin{aligned}
Q_R(f)
&\le \sum_{j=1}^{h}b^{j-1}a_j-\mu r f_h^2\\
&=Q_{C_h}(f)-\mu(r-m)f_h^2.
\end{aligned}
\]
No compatibility problem arises from replacing the level counts separately: the expression has nonnegative coefficients, so this replacement is a valid relaxation.

For \(f=\varphi\), identity (1) gives
\(\varphi_j-\varphi_{j-1}>0\), so every \(a_j>0\). More explicitly,
\[
Q_R(\varphi)
=
-\sum_{j=1}^{h}(b^{j-1}-n_j)a_j
-\mu(r-m)\Phi^2.
\]
Both terms are nonpositive. Equality requires \(r=m\) and
\(n_j=b^{j-1}\) for every \(j\le h\). These conditions force every available child position through level \(h\) to be occupied and leave no vertices below that level. Thus \(R=C_h\).

This proves the strict assertion at line 33, including the possibility \(r=m\) but \(R\ne C_h\).

The preliminary spectral facts also hold. The Dirichlet matrix is positive definite; its smallest eigenvalue is simple with a positive eigenvector, and symmetry makes that eigenvector constant on levels. Summing its equations over a terminal subtree gives (1). Deleting the centre of \(B_h\) leaves \(b+1\) Dirichlet blocks whose two smallest eigenvalues are both \(\mu\). Interlacing therefore gives \(\alpha(B_h)=\mu\).

**2. Lemma 3: the identity and all positivity assertions are correct.**

For part (a), put \(a=b+1-\mu\). The recurrence is
\[
b\varphi_{j+1}=a\varphi_j-\varphi_{j-1},
\qquad
\varphi_0=0,\quad \varphi_1=1,\quad
\varphi_{h+1}=\varphi_h.
\]
For
\[
I_j=b\varphi_{j+1}^2-a\varphi_{j+1}\varphi_j+\varphi_j^2,
\]
substitution of the recurrence gives
\[
I_j=\varphi_j^2-\varphi_{j+1}\varphi_{j-1},
\qquad
I_{j-1}=bI_j.
\]
The endpoints are
\[
I_0=b,\qquad I_h=\mu\Phi^2.
\]
There are exactly \(h\) factors of \(b\) between them, so
\[
\boxed{\mu\Phi^2=b^{1-h}=u}.
\]
There is no indexing error at line 69.

Next,
\[
(b-1)\Phi^2\theta=(b-1)\Phi^2-b+u.
\]
Using \(\Phi=1+\delta\), \(t=(b-1)\delta\), and
\(s\Phi^2=\delta^2\), direct expansion gives
\[
\begin{aligned}
(b-1)\Phi^2(\theta-bs)
&=(b-1)(1+\delta)^2-b+u-b(b-1)\delta^2\\
&=u-(1-t)^2,
\end{aligned}
\]
and
\[
\begin{aligned}
(b-1)\Phi^2(\theta-s)
&=(b-1)(1+\delta)^2-b+u-(b-1)\delta^2\\
&=2t-1+u.
\end{aligned}
\]

Part (d) is also complete:

- From (1), every terminal sum for \(j\ge2\) is strictly less than the terminal sum for \(j=1\), which equals \(1/\mu\). Thus
  \[
  0<\delta<
  \sum_{j=2}^{\infty}b^{1-j}
  =\frac1{b-1},
  \]
  proving \(0<t<1\).

- The \(j=2\) equation gives
  \[
  \delta\ge\frac{1-\mu}{b},
  \qquad
  2t\ge\frac{2(b-1)}b(1-\mu).
  \]

- For \(b=2\),
  \[
  2t\ge1-\mu>1-\mu\Phi^2=1-u,
  \]
  because \(\Phi>1\).

- For \(b\ge3\), it suffices to establish \(\mu\le1/4\), since then
  \[
  2t\ge\frac43(1-\mu)\ge1>1-u.
  \]
  When \(b\ge4\), part (a) gives \(\mu<u\le1/b\le1/4\).
  When \(b=3\), first \(\mu<1/3\), so
  \[
  \Phi\ge1+\frac{1-\mu}{3}>\frac{11}{9}.
  \]
  Therefore
  \[
  \mu=\frac{u}{\Phi^2}
  <\frac{1/3}{(11/9)^2}
  =\frac{27}{121}<\frac14.
  \]

Thus \(2t-1+u>0\), and part (c) gives
\[
\boxed{\theta>s>0}.
\]

**3. The strict inequality in Case 1 is justified.**

First, the selection of a non-\(C_h\) large branch is valid. If every branch of size at least \(m\) were \(C_h\), then every branch at \(c\) would have size at most \(m\). The total order would be at most
\(1+(b+1)m=n_h\); equality would require exactly \(b+1\) copies of \(C_h\). This contradicts \(T\ne B_h\) and \(|T|\ge n_h\).

The perturbation argument at line 47 can be made exact. Let
\[
M=L(T)-\mu I,\qquad
Q(f_1)=-a<0,\qquad Q(f_2)=-q,\quad q\ge0,
\]
and set \(D=\deg_T(c)-\mu\). Since both branch-root values are \(1\),
\[
f_1^{\mathsf T}Mf_2=0,\qquad
f_1^{\mathsf T}Me_c=f_2^{\mathsf T}Me_c=-1.
\]
The restriction to \(f_1\) and \(f_2+\eta e_c\) is
\[
\begin{pmatrix}
-a&-\eta\\
-\eta&-q-2\eta+D\eta^2
\end{pmatrix}.
\]
Its determinant is
\[
aq+2a\eta-(aD+1)\eta^2.
\]
It is positive for sufficiently small \(\eta>0\), even when \(q=0\). The first diagonal entry is negative, so the restriction is negative definite.

Thus \(L(T)\) has at least two eigenvalues strictly below \(\mu\), proving
\(\alpha(T)<\mu\). No orthogonality-to-constants condition is missing: the argument uses inertia/min–max on a two-dimensional negative subspace.

**4. Case 2 and the size estimates cover arbitrary \(|T|\ge n_h\).**

If a vertex had no branch of size at least \(m\), then
\[
|T|\le1+(b+1)(m-1)<n_h.
\]
Therefore the unique-large-branch orientation exists at every vertex. A finite directed functional graph has a directed cycle; because its underlying graph is a tree, that cycle must be a mutually directed edge \(uv\).

At either endpoint, the other at most \(b\) branches have size at most \(m-1\). Hence
\[
|A|,\ |A'|\le b(m-1)+1.
\]
Combining either upper bound with \(|A|+|A'|\ge n_h\) gives
\[
|A|,\ |A'|\ge m+b.
\]
Consequently,
\[
x,y\ge b,\qquad
x+y\ge(b-1)m+1=b^h,
\]
as asserted in (2). For \(h=1\), the upper bound would give
\(|A|=|A'|=1\), contradicting the required order. Thus the later restriction \(h\ge2\) is justified.

With root values \(1\), the cross-entry between the two component functions is exactly \(-1\). The conditions in (3) therefore imply a negative definite restriction.

**5. Equations (4)–(6) preserve every required sign and strict inequality.**

Because \(\varphi\) belongs to the kernel of the positive semidefinite Dirichlet form,
\[
Q_{C_h}\bigl((1-z)\mathbf1+z\varphi\bigr)
=(z-1)^2\theta.
\]
For \(z=1+\zeta\), the last-level value is \(\Phi+\zeta\delta\). Lemma 2 gives
\[
-Q_A(f)\ge
X(\Phi+\zeta\delta)^2-\theta\zeta^2=P_X(\zeta).
\]

The two parameters \(\zeta,\zeta'\) may be chosen independently, so the product of suprema in (4) is legitimate. If a supremum is infinite, a sufficiently large **finite** parameter suffices. The boundary case
\(X\delta^2=\theta\) is also unbounded because its linear coefficient
\(2X\Phi\delta\) is positive.

Otherwise,
\[
\max_{\zeta\ge0}P_X(\zeta)
=\frac{X\Phi^2\theta}{\theta-X\delta^2}>0.
\]
Writing \(A_0=XY\Phi^4\), the desired product inequality becomes
\[
A_0(\theta^2-s^2)>
\theta^2-\theta\delta^2(X+Y).
\]
Since \(\theta>0\) and \(X+Y\ge b/\Phi^2\), the right-hand side is at most
\(\theta(\theta-bs)\). This verifies the direction of the reduction to (5).

For the product estimate, the identity
\[
(x-b)(y-b)\ge0
\]
gives
\[
xy\ge b(x+y)-b^2\ge b(b^h-b).
\]
This remains valid when \(x+y>b^h\); the proof does not silently assume equal order. Therefore
\[
A_0=u^2xy\ge b^2(1-u)u=Ku.
\]

The strictness needed in (5) comes from
\[
\theta^2-s^2
=(\theta-s)(\theta+s)
>\theta(\theta-s)>0.
\]
If (6) holds, Lemma 3(b)–(c) imply
\[
Ku(\theta-s)\ge\theta-bs.
\]
Consequently,
\[
A_0(\theta^2-s^2)
>Ku\,\theta(\theta-s)
\ge\theta(\theta-bs).
\]
Thus the non-strict inequality (6) yields the **strict** inequality (5), including when its right-hand side is zero or negative.

Finally, put \(r=1-t\in(0,1)\). If \(r^2\ge u\), (6) follows immediately from its positive left-hand side and nonpositive right-hand side. Otherwise it is equivalent to
\[
F(r)=K(1+u-2r)-1+\frac{r^2}{u}\ge0.
\]
Here \(u\le1/b\le1/2\) and \(K\ge b(b-1)\ge2\).

If \(Ku\ge\sqrt u\), \(F\) decreases on \([0,\sqrt u]\), and
\[
F(r)\ge F(\sqrt u)=K(1-\sqrt u)^2>0.
\]
If \(Ku<\sqrt u\), its unrestricted minimum is at \(Ku\), and
\[
F(r)\ge K(1+u)-1-K^2u>K-2\ge0,
\]
using \(K^2u<1\).

This completes the general proof and the equality classification.

**6. Independent counterexample searches: NUMERICAL, with explicit ranges.**

I wrote the independent generator and Laplacian calculation before opening the frozen `programs/check.py`. The manuscript review itself was not blind.

The generator constructs canonical multisets of rooted branches at a centroid and removes duplication between the two possible centroids. Its unrestricted counts for orders \(1,\ldots,12\) were
\[
1,1,1,2,3,6,11,23,47,106,235,551,
\]
and direct canonical encodings found no duplicates in those checks.

The following searches exhaustively generated the indicated degree-bounded unlabelled trees. Eigenvalue comparisons used floating-point symmetric eigensolvers, so the conclusions in this table are **numerical**, rather than interval-certified comparisons for every tree.

| \(b\) | \(h\) | Orders searched | Number of tree instances |
|---:|---:|---|---:|
| 2 | 1 | \(4,\ldots,9\) | 43 |
| 3 | 1 | \(5,\ldots,9\) | 70 |
| 4 | 1 | \(6,\ldots,9\) | 79 |
| 2 | 2 | \(10,\ldots,16\) | 4,597 |
| 3 | 2 | \(17,18,19\) | 233,701 |
| 2 | 3 | \(22,23\) | 820,105 |
| **Total** | | | **1,058,595** |

“Tree instances” counts separate parameter cases; it does not assert global distinctness across different degree bounds.

No counterexample or non-Bethe equality was found. Some informative extrema were:

| \(b,h\) | Order | Trees | Largest \(\alpha(T)\) | \(\alpha(B_h)\) |
|---|---:|---:|---:|---:|
| \(2,2\) | 10 | 37 | 0.267949192431 | 0.267949192431 |
| \(2,2\) | 11 | 66 | 0.199445334869 | 0.267949192431 |
| \(3,2\) | 17 | 24,894 | 0.208712152522 | 0.208712152522 |
| \(3,2\) | 18 | 60,523 | 0.164104485494 | 0.208712152522 |
| \(3,2\) | 19 | 148,284 | 0.151362557293 | 0.208712152522 |
| \(2,3\) | 22 | 254,371 | 0.096788074088 | 0.096788074088 |
| \(2,3\) | 23 | 565,734 | 0.085224536824 | 0.096788074088 |

At order 22, the largest value among non-Bethe trees was approximately
\(0.0932856637721\).

A separate deterministic-seed annealing/greedy search used general edge cuts and reconnections, allowing whole subtrees to move. It evaluated **174,240 candidates**, including repeated visits:

| \(b,h\) | Orders searched |
|---|---|
| \(2,3\) | 22, 23, 24, 27 |
| \(2,4\) | 46, 47, 48, 51 |
| \(2,5\) | 94, 95, 96, 99 |
| \(3,2\) | 17, 18, 19, 22 |
| \(3,3\) | 53, 54, 55, 58 |
| \(4,2\) | 26, 27, 28, 31 |
| \(5,2\) | 37, 38, 39, 42 |

No violation was found. For example, the best non-Bethe values encountered at orders 46 and 94 were approximately
\(0.0400527657324\) and \(0.0181021539885\), below the respective Bethe values
\(0.0403114611891\) and \(0.0181257429399\).

Additional checks comprised:

- All **45,212 endpoint reconnections** after deleting one edge of \(B_h\), or of \(B_h\) with one pendant vertex added, for
  \((b,h)=(2,3),(2,4),(2,5),(3,3),(4,2),(5,2)\).
  These produced 595 distinct-shape instances across the 12 starting cases.
- **338 explicitly constructed Case 2 examples**, including orders larger than \(n_h\), with the case classification checked directly.
- **40 exact rational spectral brackets** for selected winning witnesses, using rational elimination of \(L-qI\). These certify those witnesses’ brackets, not every comparison in the exhaustive floating-point search.
- **400 exact-fraction checks** of Lemma 2’s level-count identity and comparison, with \(2\le b\le6\), \(1\le h\le4\), and \(m\le r\le m+15\).
- **610 high-precision parameter cases** for Lemma 3 and (6): all
  \(2\le b\le32,\ 2\le h\le20\), plus
  \(b\in\{2,3,4,8,16,32,64\}\), \(h\in\{30,50,100\}\).
  There were 19,193 evaluated finite products in (4), all greater than 1. The smallest sampled product was
  \[
  2.4880338717125848623516308943372482
  \]
  at \((b,h,x,y)=(2,2,2,2)\).

An initial large-height checker used insufficient precision for cancellation in \(\theta-X\delta^2\). After identifying that numerical issue, I increased both arithmetic precision and bisection accuracy with height and reran the full check. The final relative error in Lemma 3(a) was below \(1.2\times10^{-100}\); the error in part (b), divided by \(u\), was below \(1.3\times10^{-95}\).

**7. Frozen program and computational description: ADEQUATE.**

I ran the frozen `programs/check.py`; it completed with `ALL CHECKS PASSED` and reproduced the reported results.

Its tree generator explicitly promises each tree **at least once**, rather than exactly once. Its larger even-order counts therefore include duplicate centroid representations. For example, it reports 52 representations at \(b=2,n=10\), whereas the independent generator gives 37 unlabelled trees. This is consistent with the code’s stated contract and does not invalidate the exhaustive check.

The “2.49” at line 107 is the sampled value \(2.4880338717\ldots\), rounded to two decimal places. Writing “approximately 2.48803” would be clearer.

**8. Prior work: verified attribution and remaining evidence gap.**

The literature checks were performed on **2026-12-26 JST**.

**Kolokolnikov — ADEQUATE.** Section 4 of the original preprint contains Conjecture 4.2 about the fixed-order Bethe-tree extremal problem and explicitly reports verification for degree 3 at orders 10 and 22. The manuscript identifies the right conjecture and correctly gives a stronger order range. The journal bibliographic data also match. [Original preprint, Section 4](https://arxiv.org/pdf/1412.6147), [journal record](https://www.sciencedirect.com/science/article/pii/S0024379515000142).

**The 2026 graph-size papers — ADEQUATE.** The identified papers concern the bound for graphs with \(2n-4\) edges, rather than this bounded-degree tree problem. [arXiv:2608.09879](https://arxiv.org/abs/2608.09879), [arXiv:2608.09822](https://arxiv.org/abs/2608.09822).

**He/Zenodo — NEEDS FIX in evidentiary precision.** Line 17 asserts:

> “The record was deleted on 2026-12-18 (the reason given there is ‘spam’)”

It also attributes an exact theorem scope and a proof method to the abstract. I could not independently retrieve the cited [Zenodo record](https://zenodo.org/records/24670047), its DOI metadata, or its abstract.

A publicly accessible archive does list the title *Centroid profiles and optimal algebraic connectivity of bounded-degree trees*, dated 2026-11-30, as WRS-P000591. This corroborates the existence of an earlier listed item with that title; it does **not** verify its theorem, proof method, or the asserted Zenodo deletion details. The linked version page was also inaccessible in this review. [Archive listing](https://worldresearchstate.com/research/browse/2026-11/4/).

This finding is **not** a claim that the manuscript’s statements are false. The missing evidence is a retrievable abstract or saved abstract quotation, together with the deletion notice supporting the date and reason.

The repair is to attach those records or explicitly qualify those particulars as previously reported but not independently verified. Retain the current “novelty is not claimed” wording. Deletion by a repository supplies no mathematical verdict on the earlier proof.

Searches included the exact title, DOI, Kolokolnikov’s title and conjecture, relevant arXiv results, and targeted indexed searches of `the-omega-institute/trureturing` and `lefttosolve2/open-math-agents`. The latter supplied no additional usable evidence; they were not comprehensive repository or pull-request audits.

**9. Reproduction and execution limits.**

The independent programs and result files are in the designated working folder. Reproduction commands, run sequentially, are:

```sh
python3 independent_audit.py enumerate
python3 independent_audit.py random
python3 algebra_audit.py
python3 neighborhood_audit.py
```

The result files include `enumeration.json`, `random_search.json`,
`algebra_results.json`, `rational_certificates.json`,
`neighborhood_results.json`, and `case2_results.json`.

No `nice`, parallel computational workers, Lean processes, or outward writes were used. Measured peak resident memory for the independent runs was below 51 MB.

An additional attempt to impose an OS address-space limit was rejected with
`ValueError: current limit exceeds maximum limit`; that attempted capped run stopped before executing the frozen program. I did not bypass the rejected setting. The frozen program’s successful ordinary runs were not memory-profiled. Browser access was also unavailable, leaving the specific Zenodo details unverified.

**Final disposition: Theorem 1 and its strict equality classification are PROVED. No mathematical repair is needed. The requested bibliographic evidence remains the only unresolved item.**