# Referee report on REQ-445

**Theorem E is CORRECT.** The second-order comparison, including the insertion-independent constant \(c'\), survives independent exact recomputation. **Corollary F is CORRECT under its stated dependencies.**

There is one **WRONG but unused identity** in `PERIOD7.md:21`; delete it as described below. No unresolved gap remains in the main argument.

All line references concern the frozen files. Algebraic identities and inequalities reported below were checked exactly. Decimals are **numerical displays**, not acceptance criteria.

| Location | Verdict | Finding |
|---|---|---|
| `PERIOD7.md:17–20` | **CORRECT** | Transfer convention, cubic root, and spectral data are consistent. |
| `PERIOD7.md:21` | **WRONG, unused** | \(S(v_0u)=S(u)\) is false. The identities actually used are correct. |
| `PERIOD7.md:25–32` | **CORRECT** | Both certificates, split edges, and endpoint maxima pass independent exact checks. |
| Lemmas 1–2, lines 36–40 | **CORRECT** | Positive mass on the persistent branch prevents an exceptional periodic orbit or an additional equality case. |
| Lemma 3, lines 42–45; `verify7.py:84–112` | **CORRECT** | All six field elements agree exactly with an independent derivative calculation. |
| Lemma 4(a), line 50 | **CORRECT** | Splitting into two nearly equal blocks leaves an exponentially small error. |
| Lemma 4(b), lines 51–55 | **CORRECT** | Square completion gives common \(c',c''\). |
| Lemma 4(c), lines 56–58 | **CORRECT** | The uniform saddle estimate localizes every maximizing exponent to bounded displacement. Details follow below. |
| Theorem E, lines 62–71 | **CORRECT** | The positive-density comparison excludes every fixed repeated-word template. |
| Corollary F, lines 75–77 | **CORRECT, conditional** | Follows from Theorem B and the specified certificate coverage. |

## Exact recomputation of `second()`

I wrote `check_independent.py`, which does not import the supplied verifier. It reconstructs the matrices over
\[
K=\mathbb Q[t]/(t^3+15t^2+21t-1).
\]

Unlike `second()`, it uses **differentiated eigenvector linear systems**, rather than truncated series and a polynomial formula for the projection. With \(s=\log(t/t_0)\), it solves
\[
Py=\lambda y,\qquad \ell P=\lambda\ell,\qquad \ell y=1,
\]
and their first two derivatives, fixing one coordinate of \(y\). It then differentiates
\[
g=\ell\widetilde A_{01}y.
\]

The resulting exact values, with \(t=t_0\), are
\[
\begin{aligned}
\nu&=\frac{49+106t+7t^2}{44},\\
\sigma^2&=\frac{10691-179462t-15111t^2}{10648},\\
\gamma_1&=\frac{4+1726t+142t^2}{121},\\
\gamma_2&=\frac{78186-1586876t-90040t^2}{14641},\\
\kappa'&=\frac{-17672+446200t+43468t^2}{14641},\\
\nu\gamma_1-\gamma_1^2-\kappa'
&=\frac{-135913+2992574t+176321t^2}{14641}.
\end{aligned}
\]

A subsequent comparison with the supplied `second()` found **exact agreement of all six coefficient triples**.

Rational root isolation to width \(2^{-300}\) proves
\[
\sigma^2>0,\qquad \kappa'>0,\qquad
\frac{1645}{10000}
<\nu\gamma_1-\gamma_1^2-\kappa'
<\frac{1646}{10000}.
\]
The last quantity is numerically \(0.164548236743613\).

The cubic has no rational root: its only possible rational roots are \(1,-1\), and neither works. Hence it is irreducible. If \(\nu\) were rational, its displayed formula would give a nonzero quadratic polynomial over \(\mathbb Q\) vanishing at \(t_0\), a contradiction. Thus **\(\nu\) is irrational**.

## Certificates and split-mass arguments

Independent reconstruction verified:

| Side | Vertices | Exact edges | Contracting edges | Largest contracting coefficient sum |
|---|---:|---:|---:|---|
| Left | 8 | 9 | 7 | \(4386659949637/4398046511104<1\) |
| Right | 13 | 10 | 16 | \(17583394364799/17592186044416<1\) |

Both split identities hold exactly, with
\[
0<\lambda_2=\frac{12t_0^2}{(1-t_0)^3}<1.
\]

For Lemma 1, the persistent left branch through \(d_5,d_6,d_7\) forces the letters \(100\) repeatedly. At each split, its continuing mass is multiplied by \(\lambda_2>0\); it never disappears after finitely many steps. Therefore any incompatible letter causes a strictly positive loss. An infinite loss-free reading must eventually be \(100\)-periodic. A periodic input with such a tail belongs to that same cyclic class.

For every other primitive \(q\), each starting state consequently loses positive mass after finitely many copies of \(q\). Taking the maximum of those finitely many times yields a common strict contraction. The positive functional \(d_0\) then gives \(\rho(\widetilde A_q)<1\).

For Lemma 2, entering the persistent branch likewise prevents all mass from returning to the unique maximizing endpoint. A contracting transition also makes equality impossible. Thus the stated equality languages are exactly
\[
u=(001)^k,\qquad u=(001)^k01,
\]
respectively. The right split has the same persistent-branch obstruction.

The independently verified unique endpoint indices for rotations \(k=0,\ldots,6\) are
\[
(0,3),(0,1),(2,4),(3,2),(2,0),(1,1),(1,0).
\]
Their equality languages follow from the same graph argument and the finite paths to these vertices. None involves an extra rational vertex.

## Lemma 4: common constants and maximization

For the original orientation, put
\[
a_0(t)=\frac{\mathbf1^{\mathsf T}\widetilde A_{01}(t)\Pi(t)e_7}{1-t}.
\]
The identity
\[
\Pi\widetilde A_{01}\Pi=g\Pi
\]
gives the common principal term
\[
F_{j,r}(t)=a_0(t)g(t)^j\lambda(t)^r+\text{exponentially small error}.
\]

For \(W_1\), a precise relative error bound is
\[
O\!\left(\rho^{\lfloor r/2\rfloor}\right),\qquad 0<\rho<1,
\]
uniformly on a sufficiently small complex neighborhood. Thus the floor/ceiling split contributes no \(1/m\) term.

Write \(v=\sigma^2\), \(a=a_0g^j\), and
\[
\alpha_i=(\log a)^{(i)}(0),\qquad
\delta=m-\nu r,\qquad z=\delta-\alpha_1.
\]
Independent Fourier expansion gives the coefficient in line 52:
\[
-\frac{z^2+\alpha_2}{2v}
-\frac{z\kappa_3}{2v^2}+C,
\]
where
\[
C=\frac{\kappa_4}{8v^2}-\frac{5\kappa_3^2}{24v^3}
\]
depends only on \(\lambda\).

Set
\[
b=\frac{\kappa_3}{v}-\frac v\nu,\qquad
\alpha_i=\alpha_i^{(0)}+j\gamma_i.
\]
Including the expansion of \(r^{-1/2}\), square completion gives
\[
c'=\alpha_1^{(0)}-\frac b2
\]
and
\[
c''=\nu C+\frac{\nu b^2}{8v}
-\frac{\nu\alpha_2^{(0)}}{2v}
+\frac{\alpha_1^{(0)}}2.
\]
Both are independent of \(j\). The entire insertion-dependent correction is
\[
-\frac{\nu}{2vm}
\left[
(m-c'-j\gamma_1-\nu r)^2
+j\left(\gamma_2-\frac{\gamma_1v}{\nu}\right)
\right].
\]
This proves precisely the asserted \(Q_j\).

For completeness, the localization in part (c) can be made explicit. In the range \(|\delta|\le\varepsilon m\), choose the real saddle
\[
r(\log\lambda)'(s)=m.
\]
Uniform saddle expansion gives
\[
t_0^m\operatorname{occ}
=
\frac{a(t_0)}{\sqrt{2\pi vr}}
\exp\!\left[
-\frac{\delta^2}{2vr}
+O\!\left(\frac{|\delta|^3}{r^2}\right)
\right]
\left(1+O\!\left(\frac{|\delta|+1}{r}\right)\right).
\]
For sufficiently small fixed \(\varepsilon\), this implies
\[
\log\frac{\sqrt m\,t_0^m\operatorname{occ}}{\kappa_0}
\le
\frac{-c\delta^2+C_1|\delta|+C_2}{m}
\]
with \(c>0\), uniformly for both families. Choosing \(K_0\) large makes every \(|\delta|\ge K_0\) inferior to a bounded-displacement candidate. The range \(|\delta|\ge\varepsilon m\) is exponentially negligible by fixed-radius coefficient bounds. Hence maximization over all \(r\) is justified.

## Positive density, symmetries, and Corollary F

The final comparison is correct. An explicit exact witness is available:
\[
Q_0(x)-Q_1(x)>\frac9{100}
\qquad
\left(\frac{14}{25}<x<\frac{33}{50}\right).
\]
The checker verifies the endpoint inequalities and the relevant nearest-lattice-point choices. Between those endpoints the difference is affine on either side of \(\nu/2\), with its maximum at that junction.

Thus one may take
\[
\mathcal M=
\left\{m\ge1:
(m-c')\bmod\nu\in
\left(\frac{14}{25},\frac{33}{50}\right)
\right\}.
\]
Irrational rotation gives this set the positive density
\[
\frac{1}{10\nu}.
\]
The uniform expansion then makes \(W_1\) strictly better than every \(W_0\) for all sufficiently large \(m\in\mathcal M\).

For each fixed \(v,B\), the alternatives in lines 65–68 exhaust its templates: noncritical primitive roots lose exponentially; critical roots with suboptimal endpoints lose in the leading constant; equality endpoints reduce to \(W_0\). This proves the required quantifiers.

Rotations change \(a_0,c',c''\), while preserving \(\lambda,g,\nu,\sigma^2,\gamma_i\). The same proof therefore supplies a positive-density set for each rotation. Reversal and complementation preserve occurrence counts.

Corollary F follows conditionally as stated. ANS-438 records repaired exact verification of the required certificate coverage; that larger certificate collection was not rerun in this review.

## Required correction and verification record

Delete the unused assertion
\[
S(v_0u)=S(u)
\]
from `PERIOD7.md:21`. For \(u=0\), using the verifier’s normalization \(\sum_i\ell_i=1\), exact computation gives
\[
S(0010)-S(0)
=\frac{-254+5599t_0+418t_0^2}{1404}>0.
\]
Retain the correct identities
\[
S(uv_0)=S(u),\qquad E(v_0u)=E(u).
\]

The working folder contains:

- `check_independent.py`: exact derivative, certificate, endpoint, density-witness, and broken-control checks.
- `check_agreement.py`: exact comparison of all six independently computed field elements with `second()`.
- `check_small.py`: **2,205 exact comparisons** between direct subsequence DP and the rotated transfer formula, covering all seven rotations, \(m=0,\ldots,4\), and all binary patterns of lengths \(0,\ldots,5\).

All passed. The independent broken control—replacing the first left contracting combination by zero—was rejected. The supplied `verify7.py --controls` also completed successfully and rejected all six supplied mutations. No heuristic assertion is needed for Theorem E.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a working note (`PERIOD7.md`, not included) from which Section 6 of [AMR-2026-026](../papers/most-frequent-subsequences-short-periods/paper.md) was made. Lemmas 1, 2 and 4 of the note are Lemmas 5, 6 and 7 of the paper, and the constants ν and κ′ of Lemma 3 are in (3). Corollary F, on the words of length at most 7, is contained in Corollary H of the paper. The identity that the report calls wrong is not in the paper. The program `check_independent.py` is included in [`period7/codex`](../papers/most-frequent-subsequences-short-periods/period7/codex/check_independent.py); only the path of the input files was changed. The other two programs written for the review are not included. The report above is unchanged. SHA-256 of the original report: `8c0d1d143b2565f3f4eade3a9155ea35aeb7cbb2b9bf7c9a54cb065f4863b97e`.
