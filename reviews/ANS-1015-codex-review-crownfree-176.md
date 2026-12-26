# Referee report on AMR-2026-176, frozen v1

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the first draft of [AMR-2026-176](../papers/crown-free-linear-hypergraphs/paper.md), which has the case r = 4; the line numbers refer to it. The SHA-256 that it gives for `paper.md` is a slip: that of the draft is `bd7a4bf60c3b9b2e016a19ffef8232cb42d0a3ac45dc0546333efa65d604c9d0`, and the value beginning `dc76f2ba` belongs to the file `SHA256SUMS`. The later additions are the subject of [ANS-1025](ANS-1025-codex-confirm-crownfree-176v3.md). The programs of the reviewer are not included. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `241658529442cd533cc755d976f8eb37770d9eb7891c11f3800c651c3e3b4153`.

**Verdict — CORRECT.** I withdraw no claim from the \(r=4\) proof. The argument establishes the stronger inequality
\[
3|E(H)|\le 4(n-s-n_0),
\]
where \(n_0\) counts isolated vertices. The only computer-assisted step is the finite inequality in Lemma 3. I reproduced all four frozen outputs and independently recovered all 17 minima, including **\(1015/5040=29/144\)**. I found no mathematical gap requiring revision.

Line numbers below refer to `paper.md` and the named programs in `frozen-v1`. The paper’s SHA-256 is `dc76f2ba3eab4bf60c3b9b2e016a19ffef8232cb42d0a3ac45dc0546333efa65`. All ten entries in `SHA256SUMS` matched.

## 1. Statement and scope

**CORRECT — PROVED by comparison with the source.** `paper.md` lines 1, 9, 13–17 and 90. I checked the local copy of [Adak and Verma, arXiv:2607.16854v3](https://arxiv.org/abs/2607.16854v3), including the abstract, the crown definition and Conjecture 9 on p. 7. The live arXiv abstract and PDF were inaccessible through the web tool. The local text identifies v3, and the saved abstract page lists v3 last. I could verify the requested version directly from the local copy. The assertion that it was still the latest version on December 26 was verifiable only against that saved page.

- The source’s condition that each vertex pair belongs to at most one edge is equivalent to every two distinct edges intersecting in at most one vertex.
- The forbidden configuration is a subhypergraph with three pairwise disjoint edges and a fourth edge meeting all three. In a linear hypergraph these meetings are singletons at three distinct base vertices. No induced-copy condition enters the proof.
- Conjecture 9 counts vertices of degree **at least** \(2r\). Substitution of \(r=4\) gives exactly \(s=|\{v:d(v)\ge8\}|\) and \(|E(H)|\le4(n-s)/3\). The source uses \(s\) for a count, as does the report.
- The abstract explicitly limits the result to \(r=4\). Lines 90–92 describe other authors’ results. The report makes no claim to settle any \(r\ge5\).

## 2. Weight identity, forcing lemma and discharging

**CORRECT — PROVED.** `paper.md` lines 25–29. Each vertex of degree \(1,\ldots,7\) contributes \(1\) after summing over its incident edges. High and isolated vertices contribute zero. Hence the total is \(n-s-n_0-3m/4\), including when \(m=0\).

**Lemma 1 — CORRECT, PROVED.** Lines 31–33. Choose an edge other than \(e\) through \(z\). Its three off-base points block at most three of the at least four alternatives through \(y\). Choose a surviving edge through \(y\). The six off-base points of the two chosen edges block at most six of the at least seven alternatives through \(x\). Linearity with \(e\) rules out any additional intersection at a base vertex. A surviving third edge completes the crown. All three thresholds work at equality.

**Lemma 2 — CORRECT, PROVED.** Lines 35–37. A high vertex contributes zero. If its three companions all have degree at most 4, they contribute at least \(3/4\). Otherwise choose a companion of degree at least 5. Either remaining vertex of degree at least 2 would trigger Lemma 1. Both therefore have degree 1, contributing 2 even when the chosen companion is itself high. This covers multiple high vertices. In the absence of both high vertices and \(T\), the reciprocal sum is at least \(4/5\).

**Discharging and deduction of the theorem — CORRECT, PROVED given Lemma 3.** Lines 39–47. An edge with \(k(f)>0\) contributes its weight in exactly \(k(f)\) equal shares. Edges with \(k(f)=0\) enter the residual sum once. Thus no division by zero occurs. For each \(x\in T\), either all its summands are nonnegative or one negative incident edge suffices to invoke Lemma 3 for that \(x\). The resulting bound retains the \(n_0\) term.

## 3. Lemma 3 and the finite reduction

### 3.1. Negative degree multisets

**CORRECT — PROVED reduction, COMPUTED list.** `paper.md` line 51 and lines 72–82, `verify.py` lines 75–76 and 93–97, `check.cpp` lines 94–96.

A degree 1 already contributes more than \(3/4\). A minimum degree at most 3 gives a sum at least \(1/3+3/7>3/4\). Two degrees at most 4 give at least \(2/4+2/7>3/4\). Thus \(d\ge3\) and \(a,b,c\ge4\) in the paper’s degree-minus-one notation. With all degrees at most 5 the sum is at least \(4/5\), so the central denominator is positive. I enumerated all \(\binom{10}{4}=210\) multisets from \(1,\ldots,7\) using exact reciprocals. The 17 strictly negative cases agree with the table.

### 3.2. First two colours and reordering

**CORRECT — PROVED.** `paper.md` lines 53–56, `verify.py` lines 4–30.

Each trace has three points and each colour is a matching of traces. This gives the upper bounds of 3 on both row and column sums. Fix a first-colour trace \(R\). At most three third-colour traces meet it, so some third-colour trace \(K\) misses it. Every second-colour trace missing \(R\) must meet this **same** \(K\), since otherwise the three would be disjoint. At most three can do so. Thus the row sum is at least \(b-3\). Interchanging the first two colours gives the column bound \(a-3\). This uses \(c\ge4\), even when the fourth colour has only three traces.

For completeness of the ordering, maximize the concatenation of rows, each read from column \(b-1\) to 0, over the finite row and column permutation orbit. An inversion of row numbers would allow a row swap increasing this word. If columns \(j<k\) have column \(j\) lexicographically larger when read from row 0 down, swapping them puts a 1 in the earlier-read position \(k\) of their first differing row. Again the word increases. Both ordering conditions therefore hold simultaneously at a maximum. Every prefix preserves the column ordering. Uniqueness of the resulting representative is unnecessary.

In `verify.py` line 13, after appending row \(i+1\) with \(i=\texttt{len(rows)}\), at most \(a-i-1\) further ones can enter a column. Its current sum must be at least
\[
(a-3)-(a-i-1)=i-2.
\]
This is exactly the implemented cutoff. The final column bound follows even though the terminal branch at lines 5–7 performs no further test. Each matrix one uses a distinct point because traces within either colour are disjoint. The remaining private points are forced up to relabelling.

### 3.3. Third and fourth colours

**CORRECT — PROVED.** `paper.md` lines 53 and 57, `verify.py` lines 32–49 and 100–105.

For any disjoint pair of earlier edges, the two colours differ. A new trace must hit their union outside the central edge, or the three edges give a crown. The first two colours contain a disjoint pair because each first-colour trace meets at most three of at least four second-colour traces. Consequently every admissible old-point set is nonempty. This justifies both starting at size 1 and forbidding repetition of an option.

In any actual completion, intersect the traces of the next colour with the points already present. These intersections are pairwise disjoint, have size at most three, and meet each earlier trace at most once. They can be sorted by option index. All missing points can be assigned fresh labels, since no two traces of this colour can share one. The following colour sees all those labels. This proves coverage even for points first introduced in colour three and reused in colour four. Other possible bases of crowns inside \(N\) can leave surplus configurations in the search, which is safe for a universal lower bound.

### 3.4. Degree upper bound outside the central edge

**CORRECT — PROVED.** `paper.md` line 59, `verify.py` lines 51–73 and 83–85. This is the essential implication in the finite proof.

Let \(P\notin N\) contain \(v\). It misses \(e\) by the definition of \(N\). Linearity excludes every other point on any member of \(N\) through \(v\). Thus
\[
S_P=(P\setminus\{v\})\cap V(N)
\]
lies in the code’s `pool`, has size at most three and contains at most one point of each edge of \(N\). For each requirement from \(L,F,G\), failing to hit \(F\cup G\) makes \(P,F,G\) three disjoint petals of \(L\). All hits must be old points. Restricting the union to `pool` therefore loses no available hit.

The branching routine needs to list only a **subset** of each admissible \(S_P\). At any recursive call, take an outstanding requirement \(T\). A feasible completion contains some \(y\in T\). The branch choosing that \(y\) removes covertices that no other point of this completion can use, deletes the requirements hit by \(y\), and restricts all remaining requirements to the new pool. Induction on the remaining budget gives a listed subset of \(S_P\). An empty outstanding requirement kills that branch correctly. With no requirements initially, the separate return of 8 is necessary because an all-new continuation is possible under this test.

When there is a requirement, every successful listed set is nonempty. Selecting one such subset for each actual further edge gives **distinct, pairwise disjoint** sets by linearity at \(v\). Deduplicating equal sets is safe. The packing recursion enumerates all disjoint subfamilies in increasing index order. Hence
\[
d_H(v)-b_v\le\nu,\qquad \min(d_H(v),8)\le U(v).
\]
There is no assumption that disjoint candidate sets admit simultaneous extensions to a hypergraph. Only the implication from an actual family to a packing is used.

### 3.5. From the capped degrees to shares

**CORRECT — PROVED.** `paper.md` lines 61–66, `verify.py` lines 75–91.

If none of the other points is high, retain \(U\) for actual degrees 6 and 7, and use \(\min(U,5)\) for the rest. This preserves the true denominator and weakly decreases the numerator. The trial value 8 contributes zero and counts toward the trial denominator. An actual high vertex contributes zero and lies outside \(T\).

If one other point is high, Lemma 1 applied with \(x\) in the role of the vertex of degree at least 5 forces the two remaining points to have degree 1. The true denominator is 1 and the weight is \(1/d(x)+2-3/4>0\). The trial with that high point set to 8 and the other two at their caps has numerator at most this weight. A nonpositive trial share suffices immediately, and a positive one can only decrease upon division by its denominator of at least 2. This resolves the potential denominator problem for high vertices.

The Python product at lines 80–81 places \(d(x)\) last and includes it exactly once. The three sorted caps at line 89 preserve the minimum by symmetry. The 420-scaled reciprocal contributions are integers, \(420(3/4)=315\), and \(1,2,3,4\) all divide 12. The scaled divisions are exact even for negative weights.

**COMPUTED.** For both \(d(x)=6,7\), all \(8^3\) ordered cap triples, and all compatible positive degree triples capped at 8 satisfying the high-vertex restriction, I compared the trial minimum against the actual share using rational arithmetic. All 86,134 comparisons passed.

## 4. Enumeration results and second verifier

**Lemma 3 — CORRECT, PROVED with a COMPUTED finite step.** `paper.md` lines 45 and 68–86, `verify.py` lines 83–106, `output/verify.out` lines 1–17.

I wrote a separate enumeration from the incidence conditions. It builds the first two colours by taking multisets of column supports, then tests row order on the completed matrix. For the next colours it checks whether the earlier edges missed by a proposed trace are pairwise intersecting. For \(U\) it tries every eligible old subset of size at most three against all requirements and accumulates disjoint unions with their packing sizes. For shares it tries every degree up to each cap, enforcing Lemma 1 for a high point. This avoids relying on either the Python hitting-set recursion or its two-value reduction.

**COMPUTED.** The following counts include repetitions under isomorphism. The minimum column uses the bound in `paper.md` line 61 in units of \(1/5040\). I recovered that minimum under both first-pair reductions.

| Central degrees | Python ordering | Canonical first pair | Minimum |
|---|---:|---:|---:|
| 7754 | 1,200 | 1,200 | 1,512 |
| 7664 | 960 | 480 | 1,145 |
| 7764 | 480 | 480 | **1,015** |
| 7774 | 80 | 80 | 1,365 |
| 7555 | 8,052 | 4,476 | 6,804 |
| 6655 | 8,828 | 4,212 | 4,998 |
| 7655 | 1,800 | 900 | 4,518 |
| 7755 | 900 | 900 | 4,998 |
| 6665 | 2,592 | 1,260 | 5,376 |
| 7665 | 720 | 360 | 4,916 |
| 7765 | 360 | 360 | 4,036 |
| 7775 | 60 | 60 | 4,116 |
| 6666 | 840 | 412 | 6,615 |
| 7666 | 288 | 144 | 5,745 |
| 7766 | 144 | 144 | 4,875 |
| 7776 | 24 | 24 | 4,005 |
| 7777 | 4 | 4 | 4,095 |
| **Total** | **27,332** | **15,496** | **1,015** |

The two runs evaluated 54,464 and 31,052 choices of distinguished vertex, respectively. A third ordering retaining 26,856 configurations also gave all 17 paper minima. The canonical counts agree with `output/check.out` lines 1–18. The frozen C++ verifier uses a stronger extension test and obtains larger minima in nine rows.

**COMPUTED witness for the minimum.** In a \(7764\) neighbourhood, take \(x\) of degree 6. Its five noncentral traces have cap triples \((7,7,7)\) three times and \((4,4,4)\) twice. I checked this neighbourhood for linearity and crowns with any base, and recomputed the caps of all 18 off-base vertices by enumerating admissible subsets and disjoint families. Nine caps were 7, six were 4 and three were 3. The central share and the five other minima sum to
\[
-80+3(-195)+2(840)=1015.
\]
This witnesses the minimum of the local estimate. Attainment of that estimate by actual global degrees is unnecessary.

**Second verifier — CORRECT, PROVED coverage and COMPUTED results.** `paper.md` line 86, `check.cpp` lines 18–32, 35–66 and 68–118.

- Lines 98–112 sort rows after each column permutation and take the least vector. Deleting one row from any target and canonically relabelling the remainder still allows the deleted row to be appended in the relabelled columns. All intermediate row and column upper bounds are hereditary under deletion. Thus the incremental reduction covers every orbit.
- Lines 68–90 test each new trace against every pair of earlier colours. The repeatable empty option handles all-new traces. Since same-colour traces are disjoint, ordering the nonempty options and placing empty ones last loses no extension.
- Lines 18–32 and 49–59 generate all linear one-edge extensions, filling unused slots with fresh points. They test the added edge both as the base and as a petal for every possible existing base. A genuine additional edge passes both tests. The empty surviving trace triggers the unbounded case. Otherwise the packing argument applies. The bit shifts are safe even under the crude bound of \(4+3\cdot24=76\) reduced by the required intersections. More directly, the first two colours use at most \(3a+3b-a(b-3)\) off-base points since \(c\ge4\) forces the row bound in every surviving neighbourhood. Each later trace adds at most two points. Even during the initial unrestricted first-pair search, \(4+3(a+b)\le40\), and each accepted later trace leaves at most three first-colour and three second-colour traces unhit. In particular, once a third-colour trace exists, every first-colour trace disjoint from a second-colour trace must participate in the rainbow test. For an unconditional bound on intermediate shifts, the first later trace requires all disjoint first/second pairs to be covered by at most three points. It misses at least \(a-3\) first traces and \(b-3\) second traces, which must all cross. Also each later trace has at least one old point. Thus before fresh bits for the degree test,
  \[
  np\le 4+3(a+b)-(a-3)(b-3)+2(c+d)\le55
  \]
  for \(4\le b\le a\le6\), \(d\le c\le b\). Three extra bits still fit. Lines 60–65 evaluate all eligible centres, and lines 35–43 include every possible capped actual triple.
- The overall minimum is 1015. With `nobound` it is \(-1575\), as reported in `output/check_nobound.out` line 1. For example, the \(7777\) case permits the relaxed choice of three 7s on every other edge, yielding seven shares of \(-225\). This control demonstrates the failure of the relaxed estimate when the outside bounds are dropped.

**Reproduction — CORRECT, COMPUTED.** `README.md` line 3, `run_checks.sh` lines 1–12. I executed the frozen script with temporary and compiler-cache files directed to the working folder. It exited successfully and printed `verify ok`, `check ok`, `check_nobound ok` and `sharp ok`. I also compared each resulting output byte-for-byte with its frozen counterpart. All four matched.

One minor script issue affects future failure reporting. At `run_checks.sh` line 11, `cmp` is the left operand of `&&`, so `set -e` can let an earlier mismatch pass through to a successful final shell status. Line 8 also takes the pipeline status from `tail`. The four explicit comparisons above establish the results of this run. For more reliable failure reporting, put `cmp` on its own line before `echo` and save the control output before taking its last line.

## 5. Corollary and equality construction

**CORRECT — PROVED.** `paper.md` lines 17–21, [1, Theorem 8, §5.2 and Remark 21]. Use the affine plane over \(\mathbb F_3\). In one copy, parallel lines acquire the same extra point, while nonparallel lines meet in exactly one ordinary point and acquire different extra points. Across copies the only possible intersection is a shared extra point. This proves linearity.

For a base \(L\cup\{s_i\}\), at most one of three disjoint petals can contain \(s_i\). The other two must meet \(L\) in its own copy. Any two augmented lines in that copy intersect, contradicting disjointness. Thus the construction is crown-free for every positive number \(t\) of copies.

There are \(9t+4\) vertices and \(12t\) edges. Ordinary points have degree 4 and each extra point has degree \(3t\). For \(t\ge3\), exactly four vertices are high and \(12t=4(n-s)/3\). For arbitrary \(n\ge13\), take \(t=\lfloor(n-4)/9\rfloor\) and append at most eight isolated vertices. This gives
\[
\frac{4(n-12)}3\le \mathrm{ex}^{\mathrm{lin}}_4(n,E_4^4)\le\frac{4n}3,
\]
which proves the stated \(O(1)\) error.

**CORRECT — COMPUTED.** `sharp.py` lines 5–37 and `output/sharp.out` lines 1–5. I independently built the lines as solutions of \(x=b\) or \(y-jx=b\) over \(\mathbb F_3\) and tested all disjoint triples against every possible base for \(t=1,2,3,4\). I found zero crowns and recovered \((n,m,s)=(13,12,0),(22,24,0),(31,36,4),(40,48,4)\). The frozen program also detected its planted crown.

## 6. Source context and conclusion

**CORRECT for the mathematical comparisons checked.** `paper.md` lines 19, 90–92 and 97–100. Theorem 6 and Corollary 7 of [1] give the quoted partition bound and \(7n/4\) at \(r=4\). Theorem 8 and its proof supply the construction and credit the earlier work cited as [4]. Tang, Wu, Zhang and Zheng’s Theorem 1.1 gives the \(r=3\) bound with threshold 6, and its proof uses the truncated reciprocal-degree sum. For [3], substituting \(k=3\) in \(D=(k-1)(r-1)+1\) gives \(D=2r-1\), consistent with line 92. I did not independently audit the historical search log at line 93 or the original article [4].

**Final assessment.** The \(r=4\) theorem, its corollary and the equality family are **CORRECT**. The exhaustive local minimum is **COMPUTED** and independently reproduced. The reductions that make the finite check sufficient are **PROVED**. No heuristic assumption enters the deduction.
