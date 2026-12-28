# Referee report on *Expected time to first elimination in multiplayer War*

> *Editorial note (2026-12-28, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on version 1 before the source edits of [AMR-2026-293](../papers/multiplayer-war/paper.md) in a separate session of the same kind of system as the author. The reviewer independently reproduced the four coefficient rows, solved the equations for all 1,185 states and checked all 715 hands. Another OpenAI Codex session checked the bounds and flagged the quotation, the drift attribution and a missing four-player reference. The supplied version already contained the requested quotation. No proof repair was required. The source and publication edits were not reviewed again. The reviewer’s own verification programs are not included. The heading is moved above the verdict or supplied where absent. The version reviewed is identified. The original verdict and line numbers refer to that text. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `adbcd59e6ccf24e07ca82498dc07cc016d6aba7900c5f1c55048b070ab2f0824`.

CORRECT

## Results

**CORRECT — PROVED, with an exact finite computation for four players.** The inequalities in the abstract hold for every positive integer starting vector in the stated ranges. The dependence on \(m\) is optimal in order. The four-player drift bounds are sharp, and the examples establish both directions of error. I found no missing case or unsupported mathematical claim in the abstract or proof.

**CORRECT — COMPUTED.** I independently reproduced all four rows of the polynomial certificate, solved the first-step equations for all 1,185 stated hands, and checked all 715 hands in the drift grid. Both released programs also reproduced their archived outputs byte for byte.

**OPEN.** The exact infimum and supremum of \(E/f^*\) for four players are undetermined by this argument. The sharpness claim at lines 15 and 131–178 concerns the one-step drift.

Line references below refer to `paper.md` unless a program is named.

## 1. Source, stopping time and normalization

**CORRECT — PROVED. Lines 9, 19–38, 62 and 190.**

I read Definition 2.1, the relevant parts of Sections 5.1–5.2, and Problem 6.1 in [Adjei, Krishnan and Mossel, *Multiplayer Games of War*, v4](https://arxiv.org/pdf/2409.05201v4). I also checked [Problem 6.1 in v2, p. 23](https://arxiv.org/pdf/2409.05201v2#page=23). Both versions ask for a relationship between the approximation and the expected time until some player loses their cards. The quotation at line 21 agrees with v4.

While all \(m\) hands are positive, the source chooses uniformly among all players. The winner gains \(m-1\) and each other player loses one. Independent uniform draws therefore realize the required transition law up to and including the first round that creates a zero. Several hands may reach zero together. The recurrence \(E(x)=1+m^{-1}\sum_i E(x+v_i)\) with zero boundary counts this round. The source explicitly distinguishes this time from the time to a single winner. [Definition 2.1](https://arxiv.org/pdf/2409.05201v4#page=3) · [Sections 5–5.1](https://arxiv.org/pdf/2409.05201v4#page=15)

The displayed definition of \(k\) in the source gives \(k=P-m^{-1}\sum_iP(x+v_i)=K\). Its interior formula is \(c_mP/K\), with \(c_m=m(m-1)/(4m-6)\), and its boundary value is zero. These agree with lines 31–38. Section 5.2 also states and argues for the nonnegative drift cited at line 38. The report derives its comparisons independently of that argument. [Section 5.2](https://arxiv.org/pdf/2409.05201v4#page=16) · [Problem 6.1](https://arxiv.org/pdf/2409.05201v4#page=23)

## 2. Product identity, integrability and stopping

**CORRECT — PROVED. Lines 42–62.**

Write \(a=x_1\le b=x_2\le c=x_3\le\cdots\), \(d=m-1\), and \(y_j=x_j-1\). The product after winner \(i\) is \((y_i+m)\prod_{j\ne i}y_j\). Averaging yields
\[
\prod_j y_j+\sum_i\prod_{j\ne i}y_j.
\]
Dividing by \(P\) gives the probability of zero or one success for independent Bernoulli trials of parameters \(1/x_j\). Hence \(q=K/P\) is the probability of at least two successes. In particular \(q\ge1/(ab)>0\), even when some parameters equal one, and \(f^*=c_m/q\).

For \(\Delta_i=m\mathbf1_{\{I=i\}}-1\), direct averaging gives
\[
\mathbb E\Delta_i=0,\qquad
\mathbb E\Delta_i^2=m-1,\qquad
\mathbb E\Delta_i\Delta_j=-1\quad(i\ne j).
\]
Thus \(D(X_1X_2)=1\) in the interior. For \(\sigma=T\wedge n\), summing the conditional differences gives
\[
\mathbb E[X_1(\sigma)X_2(\sigma)]=ab-\mathbb E\sigma\ge0.
\]
Monotone convergence gives \(\mathbb ET\le ab\), hence almost sure finiteness. Every hand can lose at most one per round, so \(T\ge a\).

On the fixed-total simplex, \(g\) and its interior drift are bounded. The truncated sum of drifts is bounded in absolute value by \(T\sup|Dg|\), which is integrable. Dominated convergence on both sides proves
\[
g(x)-\mathbb E_xg(X(T))
=\mathbb E_x\sum_{t<T}Dg(X(t)).
\]
For \(m=3\), expansion of the successor product gives \(K=\sum_i x_i-2\). This factor is constant at fixed total and positive for all interior starts. The product is zero on the boundary, so \(DF=1\) also when a step can eliminate a player. Since \(c_3=1\), the stopping identity yields \(E=F=f^*\).

## 3. Lower comparison

**CORRECT — PROVED. Lines 66–86.**

Set \(R=\sum_{j>1}x_j^{-1}\), \(S=\sum_{j>1}x_j^{-2}\), and \(u=dE\). Applying the stopping identity to each coordinate and its squared displacement from the initial value gives
\[
\mathbb E X_i(T)=x_i,\qquad
\mathbb E(X_i(T)-x_i)^2=u.
\]
Let \(A\) mean that at least one coordinate \(j>1\) vanishes at \(T\). Pointwise,
\[
\mathbf1_A\le\sum_{j>1}\frac{(X_j(T)-x_j)^2}{x_j^2}.
\]
This still holds for simultaneous eliminations. Since \(X_1(T)=0\) off \(A\), Cauchy–Schwarz gives
\[
a^2\le(a^2+u)\Pr(A)\le a^2uS+u^2S.
\]
If \(u<a/(2R)\), using \(S\le R/a\) in the first term and \(S\le R^2\) in the second makes the sum less than \(3a^2/4\), a contradiction.

The first Bernoulli success together with at least one other gives
\[
q\ge\frac1a\left(1-\prod_{j>1}(1-1/x_j)\right)
\ge\frac{R}{a(1+R)}.
\]
Indeed \(1-s\le(1+s)^{-1}\) on \([0,1]\) and \(\prod_{j>1}(1+1/x_j)\ge1+R\). Combining \(E\ge a\) and \(E\ge a/(2dR)\) yields
\[
Eq\ge\frac{\max(R,1/(2d))}{1+R}\ge\frac1{2d+1}.
\]
The last expression before the inequality decreases up to \(R=1/(2d)\) and increases thereafter. This proves the lower comparison at line 12.

## 4. Upper comparison and dependence on \(m\)

### Joint survival

**CORRECT — PROVED. Lines 90–97.**

Continue the independent winner sequence indefinitely. For one coordinate let \(u_t(z)\) be survival through time \(t\), including the initial time. Using the same increments from different starts proves monotonicity in \(z\).

For a subset \(J\), prove the product upper bound by induction on \(t\). The initial and zero-coordinate cases are immediate. Write \(A_j=u_t(x_j-1)\) and \(B_j=u_t(x_j+d)-A_j\ge0\). Conditioning on the first winner and applying the induction hypothesis gives at most
\[
\prod_{j\in J}A_j+
\frac1m\sum_{j\in J}B_j\prod_{k\in J\setminus\{j\}}A_k.
\]
This includes the possibility that the winner lies outside \(J\). Expanding \(\prod_{j\in J}(A_j+B_j/m)\) gives these terms and further nonnegative terms. Each factor equals \(u_{t+1}(x_j)\). The induction applies to unrestricted coordinates, so elimination outside \(J\) causes no problem.

### One-coordinate survival and summation

**CORRECT — PROVED. Lines 99–113.**

For integer \(t\ge d\), let \(L=\sqrt{dt+d^2}\). For \(0<z<L\) stop at \(\rho\), the earlier of time \(t\) and exit from \((0,L)\). The conditional mean decrease of \(G(w)=2Lw-w^2\) is \(d\). A downward exit lands exactly at zero by integrality. An upward exit has overshoot at most \(d\), so
\[
G(Z_\rho)=L^2-(Z_\rho-L)^2\ge dt.
\]
If there is no exit by time \(t\), then \(G(Z_\rho)\ge0\) and \(d\rho=dt\). All cases give a nonnegative stopped quantity, and survival implies \(G(Z_\rho)+d\rho\ge dt\). Bounded stopping yields
\[
dt\,u_t(z)\le G(z)\le2Lz,\qquad
u_t(z)\le\min(1,2\sqrt2\,z/\sqrt{dt}).
\]
For \(z\ge L\) the second bound is trivial, and at zero it holds by definition.

In \(E=\sum_{t\ge0}\Pr(T>t)\), the first \(d\) terms contribute at most \(d\le a\) if \(a\ge d\). Otherwise the first \(a\) terms contribute at most \(a\), and the remaining \(d-a\) terms contribute at most \((d-a)a/m\), since survival through time \(a\) requires a win by the first player by then.

For later times use \(a,b,c\), enlarging \(b\) to \(c\) in its survival bound. Put \(A=2\sqrt2\,a/\sqrt d\) and \(C=2\sqrt2\,c/\sqrt d\). The decreasing majorant has integral
\[
\int_0^{C^2}At^{-1/2}\,dt+
\int_{C^2}^{\infty}AC^2t^{-3/2}\,dt
=4AC=\frac{32ac}{d}.
\]
The sum from \(d\ge1\) is at most this integral, including when \(C^2<d\). Thus \(E\le2a+32ac/d\).

### Combining the bounds

**CORRECT — PROVED. Lines 115–127.**

For \(r=\sum_{j\ge3}1/x_j\), the expected success count bounds \(2q\) from above by \(m/a\). The pair union bound gives
\[
q\le\frac1{ab}+\left(\frac1a+\frac1b\right)r+\frac{r^2}{2}
\le\frac1{ab}+\frac{m+2}{2a}r,
\]
using \(ar\le cr\le m-2\). With \(w=\min(q,(m+2)r/(2a))\), either choice of the minimum gives \(q\le1/(ab)+w\). Hence
\[
Eq\le\frac E{ab}+Ew
\le1+m+\frac{16(m+2)(m-2)}{m-1}\le19m.
\]
For the final step, the difference after multiplying by \(m-1\) is \(2m^2-19m+65\), positive because its leading coefficient is positive and its discriminant is \(-159\). This covers \(m=4\). Substitution of \(f^*=c_m/q\) proves the upper comparison.

### Optimal orders

**CORRECT — PROVED. Lines 9–15 and 129.**

With at least two singleton hands, \(T=1\) and \(q=1\), so \(E/f^*=1/c_m\). With \(m\) hands of size \(m\), \(T\ge m\) and
\[
q\ge\binom m2m^{-2}(1-1/m)^{m-2}
>\frac{m-1}{6m}\ge\frac18\qquad(m\ge4).
\]
Here \((1+1/(m-1))^{m-2}<e<3\). Thus the latter ratio is at least \(m/(8c_m)\). Since \(c_m\sim m/4\), the two examples and the universal bounds give infimum of order \(1/m\) and supremum of order \(1\) over positive starts. The abstract claims precisely these orders.

## 5. Four-player certificate and examples

### Cases and denominator clearing

**CORRECT — PROVED. Lines 133–158.**

For four players, \(K\) equals the sum of products \(\prod_{j\in A}(x_j-1)\) over \(|A|\le2\). This follows by grouping the Bernoulli outcomes with at least two successes according to their failures. It gives \(K\ge1\) in the interior.

With at least two singletons, \(F=1\) and every successor has a zero. With exactly one singleton, only its win leaves all hands positive. With no singleton, every winner does. Sorting and taking the first offset from two followed by consecutive differences gives nonnegative gaps in every remaining case, including ties. The fixed leading singleton is omitted from the gap list.

Using the paper's \(H,W_i,N\), every retained denominator is positive and omitted successors contribute zero. Thus
\[
DF=\frac{N}{4H},\quad
DF-\frac5{11}=\frac{11N-20H}{44H},\quad
\frac43-DF=\frac{16H-3N}{12H}.
\]
The required signs are exactly those at line 158.

### Full coefficient check

**CORRECT — COMPUTED. Lines 160–169, `programs/gaps.py` lines 5–75 and `output/gaps.txt`.**

I used a separate integer polynomial ring and formed \(K\) directly from all four successor products. For each retained state \(z\), I used
\[
K(z)=\frac{4P(z)-\sum_{i=1}^4P(z+v_i)}4.
\]
I expanded \(N,H,L,U\) without a degree cutoff. The following are my results for successive gaps.

| Gaps | Polynomial | Positive | Negative | Total degree | Constant | Sum |
|---|---|---:|---:|---:|---:|---:|
| 3 | \(L\) | 31 | 0 | 4 | 540 | 36,864 |
| 3 | \(U\) | 28 | 0 | 4 | 148 | 4,752 |
| 4 | \(L\) | 930 | 0 | 10 | 0 | 51,193,177,344 |
| 4 | \(U\) | 928 | 0 | 10 | 72,500 | 22,953,182,592 |

All entries agree. A complete reproduction of the sign computation using Python and SymPy follows.

```python
from math import prod
from sympy import ZZ
from sympy.polys.rings import ring

def moves(x):
    return [tuple(v - 1 + len(x) * (i == j) for j, v in enumerate(x))
            for i in range(len(x))]

def check(n, ordered):
    R, *u = ring(" ".join("u" + str(i) for i in range(n)), ZZ)
    x = ([1] if n == 3 else []) + [
        2 + (sum(u[:i+1]) if ordered else u[i]) for i in range(n)
    ]
    states = [x] + [z for z in moves(x) if 0 not in z]
    K = [(4 * prod(z) - sum(prod(y) for y in moves(z))) / 4
         for z in states]
    H = prod(K)
    N = sum((4 if i == 0 else -1) * prod(z) * prod(K[:i] + K[i+1:])
            for i, z in enumerate(states))
    for p in (11*N - 20*H, 16*H - 3*N):
        print(n, ordered, sum(v > 0 for v in p.values()),
              sum(v < 0 for v in p.values()), max(map(sum, p)),
              p.get((0,)*n, 0), sum(p.values()))

for n in (3, 4):
    for ordered in (True, False):
        check(n, ordered)
```

The release's `times_linear` distributes a constant term and raises one exponent for each slope. `times_k` includes the original polynomial once and each singleton and unordered pair once. `product` replaces just the selected \(K\) by \(P\) for \(W_i\). The final combination takes the union of supports. This covers all coefficients, including those surviving cancellation only in one summand. No grid restriction enters the sign proof.

### Drift extrema and time comparison

**CORRECT — PROVED using the preceding COMPUTED certificate. Lines 133–139 and 169–178.**

On nonnegative gaps the coefficient signs imply \(L\ge0\), and the two positive constants imply \(U>0\). The remaining multiple-singleton case gives \(DF=1\). At four twos, \(K=11\), \(P=16\), and every successor is a permutation of \((5,1,1,1)\) with \(F=1\). Thus \(DF=5/11\).

At \((1,b,b,b)\) with \(b\ge2\), the current \(K\) is \(3b^2-3b+1\). The sole interior successor is \((4,b-1,b-1,b-1)\), with \(K=3b^2-8\). Its product has a factor four canceled by the probability \(1/4\). Consequently
\[
DF=\frac{b^3}{3b^2-3b+1}-\frac{(b-1)^3}{3b^2-8}
=\left(\frac b3+\frac13\right)-\left(\frac b3-1\right)+O(b^{-1})
\longrightarrow\frac43.
\]
This proves the infimum and supremum, including nonattainment of the latter. Multiplication by \(6/5\) gives \(6/11\le Df^*<8/5\). Summing to \(T\) gives \(6E/11\le f^*\le8E/5\), equivalently \(5f^*/8\le E\le11f^*/6\). In fact the lower time comparison is strict for positive starts, since the first drift is already strictly below \(8/5\).

### Opposite errors

**CORRECT — PROVED. Lines 15 and 180.**

- At \((2,2,2,2)\), the next state has three singletons, so \(T=2\) surely. Here \(f^*=(6/5)(16/11)=96/55<2\).
- At \((1,2,2,2)\), a first-player win has probability \(1/4\) and produces \((4,1,1,1)\), which lasts one more round. Every other first-round outcome eliminates the first player. Thus \(E=1+1/4=5/4\). Here \(P=8\), \(K=7\), and \(f^*=48/35>5/4\).

## 6. Supplemental calculations and release checks

**CORRECT — PROVED for uniqueness, COMPUTED for the stated ranges. Line 184, `programs/walk.py` lines 7–114 and `output/walk.txt`.**

A homogeneous solution with zero boundary lifts from sorted hands to a symmetric function on labeled hands. Its drift vanishes, so the stopping identity makes its value zero everywhere. The finite square system is therefore invertible. Sorting successors preserves their multiplicities because the equations count each labeled winner separately.

I enumerated nondecreasing positive tuples by combinations with replacement at each total \(n=m,\ldots,m+12\). I formed an integer matrix with diagonal initialized to \(m\) and subtracted one for every interior successor in its sorted column. I solved against \(m\mathbf1\) by exact denominator-clearing linear algebra and verified the matrix residual exactly. I also computed the Bernoulli probability by summing products of \(x_j-1\) over failure sets of size at most \(m-2\), divided by \(P\).

| Players | Sorted states |
|---:|---:|
| 3 | 102 |
| 4 | 155 |
| 5 | 197 |
| 6 | 227 |
| 7 | 246 |
| 8 | 258 |
| **Total** | **1,185** |

All states passed \(qf^*=c_m\), \(a\le E\le ab\), and \(1/(2m-1)\le Eq\le19m\). I also checked \(E=f^*\) for three players and both improved time bounds for four.

Over the 715 sorted hands in \(\{1,\ldots,10\}^4\), my minimum \(Df^*\) was \(6/11\) at \((2,2,2,2)\) and my maximum was \(283323/197830\) at \((1,10,10,10)\). The additional drift values were
\[
\begin{array}{c|c}
x&Df^*(x)\\\hline
(1,1,30,30)&6/5\\
(2,2,30,30)&6967782/5446555\\
(1,102,102,102)&762252855/482211014
\end{array}
\]
The last fraction exceeds \(3/2\). Four twos give \(6/11=60/110<63/110\) and \(E=2\ne9/4\). Together with the two explicit examples, these reproduce all five rejected controls.

I verified all seven manifest entries and ran each released Python program separately with captured output. Both outputs matched the supplied files byte for byte. I kept the comparison in memory because `run_checks.sh` creates a temporary file in the read-only release directory.

## What failed

**CORRECT — COMPUTED. Line 184 and `programs/gaps.py` lines 32–40 and 65–75.** The alternative coefficient test with independent offsets from two fails for \(U\). I counted 3 negative coefficients in three variables and 24 in four. For example, the coefficient of \(u_1u_2u_3^2\) in the three-variable expansion is \(-4\). The four-variable expansion has coefficient \(-24\) at \(u_3^3u_4^3\) with the first two exponents zero. The successive-gap calculation removes these negative coefficients and covers every sorted hand. I found no failed claim in the proof.

## What I did not check

**OPEN — Scope of review.** I did not repeat the historical searches at line 186, audit the source's reductions from card games or its Hessian proof, or verify the provenance statements at line 5. I checked the cited source's walk, stopping convention, formula and question. I did not execute the shell wrapper in the release directory, test other Python versions, or independently optimize the four-player expected-time ratio.
