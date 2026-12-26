# ANS-1044: Referee report on AMR-2026-195

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the first text of [AMR-2026-195](../papers/binary-chores-lotteries/paper.md), which was not published; line numbers refer to that text. The two clarifications it asks for (lines 85 and 109) were made, and also the more precise wording on finiteness from its Section 3. The changes are listed in Section 7 of the paper and were not reviewed again. The programs of the reviewer (`rows.cpp`, `follow.cpp`, `audit.py`) are not included. The title was changed to give the number of the report; nothing else was changed. SHA-256 of the original report: `6520044605cf54fbe7071ad849dd4a198acaab9408499ade448d83fb7b1dc7f5`.

**Verdict: CORRECT on all requested mathematical claims. No claim needs to be withdrawn.** Theorem 4 for three to five agents is a computer-assisted result. I independently reproduced all nine rows of the minimal-multiset table, including **724,420** classes for \(n=5,r=1\), matched every non-flat exception up to relabeling, checked the extension argument, and verified all **3,991** lotteries exactly. I found two places where a clarification would help readers reproduce the argument, at `paper.md` lines 85 and 109.

**PROVED** below denotes a mathematical argument. **COMPUTED** denotes a finite check with its range specified. Line numbers refer to the frozen `paper.md` unless a program or output file is named. All entries in the paper folder’s `SHA256SUMS` passed verification.

## 1. Source, definitions, and preliminary reductions

**CORRECT — PROVED, lines 9, 13–17, 115–117.** I checked the local text of [HPXZ, v3](https://arxiv.org/abs/2608.26410v3), §2, §4.3 p. 23, and Appendix D.2. The quotation at line 15 agrees with the question on p. 23. The online v3 endpoint was inaccessible through the web tool. The local copy identifies itself as v3.

Putting \(c_i=-v_i\) gives additive costs in \(\{0,1\}\). Normalization means equal grand-bundle costs, hence equal \(|D_i|\). Every chore is assigned exactly once. For chores, the source removes **every** item of the comparing agent’s own bundle, including items of zero cost to that agent. EFX compares the remainder with \(c_i(A_j)\), and EQX compares it with \(c_j(A_j)\). The omitted self-comparisons hold automatically. The two expectations and the quantifier over the support agree with the source.

HPXZ Theorems 6 and 10 support line 17, and Proposition 12 gives the unnormalized obstruction. In that example, both chores together violate the deletion conditions for either possible holder. Among the two splits, equality of expected own costs forces the split in which agent 1 pays one and sees zero, violating EF.

The overlap statement is accurate. [R, Theorem 4.8](https://arxiv.org/pdf/2609.13970) guarantees ex-ante EF and fractional Pareto optimality, with EFX and fractional Pareto optimality in every realization. Its guarantee omits EQ and EQX. The distinction matters even under normalization. With two agents and dislike sets \(\{u,a\}\) and \(\{u,b\}\), efficiency forces \(a,b\) to their respective zero-cost holders. Whoever gets \(u\) then holds a zero-cost chore whose removal leaves own cost one against the other agent’s zero. EQX fails.

**CORRECT — PROVED, line 19.** Write \(s=c_i(A_i)\). If \(s\le\mu\), every deletion works. Otherwise the bundle is nonempty, and every deletion must reduce \(s\) to at most \(\mu\). Binary costs and integrality force \(s=\mu+1\) and every item to cost one. These conditions suffice. A zero-own-cost bundle or a singleton therefore passes, and flatness gives both deterministic EF and EQ as well.

**CORRECT — PROVED, lines 21–27, Lemma 1.** Adding \(q\) universal chores to every bundle increases each entry of the cost matrix and each relevant minimum by \(q\). In the one-unit excess case the added chores all cost one to the holder. This proves preservation even for deletions of newly added chores. For \(r=0\), assigning each remaining chore to a zero-cost holder makes every own cost zero. Normalization survives the reduction. All subsequent flat-allocation claims use the reduced convention \(1\le r<n\) of line 27.

## 2. Theorem 2

**CORRECT — PROVED, lines 31–35, part (a).** A uniform injection exists for \(|M|\le n\), including \(M=\varnothing\). Each chore has marginal \(1/n\) at each agent, so every expected matrix entry is \(K/n\). Each realized bundle has size at most one.

**CORRECT — PROVED, lines 37–45, part (b).** Fix the distinguished agent \(l\). For an item disliked by \(l\), the other \(n-1\) entries exhaust its unit mass. For any other item, its \(d\) dislikers use \(d/(n-1)\), leaving a nonnegative remainder for \(l\). Every other column has sum \(|D_l\cup D_j|/(n-1)\le1\).

For an explicit integrality justification, use a bipartite flow network with unit supply at each chore, arcs only on the positive support of \(y\), and holder capacities one except for capacity \(|M|\) at \(l\). The incidence matrix is totally unimodular and all bounds are integral. A convex decomposition therefore uses assignments in which \(l\) pays zero and each other holder gets at most one chore. This also explains why the zero entries for \(l\) persist in every outcome.

For fixed \(e,j\), the conditional probabilities summed over \(l\) are \(1\) if \(j\) dislikes \(e\), and \(d/(n-1)+1-d/(n-1)=1\) otherwise. Averaging gives \(1/n\). Finally, \(|D_i\cap D_j|\ge r\) gives the stated \(2K-r\) corollary. The abstract’s pairwise condition concerns the **union** of the two dislike sets.

## 3. Theorem 3 and finiteness

**CORRECT — PROVED, lines 49–55.** Set \(L=n(n-1)\). Equal degrees give \(|D'_j\setminus D'_i|=|D'_i\setminus D'_j|\). For each \(j\in J\), at most \((n-1)(L-1)\) candidates are lost by imposing all the near-agent conditions. At the threshold the remaining count is at least
\[
n(n-1)^2-(n-1)\bigl(n(n-1)-1\bigr)=n-1.
\]
There are at most \(n-1\) first choices, so greedy selection without replacement works. Each remaining request has at least \(L\) candidates. There are at most \(n|J|\le L\) requests **including** the first choices, so fewer than \(L\) items are occupied before any request. The additional items for \(j\) avoid \(D'_j\), and each missing viewer now sees a disliked item. Distributing unused nonuniversal items to zero-cost holders completes a flat allocation.

**CORRECT — PROVED, lines 9, 57, 105, with the reduction understood.** For fixed \(n\), the reduced unresolved range has
\[
1\le r<n,\qquad 0\le k<n(n-1)^2.
\]
There are at most \(nk\) nonempty proper chores, since each contributes at least one incidence to the total \(nk\). There are \(2^n-2\) such types. One representative of the all-zero type suffices by the deletion and duplication argument at line 87. Thus there are finitely many **representative instances to decide** for each \(n\). The abstract and line 105 would be more precise with “up to the reductions of Lemma 1 and lines 57, 87,” since the original numbers of universal and all-zero chores are unbounded.

## 4. Theorem 4 by hand and the finite reduction

**CORRECT — PROVED, lines 61–63, \(n=2\).** Lemma 1 leaves \(r=1\). For \(p=0\) choose the universal holder uniformly and give all zero chores to the other agent. The holder is a singleton, the other pays zero, and every expected matrix entry is \(1/2\). For \(p>0\) the displayed assignment has diagonal costs \(1,1\) and off-diagonal costs \(p,p\). This includes \(p=1\).

**CORRECT — PROVED, lines 65–71, 85–87.** For fixed \(r\), flatness persists on adding any proper type. To cap a flat witness, retain one copy per represented type per bundle. This preserves coverage and own cost one, since a holder cannot have two copies of a type it dislikes. At most \(n\) copies per type remain in use. Fill out the capped inventory at zero cost to the recipients. The reverse direction follows by monotonicity. Capping preserves the flatness test only. The uncapped degrees still matter for normalization.

In a multiset of minimum degree at least \(h\), inclusion-minimality is equivalent to **every column meeting a row of degree exactly \(h\)**. Otherwise that column can be removed, and conversely deleting any such column violates the bound. Thus every multiplicity is at most \(h\), and there are at most \(nh\) columns. Repeated deletion reaches a minimal submultiset. A non-flat supermultiset can contain only non-flat submultisets. Renaming a minimal submultiset transports the whole extension with it. This proves the reduction to the listed roots without requiring the intermediate multisets to be normalized.

## 5. Enumeration and flatness

**CORRECT — PROVED algorithm, `cover.cpp` lines 14–37, `paper.md` lines 69–83.** The loop at lines 28–34 increments degrees once per additional copy and reverses all \(k\) increments on exit. Once a used type has all degrees above \(h\), further additions cannot restore a tight row in it. This justifies pruning both descendants and larger multiplicities. Lines 25–26 impose the final degree and minimality tests. Lines 22–23 compare the full multiplicity vector against every agent permutation, retaining one vector per orbit.

In a flat allocation the \(r\) universal chores occupy distinct bundles. For every other holder \(j\), choose its unique costly item. Each viewer still uncovered must be covered by an available item free to \(j\). Choosing the first uncovered viewer at line 16 loses no solution, since a witnessing bundle must contain such an item and the items can be reordered. The recursion restores multiplicities, and unused items can go to zero-cost holders. Lines 19–21 try every possible set of universal holders.

**CORRECT — COMPUTED, lines 73–83, 109.** I rebuilt the full table independently. The saved `minimal_*.txt` files contain totals and exception representatives. I compared every total and the complete sets of non-flat representatives under permutation. The files omit the individual flat representatives, so those classes were compared by count.

| \(n\) | \(r\) | \(h\) | Minimal classes | Non-flat | Regular non-flat at \(h\) |
|---:|---:|---:|---:|---:|---:|
| 3 | 1 | 3 | 13 | 0 | 0 |
| 3 | 2 | 2 | 7 | 0 | 0 |
| 4 | 1 | 4 | 829 | 1 | 0 |
| 4 | 2 | 3 | 214 | 0 | 0 |
| 4 | 3 | 2 | 46 | 0 | 0 |
| 5 | 1 | 5 | 724,420 | 232 | 36 |
| 5 | 2 | 4 | 72,480 | 2 | 1 |
| 5 | 3 | 3 | 5,778 | 0 | 0 |
| 5 | 4 | 2 | 368 | 0 | 0 |

My enumeration in `rows.cpp` builds the incidence matrix **row by row**. Sort rows by degree, choose the number of tight rows, and split each existing column class according to whether the next row dislikes the chore. Only tight rows may introduce new columns, since every column must meet a tight row. The last row excludes universal columns. To remove symmetry, compare the sequence of projected column histograms on successive row prefixes lexicographically under degree-preserving row permutations. A better ordering of a prefix would also improve the full sequence, so prefix rejection is safe. For \(n=5,r=1\), the counts with respectively \(5,4,3,2,1\) tight rows were \(50{,}298,\ 357{,}725,\ 311{,}006,\ 5{,}391,\ 0\).

My flatness test packs \(n-r\) disjoint inclusion-minimal covers of the agents, respecting type multiplicities. Each cover receives a distinct owner who occurs in exactly one of its columns. This is equivalent to flatness. Shrinking a flat bundle to a minimal cover retains the owner’s unique costly item, and conversely the remaining agents take the universal chores and all unused items can be assigned at zero cost. Every item in a minimal cover has a private viewer, which permits early rejection when a partial cover loses this property.

## 6. Extension and pruning

**CORRECT — PROVED, line 85, `extend.py` lines 9–44 and `flat.py` lines 3–21, 34.** Line 85 compresses the treatment of saturated types. In particular, `programs/output/extend_5_1_5.txt` line 2 records a ray. The following argument explains why it causes no omission.

Let \(s\) be a capped representative contained, after relabeling, in an actual non-flat normalized target \(T\). Every extra copy has type in \(G(s)\), since \(s+t\subseteq T\) and non-flatness passes to submultisets. The cap makes this test valid even at multiplicity \(n\). Write \(C=\{t\in G(s):s_t=n\}\).

- A separator for \(G(s)\) excludes \(T\) by taking the dot product with its degree vector.
- A separator for \(C\) forces at least one extra type with negative dot product outside \(C\). That copy can be added first. The code branches on every such type.
- If the search returns no separator for \(C\), the code branches on every type in \(G(s)\setminus C\). The remaining possibility is a target obtained entirely through extra copies in \(C\). This last possibility requires checking the actual ray.

The sole logged ray has degrees \((5,5,5,5,5)\) and \(C=\{1\}\), where mask \(1\) is the singleton first agent. The state itself is recorded before pruning. Any positive number of additional copies of that singleton destroys regularity. If another type is needed, it can be added first. This settles the ray. Each actual child increases capped size, bounded by \(n(2^n-2)\). Canonicalization and merging equivalent states preserve reachability. The floating-point solver proposes separators, and lines 21–24 check all inequalities and the zero sum in integers. Failure to find a separator merely enlarges the search subject to the ray check above.

**CORRECT — COMPUTED, lines 85–87.** I also checked the extension conclusion independently, without LP or capping. For every one of the 235 non-flat minimal classes, `follow.cpp` tested every proper nonempty one-item addition. At a state with \(d_i>d_j\), a normalized extension must add some type containing \(j\) and omitting \(i\). If no such type preserves non-flatness, the state is excluded for arbitrarily many additions.

- For \((4,1)\) the one irregular root was excluded immediately. For \((5,2)\) the irregular root was excluded immediately and the regular root allowed no addition.
- For \((5,1)\), 194 of the 196 irregular roots were excluded immediately. In the other two, using zero-based bit positions, the multisets were \(25^5,26^5,28^5\) and \(29^5,30^5\), with superscripts denoting multiplicity. I used pairs \((3,0)\) and \((2,0)\), respectively. All ten eligible non-flat children combined admitted an immediate degree-pair exclusion.
- Among the 36 regular \((5,1)\) roots, respectively \(4,28,3,1\) had \(0,1,2,3\) possible non-flat additions. All 37 children admitted an immediate degree-pair exclusion.

Thus the only normalized non-flat cases at \(k\ge h\) are the stated 36 and one, all at \(k=h\). I recommend adding the saturated-type argument and the single ray’s degrees to line 85 so the proof can be followed from the text and log alone.

## 7. Exact lotteries and coverage

**CORRECT — COMPUTED, lines 87, 109, `verify.py` lines 6–32, `certificates/part1.txt` lines 1–1056 and `part2.txt` lines 1–2935.** My independent checker `audit.py` validated the masks, universal count, residual degrees against the header \(k\), one final all-zero chore, holder digits, allocation lengths, positive rational weights and total mass one. It cleared denominators separately for each lottery. For each of **19,807 support entries** it recomputed the costs after removing each individual owned item and checked both comparisons. For the integer-weighted expected matrix it checked that each diagonal entry was its row minimum and all diagonal entries agreed. All **3,991** certificates passed. Treating each first outcome as a point mass failed in all **3,991** cases.

I compared canonical sets under all agent permutations, including the entire \(n=5,k=4,5\) range needed here. The entries below give the non-flat counts in increasing order \(k=1,\ldots,h\).

| \(n\) | \(r\) | Counts by \(k\) | Total |
|---:|---:|---|---:|
| 3 | 1 | 2, 1, 0 | 3 |
| 3 | 2 | 0, 0 | 0 |
| 4 | 1 | 4, 18, 18, 0 | 40 |
| 4 | 2 | 4, 3, 0 | 7 |
| 4 | 3 | 0, 0 | 0 |
| 5 | 1 | 6, 59, 586, 2,935, 36 | 3,622 |
| 5 | 2 | 6, 59, 232, 1 | 298 |
| 5 | 3 | 6, 15, 0 | 21 |
| 5 | 4 | 0, 0 | 0 |

The sets agreed exactly, with no duplicated certificate class. The totals are \(3,47,3941\). For \(k=0\) every remaining disliked chore is universal, so Theorem 2(a) applies after removing all-zero chores, or one can assign the \(r\) universal chores by uniform injection and place all zero chores with an empty agent.

**CORRECT — PROVED, line 87.** Deleting the zero chore only removes tests. Duplicating it at its existing holder repeats the same deletion inequality and leaves every cost unchanged. In flat allocations its placement is unrestricted. Lemma 1 then restores all removed universal chores. This completes Theorem 4 for arbitrary numbers of chores.

**Scope clarification, line 109.** The phrase “completely for all regular multisets” should specify \(1\le k<h\) in the ranges described, since `verify.py` lines 29–32 start at one. The \(k=0\) case above is direct. The frozen `verify.py` comparison at higher degrees is sampled, as disclosed. The independent enumeration in this review covers all positive degrees through \(h\). I did not rerun the floating-point certificate discovery or the random test campaigns.

## 8. Proposition 5 and the remaining scope

**CORRECT — PROVED, lines 91–101.** The distinguished agent has own cost zero and each other agent receives at most one chore. For any \(i,j\), the two set differences have equal size by normalization. Each term for \(D_i\setminus D_j\) in column \(j\) is at least \(q_j\), while each for \(D_j\setminus D_i\) is at most \(q_j\). Cancelling the common intersection gives
\[
\mathbb E c_i(A_j)\ge\mathbb E c_j(A_j)=\mathbb E c_i(A_i).
\]
This proves sufficiency. One can use joint probabilities for the distinguished agent and each injection as linear variables. The smaller formulation in `one_rich.py` lines 7–37 uses scaled matching marginals, which decompose into injections after division by a positive \(q_l\). Zero-mass rows vanish by nonnegativity.

**CORRECT — COMPUTED as reported, line 101, `one_rich.py` lines 38–50 and `output/one_rich.txt` lines 1–7.** The logged sample sizes sum to 13,900 with zero reported failures in mode `Q`. The uniform-choice runs report 3,377 failures. These are floating-point solver results. Line 101 expressly leaves universal feasibility unproved. As an exact check on the uniform-choice issue, take \(n=3\), \(D_1=D_2=\{a,b\}\), \(D_3=\{c,d\}\). Agent 3 always pays zero. When either of agents 1 and 2 is distinguished, the other necessarily pays one. Uniform \(q\) therefore violates expected EQ.

**CORRECT — PROVED and COMPUTED, lines 5, 9, 103–105.** The 36 regular exceptions at \((n,r,k)=(5,1,5)\) have \(K=6\) and lack flat allocations. Their exact lotteries provide the requested fairness guarantees. The report correctly leaves the general \(n\ge6\) question open within this work.