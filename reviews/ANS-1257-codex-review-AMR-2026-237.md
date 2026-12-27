# Independent review of *Total acquisition on king strips of height nine and applications to exceptional squares*

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on the draft before the attribution changes to [AMR-2026-237](../papers/king-strips-height-nine/paper.md) in a separate session of the same kind of system as the author. The reviewer found the proof correct and independently verified the certificates and cuts. A further separate OpenAI Codex session supplied the six deductions from earlier certificates. The publication check verified their coverage and stack totals. The full revision, including the new attribution and cuts, was not reviewed again. The reviewer’s own verification programs are not included. The new heading replaces the original draft heading “Nine exceptional king squares and total acquisition on strips of height nine”. This editorial note and a final newline are added. Progress lines are dropped and local paths and request numbers are neutralized where present. Line references and verdicts refer to the text reviewed. SHA-256 of the original report: `d90a0d98bbe0988260f7a094647a8d895b563750f283f42cd4ce9b29051eb51f`.

CORRECT

**PROVED — CORRECT.** The nine square values, the \(102\times121\) value, the formula for every integer \(b\ge8\), and the bounds for \(K_{21}\) follow from the arguments, the five certificates, and the cited results of [Hocquard, arXiv:2612.32412v3](https://arxiv.org/pdf/2612.32412v3). I found no missing case or incorrect numerical claim. Line references below refer to version 1 of `paper.md` unless a program is named.

**COMPUTED — CORRECT.** I independently replayed all five certificates, evaluated the depth bounds, checked the cuts cell by cell on all ten theorem boards and all 142 strip lengths from 8 through 149, and reproduced the four saved logs. The release check passed all 16 manifest entries. I found one limitation in the standalone path checker, described below. It does not affect the supplied certificates.

**OPEN.** The review leaves \(a_t(K_{21})\) at seven or eight. The paper gives a partial answer to item 10. Its remaining cases are listed correctly.

## 1. Source, definitions, and scope

**PROVED — CORRECT, lines 5–34, 99, 117–125, 155–163.** I read the relevant passages in the local full-text copy of [Hocquard, version 3](https://arxiv.org/pdf/2612.32412v3), including §§1.1–1.2, Theorems 4.2, 4.14, 4.15, 4.23 and 4.30, Table 8, Lemmas 4.5 and 4.31, §4.8.3, Question 4.36, the discussion of Figure 71, and Chapter 9, item 10.

The source uses the ordinary strong product of two paths, whole-stack moves onto a positive stack of at least the moving weight, and minimum terminal support. These agree with line 34. Each move empties one cell permanently, so a play reaching \(k\) stacks can be continued to a terminal play with at most \(k\). This justifies every use of separate pieces, including pieces whose final roots might be adjacent across a cut.

Item 10 on p. 129 asks for the 24 square values and the least \(s\) giving equality **for all \(a,b\ge s\)**. I suggest replacing “above which” in line 9 with “such that both sides are at least \(s\)” to preserve the inclusive endpoint explicitly. The theorem uses the correct inclusive endpoint \(b=8\).

Theorem 4.23 lists precisely the nine square sizes in lines 15–23 together with the fifteen in line 155. Theorem 4.30 lists \(102\times121\) and the four other pairs in line 155, up to transposition. Question 4.36 on p. 59 asks about both sets. Figure 71 treats the torus \(K_T(9,22)\), so the ordinary-board certificate needs its own boundary check. The paper supplies one.

## 2. The 66-token cap

**PROVED — CORRECT, lines 38–47.** A cell can send its stack at most once. Along parent edges the sending times strictly increase until a surviving root is reached. Hence there are no directed cycles, and the stack sent by a vertex has the size of its subtree. If masses \(x>y\) arrive consecutively and \(x\) fits into the current mass \(m\), then \(y\le m\) and \(x\le m+y\). Swapping them leaves the mass after both arrivals unchanged. Sorting is therefore valid at every vertex.

For \(d\ge1,\ n\ge2\), remove the last incoming subtree of size \(j\). The receiving part has size \(n-j\ge j\). Depths there are unchanged, and depths in the incoming part increase by one on attachment. This proves the lower bound
\[
C_d(n)=\min_{1\le j\le\lfloor n/2\rfloor}
       \bigl(C_d(n-j)+C_{d-1}(j)\bigr),
\qquad C_0(n)=C_d(1)=1.
\]

For monotonicity, take a minimizing pair \((u,v)\) with \(u\ge v\ge1\). If \(u>v\), replace it by \((u-1,v)\). If \(u=v>1\), use \((u,v-1)\). Each is a valid split for \(n-1\) and has cost at most the original by induction. For \(n=2\) the assertion follows directly. At depth one, each absorption at most doubles the root mass, so at least \(\lceil\log_2 n\rceil\) children are needed. Repeatedly taking \(j=\lfloor n/2\rfloor\) reduces the receiving part to one in exactly that many steps.

**COMPUTED — CORRECT, lines 49–59 and 95, `programs/bounds.py` lines 6–27.** I evaluated the recurrence and separately enumerated sorted lists of root children, starting at mass one, allowing each next size between the preceding size and the current mass, with at most eight children. The latter calculation minimizes one plus the sum of the depth-\((d-1)\) costs of the children. Both gave the following values.

| \(n\) | \(C_2(n)\) | All \(j\) with \(C_2(n-j)+C_1(j)\le25\) |
|---:|---:|---|
| 67 | 25 | 1, 2, 3, 4, 31, 32, 33 |
| 68 | 25 | 4, 32, 34 |
| 69 | 26 | None |

| \(j\) | \(C_1(j)\) | \(C_2(j)\) | Difference |
|---:|---:|---:|---:|
| 31 | 6 | 16 | 10 |
| 32 | 6 | 16 | 10 |
| 33 | 7 | 17 | 10 |
| 34 | 7 | 18 | 11 |

I also obtained \(C_2(41)=21\) and \(C_3(45)=37\). As an additional finite comparison, the recurrence agreed with the count of integers in \([0,n)\) having at most \(d\) binary ones for \(1\le n\le199,\ 0\le d\le8\).

**PROVED — CORRECT, lines 57–63.** Depth at most two requires Chebyshev distance at most two, so monotonicity and \(C_2(69)=26\) exclude every size at least 69. For size 67 or 68 the 25 shallow vertices exhaust the entire radius-two square. If the root children have sizes \(s_i\), the number of shallow vertices is at least
\[
1+\sum_i C_1(s_i)\ \ge\ C_2(n)=25.
\]
The second inequality follows by successively removing the last child. Thus equality holds throughout, and every child has exactly \(C_1(s_i)-1\) children. This supplies the equality needed when subtracting \(C_1\) from \(C_2\) later.

The root has seven or eight children. Its largest child brings at least \(\lceil66/8\rceil=9\) tokens. Putting it last in sorted order makes the table applicable, forcing its size into \(\{31,32,33,34\}\). It needs at least five children. An orthogonal neighbour has only three adjacent cells at radius two and at most one available neighbour of the root, so it cannot be this child.

By symmetry the large diagonal child is at \((1,1)\). Its children lie in \([0,2]^2\) or at the spare neighbour of the root. A spare neighbour cannot have a child outside the radius-two square. All grandchildren of the diagonal child are at root depth three and must be outside that square. From the five possible radius-two cells they can reach only
\[
\{(3,i),(i,3):-1\le i\le3\},
\]
of cardinality \(5+5-1=9\). The table forces at least ten distinct grandchildren. This contradiction proves the cap, hence \(a_t(K_{a,b})\ge\lceil ab/66\rceil\).

## 3. Certificates and the first square

**PROVED — CORRECT, lines 67–85.** In an acyclic in-bounds parent map ending at roots, the paths containing a vertex start precisely at its descendants, including itself. Their count is its subtree mass. After the first \(j-1\) child transfers the parent has \(1+\sum_{i<j}s_i\) tokens. The displayed inequality therefore permits transfer \(j\). Induction on subtree size constructs the play. Rotating both endpoints by \((r,c)\mapsto(c,27-r)\) rotates the displacement as stated and covers the four disjoint quadrants. Crossing a quadrant cut is legal.

**COMPUTED — CORRECT, lines 85–95, `programs/replay.py` lines 12–99 and `programs/paths.py` lines 6–48.** My independent checker rotated source and destination coordinates together, checked the exact rectangular domain, and initialized every cell to one. At each step I selected a largest currently legal sender among cells with no outstanding incoming arrows. I transferred its actual mass and removed its outgoing arrow. I required all arrows to be consumed, total mass to be conserved, and all surviving cells to be pairwise nonadjacent. This gave the following complete results.

| Board | Moves | Final masses in increasing order |
|---|---:|---|
| \(9\times21\) | 186 | 60, 64, 65 |
| \(9\times22\) | 195 | 66, 66, 66 |
| \(9\times29\) | 257 | 64, 65, 66, 66 |
| \(21\times21\) | 433 | 47, 51, 52, 52, 56, 56, 63, 64 |
| \(28\times28\) | 772 | 64, 64, 64, 64, 66, 66, 66, 66, 66, 66, 66, 66 |

For example, the ordinary \(9\times22\) roots in zero-based row-column coordinates were \((3,4),(4,18),(5,11)\), each of mass 66. Every transfer stayed on the rectangle.

**PROVED — CORRECT, lines 32 and 95.** Since \(726<784\le792\), the 28 square requires exactly 12 stacks. On the 21 square, \(396<441\) excludes six, and the certificate gives eight. With seven stacks the deficit would be \(462-441=21\), so even the smallest stack would have at least 45 tokens. A root at distance zero or one from a side has at most \(4\cdot5=20\) cells in radius two, below \(C_2(45)\ge C_2(41)=21\). At distance two from both incident sides of a corner it has at most \(6^2=36\) in radius three, below \(C_3(45)=37\). These exclusions establish the stated necessary conditions.

## 4. Height-nine strips

**PROVED — CORRECT, lines 99–113.** Theorem 4.14 supplies \(4\times8,5\times8,6\times9\) in one stack each. Theorem 4.15 and Table 8 supply lengths \(9,10,11,13,14\) in two. Length 8 uses heights \(4+5\), and length 12 uses widths \(6+6\). Lengths 15–20 leave 9–14 after removing six. Lengths 21–22 use the certificates. Lengths 23–28 leave 17–22 after removing six, all already covered in three stacks. Length 29 uses four by certificate.

Thus the counts are two on 8–14, three on 15–22, and four on 23–29. These equal \(\lceil3b/22\rceil\). For every \(b\ge30\), the remainder \(b-22\ge8\), and adding the perfect \(9\times22\) gives
\[
3+\left\lceil3(b-22)/22\right\rceil
=\left\lceil3b/22\right\rceil
=\left\lceil9b/66\right\rceil .
\]
The cap proves equality. The boundary \(b=30\) uses precisely the length-eight base case.

**COMPUTED — CORRECT, lines 101–113 and 153, `programs/boards.py` lines 45–93.** I expanded each length from 8 through 149 into base pieces and compared the cell multiplicities with the full rectangle. All 142 covers and counts passed.

## 5. Board assemblies and exact values

**PROVED — CORRECT, lines 117–136.** The cited dimensions and counts agree with Theorems 4.14, 4.15, 4.23 and Lemma 4.31. The perfect \(15\times44\) appears explicitly in §4.8.3, p. 58, and \(660/66=10\). The six height-eight decompositions have the stated lengths and counts \(3,4,5,5,8,9\). Transposition preserves king adjacency and the move rule.

**PROVED and COMPUTED — CORRECT, lines 138–149, `programs/boards.py` lines 71–131.** I independently expanded the cuts into rectangles, counted every covered cell with multiplicity, and checked each piece against the cited or certified inputs. The count expressions below use the paper’s \(A\) and \(B\). The piece counts stop at those inputs.

| Board | Upper-bound calculation | Pieces | Stacks | \(66k-ab\) |
|---|---|---:|---:|---:|
| \(28^2\) | Certificate | 1 | 12 | 8 |
| \(39^2\) | \(5+8+3+8\) | 8 | 24 | 63 |
| \(46^2\) | \(12+5+4(4)\) | 10 | 33 | 62 |
| \(53^2\) | \(8+3+3+5+4(6)\) | 15 | 43 | 29 |
| \(56^2\) | \(4(12)\) | 4 | 48 | 32 |
| \(59^2\) | \(2(5)+4(7)+15\) | 13 | 53 | 17 |
| \(61^2\) | \(5+3(6)+15+11+2(4)\) | 11 | 57 | 41 |
| \(63^2\) | \(8+7(3)+7(4)+2+1+1\) | 22 | 61 | 57 |
| \(72^2\) | \(9+10+8(3)+9(4)\) | 27 | 79 | 30 |
| \(102\times121\) | \(18(4)+25(3)+4(10)\) | 47 | 187 | 0 |

For the nonstraight cut at 59, rows 0–7 have widths \(41+18\), rows 8–50 have widths \(18+23+18\), and rows 51–58 have widths \(18+41\). These intervals agree exactly with the five specified placements.

For \(102\times121\), each upper band contributes three \(8\times33\), four \(9\times22\), and two \(15\times44\). The bottom band contributes twelve \(8\times33\) and \(6+11\) copies of \(9\times22\) up to rotation. Thus the multiplicities are \(18,25,4\), and \(102\cdot121=12{,}342=187\cdot66\). In every row of the table \(0\le66k-ab<66\), proving \(k=\lceil ab/66\rceil\).

## 6. What failed and what remains open

**COMPUTED — CORRECT for the released inputs, line 153.** The release runner reported `SHA256 OK: 16 files` and passed `bounds`, `replay`, `paths`, and `boards`. The saved outputs matched. The negative controls rejected the 20 certificate mutations, illegal absorption, adjacent roots, and four bad assemblies.

**COMPUTED — Standalone checker limitation, `programs/paths.py`, `verify`, final size and cell-count test.** The check `len(cells) != height*n` can miss a ragged grid. I ran this complete example against the two supplied functions.

```python
verify(["6X4", "8"], 2, [4])
replay(["6X4", "8"], 2, 2, [4])
```

The path checker accepted it as `2x2: 8 vertex visits, 1 roots`. The replay checker rejected it with `shape`. The two rows have lengths three and one. The lower cell sends up, its parent sends right, and the rightmost top cell sends left, so the four-cell irregular domain passes the subtree test. Checking every row length and the expected height before expansion would make the path checker independently enforce the dimensions. The release already enforces them in `replay.py`, and my independent checker confirmed them for all five files. This limitation creates no gap in the theorem.

**OPEN — CORRECT scope, lines 153–155.** The remaining square sizes are \(21,29,30,31,35,37,38,42,45,47,48,50,55,58,94\). The other four rectangles are \(101\times113,\ 113\times139,\ 119\times127,\ 131\times133\). The least threshold remains undetermined here. In particular, the root exclusions for 21 do not decide whether seven stacks are possible.

## What I did not check

I used the local text of arXiv:2612.32412v3 for the source comparison. I did not independently reconstruct or replay the source’s ancillary constructions, including the perfect \(15\times44\), or audit the source’s full computer-assisted proof of Theorem 4.23. I did not rerun the construction searches, verify unsuccessful searches, or conduct a formal proof check.
