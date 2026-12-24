**REQ-446 — Referee report on Theorem L″**

**Verdict: CORRECT after the minor completion of the convex-order argument supplied below.** The threshold \(N=n-1\ge300{,}000\) is valid. All ten numerical conditions have been independently certified by outward-rounded interval arithmetic at this threshold.

There is one repairable **GAP** in the wording of NOTE8, line 19: a sum-preserving operation cannot change a total mean strictly below \(N\) into \(N\). First padding the coefficients resolves this omission. It requires no change to the theorem, constants, or numerical conditions.

Consequently, for every connected simple undirected nonstar graph \(G\), every starting vertex \(v\), and every integer \(n>300{,}000\),
\[
T(G,v)<n(n-1)H_{n-1}.
\]

References below use:

- **N7:** `NOTE7.md`.
- **N8:** `NOTE8.md`.
- **N9:** `NOTE9.md`.

This was not a blind review. I read the notes and the previous REQ-443 report. The new interval certificate and independent graph checker import none of the author’s verification functions.

**1. Verdicts by step**

| Claim or step | Reference | Verdict |
|---|---|---|
| Lemma 1 and the bound \(b(u)\) | N7:19–27 | **CORRECT** |
| Lemma 2, including the shortest-path neighbourhood count | N7:29–31 | **CORRECT** |
| Lemma 3 and its uniform-state hypothesis | N7:33 | **CORRECT** |
| Lemma 4, fresh-clock comparisons, and monotonicity of \(K\) | N7:37–57 | **CORRECT** |
| Harris inequality and collection bounds (3.1), (3.2) | N7:61–69 | **CORRECT** |
| Cases I, II, and \(m=1\), with the revised cutpoints | N7:73–96; N8:11 | **CORRECT** at \(N_0=300{,}000\) |
| Lemma 5 | N8:13–15 | **CORRECT** |
| Reduction of each group to means \(cN,(1-c)N\) | N8:19 | **GAP**, repaired below by padding |
| Comparison with three exponentials of each mean | N8:19–21 | **CORRECT** after that completion |
| Residual-life argument and extension to every \(N\ge N_0\) | N8:23 | **CORRECT**; an explicit verification is supplied below |
| Ten finite numerical conditions | N8:25–27; N9:21 | **CORRECT**, independently interval-certified |
| Lemma 2 controls | N9:9–17 | **CORRECT**; reported results reproduced |
| Precision qualification for `dec8.py` | N9:21–22 | **CORRECT**: high precision alone is not an interval certificate |

No mathematical gap remains after the padding step and numerical certificate given here.

**2. PROVED — Lemma 5 and the convex-order comparison**

Let
\[
x_0,\ldots,x_j
\]
be an ordinary graph shortest path, chosen without observing the exponential passage times. Every subpath is shortest, so
\[
\operatorname{dist}_G(x_i,x_k)=|i-k|.
\]

For a fixed residue \(r\pmod3\), put
\[
I_r=\{i<j:i\equiv r\pmod3\}.
\]
Distinct selected vertices have graph distance at least three. Their closed neighbourhoods are therefore disjoint. If \(I_r\ne\varnothing\),
\[
\sum_{i\in I_r}(d(x_i)+1)\le n,
\qquad
\sum_{i\in I_r}d(x_i)\le n-|I_r|\le N.
\]
For an empty group the degree sum is zero. This proves Lemma 5.

The omission in N8:19 is in the sentence asserting that, from a total mean **at most** \(N\), “operations preserving the sum of two means” reach means \(cN,(1-c)N\). Such operations alone preserve the original total.

The following completes the argument. Normalize the coefficients of one group by \(N\), obtaining
\[
0\le a_i\le c,\qquad \sum_i a_i\le1,\qquad c=\frac35.
\]
Append independent exponential terms with nonnegative coefficients at most \(c\), whose coefficients total \(1-\sum_i a_i\). This only increases the sum, hence increases expectations of increasing test functions.

Now the coefficient sum is exactly one. For independent mean-one exponentials \(Z_1,Z_2\) and an independent remainder \(R\),
\[
F(a,b)=\mathbb E\phi(R+aZ_1+bZ_2)
\]
is convex and symmetric in \(a,b\). With \(a+b\) fixed, moving the pair farther apart cannot decrease \(F\). Move pairs until all but at most one coefficient are either zero or \(c\).

Because \(c=3/5\) and the total is one, the resulting nonzero coefficients are
\[
c,\quad1-c.
\]
Thus each group is dominated in increasing convex order by two independent exponentials with these means.

The original path variables in different groups are independent. Applying the comparison group by group therefore gives
\[
\mathbb E\phi(t_y/N)\le\mathbb E\phi(S),
\]
where
\[
S=X_1+X_2+X_3+Y_1+Y_2+Y_3,
\]
all six variables are independent, \(\mathbb EX_i=3/5\), and \(\mathbb EY_i=2/5\).

Taking \(\phi(z)=(z-x)^+\) and using
\[
\max_{y\ne v}t_y
\le Nx+\sum_{y\ne v}(t_y-Nx)^+
\]
proves
\[
\mathbb E\tau\le N[x+N\psi(x)],
\qquad
\psi(x)=\mathbb E(S-x)^+.
\]
No independence between different target vertices is needed.

**3. PROVED — explicit tail formulas and extension in \(N\)**

For the preceding \(S\), let \(P(x)=\Pr(S>x)\). Direct inversion of its Laplace transform gives
\[
\begin{aligned}
P(x)
={}&e^{-5x/3}\left(\frac{75}{2}x^2-225x+513\right)\\
&-e^{-5x/2}(25x^2+200x+512),
\end{aligned}
\]
and
\[
\begin{aligned}
\psi(x)
={}&e^{-5x/3}\left(\frac{45}{2}x^2-108x+243\right)\\
&-e^{-5x/2}(10x^2+88x+240).
\end{aligned}
\]

The certificate verifies the density’s Laplace-transform identity with exact rational polynomial arithmetic. Differentiation gives \(\psi'(x)=-P(x)\); the boundary values are \(P(0)=1\) and \(\psi(0)=3\).

These finite formulas provide an independent alternative to the author’s uniformization calculation. They also permit a direct proof of the required residual-life implication, without relying on a general increasing-hazard theorem.

Indeed,
\[
P(x)-\psi(x)
=e^{-5x/3}A(x)-e^{-5x/2}B(x),
\]
where
\[
A(x)=15x^2-117x+270,\qquad
B(x)=15x^2+112x+272.
\]
Both are positive for \(x\ge0\), and
\[
A'(x)B(x)-A(x)B'(x)
=3435x^2+60x-62064>0
\quad(x\ge5).
\]
Consequently,
\[
e^{5x/6}\frac{A(x)}{B(x)}
\]
increases for \(x\ge5\).

At \(x_0=12.47\), interval arithmetic certifies
\[
P(x_0)-\psi(x_0)>0.
\]
The same inequality therefore holds for every \(x\ge x_0\). Hence
\[
\psi'(x)=-P(x)\le-\psi(x),
\qquad
\psi(x_0+t)\le e^{-t}\psi(x_0).
\]

For \(N\ge N_0=300{,}000\), choose
\[
t=\log(N/N_0),\qquad x=x_0+t.
\]
Then
\[
x+N\psi(x)
\le x_0+N_0\psi(x_0)+t
<\log N_0+\gamma+t
=\log N+\gamma<H_N.
\]
Thus the strict Case III inequality persists for every \(N\ge N_0\).

**4. CERTIFIED NUMERICAL — all ten conditions at \(N_0=300{,}000\)**

The independent program `certificate.py` uses `mpmath.iv` with 60 decimal digits and exact rational inputs:
\[
N_0=300000,\qquad
\delta_1=\frac3{20},\qquad
\delta_2=\frac25,\qquad
x_0=\frac{1247}{100}.
\]

It uses the conservative rational bound
\[
\gamma>\frac{577215664}{10^9}.
\]
This bound is itself certified from
\[
\gamma>
H_{10000}-\log10000-\frac1{20000}.
\]
The latter inequality follows from the trapezoidal bound for the convex function \(1/t\), summed over successive unit intervals.

The following are **strict certified lower bounds** for the slacks. Conditions involving \(\gamma\) use the rational lower bound above.

| Condition | Certified slack greater than |
|---|---:|
| Case I, \(\beta=1+m\) | \(2.07145465\) |
| Case I, second branch, \(m=2\) | \(1.18797999\) |
| Case I, second branch, \(3\le m\le100\) | \(4.43122046\) |
| Case I, second branch, \(m>100\) | \(2.96190685\) |
| \(m=1,\ a<D/25\) | \(0.21877915\) |
| \(m=1,\ a\ge D/25\) | \(5962.28102344\) |
| Case II, every one of the 2,000 intervals | \(0.16187446\) |
| Case II, \(m/2\ge H_N\) | \(22486.38846224\) |
| Case III, main inequality | \(0.04216344\) |
| Case III, \(1-\psi(x_0)/P(x_0)\) | \(0.32314770\) |

For Case II, the intervals have exact endpoints
\[
p_i=\frac3{20}+\frac{i}{8000},
\qquad q_i=p_i+\frac1{8000}.
\]
Each certified slack is
\[
p_i\log N_0+\gamma_{\rm lower}
-\left[
4q_i+\frac1{N_0}
+(1-p_i)\left(1+\log(1-q_i+q_iK(N_0,q_iN_0))\right)
\right].
\]
The minimum occurs at index \(1999\), on \([0.399875,0.4]\).

The independently evaluated Case III quantities are approximately
\[
\begin{aligned}
P(12.47)&=3.332041455033716\times10^{-6},\\
\psi(12.47)&=2.255299891633176\times10^{-6},\\
1-\psi(12.47)/P(12.47)&=0.3231477092741165.
\end{aligned}
\]
The main slack is approximately \(0.04216345\), agreeing with N9.

Auxiliary interval checks also passed:

- The denominator defining \(K\), at the worst endpoint \(\delta=0.4\), is greater than \(8549\).
- \(H_N\le(N-1)/4\).
- \(N-u^*\ge2H_N\), using \(N-u^*\ge8N/15\).
- The constants \(1.91\) and \(1.83\) in the \(m=1\) argument satisfy their stated analytic bounds.

The program completed successfully with:
```text
ALL TEN CONDITIONS AND AUXILIARY CERTIFICATES PASSED
```

**5. PROVED — applicability of the inherited arguments**

The lower threshold does not invalidate the hypotheses used in N7.

For monotonicity, write
\[
d=1-\delta,\qquad e=1-2\delta,\qquad
A=1+\frac{2d}{e-1/N}.
\]
Then
\[
K=
\frac{d^4/e^3}
{e/A-(1+Ad/e)/N}.
\]
At fixed \(\delta\), increasing \(N\) decreases \(A\) and increases the denominator, so \(K\) decreases. At fixed \(N\), increasing \(\delta\) increases the numerator and decreases the denominator. Positivity at \(N_0,\delta=0.4\) therefore establishes positivity throughout the required domain.

These properties justify Case I’s endpoint bounds and Case II’s interval bounds and extension in \(N\). The small-\(a\), \(m=1\) slack increases with \(D\). The conservative large-\(a\) slack used by the programs,
\[
\frac D{50}-\frac{1.83\sqrt D}{50}
-3-\log D-\frac{50}{49}\frac{2D}{D-2},
\]
has positive derivative for \(D\ge299999\).

For Lemma 2, fix a shortest path to \(M=N(h)\):
\[
x_0=v,\ldots,x_j\in Z,\qquad x_{j+1}\in M.
\]
For \(i<j\), all neighbours of \(x_i\) lie in \(Z\). If \(x_j\) has \(k\) neighbours in \(M\), following this path and then allowing all \(k\) final transmissions gives expected time at most
\[
B=\sum_{i<j}d(x_i)+\frac{d(x_j)}k
\le\sum_{i\le j}(d_Z(x_i)+1)
\le3m.
\]
The last inequality counts closed neighbourhoods along a shortest path: each vertex of \(Z\) appears at most three times. The first recipient in \(M\) belongs to \(R_h\), so strong Markov and Lemma 1 give
\[
\mathbb E_vt_h\le B+\beta(h)\le3m+\beta(h).
\]

The revised regimes
\[
m=0,\quad m=1,\quad
2\le m\le0.15N,\quad
0.15N\le m\le0.4N,\quad
D\le0.6N
\]
cover all possibilities.

For \(m=0\), the diameter-two rate bound applies. Strictness for a nonstar follows by choosing an endpoint \(y\ne v\) of an edge between two nonhub vertices as the final vertex of an admissible occupation order. Its final occupation rate is at least \(2/N>1/N\). All other stages satisfy the diameter-two bound, and this order has positive probability. Thus strictness holds for every start.

**6. EXACT FINITE CHECKS and reproduced controls**

I reran the frozen `dec8.py`, `groups.py`, `lem2.py`, and `truth.py`. Their outputs matched the supplied output files exactly. I also reran the fixed-parameter `verify8.py` check at \(N_0=300000\), loading its N7 dependency from the frozen copy. It passed.

The reproduced Lemma 2 results are:

| Check | Instances | Violations | Equalities | Violations after multiplying RHS by \(0.99\) | By \(0.9\) |
|---|---:|---:|---:|---:|---:|
| (a) Expected time to \(N(w)\le B\) | 18,364 | 0 | 6,379 | 6,379 | 6,951 |
| (b) \(B\le3m_w\) | 18,364 | 0 | 0 | 0 | 0 |
| (c) \(\mathbb E_vt_w\le B+\beta(w)\) | 18,364 | 0 | 153 | 153 | 285 |

These cover all connected graph isomorphism classes on \(3\le n\le7\), and all indicated \(w,v\). They support N9’s precise conclusion: the controls detect changes in stages (a) and (c), while stage (b) retains substantial slack in this range.

Separately, `exact_checks.py` enumerates all **771 connected labelled graphs on \(2\le n\le5\)** and computes hitting-time expectations using exact rational arithmetic directly from
\[
a_y(S)=\sum_{\substack{x\in S\\x\sim y}}\frac1{d(x)}.
\]
It imports no author code.

| Independent check | Instances | Violations |
|---|---:|---:|
| Lemma 5, all shortest paths | 16,946 | 0 |
| Lemma 2 stage (a) | 6,454 | 0 |
| Lemma 2 stage (b) | 6,454 | 0 |
| Lemma 2 stage (c) | 6,454 | 0 |

The independent \(0.99\)-scaled controls produced 4,150 violations in (a) and 354 in (c). The mod-2 grouping control produced 240 violations.

A concrete mod-2 counterexample has vertices \(0,\ldots,4\), edges
\[
02,\ 03,\ 04,\ 12,\ 13,
\]
and shortest path \(1,2,0,4\). Its even-indexed source vertices have degree sum
\[
d(1)+d(0)=2+3=5>N=4.
\]

The author’s larger grouping check was also reproduced: 52,884 shortest paths, zero mod-3 violations, and 1,246 mod-2 violations.

**7. Scope and retained verification files**

**NUMERICAL:** The `dec8.py` controls were reproduced. At the specified parameters, \(N_0=250000\) and four groups fail the Case III condition; multiplying the designated constants by \(1.3\) fails four conditions. These are failures of those sufficient conditions.

**NUMERICAL:** The observation in N8:36 was reproduced: for \(3\le n\le7\), the computed maximum single-target expected hitting time is \(2N-1\). This does not prove the general upper bound.

**HEURISTIC / NOT INDEPENDENTLY CERTIFIED:** I did not repeat the threshold search yielding approximately \(263347\). It is not a certified optimal threshold. The estimate in N8:34 has no retained verification program and remains unaudited; neither assertion is needed for Theorem L″.

The working folder retains:
```text
certificate.py
certificate.out
exact_checks.py
exact_checks.out
verify8_fixed_rerun.out
dec8_rerun.out
groups_rerun.out
lem2_rerun.out
truth_rerun.out
```

All computations were light and single-threaded. No Lean run was performed. No novelty claim is made. The unresolved intermediate range and the distinction from the orderwise conjectures remain as stated in N8.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about working notes (`NOTE7.md`, `NOTE8.md`, `NOTE9.md`, not included) from which Section 7 of [AMR-2026-024](../papers/colonization-times/paper.md) was written. Theorem L″ of the report is Theorem 7.1 of the paper, and Lemma 5 of `NOTE8.md` is Lemma 7.6. The completion that the report supplies is in Section 7.8. The program `certificate.py` of the report is included as [`large_n_certificate.py`](../papers/colonization-times/programs/large_n_certificate.py); only the text at its beginning was changed. The other programs are not included. Names of internal folders and files and links to files on the reviewer's machine were removed or replaced; nothing else was changed. SHA-256 of the original report: `ee3396afa655f448b82267fe6346b8d42637c2bbcf81714c4ccb8ac0d722285b`.
