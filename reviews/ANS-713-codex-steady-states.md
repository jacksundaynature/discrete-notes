# Review of a working note on steady states of one reversible reaction with power-law rates

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a working note (`NOTE.md`), from which Theorems 1–3 and Sections 1 to 5 and 7 of [AMR-2026-086](../papers/power-law-reversible-reaction-steady-states/paper.md) are made; the note is not published, and the line numbers refer to it, not to the paper. The recommendations in Section 8 of the report were followed; what was changed or added afterwards, and has not been reviewed, is listed in Section 9 of the paper (version 2). The supplementary fifth system is E5 in the paper. The eight checksums and the supplied programs mentioned in the report belong to the note; the programs published with the paper were rewritten later. The programs of the reviewer, named at the end of the report, are not included. In this copy the title line, which contained the internal number of the request and the words "Review of the frozen steady-state manuscript", is replaced by the title above. Nothing else was changed. SHA-256 of the original report: `70b17992850f4721beaaf9cef8fe7fd3c8ea52136b10ee115138bc17b6a87543`.

**Overall verdict: ADEQUATE. Theorems 1, 2, and 3 are PROVED.** I found no counterexample or substantive mathematical gap. In particular, the singleton-side argument in Theorem 1 and the level-selection argument in Theorem 2 are valid.

All line references below refer to the frozen `NOTE.md`.

| Item | Verdict |
|---|---|
| Flux reduction, lines 33–39 | **PROVED** |
| Theorem 1, case (i), lines 48–56 | **PROVED** |
| Theorem 1, case (ii), lines 58–63 | **PROVED** |
| All-zero-gap case, lines 65–66 | **PROVED** |
| Theorem 2, including the level near the minimum, lines 72–90 | **PROVED** |
| Theorem 3, lines 94–102 | **PROVED** |
| Necessary-and-sufficient statement, lines 15–18 | **ADEQUATE**, with the stated universal quantifiers |
| Supplied two-species examples | **NUMERICAL: independently verified**, including nondegeneracy |
| Mass-action attribution, lines 22–25 | **ADEQUATE**; version-specific references would improve reproducibility |

There is one discrepancy in the request: the frozen material contains **four explicit two-species witnesses, each having five steady states**, rather than five explicit witnesses. I verified all four and supplied a fifth, supplementary witness with a zero-gap companion species.

The full note was displayed during initial intake, so literal proof-unseen independence was not achieved. The counterexample-search and verification programs were independently written from the defining equations; they do not execute or adapt the supplied programs.

**1. Counterexample search and computational scope**

Before the detailed proof audit, I ran independent floating-point searches using the affine steady-state line and direct derivatives of the monomials.

| Search family | Systems | Largest detected number of crossings of \(h=1\) | Largest detected number of crossings of \(D=0\) on \(s>0\) |
|---|---:|---:|---:|
| Every nonzero gap has magnitude at least \(1\) | 12,000 | 3 | 1 |
| Exactly one positive-side species, with gap in \((0,1)\); arbitrary admissible negative-side gaps | 12,000 | 3 | 1 |
| All gaps zero | 1,000 | 3 | Not applicable |
| Control: at least two positive-side species, with gaps in \((0.01,0.99)\) | 12,000 | 3 | 3 |

Each system was sampled at 900 flux values. The search used one to six species, \(r_i,|\sigma_i|\in[10^{-5},10^5]\), and independently varied kinetic orders and rate scales. It included gaps close to \(0\) and \(1\), and gaps between \(1\) and \(2\).

These are **numerical searches over finite grids**, not root-count certificates. In the bad-side control family, seven systems exhibited more than one detected zero crossing of \(D\), confirming that the auxiliary assertion used for the upper bound genuinely fails outside its hypotheses.

**2. Flux reduction and Theorem 1**

The reduction in lines 33–39 is correct. Writing
\[
f(x)=k_1x^\alpha-k_2x^\beta,\qquad
r_i=\frac{\kappa_i}{c_i},\qquad
\sigma_i=\frac{\nu_i}{c_i},
\]
every steady state satisfies
\[
x_i=r_i+\sigma_i t,\qquad t=f(x).
\]
Conversely, every admissible solution of this scalar equation gives a positive steady state. The correspondence is injective because \(\sigma\ne0\).

Under (S),
\[
\frac{w'}w=\sum_i\frac{d_i\sigma_i}{x_i}\ge0,
\]
with strict inequality when some gap is nonzero. This proves the orientation reduction. Exchanging directions also exchanges \(k_1,k_2\); I recommend adding that explicitly to line 35.

For \(w(0)<1\), every steady-state flux is positive, and the equation becomes
\[
h(t)=u(t)+w(t)=1,\qquad u=\frac{t}{A}.
\]
Moreover,
\[
s=-\frac{tu'}u
 =\sum_i\frac{\alpha_i\sigma_i t}{x_i}-1,
\qquad
s''=-2\sum_i\frac{\alpha_i r_i\sigma_i^2}{x_i^3}\le0.
\]
Consequently, \(Z=\{s>0\}\) is an interval. Outside \(Z\), \(h'>0\) when some gap is nonzero.

On \(Z\),
\[
\phi=\log\frac{-u'}{w'},\qquad
D=t\phi'=\frac{ts'}s-s-1-G,\qquad
G=\frac{tw''}{w'}.
\]

The factorization in lines 48–52 is valid. After extracting
\(\prod_{i\in P'}x_i^{d_i-1}\), the remaining factor \(F\) has a convergent power series with nonnegative coefficients throughout the positive-flux admissible interval. Indeed, the increasing affine factors have nonnegative polynomial coefficients, and the reciprocal powers of decreasing positive affine factors have nonnegative Taylor coefficients.

Thus
\[
G=\sum_{i\in P'}(d_i-1)\frac{\sigma_i t}{x_i}+E,
\qquad E=\frac{tF'}F\ge0,
\]
and \(E\) is nondecreasing: \(tE'\) is the variance of the exponent under the normalized coefficient weights.

For case (i), \(G\ge0\) and \(G'\ge0\). At a zero of \(D\), put \(p=ts'/s\). Then
\[
p=1+s+G\ge1+s>0
\]
and
\[
tD'
=p-p^2+\frac{t^2s''}s-ps-tG'
\le p(1-p-s)
\le-2sp<0.
\]
Every zero of \(D\) is therefore a strict downward crossing. There can be at most one such zero.

For the requested case (ii), the estimate in lines 59–62 is also correct. After normalization, write
\[
\varepsilon=1-\delta,\qquad x=\frac{t}{1+t},\qquad
s=\alpha x-1-q,\qquad G=-\varepsilon x+E.
\]
Here \(q,q',q''\ge0\), \(E'\ge0\), and \(0<\delta<1\).

At a zero of \(D\),
\[
p=\frac{ts'}s=1+s-\varepsilon x+E>\delta+s>0.
\]
In particular, \(s'>0\). Since
\[
tx'=x(1-x),
\]
we have
\[
0<ts'\le\alpha x(1-x),\qquad
t^2s''\le-2\alpha x^2(1-x),\qquad
0<s<\alpha x.
\]
Using the zero relation for \(D\) gives
\[
\begin{aligned}
stD'
&=ts'(\varepsilon x-2s-E)+t^2s''
  +\varepsilon sx(1-x)-stE'\\
&\le\varepsilon x\,ts'+t^2s''
  +\varepsilon sx(1-x)\\
&\le-2\delta\alpha x^2(1-x)<0.
\end{aligned}
\]
There is no problematic reversal of an inequality here: the discarded terms are nonpositive, and the upper bound for \(ts'\) is applied only to the remaining positive coefficient \(\varepsilon x\).

Thus \(D\) again has at most one zero. Rolle’s theorem gives at most two zeros of \(\phi\), hence at most two zeros of \(h'\), hence at most three solutions of \(h=1\).

For all gaps zero, \(w\) is constant. After orientation, the equation is \(u=1-w>0\). The function \(s\) is analytic and concave, with \(s(0+)=-1\). Three distinct zeros of a concave function would force it to vanish on an interval; analyticity would then contradict \(s(0+)=-1\). Therefore \(u'\) has at most two zeros, giving the same upper bound.

This proves Theorem 1, including distinct degenerate steady states.

**3. Theorem 2 and the choice of level**

The limit construction in lines 73–77 is correct. To avoid confusion with the species inflows, denote its exponential parameter by \(a>0\):
\[
u=Ct(1+t)^{-1-\sigma}e^{-at},\qquad
w=K(1+t)^\delta,\qquad
\sigma=\frac{\varepsilon^2}{16},\quad
\varepsilon=1-\delta.
\]
Then
\[
s=\sigma-\frac{1+\sigma}{1+t}+at
\]
is strictly increasing from \(-1\) to infinity, so it has exactly one zero \(z\).

On \(Z=(z,\infty)\),
\[
G=-\varepsilon\frac{t}{1+t}.
\]
At \(T=a^{-1/2}\),
\[
D(T)\longrightarrow-\sigma-\delta<0.
\]
At \(\Theta=\theta/a\), where
\[
\theta=\frac{\varepsilon}{2}-\sigma>0,
\]
we obtain
\[
D(\Theta)\longrightarrow
\frac{\theta}{\varepsilon/2}-\frac{\varepsilon}{2}-\delta
=\frac{3\varepsilon}{8}>0.
\]
For sufficiently small \(a\), therefore,
\[
z<T<\Theta,\qquad \phi'(T)<0<\phi'(\Theta).
\]
A minimum \(\tau\) of \(\phi\) on \([T,\Theta]\) lies in its interior. Analyticity and nonconstancy make it an isolated strict local minimum.

The potentially delicate passage in lines 79–84 is valid. Here is an explicit justification of the uniform decrease used there.

Choose \(C=C_0\) so that \(\phi_0(\tau)=0\), keeping \(K\) fixed. Replace \(C_0\) by \(C_0e^{-\rho}\). Then
\[
\phi_\rho=\phi_0-\rho,\qquad h_\rho\longrightarrow h_0
\]
locally in \(C^1\). The component \((a_2,a_3)\) of \(\{\phi_\rho<0\}\) containing \(\tau\) shrinks to \(\tau\). Its neighboring positive components are \((a_1,a_2)\) and \((a_3,a_4)\).

Because \(\tau\) is an isolated analytic minimum, there are fixed closed intervals immediately to its left and right on which \(\phi_0\) is bounded below by a positive constant. For sufficiently small \(\rho\), these intervals lie inside the neighboring positive components. On both intervals, \(h_\rho'\) is uniformly bounded above by a negative constant. Hence, for some \(b>0\) independent of sufficiently small \(\rho\),
\[
h_\rho(a_1)-h_\rho(a_2)\ge b,\qquad
h_\rho(a_3)-h_\rho(a_4)\ge b.
\]
Meanwhile,
\[
0<h_\rho(a_3)-h_\rho(a_2)\longrightarrow0.
\]
It follows that
\[
h_\rho(a_4)<h_\rho(a_2)
 <\min\{h_\rho(a_1),h_\rho(a_3)\}.
\]
This is exactly the level separation needed in line 83.

Also,
\[
h_\rho(0+)=K<w(a_2)<h_\rho(a_2),\qquad
h_\rho(t)\longrightarrow\infty.
\]
A level between the middle minimum and the lower neighboring maximum therefore produces five alternating sign changes.

The regular-value step is justified. Since \(h_\rho\) is nonconstant and analytic, its critical points are isolated and countable. Its critical values cannot fill the nonempty interval of allowable levels. Choose a regular level there and rescale \(C,K\) as in line 85.

The finite-species realization in lines 86–88 works for **arbitrary prescribed admissible gaps on the remaining species**, including \(d_2=0\). On a compact set containing the five simple roots,
\[
(1+t/R)^{-aR}\longrightarrow e^{-at}
\]
in \(C^1\), while the fixed-gap factors for species \(2,\ldots,n\) tend to \(1\). Negative-side affine concentrations remain positive on that compact set for sufficiently large \(R\). The five simple roots consequently persist.

Finally, the nondegeneracy calculation is correct. If \(g=\nabla f\), then
\[
J=-\operatorname{diag}(c_i)+\nu g^{T},
\]
so
\[
\det J=(-1)^n\Bigl(\prod_i c_i\Bigr)
       \left(1-\sum_i\sigma_i g_i\right).
\]
For the scalar residual
\[
Q(t)=t-f(x(t))=A(t)(h(t)-1),
\]
a root satisfies
\[
Q'(t)=1-\sum_i\sigma_i g_i=A(t)h'(t).
\]
A simple scalar root therefore gives a nonsingular steady-state Jacobian.

Theorem 2 is proved.

**4. Theorem 3**

The interpolation argument in lines 94–96 is correct. A nonzero linear combination of
\[
\frac1{t+r_1},\ldots,\frac1{t+r_m}
\]
has at most \(m-1\) zeros: multiplication by \(\prod_i(t+r_i)\) gives a polynomial of degree at most \(m-1\), and distinct poles ensure linear independence. Rolle’s theorem then proves the required Chebyshev property of
\[
1,\log(1+t/r_1),\ldots,\log(1+t/r_m).
\]
Thus the interpolation matrix at \(m+1\) distinct nodes is nonsingular. Scaling the interpolant makes \(|\gamma_i|<1\) while preserving a positive alternating amplitude.

The asymptotic expansion is also correct. On the fixed compact interpolation interval, write
\[
\Lambda=\sum_{i=0}^m\log(1+t/r_i),\qquad
\widetilde\Lambda
=\Lambda-\sum_{i=1}^m\gamma_i\log(1+t/r_i).
\]
Both are \(O(\log(1/\eta))\). With \(\lambda=\sqrt\eta\),
\[
\begin{aligned}
w&=K\left[1+\eta\Lambda+
 O(\eta^2\log^2(1/\eta))\right],\\
u&=K\left[\frac{\eta}{\lambda}-\eta\widetilde\Lambda
 +O(\eta\lambda\log^2(1/\eta))
 +O(\eta^2/\lambda)\right].
\end{aligned}
\]
Every displayed error is \(o(\eta)\). Consequently,
\[
h=K\left[1+\frac{\eta}{\lambda}
       +\eta(g-\gamma_0)+o(\eta)\right].
\]
For
\[
K=\left(1+\frac{\eta}{\lambda}-\eta\gamma_0\right)^{-1},
\]
we have \(0<K<1\) for sufficiently small \(\eta\), and
\[
h(t_j)-1=K\eta g(t_j)+o(\eta).
\]
The prescribed alternating signs follow.

For completeness, the realization can be made explicit:
\[
c_i=r_i,\qquad \kappa_i=c_i,\qquad \nu_i=1,\qquad
k_1=\lambda/K,\qquad k_2=\lambda,
\]
with the kinetic orders in line 97. These constants give exactly the stated \(u,w\).

There are \(m\) crossings between interpolation nodes, one before the first node because \(h(0+)=K<1\), and one after the last node when \(m\) is odd because \(w(t)\to\infty\). The resulting counts are
\[
n\quad(n\text{ odd}),\qquad n+1\quad(n\text{ even}).
\]
Theorem 3 is proved.

Its quantifiers matter: \(\eta\) may depend on \(n\). It does **not** resolve the fixed-\(\eta\) question in line 126.

**5. Necessary and sufficient: precise scope and boundaries**

Lines 15–18 state the equivalence correctly. An explicit formulation is:

Fix \(\nu\in(\mathbb R\setminus\{0\})^n\) and gaps \(d\) satisfying (S). Then
\[
\begin{gathered}
\text{for every }\alpha\ge0\text{ with }\alpha+d\ge0,\text{ and every}\\
k_1,k_2,\kappa_i,c_i>0,\text{ there are at most three positive steady states}
\end{gathered}
\]
holds **if and only if** both sign sides are good.

The proof of Theorem 2 actually accommodates fixed magnitudes of \(\nu_i\), since the required affine slopes are obtained by choosing \(c_i\).

The boundary cases are covered correctly:

| Boundary | Conclusion |
|---|---|
| \(d_i=0\) | Allowed in a good side; all-zero gaps have a separate proof |
| \(|d_i|=1\) | Included in case (i); the corresponding coefficient \(d_i-1\) vanishes harmlessly |
| \(0<|d_i|<1\), sole species on its side | Covered by case (ii), after orientation if necessary |
| Empty side | Good; if the positive side is empty, \(s\le-1\) |
| One species in total | Always at most three |
| Two species with opposite signs of \(\nu\) | Both sides are singleton sides, so always at most three |
| A fractional-gap species plus a zero-gap species on the same side | A bad side; Theorem 2 applies |

Zero-gap species must therefore remain included when counting the species on a side.

The equivalence is not a statement about fixed kinetic orders. For example,
\[
\nu=(1,1),\quad \alpha=(0,0),\quad
\beta=(1/2,1/2),\quad
k_1=k_2=\kappa_1=\kappa_2=c_1=c_2=1
\]
has a bad side, but its steady-state equations force \(x_1=x_2=x\) and then \(2-2x=0\). It has exactly one positive steady state. This does not contradict the universally quantified statement.

Likewise, “at most three” does not assert that every good fixed gap vector attains three.

**6. Independent verification of the concrete witnesses**

I evaluated
\[
F(t)=k_1\prod_i(1+t/c_i)^{\alpha_i}
     -k_2\prod_i(1+t/c_i)^{\alpha_i+d_i}-t
\]
directly, using exact rational input parameters, 110-digit arithmetic for bisection, and 100-digit interval arithmetic for endpoint and derivative checks.

The four supplied parameter sets are:

| Example | Gaps | \(\alpha\) | \(c\) | \(k_1\) | \(k_2\) |
|---|---|---|---|---|---|
| E1 | \((1/4,1/4)\) | \((649/640,1)\) | \((1,10^{10})\) | 0.8991312849276 | 0.001356395350749 |
| E2 | \((1/2,1/2)\) | \((803/800,1)\) | \((1,10^{10})\) | 0.9659575375057 | 0.000003997396933613 |
| E3 | \((3/4,3/4)\) | \((3203/3200,1)\) | \((1,10^9)\) | 0.9906813395056 | 0.00000008947459372499 |
| E4 | \((9/10,9/10)\) | \((4001/4000,3)\) | \((1,10^{10})\) | 0.9971435697211 | 0.000000001962791644768 |

Every decimal in this table is interpreted exactly.

At the following exact decimal flux values, interval evaluation gives the sign sequence \(+,-,+,-,+,-\):

| Example | Six evaluation points |
|---|---|
| E1 | \(0.115146,\ 247.315,\ 652379,\ 575109000,\ 7998340000,\ 1348960000000\) |
| E2 | \(0.22182,\ 747.309,\ 1185090,\ 482225000,\ 3347730000,\ 772236000000\) |
| E3 | \(0.483059,\ 2398.83,\ 409261,\ 22490500,\ 120226000,\ 44055500000\) |
| E4 | \(0.916748,\ 9332.54,\ 1372460,\ 54922500,\ 268071000,\ 210136000000\) |

The five isolated roots are approximately:

| Example | Root 1 | Root 2 | Root 3 | Root 4 | Root 5 |
|---|---:|---:|---:|---:|---:|
| E1 | 13.45003730 | 4603.060096 | 93948051.93 | 3529297513 | 18042144194 |
| E2 | 49.63306452 | 11261.91236 | 125396670.9 | 1871875052 | 5988079843 |
| E3 | 235.0767046 | 24472.34379 | 6809981.687 | 75011195.75 | 194207625.7 |
| E4 | 851.1642678 | 102142.6228 | 18520242.65 | 164805632.8 | 439733366.9 |

Each root was enclosed between exact decimal endpoints with relative interval width below \(10^{-43}\). On every enclosure, interval evaluation excludes zero from \(F'\). The derivative signs are
\[
-,+,-,+,-,
\]
and all twenty enclosures satisfy \(|F'|>2\times10^{-4}\). Thus these computations establish five distinct simple roots in each supplied example, and the determinant identity above establishes nondegeneracy.

These are lower-bound certificates; I do not claim that the systems have exactly five roots globally.

As a supplementary fifth witness, take **E2 unchanged except for gaps**
\[
(d_1,d_2)=(1/2,0).
\]
At E2’s six evaluation points, the same alternating signs hold. Its five isolated roots are approximately
\[
49.63306453,\quad
11261.91155,\quad
130146633.9,\quad
1092294336,\quad
37453487926.
\]
The interval derivative checks again prove simplicity. This directly confirms the zero-gap-companion boundary discussed above.

For the four supplied examples, independent 5,000-point logarithmic scans over \(10^{-3}\le t\le10^{16}\) detected one sign change after replacing both gaps by \(1\), and three after doubling \(k_2\). These control counts are finite-grid observations.

For Theorem 3, I independently solved the interpolation problems at high precision, converted the resulting coefficients to exact rationals, and interval-checked the resulting systems:

| \(n\) | Common gap \(\eta\) | Verified sign changes |
|---:|---:|---:|
| 2 | \(10^{-6}\) | 3 |
| 3 | \(10^{-8}\) | 3 |
| 4 | \(10^{-10}\) | 5 |
| 5 | \(10^{-12}\) | 5 |
| 6 | \(10^{-14}\) | 7 |
| 7 | \(10^{-16}\) | 7 |
| 8 | \(10^{-18}\) | 9 |

These use independently computed interpolation coefficients, rather than reproducing the supplied floating-point coefficients byte for byte. For \(n=8\), an additional sufficiently distant evaluation point confirms the ninth crossing. Large fluxes were evaluated in logarithmic coordinates.

**7. Prior work and attribution**

Search date: **26 December 2026, JST**.

Feliu and Helmer’s Conjecture 4.1 is indeed the proposed maximum of three positive steady states for the fully open, one-reversible-reaction mass-action family. Their paper already gives the scalar reduction and proves the ordered-sign case in Proposition 4.4; the general mixed-sign case is the conjectural part. Their equations (38)–(39) are directly relevant here. [Feliu–Helmer, arXiv v2](https://arxiv.org/pdf/1807.02991v2)

The attribution to Correia is supported. Although the specified Zenodo record did not load through the web tool, the public repository README links DOI **10.5281/zenodo.24996497**. I read its written proof, which establishes the mass-action bound by flux reduction, nonnegative derivatives \(w',w'',w'''\), strict concavity of a scaled logarithmic derivative, and Rolle’s theorem. The accessible Zenodo edition **2.1**, dated 9 December 2026, states the bound including degenerate steady states and advertises a Lean verification. [Repository proof](https://github.com/Toolbloxindex/solved-problems/blob/main/research/feliu-helmer-fewnomial-crnt-three/PROOF.md), [Zenodo edition 2.1](https://zenodo.org/records/25021451)

I did **not** rebuild the Lean development. Its verification report reports success, while the repository README retains older “pending” wording. The note should cite a specific version when discussing formal verification. [Verification report](https://github.com/Toolbloxindex/solved-problems/blob/main/research/feliu-helmer-fewnomial-crnt-three/VERIFICATION.md)

The distinction in lines 24–25 is mathematically correct. For \(w=(1+t)^d\), the third derivative is negative when \(1<d<2\), and the second derivative is negative when \(0<d<1\). Consequently, the cited integer-power derivative argument does not directly establish the real-order extension proved here.

Relevant generalized-kinetics literature includes:

- Müller and Regensburger, *Generalized Mass-Action Systems and Positive Solutions of Polynomial Equations with Real and Symbolic Exponents*. This develops real kinetic orders, complex-balanced equilibria, and sign-vector conditions. [Paper](https://arxiv.org/pdf/1406.6587)
- Hernandez, Mendoza, and de los Reyes, *A Computational Approach to Multistationarity of Power-Law Kinetic Systems*. This concerns determining capacity for multistationarity through an extension of deficiency algorithms. [Paper](https://arxiv.org/pdf/1902.02306)
- Magpantay et al., *A Computational Approach to Multistationarity in Poly-PL Kinetic Systems*. This extends the computational approach to sums of power-law rates. [Paper](https://arxiv.org/pdf/2007.05947)

I inspected their abstracts and introductory scope and searched their extracted texts for “fully open”; that phrase was absent. This does not prove that the present results are absent from all related literature.

Additional searches covered the conjecture and DOI, one reversible reaction with real kinetic orders, fully open power-law systems with five steady states, and the proposed gap condition. GitHub searches for “feliu helmer” returned no matching pull requests in `lefttosolve2/open-math-agents` and no matching issues in `the-omega-institute/trureturing`. I also read the problem statement from local `upstream/main`. A targeted OEIS web query returned no relevant result. These were bounded searches, not exhaustive repository or priority audits.

Accordingly, the note’s explicit **“No novelty is claimed”** is appropriate. The mass-action conjecture should be described as already proved in the cited preprint, and the present note reviewed as a real-order extension.

**8. Presentation changes and reproducibility**

No mathematical repair is required. I recommend:

1. Explicitly include \(k_1\leftrightarrow k_2\) in the orientation exchange at line 35.
2. Preserve the universal quantifiers over kinetic orders and positive constants whenever abbreviating the necessary-and-sufficient statement.
3. Describe the frozen examples as “four systems, each with five steady states.”
4. Add the explicit constants \(k_1=\lambda/K,\ k_2=\lambda\) to the construction in Section 5.
5. Give a version-specific reference for Correia’s proof and distinguish reported Lean verification from a verification performed for this review.

All eight entries in the frozen `SHA256SUMS` matched.

The independent programs and reports are in the designated working folder:

- `independent_scan.py` and `independent_scan.json`
- `independent_witnesses.py` and `independent_witnesses.json`
- `independent_unbounded.py` and `independent_unbounded.json`
- `check_reports.py`, `run_checks.py`, execution logs, and `audit_run.json`

The complete independent verification can be reproduced there with:
```sh
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python3 -u run_checks.py
```

The final run passed all checks: 37,000 sampled systems, 25 simple-root enclosures comprising the twenty supplied roots and five supplementary roots, the \(n=2,\ldots,8\) sign certificates, and all frozen hashes. Execution was sequential in one process, used no `nice`, and measured **39,911,424 bytes peak resident memory**. Final verification completed at **2026-12-26 09:33:24 JST**.