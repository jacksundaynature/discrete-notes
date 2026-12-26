# ANS-914 — Referee report on AMR-2026-133

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-133](../papers/bin-packing-per-bin-delay/paper.md); the line numbers refer to it. The repairs it asks for were made afterwards, two further omissions in the description of the algorithm were corrected, and nothing of this was reviewed again. The programs of the reviewer are not included; in this copy two links to them are replaced by their names, and the request number in the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `fc368d78fb86f171ad3f6a6f918a1a6ab35588b08ce2d6787b442ec350b7c2e7`.

**Theorem 1, lines 21–23: CORRECT after a local repair.** For every fixed integer \(t\ge 10\), the offline problem admits a deterministic polynomial-time algorithm with absolute ratio \(\frac32(1+1/t)\). The proof works for arbitrarily small optimum. The algorithm as printed has a **GAP at line 66**. It tests whether the small items can be routed but omits the condition that the selected bins contain exactly the required numbers of rounded large items. The all-zero vector can win while leaving items unpacked. The earlier answer, §4.2a, included the missing condition.

**Line 84: CORRECT on polynomial bit complexity, WRONG on the stated exponent.** The enumeration of bin types can dominate the exponent \(2K\) by a large margin.

**Line 72: CORRECT numerical bound, GAP in the printed justification for all \(t\).** A monotonicity argument below proves the uniform bound. The last displayed strict inequality also needs a minor correction.

I checked the read-only version against its manifest. All 20 entries matched, and the SHA-256 of `SHA256SUMS` begins `c4f0f18c`. Line numbers below refer to that version of `paper.md`.

## 1. Source, objective and open question

### PROVED — Lines 9, 13–19, 107: CORRECT

I used the local PDF of Lu, Ren and Liu, *Online Bin Packing with Per-Bin Maximum Delay*, arXiv:2609.29589**v2**, dated 19 November 2026. The quotations preserve the wording, with mathematical typesetting restored and line breaks removed.

**Model, §2, p. 3, equation (2.1)**

> A finite input \(I\) consists of distinct item occurrences \(i=(s_i,a_i)\), where \(s_i\in(0,1]\) is a size and \(a_i\in\mathbb R_{\ge0}\) is an arrival time. Equal sizes and equal arrival times are allowed, but item identities remain distinct. All items at one epoch are revealed before any action at that epoch.
>
> At time \(t\), an algorithm may perform a finite ordered trace of instantaneous service actions. Each action chooses a nonempty set \(B\) of currently pending items with \(\sum_{i\in B}s_i\le1\), assigns it irrevocably to a fresh bin, and seals that bin. […] Each action costs
> \[
> c(B,t)=1+\max_{i\in B}(t-a_i).
> \]
> Every item must eventually be packed.

**Open question, §8, p. 12, “Offline approximation”**

> The full temporal-span problem has neither a sharp known approximation threshold nor an AFPTAS. The fixed-length endpoint AFPTAS incurs its additive term separately in every occupied phase. Controlling this repeated loss, or improving the full problem’s factor-2 approximation, would strengthen the computational guarantees. An absolute PTAS is ruled out by the 3/2 barrier unless P = NP; this does not rule out an asymptotic scheme.

[Source v2, §§2–3 and 8](https://arxiv.org/pdf/2609.29589v2)

The same-epoch convention permits several bins to be sealed at one time. Items in an earlier action are removed from the pending set. The empty input has cost zero. The polynomial-time convention in §2 uses binary-encoded rationals unless an ideal-real convention is invoked.

For a nonempty bin \(B\), any legal sealing time \(u\) satisfies \(u\ge\max_{i\in B}a_i\). Its cost is \(1+u-\min_{i\in B}a_i\), minimized at equality. Moving every bin to its own last arrival is feasible because the item sets are disjoint and there is no restriction on the number of instantaneous actions at an epoch. Conversely every capacity-feasible partition gives such a schedule. This proves exactly the objective in lines 15–19 and source Lemma 3.1, equation (3.1).

The guarantee is **absolute** if \(\mathrm{ALG}(I)\le\rho\,\mathrm{OPT}(I)\) for every finite \(I\), with no additive allowance. The source uses the analogous multiplicative convention for strict online competitiveness. The theorem here concerns a clairvoyant offline algorithm.

**The \(3/2\) lower bound is for this same offline problem.** Appendix F.2 states it and G.2 gives the explicit reduction. With all arrivals zero, every nonempty bin costs exactly one in normal form. Reject an ordinary Partition instance if an element exceeds half the total, then divide each element by the half-sum. The total size is two. A yes-instance has optimum two and a no-instance has optimum at least three. A fixed absolute ratio below \(3/2\) distinguishes them by the integer bin count. Even if an algorithm delays sealing, normalization only lowers its cost. Appendix F.1 separately gives the deterministic offline factor 2 by enumerating silence thresholds. [Source v2, Appendices F.1–F.2 and G.2](https://arxiv.org/pdf/2609.29589v2#page=23)

## 2. Proof audit

### PROVED — Lines 21–35, statement and dynamic program

| Lines | Verdict | Reason |
|---|---|---|
| 21 | **CORRECT after the line 66 repair** | The proof below gives the claimed bound for every integer \(t\ge10\). The excess over \(3/2\) is \(3/(2t)\), so the stated ceiling suffices. At \(t=10\) the bound is \(1.65\). |
| 23 | **CORRECT** | Assuming \(P\ne NP\), the infimum of achievable fixed polynomial-time absolute guarantees is \(3/2\). Attainment at \(3/2\) is left open. The earlier expression gives \(1.1^2\cdot1.6=1.936\). The stronger bound appears explicitly in §4.3 of the earlier answer. |
| 27 | **CORRECT** | Each reference bin has capacity one, hence total volume is at most \(b\). Use nonempty blocks and nonempty reference bins. |
| 29–35 | **CORRECT with the feasibility test below** | Every prefix transition appends a disjoint feasible packing. Singleton transitions always exist. Store a predecessor and a witness packing to recover the solution. Take \(F(0)=0\), including for empty input. |

The algorithm need not know the reference packing, \(b\), or \(s\). For each eligible block it tries Next-Fit, the single-bin test, all guesses for \(2\le b\le\min(K,|U|)\), and grouping. Skip unsuccessful guesses and any grouping call with no feasible vector. A reference with \(b>K\) is a sufficient condition for the grouping guarantee, so there is no need to decide whether such a reference is optimal.

### PROVED — Lines 39–56, few bins

**Lemma 1, lines 39–41 — CORRECT.** When the first item of bin \(2k\) failed to fit in bin \(2k-1\), their combined load already exceeded one. Summing over disjoint pairs gives \(\lfloor m/2\rfloor<\operatorname{vol}(U)\le b\). For \(m=1\) the strict inequality follows from positive volume. Thus \(m\le2b-1\). Chronological bins are consecutive runs, and their internal arrival gaps are disjoint subsets of the block’s gaps. Their spans sum to at most \(D\), including ties.

**Lemma 2(a), lines 43–45 — CORRECT.** Fix the assigned prefix of volume and a feasible completion. For the next greedy transfer to \(j\), retain whatever amount of the current item the completion already places there. Take any deficit from bins \(k\) holding the rest of that item. Each such \(k\) has positive residual capacity relative to the fixed prefix. First use slack in \(j\), then exchange with later unfixed volume in \(j\). For every exchanged piece,
\[
\ell_k\le x\le x'\le r_j\le r_k.
\]
The inequality also covers equal positions and equal deadlines. The amount of slack plus later volume suffices because the greedy transfer is capped by \(j\)'s residual capacity. Each exchange can finish one donor piece, one displaced piece, or the deficit. This gives a finite exchange proof and preserves all earlier choices.

**Lemma 2(b), lines 43, 46 — CORRECT for \(B\ge1\).** Each split item exhausts a distinct bin before finishing. The final bin used by the last split item cannot have been exhausted by one of those earlier transfers. Thus at most \(B-1\) items split. An item crossing several bins counts once. If \(B=0\) is allowed, the literal bound is **WRONG** for an empty item list, since \(0\not\le-1\). State \(B\ge1\) or use \(\max(0,B-1)\). This case can occur in the grouping algorithm when all items are set aside.

**Lemma 3, lines 48–50 — CORRECT.** Strictly more than \(1/b\) per large item and total volume at most \(b\) imply fewer than \(b^2\) large items. Skip a value of \(b\) as soon as this prerequisite fails. There are at most \(n^{2b}\) ordered endpoint guesses and \(b^{b^2}\) large-item assignments per guess. Reject capacity violations and eligibility failures. The true hulls and actual large-item placement leave a feasible integral completion for the small items, so Lemma 2 applies. At most \(b-1\) whole split items need removal, of total size at most \((b-1)/b<1\). Delete all their pieces before repacking. Discard empty bins and open the extra bin only if needed. The guessed intervals charge at most \(b+s\) for the surviving original bins and the extra bin costs at most \(1+D\). The condition \(D\le s\) is needed only for the corollary. The displayed running time counts arithmetic operations, with a polynomial bit-cost factor understood.

**Corollary, lines 52–56 — CORRECT.** The minimum is bounded by the arithmetic mean,
\[
\frac{(2b-1+D)+(b+s+1+D)}2
=\frac32b+\frac12s+D\le\frac32(b+s).
\]
The cancellation is exact even at \(b=2\). For \(b=1\), the fit test yields cost \(1+D=1+s\). No additive term is charged per connected component.

### PROVED — Lines 60–72, many bins

**Parameters and grouping, lines 60–64 — CORRECT**, with the convention to skip grouping when \(N_c=0\). The cell index is \(\lfloor t(a_i-a_{\min})\rfloor\), hence lies in \(\{0,\ldots,t^2\}\), including the right endpoint when \(D=t\). For \(N_c>0\),
\[
g_c=\lceil\delta^2N_c\rceil\ge1,\qquad
\left\lceil N_c/g_c\right\rceil\le\lceil\delta^{-2}\rceil .
\]
Interpret the replacement as a simultaneous injection into original slots. Every group after the first fits in distinct slots of its predecessor, including a shorter final group. Delete **all** unused large slots, including excess slots of the penultimate group when the last group is short. Keep the original small items. Each retained item stays in its cell, and every occupied slot has weakly decreased in size. Refer to the original hulls for the enlarged costs even if a bin becomes empty, or delete empty bins.

**Types and costs, line 66 — CORRECT.** There are at most \(L=M\lceil\delta^{-2}\rceil\) classes and at most \(h=\lceil1/\delta\rceil\) rounded large items per bin. For example,
\[
P\le \frac{M(M+1)}2\binom{L+h}{h}.
\]
This bound is independent of \(n\) for fixed \(t\). Allow types with zero rounded large items. Use the cell pair as the permitted range, so its endpoints need not remain occupied after rounding or routing. If the earliest and latest original arrivals are \(u,v\), replacing their hull by the two external cell boundaries increases its length by at most \(2/t\). The range contains the assigned items, and its length dominates their span. Thus the reference vector costs at most \(b+s+2b/t\), and the original small-item assignment witnesses routability.

**Enumeration, line 66 — GAP.** The instruction “Keep the routable vector of least enlarged cost” follows a definition of routability that tests only the small items. Lemma 2 cannot detect a missing rounded class.

For example, take \(t=10\) and 1,012 simultaneous unit items. Here \(b=1012>K=1010\), \(g_c=1\), and 1,011 rounded large items remain. There are no small items. The zero vector passes the stated routing test and has least enlarged cost zero. Only the single set-aside item would be packed. Even forbidding the zero vector would leave the same coverage defect.

**Repair.** Write \(A_{qj}\) for the count of rounded class \(q\) in type \(j\), \(N_q^\ast\) for its demand after setting aside the first groups, and \(z_j\) for multiplicity. Before the greedy test require
\[
z\in\{0,\ldots,n\}^{P},\qquad
\sum_jz_j\le n,\qquad
\boxed{\ \sum_j A_{qj}z_j=N_q^\ast\quad\text{for every }q.\ }
\]
The total-bin restriction is optional and safe because the reference has at most \(n\) bins. Assign actual class members bijectively to the specified slots. Route the small items against the rounded residual capacities. Accept zero bins exactly when no retained items need placement. The modified reference survives these tests. This is the exact-coverage restriction already present in the earlier answer, §4.2a, in the paragraph following the replacement argument.

**Choice of vector, lines 66–68 — CORRECT after repair.** Each bin costs at least one under the enlarged cost, hence
\[
b'\le E\le (1+2/t)(b+s).
\]
For \(b'=0\) there are zero splits. Otherwise at most \(b'-1\) small items split. Remove them in full. Their volume is at most \(\delta b'\). In each cell a Next-Fit closure before the last bin requires load \(>1-\delta\), giving at most \(\delta b'/(1-\delta)+M\) bins overall, each of cost at most \(1+1/t\). Dropping empty bins and restoring actual sizes preserve feasibility. The rounded items retain their own arrival times throughout reconstruction.

**Set-aside and equation (1), lines 68–71 — CORRECT.** The number set aside is bounded by
\[
\sum_{c:N_c>0}\lceil\delta^2N_c\rceil
\le\delta^2\sum_cN_c+M\le\delta b+M,
\]
because each large item exceeds \(\delta\). Adding singletons, split-item bins and the enlarged cost gives
\[
C\le E+(1+1/t)\left(\frac{\delta b'}{1-\delta}+M\right)+\delta b+M,
\]
which implies (1).

**Uniform constants, line 72 — GAP in justification, repaired.** The parenthetical finite check does not establish the inequality for every \(t\). All positive factors in
\[
c_t=(1+2/t)\left(1+(1+1/t)\frac{\delta}{1-\delta}\right)+\delta
\]
are nonincreasing for \(t\ge10\), since \(\delta=1/[4t(t^2+1)]\) decreases and \(x/(1-x)\) increases on \((0,1)\). Therefore
\[
c_t\le c_{10}=\frac65\left(1+\frac{11}{10\cdot4039}\right)+\frac1{4040}
=\frac{97952219}{81587800}<1.201.
\]
Also \(M=101,\delta=1/4040,K=1010\) at \(t=10\), and \(b>10M\) gives \((2+1/t)M<0.21b\).

**Last strict inequality, line 72 — WRONG as written.** The expression “\((1.201+0.21)(b+s)<1.411(b+s)\)” compares equal numbers. The preceding strict estimates give the intended conclusion directly,
\[
C\le c_t(b+s)+(2+1/t)M
<1.201(b+s)+0.21b
\le1.411(b+s)<\tfrac32(b+s).
\]
Lemma 4 requires only the weak \(1.411\) bound.

### PROVED — Lines 76–84, global argument and bit complexity

**Shifted grid, line 76 — CORRECT.** For a hull \([u,v]\), count boundaries in \((u,v]\). Integrating \(\sum_k\mathbf1_{\{u<g+kt\le v\}}\) over \(g\in[0,t)\) gives \(v-u\). Empty intervening cells can only lower the count of additional nonempty fragments. The ordered fragment hulls have disjoint interiors, so their spans sum to at most \(v-u\). Summing expected costs gives \(\mathrm{OPT}+\sum_B d_B/t\le(1+1/t)\mathrm{OPT}\). The offset is used only for existence.

**Components, line 78 — CORRECT.** Each fragment hull stays in its half-open grid cell. A connected component of the finite union of closed hulls is a closed interval, possibly a point. Its length is at most the sum of its constituent lengths and is strictly below \(t\). Any arrival in that interval belongs to a fragment whose hull intersects the component at that arrival, so the fragment belongs to the same component. Equal arrivals cannot be separated by this construction. Consequently the components give consecutive, disjoint, exhaustive blocks with \(D\le s\).

**Summation, lines 78–82 — CORRECT after repair.** Each component is an admissible DP transition. The bound applies to the reference fragment count regardless of whether the algorithm discovers that count. Summing yields
\[
\mathrm{OPT}\le F(n)\le \sum_Z C(U_Z)
\le\tfrac32\sum_Z(b_Z+s_Z)
\le\tfrac32(1+1/t)\mathrm{OPT}.
\]
For the empty input \(F(0)=0\). The shift loses only a multiple of the original span sum, and the local small-bin argument has no additive loss. This proves the absolute statement.

**Bit complexity, line 84 — CORRECT for fixed \(t\), with a qualification on the exponent.** Let \(L_{\rm in}\) denote total binary input length. Scale sizes and times by common denominators obtained by multiplying their respective input denominators, including the fixed denominators for \(t,\delta\) and cell costs as needed. Their bit lengths are bounded by \(O(L_{\rm in}+\log(tM))\). Group maxima are input sizes. Residuals and greedy pieces can be kept as integer differences on the same size scale. Cell indices use exact multiplication by the fixed integer \(t\) and floor division. Costs, counts and prefix sums require only polynomially many bits. The number of transfers is polynomial because each finishes an item or exhausts a bin. There is no loop proportional to the numerical time horizon. Fix every sorting, guessing and minimum-cost tie deterministically.

A sufficient bit-time bound is
\[
 O(n^2)\left[K n^{2K}K^{K^2}+(n+1)^{P_{\max}(t)}\right]
 \operatorname{poly}_t(n,L_{\rm in}),
\]
where \(P_{\max}\) can be the type bound above. A block with no successful candidate from one method still has Next-Fit.

**“exponent about \(2K\)” at line 84 — WRONG for the stated enumeration.** At \(t=10\), put 3,000 distinct sizes in \((1/2,1)\) in one cell. The group size is one. There are 2,999 retained classes and at least 2,999 distinct singleton types, already exceeding \(2K=2020\). Far larger type sets are possible. The \(2K\) estimate concerns guessing endpoints only. Delete the parenthesis or give the two contributions separately.

## 3. COMPUTED — Independent implementation and controls

I wrote `independent.py` and `grouping.py` (the reviewer's programs, not included) in the assigned working folder. The first enumerates feasible set partitions by inserting each labeled occurrence into each possible existing bin or a new bin. The approximation code independently enumerates interval multisets and large-item placements, routes, removes splits, computes block costs and minimizes over prefixes. It checks item identities and capacities on reconstructed candidate bins. The second program enumerates types and type multiplicities with demand and cost pruning, merges classes of identical cell and rounded size, and routes and repacks the small items. All cost and feasibility comparisons use integers or exact fractions.

### Few bins and the full prefix recurrence

I used \(t=10\), one to five items, every multiset from sizes \(\{1/4,1/2,3/4\}\) and times \(\{0,1/10,10,101/10\}\), with equal-time occurrences ordered by increasing size. The oracle examined every feasible partition. These inputs have fewer than \(K\) items, so the few-bin methods suffice for every reference. The experiment ran the few-bin DP without the optional grouping candidate.

| Observation | Result |
|---|---:|
| Nonempty inputs | 6,187 |
| Feasible reference partitions | 88,252 |
| References with \(b\ge2\) | 88,093 |
| Failures of the reference-based earliest-endpoint assignment | 0 |
| References attaining \(b-1\) splits with a positive split count | 1,426 |
| DP costs below optimum or above \(1.65\,\mathrm{OPT}\) | 0 |
| DP costs strictly above optimum | 22 |
| Maximum DP/OPT | \(10/7\) |
| Latest-endpoint control failures on the 88,093 references | 6,513 |
| Chronological Next-Fit alone on the entire input above \(1.65\,\mathrm{OPT}\) | 2,550 |

A maximum occurred for \((a_i,s_i)=(10,1/2),(10.1,1/4),(10.1,1/2),(10.1,3/4)\). The DP cost was 3 and optimum was \(2.1\), pairing the two halves and pairing the quarter with the three-quarters. An additional simultaneous-arrival test in identity order \(1/2,3/4,1/4,1/2\) gave cost 3 against optimum 2. Thus the few-bin implementation can attain \(3/2\) even with exhaustive guessing.

A minimal deadline control uses two half-size items at 0 and 1 and two residual capacities \(1/2\) with intervals \([0,0]\), \([0,1]\). Latest endpoint first strands the second item. Earliest endpoint first succeeds.

### Grouping, routing and enumeration

For 500 seeded instances (seed 914), I used two to seven items, times in \(\{0,0.1,0.5,0.6,1\}\), sizes in \(\{1,\ldots,9,12,16\}/16\), \(t=2,\delta=1/4\). These are **scaled tests of the construction**, outside the theorem’s parameter regime. They make grouping and splitting visible at small \(n\). I compared against 25,745 feasible partitions, checked the enlarged reference inequality and (1), and checked coverage and capacities. There were no failures with exact class counts, three inputs with splits, and a maximum grouping-cost/OPT of 2. Omitting the class-count test lost items on **252 of 500** inputs.

For a separate test at the theorem’s actual \(t=10,\delta=1/4040\), I used 1,012 simultaneous items of size \(8079/8080\) and one of size \(2/8080\). The corrected enumeration set aside one item, used 1,011 residual bins, split one small item and returned cost 1,013. The optimum is 1,013 because no two items fit together. Disabling exact coverage yielded apparent cost 2 and omitted 1,011 items. This instance also shows why a DP that minimizes over every candidate must check feasibility even when other methods work. A singleton unit item exercised \(b'=0\) after setting aside its only group.

I independently evaluated the coefficient on all 193 parameter values of line 72. The maximum was \(97952219/81587800\) at \(t=10\). The monotonicity proof in §2 covers the untested integers.

### Audit of lines 88–97

| Lines | Verdict | Scope |
|---|---|---|
| 88–90 | **CORRECT with a wording qualification** | The frozen code implements the listed cost subroutines. Feasibility and main bound tests use integer or rational arithmetic. Ratios for display and some reported maxima use floating point. The DP routine returns costs, so the tests do not independently certify a reconstructed DP witness. |
| 91–92 | **CORRECT as logged** | The logs give 104,411 and 13,906 feasible partitions, \(1074+365=1439\) corollary checks, and \(784/10297\) latest-endpoint failures. The zero maximum split gap witnesses equality. These are log and code checks, not reruns of those random seeds. |
| 93 | **CORRECT as logged, limited inference** | The widths in the command are \(4,8,16\) in units of quarters. The control maximum is \(20/17\) to the displayed precision. A cost above or equal to OPT alone cannot certify feasibility. |
| 94 | **CORRECT for the reported measurements** | The log records 7,936 wrong-direction capacity violations. In `test_group.py`, lines 66–82, the span check uses the original cells. The cell-violation counter is not an independent check that the replacement identities are correct. |
| 95–97 | **CORRECT as a description of the frozen tests** | `check_constants.py` tests the finite list. The frozen programs omit end-to-end type enumeration. My separate tests above exercise that step on restricted inputs. |

## 4. Prior work and scope

**Search record — 26 December 2026 JST.** I searched the source identifier and title, *per-bin maximum delay*, *temporal-span bin packing*, offline approximation, \(3/2\), dispatch, deadlines, batching and waiting costs, and combinations with the requested author name. I checked the following sources.

- **Citations.** I verified the explicit citation in §1.3 and reference [28] of Lu, Ren and Liu’s *Capacitated Multi-Level Aggregation with Maximum Delay*. It identifies the one-site unit-fee special case. Its performance guarantees concern online aggregation against an offline benchmark. I found no improved offline approximation for this objective there. The earlier title *Capacitated Line Aggregation with Maximum Delay* belongs to the same arXiv record. [Citing paper v3](https://arxiv.org/pdf/2610.26497v3) · [Source v2](https://arxiv.org/abs/2609.29589v2)
- **Citation-index limitations.** OpenAlex returned a cited-by count of one for the source. Its citing-works list and the Semantic Scholar citations request returned HTTP 429. The DataCite citation relationship and OpenCitations lookup returned empty lists. I could verify one citing paper from the text. I could not establish that the citing-paper list was complete. [OpenAlex work](https://openalex.org/W7214378960) · [DataCite record](https://api.datacite.org/dois/10.48550/arxiv.2609.29589)
- **DataCite.** The phrase query `"bin packing" AND "delay"` returned 22 records, `"per-bin maximum delay"` returned the source alone, and `"temporal-span" AND "bin packing"` returned zero. `He, Zixuan AND bin packing` returned four records, concerning permutation roots, continuous-resource packing, permutation packings and hat games. `"He, Zixuan" AND "bin packing"` returned zero. I also screened the first 100 of 283 results of the broader creator query with packing, delay or dispatch. I identified no matching result in the records inspected. [Topic query](https://api.datacite.org/dois?query=%22bin%20packing%22%20AND%20%22delay%22&page%5Bsize%5D=100) · [Author and topic query](https://api.datacite.org/dois?query=He%2C%20Zixuan%20AND%20bin%20packing)
- **GitHub.** I searched the supplied tree snapshots for the seven requested repositories using the arXiv identifier, bin-packing filename variants, per-bin maximum delay and temporal span. The two `BinPacking` paths in the 2026 formal-papers snapshot were under arXiv:2602.08297. I found no matching solution by path. Several trees have limited coverage, including the 2026 snapshot ending within September. GitHub issue searches in `unsolved-science` and pull-request searches in `open-math-agents` using the identifier and problem phrases produced no relevant hit. A broader issue search for `packing` returned unrelated problems. A GitHub code search hit HTTP 429, so these checks do not cover arbitrary file contents. [trureturing](https://github.com/the-omega-institute/trureturing) · [open-math-agents](https://github.com/lefttosolve2/open-math-agents/pulls) · [kiwi-math-slopdrop](https://github.com/aadrianvv/kiwi-math-slopdrop) · [open-math-swarm](https://github.com/AccelerateHumanity/open-math-swarm) · [unsolved-science issues](https://github.com/Okidoki9903/unsolved-science/issues) · [formal-papers-2025](https://github.com/google-deepmind/formal-papers-2025) · [formal-papers-2026](https://github.com/google-deepmind/formal-papers-2026)

**Lines 101, 107–113 — CORRECT on the model distinctions.** Timely bin packing imposes common deadline feasibility and minimizes bin count. In the present model two items arbitrarily far apart can share a bin if their sizes fit, at a cost increasing with their separation. The deadline result gives no direct guarantee for that cost. The source’s endpoint AFPTAS has a separate additive charge per occupied phase. Applying its guarantee independently leaves precisely the repeated charge mentioned in §8. [Chiang et al., §1.4](https://arxiv.org/pdf/2611.09611#page=5) · [Myung](https://www.sciencedirect.com/science/article/pii/S0304397508001266) · [Lu et al., §8](https://arxiv.org/pdf/2609.29589v2#page=13)

**What follows immediately from known results.** The simultaneous-arrival restriction is ordinary bin packing, so its absolute \(3/2\) upper bound and the hardness transfer are immediate. The adjacent-bin load argument, interval exchange, shifting and linear grouping are standard techniques. I found no theorem among the results examined from which the full temporal-span guarantee follows immediately. Ordinary bin packing controls the bin count alone. To see the missing information, take \(m\) half-size items at each of times \(0\) and \(H>1\), with \(m\) even. Pairing across epochs uses the optimal ordinary count \(m\) and costs \(m(1+H)\). Pairing within epochs costs \(m\). The ordinary guarantee gives no bound on that loss. The report’s interval guesses, connected components and cell-restricted replacement address it. [Simchi-Levi](https://onlinelibrary.wiley.com/doi/abs/10.1002/1520-6750%28199406%2941%3A4%3C579%3A%3AAID-NAV3220410409%3E3.0.CO%3B2-G) · [Johnson et al.](https://epubs.siam.org/doi/10.1137/0203025) · [Hochbaum and Maass](https://doi.org/10.1145/2455.214106) · [Fernandez de la Vega and Lueker](https://doi.org/10.1007/BF02579456)

**Line 103 — CORRECT as a statement of scope.** The proof gives a family approaching \(3/2\) from above. It leaves exact attainment and an asymptotic scheme unresolved. The searches establish no priority or novelty claim.

## 5. Final disposition

**PROVED — CORRECT after repair.** Reinstate exact rounded-class counts at line 66, allow small-only bin types and handle zero surviving bins. Add the uniform estimate and fix the strict inequality at line 72. Remove the overall exponent estimate at line 84. With those edits, every finite input is covered by the absolute factor \(\frac32(1+1/t)\), and the bit complexity is polynomial for each fixed \(t\).

**As frozen — GAP.** The uncovered-item counterexample affects feasibility of the printed algorithm. The reference packing supplies a feasible vector for the corrected enumeration, so the repair preserves the approximation proof and its constants.
