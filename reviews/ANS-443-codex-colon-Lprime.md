**REQ-443 — Referee report**

**Verdict: CORRECT.** Theorem L′ holds with the stated threshold:
\[
N=n-1\ge1{,}500{,}000.
\]
For every connected nonstar graph on \(n\) vertices and every starting vertex \(v\),
\[
T(G,v)<n(n-1)H_{n-1}.
\]

The hand argument is sound. I supplied a rigorous interval certificate for the finite numerical inequalities, replacing reliance on double precision. No change to the theorem or threshold is required.

References below are to line numbers in `NOTE7.md`.

This was not a blind review: I read the frozen note before reconstructing the detailed arguments. The new graph-verification program was written from the occupation-set transition rates and imports none of the author’s programs.

**1. Verdicts by step**

| Claim or step | Lines | Verdict |
|---|---:|---|
| Exponential first-passage model, \(T=n\mathbb E\tau\), and initial-set monotonicity | 11 | **CORRECT** |
| Universal-vertex case and strictness for nonstars | 15 | **CORRECT** |
| Lemma 1 and its potential-function proof | 19–25 | **CORRECT** |
| The decreasing bound \(b(u)\) | 27 | **CORRECT** |
| Lemma 2: \(\mathbb E t_h\le3m+\beta(h)\) | 29–31 | **CORRECT** |
| Lemma 3: exponential moments from uniform expected hitting times | 33 | **CORRECT** |
| Lemma 4: initial passage through \(x_1\) | 43–47 | **CORRECT** |
| Lemma 4: suffix estimate and cases (A)/(B) | 49–55 | **CORRECT** |
| Monotonicity of \(K\) | 57 | **CORRECT** |
| Harris/FKG application and bounds (3.1), (3.2) | 61–69 | **CORRECT** |
| Case I, including the three subranges in the second branch | 73–77 | **CORRECT** |
| The \(m=1\) argument | 81–88 | **CORRECT** |
| Case II and interval endpoint choices | 92–96 | **CORRECT** |
| Case III: convex comparison, residual life, and extension in \(N\) | 100–104 | **CORRECT** |
| Finite inequalities at \(N_0=1{,}500{,}000\) | 108–116 | **CORRECT**, rigorously certified below |

There is no remaining **GAP** in the proof after supplying the interval certificate below.

**2. Lemmas 1–3**

**PROVED — Lemma 1.**

Suppress transmissions outside \(R_w\cup\{w\}\), retaining the original degrees in all rates. Remove initially occupied vertices outside this set. These changes can only delay occupation of \(w\).

Write \(m=m_w\), \(a=a_w\), and let \(r\ge1\) be the current number of occupied vertices in \(R_w\). Define
\[
V(r)=\max_{r\le s\le a}
\left(1+\frac ms+H_{s-1}-H_{r-1}\right).
\]
Then
\[
V(r)\ge\frac{r+m}{r},
\qquad
V(r)-V(r+1)\ge\frac1r\quad(r<a).
\]

For an occupied \(x\in R_w\), let \(o_x\) count its unoccupied neighbours in \(R_w\), and write
\[
d(x)=K_x+o_x.
\]
Such an \(x\) cannot be adjacent to a degree-one neighbour of \(w\). Its remaining neighbours comprise \(w\), at most \(r-1\) occupied vertices of \(R_w\), and at most \(m\) nonneighbours of \(w\). Hence
\[
K_x\le r+m.
\]

Set the potential equal to zero after \(w\) is occupied. Before absorption, its expected decrease per unit time is
\[
\sum_{x\text{ occupied}}
\frac{V(r)+o_x\bigl(V(r)-V(r+1)\bigr)}{d(x)}
\ge
\sum_x\frac{r+m+o_x}{r\,d(x)}
\ge1.
\]
At \(r=a\), the same calculation uses \(o_x=0\).

Backward induction over the occupation states therefore bounds the expected remaining time by \(V(r)\le V(1)\). Finally,
\[
V(1)=\max_{1\le s\le a}
\left(1+\frac ms+H_{s-1}\right).
\]
The successive difference is
\[
\frac1s\left(1-\frac m{s+1}\right),
\]
so the sequence decreases and then increases. Its maximum occurs at an endpoint:
\[
V(1)=1+\max\left(m,H_{a-1}+\frac ma\right).
\]
This proves Lemma 1.

For \(a\ge2\),
\[
H_{a-1}+\frac ma\le H_N+\frac m2,
\]
while \(a=1\) gives \(\beta=1+m\). Thus line 27 is also correct, and \(b(u)\) decreases with \(u\).

**PROVED — Lemma 2.**

For \(v\in Z\), choose an ordinary shortest path to \(M\):
\[
x_0=v,\ldots,x_j\in Z,\qquad x_{j+1}\in M.
\]
For \(i<j\), every neighbour of \(x_i\) lies in \(Z\). If \(x_j\) has \(k\ge1\) neighbours in \(M\), the waiting time for a transmission from \(x_j\) to any of them has mean
\[
\frac{d(x_j)}k
=\frac{d_Z(x_j)+k}{k}
\le d_Z(x_j)+1.
\]

A vertex of \(Z\) belongs to at most three of the closed neighbourhoods of \(x_0,\ldots,x_j\); otherwise the path would not be shortest. Consequently,
\[
\sum_{i=0}^j(d_Z(x_i)+1)\le3m.
\]
Following the path and then using any of the \(k\) final edges therefore reaches \(M\) in expected time at most \(3m\). Every possible final recipient lies in \(R_h\). Strong Markov and Lemma 1 give
\[
\mathbb E_vt_h\le3m+\beta(h).
\]
The other starting locations are immediate.

**PROVED — Lemma 3.**

Let \(t\) be the hitting time and suppose every accessible preabsorption state satisfies \(\mathbb E_St\le B\). The Markov property and induction give
\[
\mathbb E_St^i
=i\,\mathbb E_S\int_0^t
\mathbb E_{X_s}t^{i-1}\,ds
\le i!B^i.
\]
Therefore, for \(\lambda B<1\),
\[
\mathbb E_Se^{\lambda t}
\le\sum_{i\ge0}(\lambda B)^i
=\frac1{1-\lambda B}.
\]

The state families used later—states intersecting a specified \(R_w\), or states containing \(h\)—remain closed under the process until absorption. Thus the uniformity hypothesis is satisfied.

**3. Lemma 4, especially cases (A)/(B)**

**PROVED — the initial \(x_1\) estimate.**

All paths here must be **ordinary graph shortest paths**, chosen without observing passage times.

For an exponential \(E\) of mean at most \(D\), independent of \(Y\ge0\),
\[
\Pr(E+Y>s)\le e^{-s/D}\mathbb Ee^{Y/D}.
\]

If \(u_1\le(N+1)/2\), use \(W_{hx_1}\) as \(E\). The next edge contributes
\[
\frac D{D-u_1}
\le\frac{2D}{N-2m-1}=K_2.
\]

If \(u_1>(N+1)/2\), use the uniform hitting-time bound for \(x_1\), since \(h\in R_{x_1}\). Under
\[
H_N\le\frac{N-1}{4},
\]
line 27 gives \(b(u_1)\le(N+1)/2\). Lemma 3, followed by a fresh outgoing exponential from \(x_1\), gives the same factor \(K_2\).

**PROVED — the suffix factor \(\rho\).**

For \(i\ge3\), every neighbour of \(x_i\) belongs to \(Z\). Thus the source degrees in \(Q'\) are at most \(m-1\), and their sum is at most \(3m\). Since
\[
\frac{-\log(1-t)}t
\]
increases on \((0,1)\),
\[
\mathbb Ee^{Q'/D}
\le(1-m/D)^{-3}=\rho.
\]

**PROVED — case (A).**

Appending the outgoing edge from \(x_2\) gives
\[
\Pr(t_z>s)
\le
\rho K_2\frac D{D-u_2}e^{-s/D}.
\]

**PROVED — case (B).**

The common-neighbour count satisfies
\[
k\ge D+u_2-(N-1).
\]
Starting from any occupied set containing \(h\), reach one of these common neighbours using only transmissions from \(h\). This takes expected time at most \(D/k\). The recipient belongs to \(R_{x_2}\), so
\[
\mathbb E_St_{x_2}\le D/k+b(u_2)
\]
uniformly over all such states.

Lemma 3 bounds the exponential moment of \(t_{x_2}\). Restarting at \(x_2\), and using its outgoing edge as the distinguished exponential, gives
\[
\Pr(t_z>s)
\le
\frac{\rho}{1-(D/k+b(u_2))/D}e^{-s/D},
\]
provided the denominator is positive.

**PROVED — the split at \(u^*\).**

Put
\[
A=1+K_2,\qquad
u^*=m+\frac{D-m}{A}.
\]
Then
\[
D-u^*=\frac{K_2(D-m)}A.
\]

If \(u_2\le u^*\), case (A) is bounded by
\[
\rho\frac{AD}{D-m}\le K.
\]

If \(u_2>u^*\), then
\[
k>u^*-m,\qquad
D/k<\frac{AD}{D-m}=\kappa_0.
\]
Also, \(N-u^*\ge2H_N\) implies
\[
b(u_2)\le1+N-u^*.
\]
Consequently,
\[
D-D/k-b(u_2)
>
\frac{D-m}{A}-1-\kappa_0,
\]
which is precisely the positive denominator defining \(K\). Case (B) is therefore bounded by \(K\).

The needed auxiliary conditions hold throughout the stated range. Indeed, \(K_2\ge2\) gives
\[
u^*\le m+\frac{D-m}{3}=\frac{N+m}{3}\le0.48N,
\]
so \(N-u^*\ge0.52N\). The interval certificate verifies the harmonic-number condition and denominator positivity at the worst endpoint.

The independence in these comparisons is justified by **fresh clocks after stopping times**, as indicated at line 55. It does not require independence between a hitting time and all original preassigned suffix weights.

**4. Harris/FKG and the collection bounds**

**PROVED — the events have the correct common direction.**

For fixed \(s\),
\[
A_y(s)=\{\operatorname{dist}(h,y)\le s\}
\]
is decreasing in every directed-edge weight \(W_{xy}\). Hence the events are positively associated under the independent product distribution:
\[
\Pr\left(\bigcap_y A_y(s)\right)
\ge\prod_y\Pr(A_y(s)).
\]
Equivalently, reverse the order on every coordinate and apply Harris to increasing events. The continuous product-measure version is stated in [Bishop–Peres, Lemma 6.11.1](https://www.math.stonybrook.edu/~bishop/fractalbook.pdf#page=197).

For completeness, this also follows directly by induction on the independent coordinates: in one dimension, two functions with the same monotonicity have nonnegative covariance; conditioning preserves their monotonicity.

Writing \(y=e^{-s/D}\), the resulting bound is
\[
\Pr(\tau_h\le s)
\ge(1-y)^D(1-Ky)_+^m.
\]
Using
\[
1-(1-Ky)_+^m\le mKy
\]
and integrating yields the slightly stronger estimate
\[
\mathbb E\tau_h
\le DH_D+\frac{mKD}{D+1}
\le DH_D+mK.
\]
Thus (3.1) is correct. Clipping \(1-Ky\) at zero is the appropriate interpretation when it is negative.

The union bound gives
\[
\Pr(\tau_h>s)\le
\min\{1,(D+mK)e^{-s/D}\},
\]
whose integral is (3.2).

Finally, strong Markov and initial-set monotonicity justify
\[
\mathbb E\tau\le\mathbb Et_h+\mathbb E\tau_h.
\]

**5. Cases I, II, and \(m=1\)**

**PROVED — Case I.**

When \(\beta(h)=1+m\), the required comparison follows from
\[
H_D>K+3+\frac1m,
\]
so \(H_D>K+3.5\) suffices for \(m\ge2\).

In the other branch, \(a\ge2\) and
\[
\beta(h)\le1+H_{D-1}+m/2.
\]
The sufficient condition at line 75 follows:
\[
H_D>\frac{(K+2.5)m+1}{m-1}.
\]

The numerical subdivisions are valid:

- \(m=2\): use \(K(N,2)\).
- \(3\le m\le100\): use \(K(N,100)\), \(m/(m-1)\le3/2\), and \(1/(m-1)\le1/2\).
- \(m>100\): use \(K(N,0.19N)\), \(m/(m-1)\le1.01\), and \(1/(m-1)\le0.01\).

Using \(\log(N-100)+\gamma\) in the first two subranges is conservative.

**PROVED — \(m=1\).**

Here
\[
\beta(h)=1+H_a,\qquad \mathbb Et_h\le2+H_a.
\]
The small-\(a\) comparison at line 83 follows immediately from (3.1).

For large \(a\), an \(R_h\)-vertex with no other \(R_h\)-vertex in its component of \(G-h\) must share its component with \(z\). There is at most one such vertex. The remaining set is large enough to choose
\[
g=\lceil D/50\rceil.
\]

For each selected \(y\), choose an alternative route starting with \(h\to x_1\), where \(x_1\ne y\), and having at most \(z\) as an intermediate vertex thereafter. Its edge variables are disjoint from \(W_{hy}\). The two-route estimate is therefore
\[
\Pr(t_y>s)
\le e^{-2x}(1+x+x^2/2),\qquad x=s/D.
\]
Harris and integration give line 86.

The analytic constants at line 88 are valid. The maximum of
\[
e^{-x/2}(1+x+x^2/2)
\]
occurs at \(x=1+\sqrt3\) and is strictly below \(1.91\). Also,
\[
B(3/2,k+1)\le\Gamma(3/2)(k+1)^{-3/2}.
\]
Together with \(D-g+1\ge49D/50\), these bound the integral contribution by
\[
\frac{g}{\sqrt D}\,
1.91\,\frac{\sqrt\pi}{2}\left(\frac{50}{49}\right)^{3/2}
<\frac{1.83g}{\sqrt D}.
\]
Both numerical constant comparisons were interval-certified.

The final sufficient condition is conservative and passes by a large margin.

**PROVED — Case II.**

Since \(m/2\ge H_N\), Lemmas 1 and 2 give
\[
\mathbb Et_h\le4m+1.
\]
Substitution in (3.2) gives exactly the sufficient inequality at line 94.

For a subinterval \([p,q]\), the implemented upper bound is
\[
4q+\frac1{N_0}
+(1-p)\left[1+\log\bigl(1-q+qK(N_0,qN_0)\bigr)\right].
\]
The lower bound for the right-hand side is \(p\log N_0+\gamma\). These endpoint choices are correct.

**6. Monotonicity and extension to all \(N\ge N_0\)**

**PROVED — monotonicity of \(K\).**

Set
\[
d=1-\delta,\quad e=1-2\delta,\quad
A=1+\frac{2d}{e-1/N}.
\]
Then
\[
K=
\frac{d^4/e^3}
{e/A-(1+Ad/e)/N}.
\]

At fixed \(\delta\), increasing \(N\) decreases \(A\), increases the denominator, and leaves the numerator fixed. Thus \(K\) decreases.

At fixed \(N\), increasing \(\delta\):

- increases \(A\) and \(d/e\);
- decreases \(e/A\);
- increases \(d^4/e^3\), since
  \[
  \frac{d}{d\delta}\log(d^4/e^3)
  =-\frac4d+\frac6e>0.
  \]

Thus \(K\) increases wherever its denominator is positive. Positivity at \(N_0,\delta=0.44\), verified below, establishes positivity over the entire required domain.

Moreover, \(K>1\), so \(1-\delta+\delta K\) increases with \(\delta\).

These facts justify the extensions in Cases I and II. For fixed small \(m\), increasing \(N\) also decreases \(\delta=m/N\), so \(K(N,m)\) decreases.

For \(m=1\), \(K_2=2D/(D-2)\) decreases with \(D\), and the logarithmic small-\(a\) slack increases. The conservative large-\(a\) slack used by `verify.py`,
\[
\frac D{50}-\frac{1.83\sqrt D}{50}
-3-\log D-\frac{50}{49}\frac{2D}{D-2},
\]
has positive derivative throughout \(D\ge1{,}499{,}999\). The auxiliary linear-versus-logarithmic inequalities likewise persist.

**PROVED — Case III convex comparison.**

The shortest-path source-degree sum is at most \(3N\), and every source degree is at most \(cN\), where
\[
c=\frac{14}{25}.
\]
The convex coefficient-transfer argument therefore bounds each \(t_y/N\), in increasing convex order, by five independent exponentials of mean \(c\) and one of mean
\[
r=3-5c=\frac15.
\]

The latter exponential is dominated in convex order by a variable that is zero with probability \(1-p\) and exponential of mean \(c\) with probability \(p\), where
\[
p=\frac rc=\frac5{14}.
\]
Indeed, their means agree, and for every \(x\ge0\),
\[
r e^{-x/r}\le pc\,e^{-x/c}.
\]
These are their stop-loss expectations.

Consequently,
\[
\mathbb E\tau\le N[x+N\psi(x)]
\]
with exactly the \(\psi\) printed in the note.

**PROVED — the residual-life argument at line 104.**

Let
\[
R_k(x)=
\frac{\mathbb E(cG_k-x)^+}{\Pr(cG_k>x)}.
\]
The Erlang hazard increases with \(x\), so \(R_k(x)\) decreases with \(x\). The hazards decrease with the shape \(k\), so \(R_k(x)\) increases with \(k\).

These properties can be verified directly. With \(z=x/c\) and
\[
S_j(z)=\sum_{i=0}^j z^i/i!,
\]
the hazard is
\[
h_k(x)=\frac1c\,\frac{z^{k-1}}{(k-1)!\,S_{k-1}(z)}.
\]
Its reciprocal decreases with \(z\), proving increasing hazard. Also,
\[
(z/k)S_{k-1}(z)\le S_k(z),
\]
which gives \(h_{k+1}(x)\le h_k(x)\). Integrating conditional survival probabilities gives the stated residual-life orders.

Therefore, once \(R_6(x_0)<1\), both components satisfy
\[
\mathbb E(cG_k-x)^+\le\Pr(cG_k>x)
\quad(k=5,6,\ x\ge x_0).
\]
Applying this componentwise,
\[
\psi'(x)\le-\psi(x),
\qquad
\psi(x_0+t)\le e^{-t}\psi(x_0).
\]

Take
\[
x_0=14,\qquad t=\log(N/N_0).
\]
Then
\[
x_0+t+N\psi(x_0+t)
\le x_0+N_0\psi(x_0)+t
<\log N+\gamma.
\]
This proves the extension to every \(N\ge N_0\). The strict numerical margin is preserved.

**7. Rigorous numerical certificate**

**CERTIFIED NUMERICAL — exact rational inputs and outward-rounded interval arithmetic.**

I wrote `interval_certificate.py` using `mpmath.iv` at 60 decimal digits. It evaluates all 2,000 Case II intervals with exact rational endpoints.

The calculation does not rely on a stored decimal approximation to \(\gamma\). It first certifies
\[
H_{10000}-\log10000-\frac1{10000}>\frac{577}{1000}.
\]
Since the expression on the left is below \(\gamma\), all subsequent comparisons may safely use
\[
\gamma>\frac{577}{1000}.
\]

The following are **strict certified lower bounds**, rounded down:

| Condition | Certified slack greater than |
|---|---:|
| Case I, first branch | \(0.561\) |
| Case I, second branch, \(m=2\) | \(2.797\) |
| Case I, second branch, \(3\le m\le100\) | \(6.046\) |
| Case I, second branch, \(m>100\) | \(1.421\) |
| \(m=1,\ a<D/25\) | \(0.218\) |
| \(m=1,\ a\ge D/25\) | \(29935\) |
| Case II, every one of the 2,000 intervals | \(0.210\) |
| Case III, main inequality | \(0.116\) |
| Case III, \(1-R_6(14)\) | \(0.314\) |

The smallest Case II slack occurs in the final interval; its value is approximately \(0.2109758913\) using the conservative lower bound on \(\gamma\).

For Case III,
\[
c=\frac{14}{25},\qquad p=\frac5{14},\qquad x_0/c=25.
\]
The program uses the positive-coefficient formula
\[
\mathbb E(cG_k-x_0)^+
=
c e^{-25}\sum_{j=0}^{k-1}(k-j)\frac{25^j}{j!}.
\]
It obtains
\[
\psi(14)\approx4.546195277622864\times10^{-7},
\]
and rigorously certifies
\[
\log N_0+\frac{577}{1000}-14-N_0\psi(14)>0.116.
\]

It also certifies the denominator of \(K\) at the worst endpoint:
\[
\frac{D-m}{1+K_2}-1-\kappa_0>17370
\quad(N=N_0,\ \delta=0.44).
\]

All assertions completed successfully:
```text
ALL INTERVAL CERTIFICATES PASSED
```

**8. Program rerun and independent finite checks**

**NUMERICAL — requested rerun.**

I ran the frozen `verify.py` **once**, with numerical-library thread limits set to one. It exited successfully and reproduced the frozen output, including:
```text
III            margin 0.11626
III:MRL<=1     margin 0.31460
N0 1500000.0 -> True
control: constants x1.3 at 1.5e6 -> False ; N0=5e5 -> False
```
It also reproduced the approximate passing threshold \(1{,}044{,}171\). That number remains a numerical result for the implementation’s tested parameter choices and \(x\)-grid, rather than a certified optimal threshold.

**EXACT FINITE CHECK — independent occupation-state calculation.**

`exact_small_graphs.py` enumerates every connected labelled simple graph on \(2\le n\le5\). It computes hitting-time expectations and the relevant exponential moments using rational arithmetic directly from
\[
a_y(S)=\sum_{\substack{x\in S\\x\sim y}}\frac1{d(x)}.
\]

| Check | Instances | Violations |
|---|---:|---:|
| Connected graphs | 771 | — |
| Lemma 1 | 42,576 | 0 |
| Lemma 2 | 18,794 | 0 |
| Lemma 3 combined with Lemma 1 | 85,152 | 0 |
| Lemma 4(B), uniform mean-time bound | 41,228 | 0 |

For the exponential-moment checks, \(\lambda\beta\) was \(3/10\) or \(7/10\). These finite checks support the arguments; the proofs above establish the unrestricted statements.

The files retained in the assigned working folder are:
```text
interval_certificate.py
interval_certificate.out
exact_small_graphs.py
exact_small_graphs.out
```

I did not rerun `lem.py` or its reported enumeration through seven vertices, and did not independently repeat the earlier exhaustive claim through eight vertices. No Lean run or heavy computation was performed.

**9. Conclusion and scope**

**PROVED.** The regimes \(m=0\), \(m=1\), \(2\le m\le0.19N\), \(0.19N\le m\le0.44N\), and \(D\le0.56N\) cover all possibilities.

For \(m=0\), the previously checked diameter-two rate bound applies. For a nonstar with a universal vertex, an admissible order ending at a suitable degree-at-least-two vertex has a strictly improved final rate, giving strictness for every start. Every remaining regime has a strict comparison established above.

Thus the star is the unique connected graph maximizing expected colonization time for every integer
\[
n>1{,}500{,}000.
\]
This proves the expected-time statement; it does not establish the orderwise conjectures or resolve the intermediate vertex range.

Last clock reading: **2026-12-24 10:32:56 JST**.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a working note (`NOTE7.md`, not included) from which most of Section 7 of [AMR-2026-024](../papers/colonization-times/paper.md) was written. Theorem L′ of the report, for more than 1,500,000 vertices, is contained in Theorem 7.1 of the paper, for more than 300,000 vertices; see ANS-446. The programs written for the review are not included. Names of internal folders and files and links to files on the reviewer's machine were removed or replaced; nothing else was changed. SHA-256 of the original report: `a6cccad6c72d5157cb52cdb7670ef7df38daf8df0f95016879e54dc9ad751221`.
