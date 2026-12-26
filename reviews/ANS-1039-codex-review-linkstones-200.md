# Referee report on report 200 — LinkStones

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-200](../papers/linkstones-cactus-graphs/paper.md), which is not included; its line numbers, also those for the program, refer to that draft, and so do its checksums. The programs of the reviewer are not included. In this copy this note and a newline at the end of the file are added; nothing else was changed. SHA-256 of the original report: `eb2ce8721cf178b6e77d030303d583522aaf1a8fe5c286e0277b91be631ae609`.

**Verdict: CORRECT on the main results, with one repairable GAP at \(K_1\) and one WRONG description of the computational sample.** The poison reduction works for arbitrary blocks. The replacement by \(T'_v\) and the Claim in Theorem 7 both hold. I found no counterexample to the winner rules.

Line references below are to the frozen `paper.md` and `programs/check_linkstones.py`. All three files listed in the supplied checksum manifest passed verification.

## 1. Source and rules

**CORRECT — paper lines 11, 15, 19–23, 73, 124, 138, 142.** I checked [Oginuma and Shinoda, arXiv:2612.31793v1](https://arxiv.org/abs/2612.31793v1), especially §§2, 4–6. The opening is exactly one freely chosen vertex. Each later move takes a nonempty subset of the vertices available **before** that move. A vertex newly exposed by one stone cannot be taken in the same turn. Availability persists until occupation. The player placing the last stone or stones wins. The source removes occupied vertices and marks their free neighbours black. Keeping the original graph and recording the occupied set gives exactly the same legal moves. Edges between already available vertices have no effect. The draft’s finite simple connected graph convention is consistent with this game. [Source, pp. 2, 8–9](https://arxiv.org/pdf/2612.31793)

**CORRECT — paper line 17 and abstract line 11.** Section 6, p. 12, explicitly identifies the extension beyond trees as a research direction. The supplied source text reads

> “For games on graphs, determining the winner on higher-dimensional hypercubes and extending the characterization obtained for trees to other classes of graphs are natural directions for further research.”

The preceding paragraph includes “Many problems concerning LinkStones remain open.” The specific request is broad. The authors name no particular target class in that sentence. The draft’s description of their direction is accurate. The web-rendered PDF returned slightly different wording from the supplied text, including “characterization” versus “characterization” with different surrounding terms. For publication, the common short quotation “extending the characterization obtained for trees to other classes of graphs” suffices. [Source, §6, p. 12](https://arxiv.org/pdf/2612.31793#page=12)

**CORRECT — source attributions.** The selective-sum criterion is [OS, Theorem 4], the connected-tree perfect-matching equivalence is [OS, Theorem 12], and the ordinary cycle result agrees with [OS, Theorem 2(i)] for \(L\ge3\). The uniqueness and reverse-arrow argument in the draft also occurs in the source’s necessity proof. [Source, pp. 3, 11–12](https://arxiv.org/pdf/2612.31793)

## 2. PROVED — decomposition and block rules

### Lemma 1, lines 19–23 — CORRECT

Different free components cannot make vertices in one another available. A move may affect any nonempty collection of components simultaneously. If any are N, move in every N component to a P follower. If all are P, each moved component becomes N. Induction on the total number of free vertices proves the criterion, including the empty sum.

### Block definition and Theorem 2, lines 27–31 — GAP at \(K_1\), otherwise CORRECT

Line 27 defines a block as “a maximal connected subgraph without a cut vertex of its own” and then refers to “the component of \(G-v\) that contains \(B-v\).” For \(G=K_1\) the definition gives a singleton block, yet \(G-v\) has no component. Thus \((v,B)\) is undefined. The bound of \(2(n-1)\) pairs at line 67 also fails under that convention, since it gives zero for one incidence.

**Repair.** Require blocks here to have at least two vertices. Then \(K_1\) has no blocks, the empty sum is P, and its only opening wins. The program already uses this convention. Alternatively, settle \(K_1\) separately before §2 and restrict the block argument to \(n\ge2\).

For \(n\ge2\), \(B-v\) is connected, including the singleton left by a bridge. If two different incident blocks led into the same component of \(G-v\), a path avoiding \(v\) between their neighbours of \(v\) would put edges of both in a common cycle, a contradiction. Every component contains a neighbour of \(v\). Theorem 2 now follows from Lemma 1.

### Lemma 3 and termination, lines 33–43 — CORRECT with the above convention

The relevant separation fact holds for **every** block. A component outside \(B\) can attach to only one vertex of \(B\). Otherwise a path with distinct ends in \(B\) and interior outside it, together with a path in \(B\), forms a cycle enlarging the block. This also rules out such an attachment to both ends of a bridge. Consequently the exterior parts at different vertices are disjoint, with no edges between them. At each \(y\), the branches away from \(B\) are exactly the components represented by the other incident blocks.

In \(\Pi(S)\), an exterior part still present is attached at a free \(y\). None of its vertices is available. A move therefore takes a nonempty set \(X\) entirely in the block. Each newly taken \(y\) exposes its exterior branches in precisely their initial states after opening at \(y\). No vertex in those branches can be included in \(X\). This last observation rules out the possible counterplay of taking a poisoned vertex and simultaneously repairing its N branch.

The result is a selective sum of the residual block position and all newly exposed branches. Even if \(X\) contains several poisoned vertices, one exposed N branch suffices to give the opponent an N position. If \(X\) contains none, all exposed branches are P and the residual position alone determines the outcome. Induction from \(S=B\) proves line 41. One may restrict the induction to states reached by safe moves, thereby avoiding any question about continuing a block game after an immediate loss.

At line 43 each dependency lies strictly inside the original free component and omits at least the newly taken vertex \(y\). This gives a well-founded recursion. Poison at the opening vertex itself is correctly excluded from the block game. Its other branches enter through Theorem 2.

### Lemma 4, lines 47–53 — CORRECT

Without poison the available reductions are \(1\) and \(2\) whenever the length permits, with only \(1\) at length one. Zero is P. Every positive multiple of three moves only to nonmultiples, and each nonmultiple can reach a multiple.

With poison, no safe play can pass the first poison from either end. The two exposed runs have lengths \(a,b\). A safe move subtracts one from either positive coordinate or from both positive coordinates. From a pair with an odd coordinate, reduce exactly the odd coordinates. From an even-even pair, every safe move creates an odd coordinate. At \((0,0)\) all moves lose immediately. This includes a single poison shared by the two ends, adjacent poisons, and intervening free vertices trapped between poisons.

### Theorem 5, lines 55–69 — CORRECT

- **Bridge, lines 57 and 65.** The only available vertex loses immediately if poisoned and otherwise finishes the block game.
- **Cycle, lines 59 and 65.** Removing the opening leaves the two-ended path of Lemma 4. Subsequent safe moves preserve that form, including the one-vertex and empty cases.
- **Complete graph, lines 61 and 65.** Every remaining vertex is available. Taking all safe vertices wins whenever any exist. If none exist, the player to move loses. This agrees with the other rules on \(K_2\) and \(K_3\).
- **Algorithm, lines 63–69.** For \(n\ge2\), the vertex-block incidence tree gives \(\sum_B(|B|-1)=n-1\). Each block contributes at least one to this sum, so \(\sum_B|B|\le2(n-1)\). Compute each oriented incidence once in order of increasing component size. Even scanning the whole incidence list for each required poison test gives polynomial time. The generalization at line 69 requires a uniform polynomial solver for the blocks arising in the class, with the specified opening and supplied poison set.

## 3. PROVED — trees and graphs with one cycle

### Corollary 6, lines 73–87 — CORRECT

The arrow \(v\to y\) means that the branch reached through \(y\) is N. Its only initial move takes \(y\). Thus \(v\to y\) holds precisely when \(y\) has no outgoing arrow except possibly toward \(v\). This is equation (1).

Given a perfect matching, induction into the branch shows that \(v\to y\) holds exactly on matching edges. If \(vy\) is matched, no other edge at \(y\) is matched. Otherwise \(y\) has a matched neighbour away from \(v\). These give the two directions of the recursion.

Conversely, if every opening loses, each vertex has an outgoing arrow. Two arrows from \(v\) to distinct \(u_1,u_2\) would leave \(u_1\) with no outgoing arrow. The first arrow excludes every direction except back toward \(v\), and the second excludes that direction too. Hence every vertex has exactly one outgoing arrow, and equation (1) forces the arrows to be reciprocal. They form a perfect matching. This agrees with [OS, Theorem 12 and Proposition 13](https://arxiv.org/pdf/2612.31793#page=11).

### Theorem 7, lines 91–124 — CORRECT

**Replacement by \(T'_v\), line 105 — CORRECT.** For an edge of \(T_v\) directed away from \(v\), the component on the far side is identical in both graphs. For an edge directed toward \(v\), first compare the messages entering \(v\) from its other branches. The cycle contributes one Boolean value, namely whether \((v,C)\) is N. Omitting a P contribution or replacing an N contribution by the N edge to a fresh leaf preserves the disjunction of those values, even when one original tree edge is excluded. Apply the bridge rule successively away from \(v\) to obtain equality in the remaining directions. Theorem 2 then gives equality of winning-opening status at every original vertex, including \(v\). This also covers \(T_v=\{v\}\).

**Claim, line 107 — CORRECT.** The point requiring proof is whether the added leaf might be the only winning opening. In the augmented tree \(v\to\ell\) always holds. If any original neighbour \(u\) also receives an arrow from \(v\), equation (1) excludes every arrow from \(u\) except possibly \(u\to v\), and \(v\to\ell\) excludes that too. Then \(u\) is a winning original opening. Under the hypothesis of the Claim this is impossible. Thus \(v\) sends no arrow to an original neighbour, which gives \(\ell\to v\). The added leaf loses as an opening as well. Corollary 6 applies to the whole augmented tree. The reverse implication follows directly from that corollary and the replacement.

**Matching alternatives and poison, lines 109–116 — CORRECT.** The added leaf forces \(v\ell\) in any perfect matching, leaving exactly \(T_v-v\). The trees \(T_v\) partition the original vertices. Consequently no opening wins precisely when every vertex on the cycle meets (i) or (ii). The two matching possibilities are exclusive by parity. Under (A), a perfect matching of \(T_v\) gives an outgoing arrow from \(v\) into the tree. A perfect matching of \(T_v-v\) gives a matching of the augmented tree in which the only outgoing arrow from \(v\) is toward the leaf. Removing that leaf leaves all outward branch values unchanged. Hence the poison set on the cycle is exactly the set of letters 1.

**Cycle cases, lines 118–120 — CORRECT.**

| Case | Required outcomes after deleting the opening vertex | Consequence |
|---|---|---|
| \(k=0\) | Every path must be N, with \(L-1\) safe vertices. | \(L\not\equiv1\pmod3\). |
| \(k=1\) | Deleting the 1 requires \(3\mid L-1\). Deleting any 0 requires at least one odd end run, with \(a+b=L-2\). | Odd \(L\) works for all zeros. Even \(L\) fails at \(a=0\). Together these give \(L\equiv1\pmod6\). |
| \(k\ge2\) | Deleting a 1 requires both adjacent zero runs even. Deleting a 0 in an even run of length \(r\) gives \(a+b=r-1\) odd. | Every cyclic zero run must be even, and this suffices. |

**Matching interpretation and examples, lines 103, 122–124 — CORRECT.** Once the 1 vertices are matched inside their trees, each 0 vertex must use a cycle edge because its tree has odd order and only its root connects to the rest. The remaining paths admit perfect matchings exactly for even runs. Conversely, combine the matchings from (A) with those path matchings. The triangle and square give the stated opposite outcomes. The single-leaf and all-leaf examples follow from \(k=1\) and \(k=L\), respectively.

## 4. COMPUTED — Section 6 and program audit

I verified the frozen checksums and ran the supplied program with Python 3.9.6 and assertions enabled. It exited successfully with `ALL OK`. The reported counts agreed with the saved output. The direct solver at program lines 5–17 enumerates nonempty subsets of the pre-move frontier. The block solver at lines 41–51 omits immediate losses, which preserves the winning moves. The recursive solver at lines 53–67 uses the correct orientation and excludes the opening from the poison set.

| Paper lines | Verdict | Reproduced result |
|---|---|---|
| 128–130 | **CORRECT** | All 27,476 connected labelled graphs of orders 1–6 agreed on the full set of winning openings. |
| 131, first two samples | **CORRECT** | 4,000 cacti, including 1,031 with at least two cycles, and 3,000 edge/cycle/clique graphs. All agreed. Second-player wins numbered 901 and 775. |
| 131, last sentence | **WRONG as a description of search coverage** | All 1,500 comparisons passed. Only 281 graphs actually invoked the general block search. |
| 132 | **CORRECT** | 3,000 trees through order 14, including 722 second-player wins. |
| 133 | **CORRECT** | 12,000 unicyclic samples through order 14, including 3,685 second-player wins. The 1,016 leaf patterns gave 5, 7 and 162 second-player wins with zero, one and at least two leaves. |
| 134 | **CORRECT** | Substituting 2 for 3 gave 149 differing opening sets among 500 cacti. |

**Correction to line 131.** The sentence “In 1,500 more graphs some blocks have chords, and their block game was solved by search” overstates what the generator guarantees. Program lines 72–82 and 124–129 allow an edge-only graph, a triangle, or two extra samples that repeat existing edges. For example, \(n=1\) gives no block at all. Lines 59–65 also dispatch complete graphs to the closed rule even when they contain chords. Replaying the seeded generator, I counted 617 of the 1,500 graphs with a cyclic block having more edges than vertices, including cliques. Exactly 281 had a block that was neither an edge, a cycle nor a clique, and I recorded calls to `block_game_P` in exactly those 281 graphs. Suggested replacement follows.

> In a further 1,500 random graphs we allowed chords. In 281 graphs at least one block required the general search. All winning-opening sets agreed with brute force.

**Independent checks.** I wrote a separate solver from the move definition before reading the supplied program. It tracks the free and currently available sets. It groups edges by connectivity after each possible single-vertex deletion and evaluates the exterior at \(y\) by direct play with only the exterior neighbours of \(y\) initially available. This checks individual \((v,B)\) outcomes even when another branch already rules out the opening.

- For orders 1 through 6 the connected labelled counts were \(1,1,4,38,728,26704\). All **192,651** vertex-block incidences agreed with safe block play, and all opening sets agreed. Of the graphs, **15,857** had multiple blocks. The singleton used the empty incidence list.
- For all **5,914** parent lists \(p_i<i\) on orders 1 through 8 rooted at 0, I compared direct play with perfect matching by edge-subset enumeration, then attached a leaf at 0 and checked the Claim for the original vertices. There were zero failures and zero cases where the added leaf was the sole winning opening.
- For the **877** cycle-and-leaf patterns of lengths 3 through 9 with total order at most 14, independent direct play gave second-player counts \(5,7,151\) by the same three leaf categories. The supplied program compares all 1,016 patterns with Theorem 5 and uses brute force on those 877. The remaining 139 rely on the comparison between the two rules.
- A direct control example is \(C_3\). After any opening the opponent can take both remaining vertices. The erroneous modulus 2 classifies the remaining length-two path as P and predicts that every opening wins.

These computations support the proofs over the stated finite ranges.

## 5. Earlier work and recommendation

**CORRECT — line 138, mathematical attributions.** On 2026-12-26 at 16:42 JST I ran one plain web search for `"LinkStones" Oginuma Shinoda graph game cactus unicyclic block decomposition perfect matching`. The relevant results included the [source preprint](https://arxiv.org/abs/2612.31793), which identifies a 2025 Japanese predecessor, and an [earlier seminar listing](https://www.math.sci.hiroshima-u.ac.jp/algebra/seminars/a2024.html) mentioning graph examples. I found no statement of the poison lemma, cactus algorithm or unicyclic criterion in the returned descriptions. The draft’s historical account of its own database search was not independently verified. I make no novelty claim.

**Recommendation.** Add the singleton convention at line 27 and correct the search-coverage sentence at line 131. The proofs of Lemma 3 and Theorem 7 stand.
