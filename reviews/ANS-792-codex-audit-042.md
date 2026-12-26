# Adversarial audit of AMR-2026-042–047

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report (ANS-792) is an audit of the published texts of the six reports named in the title. The earlier values that it found are credited in [AMR-2026-045](../papers/universal-binary-trees/paper.md) since 2026-12-26. The programs of the reviewer are not included. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `259a76ab3dea34572cbe50d11ce841c187bbdb6bd7c9ead2a616611ede34441a`.

**Audit date:** 2026-12-26 JST.  
**Repository revision inspected:** `87fb09829ededc866d851a81bca3110ecc1a02f3`.

## Findings, ordered by severity

### 1. GAP: AMR-2026-045 omits directly overlapping prior results

The contribution statement in `universal-binary-trees/paper.md:31` includes:

> “the values in Theorems 3 and 7”

However, an earlier public record already contains three of the exact values in Theorem 3:

\[
u(12)=28,\qquad u(13)=30,\qquad u(14)=34.
\]

It also contains the count of **535 smallest 12-universal trees**, reported in the table at lines 77–82.

These results occur in repository commit `ebb27db7ba7520e773b07e971ba868cc7ce8e6df`, dated 2026-12-01 in GitHub metadata, before AMR-2026-045’s publication:

- *Minimum height in universal rooted phylogenetic tree shapes*: Theorems 1 and 3 give \(u(12)=28\) and \(u(13)=30\); the enumeration paragraph gives 535 minimizing hosts at order 12. Its definitions explicitly use the same rooted, unordered, full binary trees and leaf-induced restrictions. [Pinned manuscript](https://github.com/vltanh/phylogenetics-open-questions/blob/ebb27db7ba7520e773b07e971ba868cc7ce8e6df/answers/packages/clifton2023.1-universal-tree-height/paper.tex)
- The-Anh Vu-Le, *Constructing minimum universal rooted phylogenetic tree shapes*: the finite-results theorem gives \(u(14)=34\) and a 36-leaf 15-universal host. [Pinned manuscript](https://github.com/vltanh/phylogenetics-open-questions/blob/ebb27db7ba7520e773b07e971ba868cc7ce8e6df/answers/packages/clifton2023.2-minimum-universal-trees/docs/paper.tex)
- The date is supported by the [commit metadata](https://github.com/vltanh/phylogenetics-open-questions/commit/ebb27db7ba7520e773b07e971ba868cc7ce8e6df).

**Affected passages:** paper lines 9, 29–31, 77–84, 128, and 203–209; the report README’s presentation of the computed contributions; and the repository README row at line 46.

**Classification:** **GAP in prior-work coverage and contribution attribution**, not a false numerical theorem. The search account at line 209 is explicitly limited, so I do not classify its description of what the authors found as a false universal assertion. Nevertheless, the missing overlapping results should now be cited and distinguished from the additional computations.

**Repair:** credit the earlier exact values at orders 12, 13, and 14, the earlier order-15 upper bound, and the count 535. Describe their recovery here as independent recomputation. This does **not** establish that the earlier records contain the connection with ordered factorizations, the complete equality classification, the later exact values, or the constant \(1.0179\).

### 2. No mathematical counterexample found

| Report | Result of this audit |
|---|---|
| AMR-2026-042 | **No error found** in the main proof or its stated scope. |
| AMR-2026-043 | **No error found** in the main proof or Appendix A’s mathematical arguments. |
| AMR-2026-044 | **No error found** in the main asymptotic proof or explicit packings. |
| AMR-2026-045 | **Prior-work GAP above.** No false mathematical result found. |
| AMR-2026-046 | **No error found** in the formulas, proof, or tested boundary cases. |
| AMR-2026-047 | **No error found** in the moment argument or certified exponent. |

This is not a claim that every supplied computation or formalization was independently reproduced. The exact scope of the checks is recorded below.

## Method and evidence labels

- **PROVED:** a mathematical argument checked here, including explicitly identified finite certificates.
- **COMPUTED:** a bounded calculation, with its range stated.
- **CONJECTURED:** a proposed conclusion beyond the proved or computed scope.

I did not open the earlier review files or use their verdicts as evidence. The initial definition-based programs were written before inspecting the reports’ supplied programs. Strict proof-blindness was not achieved: some proof paragraphs were included in the initial statement-extraction reads.

All new programs and scratch files were confined to the designated working folder. The audited repository remained unchanged. Computations ran sequentially, without `nice`, `ps`, Lean, or a multithreaded solver.

For line references below, each report’s `paper.md` is abbreviated by its report number.

---

## AMR-2026-042: complete bipartite graphs with at most two leaf-bearing cores

### Main theorem, with quantifiers

For every pair of integers \(a,b\ge2\), assign nonnegative integer leaf counts to the \(a+b\) vertices of \(K_{a,b}\), with positive counts at at most two vertices. Let the resulting graph have \(n\) vertices and put \(N=n-1\).

For **every** admissible occupation order, **every** integer \(0\le j\le N\), and **every** set \(\mathcal J\subseteq\{1,\ldots,N\}\) of size \(j\),

\[
\prod_{k\in\mathcal J}A_k\ge \frac{j!}{N^j},
\qquad
A(S)=\sum_{v\in S}\frac{|N(v)\setminus S|}{d(v)}.
\]

The empty product covers \(j=0\).

Corollary 1.2 extends this to connected graphs whose bridge pieces belong to the three stated classes. For every starting vertex it then gives the continuous-time stochastic bound and

\[
T(G,v)\le n(n-1)H_{n-1}.
\]

### Independent exact test

**COMPUTED.** `audit_exact.py` constructs adjacency sets directly. A dynamic program over connected occupied subsets minimizes products over both:

1. all admissible paths to the subset; and
2. all choices of selected stages.

Thus it checks every stage subset, not merely the product of all rates along a few orders.

Results:

- **114 graphs**, covering \(2\le a\le b\le4\), at most four leaves in total, at most two leaf-bearing cores, and \(n\le10\), up to core permutations.
- **24,361 connected-subset states** processed.
- All product inequalities passed.
- Zero leaves, one centre, two centres on either side arrangement, \(j=0,1,N\), and leaf-starting orders were included.
- A further **47 tree boundary cases** with a side of size one, including \(n=2\), passed. These are outside Theorem 1.1 but relevant to its boundary discussion.

### Proof audit

| Item and lines | Verdict | Re-derivation and extreme cases |
|---|---|---|
| Reduction to rates below one, 49–51 | **CORRECT — PROVED** | Delete a selected rate at least one and apply induction. The remaining comparison uses precisely \(j\le N\), including \(j=N\). |
| Binomial splitting, 53–67 | **CORRECT — PROVED** | The factorial identity is exact. The probability bound permits class counts larger than their denominator budgets, as the text states. |
| Lemma 2.1, 73–75 | **CORRECT — PROVED** | Separate linearity reduces the rectangle to its boundary corners. The smallest parameters \(a=b=2\) cause no failure. |
| Lemma 3.1, 85–87 | **CORRECT — PROVED** | Minimize the linear expression at \(f=1,b\). Both occupied- and empty-centre cases have the stated different values of \(e+g\). |
| Lemma 3.2, 95–109 | **CORRECT — PROVED** | All factors except possibly the final one are at least one. The exceptional \(\alpha=1,2\) cases need, and receive, their separate binomial bounds. The cases \(m=0\) are covered. |
| Lemma 4.1, 121–133 | **CORRECT — PROVED** | The corner calculation produces exactly the two listed deficiencies. Two deficient stages can occur only in the small exceptional configuration used in the subsequent product bound. |
| Lemma 4.2, 156–225 | **CORRECT — PROVED with finite arithmetic** | I checked the zero-count and singleton-count cases, the absence of an interior maximum, and the boundary estimates. The distinction \(t\le D_2-1\) is essential and retained. |
| Lemma 5.1, 243–259 | **CORRECT — PROVED** | Endpoint minimization in \(f\), then in \(e\), gives the listed exceptions. The potentially troublesome \(a=2,3\) cases are handled separately. |
| Section 5.1, approximately 285–310 | **CORRECT — PROVED using the cited external theorem** | The constructed complete-graph order realizes the required product of rates. The subsequent binomial comparison handles \(t=0,1,2\), including no ordinary stages. |
| Section 5.2, approximately 312–357 | **CORRECT — PROVED** | At a minimizing pair, deleting either kind of stage gives the two inequalities leading to (5.2). Since \(K<D\), they exclude \(t\le a-2\). The remaining possibilities are exactly \((a,t)=(2,1),(3,2)\). The small residual \((\ell,v)\) cases satisfy the displayed bounds. |
| Lemma 6.1, 373–379 | **CORRECT — PROVED** | The three birth classes exhaust the possibilities. Their rank parameters decrease at the relevant births; the stated denominator comparisons hold because \(a,D_2\le K\). |
| Lemma 6.2, 403–419 | **CORRECT — PROVED with finite arithmetic** | The sorted-product lower bound is valid despite the two exceptional final entries. For \(a\ge20\), the concave endpoint estimate is positive at both endpoints. |
| Seven exceptional pairs, 421–441 | **CORRECT — PROVED with finite arithmetic** | Factors equal to one must be excluded exactly as stated. The last \((4,2)\), \(\delta=2\) calculation closes the remaining case. |
| Theorem 1.1, line 29 | **CORRECT**, with the disclosed dependence on AMR-2026-038. |
| Corollary 1.2, 33–37 | **CORRECT application** of the cited bridge-composition and stochastic-comparison results. Those earlier reports’ complete proofs were not re-audited here. |

**COMPUTED independently:** `audit_more.py finite042` reproduced all proof-essential finite comparisons in (4.2), the \(H(3)\) checks, the seven failures of (H3) for \(a\le19\), and the exceptional (H2)/\(\Sigma\) comparisons.

### Abstract, status, and README

The abstract at line 11, theorem at line 29, report README lines 5–29, and repository README line 43 agree on the graph class and the dependence on finite arithmetic. They do not extend the theorem to three or more centres. I found no scope inflation.

The historical assertions about earlier reviews were not independently authenticated.

---

## AMR-2026-043: balanced core-by-core orders

### Main theorem, with quantifiers

For every integer \(s\ge2\), every assignment of nonnegative integer leaf counts to all \(2s\) cores of \(K_{s,s}\), every admissible **core-by-core** order, every \(0\le j\le N\), and every set of \(j\) stages,

\[
\prod_{k\in\mathcal J}A_k\ge \frac{j!}{N^j}.
\]

Core-by-core means that all leaves belonging to the current core are occupied before the next core. A permissible initial leaf can be exchanged with its core.

This is a theorem about that restricted family of orders. It does not establish the all-orders property (II) or a colonization-time bound for arbitrary leaf allocations.

### Independent exact tests

**COMPUTED.**

- \(s=2\): every labelled allocation with each leaf count in \(\{0,1,2\}\), total leaves at most six, and \(n\le10\).
- \(s=3\): every labelled allocation with leaf counts in \(\{0,1\}\) and total leaves at most three.
- **118 allocations and 19,360 admissible core orders** in total.
- Rates were calculated from adjacency sets and compared using exact fractions.
- Every \(j\) passed.

I also independently reimplemented the proof’s finite interval obligations in `audit_intervals.py`. Its logarithm enclosures use a different fixed-precision rational implementation of the atanh series, with an explicit tail bound.

All of the following passed:

- the **12,288** small-\(y\) boxes for Lemma 2.1;
- B2 and B3;
- H4;
- all B4 boxes for \(2\le s\le9\), including the capped monotonicity treatment of unbounded leaf counts.

### Proof audit

| Item and lines | Verdict | Main check |
|---|---|---|
| Rate decomposition and sufficient logarithmic bound, 38–64 | **CORRECT — PROVED** | These account for all leaf births and all but the final core boundary. \(C\le G(j)\) implies every selected-stage product inequality. |
| Lemma 2.1, 72–86 | **CORRECT — PROVED with finite certificates** | The analytic argument for \(n\ge4\) has the correct signs and denominator. Small intervals were independently certified. |
| Payment bounds (3.2), (3.3), 102–116 | **CORRECT — PROVED** | The payer ranks are distinct. The receiver function used in Jensen is convex on positive arguments. The \(q=0\) convention avoids division by zero. |
| Lemma 3.1, 118–126 | **CORRECT — PROVED** | If \(\tau\ge q\), there are no positive terms. Otherwise there are at most \(q\), each bounded by \(\ln(q/\tau)\). |
| Lemma 3.2(a), 128–134 | **CORRECT — PROVED** | Its hypotheses make both cost and positive outgoing payment vanish. |
| Lemma 3.2(b), 136–154 | **CORRECT — PROVED** | The monotonicity comparison works separately for \(w\le1\), active \(w>1\), and inactive \(w>1\). |
| Lemma 3.2(c), 156–175 | **CORRECT — PROVED** | The two ranges \(\tau<w\) and \(w\le\tau<y\) give the required slope bounds. \(s\ge2\) supplies the necessary slack. |
| Lemma 3.3, 177–193 | **CORRECT — PROVED** | The finite-sum rearrangement is exact; when both compared logarithms are positive, \(y\le w(l+1+r)\) is sufficient and true. |
| Lemma 3.4, 195–205 | **CORRECT — PROVED** | Choosing the latest assigned **time**, rather than the latest indexed payer, ensures all relevant cores occur in one reciprocal-sum bound. |
| Inequality (B), 258–275 | **CORRECT — PROVED with finite certificates** | The AM–GM and rounding-error comparison is valid. The remaining \(M=2,3\) range was independently certified. |
| Inequality (A), 277–282 | **CORRECT — PROVED with finite certificates** | The \(b=0\) case, large-\(w\) case, and capped tail argument cover their boundaries without a missing interval. |
| Final sum, 209–248 | **CORRECT — PROVED** | For \(w>1\), the error budget is absorbed by (A). For \(w\le1\), the cases of zero, one, or at least two positive contributors are exhaustive; convexity then reaches \(P(j)\). |
| Theorem 1.1, line 28 | **CORRECT — PROVED with the independently reproduced finite obligations.** |
| Proposition A.1, 363–369 | **CORRECT — PROVED** | On the smaller side, the changed payments retain the required receiver lower bound and payer upper bound. |
| Lemma A.2(i), 385–401 | **CORRECT — PROVED** | Both \(l\le\lfloor y\rfloor-1\) and \(l\ge\lfloor y\rfloor\) give (A.4). The contextual assumption \(\alpha\ge2\) is available. |
| Lemma A.2(ii), 403–426 | **CORRECT — PROVED** | The two cases \(H\ge w\) and \(H<w\) are valid. The monotonicity argument stops at either all \(y_i=w\) or \(H=n\); both boundary calculations close. |
| Proposition A.3, 428–446 | **CORRECT — PROVED** | The slope after lowering \(H\) is nonnegative because \(n\le h-1\). The final use of (A.6) has the necessary hypotheses. |

### Appendix examples

**COMPUTED independently:** the fourth table example has

\[
\frac{\exp(\text{left side of A.9})}
     {\exp(P(3))}
=\frac{417316}{416025}>1.
\]

Thus it really disproves that proposed finishing inequality. The small hand-checkable obstruction in the second example also passes, as does

\[
\frac{2500500025}{800760168}>3
\]

for the proposed replacement of \(G(y_z)\) by \(P(y_z)\).

**COMPUTED by rerunning the supplied program:** `unequal_examples.py` reproduced all stated large-example signs and ended with `ALL CLAIMS TRUE`. In particular, the \(a=800\) margin was enclosed by

\[
[-4982.83889094,\,-4982.83889093].
\]

This is a rerun, not an independent implementation of the large examples.

### Abstract, status, and README

The abstract, paper lines 28–34, report README lines 8–13, and repository README line 44 consistently preserve the core-by-core restriction. The appendix’s failed auxiliary inequalities are not presented as counterexamples to (II). No overclaim found.

---

## AMR-2026-044: cubic-lattice bar packings

### Main theorem, with quantifiers

For each integer \(m\ge2\), let \(\delta_3(m)\) be the infimum of the lower covered density, along growing cubes, over **all** maximal packings of \(\mathbb Z^3\) by disjoint axis-parallel bars of \(m\) cells. Define

\[
c_3=\liminf_{m\to\infty}m\delta_3(m).
\]

The main theorem asserts

\[
c_3\ge
\frac32+\frac1{1586+\sqrt{2514944}}
>1.5003.
\]

This is an asymptotic liminf bound. It does not assert this improved constant divided by \(m\) as a pointwise lower bound for every finite \(m\).

### Independent exact tests

**COMPUTED.** From the table’s residue definitions, without the supplied checker:

- every bar class for \(m=3,4,5,6\) was expanded;
- covered residues were checked for disjointness;
- every residue and every axis window was tested for maximality;
- the densities were exactly
  \[
  21/40,\quad4/9,\quad25/67,\quad10/31;
  \]
- deletion controls created empty windows.

All **11** entries of `family.json` were also checked independently from their residue descriptions, including the formula for their index and the density-comparison identity.

For the boundary \(m=2\), exhaustive enumeration of matchings on the \(2\times2\times2\) torus found eight maximal matchings covering six cells and nine covering all eight. This is a finite consistency test, not a proof of the infinite optimum.

An asymptotic theorem cannot be established or refuted by these finitely many \(m\). The substantive audit therefore concerns its argument.

### Proof audit

| Item and lines | Verdict | Re-derivation |
|---|---|---|
| Periodic reduction, line 34 | **CORRECT — PROVED** | Removing crossing bars affects a boundary layer. Any subsequently insertable bar must meet that layer; adding bars cannot create a new empty window in the interior. The density error tends to zero for fixed \(m\). |
| Proposition 1, 36–40 | **CORRECT — PROVED** | Summing the empty-run inequalities counts one obstacle per parallel bar and \(m\) per transverse bar. Solving gives the stated denominator. |
| Proposition 2, 42–46 | **CORRECT — PROVED** | The preimage is partitioned into the described bars. Every axis window maps to a planar axis window, preserving maximality and density. |
| Lemma 4, Cases 0–2, 75–83 | **CORRECT — PROVED** | Maximality bounds unmarked runs; short gaps charge \(\varepsilon_2\); the last case counts a triangular region of \((u,s)\) pairs with the stated leading term. |
| Lemma 4, Case 3, line 85 | **CORRECT — PROVED** | The assignment must retain the pair \((r,q'')\). That pair is injective, and its multiplicity at a fixed \(r\) is bounded by the excess-hit count. |
| Lemma 4, Case 4, 87–93 | **CORRECT — PROVED** | Distinct assigned hits have distinct \(x'\). The per-window grouping inequality prevents excess from being charged more than once when summing over bars. |
| Lemma 4 conclusion, 95 | **CORRECT — PROVED** | The five cases cover the event. Reflection supplies negative displacements. |
| Lemma 5, 99–107 | **CORRECT — PROVED** | The intermediate label is 2, 3, or undefined. In the first case the second leg is traversed backwards, as required. |
| Cube counting, 111–122 | **CORRECT — PROVED** | Defined labels take at least two values. Summing the positive deficits gives the displayed \(2\sum T_{ij}+6\varepsilon\) error. |
| Limit and Theorem 3, 127–147 | **CORRECT — PROVED** | Parameters stay fixed while the packing limit is taken. Only afterwards are they chosen in terms of \(e=2c-3\). |
| Proposition 6, 153–164 | **CORRECT — COMPUTED exact constructions**, independently checked above. |
| Domino equality, line 179 | **CORRECT — PROVED** | Empty-to-covered neighbour incidences give empty cells no more numerous than dominoes; the residue construction attains equality. |
| Pattern comparison, 183–197 | **CORRECT — PROVED** | The density difference has numerator \(m(m^2-8m+11)\). The existence qualification is retained. |
| Two counting obstacles, 219–225 | **CORRECT — PROVED** | The single-cell ratio and the stated mixture calculations work. Neither is claimed to yield an actual lower-density dissection. |

For the main constant, substitution of
\(\kappa=\tau=\sqrt{e/c}\) gives

\[
c\ge2-16\sqrt{ec}-12e.
\]

Consequently

\[
16\sqrt{\frac{e(3+e)}2}+\frac{25e}{2}\ge\frac12.
\]

The smaller equality root satisfies

\[
113e^2-1586e+1=0,
\]

whose discriminant is exactly \(2514944\). The root used in the paper is on the valid branch before squaring. I found no sign or extraneous-root error.

### Abstract, status, and README

The abstract at line 9 and repository README line 45 distinguish the asymptotic theorem, explicit upper-bound packings, uncertified integer-programming searches, and conjectured exact optima. They also correctly state that the improved asymptotic theorem is not formalized in Lean.

**Not repeated here:** the index-\(\le51\) integer programs, annealing, segment searches, and Lean compilation. Their disclosed limitations are appropriate.

---

## AMR-2026-045: universal binary trees and ordered factorizations

### Main results, with quantifiers

Let \(u(n)\), for each integer \(n\ge1\), be the minimum leaf count of a rooted unordered full binary tree containing every \(n\)-leaf such tree as a leaf-induced restriction.

Let \(H(1)=1\), and let \(H(m)\) count ordered factorizations into integers at least two. Put \(F(n)=\sum_{m\le n}H(m)\).

The report asserts:

1. For every \(n\ge1\),
   \[
   u(n)\ge1+\sum_{s=2}^{n}u(\lfloor n/s\rfloor)\ge F(n).
   \]
2. For every \(n\ge1\),
   \[
   u(n)=F(n)\iff n\le10\ \text{or}\ n=12.
   \]
3. The exact values for \(12\le n\le20\) are
   \[
   28,30,34,36,44,47,54,57,64.
   \]
4. There is \(n_0\) such that, for every \(n\ge n_0\),
   \[
   u(n)\ge1.0179F(n).
   \]

The prior-work omission affecting the presentation of these contributions is described first in this audit.

### Independent computations

**COMPUTED.**

- Exhaustively generated all unordered host shapes through 14 leaves and their induced restrictions. This independently gives
  \[
  u(1),\ldots,u(8)=1,2,3,5,6,9,10,14.
  \]
- Checked the ordered-factorization recursion against direct divisor-based counts through \(n=40\).
- Independently checked every supplied witness for \(9\le n\le20\) against every \(n\)-leaf target shape. The largest target layer contains **293,547** shapes.
- Removing a leaf from each witness at \(n=12,18,19,20\) was detected.
- The witness-checking process reported peak RSS **243,892,224 bytes**.
- Independently evaluated \(f(n)\) and \(v(n)\) through 200:
  - equality through 32;
  - \(f(33)=154<155=v(33)\);
  - precisely 104 strict comparisons through 200;
  - every required interval condition for the reconstructed order-33 hanging capacities passed.

**COMPUTED by rerun:** the supplied tight-height search reproduced the finite exclusions used in Theorem 2 and ended with `ALL OK`.

I also rebuilt the order-19 search, adding only assertions that its compressed memo keys remain in a range where their encoding is injective. It excluded 53-, 54-, 55-, and 56-leaf hosts. The final line was:

```text
leaves 56: 0 trees (tested 87948959)
```

This run used a 2.5 GB self-imposed memory guard and completed normally. It is a replay of the published search algorithm, **not** an independent lower-bound implementation.

### Proof audit

| Item and lines | Verdict | Main check |
|---|---|---|
| Factorization recursion, 17–21 | **CORRECT — PROVED** | Splitting off the first factor and summing over integers up to \(n\) gives the floor recursion. |
| Lemma 1, 39–45 | **CORRECT — PROVED** | Unary suppression preserves internal branch images. Binary refinement of a higher-degree node can realize the two branches at their new LCA without changing the leaves. |
| Lemma 2, 51–55 | **CORRECT — PROVED** | Replacing target leaves by height-\(h\) caterpillars forces incomparable images of height at least \(h\). Moving them down to height exactly \(h\) preserves their LCA relations. This includes \(h=0\) and \(k=1\). |
| Theorem 1, 25 and 57 | **CORRECT — PROVED** | Internal vertices partition by height, and their number is \(u(n)-1\). Induction against the equality recursion for \(F\) gives \(u\ge F\). |
| Theorem 2, 61–67 | **CORRECT mathematical reduction; COMPUTED finite exclusions** | Equality forces tight height counts and height at most \(n-1\). The described construction of successive height truncations is exhaustive. For \(n\ge26\), strictness propagates from \(\lfloor n/2\rfloor\ge13\). The finite exclusion program was replayed. |
| Lemma 3, 71–73 | **CORRECT — PROVED** | Each deleted target leaf can be restored in an unused branch of the image of its parent. Distinct restorations remain in disjoint branches. |
| Theorem 3 and Proposition 8, 75–88 | **CORRECT search method; COMPUTED results** | The slack sum bounds the maximum height and enumerates its allocations. Requiring a sample of targets is sound for negative results. Not every lower-bound run was repeated here. |
| Theorem 7, 90–94 | **CORRECT method and independently verified upper witnesses** | The order-19 lower search was replayed. The order-18 and order-20 lower searches were not independently reimplemented here. |
| Proposition 9, 102–108 | **CORRECT — PROVED** | The sequence-dominating induction and stopping vertex give the exact three-part leaf budget, including \(a=1,n-1\). |
| Proposition 10, 120–124 | **CORRECT — PROVED and COMPUTED** | The interval hitting condition suffices for heavy-path embedding. The recursive split of obligations is valid; the integer evaluations and order-33 certificate were independently checked. |
| Proposition 4, 134–136 | **CORRECT — PROVED** | Expanding the floor convolution and the factorization recurrence gives the same uniquely determined recursion as \(u\). |
| Corollary 5, 140–166 | **CORRECT — PROVED with computed inputs** | The floor fibres are counted by differences of \(F\); Kalmár asymptotics give the stated coefficients. All coefficients are positive. |
| Corollary 6, 168–170 | **CORRECT — PROVED** | Partial summation gives \(\sum_{m\le n}H(m)m^{-\beta}=O(n^{\rho-\beta})\) for \(\beta<\rho\). |

For Corollary 5 I separately checked the zeta-root bracket and obtained the enclosure

\[
1.01793837377
<
1+\sum_{k\le25}d_k
   \bigl(k^{-\rho}-(k+1)^{-\rho}\bigr)
<
1.01793847938,
\]

consistent with the paper’s wider enclosure.

Using the lower bound \(u(19)\ge56\), rather than the later exact value 57, merely weakens this constant; it is not an error.

### Abstract, status, and README

The abstract and repository README line 46 correctly describe the mathematical scope and computational dependence. The outstanding correction is **attribution**: the earlier values and count identified above should be acknowledged.

I did not compile or fully audit `UBT.lean`. Its claimed formal scope is narrower than the whole report and is described accordingly.

---

## AMR-2026-046: subtraction games near an odd multiple

### Main theorem, with quantifiers

Choose integers

\[
a\ge2,\quad N\ge2,\quad \sigma\in\{-1,1\},\quad
1\le\delta<a,
\]
and define
\[
b=(2N-1)a+\sigma\delta,\qquad h=a+b.
\]

Choose \(0\le I\le N-1\), and either:

- **(C):** \(\delta\le e\le a\), with
  \(r=(2I+1)a+\sigma e\ne b\); or
- **(Z):** \(\sigma=1,\ I=N-1,\ e=a+\delta,\ r=h\).

Put

\[
Q=\lceil e/\delta\rceil-1,\quad
\rho=(Q+1)\delta-e,
\]
and
\[
T=
\begin{cases}
NQ+N-2-I,&I\le N-3,\\
\max(0,NQ-1),&I\ge N-2.
\end{cases}
\]

For **every integer** \(c\equiv r\pmod h\) with \(c\ge(T+6)h\), the least eventual Grundy period is \(a+c\). The least preperiod is zero if \(T=0\). Otherwise it is

\[
T(b+c)-r+\kappa,
\]

with

| | \(I\le N-3\) | \(I=N-2\) | \(I=N-1\) |
|---|---:|---:|---:|
| \(\sigma=1\) | \(-2a-\rho\) | \(b-3a-\rho\) | \(b-a-\rho\) |
| \(\sigma=-1\) | \(-3a+\delta\) | \(b-4a+\delta\) | \(b-2a+\delta\) |

The two exceptions require \(T=1,\sigma=-1,I=0,e>a-\delta\):

\[
\ell=
\begin{cases}
c+h+\delta-r,&N\ge3\text{ or }2\delta\le a,\\
c+h+a-\delta-r,&N=2,\ 2\delta>a.
\end{cases}
\]

### Independent exact tests

**COMPUTED.** Direct mex recurrence, without using `locate`, `predict`, or the report’s word code:

- **3,780 games** covering \(2\le a\le8\), \(2\le N\le4\), both signs, all allowable \(\delta,I,e\);
- the first two admissible \(c\) in each (C) class, and the first in each (Z) class;
- largest \(c=2421\);
- noncoprime parameters, \(e=\delta,a\), \(T=0,1\), both exceptions, and zero residues included.

For each game, I verified a repeating block of length equal to the maximum move. Determinism of the mex recurrence then certifies continuation indefinitely. I checked primitivity of the eventual period and, when \(\ell>0\), the mismatch immediately before \(\ell\).

Additional exact tests:

- **14,256** periodic three-unit strings for Lemma 1;
- **2,496** periodic four-row strings for Lemma 2;
- **651** Proposition 2/3 cases with \(\delta=1\), at their stated lower thresholds for \(c\).

All passed.

### Proof audit

| Item and lines | Verdict | Main check |
|---|---|---|
| Lemma 1, 86–88 | **CORRECT — PROVED** | The adjacent-unit condition in the minus case supplies the needed predecessor values. The remaining condition is exactly avoidance of the current value at distance \(b\). |
| Lemma 2, 90–98 | **CORRECT — PROVED** | The row-coordinate cases give the required avoidance. The excluded consecutive-\(W\) case is a real exception. |
| Lemma 3, 142–148 | **CORRECT — PROVED** | The exponents decrease in the stated residue class. Counting the first all-\(-\rho\) window gives precisely \(T\). The restriction \(T\ge1\) is necessary and present. |
| Lemma 4, 156–166 | **CORRECT — PROVED** | The predecessor-window relations propagate negative exponents. The proof separately ensures that the earlier windows being invoked exist. |
| Lemma 5, 170–196 | **CORRECT — PROVED** | Marked, unmarked, tail, and left-of-window cases cover the inequalities. The \(N=2\) split at \(2\delta=a\) and the two initial exceptions are necessary. |
| Lemma 6, 200–266 | **CORRECT — PROVED** | The four-letter mex table suffices. The coordinate shift by \(q\), first-row correction, window, tail, and eventual long rows supply all positions. Exceptional initial swaps are used where the ordinary input fails. |
| Lemma 7, 268–270 | **CORRECT — PROVED** | A step advances the right boundary by either \(h\) or zero. The initial phases give both the congruence and size bound. |
| Lemma 8, 272–274 | **CORRECT — PROVED** | At the terminal state there are no 3s; the resulting units satisfy Lemma 1’s adjacency condition and distance-\(b\) avoidance. |
| Lemma 9, 286–296 | **CORRECT — PROVED** | The incoming word is still the two-move word throughout the stated interval. The anchor correction handles the last residue band. |
| Lemma 10, 298–308 | **CORRECT — PROVED** | The exchanges are forced by the mex values and propagate through the tail and next \(W\). |
| Lemma 11, 310–322 | **CORRECT — PROVED** | For the zero residue the last \(\delta\) positions are exchanged, as in the explicit displayed word. |
| Lemma 12, 334–365 | **CORRECT — PROVED** | The table’s mex values give both the stationary exceptional word and the one-turn relation. \(e=\delta\) is separately the \(T=0\) case. |
| Theorem 1 induction, 369–377 | **CORRECT — PROVED** | The long-row phase and \(c\ge(T+6)h\) justify the overlap between successive induction intervals. |
| Least preperiod, 379–401 | **CORRECT — PROVED** | The last differing position gives the general table. The two exceptional comparisons give their different final positions. |
| Least period, 403 | **CORRECT — PROVED** | There is a unique cyclic transition from a long-row gap to a shorter gap. In E2 there is one block of 3s. Either property excludes a proper rotation. |
| Proposition 2, 407 | **CORRECT — PROVED** | The new move duplicates an existing predecessor value. The two-move word remains valid and primitive. |
| Proposition 3, 409–420 | **CORRECT — PROVED** | The initial synchronization gives period \(b+c\). The length hypothesis permits Fine–Wilf; a smaller divisor would force the excluded residue \(c\equiv a\). |
| Corollary 4, 62–64 | **CORRECT — PROVED** | For \(\delta=1\), the residue bands partition all classes, and the exceptional parameters reduce as stated. |

### Abstract, status, README, and prior work

The abstract and repository README line 47 retain “large \(c\),” partial residue coverage for \(\delta>1\), and the two exceptions. No overclaim found.

The recent primary sources support the distinctions made in the literature section:

- Manabe’s revised classification covers pure periodicity and explicitly leaves general positive-preperiod eventual periods undetermined. [arXiv:2609.05358](https://arxiv.org/abs/2609.05358)
- Low’s December result states equality of outcome and Grundy eventual periods for at most three moves, including positive preperiods. [arXiv:2612.36820](https://arxiv.org/abs/2612.36820)
- Ward-group notes contain observed word patterns, appropriately acknowledged in the report. I retrieved the cited `verifiedcases2023.tex` at the specified revision. [Pinned notes](https://github.com/ZacharyHenderson111/AIM2024/blob/0083e70bc0145e1aaef2cd77fa72fef20557fa6f/CollectiveNotes/oldVerifiedCases/verifiedcases2023.tex)

I found no recent record establishing the entire main preperiod formula.

---

## AMR-2026-047: universal tanglegrams

### Main theorem, with quantifiers

For every integer \(r\ge6\) and real \(\gamma\ge0\) satisfying

\[
\sum_{i=1}^{r-1}\binom ri
\left[
\left(\frac ir\right)^i
\left(1-\frac ir\right)^{r-i}
\right]^{1+\gamma}>2,
\]

there exists \(c=c(r,\gamma)>0\) such that, for **every integer** \(n\ge1\),

\[
q(n)\ge c n^{2+\gamma}.
\]

Here \(q(n)\) is the minimum number of matching edges in a tanglegram containing every size-\(n\) tanglegram as an induced subtanglegram.

The corollary takes \(r=21,\gamma=21/250=0.084\).

### Independent exact tests

**COMPUTED.**

Using integer root bounds at scale \(10^{20}\), independently of `gamma_exact.py`, I enclosed the required sum between

\[
\frac{100067955954149515423}{50000000000000000000}
\quad\text{and}\quad
\frac{50033977977075281999}{25000000000000000000}.
\]

Both bounds exceed two. The lower bound is approximately \(2.00135911908299\).

I also reproduced exactly

\[
\sum_{i=1}^{7}\binom8i
\left(\frac i8\right)^i
\left(1-\frac i8\right)^{8-i}
=\frac{294259}{131072}.
\]

A separate canonical enumeration from labelled leaf matchings found respectively

\[
1,\ 1,\ 2,\ 13
\]

tanglegram types at sizes \(1,2,3,4\). The stated size-four host realizes both size-three types, independently confirming \(q(3)=4\).

### Proof audit

| Item and lines | Verdict | Main check |
|---|---|---|
| Lemma 3, 35–37 | **CORRECT — PROVED** | Automorphism orbits have at most \(4^{n-1}\) matchings. Distinct induced tanglegram types require distinct edge subsets, each supplying an ordered tuple counted by \(Q_X(L)\). |
| Recursion (2), 41–45 | **CORRECT — PROVED** | The four events are all-left, all-right, and the two root-separated assignments. Equal branch shapes do not remove the second assignment of their labelled leaf sets. |
| Random-tree construction, 49–51 | **CORRECT — PROVED** | All recursive sizes are strictly between zero and \(n\). Complementary rounding is symmetric; the middle split for even \(r\) is averaged. |
| Lemma 5, 73–81 | **CORRECT — PROVED** | The estimate is uniform near \(x=0,1\), not merely pointwise. The small-\(x\) tail uses \(r/2-1\ge2\), valid for \(r\ge6\). |
| Entropy identity, 85–91 | **CORRECT — PROVED** | Linear exponential terms cancel. Since there are finitely many split indices, one common rounding threshold suffices. |
| Proposition 4, 93–111 | **CORRECT — PROVED** | Induction is first on target size, then host height. \(n_0>r\) ensures the required subadditive power. Jensen transfers the smaller-target moment bounds, and conditional independence permits multiplication. |
| Factor two, 102–111 | **CORRECT — PROVED** | Both cross-root assignments survive averaging. The identity \((1-2\eta)(1+\eta)^2=1-3\eta^2-2\eta^3\) supplies the strict margin. |
| Theorem 1, 59–62 | **CORRECT — PROVED** | Some target in the random support has probability at most \(K(n)\). Combining Lemma 3 with the factorial lower bound gives \(n^{2+\gamma}\), with a constant independent of \(n\). |
| Corollary 2, 25–27 | **CORRECT — PROVED with independently reproduced integer certificate.** |
| \(q(3)=4\), line 118 | **CORRECT — PROVED and independently COMPUTED.** |

### Abstract, status, and README

The abstract at line 9 and repository README line 48 match the theorem. They preserve the unspecified positive multiplicative constant and do not claim an improved upper bound.

**Not repeated here:** the enumeration through host size seven for \(q(4)\ge8\), the optimization over \(r\le120\), and the floating-point moment experiment. None is needed for the main exponent.

---

## Recent prior-work search and access limits

Searches were performed on 2026-12-26 JST, targeting records from **2026-06-26 through the audit date**, with older foundational sources checked where relevant.

| Reports | Topic queries used | Outcome |
|---|---|---|
| 042–043 | “colonization times,” “Moran,” “bipartite,” “pendant leaves,” “core-by-core,” asynchronous push | No directly overlapping recent theorem located. The foundational Kopfová–Tkadlec article is older than the six-month window. |
| 044 | “clumsy packing,” “cubic lattice,” “bars,” “rods,” “minimum density,” “maximal packings” | No recent record containing the improved constant or the whole main result located. |
| 045 | “universal binary trees,” “universal rooted phylogenetic tree shapes,” “ordered factorizations,” “One cutoff gives,” and the cited Zenodo identifier | **Found the directly overlapping December records described above.** |
| 046 | “subtraction games,” “odd multiple,” “preperiod,” “Manabe,” and Ward-group repository terms | Retrieved Manabe, Low, and the cited Ward-group notes. No full antecedent of the main formula located. |
| 047 | “universal tanglegrams,” “lower bound,” “2.084,” and combinations with “2026” | Found the foundational Clifton et al. work and related repositories, but no antecedent of the moment theorem or exponent. |

The searches included general web results, arXiv, Zenodo-indexed results, and GitHub repository/code searches. I also searched relevant issues in `the-omega-institute/trureturing` and pull requests in `lefttosolve2/open-math-agents`. Matches on unrelated tree or subtraction problems were not counted as antecedents.

**Access limitations:**

- The cited Zenodo record `10.5281/zenodo.24567082`, its DOI endpoint, the attempted DataCite endpoint, and the attempted Zenodo API query were not retrievable through the web tool. I therefore verified the recurrence attributed to it mathematically, but did not authenticate its text or publication metadata.
- The attempted arXiv API query failed. Search-index results and accessible individual arXiv records were used instead.
- Some HTML and publisher endpoints failed, including the attempted journal DOI endpoint.
- One GitHub code search was rate-limited. It is not counted as a completed negative search.
- A recursive GitHub tree response was truncated; conclusions were based on subsequently fetched specific files, not on treating that tree listing as complete.

These are bounded search results, not proofs of novelty.

## Reproducibility and remaining audit limits

The scratch implementations are:

- `audit_exact.py`: exact occupation-order checks, small universal-tree minima, direct Grundy checks;
- `audit_more.py`: exact tanglegram enumeration, integer-root sum certificate, residue packings, and finite comparisons for 042;
- `audit_intervals.py`: independent certified finite inequalities for 043;
- `audit_words.py`: subtraction-word and pure-periodic boundary tests;
- `audit_tree_witnesses.py`: independent universality checks through order 20;
- `audit_last.py`: additional boundary graphs, all eleven packing families, the \(f/v\) recurrences, and small appendix obstructions;
- `exact_univ2_range_audit.cpp`: the supplied order-19 search with memo-key range assertions.

The bridge-composition results and complete-graph theorem imported by 042 were not fully re-audited. Neither Lean development was compiled. Not every large finite-search lower bound in 045 was independently reimplemented or replayed. The large search claims explicitly excluded above remain outside this audit’s reproduced evidence.

**Final disposition:** correct the substantive prior-work omission in **AMR-2026-045**. Within the stated audit scope, I found **no mathematical error in AMR-2026-042, 043, 044, 046, or 047**, and no false mathematical theorem in 045.
