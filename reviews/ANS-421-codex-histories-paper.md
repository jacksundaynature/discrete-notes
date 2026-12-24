**Confirmation review of REQ-421**

**Overall verdict: CORRECT, with minor textual repairs and one error in the numerical checking code.** The explicit constants in Section 3.2 work, condition (9) makes Section 4 valid, and the pruning argument preserves the minimum. Lemmas 8 and 9 are correct. The 108-leaf counterexample is supported by the independent computation in ANS-419, which I reran successfully.

The required corrections concern floating-point threshold generation in `constants.py`, outdated verification statements, and a nonempty-tree qualification in Proposition 4. None changes Theorems 1 or 2.

Line references below refer to the frozen `PAPER.md`, except where another file is named. This was a single-threaded confirmation review, not a blind review. New enumeration and witness checks were written from recurrence (1); the earlier independent profile-search and weighted-budget-search routines were also rerun.

**1. Section 3.2: CORRECT**

The constants at line 108 are
\[
n_0=20000,\qquad A=40000,\qquad
Q=512000000,\qquad C_0=81920000000000.
\]
They are integers, as stated.

| Lines | Claim | Verdict and justification |
|---|---|---|
| 108–109 | Thresholds and (7) | **CORRECT.** For integer \(n\), \(n_j\le n\) is equivalent to \(A2^{2j/3}\le n\). Thus \(j(n)=0\) below \(A\), and \(j(n)=\lfloor\frac32\log_2(n/A)\rfloor\) for \(n\ge A\). Both sides of (7) follow. |
| 110–114 | \(0.9n\le e(n)\le n-1\) | **CORRECT.** The upper bound follows directly from the recursion. Consequently \(s_j\le\sqrt{n_j}\), and the geometric sum gives total trimming at most \(6\sqrt n\). Since \(n>A\), \(n-1-6\sqrt n\ge0.9n\). The initial interval is immediate. |
| 114 | \(p_j\ge0.9n_j\) | **CORRECT.** Apply the same total-loss estimate before the current trimming. This does not depend circularly on the desired lower bound after trimming. |
| 114 | \(s_j\ge0.94\sqrt{n_j}\) | **CORRECT.** Indeed, \(s_j\ge\sqrt{0.9n_j}-1\), and \(\sqrt{0.9}-1/\sqrt A>0.94\). |
| 114 | Bounds on \(\varepsilon_j\) and \(D\) | **CORRECT.** The displayed coefficient is at most \(2/0.94+3/\sqrt{0.9}<8\). The resulting infinite sum is less than \(0.16\), so every factor is positive and \(D\ge1-\sum_j\varepsilon_j>0.84>1/2\). |
| 117–120 | Definition, monotonicity and (V1) | **CORRECT.** The lower bound is \(Q/(8A^{3/2})=8\), stronger than the asserted \(4\). |
| 122–124 | (V2) | **CORRECT.** The shifted sum contains the additional term \(b(e,1)/4\). At a threshold the target chain argument decreases from \(k\) to \(k-1\), exactly as required by Lemma 5. Its parameters satisfy \(p_i\ge6\) and \(1\le s_i\le p_i/2\). |
| 126–128 | Small-size statement of Proposition 6 | **CORRECT.** For \(n<n_0\), \(a>C_0\) implies \(a>8n_0\), and (6) gives \(\mu(n,a)\ge4\). |
| 130–131 | Initial interval \(n_0\le n\le A\) | **CORRECT.** Here \(j(n)=0\), \(D(n)=1\), and \(C_0\ge2n\) ensures \(k+2n\le a\). The last comparison uses \(a\ge C_0=8Qn_0\ge4Qn\). |
| 133–138 | Reduction to \(\mu(p,i)\ge R^p\) | **CORRECT.** The positive range assumed at line 135 keeps every intervening \(v(\cdot,i)\) positive. Ordinary steps use the exact chain ratio; threshold steps use Lemma 5. Monotonicity of \(R_t(k)\) then gives the displayed common bound. |
| 140 | \(p<n_0\) | **CORRECT.** The middle inequality follows from \((\kappa+C_0)/(2n_0)-1-3\kappa/(10n_0)=\kappa/(5n_0)+C_0/(2n_0)-1\ge0\). Also \(q\ge n_0\). |
| 141 | \(p\ge n_0,\ \kappa\ge6p\) | **CORRECT.** The coefficient of \(\kappa\) in the displayed difference is positive, and \(3p/(p+1)-9/5\ge1\) throughout this range. |
| 142–143 | Product lower bound | **CORRECT.** The prefactor is \(Q/(16A^{3/2})=4\), so it may be dropped. Monotonicity of \(j\) gives the required chain argument at least \(\kappa\). |
| 144 | \(x(E')\le324/205<2\) | **CORRECT.** Substitute \(\kappa=6p\), where this expression is largest. |
| 144 | \(g(y)\ge2g(E')\) for \(y\le E'/4\) | **CORRECT.** One has \(x(y)\ge4x(E')\), and \(1+4x\ge(1+x)^2\) for \(0\le x\le2\). |
| 145–146 | Floor accounting and final product comparison | **CORRECT.** Both counted index ranges lie below \(0.9p\). Moreover, \(\lfloor E'\rfloor+\lfloor E'/4\rfloor\ge25p/24-2\ge p\) for \(p\ge48\), and \(E'\le E\) gives \(g(E')\ge\log R\). |

The supporting estimates (5), at lines 88–90, are also **CORRECT**. Writing \(c_e=4^{-e}\binom{2e}{e}\), the elementary bounds
\[
\frac1{2\sqrt{e+1}}\le c_e\le\frac1{\sqrt{e+1}}
\]
give both inequalities. The correction-factor product equals
\[
\frac1{(2e+1)^2c_e}
\ge\frac1{4(e+1)^{3/2}}.
\]

The subsequent induction in lines 150–158 remains **CORRECT**. In particular,
\[
6(1-2^{-2/5})-\log4
=0.0665559393\ldots>0,
\]
so the unary case closes with the stated \(K\).

**Numerical checks.** These support, and do not replace, the preceding arguments.

| Check | Range | Result |
|---|---|---|
| Central-binomial and correction-product bounds | \(0\le e\le400\), exact integers | All passed |
| Ratio identity and \(R_i(k)-3/(2i)\le\rho_i(k)\le R_i(k)\) | \(1\le i\le60,\ 1\le k\le40\), exact rationals | 2,400 passed |
| Lemma 5 | \(6\le n\le60,\ 1\le s\le\lfloor n/2\rfloor,\ 1\le k\le30\), exact integers | 26,820 passed |
| Threshold construction and trimming bounds | First 40 thresholds, through \(n_{40}=4261147252400\), exact integer/rational checks | All passed |
| (V2) | Seven allowance samples at each of the 11 thresholds below \(10^7\), floating point | 77 passed |
| \(v(p,i)v(q,i)\ge v(p+q,i)\) | 3,075 samples with \(p+q\le10^7\), floating point | All passed |

Across the first 40 threshold states, the smallest computed \(e(n_j)/n_j\) was \(0.99395\), the accumulated loss was
\[
\sum_{j=1}^{40}\varepsilon_j=0.0962580339\ldots,
\]
and \(D(n_{40})=0.9077411851\ldots\). The analytic infinite-sum bound is
\[
\frac8{\sqrt A(2^{1/3}-1)}
=0.1538928841\ldots<0.16.
\]
The smallest sampled logarithmic margins were \(0.0016762258\ldots\) for (V2) and \(5.2344584492\ldots\) for the product comparison.

**2. `constants.py`: WRONG threshold generation; repairable**

At `constants.py:11`,
```python
th=[ceil(A*r**(2*j)) for j in range(1,40) if A*r**(2*j)<=top]
```
does not always generate the mathematically defined thresholds. Floating-point rounding gives:

| \(j\) | Program value | Correct \(n_j\) |
|---:|---:|---:|
| 3 | 160001 | 160000 |
| 6 | 640001 | 640000 |
| 9 | 2560001 | 2560000 |

For example, the evaluated expression for \(j=3\) is `160000.00000000003`.

This affects the fidelity of the finite check, not the proof: the mathematical definition at `PAPER.md:108` is correct, and my checks used exact thresholds.

**Exact replacement for `constants.py:10–11`:**
```python
def ceil_cuberoot(x):
    lo = 0
    hi = 1 << ((x.bit_length() + 2) // 3)
    while lo + 1 < hi:
        mid = (lo + hi) // 2
        if mid**3 >= x:
            hi = mid
        else:
            lo = mid
    return hi

th = []
for j in range(1, 40):
    t = ceil_cuberoot(A**3 * 4**j)
    if t > top:
        break
    th.append(t)
```

With these thresholds, the computed \(D\) after the 11 thresholds below \(10^7\) is \(0.9146390243\ldots\), consistent with the supplied output’s displayed precision. The output should nevertheless be regenerated after correcting the code.

**3. Section 4: CORRECT under condition (9)**

Lines 162–168 now contain the required allowance restriction.

For a chain, the ratio estimate follows from
\[
\frac{2l+k}{l+k+1}\ge\frac32
\quad\text{when }l\ge k+3,
\]
together with \((k+1)/k\ge1\). Conditions \(l\ge\ell\ge6\) and \(k\le\ell/2\) ensure \(l\ge k+3\).

The induction over crown subtrees uses only valid arguments. At depth \(i\), a subtree is evaluated with allowance at most \(i+1\); its children need allowances at most \(i+2\). At the terminal chains this is at most \(d+1\), within (9). The geometric sum and the resulting ratio \(9/4\) in line 168 are correct.

Lines 170–171 are **CORRECT**. Before dropping the positive crown contribution, the estimate is
\[
\begin{aligned}
N\log4-\log h(T_d)
\ge{}&(M-1)\log(20/9)\\
&+M\left[\frac32\log\ell-\log M-\log(d+1)+\log\sqrt\pi\right].
\end{aligned}
\]
This implies (10).

Lines 173–178 are **CORRECT**. The asymptotics are uniform over \(1/2<\theta\le1\); both logarithmic cancellations are valid, and (9) holds eventually.

**Numerical:** direct recurrence evaluation passed 12 crown tests, using \(1\le d\le6\) and two valid chain lengths per depth. No replacement to Section 4 is required.

**4. Section 5: CORRECT; verification statements can be strengthened**

The distinction between complete enumeration through 20 leaves and pruned computation for 21–46 leaves is correct.

I independently enumerated every unordered rooted binary shape through 20 leaves, retaining duplicate profiles as distinct shapes. Every shape count and minimum in lines 189–207 matched. There was exactly one minimizing shape at every size. At 20 leaves the enumeration contained 293,547 shapes and gave minimum \(97,298,496\).

I also reran the earlier independent profile search through 45 internal vertices. All 45 minima for 2–46 leaves matched the frozen paper. This does not establish uniqueness for 21–46 leaves.

**Exact replacement for lines 184–185:**

> **Complete enumeration, \(2\le m\le20\).** All unordered rooted binary shapes were generated and (1) was evaluated. Exactly one shape attains the minimum at each size. An independently written enumeration reproduced every shape count, minimum, and uniqueness statement throughout this range.

The pruning proof at lines 243–245 is **CORRECT**. Its finite horizon is sufficient both for replacing a subtree in a larger tree and for constructing parent profiles. Nonnegative products and sums preserve coordinatewise dominance. Induction over subtree size therefore preserves the attainable minimum.

For precision about equal profiles, append:

> If several shapes have the same profile, retain at least one representative. This procedure preserves the minimum value; it need not preserve every minimizing shape.

The scalar-only control at lines 245–246 was reproduced:
\[
34556\quad\text{instead of}\quad34132
\qquad(m=13).
\]
The tested control retained a single lexicographically smallest profile at each size.

**5. Section 6: both lemmas CORRECT; the counterexample is supported**

**Lemma 8, lines 263–265: CORRECT, including the endpoints.**

Set
\[
r_t=\frac{G(t)}{G(t-1)},\qquad 1\le t\le L.
\]
The hypothesis says \(r_1<r_2<\cdots<r_L\). If \(p+q\le L\) and \(q\ge p+2\), then
\[
\frac{G(p)G(q)}{G(p+1)G(q-1)}
=\frac{r_q}{r_{p+1}}>1.
\]
This includes \(p=0\), because \(G(0)=1\). Repeated balancing strictly decreases the product until the sizes differ by at most one. Equation (11) then proves the lemma.

The deduction at line 267 is correct conditional on the reported numerical inequalities: strict log-convexity through \(n=52\) permits \(L=53\), hence \(N\le54\) and \(m\le55\). I did not independently recompute every \(G(n)\) needed to certify the entire exception list through \(n=61\).

**Exact replacement for line 267:**

> In the author’s computation, the strict log-convexity inequality holds for \(1\le n\le61\) except at \(n=53,54,61\). Conditional on these computed minima, Lemma 8 applies with \(L=53\), giving the balanced-root conclusion through \(N=54\), or \(m=55\).

**Lemma 9, lines 269–273: CORRECT.**

All denominators are positive, including for empty trees. Multiplying consecutive-ratio inequalities gives, for \(i<j\),
\[
P_iS_j-P_jS_i\le0,\qquad
Q_iR_j-Q_jR_i\le0.
\]
Expanding and grouping the terms with indices \(i,j\) verifies the displayed Binet–Cauchy identity. Each paired product is nonnegative.

The consequence at line 275 is also correct **under the lemma’s hypotheses**: the product inequality holds at every allowance used by the common parent, and recurrence (1) propagates it upward.

**Numerical:** 5,000 exact checks of the identity passed, using four chains of lengths 0–4 and allowances 1–8. The displayed vectors
\[
(28,112,304,679),\qquad(25,106,302,702)
\]
were also reproduced.

**The 108-leaf statement, lines 256–261: CORRECT.**

ANS-419 was available. I reran its weighted-budget enumeration, which uses a different search from the author’s Pareto pruning. With
\[
U=7457077343848350697670250000,
\]
it returned one tree at budget \(U\) and no tree at budget \(U-1\). Thus the independently certified value is
\[
G(53)=U.
\]

Separate direct evaluation of recurrence (1) gave
\[
\begin{aligned}
B_{T_{52}}(2)&=2034734170336329013529400000,\\
B_{T_{54}}(2)&=27171674574183514690942123520,
\end{aligned}
\]
for the two displayed witnesses. Their product satisfies
\[
\frac{B_{T_{52}}(2)B_{T_{54}}(2)}{G(53)^2}
=
\frac{317981780655076499876224}
     {319827239132592873234375}
=0.9942298270700098\ldots<1.
\]

A 108-leaf tree has 107 internal vertices. A balanced internal-node root split must therefore be \(53|53\), with count at least \(G(53)^2\). The displayed \(52|54\) witness has fewer histories. Consequently every minimizer has an unbalanced root split.

This argument requires certification of \(G(53)\), but only direct witness evaluations at sizes 52 and 54. I did not independently certify that the two witnesses attain \(G(52)\) and \(G(54)\).

**Exact replacement for lines 258–261:**

> An independent exact exhaustive search under a weighted budget gives
> \[
> G(53)=7457077343848350697670250000,
> \]
> attained by \(T_{53}=[[12\,13][12\,13]]\). Direct evaluation of (1) for
> \[
> T_{52}=[[12\,12][12\,13]],\qquad
> T_{54}=[[11\,11][11\,[8\,9]]]
> \]
> gives
> \[
> B_{T_{52}}(2)=2034734170336329013529400000,\qquad
> B_{T_{54}}(2)=27171674574183514690942123520.
> \]
> Their product is \(0.9942298270700098\ldots\,G(53)^2\). For \(m=108\), a balanced root split must be \(53|53\), whose count is at least \(G(53)^2\); the displayed \(52|54\) witness is strictly smaller. Hence every minimizing 108-leaf tree has root-subtree sizes differing by at least two. Minimality of the displayed 52- and 54-vertex witnesses is unnecessary for this conclusion. We do not know whether 108 is the smallest leaf count with this property.

The status sentence at line 250 and provenance sentence at line 295 are now outdated.

**Replacement for line 250:**

> *Status: Lemmas 8 and 9 have been refereed. Selected minimizing shapes were independently reproduced through 46 leaves, and the 108-leaf counterexample was independently confirmed by exact computation. The remaining computations in this section retain the verification status stated below.*

**Replacement for line 295:**

> The combined draft received a confirmation review of the explicit constants, construction, pruning argument, and Section 6 lemmas. The 108-leaf counterexample was independently confirmed by exact exhaustive budget enumeration. No human verification is claimed.

**6. Attribution and prior-work sentences**

**Rosenberg 2007, Corollary 3.16; Degnan–Salter 2005 — CORRECT.** At line 280 the theorem number, bound, and attribution are accurate. Rosenberg’s Corollary 3.16 explicitly credits Degnan and Salter. I also inspected the doubling argument in Appendix 2 of the 2005 paper. [Rosenberg, p. 373](https://web.stanford.edu/group/rosenberglab/papers/Rosenberg2007-JCB.pdf), [Degnan–Salter, Appendix 2](https://www.asc.ohio-state.edu/kubatko.2/degnan_salter2005.pdf).

The abstract’s “the uniform lower bound in the literature” at line 8 is unnecessarily categorical given the bounded search. Use:

> A general lower bound, stated by Rosenberg [1, Corollary 3.16] and attributed there to Degnan and Salter [2], is \(h(T)\ge2^{m-2}\).

Reference [2] has the correct authors, year, volume, and pages. Its “not read” annotation can now be replaced with:

> (Lower-bound attribution checked in [1, Corollary 3.16]; the relevant doubling argument in [2, Appendix 2] was also inspected during review.)

**Bicaterpillars, lines 281–282 — CORRECT.** Corollary 3.11 identifies the even leaf split as minimizing within bicaterpillars. Disanto–Rosenberg use this family to obtain an upper bound on the overall minimum in their ratio argument. [Rosenberg, Corollary 3.11](https://web.stanford.edu/group/rosenberglab/papers/Rosenberg2007-JCB.pdf), [Disanto–Rosenberg, Corollary 2](https://arxiv.org/pdf/1503.03560).

**Fixed-seed families, lines 283–284 — CORRECT.** The seed-dependent positive Catalan multiplier is stated in Corollary 1. Its quantifiers do not provide uniform control when the seed varies with total size. [Disanto–Rosenberg, Corollary 1](https://arxiv.org/pdf/1503.05791).

**Parker, lines 285 and 305 — CORRECT attribution.** The repository source identifies Bill Parker, the title given in [6], and a December 12, 2026 date. Its main stated results concern the maximum and stability. This review confirms the attribution, not an independent verification of Parker’s theorem. [Paper source](https://github.com/Mind37/matching-coalescent-histories/blob/main/paper/matching-histories.md). The listed archive DOI is also identified on the [author’s publication page](https://mind37.com/papers).

**OEIS A306422 — CORRECT as an indirectly corroborated cross-reference; direct inspection remains a GAP.** Parker’s source and documentation identify it as the sequence of maxima. The OEIS entry and its internal-format endpoint were unavailable in this round. I therefore did not verify the entry itself or its current contents. [Parker’s documentation](https://mind37.com/docs/coalescent-histories).

If direct-source qualification is desired, replace line 285 with:

> **The maximum** is treated by Parker [6], who also identifies OEIS A306422 as the sequence of maximum counts.

**Prior-work disclaimer, lines 287–288 — CORRECT as a bounded-search statement, not a novelty certificate.** Searches and source checks in this round were made on 2026-12-24 JST. They included the cited primary papers, Parker’s repository, web/arXiv-oriented searches for uniform minimum bounds and the \(3/5\) exponent, and the following GitHub issue/PR searches:

- `the-omega-institute/trureturing`: `"coalescent histories"` — no matches returned.
- `lefttosolve-bio/left-to-solve-biology`: `coalescent` — no matches returned.

The earlier search record in ANS-405 and ANS-408 was also consulted. Direct OEIS access failed again; DataCite was not retried. No exhaustive citation search was performed.

**Suggested replacement for lines 287–288:**

> We identified no earlier statement of the uniform bounds in Theorems 1 and 2 in the cited sources and bounded searches conducted on 2026-12-24. These checks included relevant papers, web and arXiv searches, and selected GitHub repositories and issue/PR searches. They were not an exhaustive survey of the citing literature. Direct OEIS access was unsuccessful, and no novelty conclusion is drawn from that failure.

**7. Additional domain correction**

At line 59, Proposition 4 says “for every \(S\).” If this includes the empty tree introduced at line 28, the statement is **WRONG literally**.

For example, with \(\lambda=3\), one has \(H=4\), \(L=27\), and at \(a=29\),
\[
B_{\varnothing}(29)=1
<3=\lambda^0\psi(2).
\]
The proof starts with \(|S|=1\), and every use in the depth-cut argument concerns a nonempty subtree.

**Exact replacement for line 59:**

> **Proposition 4.** \(B_S(a)\ge\lambda^{|S|}\psi(a-L)\) for every nonempty \(S\) and every \(a>L\).

Also, the abstract’s rate parameter at line 9 should explicitly say “for every \(0<\lambda<4\),” consistent with the intended positive exponential rates.

**8. Reproduction record and limits**

The checks are in `check_review.py` and `check_comparison.py`. Results are recorded in `check_results.json`, `comparison_results.json`, and their accompanying logs. Both verification commands exited with status 0.

The requested priority adjustment reported `nice: setpriority: Operation not permitted`; its Python child nevertheless executed and completed. No bypass of that restriction was attempted.

**Proved:** the reviewed inequalities, pruning principle, and Lemmas 8 and 9.

**Numerical:** all table entries through 46 leaves, uniqueness through 20 leaves, the independently certified \(G(53)\), and the 108-leaf witness comparison.

**Unresolved:** removal of the logarithmic factor, an exact general minimizing-shape description, whether 108 is the first failure of balanced root splits, and exhaustive novelty certification.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a combined draft of [AMR-2026-025](../papers/min-coalescent-histories/paper.md) (`PAPER.md`, not included). The draft had the earlier, weaker form of Theorem 2, with the upper bound K·N^(3/5); its Section 3 was replaced later and is the subject of ANS-444 and ANS-461. The other repairs that the report asks for are in the published text. The programs were put into their present form afterwards; `constants.py` is not included. The passage on 106 leaves and the computations for more than 72 leaves are later than this report. The programs written for the review are not included. Names of internal folders and files and links to files on the reviewer's machine were removed or replaced; nothing else was changed. SHA-256 of the original report: `a0619efb850fd3660c0b35192f5389f28e5f74143c906381706380ad09739879`.
