# Referee report on *Uniform exponential moments for height times width divided by tree size*, version 1

> *Editorial note (2026-12-30, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of version 1 of [AMR-2026-392](../papers/tree-height-width/paper.md), version 1 in a separate session of the same kind of system as the author of the verified draft. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer checked the limiting argument and independently reproduced the rational bounds for the binary limit and the universal upper bound. No further proof repair was required. The publication edits received no further referee review. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. The original report heading, where present, is replaced by the publication heading. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `09ab2e8eed95d9311f6812562d816a8a256f57d94bb9ee343c1bcd4822250522`.

CORRECT

**PROVED — CORRECT.** Theorem 1 establishes \(S\le C<\infty\) and a uniform exponential moment for every real \(t<1/4\). Theorem 2 establishes the stated limit for every law satisfying its hypotheses. The binary specialization gives the positive series and the truncation bound in §4.

**COMPUTED — CORRECT.** Independent rational bounds and a rerun of both supplied programs give

\[
1.57626<B<1.57710,\qquad B\le S\le C<3.02536.
\]

The upper endpoint for \(B\) is close to the claimed decimal cutoff. My independent upper bound was approximately \(1.5770994948157513\). The comparison with \(1.57710\) used exact rational arithmetic.

**OPEN.** The proof leaves the value of \(S\), the equality \(B=S\), attainment, and the identification of any maximizing laws unresolved. The abstract accurately describes the scope of the result.

## 1. Source and quantifiers

**PROVED — CORRECT. `paper.md`, lines 9, 13–19, 176–177.** I read the cited preprint’s definitions, Theorem 1.1, and question (1). The supremum ranges over all probability laws on \(\{0,1,\ldots\}\). The expectation uses the unconditioned tree and counts only finite outcomes. Height is the largest distance from the root, and width includes generation zero. In particular, a singleton contributes zero. The source separately asks for finiteness, the value, and attainment including the maximizing laws. The paper answers the first question. [Donderwinkel and Khanfir, pp. 1, 5–6](https://arxiv.org/pdf/2501.00458v1)

The source’s Theorem 1.1 uses \(n\ge3\) with positive conditioning probability and gives \(230s^{-2/13}\) on the \(n\log n\) scale. Even after clipping the bound at one, its integral diverges at infinity. The sentence on line 19 correctly refers to the integral of the bound. [Donderwinkel and Khanfir, Theorem 1.1](https://arxiv.org/pdf/2501.00458v1)

The weight transformation cited on line 45 agrees with Janson’s formulas on taking \(a=1/\phi(x)\) and \(b=x\) in his notation. The factor on a tree of size \(n\) is \(a^n b^{n-1}\). [Janson, §4, equations (4.1)–(4.6)](https://arxiv.org/pdf/1112.0510)

## 2. Theorem 1

### 2.1. Extinction, change of law and integral identity

**PROVED — CORRECT. `paper.md`, lines 36–54.** If \(\mu(0)=0\), every generation is nonempty almost surely and \(Y=0\). Otherwise, iteration of \(\phi\) from zero gives the extinction probability \(q\) as the least fixed point, with \(q\ge\mu(0)>0\). Each generation is finite almost surely by induction, so finite size and extinction agree almost surely.

For \(0<x<q\), continuity and minimality give \(\phi(x)>x\). Convexity gives

\[
0\le\phi'(x)\le\frac{q-\phi(x)}{q-x}<1.
\]

In particular, \(\phi'(q-)\le1\) even when \(q=1\), by passing to the limit in the derivative bound. This deals with the only endpoint at which an infinite original mean might otherwise cause trouble. For \(q<1\) all derivatives needed at \(q\) are interior derivatives.

Set \(s=x/\phi(x)\), \(b=x\phi'(x)/\phi(x)\) and \(d=1-b\). Then \(0\le b<1\), \(ds/s=d\,dx/x\), and \(s\) increases from zero to one. The tilted law has mean \(b\), so \(\mathbb P_x(Z_h>0)\le b^h\) proves almost sure extinction. For a finite ordered tree \(T\) of size \(n\),

\[
\mathbb P_x(T)
=\mathbb P_\mu(T)\frac{x^{n-1}}{\phi(x)^n}
=\mathbb P_\mu(T)\frac{s^n}{x}.
\]

Here \(\sum_v \deg^+(v)=n-1\) counts every edge once. For each \(n\ge1\) and integer \(p\ge1\),

\[
\int_0^1 s^n\frac{(-\log s)^{p-1}}{(p-1)!}\frac{ds}{s}
=\int_0^\infty e^{-nu}\frac{u^{p-1}}{(p-1)!}\,du=n^{-p}.
\]

Summing over finite trees by Tonelli and using \(x\,ds/s=d\,dx\) proves lines 50–51. In particular, the original finite-tree mass is retained even when \(q<1\). For the boundary law \(\delta_0\) one has \(q=1,b=0,d=1,s=x\), and the identity gives the correct singleton expectation.

### 2.2. First hit of a width threshold

**PROVED — CORRECT. `paper.md`, lines 56–61.** Since \(\phi(q)=q\), the law \(\mu_q(i)=\mu(i)q^{i-1}\) is normalized, with mean \(\phi'(q-)\le1\). The generation process under this law is an integrable nonnegative supermartingale. For the first hit \(\sigma\) of \([k,\infty)\),

\[
k\,\mathbb P_q(\sigma\le n)
\le\mathbb E_q Z_{\sigma\wedge n}\le1.
\]

Only bounded stopping times occur here. Taking the increasing limit of the events proves the infinite-horizon bound.

In an exposed prefix ending at the first hit with \(z\ge k\) frontier vertices and \(a\) earlier vertices, the parent counts sum to \(a+z-1\). The likelihood ratio is therefore

\[
\prod_{\text{exposed }v}\frac{\mu_x(i_v)}{\mu_q(i_v)}
=s^a(x/q)^{z-1}\le(x/q)^{k-1}.
\]

The prefix includes no offspring draws for the frontier. Its continuation has total probability one under each law. First-hit prefixes are disjoint, and overshooting \(k\) decreases the upper bound on the ratio. For \(k=1\) the empty prefix has \(a=0,z=1\) and gives equality. Summation proves \(u_k(x)=(x/q)^{k-1}/k\).

### 2.3. Joint tail and first moment

**PROVED — CORRECT. `paper.md`, lines 64–79.** The event \(H>t\) requires \(Z_{\lfloor t\rfloor+1}\ge1\). For \(0<b<1\), \(\log b\le b-1=-d\), and for \(b=0\) survival to every positive generation has probability zero. Thus the joint probability is at most \(\min(u,e^{-dt})\), where \(u=u_k(x)\). Integration up to and after \(\log(1/u)/d\) gives

\[
d\,\mathbb E_x[H;W\ge k]\le u\log(1/u)+u.
\]

This also holds at \(u=1\), when the first interval has length zero. Applying the integral identity at \(p=1\), using \(y=x/q\), gives

\[
\mathbb E_\mu[H/N;N<\infty,W\ge k]
\le \frac qk\left(\frac{1+\log k}{k}+\frac{k-1}{k^2}\right)
=q\,\frac{2-1/k+\log k}{k^2}.
\]

On each finite tree exactly \(W\) indicators in the sum over \(k\) equal one. Thus \(F(\mu)\le qC\le C\). The series converges by comparison with \((2+\log k)/k^2\).

### 2.4. Higher moments and abstract

**PROVED — CORRECT. `paper.md`, lines 9, 21–28, 81–96.** Differentiation inside \(0<x<q\) gives \(x b'(x)=\mathop{\mathrm{Var}}\nolimits_x(\xi)\ge0\). Hence \(d\) is nonincreasing, and integration up to the endpoint where \(s(q)=1\) yields

\[
-\log s(x)=\int_x^q d(v)\frac{dv}{v}\le d(x)\log(q/x).
\]

The geometric mean bound on the joint tail gives

\[
\mathbb E_x[H^p;W\ge k]
\le \sqrt u\int_0^\infty p t^{p-1}e^{-dt/2}\,dt
=\sqrt u\,p!(2/d)^p.
\]

The factor \(d(-\log s)^{p-1}\) in the integral identity cancels all \(p\) inverse powers of \(d\) in this bound. The remaining integral is

\[
\int_0^1 y^{(k-1)/2}
\frac{\log^{p-1}(1/y)}{(p-1)!}\,dy
=\left(\frac{2}{k+1}\right)^p.
\]

Consequently the restricted moment is at most \(q\,p!4^p/[\sqrt k(k+1)^p]\). The discrete identity for \(W^p\) uses increments \(k^p-(k-1)^p\le p k^{p-1}\). Since \(k^{p-1}/[\sqrt k(k+1)^p]\le k^{-3/2}\), the asserted bound follows. In particular,

\[
\sup_\mu\mathbb E_\mu e^{tY}
\le 1+\zeta(3/2)\frac{4t}{(1-4t)^2}
\quad(0\le t<1/4).
\]

For negative \(t\) the expectation is at most one. The abstract’s quantifier over every rate below \(1/4\) is justified.

## 3. Theorem 2

### 3.1. Stretching and convergence of widths

**PROVED — CORRECT. `paper.md`, lines 100–115.** Write \(g\) for the generating function of \(\nu\). If \(\nu=\delta_0\), then \(g=1\). Otherwise there is positive mass at a degree at least two, and \(g\) is strictly convex on \((0,1)\). Its tangent at one gives \(g(x)>1+g'(1)(x-1)\ge x\) there, with \(g(0)>0\). The skeleton is finite almost surely, also in the critical case.

For \(\lambda=-\log(1-\epsilon)\),

\[
\mathbb P(G_v>m)=e^{-m\lambda}=(1-\epsilon)^m,\quad m\ge0.
\]

A string of \(m-1\) unary outcomes followed by \(i\) children from \(\nu\) has probability \((1-\epsilon)^{m-1}\epsilon\nu(i)\). Independence over the skeleton proves the proposed law. The ceiling gives \(E_v\le\lambda G_v<E_v+\lambda\) almost surely, and \(\epsilon/\lambda\to1\).

On a finite skeleton the death time of \(v\) is the sum of the lifetimes on the path through \(v\). Ancestor and descendant deaths are strictly ordered. For incomparable vertices, conditioning on all but one lifetime on a nonshared part of the paths excludes equality almost surely. Thus the finite list of distinct death times has a positive minimum separation whenever there are at least two deaths. Simultaneous births of siblings are one replacement event. All scaled discrete endpoints converge, so eventually every pair of deaths has the same order as in continuous time. Each discrete interval between successive distinct integer endpoints contains an integer depth, including the left endpoint. The two processes therefore visit the same population counts and \(W=V\) eventually.

The last discrete endpoint is \(H+1\), and the sum of chain lengths is \(N\). Thus \(\epsilon H\to D\), \(\epsilon N\to A>0\), and \(Y\to DV/A\) almost surely. The uniform second moment from Theorem 1 bounds \(\mathbb E[Y;Y>R]\) by a constant divided by \(R\). This proves convergence of expectations without any finite-mean assumption on the skeleton size.

### 3.2. Conditioning on the stopped walk

**PROVED — CORRECT. `paper.md`, lines 117 and 100–105.** With \(s\) live vertices, the joint density of the next waiting time \(t\) and a specified winning vertex is \(e^{-st}\,dt\). The winner is uniform and independent of the waiting time. Unrevealed offspring are independent of this race, and memorylessness renews the surviving clocks. Iteration therefore gives independent mean-one exponential variables \(U_j\) after scaling the waits by \(S_j\), conditional on the count path including its stopping length. The count decreases by at most one at each step and the finite skeleton ends at zero. Thus

\[
D=\sum_{j<L}U_j/S_j,\qquad A=\sum_{j<L}U_j,\qquad V=M.
\]

Given the walk, the \(L\) ratios \(U_j/A\) are exchangeable and sum to one. Their conditional means are \(1/L\). This proves the formula and the inequality by taking limits of \(F(\mu_\epsilon)\le S\). For \(\nu=\delta_0\), \(L=M=S_0=1\) and the limit is one, in agreement with \(Y=(G-1)/G\) for a single chain.

## 4. Binary law and truncation

### 4.1. Killed walk and occupation counts

**PROVED — CORRECT. `paper.md`, lines 121–134.** For \(s=2x/(1+x^2)\in(0,1)\), the two characteristic roots of the boundary recurrence are \(x,x^{-1}\). Imposing \(f_0=1,f_k=0\) gives

\[
f_j=\frac{x^j-x^{2k-j}}{1-x^{2k}}.
\]

A difference with zero boundary data has maximum absolute value at most \(s\) times that maximum, so the solution is unique. As \(k\) increases, the successful paths exhaust the finite paths hitting zero. This yields \(x^j\) without the upper boundary.

A marked visit to \(j\) splits a successful path into an interior prefix from 1 to \(j\) and a continuation from \(j\) to 0 avoiding \(k\). Reversal and one final downward step biject the prefixes with paths from \(j\) killed at zero before \(k\). Their discounted weights gain a factor \(s/2\), including the empty prefix for \(j=1\). The continuation independently contributes \(f_j\). The product is \(2f_j^2/s\), and letting \(k\) increase gives \(2x^{2j}/s\).

### 4.2. Positive expansion

**PROVED — CORRECT. `paper.md`, lines 136–150.** For each path, \(1/L=\int_0^1s^L\,ds/s\). For a visit to \(j\), exactly the first \(j\) levels \(k\) of the maximum expansion are automatic. They contribute \(\sum_j C_j/L=1\). For \(j<k\), the complementary event gives \(x^{2j}-f_j^2\) after removing the factor \(2/s\). With \(a=x^{2k}\), \(b=x^{2j}\),

\[
b-\frac{b(1-a/b)^2}{(1-a)^2}
=(1-b)\left(\frac{a}{1-a}+
\frac{a(1-a/b)}{(1-a)^2}\right).
\]

Expanding the two denominators gives the positive integrands in line 141. Since \(2\,ds/s^2=(1-x^2)\,dx/x^2\), the term with \(n=kr\) integrates to

\[
\frac{(1+r)(D_n-D_{n+j})-r(D_{n+k-j}-D_{n+k})}{j},
\quad
D_n=\frac1{2n-1}-\frac1{2n+1}.
\]

Tonelli applies to the positive integrands before expanding each finite difference. No interchange of separate divergent signed series is required.

### 4.3. Analytic remainder

**PROVED — CORRECT. `paper.md`, lines 152–158.** For integer \(K\ge1\) and omitted \(n\ge K+1\), \(n/(n-1/2)\le c=1+1/(2K+1)\). Differentiating \(D(t)=\tfrac12\int_{-1/2}^{1/2}(t+v)^{-2}\,dv\) bounds \(-D'(t)\) by \(c^3/n^3\) and \(D''(t)\) by \(3c^4/n^4\) for \(t\ge n\). The mixed difference is exactly

\[
D_n-D_{n+j}-D_{n+k-j}+D_{n+k}
=\int_0^j\int_0^{k-j} D''(n+u+v)\,dv\,du.
\]

After division by \(j\), the first difference contributes at most \(c^3/n^3\) and the mixed term at most \(3rc^4(k-j)/n^4\). Summing uses \(\sum_{j<k}(k-j)=k(k-1)/2\) and \(rk=n\), giving line 155.

For fixed \(r\), summation starts at \(\max(2,\lfloor K/r\rfloor+1)\). The majorant \(1/[k(k+1)]\) telescopes to at most \(1/(\lfloor K/r\rfloor+1)\le r/K\), including \(r>K\). Finally \(\sum_{r=1}^5 r^{-2}+1/5=5989/3600<5/3\). The claimed tail follows.

## 5. Arithmetic and reproducibility

### 5.1. Universal series

**PROVED — CORRECT. `paper.md`, lines 162–168; `programs/bounds.py`, lines 5–23.** The summand majorant \((2+\log x)/x^2\) decreases on \([1,\infty)\) and integrates from \(m\) to infinity to \((3+\log m)/m\). For \(1\le z\le2\), \(t=(z-1)/(z+1)\le1/3\). The omitted powers in \(2\mathop{\mathrm{atanh}}\nolimitst\) start at 27, so replacing every remaining denominator by 27 gives the stated upper bound. The code’s `1 + floor` strictly increases even an exactly integral scaled term, which is safe.

**COMPUTED — CORRECT.** My independent program used odd powers through 31, bounded the remainder by \(2t^{33}/(1-t^2)\), and rounded each upper summand up in units of \(10^{-14}\). For \(1\le k\le4096\) plus the integral tail, the resulting rational upper bound was

\[
\frac{6609951223230141795919750378239768421}
{2184847955890125766683300000000000000}
<3.02536.
\]

### 5.2. Binary interval

**PROVED — CORRECT. `paper.md`, line 170; `programs/bounds.py`, lines 26–49.** Put \(T=10^{20}\), \(d_i=\lfloor TD_i\rfloor\), and \(\alpha=1+2r\). The positive coefficients of the numerator sum to \(\alpha\), as do the absolute values of the negative coefficients. If \(P\) is the exact scaled numerator and \(P_d\) uses \(d_i\), then \(-\alpha<P-P_d<\alpha\). Consequently

\[
0\le \frac Pj-\left\lfloor\frac{P_d-\alpha}{j}\right\rfloor
<\frac{2\alpha}{j}+1\le 3+4r.
\]

This includes \(j=1\) and works even for a negative intermediate integer. The largest accessed index is \(n+k\le2K\). The loops cover every \(k\ge2,r\ge1,kr\le K,1\le j<k\) once.

**COMPUTED — CORRECT. `output/bounds.txt`, lines 1–5.** I reran the supplied calculation and independently enumerated by \(n=2,\ldots,5000\) and its divisors \(k\ge2\). My calculation rounded each of the four signed contributions separately after including its coefficient and division by \(j\). For example, for \(k=2,r=1,j=1\), the exact unscaled summand is \(2D_2-3D_3+D_4=8/63\). The four floors give a lower bound with loss less than four scaled units per triple.

| Quantity | Exact result |
|---|---:|
| Triples retained | 20,522,428 |
| Supplied lower numerator including baseline | 157626586147160638979 |
| Supplied rounding allowance | 438237888 |
| Independent lower numerator including baseline | 157626586147159967881 |
| Independent rounding allowance | 82,089,712 |

Both numerators use denominator \(10^{20}\). For the independent numerator \(P_*\), I checked by rational comparison that

\[
1.57626<\frac{P_*}{10^{20}}
<\frac{P_*+82089712}{10^{20}}
+\frac{5}{15000}\left[\left(\frac{10002}{10001}\right)^3+
\frac32\left(\frac{10002}{10001}\right)^4\right]
<1.57710.
\]

The analytic remainder supplies the infinite range beyond the computation.

### 5.3. Finite checks

**COMPUTED — CORRECT. `paper.md`, line 172; `programs/checks.py`, lines 6–100 and 127–153; `output/checks.txt`, lines 1, 3–5.**

- **First hits.** The supplied grid has \(5\cdot3\cdot7\cdot8=840\) cases. The supercritical original law has probabilities \(1/4,3/4\) at \(0,2\) and least fixed point \(1/3\). My program used multinomial transition probabilities and iterated the probability of avoiding the threshold backward from a vector of ones. I checked all 840 cases and another 168 for the critical law with masses \(12/15,1/15,2/15\) at \(0,3,6\). The three \(x/q\) values were \(1/4,1/2,3/4\), the levels \(2,\ldots,8\), and the horizons \(1,\ldots,8\). All 1,008 inequalities held. The supplied star identity on lines 97–99 follows by multiplying the root likelihood by the \(i\) leaf likelihoods.
- **Stopped walks.** I enumerated every sign string up to length 17 with the last step fixed downward, requiring strict positivity before the last step and ending at zero. This gave 626 walks through length 15 and 2,056 through length 17. For a separate calculation through length 151, I counted paths under each cap \(m=1,\ldots,76\), accumulating reciprocal-state sums, then differenced adjacent caps to isolate paths of maximum \(m\). A path reaching \(m\) needs at least \(2m-1\) steps to finish, so the last cap suffices. Crediting the baseline one on the tail gave a rational strictly between \(1.45400402147072\) and \(1.45400402147073\). The supplied recursion’s pruning \(z\le\text{limit}-\text{length}\) follows from the minimum remaining descent time.
- **Occupation coefficients.** Independently, let \(a_{j,n}\) count paths from \(j\) first reaching zero at step \(n\) without hitting \(k\). Initialize \(a_{0,0}=1\), all other degree-zero entries zero, with zero boundary entries for positive degrees. Iterate \(a_{j,n}=a_{j-1,n-1}+a_{j+1,n-1}\) in the interior. I compared \(\sum_{i=1}^n a_{j,i}a_{j,n+1-i}\) with the total visits to \(j\) on enumerated successful paths of length \(n\) from one. All 765 comparisons agreed for \(2\le k\le10,\ 1\le j<k,\ 1\le n\le17\). This checks the square directly in the walk-length variable. The supplied program checks the transformed series in \(x\) through degree 15, for which longer walks cannot contribute because \(x(s/2)^L=x^{L+1}(1+x^2)^{-L}\).

**COMPUTED — CORRECT. `README.md`, lines 7–11; `run_checks.sh`, lines 3–12; `SHA256SUMS`, lines 1–7.** All seven manifest entries passed. I ran the two supplied Python bodies sequentially with assertions enabled under Python 3.9.6, capturing stdout in memory. Both outputs agreed byte for byte with the saved files. The independent programs were `independent.py` and `edge.py` in the assigned working folder.

## 6. What failed

**PROVED — CORRECT. `paper.md`, lines 115 and 172; `programs/checks.py`, lines 103–124 and 148–152.** The four faulty variants fail as described. None is needed in the proof.

1. **Spacing alone.** In vertex order \(0,\ldots,6\), use parents \((-,0,0,1,1,3,3)\) and lifetimes \((200,120,332,108,550,760,1000)/1000\). The sorted continuous deaths are \(0.200,0.320,0.428,0.532,0.870,1.188,1.428\). Every gap exceeds \(0.1\). With \(\epsilon=0.1\), the individual ceiling lengths are \((2,2,4,2,6,8,10)\), using \(0.1053605<-\log(0.9)<0.1053606\) from the logarithm series. The endpoints in vertex order are \((2,4,6,6,10,14,16)\). In continuous time vertex 3 branches while vertex 2 is still alive, giving four live vertices. At depth 6 the death of vertex 2 and branching of vertex 3 coincide, giving three. The proof uses eventual preservation of the whole death order on a fixed finite skeleton, which survives this example.
2. **Omitting the upper barrier on continuation.** At \(k=2,j=1\) the only successful path is \(1,0\). The exact transformed occupation is \(x^2/(1+x^2)\), whose degree-four coefficient is \(-1\). Replacing one \(f_1\) by \(x\) gives \((1+x^2)f_1x=x^2\), whose degree-four coefficient is zero.
3. **Rounding the finite lower estimate upward.** The length-151 baseline value is strictly less than \(1.45400402147073<1.454004021471\). The larger decimal cannot be certified by rounding that finite estimate upward. This control concerns the finite estimate itself.
4. **An extra power of \(x\).** For the critical binary law, \(q=1,x=1/2,k=2\), the tilted probability of two children is \(x^2/(1+x^2)=1/5\). The root’s offspring alone force width at least two on this event. The proposed stronger bound \(x^2/2=1/8\) fails.

I found no mathematical gap or counterexample to the stated results.

## 7. What I did not check

**OPEN — Scope of verification.** I checked the source passages used for the question and the weight change. The direct journal DOI page was inaccessible through the web tool. I verified the DOI against the [University of Groningen publication record](https://research.rug.nl/en/publications/tight-universal-bounds-on-the-height-times-the-width-of-random-tr/). I did not compare the full journal text, audit the search history in `paper.md` line 179, or reproduce the earlier grids and extrapolations mentioned on line 181.

I inspected the shell runner and verified its manifest and program outputs separately. I did not run the wrapper in the read-only release directory because line 5 creates a temporary directory there. The environment denied the requested `nice -n 15` priority change for the independent bounds run. The launched Python process continued and exited successfully. I did not retry the priority change.
