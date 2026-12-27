# Independent referee report on AMR-2026-227, version 1

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on version 1 of [AMR-2026-227](../papers/total-acquisition-width-five/paper.md) in a separate session of the same kind of system as the author. The reviewer compared the normalized sets and the board replays. The reviewer’s own verification programs are not included. In this copy a heading is added and this note and a final newline are added. Nothing else was changed. SHA-256 of the original report: `f6f1d84012a1be62c907820be491bf33db436d7381901316c168193dbf83d56e`.

CORRECT

**PROVED — Overall result.** The computer-assisted proof establishes
\[
a_t(HP(5,n))=\left\lceil\frac n6\right\rceil
\qquad\text{for every integer }n\ge 7.
\]
The statement matches the width-five question in Chapter 9, item 8. I found no mathematical gap or incorrect finite claim.

**COMPUTED — Independent checks.** I obtained exactly the same 34,172 normalized sets as `cuts.py`, including equality of the sets themselves. I independently replayed all twelve boards from the printed diagrams. Both supplied programs also reproduced their saved outputs byte for byte.

## 1. Source, statement and scope — CORRECT · PROVED

`paper.md:9–20, 107–111`. I read the local text extraction of [Hervé Hocquard, *How many stacks? Total acquisition on four planar lattices*, v3](https://arxiv.org/pdf/2612.32412v3), including §1.1, the caption of Fig. 2, §§2.1–2.3, Theorem 6.1, the definition in §6.4, Remark 6.14 and Chapter 9, item 8, p. 129.

The source asks whether \(a_t(HP(5,n))=\lceil n/6\rceil\) for every \(n\ge7\). The paper gives exactly this quantifier and correctly limits its answer to the width-five part of item 8. The coordinates, adjacency, whole-stack transfer, permission to move on equality, and terminal objective agree. Remark 6.14 states the cited upper bound. The source's Theorem 6.1 gives the maximum of 32 on the hexagonal grid. The manuscript independently proves the bound it needs.

The opening summary at line 20 correctly qualifies the side counts by the position correction. The theorem and README describe the proof as computer-assisted.

## 2. Structure of a large footprint — CORRECT · PROVED

**Tree and receipt order, `paper.md:24–28`.** A cell that sends becomes permanently empty. Following parent edges therefore strictly increases the sending time until a surviving root is reached. Every token follows the path from its starting cell to that root, so the rooted trees partition the board and each donor brings exactly its subtree size. If consecutive receipts \(x>y\) are legal starting from weight \(w\), then \(y\le x\le w\) and \(x\le w+y\). Swapping them preserves the resulting weight. Sorting by such swaps proves necessity of the displayed inequalities. Gathering disjoint subtrees first and applying the inequalities proves sufficiency. Each receipt at most doubles the weight.

**Six children, `paper.md:30–32`.** All six first neighbours are already children, so their children must be in the second ring. Each first neighbour has three positions there, including its private radial position. The first donor is a singleton. Its private position is unavailable as a grandchild through any other donor. Thus \(\sum c_i\le11\), including when the board boundary removes positions.

A donor of size at least five needs all three positions and brings at most eight. For the other donors the bounds for \(c=0,1,2,3\) are \(1,2,4,4\), each at most \(1+3c/2\). For \(g=0,1,2\) large donors the manuscript's expression is \(23.5+2.5g\le28.5\). For \(g=3\) at most two children remain among the other three donors. If concentrated at one donor, that donor can receive credit for at most the two preceding singletons at the main root, hence can bring at most three. If distributed, the three sizes sum to at most \(1+2+2\). In either case the root finishes with at most \(1+24+5=30\). The weaker bound here suffices.

**Last transfer and forced neighbours, `paper.md:34–42`.** Four receipts give at most 16, so a stack of at least 31 requires exactly five root receipts. Before the last transfer the receiving side has size at most 16 and the donor is no larger. The possible ordered pairs of receiver and donor sizes are \((16,15)\) and \((16,16)\). Both roots need at least four children in their respective parts. Their closed neighbourhoods have union of size \(7+7-4=10\), with the two roots and two common neighbours in the intersection. The eight distinct children exhaust the nonroot positions. Three exclusive neighbours per root force a split of the common pair.

Missing a doubling in the first three receipts leaves at most seven after three and fourteen after four. The four incoming sizes must therefore be \(1,2,4,7\) or \(1,2,4,8\). At least \(1+4+0+1+2+3=11\) cells in each part lie within radius two of its root. These two groups of eleven are disjoint. For a horizontal adjacent pair the union of the balls has row lengths \(4,5,6,5,4\), hence size 24. Coordinate permutations and negation give all edge orientations. A root in row 1 or 3 loses at least the outer three-cell row of its own ball, and a root in row 0 or 4 loses at least as many. That leaves at most 21, a contradiction. Both roots are in row 2, and direct neighbour expansion gives the stated \(D\).

## 3. Finite cut lemma — CORRECT · PROVED and COMPUTED

**Coverage of the supplied search — PROVED.** `paper.md:46–60`, `programs/cuts.py:6–61`. The neighbour test is precisely the cube-coordinate metric at distance one. `profiles` tries each permitted next positive size from the preceding size through the smaller of current weight and remaining demand. With zero slots, any unmet demand fails the doubling test. For targets 15 and 16 every successful four-slot profile uses all four sites. `attach` takes injections, and its cardinality test detects every overlap, including a return to the parent. `branch` allows its prescribed starting site and excludes all of \(D\) from further child positions. The two permutations of the common neighbours and the disjointness and total-size tests cover both orientations of \(15+16\) and the equal split. Deduplication preserves every possible extension because the root, occupied set and size determine all subsequent tests.

**Independent enumeration — COMPUTED.** I wrote `referee.py` using the last move of a gathered set. Let \(F(p,s)\) contain sets of size \(s\) gathered at \(p\), with only \(p\) allowed to belong to \(D\). Start with \(F(p,1)=\{\{p\}\}\). For each \(1\le d\le\lfloor s/2\rfloor\) and neighbour \(q\notin D\) of \(p\), take disjoint unions of members of \(F(p,s-d)\) and \(F(q,d)\). For a centre with a prescribed set \(U\) of direct children, take \(q\in U\), remove \(q\) from \(U\) on the receiving side and use \(F(q,d)\) on the donor side. With no prescribed children only size one succeeds.

Every last transfer has exactly this decomposition, since its donor is at most half the final size. Conversely, disjoint realizations followed by that transfer give a legal realization. This proves the recurrence by induction. I used columns \(-8,\ldots,9\). Even a path in a half of size 16 has at most four edges, since the moving token at least doubles its stack on each edge. From centre columns 0 and 1, columns \(-4,\ldots,5\) already suffice.

For either common-neighbour assignment I obtained 208 halves of size 15 and 811 of size 16 per centre. Before combining assignments and removing duplicates, the distinct union counts per assignment were 5,141 for each unequal orientation and 22,206 for the equal pair. I compared the final families directly with `cuts.py:52–61`.

| Size | Distinct sets | Left charge frequencies | Max right charge | Top shifts | Bottom shifts | Left charge \(>16\) |
|---:|---:|---|---:|---:|---:|---:|
| 31 | 10,628 | 14 × 1,532 · 15 × 3,782 · 16 × 3,782 · 17 × 1,532 | 17 | 182 | 182 | 1,532 |
| 32 | 23,544 | 15 × 6,267 · 16 × 11,010 · 17 × 6,267 | 17 | 414 | 414 | 6,267 |

For every set I tested both boundary implications, every crossing edge, and both corrected bounds. This agrees with `paper.md:62–65`, `programs/cuts.py:64–96` and `output/cuts.txt:1–3`. The output places `leftOver16` before the shift counts, as its header indicates.

**Boundary example — COMPUTED.** Here is a size-32 witness in the arrow convention of `paper.md:88–92`, with columns \(-3,\ldots,5\) and dots outside the footprint.

```text
.23..3454
.2333444.
222*5555.
.110005..
21000....
```

The root \((2,0)\) receives \(1,2,4,8,16\). Every other nonleaf receives an initial segment of \(1,2,4,8\). I checked all 31 transfers and independently evaluated the subtree sizes. Here \(t=1,u=0\), the top cell at column 2 is present, \(L=R=16\), and \((\alpha,\beta)=(17,15)\). This realizes the upper limit with a shifted cut.

## 4. Passage to all lengths — CORRECT · PROVED

`paper.md:69–84`, `programs/cuts.py:70–79`. Across adjacent rows with last-left columns \(h_i,h_{i+1}\), a downward edge goes from \(j\) to \(j\) or \(j-1\). For the top pair \((1,0)\), the lower endpoint of a crossing is in column 0 or 1. For the bottom pair \((0,-1)\), the upper endpoint is in column 0 or 1. With equal thresholds zero, a crossing diagonal joins columns 1 and 0. All these edges meet \(D\). The horizontal boundary crossings are covered by the shift implications or by an occupied cell in columns 0 and 1. This also justifies the program's lower scan limit of \(-1\). A disjoint connected footprint cannot cross.

The forced row-2 interval \([c_i-1,c_i+2]\) lies on the board. In particular \(1\le c_i\le n-3\), so even the shifted cuts have the stated areas without clipping. Disjoint intervals imply spacing at least four, making the cuts strictly nested in every row. Each other large footprint has its centres on the prescribed side and must stay there by connectivity. Each smaller footprint belongs to exactly one end or intervening region.

Subtracting successive areas and moving the corrections gives
\[
5(c_{i+1}-c_i)=(R_i-e_i)+(L_{i+1}+e_{i+1})+\sum_P |P|
\le34+30s.
\]
The largest multiple of five allowed is \(30+30s\). At the left end subtract \(e_1\) from the area, and at the right end add \(e_m\) to the complementary area. The resulting upper bounds are \(17+30s_0\) and \(17+30s_m\), each rounding down to \(15+30s_j\) in multiples of five. The lengths telescope to \(n\), including for one large footprint, when the interior sum is empty. Thus \(n\le6k\). With no large footprint, \(5n\le30k\) gives the same conclusion.

## 5. Explicit games and extension — CORRECT · COMPUTED and PROVED

**Certificates — COMPUTED.** `paper.md:88–105`, `programs/boards.py:5–75`, `output/boards.txt:1–18`. My `games.py` read the printed arrows, built the child lists, recursively computed subtree sizes and produced a sequential move list for each tile. I checked occupied row intervals, exact coverage, adjacency, both live weights at every move, and terminal root separation for each \(7\le n\le18\).

| Tile | Root | Incoming sizes in order | Total |
|---|---|---|---:|
| \(A_0\) | \((2,2)\) | 1, 2, 4, 8, 14 | 30 |
| \(A_1\) | \((2,2)\) | 1, 2, 4, 8, 9 | 25 |
| \(A_2\) | \((2,1)\) | 1, 2, 4, 4, 8 | 20 |
| \(A_3\) | \((2,1)\) | 1, 1, 1, 4, 7 | 15 |
| \(A_4\) | \((1,1)\) | 1, 1, 1, 2, 4 | 10 |
| \(A_5\) | \((1,0)\) | 1, 1, 2 | 5 |
| \(B\) | \((2,4)\) | 1, 2, 4, 7, 15 | 30 |

The supplied replay can process several ready donors at once. None is the target of another pending move in that round, and a shared receiver only gains weight. Serializing the round therefore preserves legality. The five malformed inputs were rejected as recorded.

**Coverage and induction — PROVED.** `paper.md:103–105`. The rotated right tile starts at \(n-H_{4-i}=H_i-d+N-12\). The left tile ends just before \(H_i-d\), giving a gap of zero or six. In the latter case the translated middle tile starts at \(H_i-5+5-d=H_i-d\) and fills precisely six cells. The half-turn negates each displacement, preserving adjacency. The base counts are two for \(7\le n\le12\) and three for \(13\le n\le18\). Appending length 12 adds two stacks and increases the ceiling by two. The first subtraction above the base interval takes 19 to 7, so the induction covers all requested lengths. Any extra available moves can only decrease the count. The lower bound already excludes a smaller terminal count.

## 6. Reproduction — CORRECT · COMPUTED

`README.md:7–16`, `run_checks.sh:1–17`, `SHA256SUMS:1–7`. All seven listed hashes matched. I ran both supplied programs sequentially with assertions enabled and compared their output in memory against the saved files. Both comparisons passed. The independent enumeration and game checks also completed successfully.

## What failed

**COMPUTED.** The attempted stronger left bound of 16 fails for 1,532 sets of size 31 and 6,267 of size 32. The manuscript reports these failures correctly. I found no counterexample to the bound of 17, either shift implication, the separation argument or the printed games.

## What I did not check

I read the relevant pages of the local v3 text extraction. I did not compare the extraction with the rendered PDF, audit the source author's datasets or programs, or investigate the other parts of item 8. I did not run `run_checks.sh` directly because it creates a temporary directory inside the read-only release. I verified the hashes and ran its two computational checks separately. I did not test every advertised Python or shell version or formally verify the proof.
