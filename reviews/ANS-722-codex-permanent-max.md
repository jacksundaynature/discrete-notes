# ANS-722: Review of the maximum permanent of circulants

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-085](../papers/max-permanent-circulants-three-ones/paper.md) with floating-point computations. The line numbers, `SHA256SUMS` and `check.py` refer to its folder, which is not included. After the review the computations were replaced by exact ones with new programs, the cutoffs were written as integers, the two printed checks became assertions, and the statements about the reviews and about the paper of Sburlati were changed. These changes were not reviewed. The programs and data of the reviewer are not included. In this copy the title is replaced, and the links to eight files in Section 10 are replaced by the file names. Nothing else was changed. SHA-256 of the original report: `50d397e76686eea590e355eac9b1d866137cfc2b5c6fea16b05cf3b458bbde2a`.

**Verdict: Theorem 1 and Corollary 2 are PROVED after replacing the uncertified numerical steps with the exact certificates described below. The frozen computational proof package NEEDS FIX before it is presented as rigorous. No mathematical counterexample was found.**

The sign claim in Lemma 6 is correct. The polynomial majorant is valid. Section 6 correctly handles shortest vectors that are non-primitive in \(\mathbb Z^2\). I independently verified all 8,609 remaining lattices using integer resultants, eliminating rounding error from that part of the proof.

The literature discussion is adequately qualified, but the full texts of Codenotti–Resta (2002) and Sburlati (2005) remain unreviewed. No novelty conclusion follows from this review.

## 1. Scope and verification record

All four entries in the supplied `SHA256SUMS` verified. A local execution of the supplied program reproduced `output/check.out` byte for byte.

The reviewer computations used Python 3.9.6, SymPy 1.14.0 and mpmath 1.3.0. Mathematical computations ran serially, without `nice` or Lean.

**Independence limitation.** I read the manuscript before deriving its proofs and before running the counterexample search. This did not satisfy the instruction to derive each lemma before reading its justification. The counterexample program was nevertheless written directly from the Cayley-matrix definition before opening the supplied program. The integer-resultant and rational-certificate programs were also independently written.

The final consistency check reported:

```text
PASS
HNF classifications compared:             74,276
Remaining lattices checked exactly:         8,609
Largest determinant-bound / p_n ratio:      14/15
Independent exact permanent computations:     296
Matchings checked for signs and homology:  55,416
Supplied output reproduced identically:      yes
```

Detailed peak-memory measurement was blocked: `/usr/bin/time -l` reported `sysctl kern.clockrate: Operation not permitted`. I did not bypass that restriction and do not claim a measured peak-RSS value. The largest permanent dynamic program contained 1,107,044 cached states.

## 2. Independent counterexample search

**NUMERICAL, exact integer arithmetic; range \(7\le n\le24\).**

I enumerated index-\(n\) lattices in Hermite normal form
\[
\Lambda=\langle(a,0),(b,d)\rangle,\qquad ad=n,\quad 0\le b<a,
\]
and constructed the quotient-group matrix directly. Its row indexed by \((x,y)\) has ones at the images of
\[
(x,y),\qquad(x+1,y),\qquad(x,y+1).
\]

Admissibility was tested by requiring six distinct, nonzero group differences. Permanents were counted by integer subset dynamic programming, without determinant formulas.

There were **296 admissible HNF cases**. Every permanent satisfied
\[
\operatorname{per}A\le p_n,
\]
and equality occurred exactly when the kernel contained a norm-7 vector. The maxima were:

| \(n\) | Maximum | \(n\) | Maximum | \(n\) | Maximum |
|---:|---:|---:|---:|---:|---:|
| 7 | 24 | 13 | 185 | 19 | 1637 |
| 8 | 33 | 14 | 264 | 20 | 2369 |
| 9 | 45 | 15 | 379 | 21 | 3432 |
| 10 | 65 | 16 | 545 | 22 | 4977 |
| 11 | 91 | 17 | 785 | 23 | 7225 |
| 12 | 129 | 18 | 1133 | 24 | 10497 |

These are connected cases: the support differences generate the quotient. The coset factorization in the manuscript handles disconnected cases.

Separately, I enumerated all **55,416 perfect matchings** in the 136 admissible HNF cases with \(7\le n\le18\). Within every class of \(\Lambda/2\Lambda\), all permutation signs agreed. The four signed expansions also agreed exactly, in absolute value, with independently computed integer resultants.

These finite searches support the statements; the proof for arbitrary order is assessed below.

## 3. Verdicts by lemma and step

Line references refer to the frozen `paper.md`.

| Location | Verdict | Assessment |
|---|---|---|
| Lines 13, 31–35: differences, coset reduction, \(m\ge7\) | **PROVED** | The six-difference criterion and factorization into identical coset blocks are correct. |
| Lines 37–39: Lemma 3 | **PROVED** | The eight-state transfer construction is correct for \(m\ge4\), including its closed-walk interpretation and trace recurrences. |
| Lines 43–47: root formula and \(p_m>\rho^m\) | **PROVED** | The characteristic polynomials and conjugate-root moduli are correct. |
| Lines 49–55: Lemma 4 | **PROVED** | The argument is correct; exact scalar bounds and integer comparisons supply the numerical details. |
| Lines 61–65: lattice criterion and symmetry | **PROVED** | Admissibility is equivalent to excluding norms \(1,3,4\). The listed short-norm orbits are correct. |
| Lines 67–69: Lemma 5 | **PROVED** | Norm 7 is exactly the stated three-term family, up to the allowed symmetries. |
| Lines 77–95: Lemma 6 | **PROVED** | The sign claim and Fourier inversion are valid. See Section 4 below. |
| Lines 99–109: majorant argument | **PROVED with exact replacement certificate** | The polynomial majorizes the logarithm, its mean is correct, and the \(n\ge39\) cutoff is valid. |
| Lines 113–121: shortest-vector reduction | **PROVED** | Primitivity in \(\Lambda\), rather than in \(\mathbb Z^2\), is the relevant property. The \(k\)-fold character decomposition is correct. |
| Lines 123–131: Mahler-measure table | **PROVED with exact replacement certificates** | Both signs and all seven integer cutoffs were certified. |
| Lines 133–135: finite computation | **GAP in the frozen certification; repaired here** | Added floating-point padding is not a proved error bound. All 8,609 cases pass exact integer recomputation. |
| Lines 17–23, 57: Theorem 1 and Corollary 2 | **PROVED with the replacements above** | The cases cover every admissible lattice, and the equality argument is complete. |
| Lines 139–146: testing description | **NEEDS FIX** | Two reported checks are printed rather than asserted. See Section 8. |

## 4. Lemma 6: the sign claim

**PROVED.**

The critical assertion at line 87 is:

> “\(\operatorname{sgn}(\pi)\) depends only on the class of \(\lambda(\pi)\) in \(\Lambda/2\Lambda\).”

The argument works. The following details make its topological content explicit.

### Contractible alternating cycles

A component of the symmetric difference of two perfect matchings is a simple alternating cycle. Suppose its length is \(2l\), and it bounds a disk containing \(f\) hexagonal faces and \(w\) interior vertices.

Every boundary vertex is already matched along the alternating cycle. Thus the interior vertices are matched among themselves, so \(w\) is even. Counting face-edge incidences gives \(E=3f+l\), and Euler’s formula gives
\[
(2l+w)-(3f+l)+f=1.
\]
Consequently,
\[
l=1+2f-w
\]
is odd. Its contribution to the relative permutation sign is therefore
\[
(-1)^{l-1}=1.
\]

### Noncontractible alternating cycles

Disjoint essential simple curves on a torus have parallel primitive homology classes. Thus all noncontractible components have classes \(\pm c\), for one primitive \(c\in\Lambda\).

Two neighboring such cycles bound an annulus. The corresponding Euler calculation gives
\[
l+l'=2f-w,
\]
where again \(w\) is even. Hence their sign contributions agree.

If the two matchings have equal classes modulo \(2\Lambda\), the number of noncontractible components is even: modulo \(2\Lambda\), their total homology is that number times \(c\), and a primitive vector is nonzero modulo \(2\Lambda\). Their combined sign contribution is therefore \(+1\).

This proves the claim.

### Fourier inversion

Writing
\[
D_\varepsilon=\sum_{c\in\Lambda/2\Lambda}s_c\varepsilon(c)P_c
\]
is then justified. Signs assigned to empty classes can be arbitrary, because their \(P_c\) vanish.

For four signs \(s_c\), their normalized Fourier transform has either one coefficient of absolute value \(1\), or four coefficients of absolute value \(1/2\). Therefore
\[
\operatorname{per}A
\le
\max\left\{
\max_\varepsilon|D_\varepsilon|,
\frac12\sum_\varepsilon|D_\varepsilon|
\right\}
\le2\max_\varepsilon|D_\varepsilon|.
\]

No missing quadratic-sign assumption is needed for this bound.

## 5. Section 5: rigorous majorant and large-minimum case

### Polynomial inequality

**PROVED by exact rational certification.**

Set
\[
h(t)=g(t)-\tfrac12\log(9t).
\]
Its stationary points are the positive roots of
\[
\begin{aligned}
P(t)&=5000\bigl(2tg'(t)-1\bigr)\\
&=936290t^5-2148472t^4+1782732t^3\\
&\qquad-649554t^2+100003t-5000.
\end{aligned}
\]

Exact real-root isolation places all five roots in these rational decimal intervals:

| Left endpoint | Right endpoint |
|---:|---:|
| 0.095068317552 | 0.095068317553 |
| 0.219249991346 | 0.219249991347 |
| 0.436932752840 | 0.436932752841 |
| 0.675975143720 | 0.675975143721 |
| 0.867438908982 | 0.867438908983 |

I bounded \(g\) on each interval using the exact Lipschitz bound
\[
L=\sum_{k=1}^{5}k|c_k|=\frac{5617051}{10000}.
\]

Logarithms were enclosed by rational arithmetic using
\[
\log q=2\sum_{j=0}^{r-1}\frac{z^{2j+1}}{2j+1}+R_r,
\qquad z=\frac{q-1}{q+1},
\]
with
\[
|R_r|\le
\frac{2|z|^{2r+1}}{(2r+1)(1-z^2)}.
\]

At every stationary interval and at \(t=1\), the resulting rational lower bound exceeds \(19/10000\). Since \(h(t)\to+\infty\) as \(t\downarrow0\), this proves the stronger statement
\[
\boxed{g(t)-\tfrac12\log(9t)>\frac{19}{10000}\quad(0<t\le1).}
\]

The manuscript’s reported minimum of approximately \(0.00196\) is consistent with this certificate.

### Character moments

**PROVED.**

A monomial occurring in \(f^k\) has exponent equal to the difference of two points in the \(k\)-fold support triangle. Its norm is at most \(k^2\). Thus minimum lattice norm at least 27 excludes every nonconstant exponent occurring for \(k\le5\).

The constant terms are exactly
\[
1,\ 3,\ 15,\ 93,\ 639,\ 4653.
\]
Substitution gives
\[
\frac{1}{|X_\varepsilon|}
\sum_{\chi\in X_\varepsilon}g(f(\chi)/9)
=\frac{11951459}{32805000}<0.36432.
\]

Every character involved has unit modulus: some positive multiple of each argument lies in \(\Lambda\), where the character has value \(\pm1\). Hence \(0\le f\le9\), as required.

### Cutoff

**PROVED.**

Exact rational brackets establish
\[
1.465571231876768<\rho<1.465571231876769,
\qquad \log\rho>0.38224.
\]
The rational logarithm bounds also establish
\[
\log2<39(0.38224-0.36432).
\]
Therefore, for \(n\ge39\),
\[
\operatorname{per}A
\le2e^{0.36432n}<\rho^n<p_n.
\]

The finite computation covers the remaining orders in this case.

## 6. Section 6: non-primitive vectors and Mahler measures

### Basis and character decomposition

**PROVED.**

Line 113 states:

> “Since \(v\) is primitive in \(\Lambda\), there is a basis \(v,bv_0+qw_0\) of \(\Lambda\) with \(n=kq\).”

This is correct. A shortest nonzero lattice vector is primitive **in \(\Lambda\)**: otherwise dividing it by an integer greater than one would give a shorter nonzero lattice vector.

Although \(v=kv_0\) may be non-primitive in \(\mathbb Z^2\), its primitivity in \(\Lambda\) allows it to extend to a lattice basis. Expressing the second basis vector in the unimodular ambient basis \((v_0,w_0)\) gives the claimed form and index \(n=kq\).

For every one of the \(k\) solutions of
\[
a^k=\varepsilon(v),
\]
there are exactly \(q\) solutions of
\[
y^q=\varepsilon(bv_0+qw_0)a^{-b}.
\]
Thus all \(kq=n\) characters are included. No factor of \(k\) is missing.

The resultant estimate
\[
\prod_{y^q=\eta}|Q_a(y)|
=\prod_i|\alpha_i^q-\eta|
\le2^\delta M(Q_a)^q
\]
is also valid, including when a constant coefficient vanishes.

### Exact non-primitive formulas

**PROVED.**

Let
\[
\phi=\frac{1+\sqrt5}{2},\qquad
R=\sqrt{\frac{1+\sqrt{17}+2\sqrt{(\sqrt{17}+1)/2}}4}.
\]
The non-primitive rows admit these explicit formulas:

| \(v\) | \(M\), sign \(+1\) | \(M\), sign \(-1\) |
|---|---:|---:|
| \((3,0)\) | \(2^{1/3}\) | \(3^{1/3}\) |
| \((2,2)\) | \(\sqrt\phi\) | \(R\) |
| \((4,0)\) | \(\sqrt2\) | \((2+\sqrt2)^{1/4}\) |
| \((5,0)\) | \((2\phi^2)^{1/5}\) | \(5^{1/5}\) |

These give the manuscript’s displayed values.

### Primitive rows

**PROVED by rational root-disk certificates.**

Convenient choices of the ambient basis reduce the remaining cases, up to unit factors, to:

| \(v\) | Sign \(+1\) | Sign \(-1\) |
|---|---|---|
| \((3,1)\) | \(y^4+y+1\) | \(y^4-y-1\) |
| \((3,2)\) | \(y^5+y^2+1\) | \(y^5-y^2+1\) |
| \((4,1)\) | \(y^5+y+1\) | \(y^5-y-1\) |

Numerical roots were used only to propose rational disk centers. For every disk of radius \(10^{-10}\), exact rational arithmetic verified the Rouché inequality
\[
|c_1|r>|c_0|+\sum_{j\ge2}|c_j|r^j,
\qquad
Q(z+w)=\sum_jc_jw^j.
\]
The disks are pairwise disjoint and their number equals the polynomial degree. They therefore contain every root, with multiplicity. Rational upper bounds for the root moduli then certify the Mahler measures.

All fourteen sign/vector cases satisfy
\[
M<\frac{1443}{1000}<\rho.
\]
Since \(k\delta\le5\), the single exact rational inequality
\[
2^6(1443/1000)^{301}
<
(1.465571231876768)^{301}
\]
proves every short-vector case for \(n\ge301\).

I also certified the sharper **integer** cutoffs represented by the manuscript’s rounded threshold column:

| Minimum norm | Sufficient orders |
|---:|---:|
| 9 | \(n\ge173\) |
| 12 | \(n\ge220\) |
| 13 | \(n\ge78\) |
| 16 | \(n\ge98\) |
| 19 | \(n\ge107\) |
| 21 | \(n\ge108\) |
| 25 | \(n\ge82\) |

Thus the table does not leave an uncovered integer order.

## 7. Exact verification of all 8,609 lattices

**PROVED by finite integer computation.**

For
\[
\Lambda=\langle(a,0),(b,d)\rangle,\qquad
\varepsilon(a,0)=e_1,\quad
\varepsilon(b,d)=e_2,
\]
write \(z=\chi(e_1^{\mathrm{ambient}})\) and \(y=\chi(e_2^{\mathrm{ambient}})\). Then
\[
z^a=e_1,\qquad y^d=e_2z^{-b}.
\]
Eliminating \(y\) gives
\[
\prod_{y^d=e_2z^{-b}}(1+z+y)
=(1+z)^d-(-1)^de_2z^{-b}.
\]
Consequently,
\[
\boxed{
|D_\varepsilon|
=
\left|
\operatorname{Res}_z
\left(z^a-e_1,\ z^b(1+z)^d-(-1)^de_2\right)
\right|.
}
\]
The omitted monomial factor has absolute value one. Both resultant polynomials have integer coefficients, so this computes every absolute determinant exactly.

For classification, I directly tested every ambient vector of norm at most 25. The box \([-6,6]^2\) contains all such vectors because \(N(x,y)\ge3x^2/4\), and similarly for \(y\). This avoids relying on the supplied shortest-vector routine.

The selected lattice counts were:

| Minimum norm | Number |
|---:|---:|
| 9 | 874 |
| 12 | 865 |
| 13 | 1715 |
| 16 | 853 |
| 19 | 1679 |
| 21 | 1661 |
| 25 | 826 |
| At least 27 | 136 |
| **Total** | **8609** |

The first seven categories use \(7\le n\le300\); the last uses \(7\le n\le40\).

I checked all 8,609 cases individually, without symmetry reduction. In every case,
\[
\max\left\{\max_\varepsilon|D_\varepsilon|,
\tfrac12\sum_\varepsilon|D_\varepsilon|\right\}<p_n.
\]

The exact largest ratio is
\[
\frac{14}{15}=\frac{42}{45}.
\]
It occurs at \(\Lambda=\langle(3,0),(0,3)\rangle\), where
\[
(|D_\varepsilon|)_\varepsilon=(0,28,28,28),\qquad p_9=45.
\]
The smallest additive gap over the entire checked set is exactly \(3\).

Finally, I compared the supplied minimum-norm routine with the independent classification on **all 74,276 HNF lattices of orders 7 through 300**. Their classifications agreed everywhere.

### Assessment of the floating-point margins

The frozen statement at line 135,

> “we added \(10^{-11}\), which is much more than the rounding error of a factor,”

does not provide a certified error bound. Nor does the root-residual test in `check.py` prove that the root list is complete and accurately localized.

**NUMERICAL assessment:** the reported margins provide strong practical evidence of stability.

**Rigorous assessment:** the padding argument alone is insufficient. The integer resultants, rational majorant certificate and rational root disks above remove the need to rely on it.

## 8. Remaining corrections to the frozen package

1. **Replace the numerical-certification paragraph at lines 133–135.** Cite exact integer resultants for the finite cases and rational certificates for the analytic inequalities.

2. **Make the integer cutoffs explicit.** The decimal threshold column is correct for integer orders, but the integer version in Section 6 above is clearer.

3. **Assert the reported monotonicity check.** `check.py:172` currently prints the result of `all(...)`. It can print `False` and still reach `ALL CHECKS PASSED`. Store the Boolean and assert it.

4. **Assert the lowered-majorant control.** `check.py:127` likewise prints its Boolean result without asserting it.

5. **Update review-status statements.** The manuscript’s line 5 and the README describe this proof as unreviewed. Any update should distinguish this mathematical review and exact recomputation from formal verification or human peer review.

6. **Retain the distinction between groups.** Corollary 2 is a uniform upper bound for abelian groups of order \(n\), and an attained maximum for circulants. It need not be attained in every abelian group of that order. The current wording respects this distinction.

## 9. Prior work

The literature checks below were completed by **2026-12-26 09:51:22 JST**.

### Araujo–Balogh–Wang

**ADEQUATE.**

I checked the original arXiv paper. Theorem 6(a) gives
\[
\operatorname{per}A\le2^{(e-n)/3}
\]
for a \(C_4\)-free balanced bipartite graph with \(e\) edges. For \(e\le3n\), this yields the manuscript’s \(2^{2n/3}\) bound. Conjecture 2, on page 20, is exactly the claimed \(24^{n/7}\) bound under the same sparsity condition. The attribution is correct. [Original paper](https://arxiv.org/pdf/2011.01892)

### Iyer repository

**ADEQUATE as an explicitly qualified report of an announced proof.**

I read the repository README at commit `339f9eeff2d9c8860a51b0699fbeb9ae006ec325`. It announces the stronger edge-sensitive permanent bound and its Lean formalization. I also read the verification README, but did not compile or audit that formalization. The manuscript’s qualification that only its description was read should remain. [Pinned README](https://github.com/srijitiyer/sparse-01-permanent-determinant/blob/339f9eeff2d9c8860a51b0699fbeb9ae006ec325/README.md)

### Codenotti–Resta, 2002

**ADEQUATE attribution; full-text comparison unresolved.**

The publisher abstract explicitly attributes the four-determinant representation for circulants with three nonzero entries per row to this paper. The complete reference is *Linear Algebra and its Applications* **355** (2002), 15–34, DOI `10.1016/S0024-3795(02)00330-0`. [Publisher record and abstract](https://www.sciencedirect.com/science/article/pii/S0024379502003300)

Full-text retrieval failed. I therefore cannot determine whether the paper contains an extremal statement overlapping Theorem 1 or Corollary 2.

### Sburlati, 2005

**ADEQUATE bibliographic entry; full-text comparison unresolved.**

The author, title, volume and pages are correct. The abstract describes congruences for permanent values and Fibonacci-related identities; it does not establish absence of an extremal result elsewhere in the paper. Full-text retrieval failed. [Publisher record and abstract](https://www.sciencedirect.com/science/article/pii/S0024379505003009)

### Search scope and novelty

I searched the exact paper titles; OEIS-indexed occurrences of the initial values \(24,33,45,65,91\); arXiv-indexed combinations of “circulant”, “permanent” and “C4-free”; and GitHub issue/PR searches for “circulant permanent” in `the-omega-institute/trureturing` and Left to Solve.

Those searches did not establish an earlier occurrence of the exact theorem. They also do not establish novelty, particularly while the two older full texts remain unread. Keeping **“Novelty is not claimed”** is appropriate.

## 10. Reviewer artifacts

The following files are in the assigned working folder:

| Artifact | Purpose |
|---|---|
| `independent_scan.py` | Definition-based exact permanent search through order 24 |
| `sign_check.py` | Matching signs, homology classes and signed determinant expansions |
| `rigorous_analytic.py` | Rational majorant, scalar bounds and monotonicity checks |
| `mahler_certificates.py` | Rational Rouché disks and certified short-vector cutoffs |
| `exact_finite.py` | Integer-resultant verification; use `--full` for all 8,609 cases |
| `exact_finite.json` | All four absolute determinants and comparison bounds for every finite case |
| `verify_artifacts.py` | Final consistency checks |
| `REVIEW_SHA256SUMS` | Hashes of the reviewer scripts and evidence files |

The supplied sources were left unchanged.