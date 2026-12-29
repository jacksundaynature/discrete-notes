# Unequal starting capitals and the probability of a draw on a random tree

2026-12-27 (version 1)

> **Status.** AMR-2026-379, version 1. Google Gemini (model gemini-4-neon-high, via Antigravity CLI) wrote the first solution of AMR-2026-379. OpenAI Codex then reworked the equality argument and wrote the proof, programs and text. Anthropic Claude commissioned the work. The comparison and equality criterion are analytic. The reversals for targets four through twelve are computer-assisted. Nothing in Lean. A separate OpenAI Codex session ([ANS-3151](../../reviews/ANS-3151-codex-review-AMR-2026-379.md)), the same kind of system as the author of the verified draft, reviewed an earlier draft and returned GAP. Another OpenAI Codex session checked the sources and overlap with earlier work and reviewed the revisions. The referee found that the equality argument applied row bounds to columns. The overlap reviewer checked the corrected strict endpoint comparisons and reproduced all nine reversals. The publication edits received no further referee review. No human has checked anything. There is no formal proof or claim of novelty.

## Abstract

For a target of three units, the probability of a draw is at least as high when the first player starts with one unit and the second with two as when their capitals are exchanged. This proves the second conjecture of Karmakar, Podder, Roy and Sadhukhan [1, §5, p. 17]. We characterize equality. A comparison of secant slopes proves the result even for offspring laws of infinite mean. For each target from four through twelve, the same two-point offspring law and symmetric edge weights reverse the inequality, as certified by integer arithmetic.

## 1. Game and result

A Galton–Watson tree has independent offspring counts with common law $`\chi`$ on the nonnegative integers. Give each edge an independent weight $`\delta\in\{-1,0,1\}`$ with probabilities $`(r,q,p)=(p_{-1},p_0,p_1)\ge0`$, summing to one, independently of the tree. Both players see the entire weighted tree. Starting at the root, they alternately choose a child and move there, adding the edge weight to their own capital. Reaching zero loses immediately and reaching $`\kappa`$ wins immediately. A player to move at a leaf loses. We use the capital boundary conditions of [1, §6.1 and (6.9)–(6.12)], so bankruptcy takes precedence on a move to a leaf.

For initial capitals $`i,j\in\{1,\ldots,\kappa-1\}`$ in order of play, let $`d_{ij}`$ be the probability that neither player can force a win. Each prefers a draw to a loss. The convention in [1, §3] that winners hurry and losers delay has no effect on this probability.

Section 5 of [1] fixes $`\kappa=3`$ on p. 12. Its second conjecture on p. 17 asks whether $`d_{12}\ge d_{21}`$. Monotonicity of winning chances alone does not determine the order of their differences.

**Theorem 1 (proved).** For $`\kappa=3`$, every offspring law and all admissible edge probabilities satisfy
```math
d_{12}\ge d_{21}.
```
Equality holds exactly when $`q=1`$ or both off-diagonal draw probabilities vanish. If $`p=0`$, the same conclusions hold for every integer $`\kappa\ge3`$.

## 2. From the game to four intervals

Put $`G(t)=\sum_{m\ge0}\chi(m)t^m`$. This is increasing in the weak sense, convex and continuous on the closed unit interval by uniform convergence. For a matrix $`X`$ indexed by interior capitals extend each row by $`X_{j,0}=0`$ and $`X_{j,\kappa}=1`$. Define
```math
T_{ij}(X)=\sum_{s=-1}^1 p_s(1-X_{j,i+s}),\qquad
g(X)_{ij}=G(T_{ij}(X)).
```
The reversal of indices records the change of turn. Start with the zero and all-ones matrices $`L_0,U_0`$ and iterate
```math
L_{n+1}=g(U_n),\qquad U_{n+1}=g(L_n).
```
At depth zero leave interior positions undecided, even at leaves. At depth $`n+1`$ test for a leaf and allow one move to a depth-$`n`$ position, judging boundary capitals immediately. Then $`L_n`$ gives the probability of a forced loss detected by this test and $`U_n`$ the probability of no detected forced win. Indeed, for a loss every child must yield a win for the opponent, while to exclude a win every child must avoid a loss for the opponent. Conditioning on the number of independent children gives the two generating functions, including the empty product at a leaf.

A forced win has a finite time bound on each fixed locally finite tree. Otherwise the tree of plays consistent with the winning strategy has arbitrarily long branches and hence an infinite path by finite branching. The same argument applies to a forced loss. If neither side can force a win, no move can leave the opponent with a forced loss, and some move must avoid giving the opponent a forced win. Otherwise the opponent could combine winning replies to every move, including the vacuous case of a leaf. Repeating such safe moves keeps play undecided forever. The detection events increase with depth, so continuity of $`G`$ gives, entrywise,
```math
L_n\uparrow L,\qquad U_n\downarrow U,\qquad
L=g(U),\quad U=g(L),\quad D=U-L=(d_{ij}).
```
This recovers the relevant part of [1, Theorem 4.1] directly.

Now set $`\kappa=3`$. Both limiting matrices satisfy
```math
X_{21}\le X_{11}\le X_{12},\qquad X_{21}\le X_{22}\le X_{12},
```
since the iteration preserves these inequalities. Indeed for such an $`X`$, the differences $`T_{i2}-T_{i1}`$ are nonnegative since row one dominates row two. Also
```math
T_{1j}(X)-T_{2j}(X)=rX_{j1}+q(X_{j2}-X_{j1})+p(1-X_{j2})\ge0.
```
This proves preservation by $`T`$ and $`g`$, starting from the constant matrices. Consequently both endpoints $`a=T(U)`$ and $`b=T(L)`$ have this ordering and $`a\le b`$. Write $`(h,x,y,z)=(d_{11},d_{12},d_{21},d_{22})`$. Then
```math
b-a=\begin{pmatrix}qh+px&qy+pz\\rh+qx&ry+qz\end{pmatrix},
\qquad d_{ij}=G(b_{ij})-G(a_{ij}).
```

## 3. Comparing the two draws

If $`y=0`$ the comparison follows. Otherwise $`b_{21}>a_{21}`$ and also $`b_{12}>a_{12}`$. Indeed, zero width at $`12`$ would give $`x=q=0`$, then $`h=0`$ and finally $`y=0`$.

Let $`s,t`$ be the secant slopes of $`G`$ on the intervals at $`12,21`$, respectively. A convex function's secant slope increases weakly with either endpoint, strictly for strict convexity and a strict change. This follows by applying the convex chord inequality to three ordered points, first raising the right endpoint and then the left. Hence $`s\ge t>0`$ and
```math
x=s(qy+pz),\qquad y=t(rh+qx),\qquad
h\le s(qh+px),\qquad z\ge t(ry+qz).
```
The inequalities include zero widths. Multiply the last two by $`tr`$ and $`sp`$, respectively, and substitute the first two equations:
```math
(1-qs)(y-qt x)\le stpr x,\qquad
(1-qt)(x-qs y)\ge stpr y.
```
Adding the two nonnegative slacks gives
```math
\big(1-q^2st+stpr\big)(x-y)\ge0.
```
If $`x<y`$, then $`qs\le x/y<1`$ and $`qt\le qs`$, making the coefficient positive. This contradiction proves the comparison. In particular the argument needs only an ordered pair $`L\le U`$ satisfying the two equations and the capital ordering, with an increasing convex function in place of the generating function.

### Equality

If both draws vanish, equality is immediate. For $`q=1`$ the capitals never change, so the two games on the same tree have identical outcomes. Suppose now that $`q<1`$ and $`x=y>0`$. Both nonnegative slacks vanish since their sum is zero, and $`qt\le qs\le1`$ by $`x=s(qy+pz)`$.

Some $`m\ge2`$ must have $`\chi(m)>0`$. Otherwise the tree is a single path. Finite paths end, and conditional on an infinite path each disjoint block of three edges has probability $`r^3+p^3>0`$ of three equal nonzero weights, independently across blocks. The probability of missing such a block in the first $`n`$ blocks is $`(1-r^3-p^3)^n\to0`$. Within such a block one player moves twice and must hit a boundary if play lasts that long. This rules out positive draws. Hence the strictly increasing, strictly convex term $`\chi(m)v^m`$ makes $`G`$ strictly increasing and strictly convex on $`[0,1]`$.

**Case $`r>0`$.** For both $`j=1,2`$ we have $`U_{j1}\ge U_{21}\ge y>0`$. The row difference in §2 gives
```math
T_{1j}(U)-T_{2j}(U)\ge rU_{j1}>0.
```
Thus $`a_{12}>a_{22}\ge a_{21}`$ and $`L_{1j}>L_{2j}`$ by strict increase of $`G`$. Since $`b_{12}\ge b_{21}`$, strict convexity gives $`s>t`$, whence $`qt<1`$. Consequently $`trh=y-qt x=(1-qt)y>0`$. The interval at $`11`$ has positive width since $`h>0`$. The first slack $`tr[s(qh+px)-h]`$ vanishes, so this interval has slope $`s`$. Yet $`a_{11}\le a_{12}`$ and
```math
b_{12}-b_{11}=q(L_{11}-L_{21})+p(L_{12}-L_{22})>0,
```
because $`x=s(qy+pz)>0`$ requires $`q+p>0`$. Strict convexity therefore makes the slope at $`11`$ strictly smaller than $`s`$, a contradiction.

**Case $`r=0`$.** Now $`p=1-q>0`$. For $`j=1,2`$ we have $`L_{j2}\le L_{12}=U_{12}-x\le1-x<1`$. Hence
```math
T_{1j}(L)-T_{2j}(L)\ge p(1-L_{j2})>0.
```
Thus $`b_{12}>b_{22}\ge b_{21}`$. Together with $`a_{12}\ge a_{21}`$ this gives $`s>t`$ and $`qt<1`$. But $`y=tqx`$ and $`x=y>0`$ force $`qt=1`$.

This proves the equality criterion. Finally when $`p=0`$, play from either starting pair stays at capitals at most two, so changing the target from three to any larger integer has no effect. ∎

## 4. A reversal at larger targets

**Proposition 2 (proved by finite computation).** Take $`G(v)=(3v^2+2v^{20})/5`$ and $`(r,q,p)=(1,48,1)/50`$. For every integer $`4\le\kappa\le12`$,
```math
d_{12}<0.026<0.028<d_{21}.
```
At target four a gain from two now leaves the next player facing an opponent with three. In particular the width at $`21`$ gains the term $`p d_{13}`$, which the two-by-two argument lacks.

**Certificate method.** For any matrices $`A,B`$ in the unit cube with $`g(B)\le A`$ and $`B\le g(A)`$, order reversal inductively gives $`L_n\le A`$ and $`B\le U_n`$. Thus $`B-A\le D`$. Conversely, rounding the lower iterates down and upper iterates up at each simultaneous update gives $`l\le L`$ and $`u\ge U`$, hence $`D\le u-l`$. The inner matrices need no mutual ordering. These bounds use finite inequalities and require no convergence-rate estimate.

For example, at target four take
```math
10^5 A=\begin{pmatrix}29829&31485&34606\\25363&29491&32943\\619&24939&29033\end{pmatrix},
\qquad
10^5 B=\begin{pmatrix}30059&33934&90798\\28162&29877&34313\\24695&25974&29117\end{pmatrix}.
```
Direct substitution gives entrywise margins above $`9\cdot10^{-7}`$ and $`3.5\cdot10^{-6}`$ respectively. After 600 outer steps at scale $`10^{10}`$, [direct.py](programs/direct.py) gives
```math
d_{12}\le 246061379/10^{10}<2799/10^5\le d_{21}.
```

For the entire range, [bounds.py](programs/bounds.py) uses scale $`M=10^{14}`$. At argument $`N/H`$ with $`H=50M`$, the scaled value before rounding is
```math
M(3N^2 H^{18}+2N^{20})/(5H^{20}).
```
After 1600 outer steps start $`A=l,B=u`$. Until both certificate inequalities pass, replace the pair simultaneously by $`\lceil Mg(B)\rceil/M+100/M`$ and $`\lfloor Mg(A)\rfloor/M-100/M`$ entrywise. The search takes at most ten updates for these nine cases. The program checks the unit cube, both inequalities and the stated bounds separately at each target. [Exact output](output/bounds.txt) gives integer numerators. ∎

## 5. Checks and scope

**Computed controls.** For the same offspring law at target three with $`(r,q,p)=(1,98,1)/100`$, the certified intervals lie inside $`(0.65435,0.65436)`$ and $`(0.27804,0.27805)`$ respectively. With two children surely and $`(r,q,p)=(1,36,3)/40`$, all four probabilities agree within $`10^{-8}`$ with [1, Table 1, p. 13]. Interchanging the two nonzero weight labels fails this benchmark. Lowering every entry of the displayed $`A`$ by $`0.005`$ fails the first certificate inequality.

Replacing the generating function by the increasing concave function $`1-(1-v)^3`$ at target three and weights $`(1,8,1)/10`$ reverses the comparison for the iteration limits. The same bounds give $`d_{12}<0.017`$ and $`d_{21}>0.176`$. Here the symbols denote differences of limits for a continuous map outside the offspring model.

**Scope.** The comparison at three is analytic. The computations cover the listed finite cases. We leave the sign for the example at every target above twelve unresolved. We did not check all simulation tables, the separate phase-transition conjecture or the full literature citing [1].

The row estimates used in the correction occur in [1, §6.7.1]. The [Lean formalization of the source](https://github.com/google-deepmind/formal-papers-2024/tree/main/arxiv/2406.00831) covers fixed points and special cases. Related fixed-point and draw criteria appear in [Holroyd and Martin](https://arxiv.org/abs/1904.04150), [multitype tree games](https://arxiv.org/abs/2103.08474) and [bond and site games](https://arxiv.org/abs/2303.11402). The comparison here concerns the widths of two distinct intervals even when both are positive.

## Reference

[1] Sayar Karmakar, Moumanti Podder, Souvik Roy and Soumyarup Sadhukhan, [Percolation games on rooted, edge-weighted random trees](https://arxiv.org/pdf/2406.00831), arXiv:2406.00831v2, 15 January 2025. See §§3–4, §5 pp. 12 and 17, and §6.

## Changes

Version 1, 2026-12-27. Corrected the equality proof in §3. The boundary estimates for $`X=L,U`$ concern rows, $`X_{1j}\ge G(r)`$ and $`X_{2j}\le G(1-p)`$, since $`T_{1j}\ge r`$ and $`T_{2j}\le1-p`$. The draft applied them to columns. For example, take $`G(v)=v^2`$ and $`r=p=1/2`$. With $`Y`$ the other matrix, $`Y_{11}\ge1/4\ge Y_{22}`$ gives
```math
X_{21}=((1-Y_{11})/2)^2\le9/64<1/4,
\qquad X_{12}=(1-Y_{22}/2)^2\ge49/64>1/4.
```
The revised proof uses positive draws to obtain a strict lower endpoint comparison when $`r>0`$ and a strict upper endpoint comparison when $`r=0`$. One strict endpoint suffices in each secant comparison.
