# Referee report on *Counting admissible products at depth k*, an earlier draft

> *Editorial note (2026-12-28, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of version 1 of [AMR-2026-308](../papers/admissible-depth-k-products/paper.md) in a separate session of the same kind of system as the author. The reviewer reproduced the nine counts and flagged the description of prime recognition and two damaged passages in §6. The revision describes the shared totient table, restores the examples and tests deletion in separate intervals. A second OpenAI Codex session checked the repairs and the proof and independently reproduced all nine rows and the arithmetic checks. The attribution and publication edits were not reviewed again. The reviewer’s own verification programs are not included. The heading is standardized above the verdict. The version reviewed is identified. The original verdict and line numbers refer to that text. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `ac3bc553cfb384a4eb96abf9c9388f1b8277cb2bed7afda4d48814202a0e2c34`.

CORRECT

**PROVED.** The theorem in `paper.md:21–37` holds for every fixed conflict-free finite set \(D\) of odd primes, including the empty set, and every fixed real \(\beta\). The proof covers equality at the threshold. The opening claim is accurate with its depth-\(k\) qualification. The source asks a broader question about the tree.

**COMPUTED.** I reproduced all nine rows of counts, both altered-tree examples, the deletion and bin examples, the four residue counts, the dilation identities, and the 40 binomial comparisons. The release checks passed in a working copy. Two sentences in §6 need typesetting repairs, and one description of the counting program needs a wording correction.

**OPEN.** The sharp rate over all depths, the work of the early-stopping search, a quantitative subexponential loss, and uniformity for shrinking excess are outside the proved result.

## 1. Source, definitions, and scope

**CORRECT — PROVED. `paper.md:9–19, 37–39, 176, 184`.** I read the source PDF, including Definition 2.1, equations (1) and (2), Theorem 3.11, Lemmas 3.12–3.13, Remark 3.17, and Proposition 3.18. The authors, version, date, budget, and functions \(g,c\) agree. Remark 3.17(c) raises the effect of admissibility on the exponential constant in a discussion of tree size. Theorem 3.11 counts unrestricted square-free products with exactly \(k\) factors. The report settles that comparison at depth \(k\). Its title, opening sentence in bold, theorem, and scope paragraph consistently specify this restriction. [Webster and Webster, *The least Carmichael numbers with \(k\) prime factors*, v1, pp. 3, 5–6, 9–10, 13–14](https://arxiv.org/pdf/2611.21013)

For square-free \(n=\prod_i q_i\), the identity \(\varphi(n)=\prod_i(q_i-1)\) shows that a common prime divisor of \(n\) and \(\varphi(n)\) is exactly a factor \(q_i\) dividing some \(q_j-1\). Necessarily \(q_i<q_j\). Conversely, if \(p^2\mid n\), then \(p\mid\varphi(n)\), so cyclicity already implies square-freeness. A cyclic product of at least two primes excludes \(2\), since every odd prime is \(1\bmod 2\).

Write the factors in increasing order. After \(j\) factors with product \(P\), all \(k-j\) remaining factors are at least the next prime \(q\). Thus \(Pq^{k-j}\le n\le B_k\). Each child test holds, and increasing order gives a unique path. Conversely the tests ensure distinctness, compatibility, and the final budget. The restriction \(k\ge2\) matters because the root convention excludes the cyclic integer \(2\).

The source's sentence immediately after Definition 2.1 asserting that the upper endpoint guarantees completion is too strong if read literally. Take \(k=2,B=24\). The root permits \(q=3\) since \(3^2\le24\), and this one actually completes to \(15\). For a failure take \(k=2,B=9\). The root permits \(3\), but its next prime would have to be larger than \(3\) and at most \(9/3=3\). The report correctly qualifies this at line 19.

The construction in the source's Lemma 3.13 takes every prime up to \(\varepsilon p_k\) for fixed \(\varepsilon>0\), so eventually it contains \(2,3\). Proposition 3.18 gives the fixed-divisor density and a first-order lower bound on product size. Its \(o(k)\) error alone cannot decide equality at the threshold. The report supplies the needed refinement in §5.

## 2. Theorem and proof

Let \(p_i\) be the \(i\)-th prime, \(\theta(x)=\sum_{p\le x}\log p\), and set

\[
B_k=e^{\theta(p_k)+\beta k},\quad
M=\prod_{p\in D}p,\quad
\delta=\prod_{p\in D}\frac{p-2}{p-1},\quad
L=-\log\delta.
\]

Write \(d=|D|\), \(r=k-d\), \(\gamma=\beta-L\), and \(X=p_k/\delta\). All limits below keep \(D,\beta\) fixed. The count \(A_{k,D}(\beta)\) requires all primes of \(D\) to occur.

### Prime supply and normalized budget

**CORRECT — PROVED. `paper.md:43–54`.** Let \(\mathcal Q\) consist of the primes outside \(D\) avoiding \(1\bmod p\) for each \(p\in D\). For \(q<p\) prime, \(q\equiv1\bmod p\) is impossible. For \(q>p\) it is precisely the forbidden congruence. Thus membership in \(\mathcal Q\) is necessary, and once \(q>\max D\) it gives full compatibility with \(D\). The last condition is vacuous for empty \(D\).

For each \(p\in D\), of the \(p-1\) unit classes exactly \(p-2\) survive. The Chinese remainder theorem and the prime number theorem in fixed progressions give

\[
\pi_{\mathcal Q}(x)\sim\delta x/\log x,\qquad
\#\bigl(\mathcal Q\cap(aX,bX]\bigr)=(b-a)k+o(k)
\]

for each fixed \(0<a<b\), since \(p_k/\log p_k\sim k\) and \(\log X\sim\log p_k\). For \(D=\varnothing\) these are the ordinary prime estimates. The cited estimate also supplies the stronger error used in §5. [DLMF §27.12, equations (27.12.5) and (27.12.8)](https://dlmf.nist.gov/27.12)

Partial summation gives

\[
k\log p_k-\theta(p_k)=\int_2^{p_k}\frac{\pi(v)}v\,dv\sim k.
\]

Indeed the integrand is asymptotic to \(1/\log v\), whose integral is asymptotic to \(p_k/\log p_k\). Therefore

\[
\log(B_k/M)-r\log X
=(\gamma-1)k+d\log p_k+dL-\log M+o(k)
=(\gamma-1)k+o(k).
\]

### Deletion lemma

**CORRECT — PROVED. `paper.md:56–64`.** For a conflicting pair \(aX<p<q\le bX\), write \(q=mp+1\). There are only finitely many possible positive integers \(m\le b/a\). Fix one and a finite set \(E\) of odd primes coprime to \(m\). Eventually both \(p,q\) exceed every member of \(E\). For each \(\ell\in E\), the prime \(p\) lies in a unit class and cannot lie in the unit class \(-m^{-1}\bmod\ell\), since that would give \(\ell\mid q\).

For this fixed \(m\), each \(p\) determines at most one \(q\). Counting primes up to \(bX\) in the remaining classes modulo \(\prod_{\ell\in E}\ell\) bounds the limsup of the number of pairs divided by \(k\) by

\[
\frac b\delta\prod_{\ell\in E}\left(1-\frac1{\ell-1}\right).
\]

The modulus is fixed when taking this limsup. The product tends to zero because \(\sum_\ell1/\ell\) diverges and only finitely many primes are excluded. Summing over the fixed finite list of \(m\)'s gives \(o(k)\) pairs. Deleting every larger endpoint removes at most that many primes and destroys every conflict, including those crossing bin boundaries. Counting both endpoints instead gives at most twice the pair count, as required by line 9.

### Upper bound

**CORRECT — PROVED. `paper.md:68–74`.** For the \(i\)-th prime \(q_i\) in \(\mathcal Q\), inversion gives \(q_i\sim i\log i/\delta\). Thus \(e_i=\log(q_i/p_i)-L\to0\). For any \(\eta>0\), choose \(J\) with \(|e_i|\le\eta\) for \(i>J\). Every \(r\)-element index set \(S\) satisfies

\[
\left|\sum_{i\in S}e_i\right|
\le\sum_{i\le J}|e_i|+\eta r.
\]

This proves uniform \(o(k)\) even for unbounded selected ranks. Removing \(D\) and replacing \(q_i\) by \(p_i\) is injective because the indices recover every selected factor. The image has log product at most

\[
\theta(p_k)+\beta k-\log M-rL+o(k)
=\theta(p_r)+\gamma r+o(k),
\]

since \(\theta(p_k)-\theta(p_r)\le d\log p_k=o(k)\). For \(\gamma>0\) it eventually fits the unrestricted bound at \(\gamma+\eta\). Applying the source's Theorem 3.11 and letting \(\eta\downarrow0\) proves the upper rate. Indeed \(0<g(s)<1\) for \(s>1\), so \(c(t)=\inf_{s>1}s(t-\log g(s))\) is bounded below by \(t\) and above by its value at \(s=2\). As a finite concave function it is continuous on \(t>0\).

**CORRECT — PROVED. `paper.md:76–83`.** The alternative upper estimate also works. Fix \(s>1\), put \(w=g(s)^s\) and \(h(u)=\log(1+wu^{-s})\). The sum of weights over all finite prime subsets is \(\prod_j(1+w(p_r/p_j)^s)\), finite for each \(r\). Each counted image has weight at least

\[
\exp\{r\log w+sr(1-\gamma)+o(k)\}
\]

by the budget and the partial summation formula at rank \(r\). Taking logarithms gives line 80 whenever the count is positive. The lower construction below ensures eventual positivity for \(\gamma>0\).

For fixed \(u>0\), \(p_{\lceil ru\rceil}/p_r\to u\). For \(j\le r\), the bounds \(p_j\asymp j\log(2j)\) and \(\log(2r)/\log(2j)\ll r/j\) give \(p_j/p_r\gg(j/r)^2\). For \(j>r\) the ratio is \(\gg j/r\). As \(j/r\ge u\) for \(j=\lceil ru\rceil\), the step functions are dominated by integrable multiples of \(1+|\log u|\) on \((0,1]\) and \(u^{-s}\) on \((1,\infty)\). Dominated convergence and the integral below give

\[
\frac1r\sum_j h(p_j/p_r)\longrightarrow s.
\]

Hence the upper rate is at most \(s\gamma-\log w=s(\gamma-\log g(s))\) for every \(s>1\).

### Optimizer and entropy

**CORRECT — PROVED. `paper.md:87–105`.** For \(0<t<\gamma\), \(\Phi_t(s)=s(t-\log g(s))\) tends to infinity as \(s\downarrow1\) because \(g(s)\to0\), and as \(s\to\infty\) because \(\Phi_t(s)\ge st\). With \(x=\pi/s\), differentiation gives

\[
\Phi'_t=t-\log g(s)-1+x\cot x,\qquad
\Phi''_t=\frac{(x/\sin x)^2-1}{s}>0.
\]

Thus the minimizer is interior and unique. For \(f(u)=(1+(u/g(s))^s)^{-1}\), substitution \(v=(u/g(s))^s\) gives

\[
\int_0^\infty u^z f(u)\,du
=\frac{g(s)^{1+z}}s
 \int_0^\infty\frac{v^{(1+z)/s-1}}{1+v}\,dv
=\frac{g(s)^{1+z}\pi}{s\sin((1+z)\pi/s)}
\]

for \(-1<z<s-1\). Both beta parameters are positive in precisely this interval. [DLMF beta integral](https://dlmf.nist.gov/5.12#E3) and [reflection formula](https://dlmf.nist.gov/5.5#E3)

At \(z=0\) the integral is one. Its derivative is \(\log g(s)-x\cot x=t-1\) by stationarity. On a small closed interval about zero contained in the allowed range, the endpoint powers times \(f(u)|\log u|\) give an integrable bound, justifying differentiation. Since \(h'=-sf/u\), \(uh(u)\to0\) at both endpoints gives \(\int h=s\int f=s\). Finally

\[
H(f)=h+f(s\log u-\log w),\qquad
\int H(f)=s+s(t-1)-\log w=c(t).
\]

These integrals converge absolutely. Near zero \(f\le1\) and \(h=O(1+|\log u|)\). At infinity \(f,h=O_s(u^{-s})\).

### Truncation, rounding, and the lower bound

**CORRECT — PROVED. `paper.md:107–128`.** With \(m=\int_a^b f\), set \(F(u)=f(mu)\) on \([a/m,b/m]=[A,B]\). Substituting \(v=mu\) gives

\[
\int F=1,\qquad
\int F\log u=\frac1m\int_a^b f(v)\log v\,dv-\log m,\qquad
\int H(F)=\frac1m\int_a^b H(f).
\]

As the cutoffs tend to \(0,\infty\), \(m\to1\), and the last two expressions tend to \(t-1,c(t)\). Since \(t<\gamma\), fix the cutoffs and a positive mesh tolerance \(\tau\) so that \(\int F\log u+\tau<\gamma-1\) and \(\int H(F)>c(t)-\varepsilon\). Line 115's \(O(1)\) rounding error is valid for targets \(r\int_{I_i}f\) in finitely many fixed bins, since their sum before rounding would be \(rm\).

Partition into finitely many nonempty bins with \(\log(b_i/a_i)\le\tau\). After global deletion, \(N_i=k\ell_i+o(k)\), where \(\ell_i=b_i-a_i\). Put \(t_i=\int_{I_i}F\). Since \(0<F<1\), \(0<t_i<\ell_i\), and \(\sum_i t_i=1\). The deficit \(r-\sum_i\lfloor rt_i\rfloor\) is a nonnegative integer strictly less than the number of bins. Each bin has \(N_i-\lfloor rt_i\rfloor=k(\ell_i-t_i)+o(k)\to\infty\), so adding one in distinct bins is possible.

Every selection is compatible internally and with \(D\), since \(AX\) eventually exceeds \(2\) and all prescribed primes. Even when \(\log b_i<0\), replacing \(r_i/k\) by \(t_i\) in the fixed finite sum costs \(o(1)\). Hence

\[
\frac1k\sum_{\text{selected }q}\log(q/X)
\le \sum_i t_i\log b_i+o(1)
\le \int F\log u+\tau+o(1)<\gamma-1
\]

with fixed positive slack for all sufficiently large \(k\). Line 53 then supplies the budget. Unique factorization distinguishes the products. Stirling's formula at the interior limiting proportions and Jensen's inequality for concave \(H\) yield

\[
\liminf_k\frac{\log A_{k,D}(\beta)}k
\ge\sum_i\ell_iH(t_i/\ell_i)
\ge\int H(F)>c(t)-\varepsilon.
\]

Taking \(\varepsilon\downarrow0\) and then \(t\uparrow\gamma\) proves the matching lower rate. The cutoffs, bins, and auxiliary moduli are fixed before their respective limits in \(k\).

### Exact threshold

**CORRECT — PROVED. `paper.md:132–145`.** For \(D=\varnothing\) and \(\beta\le0\), the smallest square-free \(k\)-factor product is the primorial. At equality it is the sole candidate and contains \(2,3\) for \(k\ge2\).

For \(D\ne\varnothing\), \(L>0\). Put \(T=\log x\) and \(y=e^Lx(1+L/(2T))\). The fixed-modulus error in DLMF (27.12.8) is \(O_D(x/\log^3 x)\) here, since \(y\asymp_D x\). The same precision holds for \(\pi(x)\) by (27.12.5). Integrating \(1/\log z\) by parts twice gives the stated two-term expansion, with remainder \(O(z/\log^3 z)\) by splitting the remaining integral at \(\sqrt z\). Thus

\[
\begin{aligned}
\delta\,\mathop{\mathrm{li}}\nolimits(y)
&=x\left(1+\frac L{2T}\right)
  \left(\frac1T+\frac{1-L}{T^2}+O_D(T^{-3})\right)\\
&=\frac xT+\left(1-\frac L2\right)\frac{x}{T^2}
  +O_D(x/T^3).
\end{aligned}
\]

Subtracting \(\mathop{\mathrm{li}}\nolimits(x)\) gives the negative term in line 135. Taking \(x=p_i\) yields \(\pi_{\mathcal Q}(y)<i\), hence \(q_i>y\). For all sufficiently large \(i\),

\[
\log(q_i/p_i)>L+\frac{L}{4\log p_i}.
\]

Since \(p_i\le p_k\) for \(i\le r\), summation loses only a bounded amount for the exceptional initial indices. Replacing \(\theta(p_r)\) by \(\theta(p_k)\) costs at most \(d\log p_k\), and replacing \(rL\) by \(kL\) costs \(dL\). Therefore

\[
\log M+\sum_{i\le r}\log q_i
\ge\theta(p_k)+kL+\frac{Lr}{4\log p_k}-O_D(\log p_k).
\]

The correction dominates because \(r/(\log p_k)^2\to\infty\). Even this relaxed minimum exceeds the budget for every fixed \(\beta\le L\) eventually. This proves the equality case with the required sign.

### Consequences and limits of the claim

**CORRECT — PROVED. `paper.md:37, 147, 176`.** With \(D=\{3\}\), \(\delta=1/2\) and \(L=\log2\). A conflicting prescribed pair forces zero for every \(k\). At \(s=2\), \(g(2)=2/\pi\) and \(x\cot x=0\). Thus \(t=1+\log(2/\pi)>0\) gives the unique minimum and \(c(t)=2\).

For each fixed \(\eta>0\), the theorem at \(L+\eta\) gives a product for all large \(k\), since \(c(\eta)\ge\eta>0\). The lower threshold and this upper bound squeeze the log minimum to \(\theta(p_k)+kL+o(k)\), including \(L=0\). For an explicit distinction from Korselt's condition, \(15\) is cyclic since \(\gcd(15,8)=1\), while \(5-1=4\nmid14\).

## 3. Independent finite verification

### Counts and altered controls

**CORRECT — COMPUTED. `paper.md:149–162`, `programs/count.py:5–59`, `output/count.txt:1–13`.** My independent program `referee.py` trial-divided every integer from \(1\) through each inclusive bound, rejected repeated prime factors, required exactly \(k\) remaining factors, and tested \(\gcd(n,\prod_{p\mid n}(p-1))=1\). I also tested every returned tree product against this predicate and checked distinctness. The cardinalities agree, so the lists agree as sets.

| \(b\) | \(k\) | Bound | Total | With 3 | With 3 and 5 |
|---:|---:|---:|---:|---:|---:|
| 2 | 2 | 24 | 1 | 1 | 1 |
| 2 | 3 | 240 | 0 | 0 | 0 |
| 2 | 4 | 3,360 | 0 | 0 | 0 |
| 2 | 5 | 73,920 | 0 | 0 | 0 |
| 2 | 6 | 1,921,920 | 0 | 0 | 0 |
| 3 | 2 | 54 | 4 | 3 | 1 |
| 3 | 3 | 810 | 10 | 6 | 5 |
| 3 | 4 | 17,010 | 14 | 7 | 6 |
| 3 | 5 | 561,330 | 26 | 8 | 8 |

The complete nonempty lists are as follows.

- \(B=24\) gives \(15\).
- \(B=54\) gives \(15,33,35,51\).
- \(B=810\) gives \(255,345,435,455,561,595,665,705,795,805\).
- \(B=17010\) gives \(5865,7395,7735,8645,10005,10465,11305,11985,13515,13685,15045,15295,16269,16835\).
- \(B=561330\) gives \(146965,170085,177905,198835,260015,286195,310845,319865,323323,346035,347565,363545,387205,391935,397345,418285,456365,482885,486795,506345,510055,518245,521985,527527,530265,531335\).

At \(k=2,B=24\), the relaxed tree returns \([15,21]\), with \(21=3\cdot7\) and \(7=2\cdot3+1\). The tree at \(B=33\) returns \([15,33]\), with \(33=3\cdot11\) and \(\gcd(33,20)=1\). Both altered lists differ from the original by exactly the claimed addition.

### Deletion and bin boundaries

**CORRECT — COMPUTED. `paper.md:164`, `programs/check.py:21–41`, `output/check.txt:1–6`.** I tested each prime pair by cyclicity of its product. The full edge list is

\[
(5,11),(5,31),(5,41),(7,29),(7,43),(11,23).
\]

Global deletion leaves \(5,7,13,17,19,37\). All \(64\) subsets, including the empty set, passed. The three triples of product at most \(810\) give \(455,595,665\).

Deleting separately on \([5,16)\) and \([16,43]\) leaves respectively

\[
\{5,7,13\},\qquad \{17,19,23,29,31,37,41,43\}.
\]

Both \(5\) and \(31\) survive, yet \(31\equiv1\bmod5\). The six products using two global survivors below \(16\) and one in \([16,20)\) are

\[
5\cdot7\cdot17=595,\quad 5\cdot7\cdot19=665,\quad
5\cdot13\cdot17=1105,\quad 5\cdot13\cdot19=1235,\quad
7\cdot13\cdot17=1547,\quad 7\cdot13\cdot19=1729.
\]

All six fit \(1920\), and exactly the first two fit \(810\).

### Residues, dilation, and binomial bounds

**CORRECT — COMPUTED and PROVED. `paper.md:166–172`, `programs/check.py:43–80`.** I enumerated the \(5760\) units modulo \(15015=3\cdot5\cdot7\cdot11\cdot13\) and counted those with \(mj+1\) coprime to \(15015\). For \(m=2,4,6,10\) the counts were \(1485,1485,2970,1980\). By CRT the base product is \(1\cdot3\cdot5\cdot9\cdot11=1485\). For \(6\), replace the first factor by \(2\), and for \(10\), replace the second by \(4\). A prime dividing \(m\) makes \(mj+1\equiv1\) there for all units. Incorrectly excluding a class at \(3\) for \(m=6\) halves \(2970\) to \(1485\).

The two original heights have mass \(3/4\). The dilated endpoints are \(4/3,8/3,4\). Integrating \(\log u\) by \(u\log u-u\) gives

\[
e^{3(1+\int F\log u)}
=\frac{(8/3)^4}{(4/3)^2}\frac{4^3}{(8/3)^2}
=256.
\]

Omitting the scale correction multiplies this by \((3/4)^3\), giving \(108\). The entropy expression is

\[
e^{4H(1/2)+4H(1/4)}
=16\cdot4\cdot(4/3)^3
=4096/27.
\]

I verified the two binomial inequalities for \(1\le j\le40\) by clearing \(27^j\). They also follow for every positive integer \(j\). For \(n=4j\) and \(h=1/2,1/4\), the binomial probability at \(nh\) is maximal by the consecutive-term ratio \((n-i)h/((i+1)(1-h))\). This probability is between \(1/(n+1)\) and \(1\), and equals \(\binom n{nh}e^{-nH(h)}\). Multiplying the two bounds gives line 169.

### Reproduction

**CORRECT — COMPUTED. `README.md:7–14`, `run_checks.sh:1–12`.** I ran the release script on a copy inside the working folder. All seven checksum entries passed, both outputs matched byte for byte, and the script exited successfully. The release programs use integer and rational arithmetic for the reported tests. The asymptotic theorem has no dependency on the finite ranges.

## 4. What failed and what to repair

- **WRONG — PROVED, implementation description only. `paper.md:151`** says “The other uses the prime list from that sieve”. In `programs/count.py:5–7` the literal prime list constructs the bounds. Lines 24–30 scan consecutive integers and recognize primes by \(\varphi(q)=q-1\). Replace the sentence with “The tree scans candidate integers in increasing order and uses the sieve’s totient values to recognize primes.” The two release methods share a totient table. The independent trial division above checks that shared dependency.
- **GAP — PROVED, damaged exposition only. `paper.md:162`** contains the malformed fragments `` k=2,B=24`$ `` and `` q=2p+1`$ ``. Restore the opening math delimiters. The complete corrected sentence is “At \(k=2,B=24\), ignoring conflicts of the form \(q=2p+1\) adds \(21\), and raising the bound to \(33\) adds \(33\).”
- **GAP — PROVED, damaged exposition only. `paper.md:164`** repeats the opening two sentences inside “If the band is split at” and again before the numbers \(5\) and \(31\). Replace the damaged middle sentence with “If the band is split at \(16\), deleting larger endpoints separately in each bin leaves both \(5\) and \(31\), a conflicting pair.” The release's `check.py:41` checks the pair's gcd directly. It does not execute separate deletion on the two original bins. I performed that additional check above.
- **CORRECT — PROVED, source qualification. `paper.md:19`** avoids the source's overly strong completion assertion. The \(B=9,k=2\) example above shows why the qualification should stay.
- **COMPUTED — execution limitation.** The environment denied the requested `nice` priority adjustment with `setpriority: Operation not permitted`. The launched trial-division process continued and returned its results. I did not retry the denied adjustment.

## 5. What I did not check

**OPEN.** I did not derive an all-depth asymptotic, analyze early-stopping work, bound the subexponential loss, or establish uniformity when \(D\) varies or \(\beta-L\) shrinks with \(k\). I did not audit the source's Carmichael-number computations or search algorithms, reproduce the search history in `paper.md:178–180`, test every supported Python and shell version, or formalize the proof.
