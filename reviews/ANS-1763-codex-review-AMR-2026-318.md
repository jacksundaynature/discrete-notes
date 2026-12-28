# Independent referee report on *Prefix defect in Pascal rows*

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-318](../papers/pascal-prefix-defect/paper.md), version 1, in a separate session of the same kind of system as the author. The original verdict concerns the draft before the three repairs. The [confirmation review](ANS-2049-codex-review-AMR-2026-318.md) checked all three and returned CORRECT. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The heading is placed above the verdict. The verdict and line numbers refer to the draft reviewed. This note and a final newline where needed are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `11f844e3ee38227a5c82ab0b9d216831dd8eddc87cade3c9ceaed513c5d9fb88`.

WRONG

**COMPUTED — CORRECT.** Theorem 1 survives independent verification over all rows for \(1\le n\le30{,}000\). Exactly **13,642** sizes have positive defect. The maximum is **42**, attained only at \(18{,}829,18{,}830,18{,}831\), each with unique optimal row \(r=37{,}791\).

**PROVED — CORRECT.** Theorem 2 holds with the stated window, endpoints and quantifiers. The positive-proportion conclusion for unrestricted rows is a dichotomy. The proof also establishes global uniqueness whenever the isolated window winner is globally optimal.

**COMPUTED — WRONG.** The inclusive interval \([12590,12601]\) in `paper.md:102` contains one extra index. The coefficient at \(12601\) divides \(B\). The correct interval is **\([12590,12600]\)**. The accompanying program uses the correct endpoint.

**COMPUTED — GAP.** The published exhaustive certificate has signed integer overflow at `programs/search.cpp:165`. I reproduced it with a sanitizer, widened the multiplication in a working copy, and reran the full sweep. The corrected table agrees byte for byte with the release. My separate verifier also certified all 30,000 entries.

**COMPUTED — GAP in the description of the local tests.** Of the 44 cases counted at `paper.md:219`, 43 satisfy both exclusions of §4 on the entire closed interval. The remaining case also has the predicted winner and defect. The distinction comes from the shorter proper-power test at `programs/local.py:135`.

**OPEN.** The paper leaves unrestricted unboundedness and the unrestricted asymptotic frequency of positivity unresolved. Neither conclusion follows from the window law alone.

## 1. Source, definitions and scope

**PROVED — CORRECT, `paper.md:9–19, 36–45, 212–213`.** I read the source’s definitions, theorems, finite examples and question. The question quoted at line 13 agrees with §8, p. 17. The source uses distinct entries, minimizes the LCM over both row and support, and then minimizes the defect over all supports attaining that value. Theorem 1.3 applies to **every** optimal row. Its error term is strong enough for the global tie argument. The indexed OEIS definition also agrees with the minimum LCM. [Huber, *Extremal Least Common Multiples in Rows of Pascal’s Triangle*, v2, §§1–6, 8](https://arxiv.org/pdf/2609.23024) [OEIS A399069](https://oeis.org/A399069)

Indeed, for \(x=r+1\) the distinct entries are indexed by \(0\le k<m=\lceil x/2\rceil\). The ratio of successive entries is \((x-k-1)/(k+1)>1\) whenever both indices are in this half-row. Thus \(m\ge n\) is equivalent to \(x\ge2n-1\). For a support of size \(n\), the number of missing positions through its last index is \(1+\max S-n\). Its minimum is positive precisely when every optimal support has a hole. At \(x=2n-1+H\), the largest possible defect is \(m-n=\lfloor H/2\rfloor\).

The abstract correctly distinguishes the finite unrestricted result, the window distribution and the unrestricted alternative. I interpret “these integers” at line 45 as the positive-proportion family constructed in the proof.

## 2. Exact arithmetic and optimization

**PROVED — CORRECT, `paper.md:49–56`.** For \(q=p^e\), subtracting the three factorial floors gives
\[
\left\lfloor\frac{x-1}{q}\right\rfloor-
\left\lfloor\frac{k}{q}\right\rfloor-
\left\lfloor\frac{x-1-k}{q}\right\rfloor
=\mathbf1_{\{0<x\bmod q\le k\bmod q\}}.
\]
For \(1\le b\le m\), a positive residue can contribute on the prefix exactly when it is below \(b\). For a fixed prime, choose the largest such power \(Q\) and take \(k=x\bmod Q\). Reducing modulo each smaller active power gives the required residue simultaneously. If there is no active power, the maximum is zero.

The interval \([x-b+1,x]\) contains a multiple of \(q\) exactly when \(x\bmod q<b\). Dividing its LCM by \(x\) removes precisely the zero-residue contributions. This proves
\[
P_x(b)=\frac{\mathop{\mathrm{lcm}}\nolimits(x-b+1,\ldots,x)}x
=\frac{L(x)}x\prod_{\substack{q=p^e\le x\\x\bmod q\ge b}}p^{-1}.
\]
Writing \(x=aq+u\) gives \(u<x/(a+1)\) because \(u<q\). Hence all residues are below \(m\), and those for \(q\le x/2\) are below \(x/3\). When \(x<3n\), only \(q>x/2\) can be missing at \(b=n\), and then the condition is \(x-q\ge n\). This includes the right endpoint \(q=x-n\).

**PROVED — CORRECT, `paper.md:58–60`.** For any support, remove every level above its maximum valuation at each prime. This attains its exact cost and leaves the support available. Conversely, if \(k\) survives, every level through \(v_p(c_x(k))\) was retained for every \(p\). Its coefficient therefore divides the retained product, even if omissions were initially allowed in arbitrary order. A strictly smaller LCM of \(n\) survivors would itself give a cheaper feasible selection by the first construction. Thus at the minimum any \(n\) survivors attain equality, and the earliest \(n\) minimize the last index. Pre-excluding \(k\ge n+d\) implements the inclusive cap \(\delta\le d\).

**PROVED — CORRECT, `paper.md:62–69`.** Let \(x_a\) be the leading base-\(p\) digit and \(v=v_p(x)<a\), the latter inequality following from positivity of the full exponent. To attain every active valuation summand, the digits below \(v\) are free, and the digits \(k_i\) for \(v\le i<a\) must satisfy \(k_i\ge x_i\). A deficit at place \(i\) cannot be compensated by all lower places combined. Conversely these digit inequalities imply all required residue inequalities. The leading digit has \(x_a\) choices because the lower part already reaches the corresponding residue of \(x\). This gives
\[
C_p(x)=x_a\prod_{i<a}(p-x_i).
\]
Reflection pairs the two halves, with one fixed point exactly when the count is odd. The half-row count is \(\lceil C_p(x)/2\rceil\). The affordability condition is therefore \(C_p(x)\le2h\).

**COMPUTED — CORRECT, `programs/local.py:98–125`.** I checked the prefix identity for every nonempty half-row prefix and the maximum counts for every active prime through \(x=300\) using binomial coefficients. At \(x=7,p=5\), the half-row is \(1,6,15,20\), so the full count three gives two half-row hits. At \(x=90,p=7\), the only half-row multiple of \(49\) is at \(41\), where the coefficient is \(39751687313030682822037590\). The next multiple of \(49\) after \(90\) is \(98\). Both boundary controls are valid.

## 3. Unrestricted search and finite results

**PROVED — CORRECT, `paper.md:73–85`, subject to the implementation repair below.** Every size-\(n\) support contains an index at least \(n-1\). Thus for \(n\ge2\) its cost is at least \(\binom{x-1}{n-1}\), increasing with \(x\). The first admissible row costs \(L(2n-1)/(2n-1)\) and has defect zero. I independently checked the strict cutoff for every \(2\le n\le30000\) using the ratio
\[
\frac{\binom{4n+40}{n-1}}{\binom{4n+36}{n-2}}
=\frac{\prod_{i=0}^3(4n+40-i)}
{(n-1)(3n+42)(3n+43)(3n+44)}.
\]
For \(n=1\), row zero suffices for the value and defect.

The disjoint reservations of successful omitted layers are contained in their union, so their total bit charge is at most \(2h\). Failed layers add at most the recorded sum \(s\). Keeping partial reservations can weaken the bound but cannot invalidate it. Substituting the strict binary lower and upper bounds gives the discard test in lines 79–83. Charging all small-prime levels when the top first fits overestimates the possible saving. For large primes the residue intervals give the exact mask. For small primes the valuation recurrence follows from \(c_x(k)/c_x(k-1)=(x-k)/k\), and lower levels contain higher masks.

For a candidate of price \(L(2n-1)a/b\), cross multiplication gives the required saving \(\lceil Rb/(xa)\rceil\). Every feasible extension uses only masks individually fitting the current union. Their product is an upper bound, and strict pruning preserves ties. A contained mask gives a strictly better product at no extra exclusion cost. Omitting it is mandatory at an optimum. The optimal exponent vector determines the omitted levels, so an optimal row cannot acquire several distinct optimal omission sets. This validates the row count and secondary minimization.

**COMPUTED — CORRECT, `paper.md:21–34, 87`, `output/table.txt`, `output/summary.txt`.** My verifier used the table as proposed costs and witnesses. It independently sieved the changes in \(L\), checked integrality and the cutoff, and searched for any strict improvement, any tie with smaller defect, and attainment at each claimed parameter. It grouped choices by prime, enumerating the number of top levels removed together. For small primes it generated masks from the factorial floors. For large primes it used residue intervals. Its first bound charged 17 bits per eligible small prime, enough since \(p^{v_p(F_x)}\le x<2^{17}\). For the other layers it reserved distinct positions and charged two bits per unfilled reservation. This bounds every omitted product by \(2^{2h+\text{charge}}\), including partially assigned layers. A second pass used the actual masks. The recursive check retained equality and used exact integer products.

The completed run covered \(2\le n\le30000\), with 404,116 candidate pairs and 25,977,997 recursive nodes. I checked \(n=1\) separately and directly enumerated subsets through \(n=10\). The three record sizes each gave just \(x=37792\).

| Minimum defect threshold | 1 | 2 | 3 | 5 | 10 | 15 | 20 | 25 | 30 | 35 | 40 | 42 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Count | 13642 | 9097 | 6961 | 4024 | 1031 | 310 | 85 | 20 | 14 | 8 | 3 | 3 |

The longest positive run is \(12270\)–\(12326\), of length 57. The records are
\[
\begin{gathered}
(15,1),(41,3),(96,5),(143,6),(347,9),(684,10),(2182,13),\\
(2552,15),(3221,21),(5590,22),(14979,24),(17026,25),(18829,42).
\end{gathered}
\]
Through 40 the positive cases are \(15,23,24,36\), each of defect one. The independent capped runs gave \(13a(41)/4\) at \(x=92\) with defect one under cap two, and defect zero at \(x=5106,5106,5112\) for \(2552,2553,2554\) under cap 14. The source’s first two transitions agree. [Huber, §6, Propositions 6.2–6.3](https://arxiv.org/pdf/2609.23024)

**COMPUTED — WRONG as printed, `paper.md:89–107`; CORRECT after the endpoint correction.** For \(T=37792\), take
\[
E=\{5399,6299,7559,7561,12601,18899,18911,18913,18917,18919\},
\qquad B=\frac{L(T)}{T\prod_{p\in E}p}.
\]
The complete corrected list of excluded positions is
\[
\begin{gathered}
5398,\ [6297,6298],\ [7548,7560],\ 10797,\ [12590,12600],\\
[15109,15121],\ 16196,\ [18873,18895].
\end{gathered}
\]
These are 65 positions out of 18,896. I generated coefficients by exact multiplication and division, tested divisibility by \(B\) and \(B/2\), and accumulated the survivors’ LCM. There are 18,831 survivors at \(B\) and 18,319 at \(B/2\). The first 18,829, 18,830 and 18,831 survivors have LCM \(B\) and last indices 18,870, 18,871 and 18,872 respectively. Each has defect 42. The minimum at size 18,829 forces every larger support of cost \(B\) into its unique optimal row, since every 18,829-subset has LCM dividing \(B\) and at least \(B\). The independent cap-41 check gave \(7561B/6301\) at \(x=37792\) with defect 37.

**PROVED and COMPUTED — CORRECT, `paper.md:107–109`, `programs/witness.py:32–69, 101–119`.** The prefix cost times \(x\) is the LCM of a sliding interval of length \(n\). A power \(q>n\) leaves when the last multiple \(iq\) passes the left endpoint and returns at the next multiple. Powers \(q\le n\) remain present after entering. For running LCM \(V\) and previous coefficient \(C\), the reduced numerator of \((V/C)k/(x-k)\) is \(V/\gcd(V,c_x(k))\), the ratio of the new LCM to the new coefficient. I independently maintained counts of prime powers in the sliding interval through \(x=4n+40\) at \(n=15,41,1158,2552,2553,2554,5025,18829\). At 18,829 the best prefix is at \(x=37662\), with ratio
\[
\frac{1119612128210087131441759659080389186779276944}
{77197983902872728860353240279748108053497}>14503
\]
to \(B\).

## 4. The isolated multiple and global ties

**PROVED — CORRECT, `paper.md:114–135`.** Two representations of a mark would force the first prime to divide the other multiplier or equal the other prime. The multiplier is smaller than the prime, so the representation is unique. Outside the exceptions, every saving comes from a prime \(p>\sqrt x\) with positive residue. Its top count gives
\[
(j-1)s\le2h\le H,\quad s=p-(x\bmod p),\quad t=x+s=jp.
\]
Here \(1\le s\le H\), \(2\le j\le H+1\), and \(2n\le t\le2n+2H-1\). The closed interval used in the paper covers these possibilities.

For the sole mark with \(3\le j\le t-2n\le H\), all primes in \([2n,t-1]\) would be other marks, and proper prime powers are excluded. Hence \(L(t-1)=L(2n-1)\). At \(x=t-1\), the mask consists of \(ip-1\) for \(1\le i\le\lfloor j/2\rfloor\). Its size fits because \(m=\lfloor t/2\rfloor\) and \(t-2n\ge j\). When \(j\) is even the last hole is at \(m-1\); all remaining holes, including all holes for odd \(j\), lie below \(n\) since \(p>H\). The earliest \(n\) survivors consequently have defect \(\lfloor(j-1)/2\rfloor\). Each earlier parameter can save at most \(p\) and has a smaller denominator. Each later parameter has full cost at least \(L(t-1)/x\), strictly greater than the candidate because \(x<p(t-1)\). This proves uniqueness and both minima.

**PROVED — CORRECT, `paper.md:137`.** The source gives every optimal \(y=r+1\) within \(O(ne^{-c\Phi(n)})+O(1)=o(n/\log n)\) of \(2n\), uniformly. Since \(p\ge2n/(H+1)\), this implies \(y<t+p\). An outside winner would have \(y\ge t\). At \(t\), the full cost divided by the candidate is \((t-1)/j\), nonintegral because \(j\mid t\) and \(j>1\). At \(y=t+u\), \(0<u<p\), the candidate has no factor \(p\), whereas exactly \(j(p-u)\) full-row indices have one. Reflection would permit avoiding at most \(2(\lceil y/2\rceil-n)=o(p)\) such indices. Since \(u=o(p)\), this is impossible. [Huber, Theorem 1.3 and its proof in §5](https://arxiv.org/pdf/2609.23024)

## 5. Frequency law

**PROVED — CORRECT, `paper.md:143–149`.** Proper powers contribute \(O(\sqrt X\log X)\) possible values. At small bases the product condition permits at most \(\log_2H\) nonmaximal lower digits, giving \(\exp(O((\log\log X)^2))\) choices. At larger bases set \(A=\log(5X)/(2\log\log X)\). The logarithm of the summand is
\[
g(a)=\log(5X)/a+(a+1)\log H.
\]
It is convex, with \(g(2)\le\tfrac12\log X+O(\log\log X)\) and \(g(A)\le2\log\log X+(A+1)\log\log X\). Thus both endpoints suffice, including for \(H=\lfloor c\log X/\log\log X\rfloor\). Summing over \(a\) and allowing \(O(H+1)\) sizes per value preserves \(X^{1/2+o(1)}\).

**PROVED — CORRECT, `paper.md:151–182`.** When \(g\mid b\) the two linear forms have slopes \(k/g,j/g\) and determinant of absolute value \(|b|/g\). Away from \(2jk|b|\) there are exactly two roots modulo each prime. Both sought primes are \(\gg X/(H+1)>Y\), including negative \(b\). For squarefree moduli the Chinese remainder theorem gives the stated root count. The weight formula gives \(\lambda_1=1\) and \(|\lambda_d|\le d\), so the squared divisor sum majorizes the indicator and its total counting error is at most \(O(\sum_{d,e\le Y}(de)^2)=O(Y^6)\).

For each \(a\in\mathcal R\), summing the defining formula over \(a\mid d\) leaves only \(m=a\), by \(\sum_{a\mid d\mid m}\mu(m/d)=\mathbf1_{m=a}\). The local identity \(1+1/w(\ell)=1/\rho(\ell)\) then makes the quadratic form
\[
\sum_{a\in\mathcal R}\frac1{w(a)}
\left(\frac{\mu(a)w(a)}G\right)^2=\frac1G.
\]
Factoring the \(M\)-supported part from the harmonic sum yields \(J\gg\log X/\sqrt{f(M)}\). For each odd prime the weight lost from a square in either coordinate or a common factor is at most \(3J^2/\ell^2\). The sum is bounded by \(3(1/9+1/6)J^2=5J^2/6\). Surviving pairs have squarefree product at most \(Y\), with weight per product at most \(2^{\omega(m)}/m\le w(m)\). Hence \(G\ge J^2/6\). Finally \(Y^6\le X^{3/10}\) is absorbed uniformly even at \(jk=(H+1)^2\). This proves the pair bound.

**PROVED — CORRECT, `paper.md:185–191`.** Since \(f(\ell)-1=O(1/\ell)\), the squarefree expansion has summable coefficients after division by the divisor. Thus \(\sum_{e\le V}f(e)\ll V\) and partial summation gives \(\sum_{j\le V}f(j)/j\ll\log(2V)\). Writing \(b=ge\) introduces no extra prime divisor from \(g\) beyond those of \(j\). The sum over signed \(e\) costs \(O(H/g)\), canceling \(g\). The two multiplier sums and \(O(H)\) choices of a size per pair yield \(O(X(H\log H/\log X)^2)\). Ordered pairs cover all incidences at sizes with at least two marks.

**PROVED — CORRECT, `paper.md:193–208`.** Without savings a prefix attains each row’s cost. For a sole mark with \(j\ge3\), a saving at \(x=t-s\) requires
\[
\lfloor t/2\rfloor-n\ge\lceil x/2\rceil-n
\ge\lceil(j-1)s/2\rceil\ge\lfloor j/2\rfloor.
\]
Since \(t\equiv j\bmod2\), this forces \(t-2n\ge j\), including odd \(j\). Above \(H\) the excess is at most \(H/(j-1)-1\). Summing \(O(1+H/j)\) times \(O(X/(j\log X))\) gives \(O(XH/\log X)\). Multipliers one and two have the same total error bound.

For each eligible multiplier the allowed interval contains \((H-j)/2+O(1)\) sizes per interior mark, with \(O(H^3)\) total endpoint error. The prime number theorem is uniform since \(2X/H\to\infty\) and \(\log H=o(\log X)\). The multiplier condition for defect \(d\) is \(j=2d+1\) or \(2d+2\), truncated at \(H\). Consequently the reciprocal sum is \((\beta-\alpha)\log H+O(1)\), including \(\alpha=0\) and \(\beta=1\). The \(-j\) term costs \(O(XH/\log X)\). This gives
\[
(\beta-\alpha+o(1))\frac{XH\log H}{\log X}
+O\!\left(\frac{XH}{\log X}
+X\left(\frac{H\log H}{\log X}\right)^2
+X^{1/2+o(1)}\right).
\]
Under the little-\(o\) hypothesis every error is smaller than the main term. Dividing by the full positive count gives the conditional uniform law. At the fixed small-\(c\) scale the isolated family contributes \((c/2+o(1))X+O(c^2X)\) for \((\alpha,\beta)=(1/2,1)\), positive for sufficiently small fixed \(c\). If this window wins globally, uniqueness forces the same unrestricted defect. Otherwise every global row lies beyond the window.

## 6. What failed and how to repair it

1. **WRONG — COMPUTED, `paper.md:98–107`.** The text says “precisely these indices fail to divide \(B\), using inclusive intervals” and gives \([12590,12601]\). At \(k=12601\), the residues of \(k\) for the ten primes in the displayed order are
   \[
   (1803,3,5042,5040,0,12601,12601,12601,12601,12601).
   \]
   Those of \(T\) are
   \[
   (5398,6297,7556,7548,12590,18893,18881,18879,18875,18873).
   \]
   Every first residue is smaller. All ten primes exceed \(\sqrt T\), so none divides this coefficient. It divides \(F_T\), hence also \(B\). The printed list removes 66 positions and leaves 18,830. Replace the endpoint by **12600**, as already implemented by the exclusive upper limit in `programs/witness.py:93`.

2. **GAP — COMPUTED, `paper.md:84–87`, `programs/search.cpp:165–167`, `run_checks.sh:13–20`.** The guard `if(p*p<=x)` evaluates the product as signed `int`. The run with arguments `23176 23176` starts at \(x=46351\) and reaches \(p=46349\). Its square is \(2,148,229,801>2,147,483,647\). Clang’s signed-overflow sanitizer stopped at line 165. The unsanitized output happened to match the table. Change the guard to `if (1LL*p*p <= x)` or `if (p <= x/p)`. With this guard the inner loop’s final multiplication is at most \(120040\lfloor\sqrt{120040}\rfloor<2^{31}\). Update the checksum for the corrected file. My corrected, sanitized sweep reproduced 1,523,926 searches, 12,023,806 visits and one winning row at 18,829. The capped reruns and all three Python output comparisons agreed.

3. **GAP — COMPUTED, `paper.md:116–117, 219`, `programs/local.py:126–140`.** The phrase “44 isolated cases” needs the precise test used. The program checks proper powers only in \([2n,t-1]\). At \(n=9380,H=5\) the sole mark is \(18764=4\cdot4691\), but \(18769=137^2\) lies in \([18760,18770]\). The shorter test suffices for the isolation proof because it needs \(L(t-1)=L(2n-1)\). State that the program uses this weaker exclusion, or change the test to `range(2*n,2*n+2*H+1)` and report 43. My counts for \(H=5,9,14\) were respectively \((4,0,0)\) at \(X=1000\) and \((39,1,0)\) at \(X=5000\) with the program’s filter. The full exclusion gives \((4,0,0)\) and \((38,1,0)\). All 44 window optima agreed, including the extra case with \(x=18763\) and defect one. The earlier filter gave 58 candidates.

**COMPUTED — CORRECT, remaining controls at `paper.md:219`.** For \(H=5\), I found the unique window winner \(x=2318\) with defect one at \(n=1158\), and the unrestricted table gives \(x=2332\) with defect zero. The closed endpoint \(2326=2\cdot1163\) is a second mark. At \(n=5025\), both defects are two at \(x=10054\). I also checked all twelve finite sieve forms by counting roots of \(u(u-1)\) directly modulo each LCM. For example, \(Y=10,M=2\) gives \(1/G=15/61\). At \(Y=10,M=210\) only \(d=1\) remains, so taking absolute values has no effect. All eleven nontrivial cases rejected the unsigned weights.

## What I did not check

I used Huber’s localization theorem and the prime number theorem as external inputs. I did not independently reprove the source’s localization estimates, inspect its ancillary archive, or verify the historical search log. Direct OEIS access failed, so I checked the indexed entry. The sandbox denied the requested reduction in scheduling priority. I ran the checks sequentially and did not execute the release’s in-place shell wrapper. I verified the manifest and ran the relevant computations in the working folder. I did not enumerate every tied row beyond the record cases, perform formal verification, or determine unrestricted defects beyond 30,000.
