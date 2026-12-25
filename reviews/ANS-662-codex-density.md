**Referee report ANS-662**

**Overall verdict: PROVED for the density formula and both exponential conclusions.** I found no substantive gap in the requested arguments. Equation (2.2) must be read as summing over **mixed final words**, and the earlier numerical failure should be described specifically as instability of the computation in a badly conditioned basis.

All note references below are to `NOTE.md` of the frozen working note. The five files listed in its `SHA256SUMS` matched their recorded hashes. This was not a blind review. The independent programs described below import none of the supplied programs.

| Requested item | Verdict | Note lines |
|---|---|---|
| 1. Real specialization of Theorem A and equation (2.2) | **PROVED**, with the mixed-word scope made explicit | 24–36 |
| 2. Self-adjoint form, eigenvector, and spectral gap | **PROVED** | 31–59 |
| 3. Mehler identity, its proof, and its applications | **PROVED** | 63–76 |
| 4. Trace estimates, density, and exponential rates | **PROVED** | 80–84 |
| 5. Computational checks and explanation of the mismatch | **PROVED as an audit of the stated checks**; their evidence is finite numerical evidence | 90–99 |

No conjectural assumption is needed for these verdicts.

**1. Theorem A at real parameters, including \(p\ge1\) or \(q\ge1\)**

**PROVED — lines 29–36.**

Theorem A of AMR-2026-071 is a formal generating-function identity. Its application here does not require boundedness of the original operators on ordinary, unweighted \(\ell^2\).

At \(u=1\), every entry of each transition matrix has nonnegative coefficients as a formal series in \(p,q\). In particular, the downward entry is
\[
\theta_c\frac{1-t^n}{1-t}
=\theta_c(1+t+\cdots+t^{n-1}),
\]
so the apparent subtraction in \(B\) causes no positivity problem.

Consequently, the coefficientwise identity can be evaluated at any positive real \(p,q\). Tonelli’s theorem permits exchanging the nonnegative sums over heights, paths, and coefficients, initially allowing the value \(+\infty\). This justifies the argument in line 29.

Finiteness follows after the coordinate change: a mixed cyclic sign word contains a sign-changing step, whose transformed matrix is trace class, while all transformed steps are bounded. Its product is therefore trace class.

The probability normalization in (2.1) is correct:
\[
\mathbb P(u_1,\ldots,u_\ell)
=g^{-\ell}y^\sigma p^{J_+}q^{J_-}.
\]
For a prescribed mixed final word, conservation gives
\(\sigma=\sum_n w_n\).

For equation (2.2), expansion of the block product assigns one transition to each edge of a **labelled** cyclic sign word. Subtracting \(H_0^\ell\) removes precisely the two constant sign assignments. There is no missing rotation or length factor.

**Scope clarification.** In line 36, write
\[
\sum_{\substack{w\in\{+,-\}^{\ell}\\w\text{ mixed}}}
x^{\mathrm{ch}(w)}\mathbb P(\text{final word}=w)
=
\mathbb E[x^{\mathrm{ch}(w)};\,|\sigma|<\ell].
\]
The right side of (2.2) does not include outcomes with \(|\sigma|\ge\ell\). This is already the interpretation used in Section 5.

**2. Self-adjoint form and Lemma 2**

**PROVED — lines 31–59.**

Write
\[
d_{c,n}=\theta_c^{-n/2}(t)_n^{-1/2},
\qquad f_n^c=d_{c,n}\varepsilon_n.
\]
The upward coefficient in these coordinates is
\[
\frac{d_{c,n}}{d_{c,n+1}}
=\sqrt{\theta_c}\sqrt{1-t^{n+1}},
\]
and the downward coefficient is the corresponding symmetric entry. A change from sign \(c\) to sign \(-c\) has coefficient
\[
\theta_c^n\frac{d_{c,n}}{d_{-c,n}}
=t^{n/2}.
\]
Thus the matrices in lines 32–34 are correct.

The coordinate factors telescope around every closed path. This establishes invariance of diagonal path weights without treating the infinite diagonal transformation as a bounded similarity.

Furthermore,
\[
\|\hat T\|_1=\frac1{1-\sqrt t},
\qquad
\|R\|_1=\frac2{1-\sqrt t}.
\]
Hence \(H(x)\) is bounded and self-adjoint for real \(x\), and \(R\) is trace class.

For Lemma 2(i), both displayed identities are correct. In particular,
\[
|\mu|<1
\quad\Longleftrightarrow\quad
u<1,\quad v<1.
\]

For Lemma 2(ii), the Gaussian binomial coefficients are bounded by a constant depending only on \(t\). Hence
\[
|h_n(\alpha,\beta)|
\le C_t(n+1)\max(|\alpha|,|\beta|)^n.
\]
Also \((t)_n\ge(t)_\infty>0\). The two possible exponential factors in \(\psi_+(n)\) have squares \(u\) and \(tv\); those in \(\psi_-(n)\) have squares \(v\) and \(tu\). All are below \(1\), proving square summability. Strict positivity is immediate.

The verification of \(H\psi=g\psi\) in lines 51–57 is correct, including the factor \(p^n\) in (3.2). The remaining polynomial identity is
\[
h_n(A,B)-A(1-t^n)h_{n-1}(A,B)=h_n(tA,B),
\]
with \(A=p\eta\), \(B=t/\eta\). Its generating function is obtained by cancelling \(1-Az\), exactly as written. The second component follows from the stated sign exchange.

For Lemma 2(iii), the strict separation from \(H_0\) follows particularly transparently from
\[
(1-t)\frac gy-(1+\sqrt p)^2
=p\eta+\eta^{-1}-2\sqrt p
=\frac{(\sqrt p\,\eta-1)^2}{\eta}>0.
\]
Equality would require \(u=1\), which is excluded. The exchanged argument proves the other block inequality, giving
\[
g>\|H_0\|.
\]

The weighted Schur argument needs no bounded inverse for the diagonal coordinate change. For finitely supported \(f\),
\[
|\langle f,Hf\rangle|
\le
\sum_i\frac{|f_i|^2}{\psi_i}\sum_jH_{ij}\psi_j
=g\|f\|^2.
\]
Thus \(\|H\|\le g\), and \(g\) is the top spectral value because \(H\psi=g\psi\).

The remaining argument in line 59 is valid:

- Compactness of \(R\) makes \(g>\|H_0\|\) an isolated eigenvalue of finite multiplicity.
- Irreducibility forces a nonnegative eigenvector at \(g\) to be strictly positive.
- Equality in the absolute-value inequality forces every real eigenvector at \(g\) to have constant sign. This excludes multiplicity greater than one.
- Positive diagonal entries exclude an eigenvalue at \(-g\).

Compact perturbation theory then supplies the asserted \(r<g\). This proves an absolute spectral gap, rather than merely separation from the next positive eigenvalue.

**3. Mehler’s formula and the norm computations**

**PROVED — lines 63–76.**

The formula is the homogeneous version of the classical Rogers–Szegő bilinear generating identity, also displayed in the introduction to [*On Carlitz’s trilinear generating functions*](https://doi.org/10.1016/j.amc.2012.03.059). More importantly for this review, the note supplies a valid self-contained proof.

The difference identity used in line 66 follows directly from
\[
{n\brack k}_t(1-t^{n-k})
=(1-t^n){n-1\brack k}_t.
\]
Its functional equation gives
\[
(1-t^m)F_{k-1,m}=(1-t^k)F_{k,m-1}.
\]
This really does determine the coefficients from the boundary value at \(\delta=0\). Explicitly,
\[
F_{k,m}
=\frac{(t)_{k+m}}{(t)_k(t)_m}F_{k+m,0}.
\]
Thus no additional boundary condition has been omitted.

The proposed product satisfies the same equation: both its shift ratios and the algebraic identity in line 67 are correct.

The stated convergence assumptions also suffice. They imply
\[
|s|\max(|\alpha|,|\beta|)
       \max(|\gamma|,|\delta|)<1,
\]
and therefore absolute convergence by the polynomial bound used above. In particular, no separate condition \(|s|<1\) is required.

The three applications in lines 69–71 have exactly the listed arguments:
\[
(u,t,t,tv),\qquad
(v,t,t,tu),\qquad
(t,tu,tv,t^2).
\]
They all satisfy the convergence conditions.

Cancelling the products gives
\[
N_+=\frac{M}{(1-t)(1-u)},\qquad
N_-=\frac{Y}{\eta^2}\frac{M}{(1-t)(1-v)},\qquad
S=\frac y\eta\frac{M}{1-t^2}.
\]
Consequently,
\[
\frac{N_+}{N_++N_-}=\rho
\]
and
\[
\frac{\langle\psi,R\psi\rangle}{g\|\psi\|^2}
=\frac{2S}{g(N_++N_-)}
=\frac{(1-P)(1-Q)(1-\mu^2)}{2(1+PQ)}
=D.
\]
The denominator \(1+PQ\) is correct.

**4. Section 5: trace estimates and exponential conclusions**

**PROVED — lines 80–84.**

Let \(A_\ell=\{|\sigma|<\ell\}\), and retain the note’s notation
\[
K=H-g\Pi,\qquad \|K\|\le r<g,\qquad r\ge\|H_0\|.
\]
Then
\[
K-H_0=R-g\Pi
\]
is trace class. The telescoping identity gives
\[
K^\ell-H_0^\ell
=\sum_{j=0}^{\ell-1}
 K^j(K-H_0)H_0^{\ell-1-j}.
\]
It follows that
\[
\|K^\ell-H_0^\ell\|_1
\le\ell r^{\ell-1}\|K-H_0\|_1.
\]
This proves the trace estimate in line 80. Importantly, it estimates a trace-class **difference**; neither individual power is assumed trace class.

Since \(\operatorname{tr}\Pi=1\), equation (2.2) yields
\[
\mathbb P(A_\ell)
=1+g^{-\ell}\operatorname{tr}(K^\ell-H_0^\ell).
\]
Therefore
\[
\mathbb P(A_\ell^c)
\le C\ell(r/g)^\ell.
\]

Differentiation of (2.2) is legitimate: it is a finite polynomial expansion in bounded operators, and every differentiated term contains the trace-class operator \(R\). Cyclicity of the trace gives
\[
\frac1\ell\mathbb E[\mathrm{ch}(w);A_\ell]
=g^{-\ell}\operatorname{tr}(RH^{\ell-1}).
\]
For \(\ell\ge2\),
\[
H^{\ell-1}=g^{\ell-1}\Pi+K^{\ell-1},
\]
so
\[
\left|
\frac1\ell\mathbb E[\mathrm{ch}(w);A_\ell]-D
\right|
\le
\frac{\|R\|_1}{g}(r/g)^{\ell-1}.
\]
This establishes the claimed exponential rate for the restricted mean. It also justifies the constant-factor absorption implicit in line 81.

For the large-deviation conclusion, bounded analytic perturbation theory applies to
\[
H(x)=H+(x-1)R.
\]
On a sufficiently small neighborhood of \(1\), the simple eigenvalue \(\lambda(x)\) and its rank-one projection are analytic, and the remaining spectrum has modulus bounded by a fixed \(r'<\lambda(x)\).

Repeating the trace-difference argument gives, locally uniformly,
\[
F_\ell(x):=\mathbb E[x^{\mathrm{ch}(w)};A_\ell]
=
\left(\frac{\lambda(x)}g\right)^\ell
\left[
1+O\!\left(\ell
 \left(\frac{r'}{\lambda(x)}\right)^\ell\right)
\right].
\]
Thus the \(o(1)\) in line 84 has sufficient quantitative control.

The derivative is
\[
\lambda'(1)
=\frac{\langle\psi,R\psi\rangle}{\|\psi\|^2}
=gD.
\]
Hence, with
\[
\Lambda(h)=\log\!\frac{\lambda(e^h)}g,
\]
we have
\[
\Lambda(h)=Dh+O(h^2).
\]
For a sufficiently small positive \(h\), exponential Markov bounds give exponentially small upper and lower deviations from \(D\). Adding the exponentially small probability of \(A_\ell^c\) proves the final assertion of Theorem 1.

**Notation clarification.** The expectations in the last sentence of line 84 should retain the restriction \(A_\ell\); the exceptional event is then added separately. This is a clarification of notation, not a missing argument.

These rates concern fixed parameters satisfying \(|\mu|<1\). No uniform spectral gap as \(|\mu|\to1\) is established or required.

**5. Computational audit and the earlier mismatch**

**PROVED as stated finite checks — lines 90–97.**

I reran `check_density.py`. Its standard output reproduced `check_density.txt` byte for byte.

The checks have the following actual scope:

| Check | What it establishes computationally |
|---|---|
| Exact eigenvector equations, \(n<12\), five parameter triples | Finite exact checks of the component equations |
| Symbolic rational identities | Checks the algebraic reductions to \(\rho\), \(D\), and Lemma 2(i) |
| Two Mehler examples | Numerical checks of the series/product identity |
| Seven \(800\times800\) symmetric matrices | Agreement of finite-section eigenvalue observables with the proposed infinite-dimensional formulas |
| Direct enumeration at \(\ell=3,4,5\) | Checks the finite-length trace observable against the reduction rule, within the omitted probability |
| Forty words of length \(3000\), five triples | Monte Carlo consistency with \(D\), and discrimination against the stated control formula |

The finite-length comparisons correctly concern
\[
g^{-\ell}\operatorname{tr}(RH^{\ell-1}),
\]
not an assertion that the finite-length expectation already equals \(D\).

The random-word standard errors use variation between independent words, which is appropriate despite dependence between sites in each final word. The supplied program uses `ddof=0`; replacing this by the usual `ddof=1` changes the standard errors by only \(\sqrt{40/39}\) and leaves the stated comparisons intact.

**Limitation:** these computations do not establish exponential convergence or large-deviation rates. In particular, simulations at one length cannot measure a rate in \(\ell\). Those conclusions rest on Section 5.

The final example in `explore1.txt`, with \(p=0.3,q=0.6\), lies outside \(|\mu|<1\). Its behavior is therefore not a counterexample. The nearly critical \(p=0.5,q=0.3\) example also illustrates why a fixed matrix size is not uniformly adequate.

**Earlier mismatch — the explanation is correct when stated as numerical instability.**

The old log `probe2.txt`, line 3, records eigenvalues around \(2.94\) and density \(0.137232\) for \(p=0.2,q=0.4\).

For each finite section, let \(D_N\) be the finite diagonal matrix with entries \(d_{c,n}\). The original matrix \(L_N\) and symmetric matrix \(H_N\) satisfy the exact identity
\[
H_N=D_N^{-1}L_ND_N.
\]
Their exact finite-dimensional spectra are identical. Also,
\[
\lambda_{\max}(H_N)\le\|H\|=g=\frac{35}{12}.
\]
Thus the reported values near \(2.94>35/12\) cannot be exact eigenvalues of that finite section.

At \(N=160\), the diagonal similarity has condition number approximately
\[
3.87\times10^{55}.
\]
This explains why computing eigenvalues and left/right eigenvector ratios in the original coordinates is unreliable.

**Recommended wording for line 99:** “The eigenvalue computation in the nonsymmetric coordinates was numerically unstable.” The exact finite sections do not acquire those extra eigenvalues through truncation. Nor should the infinite coordinate change be used as a bounded similarity to transport spectra.

**Independent asymmetric recomputation**

**Numerical evidence, supplemented by exact finite checks.**

The independent program `independent_checks.py` uses the simultaneous update rule directly and constructs its matrix separately. I chose
\[
a=\frac37,\qquad P=\frac15,\qquad Q=\frac25.
\]
Then
\[
y=1,\quad p=\frac15,\quad q=\frac25,\quad
g=\frac{35}{12},\quad
\mu=-\frac{29}{42},\quad
\rho=\frac{13}{84},
\]
and the proposed formula gives
\[
\boxed{D=\frac{923}{7938}
      =0.11627614008566389\ldots}.
\]

The finite symmetric matrices gave:

| Basis vectors per sign | Largest eigenvalue | Density from its normalized eigenvector |
|---:|---:|---:|
| 40 | 2.91666659057261 | 0.116278753219613 |
| 80 | 2.91666666666658 | 0.116276140092380 |
| 160 | 2.91666666666667 | 0.116276140085664 |
| 320 | 2.91666666666667 | 0.116276140085664 |

I also checked both eigenvector equations exactly for \(0\le n\le15\), evaluating the Gaussian-binomial sums directly. The three parameter triples included one with \(p>1\) and its sign-exchanged counterpart with \(q>1\). All equations agreed.

For direct finite enumeration, the companion program `exact_trace_check.py` computed the matrix traces using rational arithmetic:

| \(\ell\) | Excess cutoff | Start words enumerated | Direct restricted density, below cutoff | Trace density |
|---:|---:|---:|---:|---:|
| 3 | 14 | 5,440 | 0.247609483196584 | 0.247609494783601 |
| 4 | 12 | 29,120 | 0.234661123925848 | 0.234661819869238 |
| 5 | 10 | 96,096 | 0.222787429260321 | 0.222808596398751 |

The omitted start-word probabilities were respectively
\[
1.8304\times10^{-5},\qquad
2.77833\times10^{-4},\qquad
2.88842\times10^{-3}.
\]
All three comparisons passed as exact rational interval comparisons.

The height cutoff was \(N=32\). A closed path contributing to the marked trace contains another switch besides the marked one. Combining their geometric factors, bounding the remaining symmetric entries by \(2\), and counting at most four choices per step gives an omitted-trace bound
\[
\frac{2\,4^{\ell-1}2^{\ell-2}}
     {(1-t)g^\ell}\,
t^{N-2(\ell-1)}.
\]
For the three rows, these bounds were below \(10^{-22}\).

Finally, direct simultaneous reduction of **600 independent cyclic words of length \(3000\)**, using seed `6622026`, gave
\[
\text{mean}=0.115953333333,\qquad
\text{standard error}=0.000682613086.
\]
The discrepancy from \(D\) was \(-0.473\) standard errors. No sampled word had \(|\sigma|\ge3000\). The maximum observed number of update steps was \(889\).

**Resources and execution limitations.** The principal independent run took **1.98 seconds wall time**, with peak resident memory **62,341,120 bytes (59.45 MiB)**, well below 1.3 GB. The exact rational certificate took a further **0.328 seconds** and exited successfully.

The environment denied priority adjustment and part of the detailed timing-statistics collection; neither operation was retried. The original wrapped runs nevertheless printed their complete results. NumPy also emitted floating-point warnings during matrix multiplication. A separate scalar summation reproduced the \(N=40\) quadratic form exactly and gave eigenvector residual \(9.4\times10^{-16}\); the underlying warning cause remains unresolved. The exact rational trace certificates and direct-rule simulations do not depend on those matrix multiplications.

Retained working artifacts are `independent_checks.py`, `independent_checks.log`, `independent_checks.time`, `exact_trace_check.py`, `exact_trace_check.log`, and `author_check_density.log`. No answer file was written manually.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about a working note in English from which [AMR-2026-073](../papers/signed-cyclic-words-density/paper.md) is made. The note is not included, and the line numbers refer to it. Theorem 1, Lemma 2 and Lemma 3 and the numbers of Sections 1 to 6 are the same in the paper; Section 7 of the paper is new in its present form, and Section 8 lists the changes. The numbers u and v of the note are called κ₊ and κ₋ in the paper. The three clarifications of the wording are made. The program `check_density.py` was changed after the report. The files `explore1.txt` and `probe2.txt` of the author and the programs and logs of the review are not included. In the title the request number was replaced by the number of the report, and the names of two internal folders were removed; nothing else was changed. SHA-256 of the original report: `1a0165355147dd4ade72e3f129e74e7d06e73cf69113c4ff2cef5885e6bd582b`.
