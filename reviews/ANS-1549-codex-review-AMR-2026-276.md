# Independent referee report — Seven unequal boxes in cubes of side 5, 6 and 7, version 1

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on version 1 of [AMR-2026-276](../papers/seven-unequal-boxes/paper.md) in a separate session of the same kind of system as the author. The reviewer confirmed the minima and equality cases and independently reproduced the tiling counts. No repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The heading is moved above the verdict or supplied where absent. The version reviewed is identified. The original verdict and line numbers refer to that text. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `958c26692e0ec39a2d6b1c58fc1297e9a713e63ad201f4a25d2cac3d189211f2`.

CORRECT

**PROVED — CORRECT.** The theorem in `paper.md:13–21` holds for arbitrary partitions. Every minimizer has the stated large block, and the seven unordered dimension triples are forced. The proof excludes ties outside the unit-layer construction.

**COMPUTED — CORRECT.** Independent enumeration reproduced every count in `paper.md:109–117`, including the counts of dimension sets that do not tile. Both supplied programs reproduced their saved outputs byte for byte.

| Cube side \(n\) | Minimum square wall \(W^*(n,6)\) | Minimum interface \(I\) | Minimum surface \(T(n,7)\) | Optimal square tilings | Optimal cube partitions |
|---:|---:|---:|---:|---:|---:|
| 5 | 14 | 39 | 228 | 136 | 816 |
| 6 | 15 | 51 | 318 | 160 | 960 |
| 7 | 16 | 65 | 424 | 160 | 960 |

The first three result columns are **PROVED**. The last two are **COMPUTED**, with positions and axes fixed and boxes unlabelled.

## 1. Source and scope

**PROVED — CORRECT, `paper.md:9–21, 123`.** The quotation agrees with §9, p. 11, immediately after Remark 22. The source distinguishes the result of guillotine dynamic programming from optimality over arbitrary partitions. Its definition in §1 uses integer side lengths, axis alignment, pairwise distinct sorted triples and the sum of all box surfaces. The manuscript addresses exactly those partitions. Each exterior patch contributes once and each internal patch twice, giving \(6n^2+2I\). [Lago Gómez, §§1 and 9](https://arxiv.org/pdf/2607.15894v1#page=11)

The source’s Theorem 3 requires \(4\le k\le n+2\), existence of the square tiling and \(W^*(n,k-1)\le 2n+k-4\). For \(k=7\) the size condition holds even at \(n=5\). The wall bound fails there by one, holds with equality at \(n=6\), and has slack one at \(n=7\). Remark 16 explicitly reports \(W^*(5,6)=14\) and \(I(5,7)=39\) by enumeration. Proposition 19 covers \(8\le n\le14\), and Theorem 21 starts at \(5\cdot6/2=15\). The manuscript accurately describes these distinctions. [Theorem 3](https://arxiv.org/pdf/2607.15894v1#page=2) · [Remark 16](https://arxiv.org/pdf/2607.15894v1#page=9) · [Proposition 19](https://arxiv.org/pdf/2607.15894v1#page=10) · [Theorem 21](https://arxiv.org/pdf/2607.15894v1#page=11)

**COMPUTED — CORRECT, `paper.md:124`, OEIS terms.** With offset 3 and descending antidiagonals beginning at \(n=3,k=1\), the entries for \((5,7),(6,7),(7,7)\) have indices \(48,59,71\). The displayed list ends at index 57 if read through the linked table’s stated endpoint, but the main sequence line includes 318. More precisely, counting the displayed terms directly gives \(45+3=48\) for 228 and \(55+4=59\) for 318 **if the initial index were 1**. With the actual offset 3, these indices are **50 and 61** under that calculation. The correct indexing is derived below. [OEIS A393267](https://oeis.org/A393267)

For fixed \(n+k=s\), the diagonal has \(s-3\) terms starting at \(n=3\). Before it there are \((s-4)(s-3)/2\) terms. Thus the index is
\[
3+\frac{(s-4)(s-3)}2+(n-3).
\]
This gives **41, 51 and 62** for the three positions. The first two contain 228 and 318, and the third lies beyond the displayed data. These are the indices used for the verdict.

## 2. Constructions and the square minimum

**PROVED — CORRECT, `paper.md:23–46`.** Here are the complete layers, with a single box occupying \(1\le z\le n\) in each cube. Each letter in the bottom layer denotes one box of height 1.

```text
5           6           7
AAABB       AAAABB      AAAAAAA
AAABB       AAAABB      AAAAAAA
AAABB       AAAACC      AAAAAAA
DDDEE       AAAACC      AAAAAAA
FCCEE       AAAACC      AAAAAAA
            FFFDEE      BBCDDDD
                        BBEEFFF
```

Writing \(ab\) for the unordered pair \((a,b)\), direct measurement gives the following.

| \(n\) | A through F | Sum of areas | Sum of semiperimeters |
|---:|---|---:|---:|
| 5 | 33, 23, 12, 13, 22, 11 | \(9+6+2+3+4+1=25\) | 24 |
| 6 | 45, 22, 23, 11, 12, 13 | \(20+4+6+1+2+3=36\) | 27 |
| 7 | 57, 22, 11, 14, 12, 13 | \(35+4+1+4+2+3=49\) | 30 |

Each letter occupies its entire rectangle. Appending one 1 to each pair is injective on multisets, and the seventh triple \((n-1,n,n)\) has no 1. Summing perimeters gives \(2\sum s_i=4n+2W\). The block contributes a full interface \(n^2\), and the unit layer contributes \(W\). These examples attain all three claimed values.

**PROVED — CORRECT, `paper.md:50–66`.** Through the interior of any chosen box, take a line along one axis avoiding all face coordinates in the transverse directions. Its successive intervals have integer lengths, starting at coordinate zero. Both endpoints of the chosen interval are integers. Repeating for every box and axis proves the grid assertion, including in two dimensions.

In nondecreasing order the six semiperimeters dominate \((2,3,4,4,5,5)\), since sums 2, 3 and 4 supply only one, one and two distinct unordered pairs. For \(f(s)=\lfloor s^2/4\rfloor\), the maximum area at sum \(s\), moving a unit from \(u\) to \(v\ge u\) changes the bound by
\[
\lfloor(v+1)/2\rfloor-\lfloor u/2\rfloor\ge0.
\]
If \(W\le n+8\), the budget is \(3n+8\). The first five minima sum to 18. Concentrating the balance in the sixth gives at most \(17+f(3n-10)\), respectively \(23,33,47\). Each is too small.

**PROVED — CORRECT, `paper.md:68–77`.** At equality the budget is \(3n+9\), so \(p=s_6\le P=3n-9\). At side 5, \(p\le5\) bounds the area by 23 using the coordinatewise minima and the cap.

For sides 6 and 7 suppose \(p\le C=P-2\). The first four minima total 13, leaving \(3n-4\) for the last two. This is respectively 14 and 17, with caps 7 and 10. Thus the last two have enough combined capacity to receive all excess from the first four. Each recipient starts at least as large as every donor. After filling the sixth as far as possible, the fifth can supply any remaining deficit to the cap because \(3n-4\ge C\). This yields \((2,3,4,4,7,7)\) and \((2,3,4,4,7,10)\), with bounds 35 and 48. The transfers are valid even if intermediate lists do not describe tiles.

If \(p=P-1\), the first five sum to 19. Raising the first minimum would duplicate sum 3, raising the second would require three pairs of sum 4, and raising one of the two 4s gives the same sorted list. The only possibilities are therefore

- \((2,3,4,4,6)\), with area at most \(1+2+3+4+9=19\).
- \((2,3,4,5,5)\), with area at most \(1+2+4+4+6=17\).

The last area is at most 16 or 30. At side 6 even \(19+16<36\). At side 7 equality forces \(3\times3\) and \(5\times6\). On each axis the lengths sum to at least 8, forcing interior overlap.

Consequently \(p=P\). The first five pairs are \(11,12,13,22\) and either \(14\) or \(23\). Their areas total 14 or 16. For side 5 the possible products at sum 6 are \(5,8,9\), of which only 9 works. For side 6 the products at sum 9 with sides at most 6 are \(18,20\), of which only 20 works. For side 7 the products at sum 12 with sides at most 7 are \(35,36\), of which only 35 works. This forces precisely the three rows above.

## 3. Exclusion of other cube minimizers

**PROVED — CORRECT, `paper.md:81–83`.** With seven boxes a box spanning two directions has an internal end face covering a whole cross-section. In the absence of a fault plane, each box therefore spans at most one direction. A unit column without a transverse interface belongs to a single spanning box. A spanning box accounts for its volume divided by \(n\) such columns, so at most \(n^2\) of the \(3n^2\) columns are exceptions. Each transverse unit interface belongs to exactly one column in its normal direction. Thus \(I\ge2n^2\), with excess \(n^2-n-9\ge11\) above the target.

**PROVED — CORRECT, `paper.md:85–93`.** On either side of a full square cut the edge-connected unit cells induce a connected rectangle adjacency graph. With \(h\) rectangles this costs at least \(h-1\) unit edges. Adding the cut gives \(n+j-2\). Without a cut, a spanning rectangle would force one, so rows and columns together give \(2n\ge n+j-2\) for \(j\le6,\ n\ge5\).

A full base cut in a slab costs \(n^2\). Otherwise each layer has at least two rectangles, since a full-base box in a subdivided slab would have an internal end face. Each box appears at least once. Summing layer walls counts the parallel interfaces exactly and gives at least \(b(n-2)+j\). This is at least \(n\) for \(b\ge1,\ j\ge2\), and at least \(3n\) for \(b\ge3,\ j=6\). The full-cut alternative also satisfies both conclusions. Here \(3n-(n+9)\ge1\).

**PROVED — CORRECT, `paper.md:95–101`.** In thickness two, the \(r\) spanning boxes occur twice and the other \(6-r\) once. The layer walls cost at least \(2(n-2)+6+r\). The uncovered area of the spanning footprints is exactly the middle interface \(q\). A full cut already costs \(n^2>n+9\). Otherwise \(r\ge1\).

- If \(q=0\), every box spans, so \(r=6\).
- If \(r=1\), at least one footprint dimension is at most \(n-1\), giving \(q\ge n\).
- If \(q=1\), the two nonspanning boxes covering that position must both be unit cubes. This contradicts distinctness.
- Every remaining possibility has \(r,q\ge2\).

Thus the cost is at least \(2n+2+r+q\ge2n+6\), strictly above \(n+9\) even at \(n=5\).

**PROVED — CORRECT, `paper.md:103` and theorem at lines 15–21.** A fault plane costs \(n^2\). If both sides are subdivided, their piece counts lie between 2 and 5, and one thickness is at least 3. Their combined additional cost is at least \(3(n-2)+2+n=4n-4\), exceeding \(n+9\) by \(3n-13\ge2\). A full base cut in the thicker side costs at least as much as its required bound. If one side is a single box, the six-box side can compete only at thickness one. Deleting one occurrence of 1 recovers six distinct unordered pairs, even when a box has several unit sides. The square proof now forces the minimum and all seven types. This argument applies to every minimizer and requires no recursive cutting assumption.

## 4. Independent enumeration and release checks

**COMPUTED — CORRECT, `paper.md:105–117`, `programs/cube.py:7–94`, `output/cube.txt:1–8`.** I wrote separate programs using a split enumeration of dimension sets and a placement count in decreasing volume order.

For dimension \(d=2,3\), I generated all nondecreasing \(d\)-tuples from \(1,\ldots,n\). I split an ordered set of types into its first three and remaining three or four, ordered by volume and then lexicographically. I joined halves by complementary volume, requiring the last prefix type to precede the first suffix type. Every set has one such split. The budgets were \(3n+9\) for the square semiperimeter sum and \(4n^2+n+9\) for half the cube surface.

For each type and each of its lengths \(t\), a generic line along that side must have residual length \(n-t\) expressible by taking at most one length from each other type. I checked this by subset sums, allowing every other type to be skipped. I also tested all pairs for shortest sides summing to more than \(n\). For survivors I tried all translations of all distinct orientations, propagating counts by occupied-cell mask. Every placement sequence has a fixed type order. Disjoint placements of the full volume cover the region, and adding multiplicities when masks coincide preserves the number of partitions.

| \(n\) | Cube sets below / at cap | Cube sets surviving both tests | Cube tilings below / at cap | Square sets below / at cap | Square tilings at cap |
|---:|---:|---:|---:|---:|---:|
| 5 | 1 / 2 | 1 | 0 / 816 | 0 / 1 | 136 |
| 6 | 59 / 28 | 1 | 0 / 960 | 0 / 1 | 160 |
| 7 | 843 / 237 | 2 | 0 / 960 | 0 / 2 | 160 |

The extra surviving side-7 cube set was
\[
(1,1,1),(1,1,2),(1,1,3),(1,2,2),(1,3,3),(1,5,6),(6,7,7).
\]
It gave zero placements. Its large block forces a unit layer, where the \(3\times3\) and \(5\times6\) rectangles overlap. This independently tests the exceptional equality branch. The six choices of the residual face multiply the square counts by six, since the large block is unique. For the side-3 calibration the only types are \((1,3,3),(2,3,3)\), with three axes and two orders, giving six partitions of surface \(30+42=72\).

**PROVED — CORRECT, `programs/cube.py:7–37, 40–71, 74–94`.** The suffix table starts with zero cost only for zero volume and zero boxes. The recurrence takes the minimum over skipping and including the current type, both from the next suffix. Positive costs and volumes justify truncation. The recursive generator branches on both choices and prunes only when the suffix minimum exceeds the remaining budget. The last-type pair test is necessary whenever it rejects. For the first empty voxel, extending toward a smaller coordinate on any axis would occupy an earlier filled voxel. Thus the anchor is forced. Distinct permutations and removal of the chosen type give one path per partition. The program’s two-or-more-box domain covers every call in the release.

**PROVED and COMPUTED — CORRECT, `paper.md:119`, `programs/witness.py:6–53`, `output/witness.txt:1–3`.** The ownership grid covers the cube exactly once. Each group is contained in its bounding box, so equality of cardinality and bounding volume proves rectangularity. Different labels across an interface contribute twice, and exterior faces contribute once. For each side, lowering the cap by two rejects the witness. The replacement first row has four unit labels followed by \(n-4\) cells of a fifth label, giving repeated unit cubes. Changing the first A to B leaves A with a missing corner and its original bounding box. Merging F into E removes a required label. All four controls returned the stated reasons at all three sizes.

**COMPUTED — CORRECT, `README.md:3–7`, `run_checks.sh:1–11`, `SHA256SUMS:1–7`.** All seven digests matched. I ran both supplied Python programs sequentially with bytecode disabled and compared their outputs byte for byte with the saved files. Both matched.

## 5. What failed and what I did not check

**OPEN — Source access, `paper.md:124, 126`.** The linked jOEIS sequence and packing files were inaccessible through the web tool. I could not verify their implementation description. This affects only the bibliographic discussion. I did not independently reconstruct the authors’ search history.

**OPEN — Unchecked scope.** I did not rerun the source’s guillotine dynamic program, jOEIS, or the source’s enumerations outside the three requested sizes. I did not execute the shell wrapper in the read-only release directory because it creates temporary files there. I checked its contents, verified the digests separately and ran both programs with output confined to the working folder. I did not verify the report’s commissioning or human-review history.
