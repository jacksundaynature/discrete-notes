# ANS-945 (excerpt for AMR-2026-182): broadcast graphs without a universal vertex

> *Editorial note (2026-12-26; added on publication, not part of the report).* This is an excerpt from a longer answer of OpenAI Codex, not a review: the sections with the construction, the proof and the small cases, which are the source of [AMR-2026-182](../papers/broadcast-graphs-without-universal-vertex/paper.md). The other sections and the program are not included. **One error in Section 5:** the planar orders of Theorem 5.3 of the source at k = 3 and k = 4 are 6 and 12, not 5 and 10. The statement still holds, because the 6-cycle and the 12-vertex graph of that section are planar (Sections 1 and 4 of the paper). In this copy every `\operatorname` is replaced by `\mathrm`; otherwise the text of the excerpt is unchanged. SHA-256 of the complete report: `5eed585511ef890be439847275ba239216b389dee922413c983f73025940a6cf`.

## 4. PROVED — two hubs suffice

Let \(k\ge5\). Put
\[
h=k-2,\qquad p=2^h,\qquad q=2^d.
\]
Use \(d=\lfloor k/2\rfloor\) for the SP construction and \(d=\lfloor3k/4\rfloor-1\) for the planar construction. In both cases \(2\le d\le h-1\).

### 4.1 Trees and round accounting

Let \(T_j\) be the rooted binomial tree with root children carrying \(T_{j-1},\ldots,T_0\), with \(T_0\) a singleton. It has \(2^j\) vertices. From its root, calling these children in descending dimension and recursing takes \(j\) rounds.

Call round \(k-i\) **slot \(i\)**. A call in slot \(i\) to the root of \(T_i\) lets that tree finish by round \(k\). A vertex informed at the end of round 2 has slots \(h-1,\ldots,0\).

Two elementary facts will be used.

1. **Splitting.** \(T_j\) consists of two copies of \(T_{j-1}\) joined at their roots. Repeatedly halving down to dimension \(d\) partitions it into \(T_d\) blocks. Removing any one such block leaves disjoint rooted trees of dimensions \(j-1,j-2,\ldots,d\), one each. Take the opposite half at each split along the path to the selected block.
2. **Broadcasting inside a block.** In a plain \(T_d\), a source can reach the root of its own \(T_{d-1}\) half in at most \(d-1\) rounds. That root calls the other half’s root in one round and both halves then finish in \(d-1\) rounds. Thus \(2d-1\) rounds suffice. This is at most \(k-1\) for the SP choice.

For the planar choice, augment each \(T_d\) block as follows. Group the dimensions into triples starting at the lowest dimension. Within each group, join the root of each local \(T_3\) to its other seven vertices. Use the analogous operation on the final group of one or two dimensions. Equivalently, label vertices \(0,\ldots,2^d-1\) with parent obtained by clearing the lowest set bit. Join each nonzero label to the label obtained by clearing the lowest occupied group of three bits. These descriptions agree because the bits below that group are zero.

The resulting rooted block has distance at most \(\lceil d/3\rceil\) to its root. It is outerplanar. Indeed, a \(T_3\) with its root deleted consists of a four-vertex path, an edge and a singleton. Adding the root adjacent to all of them gives an outerplanar fan over disjoint paths. The smaller groups have the same property. Successive groups attach these graphs at single vertices, preserving outerplanarity. The source can inform the root along a shortest path and then use the rooted schedule, skipping redundant calls. This takes at most
\[
d+\lceil d/3\rceil=\lceil4d/3\rceil\le k-1.
\]
This is the shortcut principle of [§5, Lemma 5.2](https://arxiv.org/pdf/2601.23104v1#page=13). The explicit grouping specifies which edges are needed here.

### 4.2 Graph

Begin with a triangle \(A,B,z\). Make a spare \(T_d\) rooted at \(z\), and join \(A\) to every vertex of this tree. The edge \(Bz\) is already present.

For each hub \(a\in\{A,B\}\), independently build its side.

- Create a vertex \(r_a\) adjacent to \(a\) and \(z\).
- Take two copies of \(T_d\) with just their roots identified at \(r_a\). Call them the two arms. Each arm minus its root is a forest containing one \(T_i\) of each dimension \(0\le i<d\).
- For each \(d+1\le j\le h-1\), attach the root of a separate \(T_j\) to \(r_a\). Call these the high branches.
- Join \(a\) to every vertex of its side. In the planar construction augment each arm, each \(T_d\) block of a high branch, and the spare tree as in §4.1.

The number of vertices on a side, excluding its hub, is
\[
2q-1+\sum_{j=d+1}^{h-1}2^j=p-1.
\]
Thus the order is \(2+2(p-1)+q=2^{k-1}+2^d\). Each hub misses the other side’s interior. Each side vertex misses the other hub, and every spare vertex misses vertices in the sides. There is no universal vertex.

**Series-parallel property.** Start with edge \(AB\) and add \(z\) on a parallel two-edge path. Add \(r_a\) in the same way on \(az\). For every tree edge from parent \(u\) to new child \(v\) on side \(a\), add \(v\) on a parallel two-edge path across \(au\). Use \(A\) for the spare tree. Every operation duplicates an edge and subdivides the duplicate. This gives the source’s two-terminal SP construction directly.

**Planarity.** The augmented graph of each side with its hub removed is outerplanar. Its blocks are the outerplanar pieces above, joined at vertices or by tree edges. Coning an outerplanar graph gives a planar graph by putting the new vertex in the exterior face. The cone can be drawn with any specified hub–root edge on the exterior face. Start with triangle \(ABz\), add \(r_A,r_B\) on edges \(Az,Bz\), and glue the two side cones along \(Ar_A,Br_B\) and the spare cone along \(Az\). Each gluing uses a common edge on a face, so the combined graph is planar.

### 4.3 Schedules

A hub informed by round 2 can cover its own side in the remaining \(h\) rounds. It calls the high branches in their respective slots, calls \(r_a\) in slot \(d\), and calls the child roots in one arm in slots \(d-1,\ldots,0\). Meanwhile \(r_a\) fills the other arm in \(d\) rounds. Call this the **ordinary side schedule**.

**Case 1 — a hub or spare vertex originates.** A hub source calls the other hub in round 1. In round 2, \(A\) calls \(z\). Both hubs then use their ordinary side schedules, and \(z\) has at least \(d\) rounds for the spare tree.

A spare source calls \(A\) in round 1. In round 2, \(A\) calls \(B\). From round 2 onward the source fills the spare block in at most \(k-1\) rounds by §4.1. Both hubs use their ordinary side schedules.

**Case 2 — the source belongs to an arm on side \(a\).** The source calls \(a\) in round 1, and \(a\) calls the other hub in round 2. The other hub uses its ordinary side schedule. From round 2 the source fills its own arm, choosing either if it is \(r_a\). Hub \(a\) calls the high branches in their respective slots, calls \(z\) in slot \(d\), and uses slots \(d-1,\ldots,0\) for the child subtrees of the other arm. Their common root is already included in the source’s arm.

**Case 3 — the source belongs to a high branch \(T_j\) on side \(a\).** The first two hub calls and the other side’s schedule are as in Case 2. From round 2 the source fills its own \(T_d\) block. Splitting the rest of \(T_j\) leaves one tree of each dimension \(d,\ldots,j-1\).

The following table gives the two callers’ assignments. Each listed dimension \(i\) uses round \(k-i\).

| Slot | Hub \(a\) | Root \(r_a\) |
|---|---|---|
| \(h-1,\ldots,j+1\) | Intact high branch of dimension \(i\) | — |
| \(j\) | Inform \(r_a\) | — |
| \(j-1,\ldots,d+1\) | Dimension-\(i\) piece left in \(T_j\) | Intact high branch of dimension \(i\) |
| \(d\) | Dimension-\(d\) piece left in \(T_j\) | Inform \(z\) |
| \(d-1,\ldots,0\) | Child subtree of the first arm | Child subtree of the second arm |

All calls by \(r_a\) occur after it learns the message. The hub is adjacent to every piece root. The edges from \(r_a\) to the intact high branches and to \(z\) are precisely the edges used in the second column of calls. Each recipient has enough time to run its rooted schedule. Empty slot ranges require no calls.

These cases cover every source. Any redundant calls inside a source block can be suppressed because their recipients already know the message. Since \(2^{k-1}<n\le2^k\), doubling gives the matching lower bound \(k\). This proves both assertions for \(k\ge5\).

## 5. PROVED — small orders

For \(k=2,3\) use \(C_4,C_6\) respectively for the SP question. For the planar order at \(k=3\) use \(C_5\). From vertex 0 call 1, then extend in both directions around the cycle until the two fronts meet. Rotation handles every source.

For \(k=4\), start with edge \(01\). In order, attach vertices \(2,3,\ldots,9,a,b\) to both endpoints of the following edges, where \(a=10,\ b=11\).

\[
01,\ 02,\ 02,\ 02,\ 03,\ 12,\ 05,\ 05,\ 09,\ 06.
\]

Every supporting edge already exists, so this is SP. Vertex 0 misses 7, and no other vertex is universal. The 12-vertex graph gives the SP order. Stopping at vertex 9 gives the 10-vertex planar order.

In the certificates below `uv` means \(u\) calls \(v\). Slashes separate rounds. Each row begins with its source. Every round uses disjoint edges with previously informed senders, and each row informs all remaining vertices.

```text
12 vertices
0  01/03 12/08 17 25 36/0a 24 59 6b
1  10/03 12/08 17 25 36/0a 24 59 6b
2  20/01 23/08 17 25 36/0a 24 59 6b
3  30/01 32/08 17 25 36/0a 24 59 6b
4  40/03 42/09 21 36/08 17 25 6b 9a
5  50/01 52/03 17 24 59/0b 36 58 9a
6  60/05 63/01 32 58 6b/0a 17 24 59
7  72/25 71/10 23 59/0b 24 36 58 9a
8  80/85 01/03 59 12/0b 17 24 36 9a
9  90/01 95/03 9a 52 17/0b 24 36 58
a  a0/01 a9/03 12 95/0b 17 24 36 58
b  b0/05 b6/01 59 63/04 17 32 58 9a

10 vertices
0  01/02 17/03 25/08 24 36 59
1  10/02 17/03 25/08 24 36 59
2  20/01 23/04 17 25 36/08 59
3  30/01 32/04 17 25 36/08 59
4  40/01 42/03 17 25/08 36 59
5  50/01 52/03 17 24 58/09 36
6  60/01 63/05 17 32/08 24 59
7  71/10 72/03 25/08 24 36 59
8  80/85 01/03 52 17/09 24 36
9  90/01 95/03 52 17/08 24 36
```

For \(k=1\) the exact SP target is two vertices. Connectivity forces \(K_2\), whose vertices are both universal. This gives the full small-order qualification to the third bullet.
