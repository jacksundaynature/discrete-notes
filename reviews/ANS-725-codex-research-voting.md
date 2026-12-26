# ANS-725: Research report on maximum Nash welfare and EFX

> *Editorial note (2026-12-26; added on publication, not part of the report).* This is a research report, not a review. It is the source of Theorem 1 of [AMR-2026-090](../papers/nash-welfare-efx-bounded-values/paper.md), with its proof and its sharp example. The programs, result files and the search log named in it are not included. In this copy the title is added. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `5dcfc0c4ce4484c3a7b32ae6001da6384d850b260d511fa41e53aa1f3c3db587`.

**Proved.** For additive valuations whose singleton values belong to \(\{1,\ldots,K\}\), the exact EFX approximation guaranteed by **every** maximum Nash welfare allocation is
\[
\boxed{\beta_K=\min\left\{\frac1{\lfloor\sqrt K\rfloor},
\frac{\lfloor\sqrt K\rfloor+1}{K}\right\}.}
\]
The bound holds for any number of agents and goods, and is attained with two agents and three goods. A complete proof and definition-level computational checks follow. **No novelty is claimed.**

**Question and definitions.** Fix an integer \(K\ge1\). There are \(n\ge2\) agents and \(m\ge n\) indivisible goods, with additive valuations
\[
v_i(S)=\sum_{g\in S}v_i(g),
\qquad v_i(g)\in\{1,\ldots,K\}.
\]
A complete allocation \(A=(A_1,\ldots,A_n)\) partitions the goods. Its Nash product is
\[
P(A)=\prod_{i=1}^n v_i(A_i).
\]
An allocation maximizing this product is called MNW. Because \(m\ge n\) and all singleton values are positive, positive Nash product is attainable; consequently every MNW allocation gives every agent positive utility.

For \(0<\alpha\le1\), an allocation is \(\alpha\)-EFX if
\[
v_i(A_i)\ge \alpha\,v_i(A_j\setminus\{g\})
\quad\text{for every }i\ne j,\ g\in A_j.
\]
The question is to determine the largest \(\beta_K\) for which every MNW allocation in every such instance is \(\beta_K\)-EFX. The quantifier includes **all tied maximizers**.

**Proved in the cited literature.** Amanatidis, Birmpas, Filos-Ratsikas, Hollender and Voudouris establish that MNW implies EFX when singleton values come from a common set of two values. They also show that this implication fails for three values, and that unrestricted additive valuations admit no positive uniform multiplicative EFX guarantee for MNW. These statements are documented in [*Maximum Nash Welfare and Other Stories About EFX*](https://www.ijcai.org/proceedings/2020/0004.pdf).

**Conjecture/heuristic—literature-status assessment.** The exact bounded-integer function above was not stated in the sources inspected or located by the targeted searches. That made it a reasonable concrete research question, but does not establish that it was a recognized open problem. Its prior settlement elsewhere remains unverified.

The search audit was completed by **2026-12-26 09:56:57 JST**, using a shell clock reading. Searches covered bounded-value MNW/EFX results, integer-valued guarantees, square-root bounds, arXiv-indexed material, OEIS-indexed material, `the-omega-institute/trureturing`, and Left to Solve pull requests. The 29 literal queries and opened URLs are recorded in `search_log.md`. The direct Left to Solve PR listing was inaccessible; indexed searches are not a substitute for a complete repository or citation review.

**Proved, Lemma 1: an aggregate transfer inequality.** Let \(A\) be MNW. Fix distinct agents \(i,j\), and write
\[
x=v_i(A_i)>0,\qquad y=v_j(A_j)>0.
\]
For \(g\in A_j\), put \(a_g=v_i(g)\) and \(b_g=v_j(g)\). Moving \(g\) from \(j\) to \(i\) cannot increase the Nash product. Cancelling the other agents’ positive utilities gives
\[
xy\ge(x+a_g)(y-b_g).
\]
Rearranging,
\[
\frac{a_g}{x+a_g}\le\frac{b_g}{y}.
\]
Summing over \(A_j\) proves
\[
\boxed{\sum_{g\in A_j}\frac{a_g}{x+a_g}\le1.}
\tag{1}
\]

This argument requires only that no single-good transfer improves the positive Nash product.

**Proved, Lemma 2: two consequences of (1).** Suppose \(|A_j|\ge2\). Define
\[
s=\min_{g\in A_j}a_g,\qquad
D=\max_{g\in A_j}a_g,\qquad
t=\sum_{g\in A_j}a_g-s.
\]
Thus \(t\) is the largest value to \(i\) remaining after removing one good from \(A_j\).

Choose distinct goods realizing the minimum and maximum; if all values coincide, choose any two distinct goods. Equation (1) implies
\[
\frac{s}{x+s}+\frac{D}{x+D}\le1.
\]
Multiplication and cancellation give
\[
\boxed{x^2\ge sD.}
\tag{2}
\]

Next, remove one minimum-valued good from the sum in (1). Every remaining value \(a_g\) satisfies \(a_g\le D\), so
\[
\frac{s}{x+s}+\frac{t}{x+D}
\le
\sum_{g\in A_j}\frac{a_g}{x+a_g}
\le1.
\]
Therefore
\[
t\le\frac{x(x+D)}{x+s}.
\]
Since \(s\ge1\), \(D\le K\), and (2) implies \(D\le x^2\),
\[
\boxed{
D\le\min\{K,x^2\},
\qquad
t\le\frac{x(x+D)}{x+1}.
}
\tag{3}
\]

Both \(x\) and \(t\) are positive integers. This integrality produces the plateaus in the answer.

**Proved, Theorem: the universal lower bound.** Put
\[
q=\lfloor\sqrt K\rfloor,\qquad
\beta=\min\left\{\frac1q,\frac{q+1}{K}\right\}.
\]
I prove \(x/t\ge\beta\) whenever \(|A_j|\ge2\). Bundles with at most one good satisfy the EFX inequalities automatically.

For \(K=1,2\), equation (3) gives
\[
t\le\frac{x(x+2)}{x+1}
=x+1-\frac1{x+1}<x+1.
\]
Since \(t\) is integral, \(t\le x\). Here \(\beta=1\).

Assume henceforth that \(K\ge3\). There are three cases.

1. **If \(x\le q\),** use \(D\le x^2\) in (3):
   \[
   t\le\frac{x(x+x^2)}{x+1}=x^2.
   \]
   Consequently
   \[
   \frac xt\ge\frac1x\ge\frac1q\ge\beta.
   \]

2. **If \(x=q+1\),** distinguish the two regimes of the formula.

   When \(K\le q(q+1)\), equation (3) yields
   \[
   t\le\frac{(q+1)^3}{q+2}
   =q(q+1)+\frac{q+1}{q+2}<q(q+1)+1.
   \]
   Hence \(t\le q(q+1)\), giving \(x/t\ge1/q=\beta\).

   When \(K\ge q(q+1)\),
   \[
   t\le\frac{(q+1)(q+1+K)}{q+2}
   =K+\frac{(q+1)^2-K}{q+2}<K+1.
   \]
   The last inequality follows from
   \[
   0<(q+1)^2-K\le q+1.
   \]
   Thus \(t\le K\), giving \(x/t\ge(q+1)/K=\beta\).

3. **If \(x\ge q+2\),** equation (3) gives
   \[
   \frac xt\ge\frac{x+1}{x+K}
   \ge\frac{q+3}{K+q+2},
   \tag{4}
   \]
   because \((x+1)/(x+K)\) increases with \(x\).

   If \(K\le q(q+1)\), then \(q\ge2\), and
   \[
   q(q+3)-(K+q+2)
   =q^2+2q-2-K\ge q-2\ge0.
   \]
   Equation (4) is therefore at least \(1/q=\beta\).

   If \(K\ge q(q+1)\) and \(q\ge2\), then
   \[
   K(q+3)-(q+1)(K+q+2)
   =2K-(q+1)(q+2)
   \ge(q+1)(q-2)\ge0.
   \]
   Equation (4) is at least \((q+1)/K=\beta\). The remaining possibility is \(q=1,K=3\), where (4) equals \(2/3=\beta\).

This covers every positive integer \(x\). Since removing a minimum-valued good leaves the largest residual value \(t\), the allocation is \(\beta\)-EFX for every ordered pair of agents. ∎

**Proved: sharpness with two agents and three goods.** Choose integers \(b,d\) by
\[
(b,d)=
\begin{cases}
(q,q^2),&K\le q(q+1),\\
(q+1,K),&K>q(q+1).
\end{cases}
\]
These satisfy
\[
1\le b\le d\le K,\qquad b^2\ge d,\qquad \frac bd=\beta.
\]

Consider the valuations

| Agent | \(g_1\) | \(g_2\) | \(g_3\) |
|---|---:|---:|---:|
| 1 | \(b\) | \(d\) | \(1\) |
| 2 | \(1\) | \(d\) | \(b\) |

Give \(g_1\) to agent 1 and \(\{g_2,g_3\}\) to agent 2. Its Nash product is
\[
F=b(b+d).
\]

Enumerating all eight allocations, their products belong to
\[
\{0,\ F,\ G,\ H\},
\qquad
G=d(b+1),\quad H=d+1.
\]
Indeed, the six nonempty proper bundles for agent 1 give each of \(F,G,H\) twice. Moreover,
\[
F-G=b^2-d\ge0,
\]
and
\[
F-H=b^2-1+d(b-1)\ge0.
\]
Thus the displayed allocation is MNW.

After removing \(g_3\) from agent 2’s bundle, agent 1 compares utility \(b\) with residual value \(d\). Its EFX ratio is \(b/d=\beta\). No larger universal guarantee is possible. Together with the lower bound, this proves the boxed formula.

For example, \(K=3\) gives
\[
v_1=(2,3,1),\qquad v_2=(1,3,2).
\]
The eight Nash products are
\[
0,\ 10,\ 9,\ 4,\ 10,\ 9,\ 4,\ 0
\]
when agent 1’s bundles are listed as
\[
\varnothing,\{g_1\},\{g_2\},\{g_3\},
\{g_1,g_2\},\{g_1,g_3\},\{g_2,g_3\},M.
\]
Both maximizers have EFX ratio \(2/3\). In this example, choosing between tied maximizers cannot restore exact EFX.

**Numerical: exhaustive tests from the definitions.** The program `check_mnw.cpp` enumerates every labelled valuation matrix in each stated range and every complete allocation, computes the Nash products, retains **all** maximizers, and checks every EFX deletion inequality. It does not use Lemmas 1–2 to discard profiles or allocations.

For two agents and three goods, it examined all \(K^6\) profiles and all eight allocations per profile:

| \(K\) | Observed minimum EFX ratio among all MNW allocations |
|---:|---:|
| 1 | \(1\) |
| 2 | \(1\) |
| 3 | \(2/3\) |
| 4 | \(1/2\) |
| 5 | \(1/2\) |
| 6 | \(1/2\) |
| 7 | \(3/7\) |
| 8 | \(3/8\) |
| 9 | \(1/3\) |
| 10 | \(1/3\) |
| 11 | \(1/3\) |
| 12 | \(1/3\) |

Every entry agrees with the theorem.

Further exhaustive tests used singleton values in \(\{1,2,3\}\):

| Agents | Goods | Labelled profiles | Allocations per profile | Observed minimum |
|---:|---:|---:|---:|---:|
| 2 | 2 | 81 | 4 | \(1\) |
| 2 | 3 | 729 | 8 | \(2/3\) |
| 2 | 4 | 6,561 | 16 | \(3/4\) |
| 2 | 5 | 59,049 | 32 | \(5/6\) |
| 2 | 6 | 531,441 | 64 | \(6/7\) |
| 3 | 3 | 19,683 | 27 | \(1\) |
| 3 | 4 | 531,441 | 81 | \(2/3\) |

The same runs checked (1), (2), and (3) for every applicable ordered pair in every retained maximizer. All comparisons used exact integer arithmetic, including common-denominator arithmetic for (1). All assertions passed.

**Numerical: independent verification.** The separately written `independent_check.py` explicitly constructs bundles using Cartesian products and uses Python’s exact `Fraction` arithmetic. It independently verified:

- All two-agent profiles with \(K=3\) and \(m=2,3,4\), reproducing minima \(1,2/3,3/4\).
- All three-agent, three-good profiles with \(K=2\): 512 profiles, minimum \(1\).
- The sharpness construction for every \(K=1,\ldots,1000\), checking all eight allocations for each instance.
- The arithmetic consequence
  \[
  x\ge\beta_K
  \left\lfloor
  \frac{x\bigl(x+\min\{K,x^2\}\bigr)}{x+1}
  \right\rfloor
  \]
  for \(K=1,\ldots,1000\) and \(x=1,\ldots,4K\): **2,002,000 pairs**.

All independent assertions passed. These finite checks support the proofs; the all-range conclusions come from the arguments above.

The reproducible commands are:

```sh
clang++ -std=c++17 -O2 -Wall -Wextra check_mnw.cpp -o check_mnw
./check_mnw
python3 independent_check.py
```

The final compilation and both verification programs exited successfully. Recorded outputs are in `exhaustive_results.txt` and `independent_results.txt`.

**Scope and limitations.** The theorem concerns strictly positive integer singleton values and includes every MNW tie. Zeros, arbitrary real values, and guarantees obtained by selecting the best tied maximizer require their own formulations. The lower-bound proof also applies to any positive allocation with no Nash-product-improving single-good transfer, because that is the only optimality property used.

All computation was serial, used no `nice`, and streamed profiles rather than storing the profile space. Optional OS resource profiling failed with `sysctl kern.clockrate: Operation not permitted`; that profiling attempt was not pursued further, and no measured peak-memory figure is claimed. The plain verification runs succeeded.

**Next steps.**

1. Complete the bibliographic check, including the inaccessible Left to Solve PR listing, to determine whether the exact discrete formula is already recorded elsewhere.
2. Characterize equality cases and the role of MNW tie-breaking. The construction proves sharpness for the “every maximizer” quantifier, while the \(K=3\) example additionally shows that all maximizers can fail exact EFX.
3. Investigate bounds for a fixed number of goods. The exhaustive \(\{1,2,3\}\) results above give concrete targets beyond the universal \(2/3\) guarantee.
