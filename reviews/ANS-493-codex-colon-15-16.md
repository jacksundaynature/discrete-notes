**REQ-493 — Referee report**

**Verdict: Lemma 15.1, Proposition 15.2, and Theorem 16.1 are PROVED.** The claim-counting argument, the classification in Lemma 16.3, and all four cases in §4 are correct. There is no substantive proof gap. Two minor wording corrections are identified below.

Throughout this report, the “\(n_i=0\) case” means
\[
n_1=\cdots=n_{m-1}=0,\qquad n_m=c_m.
\]
The last core’s leaves remain available when that core is occupied.

References use the line numbers of the frozen files.

| Claim or step | Reference | Verdict |
|---|---|---|
| Lemma 15.1 | `NOTE15.md:8–9` | **CORRECT / PROVED** |
| Proposition 15.2 | `NOTE15.md:15–25` | **CORRECT / PROVED** |
| Reduction to (1)–(3) | `NOTE16.md:12–18,69–70` | **CORRECT** |
| Lemma 16.2 | `NOTE16.md:20–21` | **CORRECT / PROVED** |
| Number and size of received claims | `NOTE16.md:30–34` | **CORRECT** |
| Exhaustiveness of Q0, A, B; Lemma 16.3 | `NOTE16.md:25–28,43–53` | **CORRECT / PROVED** |
| Lemma 16.4 | `NOTE16.md:57–65` | **CORRECT / PROVED** |
| Product-ratio estimate | `NOTE16.md:74–76` | **CORRECT** |
| Cases I–III | `NOTE16.md:78–84` | **CORRECT** |
| Case IV, including \(k=2\) | `NOTE16.md:86–89` | **CORRECT** |
| Theorem 16.1 | `NOTE16.md:6–8,67–89` | **CORRECT / PROVED** |
| Remaining general case with early leftover leaves | `NOTE16.md:4,97–99` | **CORRECT as an unresolved general case** |

**1. Lemma 15.1.** For every \(J\) of size \(j\),
\[
\sum_{k\in J}\log\frac{x}{A_k}
\le \sum_k\log^+\frac{x}{A_k}.
\]
Under the stated hypothesis, substituting \(x=j/N\) gives
\[
j\log(j/N)-\log\prod_{k\in J}A_k
\le j\log j-\log j!,
\]
and hence
\[
\prod_{k\in J}A_k\ge \frac{j!}{N^j}.
\]
This proves the stated order-free sufficient criterion. It does not assert necessity.

**2. Proposition 15.2.** Deriving rates directly from the occupied set, when the first \(e\) cores are occupied,
\[
A=(m-e)\sum_{q\le e}\frac1{d_q}
  +\sum_{q\le e}\frac{r_q}{d_q}
=u_e+\sum_{q\le e}\frac{r_q}{d_q}.
\]
Occupied leaves contribute zero because their core neighbours are occupied.

There are three disjoint classes of stages:

- At the birth of core \(e+1\), using \(r_q\ge n_q\) gives the first sum in \(B\).
- At an early leaf birth at core \(i\), with \(r>n_i\), the number of occupied cores satisfies \(i\le e<m\). Therefore
  \[
  A\ge \frac r{d_i}
     +u_e+\sum_{\substack{q\le e\\q\ne i}}\frac{n_q}{d_q}
  \ge \frac r{d_i}+U_i.
  \]
- After core completion, \(A=\sum r_q/d_q\). Consider adjacent leaf births at cores \(i,q\). If \(d_i>d_q\), exchanging “\(i\), then \(q\)” for “\(q\), then \(i\)” changes only the intervening rate, from
  \[
  A-\frac1{d_i}\quad\text{to}\quad A-\frac1{d_q},
  \]
  decreasing it. Since \(\phi\) is decreasing, the exchange cannot decrease the total cost.

Repeated exchanges therefore maximize the final-phase cost by exhausting leaves in nondecreasing degree order. Its rates are exactly \(r/d_i+Z_i\). Ties cause no difficulty.

These three classes contain
\[
(m-1)+\sum_{i<m}(c_i-n_i)+\sum_i n_i=N
\]
stages, so none are omitted.

The initial-leaf reduction at line 25 is also correct: an admissible order starting at a leaf must next occupy its core neighbour. Swapping those two vertices preserves the first rate \(1\) and every subsequent occupied set.

**3. The reduction in Theorem 16.1.** With \(n_i=0\) for \(i<m\), Proposition 15.2 becomes
\[
B=\sum_{e<m}\phi(u_e)
 +\sum_{q<m}\sum_{r=1}^{c_q}\phi((a_q+r)/d_q)
 +\sum_{r=1}^{c_m}\phi(r/d_m).
\]
The final sum is at most \(g(y)\), where \(y=xd_m\). Also
\[
j-y=x\sum_{q<m}c_q.
\]
Consequently, proving (1) indeed proves \(B\le g(j)\), which is the criterion of Lemma 15.1.

The function \(g\) is locally absolutely continuous and satisfies
\[
g'(t)=\frac{\lfloor t\rfloor}{t}
\quad\text{almost everywhere}.
\]
Thus
\[
R(y,j)=(j-y)-(g(j)-g(y))
      =\int_y^j\frac{\{t\}}t\,dt.
\]
Because \(0\le\{t\}/t\le1\), equation (2) follows.

For Q0 cores, \(\mathrm{net}_q=xc_q\). Summing these contributions into \(Z\), equation (2) justifies replacing \(y\) by \(y'=y+Z\). Hence (3) is sufficient. The case \(k=0\) gives \(y'=j\) and is settled immediately.

**4. Claim charging and Lemma 16.3.** The counting argument at line 34 is valid, including the real-valued bound \(a_q-1\).

A positive claim from \(i\) to \(q\) implies
\[
d_i<xd_q\le d_q.
\]
Since \(d_i\ge M\), this also implies \(\mu_q>1\). Its amount is at most
\[
x-\frac{M}{d_q}
=x(1-1/\mu_q)\le x\log\mu_q\le\log\mu_q.
\]

Fix a receiving core \(q\), and let \(F\) count claimants \(i\le e_q\). Each satisfies \(d_q/d_i>1\), and the summand for \(q\) itself is \(1\). Therefore
\[
a_q=b_q\sum_{s\le e_q}\frac{d_q}{d_s}
\ge b_q(1+F)\ge b_q+F.
\]
There are at most \(b_q-1\) possible claimants with \(i>e_q\). Thus the total number of received claims is at most
\[
F+b_q-1\le a_q-1.
\]
In fact, this counting proof does not require the qualification \(a_q<xd_q\); it proves the bound generally. The separate bound \(M-1\) is immediate.

The Q0/A/B classification is exhaustive and disjoint:

- If \(a\ge xd\), the core is Q0 when \(\mu\le1\), and A when \(\mu>1\).
- If \(a<xd\), it is B when \(a<M\), and A when \(a\ge M\).

In the latter A case, \(xd>a\ge M\), so again \(\mu>1\). No boundary case is missing.

The midpoint integral estimate at lines 36–38 is correct. Convexity gives
\[
\sum_{r=1}^{c}\phi((a+r)/d)
\le d\int_{(a+1/2)/d}^{\infty}\phi(v)\,dv,
\]
and concavity of the logarithm gives the stated correction involving
\[
\kappa(a)=\frac12\log\!\left(1+\frac1{4a}\right).
\]

For B cores, adding outgoing claims yields
\[
a-xM+\text{outgoing claims}
\ge\max(1-x,a-xM).
\]
Combining this with the received-claim bounds proves the three estimates used in Lemma 16.3:

- For B with \(\mu>1\),
  \[
  \mathrm{net}\ge
  1-x+\frac12\log\mu
  +(a-\tfrac12)\log(M/a)-\kappa(a).
  \]
  The last two terms form a concave function on \([1,M]\). At \(a=1\) their value is \(\tfrac12\log(4M/5)>0\), and at \(a=M\) it is \(-\kappa(M)\). The claimed bound follows.
- For B with \(\mu\le1\), no claims are received, and
  \[
  \mathrm{net}\ge1-x+(a-1)\log(xd/a)\ge1-x.
  \]
- For A with \(a<xd\), the inequalities
  \[
  a-M\ge M\log(a/M),\qquad \kappa(a)\le\kappa(M)
  \]
  give
  \[
  \mathrm{net}\ge M(1-x)+\frac12\log\mu-\kappa(M).
  \]
  For A with \(a\ge xd\), both costs vanish, and
  \[
  \mathrm{net}\ge
  M(1-x)+M(\mu-1)-(M-1)(1-1/\mu)
  \ge M(1-x)+\log\mu.
  \]

For Q0, costs and received claims vanish, proving part (i). This completes Lemma 16.3.

**5. Lemmas 16.2 and 16.4.** Both are correct.

For Lemma 16.2, Stirling’s bounds give
\[
g(j)\ge j-\tfrac12\log(2\pi j)-\frac1{12j}.
\]
Writing \(k=\lfloor y\rfloor\ge1\), the correction to the corresponding expression at \(y\) is at most
\[
\frac1{8k}-\frac1{12k+1}
=\frac{4k+1}{8k(12k+1)}
\le\frac{5}{104k}<\frac{0.0481}{k}.
\]
For \(0<y<1\), \(g(y)=0\), and
\[
\tfrac12\log(2\pi y)-y
\le\tfrac12\log\pi-\tfrac12<0.0724.
\]
These prove both asserted bounds.

In Lemma 16.4, for a B core put \(v=xd/a>1\). Received claims cost at most \(0.21(a-1)\log v\). Thus
\[
\mathrm{net}\ge
\max(1-x,a-xM)+\frac a2\log v-0.1116.
\]
For
\[
t=(a-xM-(1-x))^+,
\]
the stated estimate
\[
\frac12\log(1+xc)
\le \frac12\log2+t+\frac a2\log v
\]
is valid. Its Bernoulli step applies because \(a\ge1\). The remaining constant inequality has positive margin.

For A cores,
\[
1+xc\le(1+M)\mu,
\]
so Lemma 16.3 gives the asserted estimate after checking
\[
M(1-x)-\tfrac12\log(1+M)-\kappa(M)
\ge0.4735-x.
\]
The difference decreases with \(x\le0.21\) and increases with \(M\ge2\); the endpoint \(x=0.21,M=2\) is positive.

**6. The four cases in §4.** The product-ratio estimate (5) is correct. Indeed,
\[
P=\frac{\prod_{q\in K}(1+c_q/M)}
        {1+\sum_{q\in K}c_q/d'}
\]
is nondecreasing in each \(c_q\) and in \(d'\). For a coordinate \(c_q\),
\[
\frac{\partial\log P}{\partial c_q}
=\frac1{M+c_q}-\frac1{d'+\sum_Kc_q}\ge0.
\]
If two heavy cores lie in \(K\), retain only their minimum allowed leaf counts and set \(d'=M\). If only one lies in \(K\), another heavy core forces \(d'\ge2M+1\). Both reductions give
\[
P\ge\frac{(2M+1)^2}{M(3M+2)}.
\]
The subsequent bound on \(s(M)\) follows from \(\log(1+t)\le t\) and \(\log(1+t)\ge t/(1+t)\), with the displayed constants certified below.

For **Case I**, every heavy core among the first \(m-1\) belongs to \(K\). Consequently
\[
\sum_K\mathrm{net}_q
\ge\tfrac12\log(j/y')+s(M).
\]
The bounds on \(j\) and \(\lfloor y'\rfloor\) are valid. For \(M\ge4\), the needed inequality is
\[
0.0188+\frac1{6(M+1)}
-\frac{0.1443}{M}-\frac1{6(3M+2)}\ge0.
\]
At \(M=4\), its value is
\[
0.00415357142857\ldots.
\]
The slightly smaller number used by `consts.py`, replacing \(1/6\) by \(0.1666\) in that endpoint test, is
\[
0.00414023809523\ldots>0.
\]
The monotone-envelope argument covers every larger \(M\); it is not numerical extrapolation.

For **Case II**, after fixing the lower bound for \(P\), the surplus is affine in \(k\), so checking \(k=0,M\) is legitimate. The \(k=0\) estimate dominates both alternatives in Lemma 16.2. At \(k=M\), the \(M=2,3,4\) checks remain positive using the stated \(0.0096\), rather than the slightly larger actual value \(h(0.21)\). For \(M\ge5\), \(y'\ge1\), and
\[
0.0188+\frac1{6(M+1)}+0.0096M
\]
increases while the required error bound decreases. The \(M=5\) endpoint is positive.

For **Case III**, a heavy core outside \(K\) forces \(d'\ge2M+1\), hence \(y'>1\). Every core in \(K\) has \(\mu<1\), so its net contribution exceeds \(1/2\). Also
\[
\log(j/y')\le\sum_K\log(1+c_q/d')
\le k\log(3/2).
\]
The displayed constant comparison therefore proves (3).

For **Case IV**, Lemma 16.4 and \(1+\sum t_q\le\prod(1+t_q)\) give
\[
\sum_K\mathrm{net}_q
\ge\tfrac12\log(1+z)+k(0.4735-x).
\]
The \(y'\ge1\) comparison is valid.

When \(y'<1\) and \(k\ge2\), \(z>M\ge2\). The function
\[
t\longmapsto\tfrac12\log(z+t)-t
\]
decreases on the relevant interval. Using \(y'\ge2x\), \(2x<1\), and \(j\ge3\),
\[
R(y',j)
\le\tfrac12\log(1+z)+0.947-2x.
\]
The exact decimal identity
\[
2(0.4735-x)=0.947-2x
\]
settles \(k=2\); larger \(k\) give a stronger bound. **There is no missing positive margin at \(k=2\).** The preceding replacement of \(\tfrac12\log(2\pi)+1/36\) by \(0.947\) itself has positive margin.

Finally, for \(y'<1,k=1\), every other earlier core satisfies \(xd_s\le y'<1\), whereas \(Y=xd_q>M\). Thus \(d_q/d_s>M\), proving \(a_q\ge M\) and placing \(q\) in A. The final reduction to
\[
M-\tfrac12\log(2\pi(M+1))-\kappa(M)-\frac1{36}\ge0
\]
is correct. Its left side increases for \(M\ge2\) and is positive at \(M=2\).

Together with Proposition 13.1 for \(j\le M\), these arguments prove Theorem 16.1 and the stated zero-early-leftover case of Conjecture 15.3.

**7. Verification performed.** The general conclusions above follow from the arguments, with rigorous certification of the finite constant inequalities. The following computations were additional checks.

I freshly ran the frozen `consts.py` with bytecode writing disabled. It exited successfully and reproduced the supplied output. Its interval operations use outward rounding correctly.

I also wrote an independent certificate, `certify_constants.py`, in the designated working folder. It uses exact rational interval arithmetic, the positive series
\[
\log r=2\sum_{\ell\ge0}
\frac{((r-1)/(r+1))^{2\ell+1}}{2\ell+1},
\]
after reduction to \(1\le r\le2\), and an explicit geometric tail bound. The enclosure for \(\pi\) is independently certified using Machin’s identity and alternating arctangent series. **All 27 positivity checks passed**, including the comparisons using exactly \(h\ge0.0096\). Results are in `constants.out`.

The separate `audit.py` constructs adjacency sets and computes rates directly from
\[
A(S)=\sum_{v\in S}\frac{|N(v)\setminus S|}{d(v)}.
\]
It exhausts core-start occupation orders, identifying only permutations of twin leaves, for these ten leaf vectors:
\[
\begin{gathered}
(0,0,0),(1,1,0),(2,1,0),(2,2,0),(3,3,0),\\
(3,3,1),(4,3,0),(1,1,1,0),(2,2,1,0),(4,4,0,0).
\end{gathered}
\]

The completed audit established:

- **Exact finite verification:** 44,210 representative orders and 456,006 comparisons of smallest products; every product satisfied (II).
- **Numerical verification:** 132,630 comparisons with Proposition 15.2 at \(x=1/5,1/2,1\). The smallest floating-point difference was approximately \(-8.9\cdot10^{-16}\), consistent with equality and rounding.
- **Exact finite verification:** classification and claim-count bounds for 3,775 parameter cases, covering 4,128 combinations of minimizing witnesses, including ties.

The claim-count audit exhausts \(0\le c_i\le4\) for \(m=3\), \(0\le c_i\le2\) for \(m=4\), and \(0\le c_i\le1\) for \(m=5\), with every \(1\le j\le N\), and adds 2,000 seeded samples with \(m\le21\) and \(c_i\le3000\). Results are in `audit.out`. These finite checks do not replace the general proofs.

I did not rerun the full frozen random searches in `fulln.py`, `val15.py`, or `steps.py`. No novelty assessment or external literature search was undertaken.

**8. Minor corrections and the remaining open case.**

- At `NOTE16.md:14`, “\(g'(t)=\lfloor t\rfloor/t\)” is **WRONG literally at positive integers**, where the derivative does not exist. Replace it by “for noninteger \(t>0\), hence almost everywhere.” The integral identity used in the proof remains valid.
- At `NOTE16.md:94`, “the smallest margin is \(0.0041\)” is **WRONG if interpreted as the minimum over all constant checks**. It correctly describes the indicated Case I endpoint check. For example, the smaller positive margin
  \[
  0.0481-\left(\frac18-\frac1{13}\right)
  =\frac3{130000}
  \]
  also occurs in `consts.py`. Qualify the statement accordingly.

The remaining open-case statement is **CORRECT as a statement about the general unresolved case**: at least one earlier core has \(n_i>0\), \(i<m\). Previously settled attachment patterns and other sufficient conditions still apply to some such orders. Theorem 16.1 does not prove Conjecture 15.3 for general nonzero early leftovers, and the notes do not claim otherwise.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about two notes in Japanese (`NOTE15.md` and `NOTE16.md`, not included), from which Sections 2 to 5 of [AMR-2026-038](../papers/colonization-complete-graphs-leaves/paper.md) were written. Lemma 15.1 and Proposition 15.2 are Lemma 2.1 and Proposition 2.2 of the paper, and Theorem 16.1 is a case of Proposition 5.1. The case that the report leaves open is settled in Sections 6 to 10 of the paper. The program [`certify_constants.py`](../papers/colonization-complete-graphs-leaves/programs/codex_intervals/certify_constants.py) and its output are included; `audit.py` and its output are not. Names of internal folders and files and links to files on the reviewer's machine were removed or replaced; nothing else was changed. SHA-256 of the original report: `a5413a20c93585666ce14c9fb90ed8a3f5d96e98519fa2174512b4a8c39901dc`.
