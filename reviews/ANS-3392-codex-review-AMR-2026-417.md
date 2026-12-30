# Referee report on *Five lines suffice in rank three with no six-point arc*, version 1

> *Editorial note (2026-12-30, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-417](../papers/five-line-cover/paper.md), version 1. The referee worked in a separate session of the same kind of system as the author. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer independently reproduced all four histograms and checked the exterior argument. The publication edits received no further referee review. The referee’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. This copy adds the publication heading, this note and a final newline where needed. The heading replaces the original heading where present. Progress lines are omitted where present, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `550cf1da0e0d1a3fa359ce570fa5e04a57342a4352d9c79a0c7ed603fa87a9cc`.

CORRECT

**PROVED, with a finite computation — CORRECT.** The maximum is \(f(6)=5\) for finite rank-three matroids with no \(U_{3,6}\)-restriction. The upper bound covers all line sizes, and the 14-point example attains it. I found no missing case in the exterior lemma. Its crucial finite assertions are the exclusion of repeated profiles and the absence of a six-clique. I independently reproduced both and all four rows of the table.

**COMPUTED — CORRECT.** The independent enumeration gave maximum clique sizes five for four marks and four for five marks. Across one representative of each core up to relabelling, exactly one retained profile selected fewer than two lines. It selected a three-point line in the four-mark case, where two additions to that line are impossible.

**OPEN in this report.** The argument gives no formula for general \(t\) and no classification of all equality cases. The statements of scope in `paper.md`, lines 15, 81 and 85, accurately describe the result.

## 1. Source and definitions

**PROVED — CORRECT. `paper.md`, lines 9–19 and 77.** I read the cited version of van der Pol, Walsh and Wigal. The source defines matroids on finite ground sets, defines the covering number using sets of rank **at most** \(a\), and asks for the maximum in rank three with a forbidden **restriction**. The quotation and the specialization to \(t=6\) agree with it. The paper also correctly identifies the roles of Lemma 6.4 and Theorem 6.3, the latter with \(m=2\) for six forbidden points. [Source, §2.1, p. 3](https://arxiv.org/pdf/2502.03673v2#page=3) · [Theorem 6.3, p. 18](https://arxiv.org/pdf/2502.03673v2#page=18) · [Lemma 6.4, p. 19](https://arxiv.org/pdf/2502.03673v2#page=19) · [§7.2, Problem 7.4, p. 21](https://arxiv.org/pdf/2502.03673v2#page=21)

Restricting a cover to a simplification cannot increase its size. Replacing representatives in each covering set by their whole parallel classes and adding the loops preserves rank and covers the original matroid. A \(U_{3,t}\)-restriction for \(t\ge3\) contains no loop or parallel pair, and replacing any of its elements by a parallel representative preserves the ranks of all subsets. Thus simplification preserves both properties needed here.

In a simple rank-three matroid, a pair spans a unique line. A set of at least three points induces \(U_{3,t}\) precisely when every triple is independent. Every set of rank at most two lies on a line, by extending an independent subset spanning it to an independent pair if necessary. This also lets one lift covers of restrictions back to ambient lines.

Conversely, for a family of proper lines covering each pair exactly once, there is a noncollinear triple because a point exists off any given pair's line. The proposed independent sets are hereditary. For augmentation from a pair to an independent triple, some member of the triple lies off the pair's line and hence outside the pair. Augmentation from smaller sets follows from independence of all pairs. This proves the construction used for the example.

## 2. Preliminary bounds

**PROVED — CORRECT. No five-point arc, lines 23–25.** Work first in simple rank three. Suppose \(|L_1\setminus L_2|\ge4\) and \(|L_2\setminus L_1|\ge2\). Choose \(x,y\in L_2\setminus L_1\) distinct and suppose \(w\) lies off both lines. The join \(xy=L_2\) misses \(L_1\setminus L_2\), and \(wx,wy\) each exclude at most one point there. Two remaining points of \(L_1\setminus L_2\) complete a five-arc, since \(w,x,y\) all lie off \(L_1\). Thus the two lines cover.

In the absence of such a pair, a line of size at least five has at most one outside point, since the join of two outside points would give the forbidden pair. We may therefore assume all lines have size at most four. If five different lines pass through \(p\), choose one point other than \(p\) on each. No join of two representatives contains \(p\). A four-arc among them would extend by \(p\), so some three representatives lie on a line \(D\). If exactly three do, the join of the other two meets \(D\) in at most one point. Two of the three avoiding that join give a four-arc with the other two. Otherwise exactly four lie on \(D\), since five are excluded by the size bound. The join of \(p\) and the fifth avoids all four, giving the forbidden pair with \(D\). Thus at most four lines pass through each point, and the pencil through any point covers the space. Rank at most two requires at most one covering set.

**PROVED — CORRECT. At most ten points, line 27.** Every remaining set of size at least six contains a collinear triple. Remove its whole line from the remaining set. After two removals at most four points remain, requiring at most two more lines. With one removal and early stopping, at most five remain, requiring at most three more. With no removal, three suffice. These arguments apply to subsets using ambient lines.

**PROVED — CORRECT. Maximum line size three, lines 29–37.** Fix a five-arc \(A\). Each exterior point consumes at least one of ten secants, and no secant can be consumed twice. For \(b\ge8\) exterior points, at most \(10-b\) consume more than one, leaving at least \(2b-10\ge6\) on unique secants.

Represent these latter points by their distinct edges on \(A\). For adjacent edges \(ij,ik\), write \(x,y\) for the corresponding points. In \((A\setminus\{i\})\cup\{x,y\}\), a triple cannot use only one exterior point because its sole secant uses \(i\). Thus \(xy\) contains an arc vertex, which cannot be \(j\) or \(k\) since that would put both exterior points on the same secant. It cannot contain \(i\) either, by uniqueness of \(ix\) and \(iy\).

At vertex \(v\), the \(d_v\) incident exterior points have already filled their three-point lines through \(v\). The others can supply at most \(\lfloor(m-d_v)/2\rfloor\) pairs there, since each belongs to just one line through \(v\) and each such line has room for at most two other points. Two distinct edges share at most one vertex, so counting required pairs gives

\[
\sum_v\binom{d_v}{2}
\le \sum_v\left\lfloor\frac{m-d_v}{2}\right\rfloor
\le \frac{5m-2m}{2}.
\]

Cauchy's inequality gives the lower bound \(2m^2/5-m\), exceeding \(3m/2\) for \(m>25/4\). At \(m=6\) the degree sum is 12. Moving one unit from a larger degree to a smaller one differing by at least two strictly decreases the left side. Thus its minimum is nine with degrees \(3,3,2,2,2\), where the middle sum is \(1+1+2+2+2=8\). Every other degree sequence gives at least ten against at most nine. This excludes 13 or more points.

Starting with at most 12 points, greedily remove triples while at least six points remain. Three removals leave at most three points. Earlier stopping leaves at most five after at most two removals. Both cases use at most five lines.

**COMPUTED — CORRECT. `programs/check.py`, lines 71–79.** I enumerated all labelled edge sets on five vertices with \(6\le m\le10\), counting demand directly by intersections of unordered edge pairs. The minimum demand minus capacity was positive throughout.

| \(m\) | Graphs | Minimum difference |
|---:|---:|---:|
| 6 | 210 | 1 |
| 7 | 120 | 3 |
| 8 | 45 | 8 |
| 9 | 10 | 12 |
| 10 | 1 | 15 |

## 3. Exterior lemma

**PROVED — CORRECT. Core reduction, lines 41–43.** Take any \(s=\min(5,|L|)\) marks. The line through two marks is \(L\), disjoint from \(A\). Each mark must occur on a secant to prevent extending \(A\). Secants through one mark have disjoint endpoint pairs, and distinct marks cannot use the same pair. A six-arc in the core could use only one or two marks. One mark would require an empty row. Two marks would require that deleting the omitted arc vertex destroy both rows. These are exactly the exclusions stated. The remaining core pairs determine two-point lines in the restriction. Unmarked points of \(L\) need not be included, since deleting them preserves every collinear triple among the retained points.

**PROVED — CORRECT. Profiles and multiplicity, lines 45–47, using the computation below.** The lines through an added point \(x\) partition the core by their nonempty intersections with it. Each nonsingleton block is an entire core line by closure. The marked line is impossible, and \(A\cup\{x\}\) forces some block to contain a pair of \(A\). For a core five-arc, the only possible new triple consists of \(x\) and two points in one block. This proves the one-point test.

If two distinct additions share a nonsingleton block, their join contains that whole block. Two such blocks would force two distinct core lines to have the same extension. A shared three-point block with \(s=4\) would give five points on a line, although \(|L|=4\) is maximal. The computed single-block exception below is therefore harmless. This proves injectivity of profiles on actual additions.

**PROVED — CORRECT. Pair test, lines 49–54.** For additions \(x,y\), let \(D=xy\cap\text{core}\). It is empty, a singleton, or an entire core line. If nonempty, it is a block of both partitions. Every shared nonsingleton block must equal \(D\). In particular a singleton choice must be unused by both profiles. For each core four-arc surviving the two individual tests, the only possible triple in the six-set uses \(x,y\) and a member of \(D\). The same \(D\) must meet all surviving four-arcs. If there are none, the empty intersection is permitted when there is no shared line. This covers the vacuous case even when no unused core point exists.

Every actual pair thus gives an edge, and injectivity gives a clique of the full number of additions. Pairwise choices of joins need no simultaneous realization for this upper bound.

**COMPUTED — CORRECT. Enumeration and table, lines 56–65.** My independent program `referee.py`, lines 9–98, generated all unordered \(s\)-subsets of the ten single edges and fifteen disjoint edge pairs, rejecting reused edges and testing deletion at each arc vertex. It removed complete permutation orbits from the labelled set and counted within each orbit the systems containing the anchor \(01,23\). Every orbit had positive anchor weight. Indeed singleton rows are mutually vertex-disjoint, so at most two can occur.

For each representative I enumerated partitions by taking the least uncovered point and trying its singleton and every available whole core line through it except the marked line. This generates every eligible partition exactly once. I tested every core five-arc, then tried every possible \(D\) above for each pair of retained partitions, including the empty set. I independently computed clique sizes by choosing a pivot \(u\) in a candidate set \(S\) and branching over \(S\setminus N(u)\). Every maximum clique meets this set, since otherwise \(u\) could be added. After branching on \(w\), its remaining members lie in \(S\cap N(w)\), and removing \(w\) from later branches avoids duplication.

The entries below count cores by maximum clique size. Labels refer to the five arc points, with mark order ignored.

| Enumeration | Marks | Cores | 0 | 1 | 2 | 3 | 4 | 5 | \(\ge6\) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Permutation orbits | 4 | 16 | 0 | 0 | 0 | 0 | 1 | 15 | 0 |
| Permutation orbits | 5 | 7 | 0 | 1 | 4 | 1 | 1 | 0 | 0 |
| Fixed matching | 4 | 198 | 0 | 0 | 0 | 0 | 8 | 190 | 0 |
| Fixed matching | 5 | 122 | 0 | 12 | 54 | 24 | 32 | 0 | 0 |
| All labelled | 4 | 1,105 | 0 | 0 | 0 | 0 | 60 | 1,045 | 0 |
| All labelled | 5 | 546 | 0 | 60 | 246 | 120 | 120 | 0 | 0 |

Summing once per orbit gave 353 vertices and 1,589 edges for four marks, and 56 vertices and 41 edges for five marks. The only profile with fewer than two nonsingleton blocks had one block of size three with four marks. Thus the exterior lemma follows, with at most four additions when \(|L|\ge5\).

**PROVED — CORRECT. Coverage of the released searches.**

- `programs/extensions.py`, lines 12–24 and 27–58. Sorting each row and then the row list gives a unique minimum per orbit. All secants precede other lines, so starting at the first selected secant and continuing in increasing order loses no support. The profile-size guard runs before clique search.
- `programs/extensions.py`, lines 61–109. The free-point intersection is reduced over precisely the four-arcs still requiring a triple. With a shared line the program tests intersection with that line instead. The recursive search counts each nonempty clique by its first popped member and recurses on later neighbors.
- `programs/crosscheck.py`, lines 21–57 and 87–99. A trace is a nonempty matching of arc pairs. Distinct attached marks are required. Every further nonsingleton block must join an unused arc vertex to an unused mark, and a pair already lying in a larger core line cannot be used alone. The labels 10 and 11 are outside both cores. The bit-mask tests cover the required subsets.
- `programs/crosscheck.py`, lines 59–84. Shared blocks and optional singleton joins implement the same pair conditions. Storing only forward neighbors is valid because the recursion always branches on the least remaining index. Every later candidate has larger index.

## 4. Upper bound and equality example

**PROVED — CORRECT. Lines 69–73 and 77.** If a longest line has at least four points, its exterior either has no five-arc or has at most \(5+5=10\) points by the exterior lemma. The first or second preliminary bound respectively covers it with four lines. Adding the longest line gives five. The small-line argument handles the remaining case.

For the lower bound take the one-dimensional subspaces of \(\mathbb F_3^3\), with lines the points in each two-dimensional subspace. There are \(26/2=13\) points and \(8/2=4\) points per line. The quotient by a point has dimension two, so four lines pass through each point. Two distinct old lines intersect in one point by the dimension formula. Add \(z\) and exactly the lines \(\{z,p\}\) for every old point \(p\). Each pair still lies on exactly one proper line, so this defines a simple rank-three matroid.

A five-arc in the plane would force all four lines through each of its points to be secants. The lines through any external point would then partition the five arc points into pairs, impossible. The coordinate points and \([1:1:1]\) form a four-arc because every three of their representing vectors are independent. Adding \(z\) gives a five-arc, and any six-set contains at least five old points, so no six-arc exists.

Four old lines through one point cover the plane, and one new line covers \(z\). In any putative four-line cover at least one line is new. For \(1\le k\le3\) old lines, the first contributes four old points and each subsequent one at most three. The new lines contribute at most \(4-k\) more old points, giving at most \(1+3k+4-k\le11\). With \(k=0\) at most four old points are covered. Thus the cover number is five. The old plane alone needs four lines since three cover at most ten points, proving the stated \(f(5)=4\) as well.

**COMPUTED — CORRECT. `programs/check.py`, lines 23–59.** I constructed projective lines by taking spans of pairs of normalized vectors and deduplicating the resulting point sets. I checked unique pair coverage in both order-three examples and enumerated all subsets of the indicated sizes.

| Points | 4-arcs | 5-arcs | 6-arcs | 3-line covers | 4-line covers | 5-line covers |
|---:|---:|---:|---:|---:|---:|---:|
| 13 | 234 | 0 | 0 | 0 | 13 | 117 |
| 14 | 468 | 234 | 0 | 0 | 0 | 169 |

## 5. What failed and limits of the checks

**COMPUTED — CORRECT. Negative controls, `programs/check.py`, lines 52–68 and `README.md`, final paragraph.** For the four rows \(\{01\},\{02,13\},\{03,24\},\{34\}\), my calculation gave 20 vertices, 57 edges and clique number five. Dropping the four-point capacity test gave 20 vertices, 69 edges and clique number six. Thus both deliberately stronger local assertions fail. Neither clique count asserts global realizability. I also checked the stated six-arc \(\{[1:i:i^2]:i\in\mathbb F_5\}\cup\{[0:0:1]\}\) in the order-five plane and counted 3,100 six-arcs among all six-subsets of its 31 points.

**COMPUTED — CORRECT. Release consistency.** All nine manifest entries verified. I ran the three supplied Python programs sequentially with bytecode writing disabled. All exited successfully and their program output matched the three saved files. The independent checker also exited successfully. The environment denied the requested priority adjustment by `nice` and an attempted explicit data-limit setting. The final independent run took under two seconds and reported peak resident memory of 617,218,048 bytes.

**OPEN — What I did not check.** I did not run `run_checks.sh` itself because it creates a temporary directory inside the read-only release. I checked its digest and ran its verification steps separately. I did not test every supported Python or shell version, formally verify the programs, or measure peak memory separately for each supplied script. I checked the cited source statements and the relevant argument of Lemma 6.4. The DOI link on line 79 was inaccessible through the web tool, so I checked only the [indexed abstract of Liu’s paper](https://synapsesocial.com/papers/6acc77fdda8068d2261e80d4). I did not audit the search history, authorship or review-history statements, global realizability of the local cliques, or cases beyond the stated scope.
