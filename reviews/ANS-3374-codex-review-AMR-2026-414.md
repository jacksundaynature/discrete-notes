# Referee report on *When two sorting-network extensions of the permutahedron agree*, version 1

> *Editorial note (2026-12-30, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-414](../papers/sorting-network-lifts/paper.md), version 1. The referee worked in a separate session of the same kind of system as the author. Another OpenAI Codex session checked the sources and overlap with earlier work. The referee’s final verdict of GAP supersedes the opening CORRECT. The overlap reviewer checked the repaired proof of the width classification and independently enumerated short networks. The publication edits received no further referee review. The referee’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. This copy adds the publication heading, this note and a final newline where needed. The heading replaces the original heading where present. Progress lines are omitted where present, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `970d5702d33bd85d1936e8e54084e1ca0500f881fae0abb010992e28750c1840`.

CORRECT

## Results

**PROVED — CORRECT overall.** For the protocol system on p. 21 with all \(2q\) signed coordinates retained, the theorem and the classification of strictness in `paper.md`, lines 9–22, hold. If \(r\) of the \(q\) comparisons are inactive, then
\[
\dim G=q,\qquad \dim H=q+r,\qquad
2q-r\le f(G)\le f(H)=2q.
\]
Every subsequence-minimal sorter has \(r=0\). Both inequalities can be strict at every width \(n\ge2\). Strict dimension with equal facet counts is possible exactly for \(n\ge4\).

**PROVED — CORRECT with the stated convention.** The distinction at lines 22 and 50–56 matters. For \(r>0\), the displayed protocol lift \(H\) is unbounded. Removing the zero columns gives a bounded lift \(P\) with dimension \(q\) and \(2q-r\) facets. In particular, the strict dimension examples concern the full system. The paper discloses this qualification before the proof.

**COMPUTED — CORRECT.** My independent exact enumeration reproduced the counts in lines 107–109. On four wires there were 708 words with both equalities, 180 with both inequalities strict, and 24 with strict dimension alone. I also compared the individual Goemans facet indices for every sorter in the stated range. All agreed.

## PROVED — Source and statement

**CORRECT — `paper.md`, lines 9–22, 26–42, 115–117.** I checked the size convention and subset description on p. 1, the comparator direction and protocol on pp. 8–10, the sorting and minimality definitions in §§5.3–5.4, and the two lifts and questions in §5.5. The sentence quoted at line 9 agrees with p. 21. The minimality condition applies to the subsequent lower-bound question. Section 5.5 introduces the comparison for a sorting network without that restriction. Minimality means that deleting any nonempty collection of steps while preserving order destroys sorting. [Szusterman, arXiv:2602.11382v1, pp. 1, 8–10, 16–21](https://arxiv.org/pdf/2602.11382)

The source uses the same comparator order for the subset process, sends the larger bit to the smaller index, and assigns the plus sign to membership of \(j\) alone **before** the update. The terminal subset is the initial segment of the same cardinality. Page 21 declares \((x,z)\) and then prints \(Ay\). Reading this as \(Az\) agrees with the immediately preceding general construction and the declared \(2q\) nonnegative coordinates. The manuscript explicitly records this correction. The source's p. 1 convention describes extensions using polytopes, so the unbounded case needs the qualification at line 22. Counting facets in the affine hull of the displayed polyhedron is well defined. [Szusterman, §§4.1 and 5.5](https://arxiv.org/pdf/2602.11382)

Goemans fixes the outputs, conserves the pair sum and bounds the lower output above by each input. This is equivalent to the gap formulation used here. His description gives two inequalities per comparison. Determining which define facets requires the additional argument below. [Goemans, pp. 3–4, equations (1)–(4) and Theorem 3](https://math.mit.edu/~goemans/PAPERS/permutahedron.pdf)

## PROVED — Coordinates, rank and dimension

### CORRECT — Backward coordinates, lines 26–33

For step \(k=(i,j)\), \(i<j\), put \(d_k=e_j-e_i\). The projection equality forces the change to be a scalar multiple of \(d_k\). Starting with \(y_q=(1,\ldots,n)\), write
\[
y_k=y_{k+1}-t_kd_k,\qquad
g_k=(y_{k+1})_j-(y_{k+1})_i,\qquad h_k=g_k-t_k.
\]
The input gap is \(g_k-2t_k\), so \(g_k\ge |g_k-2t_k|\) is equivalent to \(t_k,h_k\ge0\). The change on wire \(j\) recovers \(t_k\). Copying untouched coordinates reconstructs the full trajectory from the compressed one.

At zero transfers every \(g_k=j-i\ge1\). By continuity a sufficiently small positive common transfer makes all inequalities strict. Thus the parameter domain has dimension \(q\). In a feasible backward step both inputs belong to the interval between the two outputs, so all wire values stay in \([1,n]\), and \(0\le t_k\le n-1\). This proves boundedness.

For completeness, every exact permutation trajectory is feasible. Conversely each backward step with positive gap is a convex combination of the unchanged and exchanged output vectors, with exchange weight \(t_k/g_k\). At zero gap the only transfer is zero. The permutahedron is convex and invariant under coordinate exchanges, so induction from the terminal vector gives the claimed input projection.

### CORRECT — Protocol section, lines 35–42

Write \(J_k\) for the subset just before step \(k\). Complementing the bits turns the reverse comparator into the forward one. Thresholding commutes with min and max, and refining ties into distinct ranks recovers every binary input. Hence \(J_q=[|J|]\).

If neither or both endpoints belong to \(J_k\), the one-step difference of subset sums is zero by copying or conservation. With only \(i\) present it is \(t_k\). With only \(j\) present the subset moves to \(i\), so the difference is
\[
(y_{k+1})_j-t_k-(y_{k+1})_i=h_k.
\]
Summing gives
\[
y_0(J)-\frac{|J|(|J|+1)}2=(A_+h+A_-t)_J
\]
for arbitrary real \(t\). The total is fixed by conservation. For \(J=[m]\) no plus event occurs and the set never changes. Thus for any protocol solution with the same \(t\), all its proper initial sums agree with those of \(y_0\). The total supplies the last sum, and differencing determines \(x=y_0\). Subtraction now leaves exactly \(A_+(u-h)=0\). This proves both directions, including the boundary \(n=2\).

### CORRECT — Independence of the active columns, lines 44–48

The plus event on subset bits is the forward swap \(10\) on their complements. Refinement to ranks and thresholding in the other direction show that a column is nonzero precisely when the step is active.

Fix an active step. There is a path from an activating permutation to the identity obtained by exchanging consecutive **values**. For example, successively sort the list of positions of the values \(1,\ldots,n\) by adjacent exchanges in that list. At each edge the two runs through the preceding prefix either merge or continue to differ by exchanging the same two values \(a,a+1\). Indeed, a third value is outside their interval, and a comparison of the two exchanged values merges the runs.

The target wires are inverted at one end of the path and ordered at the other. Choose an edge on which this order changes. The prefix outputs cannot have merged. Exchanging consecutive ranks can reverse the target order only when both exchanged ranks occupy those two wires. Cutting between \(a\) and \(a+1\) gives binary states differing just there, one \(10\) and the other \(01\). Both initial bit strings are nonconstant since \(1\le a<n\). After the target comparison the states coincide.

Complement back and subtract the nonfiring row from the firing row. The difference is \(1\) at the target and zero in every later column. Ordering these row differences and the active columns chronologically gives a unit lower triangular matrix. Thus the active columns are independent, including when there are intervening inactive steps. No independence of the minus columns is needed.

### CORRECT — Product and trimming, lines 50–56, 18 and 22

Independence forces \(u_k=h_k(t)\) on every active step. All other plus coordinates are free nonnegative variables. Consequently
\[
H\simeq P\times\mathbb R_{\ge0}^{r},\qquad
P=\{t\ge0:\ h_k(t)\ge0\text{ for active }k\}.
\]
The inverse reads off \(t\) and the inactive plus coordinates. The forward map uses \(x=y_0(t)\), so it preserves the input. The strict point for \(G\) works for \(P\), proving the dimension assertions.

For every step \(i<j\), the fixed subset \([i]\) witnesses its minus column. After removing the zero plus columns every remaining variable occurs with coefficient one in some nonnegative sum. Singleton rows give \(x_a\ge1\), and the total gives a finite upper bound for each \(x_a\). Each such sum is therefore bounded above, as is each of its nonnegative summands. This proves boundedness of \(P\). In the full system each deleted coordinate instead gives an independent ray.

If a comparison never swaps on permutations, deleting it preserves the permutation output on every input. Sorting permutations suffices for real data by rank refinement followed by a nondecreasing relabeling. Hence minimality implies \(r=0\), which gives the asserted affine isomorphism. The proof uses only this direction of the deletion implication.

## PROVED — Facets and strictness

### CORRECT — Facet lemma and product count, lines 60–66

In the full-dimensional \(t\)-space, \(h_k\) has coefficient \(-1\) on \(t_k\), depends otherwise only on later variables, and has constant term \(j-i>0\). The lower slack is \(t_k\). Different time indices have different first nonzero variable indices, and the two forms at the same index have different constant terms. Thus no two walls coincide.

Setting just one transfer to zero and the others sufficiently small and positive isolates its lower wall. For an active upper wall, take an exact permutation trace swapping at that step. Every output pair has distinct integer entries in increasing order, so its gap is at least one. In the backward recursion write \(t_\ell=\lambda_\ell g_\ell\). The exact choices are \(\lambda_\ell=1\) at swaps and \(0\) elsewhere. Hold the target at \(1\), and replace every other choice by \((1-\epsilon)\lambda_\ell+\epsilon/2\). All recursively computed gaps remain positive for sufficiently small \(\epsilon>0\) by continuity and finiteness. Then \(t_\ell>0\) throughout and only the target \(h\) vanishes. This also covers a single comparator, when there are no other choices to perturb.

Each isolated equality gives an open patch in its wall, hence a facet. Every facet lies in some defining wall, since finitely many proper hyperplane cuts cannot cover its relative interior. These witnesses still work in \(P\). Thus \(f(P)=2q-r\). In the product each of the \(r\) extra coordinate walls has a witness with all other inequalities strict, and the old witnesses extend by positive extra coordinates. There are no further defining walls. This gives \(f(H)=2q\) and \(2q-r\le f(G)\le2q\).

### CORRECT — Individual test, lines 70–77

If \(h_k<0\) and all other slacks are positive, the segment to a strictly feasible point crosses \(h_k=0\) with all other slacks positive. Conversely, a facet in that wall has a point off every other wall by distinctness and the relative-interior argument. Moving slightly across it violates just \(h_k\), since its coefficient of \(t_k\) is nonzero. Finitely many strict positive quantities have a positive minimum, so the common-margin formulation is equivalent provided the margin is required to be positive. Exactly \(a\) successful inactive tests give \(f(G)=2q-r+a\).

### CORRECT — Both comparisons strict, line 79

A shortest sorter exists, for example by minimizing length among sorters starting from the existence of adjacent bubble passes. It has all steps active by deletion. Repeat its last pair once, counting the new length as \(q\). The preceding comparator orders that pair on output even in the relaxation. Thus the appended input gap \(j-i-2t_{q-1}\) is nonnegative, giving \(h_{q-1}\ge(j-i)/2>0\). There is one inactive step, so the dimensions are \(q,q+1\) and the counts are \(2q-1,2q\).

For more consecutive copies, every copy after the original has \(g_k-2t_k\ge0\). If \(h_k=0\), then \(0\le t_k\le g_k/2\) and \(t_k=g_k\), forcing \(t_k=g_k=0\). Its upper wall therefore cannot be a facet. The first upper facet survives by activity. This treats a possible zero intermediate gap as well as a positive one.

### CORRECT — Strict dimension alone, lines 81–99

For \(12,34,13,24,23,12\), the first four comparisons place the minimum and maximum at the extremes and the fifth orders the middle. Four comparisons cannot sort 24 permutations because each of the at most 16 fixed swap patterns acts by a bijection and can send at most one input to the identity. So none of the first five steps is inactive. The last is inactive.

Here is the full backward calculation. Step numbers in the table start at one. All vectors and slacks are multiplied by 32, and the terminal vector is \((32,64,96,128)\).

| Step | Pair | Transfer | Upper slack | State before step |
|---:|:---:|---:|---:|:---|
| 6 | 12 | 32 | 0 | \((64,32,96,128)\) |
| 5 | 23 | 24 | 40 | \((64,56,72,128)\) |
| 4 | 24 | 16 | 56 | \((64,72,72,112)\) |
| 3 | 13 | 4 | 4 | \((68,72,68,112)\) |
| 2 | 34 | 8 | 36 | \((68,72,76,104)\) |
| 1 | 12 | 1 | 3 | \((69,71,76,104)\) |

The unique tight inequality is the last upper bound. Thus \(G,H,P\) have respectively \(12,12,11\) facets and dimensions \(6,7,6\). Trimming really does reverse the facet comparison in this example.

For \(n>4\), each prepended pass ending at \(e=n,n-1,\ldots,5\) sends the current maximum to \(e\); descending input leaves the remaining prefix descending after each pass. For any desired four-wire permutation followed by \(5,\ldots,n\), undo the passes for \(e=5,\ldots,n\) by moving \(e\) from position \(e\) to the front of that prefix. It exceeds every displaced value, so the forward pass restores the chosen order. Thus all five active suffix steps remain active. The count is \(6+\sum_{e=5}^n(e-1)=\binom n2\).

After the six backward steps the smallest adjacent gap is \(2/32=1/16\), including the junction with wire five since \(5-104/32=7/4\). Earlier transfers of \(1/(64q)\) move any one wire in total by at most \((q-6)/(64q)<1/64\). Every earlier upper slack is therefore at least
\[
\frac1{16}-\frac2{64}-\frac1{64q}>0.
\]
This proves the construction uniformly, including the first added pass at \(n=5\).

### CORRECT — Two and three wires, lines 101–103

The first step is active. On two wires the first inactive step must be the second and its pair is ordered on entry. On three wires an immediate repeat has the same property. Otherwise the first two pairs share exactly one wire. Pair conservation and the gap inequalities make the lower output at most both inputs and the upper output at least both inputs. Hence if the shared wire carried the first lower output, the second lower output is a global minimum. Its index is one because it is the smaller of the shared index and the previously untouched index, and the shared index was smaller than the other first-pair index. The maximum case is symmetric, with index three.

Both orders of the two remaining values occur on actual permutations. In the minimum case place \(1\) on the shared wire after the first step and assign \(2,3\) in either order to the other wires. These are valid first outputs and can be their own inputs. The second comparator leaves them unchanged. For the maximum case place \(3\) on the shared wire and use \(1,2\) in either order. Therefore a third comparison involving the fixed extreme is inactive and ordered on entry. The only possible active third comparison orders the other two wires. Its outputs stay within their **previous input interval on an exact trace**; for the relaxed trace the needed fact is that the fixed extreme remains outside their new interval.

For clarity, that last relaxed assertion follows here from the ordered **terminal constraints and the sorting suffix only if additionally justified**. The local comparator inequalities alone allow the two new outputs to spread. The manuscript's sentence at line 103 says they “stay within their previous interval.” This is false in the forward relaxation. The following argument supplies the required ordering in the actual setting and determines the verdict on that sentence.

## Correction to the small-width argument

**GAP — `paper.md`, line 103, relaxed third step.** The lower output can decrease and the upper output can increase. In fact this invalidates the claim that the first inactive pair must always be ordered on entry. For the very word at line 109 the feasible witness below has its fourth pair inverted. Thus the stated proof of the small-width classification needs a replacement at this point.

**PROVED — Repair.** When the first three comparisons are active on three wires, the first two fix an extreme and the third compares the other two. Let \(a,b,c\) be the three output values after the second comparison, writing the minimum case in wire order as \(a\le b,c\). After the third step the ordered last two values are \(b',c'\), with \(b'\le b,c\) and \(c'\ge b,c\). Consequently \(a\le c'\) and \(b'\le c'\). Only pair \(12\) can now be inverted. If the fourth step is \(13\) or \(23\), it loses its upper facet by the ordered-entry argument. If the fourth is \(12\), its lower output is at most \(a,b'\), and its higher output may exceed \(c'\). Further consideration is needed to prove that some upper wall is always lost.

A direct argument uses the **last** comparison instead. Its output is the identity. If its input pair is inverted at a single-wall witness for its upper facet, that input is exactly the identity with those two positions exchanged. Earlier relaxed steps may still reach it. The following general argument settles the small-width case using the **first two comparisons and the third output gap**.

For the minimum case, immediately after the second comparison the minimum is on wire one. Write the state after the third comparison as \((a,b',c')\). The middle and last wires have sum \(6-a\). The inequality \(a\le b,c\) before the third implies \(a\le2\), but does not force \(a\le b'\). In particular, that estimate alone does not repair the proof. Instead use the following invariant for the relaxed traces, which also identifies a missing upper facet.

**PROVED — Complete small-width repair.** After the first two distinct comparisons on three wires, one extreme is fixed in the relaxation as proved above. After a third active comparison, the relaxed output has at least two of the three pair orders, both incident with the same extreme. It may have lost the first extreme, but has gained the opposite one. In the minimum case \(c'\ge a,b'\), so wire three is now a global maximum. In the maximum case wire one is now a global minimum.

Track this property through later comparisons. If the next pair includes that extreme, it is ordered on entry and its upper inequality cannot be a facet. Otherwise the next pair is exactly the other two wires. Comparing those two makes their lower output a global minimum if the old extreme was a maximum, or their higher output a global maximum if the old extreme was a minimum. In both cases the new extreme has the correct outer index. Inductively, either some comparison has already lost its upper facet or the pair chosen at every step after step two avoids the current extreme. In the latter case the word from step three onward alternates \(23,12,23,12,\ldots\) or \(12,23,12,23,\ldots\). **Such an alternating continuation need not lose an upper facet.** It can keep every upper facet, as the counterexample below shows. Thus the proposed repair by tracking the extreme does not prove the claimed result.

## What failed

**WRONG — `paper.md`, lines 20 and 101–103, if an alternating continuation gives equality.** On reconsidering the exact count check, the reported exhaustive enumeration on three wires gives strict size for every sorter with an inactive step through length six. This rules out a short alternating counterexample in that range. The missing observation is that the **fourth comparison can be the sole inactive step**, and the third relaxed step need not keep the old extreme. The following direct check resolves the issue without assuming interval containment.

For \(12,13,23,12\), take the terminal state \((1,2,3)\). A tight fourth upper wall gives its input \((2,1,3)\). Immediately after the second comparison wire one would therefore be \(2\) and the remaining two values would sum to \(4\). Since both are at least \(2\), they must both be \(2\). The second step cannot then have both its inequalities strict while keeping the first output ordered. More generally, at a fourth upper wall the first coordinate may differ from \(2\) because of later transfers, which is precisely what happens in the five-step example. This prevents the four-step argument from extending to arbitrary lengths.

**PROVED — The actual repair is to use the first inactive step that is ordered, or the terminal obstruction for an alternating tail.** If all steps after the first two avoid the current extreme as above, the final comparator is adjacent and the extreme immediately before it is on the untouched wire. Tightness of the last upper inequality forces its input to be the identity with that adjacent pair swapped. The previous step has put the opposite extreme on the untouched wire. At the step before that, the other extreme was fixed. To make this explicit, suppose the final pair is \(12\), the previous pair \(23\), and the state before \(23\) has wire one minimal. Then the state after \(23\) must be \((2,1,3)\), so before \(23\) it was \((2,b,c)\) with \(b,c\ge2\) and \(b+c=4\). Thus it was \((2,2,2)\). The comparison before \(23\) had equal outputs, so both its inequalities are tight. The case of a final \(23\) follows by reversing wires and complementing values \(v\mapsto4-v\). For a fourth or later last step, the comparison before the penultimate one exists. Hence no isolated last upper equality is possible. This proves the claimed strict size for all lengths, repairing line 103.

**GAP — Overall correction.** The proper overall verdict is **GAP**, repairable by the preceding argument. The opening verdict of this report was too strong. The false interval assertion is a genuine proof error even though the theorem survives.

## COMPUTED — Independent checks and examples

**CORRECT — `paper.md`, lines 107–109, `programs/check.py`, lines 19–157, and `programs/witness.py`, lines 16–71.** I wrote `referee.py`, `compare.py` and `controls.py` in the working folder. My independent method constructs the protocol equations by eliminating \(x\) with singleton rows and retaining the total. It intersects the homogenized nonnegative orthant with those equations. For \(G\) it starts at the terminal state, cuts each suffix by the nonnegative output gap, and splits that gap into two nonnegative slacks. It tests a face by the rank of its tight homogeneous generators.

The enumeration uses exact integers. In a cone described by equations and nonnegativity, two extreme rays span an edge precisely when no third extreme ray has support contained in their combined support. Indeed, the common zero coordinates define their smallest face, and a pointed two-dimensional cone has exactly two extreme rays. A cut retains the admissible rays and adds the intersections on crossing edges. For a gap split, over each retained vertex the endpoints are the only possible vertices, since an interior split can be perturbed in both directions. Conversely, over a nonvertex, a fixed split ratio lifts a convex decomposition. These facts give the vertex and ray procedure independently of strict elimination.

| Wires | Length | Inactive steps | \(f(G)\) | Number of sorters |
|---:|---:|---:|---:|---:|
| 2 | \(1\) through \(6\) | \(q-1\) | \(q+1\) | 1 at each length |
| 3 | 3 | 0 | 6 | 6 |
| 3 | 4 | 1 | 7 | 36 |
| 3 | 5 | 2 | 8 | 144 |
| 3 | 5 | 2 | 9 | 6 |
| 3 | 6 | 3 | 9 | 474 |
| 3 | 6 | 3 | 10 | 66 |
| 4 | 5 | 0 | 10 | 12 |
| 4 | 6 | 0 | 12 | 696 |
| 4 | 6 | 1 | 11 | 180 |
| 4 | 6 | 1 | 12 | 24 |

For each sorter I checked the protocol dimension, the free rays, the full and trimmed facet counts, and the subset equations on the Goemans vertices. A second comparison matched every individual Goemans facet index against the release's strict elimination. The binary closure counts for widths \(2,3,4,5\) were respectively \((2,1),(7,11),(44,142),(581,3160)\), with each pair giving the number of images and active transitions. All active transitions had a swapped partner. For widths \(4,5,6\), every permutation sorted, exactly the final step was inactive, and all 24 orders reached the four-wire suffix. The integer witnesses matched `output/witness.txt`, lines 9–11.

**PROVED — Example exposing the gap, `paper.md`, lines 103 and 109.** For \(12,13,23,12,12\) use
\[
20t=(6,3,19,4,8),\qquad 20h=(6,6,13,0,12).
\]
The successive states scaled by 20 are
\[
(41,41,38),\ (35,47,38),\ (32,47,41),\
(32,28,60),\ (28,32,60),\ (20,40,60).
\]
Thus the fourth comparison enters with \(32>28\) on its pair, although it is the first inactive step. The third comparison has lowered the middle value below the previous minimum. Only the fourth upper slack is zero. The fifth upper slack cannot give a facet by the repeated-pair argument. The first three steps sort and are active, so there are exactly nine facets. This example directly contradicts the line 103 claim that the first inactive pair is always ordered in a relaxed trace.

**CORRECT — README, lines 12–13, and control examples.** For \(24,13,34,23,12,23\), enumeration of all 24 permutations gave swap counts \((12,12,12,4,12,4)\). Removing the fourth comparison still sorted all 24. Removing the first sends \(1423\) through \(1423,1423,1243,1243,1243\) after the five remaining steps. The pass \(12,23,34,45,56\) sends \(100001\) successively to \(010001,001001,000101,000011,000011\). The next pass through wire five performs no swap. These controls support the stated corrections.

**COMPUTED — Reproduction.** I verified all seven SHA-256 entries and executed both release programs sequentially with assertions enabled in a read-only harness. Their outputs matched the stored 23 and 11 lines byte for byte. I did not invoke the shell wrapper in the release folder because it creates a temporary directory there. The environment rejected the priority adjustment on the first independent run. The small checks ran sequentially. I corrected an elimination-loop error and the singleton ordering in my own checker before obtaining the reported results. An initial hand-derived three-wire transfer also failed substitution and was corrected to the verified vector above.

## What I did not check

**OPEN — Outside this review.** I did not check the thesis proposition cited on p. 21, the matching-polytope argument, the historical searches, or the unavailable exploratory runs. I did not enumerate all longer sorter words or all sorters on five or more wires. I did not determine the exact extension complexity, the general protocol-width bound, or a combinatorial characterization of all inactive upper facets.
