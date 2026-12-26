# Referee report on AMR-2026-182, version 1

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-182](../papers/broadcast-graphs-without-universal-vertex/paper.md); the line numbers refer to it. The description of one search was made more precise afterwards; this was not reviewed again. The programs of the reviewer are not included. In this copy every `\operatorname` is replaced by `\mathrm`. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `6f1f841205b1cfb6bbdd1e8fca7365cda27a0dc2dab87bd061c63e3fcc34f9bb`.

**I withdraw the claim in ANS-945 §5, lines 149 and 157, that the planar target orders at \(k=3,4\) are 5 and 10.** The correct orders are **6 and 12**. The examples of orders 5 and 10 work at their own orders. The same section already supplies the required 6-cycle and 12-vertex SP graph, both planar. The correction in `reviews/ANS-945-excerpt.md`, line 1, and `paper.md`, line 86, is **CORRECT**.

**Overall verdict — CORRECT, PROVED.** Both theorems hold over their full stated ranges, including the broadcast bound from every originator. The result answers the third and the literal large-order fifth questions of [EHK] §6. The large-\(t\) threshold question of Hell and Seyffarth remains unresolved by these constructions. I found one minor wording issue in the description of the exhaustive search. All four computation logs reproduced exactly.

Line numbers below refer to the frozen `paper.md` unless another file is named. I verified the requested `SHA256SUMS` prefix `bc1439c8` and all eight entries in the manifest.

## 1. Definitions, sources and scope

| Lines | Verdict | Finding |
|---|---|---|
| 13, 62 | **CORRECT — PROVED** | The graph time is the maximum over origins of the minimum schedule length for that origin. Only vertices informed before a round may send in it. The schedules also use distinct receivers and disjoint call endpoints within each round, satisfying the one-call-per-participant convention of [HS]. |
| 13, 54 | **CORRECT — PROVED** | The SP definition agrees with [EHK] §1, including intermediate parallel edges. The construction explicitly gives the extension sequence. |
| 15–25, 33 | **CORRECT — PROVED** | The third and fifth bullets are identified correctly. Exact order meets the third bullet’s “roughly” qualification. For \(k=1\) the exact SP target forces \(K_2\). The planar orders tend to infinity, disproving any eventual requirement based on order alone. [EHK, §6, p. 14](https://arxiv.org/pdf/2601.23104v1#page=14) |
| 9, 27–31 | **CORRECT — PROVED** | [HS] Question 2 specifies the threshold \(2^{t-1}+2^{t-2}\). The wording of the question itself has no lower cutoff on \(t\). The surrounding discussion concerns bounds for \(t\ge6\), so the qualification “read literally” matters. [HS, §4, p. 317](https://ajc.maths.uq.edu.au/pdf/17/ocr-ajc-v17-p309.pdf#page=9) |
| 31, 96, 100–101 | **CORRECT — SOURCE CHECK** | The [HS] construction has the stated universal vertex and order for \(t\ge6\). At \(t=6\) this gives \(32+16+1=49\), versus \(32+8=40\). The common terminal \(t\) of the two binomial SP graphs in [EHK] is universal. [HS, Theorem 4, p. 314](https://ajc.maths.uq.edu.au/pdf/17/ocr-ajc-v17-p309.pdf#page=6) · [EHK, §§4–5](https://arxiv.org/pdf/2601.23104v1#page=10) |

**Source qualification for lines 9, 23–25 and 96.** The printed statement of [EHK] Theorem 5.3 omits the summand \(2^{k-1}\) from its upper endpoint. The abstract, opening of §5, first paragraph of the theorem’s proof and final bullet of §6 give the intended order used in report 182. I recommend citing the abstract and construction explicitly wherever the planar order is attributed to that theorem. [EHK, v1, p. 13](https://arxiv.org/pdf/2601.23104v1#page=13)

**Literal counterexample, line 31 — CORRECT, PROVED.** Draw \(Q_3\) as two nested squares with corresponding corners joined. From any binary word, in round \(i=1,2,3\) every informed vertex flips coordinate \(i\) to inform its neighbour. This doubles the informed set each round. Thus \(b(Q_3)=3\), its degree is \(3<7\), and \(8\ge 4+2\). The 6- and 12-vertex examples attain equality at \(t=3,4\). For every integer \(t\ge5\),
\[
\lfloor3t/4\rfloor-1\le t-3,
\]
so the planar family falls strictly below the threshold throughout that range. The small counterexamples give no conclusion for sufficiently large \(t\).

## 2. Graphs and embeddings

### Lines 37–50 — CORRECT, PROVED

Clearing the lowest set bit strictly decreases a positive label and eventually reaches zero. The descendants of child \(2^i\) are precisely \(2^i,\ldots,2^{i+1}-1\). Subtracting \(2^i\) gives \(T_i\). More generally, fixing the bits above the bottom \(d\) gives an aligned interval of length \(2^d\) with the same parent rule internally except at its root. This proves the block assertion.

For \(k\ge5\), both choices satisfy \(2\le d\le k-3=h-1\). In particular, the high-branch range can be empty. With \(p=2^h\) and \(q=2^d\), the number on one side excluding its hub is
\[
1+2(q-1)+\sum_{j=d+1}^{h-1}2^j
=2q-1+p-2q=p-1.
\]
Counting the spare root only once gives \(3+2(p-1)+q-1=2p+q\). The missing adjacencies in line 48 cover every vertex class. In particular, \(z\) misses a non-root arm vertex, which exists since \(d\ge2\). All shortcuts stay inside blocks, preserving these witnesses.

### Line 54 — CORRECT, PROVED

Duplicate the supporting edge and subdivide the duplicate. This retains the original edge and adds exactly the desired two incidences. After the initial triangle and the two side roots, every tree vertex has an earlier parent adjacent to the appropriate hub. This includes the roots of high branches, whose parent for this purpose is the side root. The final graph is simple and SP.

### Lines 52, 56–58 — CORRECT, PROVED

For a nonzero label, clearing its lowest set bit changes only the lowest nonzero octal digit \(g\), replacing it by \(g\mathbin{\&}(g-1)\). The shortcut changes that digit to zero. Both edges therefore belong to the indicated bag. Away from the bag root, the surviving edges are \(23,45,46,67\) in digit notation. The truncated top digit gives the stated restrictions.

For a precise gluing argument, process positions from most significant to least significant, ignoring singleton bags. The root of each new bag is zero or has its lowest nonzero digit in a previously processed position. Every other vertex of the bag has its lowest nonzero digit at the current position and appears for the first time. Distinct bags at that position have disjoint new vertices. Thus each attachment meets the preceding graph only at its root. A fan over a disjoint union of paths is outerplanar by placing the paths consecutively on the boundary and drawing the spokes from the root.

Between different blocks of a high branch, the original tree edges remain bridges after augmentation, since contracting the connected blocks gives a tree. The two arms share only their root. Deleting the hub leaves the outerplanar graph described in line 58. Place the hub on the opposite side of the outer boundary on the sphere and join it to every vertex there. For each edge gluing, choose a face incident with the common edge in the attached graph as its outer face and insert the drawing in a face incident with that edge in the existing graph. This also permits the second attachment along \(Az\).

## 3. Broadcast schedules from every originator

### Lines 62–64 — CORRECT, PROVED

In \(s\) rounds at most \(2^s\) vertices can be informed. The orders satisfy \(2^{k-1}<n\le2^k\), so every originator needs at least \(k\) rounds. A rooted \(T_i\) takes \(i\) rounds by calling child \(2^j\) in local round \(i-j\), leaving \(j\) rounds for its subtree. Omitting a call whose recipient already knows the message preserves every later planned sending time.

In a plain block, fixing the top bit gives two \(T_{d-1}\)'s with adjacent roots. Ascending within one half, crossing once and completing both halves in parallel costs at most \(2d-1\le k-1\). In an augmented block each upward step clears one nonzero octal digit. The total is bounded by
\[
d+\lceil d/3\rceil=\lceil4d/3\rceil
\le \lceil k-4/3\rceil=k-1.
\]
Both procedures can start in round 2 after the originator’s first external call.

### Lines 66–70 — CORRECT, PROVED

- **Ordinary side, line 66.** The slots with \(h-1,\ldots,0\) rounds left are exactly rounds \(3,\ldots,k\). The high branches take the slots above \(d\). The call at \(d\) activates \(r_a\), which handles one arm while the hub handles the child subtrees of the other. If \(d=h-1\), the round-3 call is to \(r_a\). The parenthetical about the first high call applies only to a nonempty range.
- **Hub or spare source, line 68.** If \(B\) starts, \(A\) receives in round 1 and can call \(z\) in round 2. If a spare vertex starts, including \(z\), its round-2 block broadcast is disjoint from \(A\)'s call to \(B\). Both hubs are ready for round 3 in either case.
- **Arm source, line 70.** The source block covers the shared root. Calling the other arm’s child roots directly excludes that shared root from the second assignment. Both hubs have the necessary edges, and \(z\) receives with exactly \(d\) rounds available. The argument also works when \(v=r_a\).

### Lines 72–82 — CORRECT, PROVED

For a label \(x\) outside the source block, let \(i\) be the highest bit where \(x\) differs from the source label. Then \(d\le i<j\). For fixed \(i\) the labels form one aligned interval with \(i\) free low bits, hence a rooted copy of \(T_i\). These intervals are disjoint and their sizes sum to \(2^j-2^d\). Extra edges between pieces can be ignored.

The hub sends to the intact larger branches, then to \(r_a\) at slot \(j\), then to the complementary pieces down through slot \(d\). The first possible call by \(r_a\) is at slot \(j-1\), one round after receipt. It handles the smaller intact high branches and then \(z\) at slot \(d\). For \(j=d+1\), its first call is directly to \(z\). Below \(d\), the two callers take separate arms. The other side and the source block use disjoint vertices from these assignments. This covers every source, including a high-branch root and sources in blocks away from that root.

**Theorems 1 and 2 for \(k\ge5\) — CORRECT, PROVED.** The schedules give \(b(v,G)=k\) for each \(v\) by the common doubling lower bound.

## 4. Small orders and correction to ANS-945

**Lines 21–23, 33, 86 and the excerpt, lines 79–106 — CORRECT, PROVED.** The two planar substitutions are
\[
2^2+2^{\lfloor9/4\rfloor-1}=6,\qquad
2^3+2^{\lfloor12/4\rfloor-1}=12.
\]
For \(C_4\) and \(C_6\), inform a neighbour in round 1 and extend both ends of the informed path in subsequent rounds. This takes 2 and 3 rounds respectively from every source. Both cycles follow by subdividing one of two parallel edges repeatedly.

For order 12, every supporting edge of line 86 exists at the time of attachment. The graph is SP and planar. Vertex 0 misses 7, and every other vertex has degree at most 6. The excerpt’s twelve rows are valid four-round certificates. For example, from 7 the four rounds are
\[
7\to2,\quad
(2\to5,7\to1),\quad
(1\to0,2\to3,5\to9),\quad
(0\to11,2\to4,3\to6,5\to8,9\to10).
\]
The doubling bound supplies all three lower bounds.

**ANS-945 §5, lines 149 and 157, and excerpt lines 81 and 89 — WRONG as identifications of the target orders.** Replace \(C_5\) by \(C_6\) and use the full 12-vertex construction at \(k=4\). The 5- and 10-vertex certificates remain valid for the smaller examples. The editorial correction in the frozen report fully repairs the proof.

## 5. Computations and controls

**Lines 88–92 — CORRECT, COMPUTED**, with the search qualification below. I reran `programs/check.py` in all four modes. Standard output matched each frozen log byte for byte. The normal run passed **17,392 originator tests** over \(5\le k\le13\), comprising 8,420 SP and 8,972 planar tests. The largest graph had 4,352 vertices. All four invocations exited with status zero, so the controls must be judged from their printed results.

| Control, \(k=5,6,7,8\) in order | SP failed sources | Planar failed sources |
|---|---:|---:|
| Remove \(AB\) | 20, 40, 72, 144 | 20, 40, 80, 160 |
| Remove shortcuts | 0, 0, 0, 0 | 5, 20, 40, 100 |
| Increase \(d\) by one | skipped, skipped, 10, 50 | all skipped |

**Independent computations.** I generated the trees by successive doubling and the planar edges by enumerating digit positions and bag centres. For both families at \(5\le k\le13\), the orders and maximum degrees agreed with \(2p+q\) and \(p+q\). The plain graphs had \(2n-3\) edges. I also enumerated informed sets with optional idle calls and disjoint receivers, retaining all possible origins for each set. Every origin attained the following minimum times.

| Graph | \(C_4\) | \(C_5\) | \(C_6\) | \(Q_3\) | 10-vertex prefix | 12-vertex graph |
|---|---:|---:|---:|---:|---:|---:|
| Broadcast time | 2 | 3 | 3 | 3 | 4 | 4 |

I separately replayed all 12 full-order and 10 prefix certificates in the excerpt, lines 94–118, checking the edge, prior information, disjoint endpoints and final coverage in each row. All passed.

**Program audit.**

- **CORRECT — `programs/check.py`, lines 31–69, 72–177, 180–191.** The graph and schedule generators implement the stated constructions. Sorting by round and requiring strictly earlier information prevents same-round relaying. A repeated receiver in the same round fails validation. A receiver informed in an earlier round causes the redundant call to be dropped.
- **CORRECT for these inputs — lines 194–212, 215–271, 274–298.** The plain graphs are built by successive triangle attachments and are 2-connected. Suppressing a degree-two vertex while merging parallel edges preserves 2-connectivity down to the last edge. The degree-zero and degree-one allowances in the routine would be too permissive for a general recognizer under line 13. The planar check verifies the stated fan condition on the pieces. Line 58 supplies the embedding argument for the whole graph.
- **CORRECT for minimum times — line 90 and `programs/check.py`, lines 302–322.** The phrase “by exhaustive search” means exhaustive search over a sufficient subset of schedules. Lines 314–318 force a call whenever a free target exists. To justify this, follow any successful schedule in the given sender order, retaining its calls whenever the target is still free. If a sender’s intended target is taken or the sender would idle, choose any free neighbour if available. After each round the resulting informed set contains the original one. Additional informed vertices can follow the same rule. This proves the pruning preserves the optimum. The comment “exact search over all schemes” is **WRONG if read as literal enumeration**. Even on \(C_4\) the idle first round is omitted. Suggested wording is “exact search over informed sets with dominated choices pruned.”
- **CORRECT — line 92 and `programs/check.py`, lines 34–37, 50–52, 67–68, 274–277, 347–352.** Every displayed schedule uses \(AB\). A missing shortcut breaks the prescribed ascent precisely when some octal digit lies outside \(\{0,1,2,4\}\). There are five source blocks in each tested planar graph for \(k=5,\ldots,8\), giving the counts in the table. With enlarged plain dimension \(D\), the schedule uses \(1+\mathrm{popcount}(y\bmod 2^{D-1})+1+(D-1)\) rounds including the first hub call. For \(D=4,5\) at \(k=7,8\), respectively 2 and 10 labels per block exceed the deadline, again in five blocks. The other enlarged cases violate \(D\le h-1\). These failures concern the prescribed schemes only.

## 6. Final disposition

**CORRECT — PROVED** for both existence theorems and the stated distinction between the two planar questions. **CORRECT — COMPUTED** for the reported finite runs and controls. The earlier small-order error is repaired in the frozen text. The source-bound typo and the search wording merit the clarifications above. I checked the two cited primary sources for the definitions, questions and order comparisons. I did not independently audit the historical search activity reported on line 96. No novelty claim is made.
