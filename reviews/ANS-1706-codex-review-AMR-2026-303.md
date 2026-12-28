# Referee report on *Distance-two mutual visibility and domination in hypercubes*, an earlier draft

> *Editorial note (2026-12-28, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of version 1 of [AMR-2026-303](../papers/hypercube-visibility/paper.md) in a separate session of the same kind of system as the author. The reviewer independently reproduced the finite bounds and flagged the direction of the zero-change condition at total size 39. The revision allows ball–half overlaps in either search order and makes clear that at total size 39 the unrestricted zero-change bound applies to the size-20 side. The size-19 side needs the restriction to holes. Another separate OpenAI Codex session verified both repairs, independently reproduced all 21 small-cover decisions and checked the dimension-nine bounds using the published inputs. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The heading is moved above the verdict and standardized. The version reviewed is identified. The original verdict and line numbers refer to that text. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `4b8806c398aa998ca07b7e53142d2a7d8f1f6748dc6d4b1097db85c0f26622a1`.

CORRECT

I found no gap in the stated results. I independently reproduced the finite bounds, including the dimension-nine table, and reran all four supplied programs. Their outputs matched the saved logs. **One quantifier deserves clarification** in `paper.md`, lines 146 and 172. At total size 39, the unrestricted zero-change bound applies to the size-20 side. Applying it to the size-19 side as well would be false. The table and program use the correct orientation.

## Results

| Status | Verdict | Claim and manuscript lines |
|---|---|---|
| **PROVED** | **CORRECT** | The definition and Question 1 agree with the cited preprint. The block-cover formulation is exact. Lines 9–13, 31–43. |
| **PROVED** | **CORRECT** | For even \(n\ge2\), every cover satisfies \(2^n\le nb+8(n-1)t/n\). Both infinite families and the restriction on all optimal colorings at powers of two at least eight follow. Lines 15–21, 45–73. |
| **PROVED** | **CORRECT** | The separate hand proof excludes six blocks in dimension five. Lines 87–91. |
| **COMPUTED** | **CORRECT** | The values through dimension eight are \(1,2,2,4,7,12,16,32\). The exact optimal exception counts in dimensions five and six are \(\{0,1,3\}\) and \(\{0,4\}\). Lines 23, 75–104. |
| **PROVED** | **CORRECT** | The packing, replacement, nine-bit size bound and slicing arguments hold, including the cases of repeated centers, \(f=0\), and crossing changes. Lines 106–140, 160–185. |
| **COMPUTED** | **CORRECT** | Using the cited classification totals, all change frequencies, opposite-side counts, induced matching bounds and integer maxima agree with the manuscript. Lines 142–158, 172–176, 187–209. |
| **COMPUTED** | **CORRECT** | With the published domination lower bound, \(59\le\chi_9\le\gamma(Q_9)=62\). The stated exception intervals and the local deletion obstruction hold. Lines 23–29, 108–114, 211–213. |
| **OPEN** | **CORRECT** | This argument leaves the exact value of \(\chi_9\) and the universal equality unresolved. Lines 29 and 229. |

## 1. Source and block reduction

**PROVED — CORRECT, lines 9–13 and 31–43.** I read the definition, the hypercube discussion in §6, and §8, Question 1, in the specified version. The source requires a partition into sets in which each pair has a geodesic of length at most two with all internal vertices outside that set. It allows adjacent vertices in the same part. The displayed question uses ordinary domination and quantifies over all natural dimensions. The manuscript matches it. The source’s square alternative in Proposition 17 must be excluded for this coloring, as the manuscript does. [Babu et al., pp. 2–3, 14–15 and 18](https://arxiv.org/pdf/2510.10284v1)

For completeness, translate a nonempty class to contain \(0\). Every other support has size one or two. A singleton must belong to every two-element support, and any two two-element supports must intersect. These statements follow by taking symmetric differences and requiring distance at most two.

- With no two-element support, the class lies in \(B(0)\).
- With exactly one, say \(ij\), the presence of both \(i,j\) would put both internal vertices of the two geodesics from \(0\) to \(ij\) in the class. Otherwise a ball at the available singleton, or at either singleton if neither occurs, suffices.
- With two distinct supports \(ij,ik\), either all pairs contain \(i\), in which case \(B(i)\) works, or a pair missing \(i\) must be \(jk\). Any pair meeting all three is one of those three. No singleton belongs to all three. This gives exactly \(\{0,ij,ik,jk\}\).

A ball is valid because two distinct neighbors of its center can use the opposite corner of their square. A half is valid because its members are pairwise at distance two and their common neighbors have the opposite parity. No ball contains a half. After translation to the displayed half, a possible center must lie within one step of \(0\), and no singleton belongs to all three pairs. Every triple in the half does have a common neighbor, by translating one member to zero and using the intersection of the other two supports.

Visibility passes to subsets. Assigning vertices to containing blocks therefore gives a partition, and enlarging each ordinary class to a ball gives a cover. At optimum the exceptional classes are disjoint whole halves. Conversely, give disjoint specified halves priority in an optimal cover. Every other block has a private vertex, since otherwise removing it would give a smaller cover. The remaining classes are nonempty subsets of balls. This proves the exact exception-count interpretation, including the possibility that a ball center itself belongs to a designated half.

Each ball has \(n+1\) vertices, each half has four, and the two pairs in a half can each be covered by one ball. Thus
\[
2^n\le(n+1)b+4t,\qquad \chi_n\le\gamma(Q_n)\le b+2t.
\]

**COMPUTED — CORRECT, lines 33–37 and `programs/controls.py`.** I enumerated all feasible sets containing zero for \(1\le n\le6\), testing each pair by adjacency or a common neighbor outside the set. The numbers of maximal sets were \(1,3,5,9,16,27\), of which \(0,0,1,4,10,20\) escaped every ball. These agree with the supplied controls.

## 2. Even dimensions and the two families

**PROVED — CORRECT, lines 47–69.** Remove repeated centers and let \(D\) be the resulting set. Assign exactly the vertices missed by the balls to containing halves, once each. Write \(T_j\) for the assigned subsets, \(s_j=|T_j|\), \(T=\sum_j1_{T_j}\), and \(A\) for closed-ball summation. With \(N=2^n\), put
\[
E=A1_D+T-\mathbf1.
\]
Then \(E\ge0\), and \(E(y)>0\) implies \((A1_D)(y)\ge2\). Consequently
\[
\sum_{x\notin D}AE(x)
=\sum_y E(y)\bigl(n+1-(A1_D)(y)\bigr)
\le(n-1)\bigl((n+1)|D|+\textstyle\sum_j s_j-N\bigr).
\]
The assignment is essential for the implication about positive excess.

Distinct centers at distance one or two have exactly two common closed-ball vertices. Centers farther apart have none. The diagonal of \(A^2\) is \(n+1\), odd for even \(n\). Hence over \(\mathbb F_2\),
\[
AE=1_D+AT+\mathbf1.
\]
If \(w_j\) counts the odd entries of \(A1_{T_j}\), at least \(N-|D|-\sum_jw_j\) noncenters have positive \(AE\). Combining bounds gives
\[
nN\le n^2|D|+\sum_j\bigl((n-1)s_j+w_j\bigr).
\]
For a whole half, the eight vertices of its supporting cube have counts one or three. Each of the \(n-3\) other directions adds four distinct vertices of count one. This gives \(w_j=8+4(n-3)=4(n-1)\). For a trimmed half, \(s_j\le3\) gives a contribution at most \(2ns_j\le6n\le8(n-1)\) for even \(n\ge4\). There are no halves at \(n=2\). Restoring duplicate centers and dividing by \(n\) proves the claimed inequality.

**COMPUTED — CORRECT, lines 63–69.** I checked the intersection parity for every pair of centers and the odd-support count for every maximal half through zero in dimensions \(2,4,6\).

**PROVED — CORRECT, lines 15–21 and 71–73.** In length \(2^r-1\), the nonzero \(r\)-bit column labels include a basis. The resulting linear map has rank \(r\). Every nonzero syndrome is one column, so its kernel covers by one flip and has \(2^{n-r}\) members. The maximum block size is \(n+1\) for \(n\ge3\), giving the matching lower bound. For \(n=1\) the single ball covers everything.

In length \(2^r\), doubling the preceding kernel across the two layers gives \(2^{n-r}\) centers. For \(n\ge8\),
\[
n^2-8(n-1)=(n-4)^2-8>0.
\]
The even-dimensional bound gives \(N\le nk\), strictly if \(t>0\). Equality at the constructed size therefore forces every optimal partition to have zero exceptions. At \(n=2,4\) the ceilings of \(4/3\) and \(16/5\) suffice. The singleton \(Q_0\) also has both parameters one.

## 3. Dimensions five and six

### Hand argument

**PROVED — CORRECT, lines 87–91.** Append a bit to make each vertex even and each center odd. Original distances zero and one then correspond exactly to extended distance one between vertex and center. Each ball becomes the six even neighbors of an odd word. A coordinate side contains 16 even vertices. A center on that side contributes five incidences and a center across it contributes one.

Pad to six blocks if needed. The volume \(36-2t\ge32\) gives \(t\le2\).

- **One half.** A varying coordinate puts two half vertices on each side. Each side requires \(5+4a+2\ge16\), so each needs at least three centers, exceeding five.
- **Two halves.** Volume is exact. A slice gets \(4+4a\) ball incidences, and a varying half contributes two modulo four. Thus each coordinate varies in both halves or neither. The same three coordinates vary. Four disjoint balls require center distances at least four, so the six pair distances sum to at least 24. Each of six coordinates contributes at most four. Equality forces a \(2+2\) split throughout. Each side then receives 12 ball incidences, so the fixed triples of the halves are complementary. An odd center agreeing with a fixed triple in at least two places has an even neighbor in that half. With one disagreement, flip that fixed bit. With none, flip a varying bit. Avoiding both halves requires at least four disagreements in total, whereas complementary triples give exactly three.
- **Six balls.** If \(e\) pairs are at distance two, then \(60-2e\le\sum d\le54\), giving \(e\ge3\). Without a triple overlap these pairs waste at least six incidences. With one, translate the common vertex to zero. The three centers become distinct unit words, so their triple intersection has size one and each pair intersection has size two. Their waste is \(3\cdot2-1=5\), and further balls cannot decrease waste. Only four are available.

### Exhaustion and examples

**COMPUTED — CORRECT, lines 77–85 and 93–104, `programs/small.cpp` lines 18–117.** My independent program `direct.cpp` fixed only the first block. It used no second-half orbit reduction. For an uncovered set \(U\) and remaining budgets \(b,t\), it rejected negative slack or \(|U|<4t\). It removed any ball whose current overlap exceeded the slack. This is permanent because overlap can only increase and slack can only decrease. It also rejected states where \(b\) times the largest available ball gain plus \(4t\) was below \(|U|\).

I branched on a vertex with the fewest eligible blocks and forbade earlier ball choices in later branches at that vertex. Every completion has a first eligible covering ball in this order or uses a half there. A half must be wholly available because its four vertices can be reserved before any other assignments. These observations prove exhaustiveness by induction on the remaining budget. At a minimum-size cover, an early finish with unused balls would contradict minimality. Padding with balls handles all smaller budgets.

| \(n\) | \(k\) | Counts \(t\) tested | Feasible \(t\) |
|---:|---:|---|---|
| 5 | 6 | 0–2 | none |
| 5 | 7 | 0–5 | 0, 1, 3 |
| 6 | 11 | 0–4 | none |
| 6 | 12 | 0–6 | 0, 4 |

The volume bound gives precisely these test ranges. Independently generating all parity halves gave 80 and 320. For the first half \(\{0,3,5,6\}\), I applied all permutations within the first three and remaining coordinates and all translations by \(0,3,5,6\). This gave 9 and 18 disjoint second-half orbits. Conjugating translation by 3 by the first-coordinate permutations generates the other even translations on that triple. The supplied orbit generators are sufficient. Its 32-entry branching array also suffices since a vertex lies in at most \(7+\binom63=27\) blocks here.

I checked the following complete examples by taking the indicated halves first and assigning each remaining vertex to the first listed center at distance at most one. Integers are binary words padded on the left. Write \(A=\{0,3,5,6\}\).

| \(n\) | Centers in assignment order | Whole halves |
|---:|---|---|
| 5 | \(0,1,2,15,23,28,27\) | none |
| 5 | \(0,15,25,26,28,23\) | \(A\) |
| 5 | \(9,10,20,23\) | \(A,\{12,15,29,30\},\{17,18,24,27\}\) |
| 6 | \(0,1,2,15,28,23,57,58,59,39,44,52\) | none |
| 6 | \(49,23,28,26,41,15,36,34\) | \(A,\{56,59,61,62\},\{39,46,54,63\},\{1,8,16,25\}\) |

Each row covers the cube, each listed half escapes every ball, the halves are disjoint within the row, and each listed center receives vertices. The zero-exception examples give the domination upper bounds. Together with \(\chi_n\le\gamma(Q_n)\) and the negative searches, they prove both equalities and the exact spectra.

## 4. Dimension nine

### External inputs

**PROVED — CORRECT as cited, lines 108, 189 and 217–225.** The covering-radius-one problem is exactly ordinary domination because each selected binary word covers its closed radius-one ball. The abstract of Östergård and Blass explicitly settles \(K(9,1)=62\). The covering record identifies the lower bound separately, and Wu and Chen identify the same paper in reference 8. I used the published lower bound as a theorem. [Östergård and Blass](https://doi.org/10.1109/18.945268), [covering record](https://leapsinbounds.org/constants/covering-code-2-9-1/), [Wu and Chen](https://arxiv.org/pdf/2203.16901)

Kokkala and Östergård give the totals \(2041,33,2\) in §4.1 for even length-nine minimum-distance-four codes of sizes \(18,19,20\). Their equivalence uses coordinate permutations and even translations, exactly the group needed for the argument. Translating both sides by one odd word also permits normalization when the chosen first side is odd. [Kokkala and Östergård, pp. 3 and 7](https://arxiv.org/pdf/1607.01605)

### Packing and replacements

**PROVED — CORRECT, lines 116–128.** Extend each center to odd parity and each vertex to even parity in length ten. Distinct centers have intersecting balls precisely at distance two, in which case the intersection has size two. Take a maximum packing of \(a\) balls. Every other ball meets it, and one meeting at least two packed balls loses at least four distinct vertices.

For two replacements of the same partner, distance at least four would allow replacing that partner by both and increasing \(a\). At distance two, translate the partner to zero. The two replacements are intersecting two-subsets, say \(ij,ik\). Their common neighbors are \(i\) and \(ijk\). Only \(i\) belongs to the partner’s ball, and neither replacement meets any other packed ball. Hence their outside contributions intersect. This proves that a family with disjoint outside contributions uses distinct partners.

Chosen replacements for different partners cannot intersect inside the packing, since such a vertex would belong to both partners’ balls. They cannot intersect outside by construction. Each also avoids every other original packed ball. Thus every selection of one endpoint per pair works simultaneously. Maximality of the outside-disjoint family forces any further single-partner replacement to lose another vertex in addition to its two packed vertices. Therefore
\[
512\le10a+8f+7(b-a-f)+4t=7b+4t+3a+f.
\]
When \(f=0\), maximality excludes every single-partner replacement, giving \(512\le6b+4t+4a\). Removing repeated centers preserves coverage and decreases the left-hand quantity sought in the lower bound. The inequality for the reduced cover implies it for the original.

### Nine-bit codes and finite bounds

**PROVED — CORRECT, lines 132–140.** For each row use its nine signs and all 36 products of two different signs. The squared norm of the sum of these 45-vectors is nonnegative. For distance \(d\) the inner product is
\[
(9-2d)+\frac{(9-2d)^2-9}{2}.
\]
The diagonal is 45, and the off-diagonal values at \(4,6,8\) are \(-3,-3,13\). Two distance-eight partners of one word would differ in at most two coordinates. Distance-eight pairs therefore form a matching. The squared norm is at most
\[
48m-3m^2+32\lfloor m/2\rfloor.
\]
This is negative for \(m\ge22\). At \(m=21\) it is at most \(1008-1323+320=5\), yet each of the 45 coordinate sums is odd, giving at least 45. Thus \(m\le20\).

**COMPUTED — CORRECT, lines 142–158 and 187–209, `programs/nine.py` lines 19–193 and `programs/pairs.cpp`.** I used the manuscript’s three input seeds. My independent `audit.py` used all legal single-word substitutions at sizes 19 and 18, with the third seed included from the start at size 19. For every sorted root row I used the distance to each second word, its distance-four and distance-eight degrees, and the four intersection counts of the two words’ distance-four and distance-eight neighborhoods. Sorting the rows gives an isometry invariant. I checked parity and minimum distance for retained words. Starting with the two distinct size-20 signatures, the size-19 count went from 9 to 33 and the size-18 count from 376 to 2041.

Distinct signatures imply inequivalence. Reaching the published number of types proves that the selected codes represent every type even if the invariant alone has no general completeness theorem. The manuscript’s own invariant also works. In its size-18 signature every digit counts at most 18 words, so base 32 has no carries. The supplied generation reproduced \(8,15,24,30,32\), then 33 with the last seed, and \(376,2041\) for size 18.

For a possible new word \(y\), exactly one original word \(x\) must be at distance two. All other originals are then at distance at least four by parity. Two alternatives can be chosen together exactly when their originals differ and their new words are at distance at least four. Pairwise compatibility suffices because every failure of minimum distance has two endpoints. I maximized these families by enumerating cliques, with a cardinality bound for the change search. The unrestricted frequencies, indexed from zero, were

| Size | \(F=0\) | 1 | 2 | 3 | 4 | 5 | 6 |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 18 | 1 | 0 | 21 | 150 | 632 | 797 | 440 |
| 19 | 2 | 3 | 5 | 23 | 0 | 0 | 0 |
| 20 | 1 | 1 | 0 | 0 | 0 | 0 | 0 |

I formed the opposite space by directly testing all 256 odd words against the first side. I enumerated its distance-four subsets by including or excluding a vertex of maximum remaining conflict degree. Including it removes every incompatible word. A partition into pairwise conflicting groups bounds how many more words can be taken. The two branches are disjoint and exhaustive, and the group bound is valid because at most one member per group can be chosen.

For each first-side representative I counted every opposite set individually. The entries below count \(F_H=0,1,\ldots\) in order.

| First size | Opposite size | Independent counts |
|---:|---:|---|
| 19 | 18 | 325, 952, 215 |
| 19 | 19 | 52, 44 |
| 20 | 16 | 999, 2004, 6556, 3584, 764 |
| 20 | 17 | 324, 864, 688 |
| 20 | 18 | 122, 104 |
| 20 | 19 | 20 |
| 20 | 20 | 1 |

In both size-20 cases the hole set has \(256-9\cdot20=76\) words, since no odd neighbor can be shared. The distance-two graphs had 480 and 432 edges, respectively, in seed order \(X,Y\). I made each edge a vertex of a new graph and joined two edges precisely when all four cross-distances were at least four. A clique is exactly an induced matching in the original graph. I used a greedy coloring of the remaining graph to bound clique size, branching over successive prefixes in reverse color order. A clique uses at most one vertex of each color. Both maxima were 10. This independently checks the supplied endpoint-deletion recursion, which splits on leaving a pivot unused or matching it with each available neighbor and then removes both closed neighborhoods.

A compatible \(20+20\) pair was obtained with the paper’s seed \(Y\) and the opposite set
\[
\{22,44,64,122,138,157,179,199,233,244,273,290,319,331,348,357,388,440,466,494\}.
\]
Appending opposite last bits gives 40 words at mutual distance at least four. Every coordinate must split them \(20+20\), by the nine-bit upper bound on both slices. An independent change crossing any coordinate would allow 21 on one side. Every distance-two change crosses two coordinates, so none is possible.

### Slicing and the last integer test

**PROVED — CORRECT, lines 160–172.** Suppose \(k\le61\) and \(7b+4t\le395\). If \(b\ge55\), the only possibilities are \(b=55,t\le2\) or \(b=56,t=0\). Both violate \(b+2t\ge62\). Thus \(b\le54\), and
\[
117\le3a+f\le2a+b\le2a+54
\]
implies \(a\ge32\).

At any coordinate, each crossing pair has one endpoint on either side. Independent selection gives every split \((u+j,v+h-j)\) for \(0\le j\le h\). Within each side puncturing preserves distance, and across sides it reduces distance by one. The changes that stay on one side therefore remain available on that side for every fixed choice of crossing endpoints, and their alternatives avoid the opposite side’s distance-one neighborhoods. The bounds \(u+h\le20\) and \(v+h\le20\) give \(a+h\le40\). They need not occur simultaneously. Finally, summing \(h\) over the ten coordinates gives \(2f\).

**COMPUTED — CORRECT, lines 172–176 and `programs/nine.py` lines 198–235.** I independently looped over \(0\le u,v\le20\), set \(h=a-u-v\), and rejected inadmissible values. For each split I computed the upper limits on the two internal change counts in both applicable orientations. I took each side’s minimum over all splits, starting with capacities \(u,v\). If the resulting limits are \(P,Q\), nonnegative integers \(p,q\) with \(p+q=f-h\) exist exactly when \(P+Q\ge f-h\). This eliminates the explicit loop over \(p\). I then tested whether \(f/5\) lies between the extreme retained crossing counts.

| \(a\) | 32 | 33 | 34 | 35 | 36 | 37 | 38 | 39 | 40 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Largest surviving \(f\) | 20 | 15 | 14 | 10 | 8 | 5 | 2 | 0 | 0 |
| \(3a+f\) at that maximum | 116 | 114 | 116 | 115 | 116 | 116 | 116 | 117 | 120 |

The min–max test is necessary, which suffices for exclusion. For \(a\le38\) the table contradicts \(3a+f\ge117\). For \(a=39,40\), the stronger zero-change bound gives
\[
512\le6b+4t+4a
=\tfrac23(7b+4t)+\tfrac43k+4a
\le\frac{790+244}{3}+160=\frac{1514}{3}<512.
\]
This proves \(7b+4t\ge396\) under the stated hypothesis.

**PROVED — CORRECT, lines 23–29 and 108–114.** Since \(k+t=b+2t\ge62\),
\[
7k-3t\ge396,\qquad 10k\ge396+3\cdot62=582.
\]
Thus \(k\ge59\) whenever \(k\le61\), and larger \(k\) already satisfy the lower bound. The integer interval
\[
62-k\le t\le\left\lfloor(7k-396)/3\right\rfloor
\]
gives \([3,5],[2,8],[1,10]\) for \(59,60,61\). These are necessary conditions. The manuscript makes no existence assertion for those three sizes.

### Covering certificate and local obstruction

**COMPUTED — CORRECT, lines 108 and 211–213.** I read the binary witness, converted it most significant bit first, and compared its sorted list with `programs/controls.py`. The 62 distinct centers agree. I tested every one of the 512 vertices against the following centers. [Binary covering certificate](https://github.com/daniel-munro/leaps-in-bounds/blob/main/certificates/covering-code/covering-code-2-9-1-upper-62.yml)

```text
8 18 21 31 38 43 45 57 71 73 92 96 115 124 126
129 142 157 161 180 183 186 194 196 208 214 219 232 239 245
259 260 285 297 303 304 310 315 330 334 337 343 346 357 362
380 391 395 403 408 414 418 428 437 448 461 468 483 486 498
505 511
```

Every vertex was covered. Counting vertices with covering multiplicity one in each ball gave 40 balls with six, 14 with eight, and eight with ten. The private set of center 8 was exactly \(\{0,8,10,12,24,40,136,264\}\).

**PROVED — CORRECT, line 213.** Private sets belonging to different original centers are disjoint. Removing \(r\) centers exposes at least \(6r\) vertices, including all their original private vertices. To finish with at most 61 blocks requires \(r\ge u+t+1\). Hence
\[
6(u+t+1)\le6r\le10u+4t,
\]
which gives \(2u\ge t+3\). This rules out adding only halves after deletions from this certificate.

## What failed and what to clarify

**PROVED — CORRECT in the stated table scope, lines 146–158 and 172.** The sentence “At totals 39 and 40 the first side also has \(F(S)=0\)” depends on the preceding restriction to the displayed rows. At total 39 the table contains \((20,19)\). The phrase “in both orders” at line 172 could encourage applying the same unrestricted bound to a first side of size 19. That extension fails.

**COMPUTED — WRONG for the reversed unrestricted assertion only.** Here is a complete counterexample to that stronger reading. Take
\[
\begin{aligned}
S={}&\{3,269,282,308,57,326,85,360,111,371,144,407,165,427,190,449,204,219,226\},\\
R={}&\{319,22,44,64,122,138,157,179,199,233,244,273,290,331,348,357,388,440,466,494\}.
\end{aligned}
\]
All words in \(S\) are even and all in \(R\) odd. The minimum distances within the two sets are both four, and the minimum cross-distance is three. Replacing \(308\) by \(500\) changes two bits and preserves minimum distance four within \(S\). Indeed \(308\oplus500=192\), and the only member of \(S\) within distance two of \(500\) is \(308\). Thus \(F(S)\ge1\). But \(500\oplus244=256\), so the change conflicts with \(244\in R\). It is unavailable with \(R\) fixed.

The supplied program applies its unrestricted zero test to the size-20 first side and the restricted zero test to its opposite side at total 39 (`nine.py` lines 170–187 and 200–225). Thus the proof survives. I suggest replacing the sentence with “For the rows \((20,19)\) and \((20,20)\), the size-20 first side also satisfies \(F(S)=0\).” At line 172, specify that each test applies whenever the ordered pair belongs to its stated domain.

**COMPUTED — CORRECT, release reproducibility.** I verified all 11 entries of `SHA256SUMS`. I ran the four supplied programs individually with assertions enabled, passing the newly generated hole data to `pairs.cpp`. All four exited successfully and their standard outputs matched the corresponding saved files exactly. My independent computations used `direct.cpp`, `audit.py`, `control.py` and direct definition checks in the working folder. The system denied the attempt to lower scheduling priority for `direct.cpp` with `nice`. The executable completed in the same invocation. An initial independent check also used only two translations without closing them under conjugation, which overcounted second-half orbits. Including all four generated translations recovered 9 and 18. The independent small-cover decisions used no second-half symmetry.

## What I did not check

- **OPEN.** I did not resolve the universal question or determine which, if any, of 59, 60 and 61 occur in dimension nine.
- **PROVED using published inputs.** I verified the source statements for the nine-dimensional domination value and the three classification totals. I did not reproduce the original lower-bound computation of Östergård and Blass or the original classification by Kokkala and Östergård. I could verify the former through its abstract and supporting records. I did not inspect its full proof or independently read the numerical cells of Wu and Chen’s Table 1.
- **COMPUTED.** I ran the four programs separately and checked the manifest and logs. I did not invoke `run_checks.sh` in the read-only release directory because it creates temporary files there. I did not test other compiler or interpreter versions.
- **OPEN.** I did not check the journal version of the question, the historical search account at lines 217–219, or whether later work resolves the remaining cases.
