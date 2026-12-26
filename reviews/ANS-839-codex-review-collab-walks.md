# ANS-839: Review of *Many stationary walks cover at least as much as one: odd total time*

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the first text of [AMR-2026-112](../papers/collaborating-walks-odd-time/paper.md); line numbers and hashes refer to that text. The clarifications of Section 9 were made and are listed in Section 8 of the paper; Section 7 of the paper was added later and was not reviewed. The programs of the reviewer are not included. In the title the number of the request was replaced by that of the report; nothing else was changed. SHA-256 of the original report: `21e14a32d82ed082ba4571656e6913ea0ee738048cb9e6f9e5b5c72b03dd2062`.

**Overall mathematical verdict: CORRECT, with exact computer-assisted verification of the finite inequalities.** I found no incorrect lemma or substantive gap in the proof of Theorems 1 and 2. Proposition 3 is correct.

The bibliographic audit is **incomplete because of access failures**: I verified the arXiv statement and the existence of the journal publication, but could not retrieve the journal text, DataCite search results, or the deleted Zenodo records. Consequently, I cannot certify the current global open status of the conjecture or completeness of the prior-work search. **No novelty claim is made.**

## 1. Material reviewed and independence

The reviewed manuscript is Version 1, dated 26 December 2026, with:

- `ALL-SHA256SUMS` SHA-256: `b72dbaea1a44e1fa8c6ceb624a860a68365281ae6c53ba6b99e80ae4799d6ee9`.
- `paper.md` SHA-256: `e55985b58f73e62736f2318e3ec904f0e5302071a972559690ba385f11ceb34e`.

All eleven files listed in the frozen manifest matched their recorded hashes. All manuscript line numbers below refer to this file.

**Independence limitation:** I read the manuscript, including its justifications, before completing my rederivations. Thus, the requested derive-before-reading discipline was not fully achieved. However, I wrote and successfully ran the independent rational-inequality checker **before opening the authors’ `constants.py`**. The exact chain tests and optimisation objective were also derived from the avoidance definition, without reading the authors’ corresponding implementations.

Here, **PROVED** means supported by the mathematical arguments and, where identified, exact finite certificates. **COMPUTED** means a finite experiment with its range stated. Optimisation results are search results, not assertions of global optimality.

## 2. Comparison with the original conjecture

The arXiv submission history lists **only v1**, submitted on 28 February 2023. Assumption I requires independent copies of the same finite, time-homogeneous, reversible, irreducible, aperiodic chain. Theorem 1.1 uses independent stationary starting positions and arbitrary lifespans; equal lifespans are not required. Its general discrete-time case requires even total lifespan. The proof explicitly treats time zero, and Section 3 discusses total time zero. Section 3 still presents the unrestricted discrete-time assertion as Conjecture 3.1: “The inequality (1) holds for any total life time of the discrete Markov chains.” [arXiv record and manuscript](https://arxiv.org/abs/2302.14241), [HTML rendering](https://ar5iv.labs.arxiv.org/html/2302.14241).

A journal version exists: *Proceedings of the American Mathematical Society* **153** (2025), no. 11, 4961–4974, DOI `10.1090/proc/17332`. I verified this bibliographic information, but **did not obtain its text**, so I cannot certify whether its hypotheses or conjecture wording differ. [Publication record](https://experts.illinois.edu/en/publications/collaboration-of-random-walks-on-graphs/).

An independently accessible problem catalogue continues to label the unrestricted-lifespan problem open. That is evidence of its recorded status, not an exhaustive literature determination. [ProbXiv entry](https://probxiv.com/problems/extension-of-the-main-inequality-to-arbitrary-total-lifetimes).

The reviewed Theorem 1 addresses the arXiv conjecture and strengthens its hypotheses by allowing reducibility and periodicity, while retaining a strictly positive reversible stationary law. The proof supports those extensions.

## 3. Verdicts by statement and step

| Statement or step | Manuscript lines | Verdict | Basis |
|---|---:|---|---|
| Expected-range/avoidance reformulation | 23–27 | **CORRECT** | Independence gives the product of avoidance probabilities. |
| Spectral representation and spectral support | 41–45 | **CORRECT** | Reversibility and contraction of the killed operator. |
| (F), (M), (C), and (G0) | 49–55 | **CORRECT** | Rederived below. |
| Reduction to two walks, including arbitrary \(k\) and zero times | 57–69 | **CORRECT** | Pointwise merging by parity; zero factors cause no difficulty. |
| Lemma 4 | 75–105 | **CORRECT** | Tilted-measure monotonicity is valid; constants independently certified. |
| Lemma 5 | 109–117 | **CORRECT** | The variance identity and the sign condition needed for the final substitution are valid. |
| Definition and monotonicity of \(h_3,h_5\), equation (2) | 119–125 | **CORRECT** | Interpret Lemma 5 only in its stated domain. |
| Lemma 6 | 129–143 | **CORRECT** | Both pointwise bounds and their applications of (F) have the correct parity and constants. |
| Lemma 7 | 145–159 | **CORRECT** | The argument covers all odd \(T\ge5\), irrespective of the relative sizes of \(r,s\). |
| Lemma 8 | 163–175 | **CORRECT** | Bessel’s inequality justifies the negative-eigenspace estimate. |
| Section 6 case split and numerical comparisons | 179–200 | **CORRECT** | Cases are exhaustive; all finite comparisons independently certified. |
| Theorem 2 | 29, 81–107 | **CORRECT — PROVED** | Lemma 4 plus the parity reduction and elementary boundary cases. |
| Proposition 3 | 31–37 | **CORRECT — exact calculation** | Reproduced by avoidance recursion and literal path enumeration. |
| Theorem 1 | 15–21, 177–200 | **CORRECT — PROVED with exact finite certificates** | The preceding steps establish the stated quantifiers. |

I found no mathematical item requiring a **WRONG** verdict or an unrepaired **GAP** verdict.

## 4. Mathematical verification

### 4.1. Spectral setup and the reduction

The killed transition operator is a contraction on \(L^2(\pi)\): extend a function on \(B\) by zero at \(v\), apply the Markov operator, and restrict back to \(B\). Reversibility makes its symmetric conjugate \(A\) self-adjoint. Hence its spectrum lies in \([-1,1]\), and
\[
m_t=\langle s,A^ts\rangle.
\]
Neither argument requires irreducibility or aperiodicity.

For \(b=(I-A)s\), the coordinates are
\[
b_x=\sqrt{\pi(x)}P(x,v)\ge0.
\]
Since \(A\) is entrywise nonnegative, \(\langle b,A^kb\rangle\ge0\). For odd \(k\), expanding spectrally gives precisely (F).

Likewise,
\[
\langle s,(I-A)s\rangle
=\sum_{x\ne v}\pi(x)P(x,v)
=p(1-P(v,v))\le p,
\]
which proves (M). In particular,
\[
P_1\ge1-\kappa+N_1\ge\rho,
\qquad P_0\ge\rho.
\]

For (C), Chebyshev’s inequality applies to the nonnegative variable \(y\) under the normalised positive spectral measure. Jensen then gives
\[
P_T\ge P_s^{T/s},\qquad T\ge s\ge1.
\]
If the positive measure has zero mass, the latter assertion is immediate.

Finally, (F) at \(k=1\) yields
\[
4N_2
\le\int y(1-y)^2\,d\nu_+
\le\frac4{27},
\]
so (G0) follows.

For times \(a,b\) of the same parity, the two functions \(\lambda^a,\lambda^b\) are comonotone: as functions of \(\lambda\) for odd powers, and of \(|\lambda|\) for even powers. Thus
\[
m_am_b\le q\,m_{a+b}\le m_{a+b}.
\]

This gives the claimed reduction for **every \(k\ge2\)**. The merging pattern can be chosen using only the times, so it is the same for every state \(v\). Because all avoidance probabilities are nonnegative, successive replacements preserve the inequality pointwise.

Zero times are harmless:

- If all times vanish, \(q^k\le q\).
- If only one time is positive, the product is at most the corresponding \(m_t\).
- Otherwise, merge odd times in pairs and merge the resulting even times with the original even times. For odd total time this leaves an odd \(s\) and an even \(r\); a nonzero \(r\) satisfies \(r\ge2\).

Consequently, proving the summed inequality for the remaining pair suffices. This does **not** assume that the final odd/even comparison holds separately at every state.

### 4.2. Lemma 4: monotonicity in \(T\)

The potentially delicate sentence is line 95:

> “These measures increase stochastically with \(T\), so the quotient is at most its value at \(T=3\).”

This is correct. After division by \(P_T\), the relevant function is
\[
f(y)=(1-y)^2\left(\frac{2}{25y^2}+\frac15\right),
\qquad y>0.
\]
It is decreasing: both \((1-y)^2/y^2\) and \((1-y)^2\) decrease on \((0,1]\).

Let
\[
d\mu_T(y)=\frac{y^T}{P_T}\,d\nu_+(y).
\]
For \(T\ge3\), \(\mu_T\) is obtained from \(\mu_3\) by weighting with the increasing function \(y^{T-3}\). The covariance inequality for an increasing and a decreasing function therefore gives
\[
\int f\,d\mu_T\le\int f\,d\mu_3.
\]
An atom of \(\nu_+\) at zero contributes nothing to either numerator for these exponents. Thus the apparent singularity of \(f\) at zero creates no missing term.

At \(T=3\),
\[
\begin{aligned}
\int(1-y)^2\left(\frac2{25}y+\frac15y^3\right)d\nu_+
&\le
\left(\frac1{50}+\frac{27}{1280}\right)
\int(1-y)\,d\nu_+\\
&\le
\left(\frac1{50}+\frac{27}{1280}\right)\kappa.
\end{aligned}
\]
Together with \(P_3\ge\rho^3\), this proves the stated bound on \(N_T/P_T\).

The even-\(r\) comparison is analogous, using the decreasing function
\[
\frac{(1-y)^2}{4y}.
\]
At \(r=2\),
\[
\frac14\int y(1-y)^2\,d\nu_+
\le\frac{\kappa}{16},
\]
so
\[
\frac{N_r}{P_r}\le\frac{\kappa}{16\rho^2}.
\]

Substitution into (1), using \(P_rP_s\le P_T\), gives exactly
\[
\frac{D_v}{qP_T}\ge c(p)p.
\]

The two subtracted functions in \(c(p)\) increase with \(p\) on \((0,1/2)\), so \(c\) decreases there. Independently,
\[
c(7/20)=\frac{4393}{69120}>0.
\]
The strict lower bound in Lemma 4 is therefore valid.

### 4.3. Lemma 5 and the functions \(h_3,h_5\)

The identity used at line 117 is correct:
\[
E(y-\mu)^2(y+\mu)=Ey^3-\mu Ey^2.
\]
Since \(y+\mu\ge\mu\),
\[
Ey^3-\mu Ey^2\ge\mu\,\operatorname{Var}(y).
\]
Also \(qP_0\le q=1-p\). These facts give the displayed lower bound at line 114.

The final use of \(P_0\ge\rho\) is legitimate because the lemma explicitly assumes that
\[
\rho^3-\frac{53}{100}\frac p{q^2}\ge0.
\]
That condition is needed to preserve the direction of the last substitution; it has not been omitted.

For clarity, the functions used in the finite verification are
\[
H_{4,T}(p)=2^T c(p)q\rho^T,
\]
and, when Lemma 5 applies,
\[
H_{5,3}(p)
=8q\rho\left(\rho^3-\frac{53}{100}\frac p{q^2}\right).
\]
Thus \(h_5=H_{4,5}\), while \(h_3\) takes the larger applicable bound.

The monotonicity asserted at line 125 holds on the ranges used in Section 6. The first function is a product of positive decreasing functions. For the second,
\[
\frac{H_{5,3}(p)}8
=\frac{(1-2p)^4}{(1-p)^3}
-\frac{53}{100}\frac{p(1-2p)}{(1-p)^2}.
\]
Its derivative is negative on the applicable domain: the first term decreases, and
\[
\frac{d}{dp}\frac{p(1-2p)}{(1-p)^2}
=\frac{1-3p}{(1-p)^3}\ge0
\]
there. The condition \(\rho\ge53/100\) restricts \(p\) to at most \(47/147<1/3\). At the cutoff, the second bound is already negative, so omitting it outside its domain causes no upward jump.

For odd \(T\ge5\) and \(p\le1/3\), \(2\rho\ge1\); hence
\[
2^TD_v\ge p\,h_5(p).
\]
Equation (2) is valid.

### 4.4. Lemmas 6 and 7, especially \(T\ge5\)

In Lemma 6, the first pointwise inequality follows directly from the definition of \(\alpha_T\). Applying (F) at the odd exponent \(T+2\) gives
\[
N_T\le\alpha_TN_2+\frac18P_T,
\]
because \(2y^2(1-y)^2\le1/8\).

For the other term, the factor
\[
1-\frac89y(1+y)^2
\]
is nonpositive for \(y\ge1/2\), while for \(y\le1/2\),
\(y^{r-2}\le2^{-(r-2)}\). Applying (F) at the odd exponent \(r+1\), and then \(y(1-y)^2\le4/27\), gives
\[
N_r\le2^{-(r-2)}N_2+\frac{32}{243}P_r.
\]
All factors of \(q\) in the resulting Lemma 6 bound are correct.

For Lemma 7, write
\[
\delta(q)=\frac78-\frac{275}{243}q.
\]
On \(q\le Q=13/20\),
\[
\delta(q)-\frac{4q}{27}
\ge\delta(Q)-\frac{4Q}{27}
=\frac{419}{9720}>0.
\]
This proves both \(\delta>0\) and the strict inequality required at line 159.

With \(\zeta=2P_s^{1/s}\), the expression to bound is
\[
q\left(4G\zeta^s-\delta\zeta^T\right).
\]

- If \(\zeta\le1\), it is at most \(4qG\).
- If \(\zeta>1\), then \(T=r+s\ge s+2\), so
  \[
  4G\zeta^s-\delta\zeta^T
  \le\zeta^s(4G-\delta)\le0.
  \]

This covers every allowed \(s,r\), including \(s\) much larger than \(r\). There is no assumption such as \(s\le T/2\).

The \(T=3\) maximisation is also correct:
\[
\max_{\zeta\ge0}(4G\zeta-\delta\zeta^3)
=\frac83G\sqrt{\frac{4G}{3\delta}}.
\]

### 4.5. Lemma 8: negative-eigenspace bound

The first part, line 171, is valid but merits an explicit Bessel step.

For an orthonormal negative eigenbasis \(\eta_j\), with eigenvalues \(-y_j\), the \(w\)-row equation gives
\[
|y_j\eta_{j,w}|
\le|\langle c,\eta_{j,X}\rangle|.
\]
Embed \(c\) into the full coordinate space by giving it zero \(w\)-coordinate. Then
\[
\|E_-Ae_w\|^2
=\sum_j y_j^2|\eta_{j,w}|^2
\le\sum_j|\langle(0,c),\eta_j\rangle|^2
\le\|c\|^2.
\]
The vectors \(\eta_{j,X}\) need not themselves be orthonormal; the full eigenvectors are, which is sufficient.

Reversibility gives
\[
\pi(w)\|c\|^2=\sum_{x\in X}\pi(x)P(x,w)^2=\|a\|^2.
\]
The stated coordinates of \(As_X\) are correct, and Cauchy–Schwarz gives
\[
g^2\le L\|a\|^2.
\]
Applying the weighted norm inequality to
\[
E_-As=\sqrt{\pi(w)}E_-Ae_w+E_-As_X
\]
therefore yields the bound at line 175.

Taking \(t=1\), and using \(a_x^2+l_x^2\le1\), proves the first assertion. Taking \(t=2\), adding the corresponding estimate for \(G_w\), and using
\[
a_x^2+(a'_x)^2+l_x^2\le1
\]
proves the second assertion with exactly the coefficient stated. No factor of two is missing.

### 4.6. Section 6: completeness of the case split

The restriction to at most two heavy states is used as follows.

1. Lemma 4 implies that every negative \(D_v\) has \(\pi(v)>7/20\).
2. Three such states would have total mass greater than one. Thus there are at most two negative states.
3. In Case 1, choosing the largest remaining state \(w\) forces every \(x\in X\) to satisfy
   \[
   \pi(x)\le\pi(w),\qquad
   \pi(x)+\pi(w)\le q<13/20,
   \]
   so \(\pi(x)<13/40<1/3\). A second heavy state with nonnegative \(D\) may exist; it is safely discarded as \(w\).
4. In Case 2, the two negative states leave \(L<3/10\), making every state in \(X\) light.

Case 1 is exhaustive:

- \(L\le L_0\) is covered by (d).
- For larger \(L\), either \(L\le3/10\), giving (a), or \(L\ge3/10\).
- In the latter range, either all masses in \(X\) are at most \(3/10\), giving (b), or (c) applies.

For Case 1(c), when \(\pi(w)>1/3\),
\[
L=q-\pi(w)<\frac{13}{20}-\frac13=\frac{19}{60},
\]
which justifies the last comparison in line 185. When \(\pi(w)\le1/3\), equation (2) applies to \(w\) as required.

In Case 1(d), the two constants denoted implicitly by \(C\) are
\[
C=\frac{12}{5}\quad\text{and}\quad C=\frac29.
\]
They follow respectively from Lemma 8 and from \(q\le6L,\ G_v\le q/27\).

Case 2(a),(b) covers the entire remaining interval \(0<L<3/10\). Here \(L>0\), because \(|V|\ge3\) and all stationary masses are positive; the two-state case was already handled at line 69.

All estimates concern the same surviving pair \(r,s\). The pointwise reduction in Section 2 therefore extends the final summed inequality to every original \(k\) and time vector.

## 5. Independent exact verification of the finite inequalities

I wrote `check_constants.py` from the manuscript’s inequalities before reading the supplied checker. Every acceptance comparison uses rational arithmetic. Floating-point numbers appear only in the displayed summaries.

The verification uses:

- Rational Bernstein coefficients to certify the polynomial inequalities on \([0,1]\).
- Rational cells of width at most \(10^{-4}\) for the \(L\)-intervals.
- The lower bound \(a\,h_T(b)\) for \(Lh_T(L)\) on a cell \([a,b]\).
- Rational upper bounds for square roots, with denominator \(10^{12}\).

For Case 2(a), I reduced the \(q\)-optimisation analytically. The function
\[
q\longmapsto S_T(q/27,q)
\]
is convex. For \(T=3\), its nonlinear term is a positive multiple of
\(q^{5/2}\delta(q)^{-1/2}\); for \(T\ge5\), it is quadratic. Thus, subject to \(q_v+q_w=1+L\), the sum is maximised at \(q_v=Q\) or \(q_w=Q\).

For Case 2(b), \(S_T(G,q)\) is separately convex in \(G\) and \(q\), and increasing in both. After scaling to \(L=L_1\), put
\[
A=2(1+e)L_1,\qquad B=3(1+e/2)L_1,\qquad q_-=1+L_1-Q.
\]
It suffices to bound
\[
\max\{S_T(A,Q)+S_T(B-A,q_-),\
      S_T(B-A,Q)+S_T(A,q_-)\}.
\]
This produces slightly stronger certificates than the authors’ rectangular bounds.

### Certified surplus/deficit ratios

The entries below are decimal displays of exact rational certificate ratios.

| Total time | 1(a) | 1(b) | 1(c) | 1(d), two branches | 2(a) | 2(b) |
|---|---:|---:|---:|---:|---:|---:|
| \(T=3\) | 1.133192349 | 2.564854045 | 1.237644845 | 1.286224202, 17.865653253 | **1.050049819** | 1.062592314 |
| Odd \(T\ge5\) | 1.365720261 | 2.470875446 | 1.609381166, 1.403502831 | 3.427029993, 37.011923923 | 1.235025910 | 3.052978793 |

The **smallest independent certificate ratio** was
\[
\frac{39533066651746080000000000000}
     {37648753342911484817995037267}
=1.0500498194899559\ldots,
\]
in Case 2(a), \(T=3\), on
\[
L\in[0.012,\ 0.0121].
\]
Its relative margin above the required value one is
\[
0.0500498194899559\ldots.
\]
In particular, every Section 6 comparison has a certified ratio greater than \(21/20\).

The separate polynomial certificates gave:

| Inequality | Certified lower bound for polynomial slack |
|---|---:|
| (K1) | \(1/100\) |
| \(\alpha_3\le0.2095\) | \(183661/524288000\) |
| \(\alpha_5\le0.025\) | \(233/1310720\) |

These are certificate lower bounds, not claims about the exact minima of the polynomials.

After completing the independent verification, I read and replayed the authors’ `constants.py`. It exited successfully and reproduced the supplied output byte for byte, including the rounded least ratio **1.040**. The difference from my least ratio comes from different interval bounds.

## 6. Independent exact chain tests

### 6.1. Definition-based implementation

For symmetric nonnegative integer conductances \(c_{ij}\), I formed
\[
d_i=\sum_jc_{ij},\qquad
P_{ij}=\frac{c_{ij}}{d_i},\qquad
\pi_i=\frac{d_i}{\sum_jd_j}.
\]

For each avoided state \(v\), the recursion was
\[
f_0(x)=\mathbf1_{\{x\ne v\}},\qquad
f_{t+1}(x)=\mathbf1_{\{x\ne v\}}\sum_yP_{xy}f_t(y),
\qquad
m_t(v)=\sum_x\pi_xf_t(x).
\]
All arithmetic was exact. This does not use spectral decomposition or any of the manuscript’s inequalities.

### 6.2. Proposition 3

The exact calculation reproduced
\[
D_0=-\frac{6762940000}{432151571189786409}
=-1.5649462945096974\ldots\times10^{-8}.
\]

The other three differences were
\[
D_1=\frac{33515050}{534747603},\qquad
D_2=\frac{133520050}{3565518767603},\qquad
D_3=\frac{100780150}{1604242809}.
\]
Their total is
\[
\sum_vD_v
=\frac{54249266313125450}{432151571189786409}
=0.12553296095573144\ldots>0.
\]

I also enumerated every path needed at times \(1,2,3\), retained its visited-set mask, and calculated the expected union directly. That result agreed exactly with the avoidance calculation.

The specified support is connected and has a positive self-loop, so this is also an irreducible, aperiodic example under the original hypotheses.

### 6.3. Random rational chains

**COMPUTED range:**

- States: \(n=2,3,4,5,6\).
- For each \(n\), 80 chains in each of three families: ordinary integer weights, an enlarged diagonal weight, and an enlarged off-diagonal weight.
- Total: **1,200 chains**.
- \(k=2\): every ordered pair in \(\{0,\ldots,6\}^2\).
- \(k=3\): every ordered triple in \(\{0,\ldots,4\}^3\).
- Total inequalities: **208,800**, including **103,200 odd-total inequalities**.
- Seed: `8391226`.

**Result:** no negative total difference. Theorem 2’s per-state inequality also held at every tested state of mass at most \(7/20\). These random families produced no negative per-state differences at all; the separate Proposition 3 calculation demonstrates why that observation cannot be generalised.

Minimum total differences, combining the three families for each \(n\), were:

| States | \(k=2\) minimum | \(k=3\) minimum |
|---:|---:|---:|
| 2 | 0 | 0 |
| 3 | 0.001621183 | 0.002768358 |
| 4 | 0.010422817 | 0.018336888 |
| 5 | 0.026945899 | 0.053305605 |
| 6 | 0.044881862 | 0.091337434 |

The minimum over the tested range, including odd totals, was **exactly zero**. For example, the two-state alternating chain gives equality, including for the positive odd-total splitting \((1,2)\).

The smallest strictly positive value across the random tests was
\[
\frac{65216}{81726617331871725845185091404353195525}
=7.979774781962875\ldots\times10^{-34},
\]
for
\[
C=\begin{pmatrix}0&1019\\1019&2\end{pmatrix},
\qquad(t_1,t_2)=(6,6).
\]
This particular small positive value has even total time.

I additionally tested three explicit periodic or reducible boundary chains against all the same time vectors: **522 further exact inequalities**, all nonnegative.

As a negative control, the half-lazy directed three-cycle at times \((3,3)\) gave exactly
\[
-\frac1{192}.
\]
Thus the checker does detect a negative total difference when reversibility is removed.

## 7. Adversarial optimisation

**COMPUTED / HEURISTIC SEARCH.** I used serial SLSQP minimisation of
\[
\Delta(C;\mathbf t)
=\sum_v\left(m_{\sum t_i}(v)-\prod_i m_{t_i}(v)\right),
\]
with conductances parametrised exponentially to preserve symmetry and nonnegativity.

The search covered:

- The four-edge support of Proposition 3, allowing each nonzero conductance to vary by a factor between \(e^{-2}\) and \(e^2\).
- Chains on 4, 5 and 6 states constrained to have exactly one heavy state.
- Chains on 4, 5 and 6 states constrained to have exactly two heavy states.
- Time vectors \((1,2),(1,4),(2,3),(1,2,2)\).
- A separate minimisation of \(D_0\) near Proposition 3.

There were **160 optimiser runs** and **249,602 objective evaluations**. Of these, 126 runs reported successful termination; 159 returned feasible candidates. I retained the best feasible representative for each configuration, giving 29 representatives. All 29 were converted to symmetric integer conductances and re-evaluated exactly. Their total differences were strictly positive.

| Family | Smallest retained exact difference, decimal display | States and times |
|---|---:|---|
| Near Proposition 3 | 0.008503988282364094 | \(n=4,\ (2,3)\) |
| One heavy state | 0.004902203344174933 | \(n=4,\ (1,4)\) |
| Two heavy states | **0.00002972009195472484** | \(n=4,\ (1,4)\) |

For the smallest retained difference, the integer conductance matrix was
\[
C=
\begin{pmatrix}
53755538&10000000000&61442&61442\\
10000000000&192450470&61442&61442\\
61442&61442&61442&61442\\
61442&61442&61442&61442
\end{pmatrix}.
\]
For times \((1,4)\), its exact difference was
\[
\frac{
41984501753321322693891130930864688112306674713406481396911734976474036593869185263808935877281
}{
1412663925040336668090357524721167522296934215086610139473683570958270089040023590444667397899405312
}>0.
\]

The separate per-state minimisation found a rationalised candidate with
\[
D_0=-7.105948737842508\ldots\times10^{-8},
\qquad
\Delta=0.12504103006011688\ldots>0.
\]
This recovered the per-state obstruction while preserving the summed inequality.

These minima are **values found within the stated search**, not certified global minima.

The computations ran one at a time. The longest independent run took about 28.5 seconds. Measured peak RSS was approximately 12.0 MB for the exact tests and 61.8 MB for optimisation, below the requested 3 GB limit. No `nice` or `ps` command was used.

## 8. Prior-work audit and access limitations

Searches and source checks were performed on **26 December 2026 JST**; the final verification time read from `TZ=Asia/Tokyo date` was **11:51:21 JST**.

| Source | Searches or checks attempted | Result and limitation |
|---|---|---|
| DataCite | Queries for “collaborating random walks”, “range of independent walks reversible”, “Dey Kim Terlov”, the splitting-walks title, and `2302.14241`; direct DOI requests | API requests failed. **No negative search conclusion is justified.** |
| Zenodo / figshare | Web searches using the requested phrases, title and author combinations; direct access to the two Zenodo records | No independently verified solution recovered. Repository search coverage remains incomplete. |
| arXiv | Original version history; identifier/title searches for citations and odd-time results | Only v1 was listed. No solution was identified in the retrieved results; citation coverage was not exhaustive. |
| Citation services | OpenAlex and Semantic Scholar requests | Requests failed, so the manuscript’s reported three citing works were not independently audited as a complete list. |
| GitHub code | Identifier and title searches in `the-omega-institute/trureturing` and `lefttosolve2/open-math-agents` | No matching files returned. |
| GitHub issues / PRs | Identifier, exact title, and Dey–Terlov searches in the relevant repositories | No relevant matching solution returned. |
| Local upstream tree | Filename inspection at `upstream/main`, commit `382e5f7d5de983d98dfb7e2d3a0f6595284f2c6e` | No matching identifier or collaboration-walk filename. This was not a full-text scan of every file. |

One citing arXiv work was identifiable: Ray, Srikanth and Majumder, *Dissipation in fermionic two-body continuous-time quantum walk under the steepest entropy ascent formalism*, arXiv:2501.18489. Its retrieved reference list cites DKT. Its abstract concerns dissipative quantum walks, not a resolution of the discrete reversible-chain conjecture. I did not treat abstract inspection as a complete exclusion of all possible relevant content. [arXiv record](https://arxiv.org/abs/2501.18489), [retrieved paper containing the citation](https://rohitkishanray.com/pdfs/Two-walker%20arXiv.pdf).

### The two deleted He records

The identifiers recoverable from the supplied material and accompanying notes are:

1. **`10.5281/zenodo.25124300`** — *Splitting stationary random walks: mean coverage rate, variance threshold, and limits of stochastic dominance*.
2. **`10.5281/zenodo.25121264`** — the second identifier is recorded in the accompanying notes; I did not independently recover its title.

A search-indexed December 2026 catalogue also exposed the first title under record `WRS-P007836`, dated 12 December 2026. Its live listing no longer exposed that entry when opened, and the individual page could not be retrieved. [Search-indexed catalogue](https://worldresearchstate.com/research/browse/2026-12/84/).

The accompanying notes attribute both records to “He” and report that the first abstract covers continuous time, half-lazy chains, and general reversible discrete time with even total time. **I could not independently retrieve either abstract or full text.**

The request reports HTTP 410 for the deleted records. My own requests returned retrieval failures without a usable HTTP status, so I do **not** claim independently to have observed 410. Deletion, title information, and failure to retrieve the files do not establish whether their contents overlap with the present proof.

Accordingly, line 208’s prior-work conclusion remains **unverified by this review**. This limitation does not affect the mathematical derivation above.

## 9. Recommended clarifications

These changes would improve auditability without changing the proof.

1. **Lines 95 and 101:** give the decreasing functions used in the tilted-measure comparisons, and mention why zero spectral atoms contribute nothing.
2. **Lines 119–125:** define \(h_3\) explicitly with Lemma 5’s applicability conditions.
3. **Line 171:** insert the Bessel-inequality argument using the embedded vector \((0,c)\).
4. **Line 186:** specify the two values \(C=12/5\) and \(C=2/9\).
5. **Lines 57–69:** explicitly distinguish the all-zero and single-positive-time cases, although the present reduction already handles them.
6. **Lines 208 and 214–215:** add the journal citation and distinguish retrieved abstracts, unavailable full texts, and incomplete citation searches. Do not turn the present limited search into a novelty assertion.

## 10. Reproducibility record

The task working folder contains:

| File | Purpose |
|---|---|
| `check_constants.py` | Independent exact certification of the finite inequalities |
| `constants_independent.json` | Certificate summaries and least ratios |
| `exact_tests.py` | Exact avoidance tests and literal enumeration for Proposition 3 |
| `exact_results.json` | Counts, minima, witnesses and resource measurements |
| `adversarial.py` | Serial constrained optimisation and exact rationalisation |
| `adversarial_results.json` | All 29 retained representatives and exact evaluations |
| `constants_author_replay.txt` | Successful replay of the supplied constants checker |

The independent programs are run sequentially with:
```sh
python3 check_constants.py
python3 exact_tests.py
python3 adversarial.py
```

Final verification confirmed the frozen hashes, the exact-test counts, all retained optimisation representatives’ positive total differences, and the independently certified Section 6 inequalities. Theorem 1’s conclusion rests on the mathematical argument and exact finite certificates; the random tests and optimisation provide additional finite checks.