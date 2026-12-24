**Referee report**

**Verdict: Theorem 4 is PROVED**, using the previously established AMR-2026-038, Theorem 1.1, and the finite exact comparisons in `cond_small.py`. I found no unresolved mathematical gap or counterexample.

Both `cond.py` and `cond_small.py` were rerun unchanged. Their complete outputs match the frozen outputs byte for byte. The revised description of `truth.cpp`’s precision is **CORRECT**.

References below are to the submitted files, unless another source is named.

| Claim or step | Reference | Verdict |
|---|---|---|
| Rate formula and removal of selected stages with rate at least one | `kab4/NOTE.md:12–18` | **CORRECT** |
| Lemma 6 and its complete exception list | `kab4/NOTE.md:25–33` | **PROVED** |
| Table of selected stages; at most two deficient A-births | `kab4/NOTE.md:35–43` | **CORRECT** |
| Construction of \(V\), distinct slots, and product bound | `kab4/NOTE.md:45–54` | **CORRECT** |
| Reduction to AMR-2026-038 | `kab4/NOTE.md:56–65` | **CORRECT** |
| Minimal-pair argument and contradiction from \((*)\) | `kab4/NOTE.md:67–74` | **PROVED** |
| Remaining cases \(a=2,3\) | `kab4/NOTE.md:76–98` | **PROVED** |
| Lemma 9 and the two-group reduction | `kab4/NOTE.md:102–116` | **CORRECT** |
| Case \(b<a<2b\) | `kab4/NOTE.md:118–121` | **PROVED** |
| Three-group reduction and estimates for \(a\ge20\) | `kab4/NOTE.md:123–136` | **PROVED** |
| Finite range \(2b\le a\le19\) and seven exceptions | `kab4/NOTE.md:138–145`; `cond_small.py:8–27` | **PROVED by exact computation**, with the admissibility explanation below |
| Special case \((a,b,\delta)=(4,2,2)\) | `kab4/NOTE.md:146–149` | **PROVED** |
| Revised precision description | `kab2-v2/NOTE.md:139`; `truth.cpp:2,10–24` | **CORRECT** |

**The statement being proved.**

For every admissible order, write
\[
A_k=\sum_{v\in S_k}\frac{o_{S_k}(v)}{d(v)},\qquad N=n-1.
\]
Theorem 4 establishes
\[
\prod_{k\in J}A_k\ge\frac{j!}{N^j}
\]
for every set \(J\) of \(j\) stages, when the two leaf-bearing cores lie in the same part of \(K_{a,b}\), with \(a,b\ge2\).

The proof treats \(L_1,L_2\ge1\). Cases with a zero leaf count follow from the already proved Theorem 1. Together with Theorem 2, this establishes (II) whenever at most two cores bear leaves.

The induction removing a selected stage of rate at least one is valid because
\[
\frac{(j-1)!}{N^{j-1}}\ge\frac{j!}{N^j}
\quad(j\le N).
\]
Consequently, throughout the remaining argument every selected stage may be assumed to have rate strictly below one.

**Case \(b\ge a\): the stage table is complete.**

The ordinary-core contribution is
\[
R_c(g,f)=\frac{(b-f)(a-c-g)}b+\frac{gf}a.
\]
For \(g\ge1\), its minima in \(f\) occur at \(f=1,b\). Examining the resulting affine expressions in the ordinary occupied-core count gives exactly Lemma 6’s exceptions:
\[
(c,e,f)=(1,0,1),\qquad (2,0,1),
\]
and
\[
(a,c,e,f)=(3,2,0,2).
\]
The stated lower bounds in these cases are correct.

This gives the following exhaustive classification of selected stages.

- Before either center is occupied, applicable stages have rate at least one.
- With only \(c_1\) occupied, deficient stages either belong to the initial \(f=0\) phase or have \(e=0,f=1\). Leaves in these phases belong to (P); the single departure from \(e=0,f=1\) belongs to (S1).
- With both centers occupied, a deficient A-birth requires \(e=0\), so there is at most one such birth, namely (S2). Every remaining selected birth belongs to (C).

Thus there are at most two selected A-births. The bound
\[
t\le\min(2,a-1)
\]
also handles \(a=2\), where (S2) cannot occur.

The distinct-slot assertion for (P) is valid. If \(r_0\) leaves remain when the first B-vertex is born, the \(f=0\) stages use distinct indices at least \(r_0+b\). Subsequent leaf births while \(e=0,f=1\) have remaining-leaf counts
\[
r=r_0,r_0-1,\ldots,\rho+1
\]
and use indices \(b-1+r\), ending at \(\rho+b\). These indices do not overlap the earlier ones. Missing initial stages simply leave some slots unused.

For (C), the quantity
\[
u=w+r_1+r_2
\]
decreases by one at every B-birth or leaf birth. Its selected values are therefore distinct. Since \(r_1\le\rho\), the available weights are bounded by the multiset
\[
\underbrace{1/D_1,\ldots,1/D_1}_{\rho},
\quad
\underbrace{1/D_2,\ldots,1/D_2}_{L_2},
\quad
\underbrace{1/D_1+1/D_2,\ldots}_{b-1}.
\]
This proves the \(V(u)\) bound and the product inequality at lines 49–51.

**Case \(b\ge a\): reduction and minimal pair.**

In case (A), the invocation of AMR-2026-038 is legitimate. For \(m\le\rho+L_2\), the factors defining \(\Pi(m,i)\) occur among the rates of the displayed order on \(K_{b+1}\) with the same two leaf attachments. The center degrees remain \(D_1,D_2\), and the new value of \(N\) is
\[
N_0=b+L_1+L_2.
\]
The early factors and final-leaf factors come from disjoint portions of that order. Since \(b+1\ge3\), Theorem 1.1 applies.

When \(i=0\), the simpler estimate
\[
V(u)\ge\frac{u}{\max(D_1,D_2)}\ge\frac{u}{N_0}
\]
suffices. The subsequent binomial comparison covers \(t=0,1,2\), including \(j_0=0\). Its small-\(a\) constants are correct.

In case (B), minimizing \(F(m,i)\) over the enlarged finite rectangle is sound. At a minimizer with \(m,i>0\),
\[
\frac{F(m,i)}{F(m-1,i)}=\frac{NV(m)}j\le1,
\qquad
\frac{F(m,i)}{F(m,i-1)}
 =\frac{N(\rho+b+i-1)}{jD_1}\le1.
\]
Thus the inequalities at line 67 have the correct direction.

Putting \(m=\rho+L_2+\ell\), \(v=b-\ell\), and \(r=\rho+\ell\), these inequalities give
\[
\frac{a-2+v-t}{K}+\frac r{D_1}\le\frac vD.
\]
Here \(r>0\) and \(K<D\). If \(t\le a-2\), the left side is strictly larger than \(v/K\), which is strictly larger than \(v/D\). Hence this case is impossible.

The only remaining possibilities are
\[
(a,t)=(2,1),\qquad (3,2).
\]

For these cases I checked the factorization in (B3). With \(x=r+i\) and \(j=x+K\), it gives
\[
F\ge \frac{E_1E_2E_3E_4S}{p}
\]
with exactly the four factors displayed in the note. In particular, cancellation of the rising factorials gives
\[
E_2=\prod_{q=1}^{v-1}\frac{r+i+q}{r+q}.
\]

The estimates in (B1)–(B3) and the subsequent small-\(c\) cases close both possibilities:

- For \(a=2\), \(S/p\ge1\), and the argument proves \(E_1E_2E_3\ge1\).
- For \(a=3\), \(S\ge2/9\) and \(p\le216/625\), so the required threshold is
  \[
  \frac{p}{S}\le\frac{972}{625}=1.5552.
  \]
  The general cases give a lower bound at least \(3\); the final \(c=1\) case gives
  \[
  E_1E_2E_3\ge\frac9{2e}>\frac{972}{625}.
  \]

The occurrences of \(1.7183\) are safe because \(e-1<1.7183\). I certified the needed exponential comparisons independently with rational Taylor bounds.

The local factor called \(E_3=(K/D)^{L_2}\) here is unrelated to the earlier **kab3 estimate E3**. That earlier estimate is not used.

**Case \(a>b\): the two-group and three-group arguments are valid.**

For (Y), the affine endpoint bounds give
\[
R_2(g,f)\ge\frac ga,\qquad D_2\le K,\qquad a\le K,
\]
and therefore
\[
A_k\ge\frac{g+r_2}{K}.
\]

The combined slots are distinct: before \(c_2\) is occupied, a (G) stage uses \(g+L_2\); after its birth, the (Y) slots start strictly below the last possible preceding (G) slot and decrease at each relevant birth. They lie in \(\{1,\ldots,K\}\).

This justifies the sufficient condition
\[
\prod_G\widehat y_g\ge p(s/K)^\delta.
\]
For \(x=0,\delta\ge1\),
\[
p(s/K)^\delta
\le\frac{s/K}{1+sD_1/K}
\le\frac1{1+D_1}\le\frac14.
\]
For \(x\ge1\), the bound \(p\le\beta(1,\delta)\) is correct. Thus (H2) suffices.

The formula for \(\widehat y_g\) in \(b<a<2b\), and its verification of (H2), are correct.

For \(a\ge2b\), grouping B-births and \(c_1\)-leaf births, \(c_2\)-leaf births, and A-births gives the stated multinomial identity. When \(t\ge1\) and \(x+z\ge1\), combining the first two groups gives
\[
p_3\le\beta(t,x+z)\le\beta(t,1).
\]
If \(x+z=0\), distinct \(g\)-values and \(y_g\ge g/N\) give the result directly. The case \(t=0\) is immediate from the multinomial probability bound. Therefore (H3) is sufficient.

**The junction at \(a=20\) has no missing range.**

For \(a\ge6\), the displayed formula for \(y_g\) follows from the endpoints \(f=1,b\). For any \(t\),
\[
\frac{M^t}{t!}\prod_{\text{\(t\) smallest}}y_g
\ge(1-1/a)(1-2/a)P_t.
\]
The factors defining \(P_t\) are initially at least one and, after becoming smaller than one, remain smaller than one. Hence
\[
P_t\ge\min(1,P_{a-1}).
\]

The logarithmic lower bound for \(P_{a-1}\) is correct. In particular,
\[
G''(b)
=-\frac{a-1}{(a-1-b)^2}-\frac{2a}{b^3}<0,
\]
so its minimum on \(2\le b\le a/2\) is attained at an endpoint.

The endpoint estimates at lines 135–136 are positive at \(a=20\) and increase thereafter. I independently certified their initial numerical comparisons using rational bounds for logarithms. Also,
\[
(1-1/a)(1-2/a)\ge\frac{19\cdot18}{20^2}=0.855>0.85
\]
for \(a\ge20\), while
\[
\beta(1,t)\le\frac12.
\]
Thus (H3) holds throughout the claimed infinite range.

The remaining range is exactly
\[
4\le a\le19,\qquad 2\le b\le\lfloor a/2\rfloor.
\]
`cond_small.py:25` enumerates all **72** pairs in this range. There is no omission between the finite computation and the hand proof.

**The seven exceptions and the exclusion of unit factors.**

An important explanation for `cond_small.py:17,21` is:
\[
\widehat y_g=1\quad\Longrightarrow\quad A_k\ge1
\]
at every corresponding (G) stage. Such a stage cannot belong to the selected set under consideration. Therefore stopping at unit-valued factors is valid.

It would be incorrect to read the computation as verifying the same inequalities after arbitrarily adjoining unit-valued factors: some such enlarged inequalities fail. Those additional selected stages are inadmissible here.

I independently recomputed the residual minima from the affine endpoint formulas, without importing the submitted modules. The eligible counts and exact margins are:

| \((a,b)\) | Eligible \(\delta\), with \(g=1\) selected | Minimum (H2) ratio without \(g=1\) | Minimum \(M^\delta\prod\widehat y/(\delta!S)\) |
|---|---:|---:|---:|
| \((4,2)\) | \(1,2\) | \(3/2\) | \(\delta=2\) requires the separate proof |
| \((5,2)\) | \(1,2,3\) | \(36/25\) | \(536870912/405961875>1\) |
| \((6,2)\) | \(1,2,3\) | \(5/4\) | \(9/4>1\) |
| \((6,3)\) | \(1,2\) | \(5/3\) | \(625/256>1\) |
| \((7,3)\) | \(1,2,3\) | \(81/49\) | \(1331/448>1\) |
| \((8,4)\) | \(1,2\) | \(7/4\) | \(28561/8000>1\) |
| \((10,5)\) | \(1,2\) | \(9/5\) | \(128/27>1\) |

For \((4,2),\delta=1\), the ratio is \(117649/93312>1\).

The finite evaluation of \(S\) is exact. For fixed \(n\), the unconstrained optimum is
\[
\mu=\frac{\delta}{\delta+n}.
\]
With
\[
n_*=\left\lceil\frac{\delta(1-\mu_0)}{\mu_0}\right\rceil,
\]
the constrained maximum uses \(\mu_0\) below this threshold; for \(n\ge n_*\), it is \(\beta(\delta,n)\), decreasing in \(n\). Thus the finite list in `cond_small.py:9–11` captures the supremum.

For the remaining \((4,2),\delta=2\) case, lines 146–149 are valid. In the last subcase, the second-order binomial bound gives
\[
p(s/K)^2
\le\frac{3\alpha\theta^2}{1+3\alpha+(9/2)\alpha\theta}.
\]
This expression increases in both positive variables. Since \(\alpha\le5/4\) and \(\theta\le1\),
\[
p(s/K)^2\le\frac{30}{83}<\frac38.
\]
This completes all seven exceptions.

**Reproduction and independent finite verification.**

Both submitted programs exited successfully, with complete standard output identical to their frozen `.out` files. Copies are retained as `cond.reproduced.out` and `cond_small.reproduced.out` in the working folder.

Their actual ranges are:

- `cond.py:22`: all \(b<a<2b\), \(a\le80\), comprising 1,560 pairs; no (H2) failure.
- `cond.py:23`: \(2\le b\le30\), \(2b\le a<6b+20\), comprising 2,436 pairs; precisely the seven reported (H3) exceptions.
- `cond_small.py:25`: all 72 pairs with \(2b\le a\le19\).
- `cond_small.py:27`: the necessary exceptional comparisons, including the explicitly identified failure repaired by the separate \((4,2),\delta=2\) proof.

The wide scan in `cond.py` is diagnostic. No inference to uncomputed large parameters is needed.

The independent programs retained in the working folder are:

- `audit_conditions.py`: exact residual minima and finite comparisons, including 83,864 comparisons over the stated (H2)/(H3) ranges.
- `audit_constants.py`: rational certificates for the transcendental constant comparisons used above.
- `audit_graphs.py`: an adjacency-based subset dynamic program importing none of the submitted code.

The last program checked every graph with
\[
a,b\ge2,\quad L_1\ge L_2\ge1,\quad a+b+L_1+L_2\le11.
\]
It covered **80 graphs**, **37,972 occupied-set states**, and **21,639 transitions of rate below one**. It included every starting vertex, including leaves, and minimized products over all admissible orders and all selected stage sets. Every (II) inequality and every applicable stage-classification bound passed in exact rational arithmetic.

These are finite computational checks, not a replacement for the general proof. I did not rerun the optional `steps.py`, `lemB.py`, and `local.py` diagnostics or remeasure their memory usage.

**The corrected `truth.cpp` description.**

The revised description is accurate:

- `truth.cpp:12` declares both state arrays as `vector<float>`.
- Rates are computed using `double` expressions at lines 14–15, then rounded when stored in `A`.
- Recurrence expressions use `double` intermediates at lines 20–24, then round when stored in `G`.
- Neither the source nor the revised note supplies a rigorous accumulated-error bound.

Accordingly, `kab2-v2/NOTE.md:139` correctly classifies these results as numerical evidence. They are not used to certify Theorem 4.

There is one minor documentation issue: `kab2-v2/NOTE.md:6` points to `../kab/NOTE.md`, which is absent from this frozen bundle. The prerequisite note is available as a separate file, which I read. This does not obstruct the proof.

This was not a blind review: I read the submitted argument and ANS-521 before implementing the independent checks. AMR-2026-038 was accepted as the established prerequisite specified by the request; its interval certificates were not rerun here. No novelty claim or external priority search is made.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a note in Japanese (`kab4/NOTE.md`) and its programs, written before the text of [AMR-2026-042](../papers/colonization-complete-bipartite-leaves/paper.md), and about a corrected sentence in the revised form (`kab2-v2/NOTE.md`) of a note reviewed in ANS-521; the notes are not included, and the line numbers refer to them. Theorem 4 of the note is proved in Sections 5 and 6 of the paper. The programs `cond.py` and `cond_small.py` are included as `same_conditions.py` and `same_small.py`, with the module name in one import line changed; `truth.cpp` is not included and not used in the paper. The programs written for the review are not included. The request number and names of internal folders were removed or replaced; nothing else was changed. SHA-256 of the original report: `81481efd41474dba6b980396a641290dfb1f46cf5b17a0aba13574e7d4406e45`.
