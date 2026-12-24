# Referee report on REQ-418

The periodic-word formula and the bound \(\mu _2\le 1.5268\) are **CORRECT**. The proposed counterexample to Fang’s Conjecture 5.5 is also **CORRECT after repair**: the supplied proof of Lemma C contains an incorrect generating-function factor and omits the required uniformity argument. Both are repaired below.

| Requested item | Verdict |
|---|---|
| 1. Periodic-word formula and infimum over periods | **CORRECT** |
| 2. Period-32 certificate for \(\mu _2\le1.5268\) | **CORRECT**, independently verified exactly |
| 3. Counterexample \(w=0010110110110100\) | **GAP in the supplied proof, fully repaired below** |
| 4. Prior-work review | **Incomplete:** searches found relevant antecedents but no earlier occurrence of these specific results; direct DataCite queries were blocked |

All line references below concern the frozen `NOTE.md`, unless another file is named. **PROVED** means supported by the arguments and exact certificate checks below. **NUMERICAL** labels finite comparisons or decimal displays. No heuristic assertion is needed for the three mathematical conclusions.

## 1. Periodic-word formula

### Verdict by step

| Location | Verdict | Finding |
|---|---|---|
| Lines 19–21: transfer matrices and \(F_{va}=A_aF_v\) | **CORRECT** | The residue-\(p\) coordinate correctly represents the initial position \(0\). |
| Line 26: subcritical upper bound | **CORRECT** | Strict subcriticality follows from the stated entrywise scaling inequality. |
| Line 27: converse bound | **CORRECT** | The positive-vector argument should be expanded as below. |
| Line 28: infimum over periodic words | **CORRECT** | A direct block argument suffices. |
| Line 30: finite invariant-set certificate | **CORRECT** | In the support-separated case, a convex combination of support-positive vertices is positive in every coordinate. |

### Complete argument

Let \(w\) be a nonempty word of length \(p\), and put
\[
g(w)=\lim_{m\to\infty}M(w^m)^{1/(pm)}.
\]
The limit exists because
\[
M(w^{m+n})\ge M(w^m)M(w^n),
\]
and \(M(w^m)\le2^{pm}\).

For \(0<x<1\), the recurrence for the last selected position gives exactly
\[
F_{va}(x)=A_a(x)F_v(x),\qquad F_\epsilon(x)=e_p.
\]

Write \(\widehat\rho(x)\) for the joint spectral radius of the family \(\{A_a(x)\}\). If \(0<x<y<1\), then
\[
A_a(y)\ge \frac yx A_a(x)
\]
entrywise, and consequently
\[
\widehat\rho(x)\le\frac xy\widehat\rho(y).
\]
The sublevel set defining \(x^*(w)\) is nonempty, since the matrices tend to zero as \(x\downarrow0\). It is bounded away from \(1\), since a present letter has a diagonal entry \(x^p/(1-x^p)\).

For \(x<x^*(w)\), choose \(y>x\) with \(\widehat\rho(y)\le1\). Then \(\widehat\rho(x)<1\), so all products \(A_v(x)\) are uniformly bounded. Hence
\[
\operatorname{occ}(w^m,v)
 \le x^{-pm}\sum_r F_v(x)_r
 \le C_xx^{-pm}
\]
uniformly in \(v,m\). Thus \(g(w)\le1/x^*(w)\).

Conversely, let \(\lambda>g(w)\) and \(x<1/\lambda\). There is a constant \(C\) such that
\[
M(w^m)\le C\lambda^{pm}.
\]
Partitioning possible last positions into blocks yields
\[
\sup_v\|F_v(x)\|_1
 \le 1+\sum_{m\ge1}x^{p(m-1)}M(w^m)<\infty.
\]
To pass from bounded \(A_ve_p\) to bounded matrices, define
\[
q=\sum_{a\text{ present in }w}A_a(x)e_p.
\]
Every coordinate of \(q\) is positive. Moreover,
\[
A_vq=\sum_a A_vA_ae_p
\]
is uniformly bounded, because every summand is \(F_{av}(x)\). Positivity of the matrices and of \(q\) therefore bounds every column of every \(A_v\). Thus \(\widehat\rho(x)\le1\), giving \(x\le x^*(w)\). Letting \(x\uparrow1/\lambda\) and then \(\lambda\downarrow g(w)\) proves
\[
\boxed{g(w)=1/x^*(w)}.
\]

For the second assertion, put
\[
a_n=\min_{|z|=n}M(z).
\]
Splitting an arbitrary word into two blocks shows \(a_{n+m}\ge a_na_m\), so \(a_n^{1/n}\to\mu_k\). Clearly \(g(w)\ge\mu_k\).

For a length-\(n\) word \(w\), any embedding of \(v\) in \(w^m\) determines the number of letters selected in each copy of \(w\). There are at most \((n+1)^m\) such vectors of lengths, and each contributes at most \(M(w)^m\). Therefore
\[
g(w)\le\bigl((n+1)M(w)\bigr)^{1/n}.
\]
Choose \(w\) attaining \(a_n\) and let \(n\to\infty\). This proves
\[
\boxed{\mu_k=\inf_{w\ne\epsilon}g(w)
      =\inf_{w\ne\epsilon}\frac1{x^*(w)}}.
\]

The periodic-infimum assertion should not be presented as an independently new contribution: it already follows from the block estimate in Bukh–Saatashvili, Proposition 3. Their Theorem 1 gives a sharper convergence bound. [Bukh–Saatashvili](https://arxiv.org/html/2509.22619v1)

## 2. Period-32 upper bound

**Verdict: CORRECT.**

I wrote `check_p32.py`, which neither imports nor executes `verify.py`. It expands the certificate vertices into all 32 coordinates and reconstructs the transfer matrix using integer numerators.

For
\[
T=\frac{152680}{100000}=1.5268,\qquad x=T^{-1},
\]
write
\[
D=152680^{32}-100000^{32},\qquad
Q_d=100000^d152680^{32-d}.
\]
Each certificate inequality is checked after multiplication by \(D\) and the coefficient scale \(10^{10}\). All decisions use integers.

The original certificate passed:

| Check | Result |
|---|---:|
| Vertices on the \(0\)-support | 774 |
| Vertices on the \(1\)-support | 766 |
| Total vertices | 1,540 |
| Required vertex/letter transitions | 3,080 |
| Active coordinate inequalities | 49,280 |
| Full-coordinate comparisons, including zero coordinates | 98,560 |

The checker also verifies nonnegativity, dimensions, coefficient sums, support positivity, and complete transition coverage.

Six broken controls were rejected:

| Mutation | Rejection |
|---|---|
| Change the claimed bound to \(1.5\) | Coordinate inequality fails |
| Delete one transition certificate | Missing transition |
| Replace one right-hand combination by zero | Coordinate inequality fails |
| Introduce a negative coefficient | Nonnegativity fails |
| Double one vertex coordinate | Coordinate inequality fails |
| Change the period word | Word identification fails |

The support-positive vertices provide a positive vector in the convex hull. Its downward closure is invariant under both matrices. It therefore bounds all products and all subsequence generating vectors. Consequently,
\[
\boxed{\mu_2\le1.5268}.
\]

The stated consequence \(L_2\le0.6106\) is also rigorous. I checked the integer inequality
\[
15268^{10000}<10000^{10000}2^{6106},
\]
which implies \(\log_2(1.5268)<0.6106\).

The floating-point estimate \(1.526498\) in line 45 is not required for this conclusion. I did not independently verify the other rows of the table, whose certificates were not included in this request.

## 3. Exact verification of the counterexample certificate

Let
\[
w=0010110110110100,\qquad
v_0=1011000,\qquad v_1=1101000.
\]
The word \(w\) is a palindrome. Both \(v_i\) are primitive, their cyclic classes are disjoint, and \(\operatorname{rev}(v_0)\) is a cyclic shift of \(v_1\).

### Independent implementation

I wrote `check55_independent.py`, using rational intervals with outward rounding to a grid of denominator \(10^{100}\). No acceptance decision uses floating-point arithmetic.

The principal difference from `verify55.py` is the treatment of eigenvectors. The new checker obtains their enclosures through **four normalized interval linear systems**, rather than Birkhoff contraction:

- the right and left Perron vectors of \(A_{v_0}\);
- the left and right Perron vectors of \(A_{v_1}\).

The omitted eigenvector equation is justified by the previously established Perron-root condition. Nonzero interval pivots certify the linear solves.

I had read the supplied note and verifiers before writing these programs. Thus this is an independent implementation and mathematical recheck, not a blind review. Neither supplied verifier was executed.

### Root and symmetry

The checker proves a strict Collatz–Wielandt bracket around
\[
c=\frac{\texttt{xnum}}{\texttt{S}},
\]
using endpoints enclosing \(c\pm10^{-55}\). The restricted matrix is positive and strictly increasing with \(x\), so the bracket contains exactly one root \(x_0\) of
\[
\rho(A_{v_0}(x_0))=1.
\]

A coarse rigorous consequence of the bracket is
\[
1.5419506982701873
 <\frac1{x_0}<
1.5419506982701874.
\]

The equality \(\rho(A_{v_1}(x_0))=1\) follows exactly from symmetry, as asserted in line 61. If \(J\) reverses positions, then \(JBJ=B^\mathsf T\) and \(JP_aJ=P_a\). Transposition and cyclic permutation of factors identify the relevant nonzero spectra. The reversal relation between \(v_0\) and \(v_1\) completes the argument.

### F1–F3 results

| Location | Verdict | Independent result |
|---|---|---|
| Line 64, F1 | **CORRECT** | 31 nonnegative functionals, 14 exact cycle edges, 48 contracting edges |
| Line 65, F2 | **CORRECT** | 196 inequalities cover every first exit, including both infinite tails |
| Line 66, F3 | **CORRECT** | \(r=0\) checked directly; an invariant positive cone handles all \(r\ge1\) |

For F1, the largest coefficient sum is exactly
\[
\theta_0=\frac{1099292869017}{1099511627776}
        <0.99981.
\]
**NUMERICAL display:** \(\theta_0\approx0.9998010400677231\).

For F2, the checker proves a uniform relative gap greater than
\[
0.002065>0.002.
\]
**NUMERICAL display:** the computed conservative gap is approximately \(0.002065879538025754\).

Seven broken controls were rejected: shifted root, missing dual edge, zero right-hand combination, negative coefficient, changed extra functional, changed cycle scale \(G\), and singular cone basis.

### Why F2 covers infinitely many nodes

This is a valid finite certificate, not a finite sample of an infinite claim.

Put
\[
M_i=A_{v_i}(x_0),\qquad z_0=A_0e_p.
\]
Choose an exact right Perron vector \(y_0\), supported positively on the eight zero positions. After computing \(M_0^4z_0\), choose \(c_0\) so that
\[
M_0^4z_0\le c_0y_0.
\]
Since \(M_0y_0=y_0\) and \(M_0\ge0\),
\[
M_0^rz_0\le c_0y_0\qquad(r\ge4).
\]
Thus the four individual states \(r=0,1,2,3\), together with one vector \(c_0y_0\), cover every possible \(r\).

For each of these five starting vectors \(z\), compute the first four \(v_1\)-blocks and choose \(c_1(z)\) with
\[
M_1^4z\le c_1(z)y_1.
\]
Again \(M_1y_1=y_1\), so this covers all subsequent \(v_1\)-blocks. Applying any partial block and then the wrong next letter preserves these componentwise bounds.

The prefix tree has exactly the structure used by the checker. The first letters of \(v_0,v_1\) agree and their second letters differ. Hence:

- on the \(v_0\) path, the alternative at phase \(1\) switches to \(v_1\);
- on the first \(v_1\) block, phases \(0,1\) are already covered by the common prefix and branch;
- after that switch, every wrong next letter exits the tree.

The initial letter \(1\) is checked separately. This accounts for all first exits of
\[
T=\operatorname{Pref}\{0v_0^rv_1^j:r,j\ge0\}.
\]
Because \(H\) is the maximum of nonnegative functionals, componentwise domination also dominates \(H\). The 196 strict inequalities therefore establish F2 for the entire infinite tree.

### Why F3 is valid for all \(r\)

Normalize \(\ell_0y_0=1\), and set
\[
S_0=\ell_0z_0,\qquad
\delta=S_0y_0-z_0,\qquad
R=M_0-y_0\ell_0.
\]
Then \(\ell_0\delta=0\), so
\[
R^r\delta=M_0^r\delta,
\qquad
s^*-a_r=\ell_1R^r\delta.
\]

In the supplied rational basis \(U\), the checker encloses
\[
N=U^{-1}RU,\qquad c=U^{-1}\delta,\qquad h=\ell_1U.
\]
After orienting the first basis vector, it verifies invariance of a cone
\[
c_0>0,\qquad |c_i|\le\gamma_i c_0.
\]
Specifically, it proves
\[
a=N_{00}-\sum_{j>0}|N_{0j}|\gamma_j>0,
\]
\[
|N_{i0}|+\sum_{j>0}|N_{ij}|\gamma_j\le\gamma_i a,
\]
and
\[
h_0-\sum_{j>0}|h_j|\gamma_j>0.
\]
The actual coordinate vector at \(r=1\) belongs to this cone. Therefore \(s^*-a_r>0\) for all \(r\ge1\); \(r=0\) is checked directly.

## 4. Lemmas A–C and repair of the counterexample proof

### Lemma A, lines 72–73: CORRECT

F1 bounds every dual transition by a nonnegative combination with coefficient sum at most \(1\), and every noncycle transition by one with sum at most \(\theta_0<1\).

Let \(q\) be primitive and outside the two cyclic classes. A segment of \(q^\infty\) of length \(|q|+7\) cannot occur in either \(v_i^\infty\): otherwise Fine–Wilf, followed by primitivity of both words, would identify their cyclic classes.

Thus every path of \(|q|+7\) letters in the dual expansion encounters a contracting edge. Reading order is reversed because \(A_q=A_{q_{|q|}}\cdots A_{q_1}\); the cyclic-class conclusion is unchanged. Consequently,
\[
\rho(A_q)\le
 \theta_0^{\,|q|/(|q|+7)}<1.
\]
The positive functional in \(D\) supplies the required norm bound.

### Lemma B, lines 75–78: CORRECT, with a clarification

The proof should explicitly choose a **whole number of appended \(v_1\)-blocks** after a first exit.

For a finite word \(u\), consider \(uv_1^\infty\). If this path first exits \(T\), append enough complete \(v_1\)-blocks to pass that exit. Since
\[
S_1(uv_1^j)=S_1(u)
\]
and F1 makes \(H\) nonincreasing under each appended letter, F2 gives
\[
S_1(u)<s^*.
\]

If the path never exits, it is \(0v_0^rv_1^\infty\) for some finite \(r\); the other infinite branch \(0v_0^\infty\) cannot have a \(v_1\)-periodic tail. Primitivity fixes the phase of the appended tail, giving \(S_1(u)=a_r<s^*\).

Finally \(a_r\to s^*\). Hence
\[
\boxed{\sup_{u\text{ finite}}S_1(u)=s^*,
       \quad\text{and the supremum is not attained}.}
\]

### Lemma C, lines 80–82: GAP, repairable

There are two issues.

First, line 82 claims that the generating function contains
\[
(1-t)^{-1}t^{-1}.
\]
The factor \(t^{-1}\) is **WRONG** under the stated conventions.

For example, take \(V=0\) and the proposed length-16 word \(w\). Then
\[
\operatorname{occ}(w^m,0)=8m.
\]
The correct generating function is \(8t/(1-t)^2\). The formula in line 82 instead gives \(8/(1-t)^2\), whose coefficient of \(t^1\) is \(16\), whereas the true count is \(8\).

Second, “a standard local limit theorem holds uniformly” does not by itself establish the maximization over all \(r\). The necessary uniform estimate and tails are supplied next.

### Corrected generating function

Let
\[
D(x)=\operatorname{diag}(x,x^2,\ldots,x^p),\qquad t=x^p,
\]
and
\[
\widetilde A_a(t)=D(x)^{-1}A_a(x)D(x).
\]
Then
\[
\widetilde A_a(t)[r,s]
 =\mathbf1[w_r=a]\frac{t^{\mathbf1[r\le s]}}{1-t}.
\]

For every finite word \(V\),
\[
\boxed{
\sum_{m\ge0}\operatorname{occ}(w^m,V)t^m
 =\frac1{1-t}\mathbf1^\mathsf T\widetilde A_V(t)e_p.
}
\tag{1}
\]
Indeed, with \(b_r=x^{p-r}/(1-t)\), the left side is \(bA_Ve_p\). The factors
\[
bD=\frac{t}{1-t}\mathbf1^\mathsf T,
\qquad D^{-1}e_p=t^{-1}e_p
\]
cancel the apparent extra \(t^{-1}\).

As an independent finite check, `check_transfer.py` compared (1) with direct subsequence-counting DP in **3,175 cases**: five periods, every binary pattern of length \(0\) through \(6\), and \(m=0\) through \(4\). All matched.

### Uniform local estimate

Put
\[
\tau=x_0^p,\qquad C(t)=\widetilde A_{v_1}(t).
\]
For fixed \(u,u'\), equation (1) gives
\[
F_r(t):=\sum_{m\ge0}\operatorname{occ}(w^m,uv_1^ru')t^m
 =\frac{\mathbf1^\mathsf T\widetilde A_{u'}(t)
 C(t)^r\widetilde A_u(t)e_p}{1-t}.
\tag{2}
\]

The restriction of \(C(\tau)\) to the zero positions is positive, with Perron root \(1\). The remaining eigenvalues of the full matrix include only additional zeros. Its Perron eigenvalue \(\lambda(t)\) is therefore simple and analytic near \(\tau\).

Define
\[
\nu=\left.\frac{d}{ds}\log\lambda(\tau e^s)\right|_{s=0},
\qquad
\sigma^2=\left.\frac{d^2}{ds^2}
                  \log\lambda(\tau e^s)\right|_{s=0}.
\]

Both required properties follow directly from the matrix form. Since \(v_1\) has seven letters,
\[
C(t)=\frac{P(t)}{(1-t)^7},
\]
where \(P(t)\) is a polynomial matrix with nonnegative coefficients. The function
\(\log\rho(P(\tau e^s))\) is convex: apply log-convexity to sums of entries of \(P(\tau e^s)^n\), then divide their logarithms by \(n\) and pass to the spectral-radius limit. Thus
\[
\nu>0,\qquad
\boxed{\sigma^2\ge\frac{7\tau}{(1-\tau)^2}>0.}
\tag{3}
\]

For \(0<|\theta|\le\pi\),
\[
|C(\tau e^{i\theta})|
 \le
 \left(\frac{1-\tau}{|1-\tau e^{i\theta}|}\right)^7C(\tau),
\tag{4}
\]
and the scalar multiplier is strictly less than \(1\). This establishes the required absence of other dominant points on the integration circle.

Near \(\theta=0\), analytic spectral decomposition gives
\[
F_r(\tau e^{i\theta})
 =a(\theta)\lambda(\tau e^{i\theta})^r+O(\eta^r),
\]
where \(\eta<1\),
\[
a(0)=S_1(u)E_1(u'),
\]
and
\[
\log\lambda(\tau e^{i\theta})
 =i\nu\theta-\frac{\sigma^2\theta^2}{2}+O(|\theta|^3).
\]
The identity for \(a(0)\) follows by transforming the Perron projection in (2) back to \(x\)-coordinates; the initial and terminal factors \(t\) cancel as in (1).

Fourier coefficient extraction, (4), and the substitution \(\theta=z/\sqrt r\) now give
\[
\begin{aligned}
\tau^m\operatorname{occ}(w^m,uv_1^ru')
={}&\frac{S_1(u)E_1(u')}{\sqrt{2\pi\sigma^2r}}
 \exp\!\left(-\frac{(m-\nu r)^2}{2\sigma^2r}\right)\\
&+o(r^{-1/2}),
\end{aligned}
\tag{5}
\]
**uniformly over all integer \(m\)** as \(r\to\infty\).

For completeness, the uniformity follows from an \(L^1\) estimate. After removing the phase \(e^{i\nu r\theta}\) and rescaling, the integrand converges in \(L^1\) to
\[
S_1(u)E_1(u')e^{-\sigma^2z^2/2}.
\]
The local part is dominated by a Gaussian; the spectral remainder and the part away from zero decay exponentially. The remaining Fourier factor has modulus \(1\) for every \(m\). Hence its coefficient error is bounded by the same \(L^1\) error independently of \(m\).

### Maximization over all \(r\)

Choose fixed \(t_-<\tau<t_+<1\), sufficiently close to \(\tau\). Then
\[
\lambda(t_-)<1<\lambda(t_+).
\]
Nonnegative coefficients and Perron bounds applied to (2) imply
\[
\tau^m\operatorname{occ}(w^m,uv_1^ru')
 \le C_\pm(\tau/t_\pm)^m\lambda(t_\pm)^r.
\tag{6}
\]
Consequently, for suitable \(0<a<b<\infty\), the ranges \(r<am\) and \(r>bm\) are exponentially negligible.

Inside \(am\le r\le bm\), (5) applies uniformly. Values with \(r/m\) bounded away from \(1/\nu\) contribute \(o(m^{-1/2})\). Near \(r/m=1/\nu\), its Gaussian factor is at most \(1\), while taking the nearest integer to \(m/\nu\) attains that factor asymptotically. Therefore
\[
\boxed{
\sqrt m\,\tau^m
 \max_{r\ge0}\operatorname{occ}(w^m,uv_1^ru')
 \longrightarrow
 \sqrt{\frac{\nu}{2\pi\sigma^2}}\,
 S_1(u)E_1(u').
}
\tag{7}
\]

This proves Lemma C with
\[
\kappa=\sqrt{\nu/(2\pi\sigma^2)}>0,
\]
independent of \(u,u'\). The conclusion is uniform over any fixed finite collection of endpoint pairs.

The last sentence of line 82, locating the exact maximizing integer at \(m/\nu+O(1)\), is stronger than needed and is not established by the supplied argument. Delete it; equation (7) supplies everything used later.

## 5. Theorem 3 after repair

**Verdict: PROVED.** For the specified \(w\),
\[
\forall v\ \forall B<\infty\ \exists m_0\
\forall m\ge m_0:
\]
no most frequent subsequence of \(w^m\) has the form
\[
uv^ru',\qquad |u|,|u'|\le B.
\]

Here is the completed argument corresponding to lines 86–89.

If \(v\ne\epsilon\), let \(q\) be its primitive root.

If \(q\) belongs to neither exceptional cyclic class, Lemma A and continuity allow \(x'>x_0\) with \(\rho(A_q(x'))<1\). For fixed endpoints, powers of \(A_v(x')\) are bounded, giving
\[
\operatorname{occ}(w^m,uv^ru')\le C(x')^{-pm}
\]
uniformly in \(r\). There are finitely many endpoints of length at most \(B\). On the other hand, Lemma C supplies
\[
M(w^m)\ge c\,x_0^{-pm}/\sqrt m.
\]
Thus all these candidates are eventually strictly inferior.

If \(q\) is a cyclic shift of \(v_1\), absorb the bounded partial period into the endpoints. The candidates are then contained in finitely many families
\[
Uv_1^RU'.
\]
Restricting \(R\) to a progression cannot increase their maxima, so (7) gives the upper leading constant
\[
\kappa\max_{(U,U')}S_1(U)E_1(U').
\]
Choose a pair attaining this finite maximum. Lemma B supplies a finite \(U^*\) with
\[
S_1(U^*)>S_1(U).
\]
Since \(E_1(U')>0\), equation (7) proves that the family
\[
U^*v_1^RU'
\]
has a strictly larger maximum for every sufficiently large \(m\). Hence none of the original candidates is most frequent.

If \(q\) is a cyclic shift of \(v_0\), reverse the candidate. Palindromicity of \(w^m\) preserves occurrence counts, and reversal sends this case to the preceding one.

Finally, if \(v=\epsilon\), all candidate lengths are bounded by \(2B\), so their frequencies grow polynomially in \(m\). The exponential lower bound again excludes them.

The observations in lines 57 and 93–102 about the apparent maximizing family remain **heuristic or finite numerical observations**. Identifying the true maximizers is unnecessary for this proof.

## 6. Published Conjecture 5.5

**Verdict: the journal and arXiv statements agree.**

The journal version is Fang, *Journal of Experimental Mathematics* **1**(2), 218–238 (2025), DOI \(10.56994/\mathrm{JXM}.001.002.002\). Conjecture 5.5 appears on printed page **236**, PDF page **21**. The decisive endpoint clause is:

> “with u and u′ of lengths bounded by |v|.”

In explicit mathematical form, the statement requires that for each fixed \(w\), one can choose a fixed \(v\) and a threshold \(m_0\), such that every \(m\ge m_0\) admits endpoints \(u,u'\) and an exponent \(r\) satisfying
\[
|u|,|u'|\le|v|,
\qquad
\operatorname{occ}(w^m,uv^ru')=M(w^m).
\]
The endpoints and exponent may vary with \(m\); the repeated word \(v\) is fixed. This agrees with arXiv v3, Conjecture 5.5 on page **18**. [Journal version, p. 236](https://jexpmath.org/index.php/jem/article/download/Vol-1Issue-2Paper-2/Vol-1Issue-2Paper-2/64885#page=21), [arXiv v3, p. 18](https://arxiv.org/pdf/2406.02971v3#page=18)

The journal PDF text was accessible and sufficient for this comparison. The screenshot request failed, so the comparison was text-based.

The repaired Theorem 3 contradicts this published statement, since it excludes even an arbitrary fixed endpoint bound \(B\).

## 7. Prior work, verification record, and remaining limitations

Searches were conducted on **2026-12-24 JST**. The final recorded verification checkpoint was **09:57:43 JST**.

### Findings

- **Periodic formulation:** Fang already studies periodic inputs and proves rationality for the generating function counting \(v^r\) inside \(w^m\). Bukh–Saatashvili’s block argument implies the infimum-over-periodic-words assertion. I found no inspected source stating this particular \(p\times p\) JSR threshold formula, but that does not establish novelty. [Fang](https://arxiv.org/abs/2406.02971), [Bukh–Saatashvili](https://arxiv.org/html/2509.22619v1)
- **Binary upper bound:** No inspected source supplied the bound \(1.5268\) or the stated period-32 certificate. The searches do not justify claiming a comprehensive best-known bound.
- **Conjecture 5.5:** No inspected source supplied an earlier resolution or this counterexample.
- **Distinct conjecture:** Romman’s public result concerns Fang’s **Conjecture 5.7**, the length of a maximizing subsequence. It does not resolve Conjecture 5.5. [Romman’s result](https://github.com/aliromman/math/pull/42)

### Search scope

The web and GitHub searches included:

- `2406.02971`, `2509.22619`;
- `"subword entropy"`, `"most frequent subsequences"`;
- combinations with `"spectral"`, `"joint spectral radius"`, `"upper bound"`, and `"Conjecture 5.5"`;
- `1.5268`;
- both exact witness words.

I inspected Fang’s repository and searched code/issues in `the-omega-institute/trureturing`, together with relevant pull-request searches in `lefttosolve2/open-math-agents`. General GitHub searches returned substantial unrelated material; their negative findings are correspondingly limited. [Fang’s repository](https://github.com/fwjmath/maxocc-subword)

**DataCite — BLOCKED:** direct metadata queries for `subword occurrences`, `Fang "5.5"`, and `"most frequent subsequences"` all failed with DNS-resolution errors. Search-engine queries restricted to DataCite did not produce useful records. A successful DataCite metadata search was **not** completed. Accordingly, line 109’s prior-work statement cannot be fully endorsed from this review, and no novelty claim is certified.

### Reproducibility

The working folder contains:

| File | Purpose |
|---|---|
| `check_p32.py` | Independent integer certificate checker and six broken controls |
| `check55_independent.py` | Independent rational interval checker and seven broken controls |
| `check_transfer.py` | Direct-DP comparison of the transfer generating function |
| `check_p32.log`, `check55.log`, `check_transfer.log` | Successful verification output |

All computations were serial and single-threaded. Each checker completed with exit code \(0\).

Frozen certificate SHA-256 identifiers:

```text
certs/p32.json
c07725f4e53d4d2c97caac1a452694b5cb426815066d63a1e9c2424d7fab21cb

cert55.json
a23f0ecdbd084ae656955ec1f34498f6e919c28a127565c555141d92c53d0a30
```

The required mathematical correction is to replace line 82 by the generating function and uniform asymptotic argument in Section 4. With that replacement, all three principal mathematical results are established.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about an earlier note (`NOTE.md`, not included), written before the text of [AMR-2026-021](../papers/most-frequent-subsequences/paper.md); its line numbers refer to that note. The counterexample, Theorem 3 of the report, is Theorem 5 of the paper; Lemmas A, B and C have the same names, and S₁, E₁ of the report are S, E of the paper. The proof of Lemma C in the paper is the repair given in Section 4 of the report, in a shorter form. The programs `check_p32.py`, `check55_independent.py` and `check_transfer.py` are included in [`codex_checks`](../papers/most-frequent-subsequences/codex_checks); only the path of the input file was changed, and the three logs are joined in `run.log`. The two certificates whose hashes are given at the end are `p32.json` and `cert55.json` there. The report above is unchanged. SHA-256 of the original report: `2a037ba7593a21115e4617cd104339885a54b53ce6b4a1ac3f2fb9705ac8333c`.
