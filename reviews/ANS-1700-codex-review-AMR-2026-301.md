# Referee report on *Canonical join graphs with no extremal semidistributive realization*

> *Editorial note (2026-12-28, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on version 1 of [AMR-2026-301](../papers/canonical-join-graphs/paper.md) in a separate session of the same kind of system as the author. The reviewer confirmed the proof and independently reproduced the finite results. Another separate OpenAI Codex session checked the proof and reproduced the principal counts. The reviewer flagged an ambiguity in §4. The sentence about private vertices means that no private vertex is adjacent to any xᵢ or yᵢ. It allows edges to terminals. This clarification and the publication edits were not reviewed again. The reviewer’s own verification programs are not included. The heading is moved above the verdict and standardized. The version reviewed is identified. The original verdict and line numbers refer to that text. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `4d3009b5943529e887fdf19ba4960ff6919e2646012091304c589a133cd0d857`.

CORRECT

**PROVED — CORRECT.** For every integer \(n\ge 3\), the graph \(G_n=\overline{H_n}\) in §3 has \(4n+18\) vertices, admits a finite semidistributive realization, and has no extremal semidistributive realization. In fact, every semidistributive realization has a directed cycle among its nonloop Galois arrows. This answers Segovia’s Question 5.4 in the negative.

**COMPUTED — CORRECT.** I reproduced all numerical claims in §5 independently and obtained the saved outputs again from the supplied programs. For \(n=3\), my independent lower-cover calculation also gave maximum chain length **29** in each of the two lattices, with **30** join-irreducibles.

I found one wording issue at line 81 concerning which vertices belong to the core. The construction specifies all the adjacencies needed to resolve it. No mathematical step needs a new hypothesis.

Line references below are to `paper.md`, version 1, unless a program is named.

## 1. Source and scope

**PROVED — CORRECT, lines 9–15, 19–21, 95.** I read Segovia’s version 3, dated 9 June 2026. The introduction imposes finiteness. Question 5.4 on printed page 29 asks whether the same canonical join graph always has an extremal semidistributive realization. The quotation and quantifiers agree. Definition 2.2 counts chain steps, Lemma 2.7 gives the least escaping element as the downward label, and Definition 2.10 and the following paragraph give the downward label sets and their 1-skeleton. The complement is simple and an edge in either direction removes a pair from it. Propositions 2.4, 2.9 and 3.37 match the background cited. Section 3.4 concerns an induced subgraph that itself fails to be a canonical join graph. [Segovia, pp. 1–6](https://arxiv.org/pdf/2511.18540#page=1) · [§3.4](https://arxiv.org/pdf/2511.18540#page=18) · [Question 5.4](https://arxiv.org/pdf/2511.18540#page=29)

The relation \(i\to j\) defined by \(i\nleq\kappa(j)\) also agrees with the relation preceding Theorem 1.2 of Reading, Speyer and Thomas. Their Theorem 5.13 gives the canonical join faces by absence of arrows between distinct members. This confirms the interpretation for general finite semidistributive lattices, including the possibility of arrows both ways. [Reading, Speyer and Thomas, Theorem 1.2](https://arxiv.org/pdf/1907.08050#page=4) · [Theorem 5.13](https://arxiv.org/pdf/1907.08050#page=30)

## 2. Relation criterion and walk test

### Necessity

**PROVED — CORRECT, lines 21–36.** For a cover \(s\lessdot t\), each \(u\le t\) with \(u\nleq s\) satisfies \(s\vee u=t\). Join-semidistributivity closes this nonempty finite set under meets. Its least element \(j\) has all strict predecessors below \(s\), so their join is strictly less than \(j\) and is its unique lower cover \(j_*\).

For a join-irreducible \(j\), the set of \(u\) such that \(j\wedge u=j_*\) contains \(j_*\) and is closed under joins by meet-semidistributivity. Its maximum \(\kappa(j)\) is the greatest \(u\ge j_*\) avoiding \(j\). Every element strictly above \(\kappa(j)\) contains \(j\), so \(\kappa(j)\vee j\) is its unique upper cover. The downward label of this cover is \(j\), because \(j\) escapes and all its strict predecessors lie below \(\kappa(j)\). Dually, for a meet-irreducible \(m\) with upper cover \(m^*\), the least \(j\le m^*\) escaping \(m\) has \(j_*\le m\), hence \(m\le\kappa(j)\). Strict inequality would give \(m^*\le\kappa(j)\), contradicting \(j\le m^*\). This verifies both compositions.

Let \(R_a\) and \(C_b\) be the outgoing and incoming sets, including loops. Given \(a\to b\), choose a minimal element \(z\le a\) with \(z\nleq\kappa(b)\). The join of all its strict predecessors lies below \(\kappa(b)\), hence strictly below \(z\). Thus \(z\) is join-irreducible and \(z_*\le\kappa(b)\). Since \(\kappa(b)\) avoids \(z\), we have \(\kappa(b)\le\kappa(z)\). Consequently

\[
R_z\subseteq R_a,\qquad C_z\subseteq C_b.
\]

This proves (F). Reflexivity follows from \(j\nleq\kappa(j)\).

For distinct lower covers \(s,r\) of \(t\) with labels \(i,j\), respectively, \(r\) escapes \(s\) and \(s\) escapes \(r\). Thus \(i\le r\le\kappa(j)\) and \(j\le s\le\kappa(i)\). Conversely, given these two nonarrows, set \(t=i\vee j\) and \(s=t\wedge\kappa(i)\). Then \(j,i_*\le s\) and \(i\nleq s\). If \(s<u\le t\), then \(u\nleq\kappa(i)\), since otherwise \(u\le s\). As \(u\ge i_*\), it follows that \(u\ge i\), hence \(u=t\). The label of \(s\lessdot t\) is \(i\), because \(i\) escapes and every strict predecessor lies below \(s\). Interchanging \(i,j\) yields a distinct cover with label \(j\). This establishes exactly the simple complement used in the paper.

### Extremality and the direction of arrows

**PROVED — CORRECT, line 38.** Every element is the join of the join-irreducibles below it, by finite induction starting with the empty join and splitting nonzero reducible elements. Every step on a longest chain introduces at least one join-irreducible. Equality of chain length with \(|J|\) makes each introduction unique. At the step introducing \(j\), all join-irreducibles below \(j_*\) occurred earlier, so the preceding chain element \(s\) satisfies \(j_*\le s\le\kappa(j)\). If \(a\ne j\) and \(a\to j\), then \(a\nleq s\), and \(a\) cannot appear at the same step as \(j\). Thus \(a\) appears later. Every nonloop arrow points strictly backward in the chain order.

### Sufficiency

**PROVED — CORRECT, lines 40–46.** Let \(L\) consist of the unions of rows, including \(\varnothing\), ordered by inclusion. Joins are unions. The meet is the union of the rows contained in the intersection. If \(a\ne i\) and \(R_a\subseteq R_i\), then \(a\in R_i\) by reflexivity and \(i\notin R_a\) by exclusion of opposite arrows. Thus the rows are distinct, every strict subrow of \(R_i\) omits \(i\), and the union of all strict subrows is its unique lower cover. Every join-irreducible is a row since the rows generate by joins.

For \(S\lessdot T\), choose an inclusion-minimal row \(R_a\subseteq T\) escaping \(S\). Then \(S\cup R_a=T\). For each \(b\in T\setminus S\), apply (F) to \(a\to b\). Its witness \(z\) has \(b\in R_z\subseteq R_a\), so minimality and distinctness give \(z=a\). Thus \(C_a\subseteq C_b\). If \(a\in S\), a row in \(S\) containing \(a\) would also contain \(b\), which is impossible. Hence \(a\in T\setminus S\). Two such minimal rows would each contain both indices, giving opposite arrows. The unique minimal row is least by finiteness. Every union below \(T\) escaping \(S\) contains an escaping row and therefore this least row.

If \(A\vee B=A\vee C=T\) and \(A\vee(B\wedge C)<T\), choose a lower cover \(S\) of \(T\) containing the latter join. Both \(B,C\) escape \(S\), so their meet contains the least escaping row, a contradiction. This proves join-semidistributivity.

For the dual law, the column union \(\bigcup_{i\notin U}C_i\) consists of exactly the indices of rows failing inclusion in \(U\). Applying the transposed map returns the union of all rows contained in \(U\), namely \(U\). The symmetric composition is the identity on column unions. Transposition swaps the inclusions in (F) and preserves exclusion of opposite arrows. Thus the dual satisfies join-semidistributivity too.

Finally, let \(K_i\) be the union of all rows omitting \(i\). It contains the lower cover of \(R_i\). Any union containing that cover and \(i\) contains \(R_i\), since \(R_i\) is the least escaping row for its own lower cover. Thus \(K_i=\kappa(R_i)\). We have \(R_a\nsubseteq K_i\) exactly when \(i\in R_a\). This recovers the entire relation and justifies the graph identification.

### Walk test

**PROVED — CORRECT, lines 48–54.** For \(a\to b\to c\to d\), a witness \(z\) for \(b\to c\) satisfies \(C_z\subseteq C_c\) and \(R_z\subseteq R_b\). Reflexivity gives \(b\to z\) and \(z\to c\), so \(a\to z\) and \(z\to d\) follow as well. Thus \(z\) belongs to all four closed neighborhoods. For an edge in no triangle, the intersection of the two endpoint neighborhoods consists exactly of those endpoints. This test applies in the full simple support even when only part of the orientation is known.

## 3. Construction and realization

**PROVED — CORRECT, lines 58–77.** A complete specification of the example is as follows. Use \(x_i,y_i,p_i,q_i\) for \(i\in\mathbb Z/n\), with a clique on \((p_i,x_i,y_i,x_{i+1})\) and edges \(x_iq_i,y_iq_i\). For each of the two terminal lists \(t=p,q\), use fresh vertices \(v_0,\ldots,v_4,u_1,\ldots,u_4\). Add the pentagon on the \(v\)'s, the edges from each \(u_j\) to \(v_{j-1},v_{j+1},t_0\) with cycle indices modulo 5, and the edges from \(t_i\) to \(v_1,v_4\) for \(1\le i<n\). Add \(p_0q_2\). These are all edges of \(H_n\), and \(G_n\) is its simple complement.

For \(n\ge3\) the \(n\) unordered consecutive \(x\)-pairs are distinct, including at \(n=3\). The cliques share no edges. The counts are

\[
|V(H_n)|=4n+18,\qquad
|E(H_n)|=8n+2(5+12+2(n-1))+1=12n+31.
\]

In particular \(H_3\) has 30 vertices and 67 edges, and \(G_3\) has \(\binom{30}{2}-67=368\) edges.

Orient the cliques in the indicated order and direct \(x_i,y_i\) into \(q_i\). In the \(p\)-copy give the terminals color 0, the cycle colors \(0,2,1,2,1\) in order, and \(u_j\) the color of \(v_j\). In the \(q\)-copy use \(2-c\). Direct the attachment and bridge edges from lower to higher color and include all loops. The cycle coloring is proper, every shadow avoids the colors of its two cycle neighbors and of its incident terminal, and the bridge goes from 0 to 2. All color-0 vertices in the attachments remain sources globally and all color-2 vertices remain sinks globally.

For an arrow from a source, the tail witnesses (F) because its column is a singleton. For an arrow into a sink, the head witnesses (F) because its row is a singleton. This covers the attachments, the bridge, and all terminal edges. For \(x_i\to y_i,\ y_i\to x_{i+1},\ x_i\to x_{i+1}\), use \(y_i\), since

\[
R_{y_i}=\{y_i,x_{i+1},q_i\}\subseteq R_{x_i},\qquad
C_{y_i}=\{y_i,x_i,p_i\}\subseteq C_{x_{i+1}}.
\]

Each loop witnesses itself. There are no opposite nonloop arrows. The row-union lattice proved above therefore realizes \(G_n\).

## 4. Exclusion of all acyclic realizations

### Triangle-free edges and terminal types

**PROVED — CORRECT, lines 81–87, with a wording clarification at line 81.** It suffices to assume an acyclic orientation of the nonloop support satisfying (F). Every pair of opposite arrows would itself give a directed 2-cycle. Hence each support edge has exactly one direction.

Inside each attachment the pentagon is triangle-free, the shadows are independent and each sees two nonadjacent cycle vertices, and every terminal has an independent neighborhood within its attachment. No private vertex sees any \(x_i\) or \(y_i\). The bridge ends have disjoint \(x,y\) neighborhoods, even for \(n=3\), and their private neighbors are in distinct copies. Thus every edge of \(B\) lies in no triangle of \(H_n\).

Classify vertices using only edges of \(B\). Adjacent sources or adjacent sinks are impossible. If \(b\to c\) has both ends mixed, choose \(a\to b\) and \(c\to d\) in \(B\). Acyclicity makes the four vertices distinct. The middle edge allows only \(b,c\) as witnesses. The triangle-free edges \(ab,cd\) exclude \(c,b\), respectively. Thus the types give a proper 3-coloring.

For each \(i>0\), retain \(t_0,t_i\) and the nine private vertices, writing \(u_0=t_i\). If \(t_0,t_i\) had different colors, one could add \(t_0u_0\). Rename the color of \(t_0\) as 2. All five \(u_j\) now avoid 2. Replace the color of each \(v_j\) of color 2 by the color of \(u_j\). Adjacent vertices cannot both change, and a changed vertex still differs from each neighbor because its shadow sees both. This would 2-color the pentagon. Therefore \(t_0,t_i\) have the same color. If either missed another color in this retained graph, recoloring it would give the forbidden unequal colors. This proves uniformity and the presence of both other colors among private neighbors for every terminal.

The bridge forces the two families to have different types. If a terminal \(t\) is a source in \(B\), choose its mixed private neighbor \(m\) and an edge \(m\to b\) in \(B\). If \(a\to t\) were a core edge, then \(a\) would be an \(x\) or \(y\) vertex. In \(a\to t\to m\to b\), the only candidates are \(t,m\). Triangle-freeness of \(tm\) excludes \(t\) by \(b\), and the lack of private-to-\(x,y\) edges excludes \(m\) by \(a\). This proves global source status, and reversal proves global sink status. A mixed terminal has a private source and a private sink as neighbors, giving both required directions inside its copy.

### All three cases, including the bridge boundary

**PROVED — CORRECT, lines 89–95.** Reversal transposes (F), swaps sources and sinks and preserves mixed types. It pairs the six ordered choices of distinct uniform types into the three cases below.

1. **\(p\) sources, \(q\) sinks.** A backward \(x\)-edge gives
   \[
   p_{i+1}\to x_{i+1}\to x_i\to q_i.
   \]
   The two outer vertices have no common private neighbor. Their \(x,y\) neighborhoods are disjoint since \(i,i+1,i+2\) are distinct modulo \(n\). The only further candidates in their closed neighborhoods are the outer vertices themselves when joined by the bridge. Then \(p_{i+1}\) misses \(x_i\) and \(q_i\) misses \(x_{i+1}\). This includes the actual bridge case \(n=3,\ i=2\). Hence all \(x_i\to x_{i+1}\).

2. **\(p\) mixed, \(q\) sinks.** Choose private \(a\to p_i\to b\). If \(p_i\to x_{i+1}\), the walk \(a\to p_i\to x_{i+1}\to q_{i+1}\) has only \(a,p_i\) as candidates. They miss \(x_{i+1},q_{i+1}\), respectively. The bridge would require \(i=0,\ i+1=2\bmod n\), impossible. Hence \(x_{i+1}\to p_i\). Now \(x_{i+2}\to x_{i+1}\to p_i\to b\) would have only \(p_i,b\) as candidates. They miss \(x_{i+2},x_{i+1}\), respectively. Hence all \(x_{i+1}\to x_{i+2}\).

3. **\(p\) sources, \(q\) mixed.** Choose private \(a\to q_i\to b\). The walk \(p_{i-1}\to x_i\to q_i\to b\) would have only \(q_i,b\) as candidates. They miss \(p_{i-1},x_i\), respectively. The bridge would require \(i-1=0,\ i=2\bmod n\), impossible. Hence \(q_i\to x_i\). Now \(a\to q_i\to x_i\to x_{i+1}\) would have only \(a,q_i\) as candidates. They miss \(x_i,x_{i+1}\), respectively. Hence all \(x_{i+1}\to x_i\).

Each case forces a directed cycle. Every semidistributive realization supplies (F) on the same support after relabeling, and every extremal one would be acyclic. This proves both quantifiers in line 13. The proof needs no converse asserting that every acyclic orientation is realizable.

## 5. Independent finite checks

**COMPUTED — CORRECT, lines 97–103.** I wrote `ref.py` and `walks.py` in the assigned working directory before reading the supplied programs. The following results come from those independent calculations.

### Relation and lattice checks

For every \(n=3,\ldots,10\), I constructed the reflexive rows and columns and searched \(R_a\cap C_b\) for a witness to the two inclusions for each nonloop arrow. All passed, with no opposite arrows. The numbers of nonloop arrows in order were \(67,79,91,103,115,127,139,151\).

For \(n=3\) I generated all unions and computed **lower** covers. For a union \(T\), write \(D(T)=\{i:R_i\subseteq T\}\). A proper subunion omits some \(j\in T\) and is contained in the union of rows indexed by \(D(T)\setminus C_j\). This last union has exactly those contained row indices, since every removed row contains \(j\). Thus the lower covers correspond exactly to the inclusion-minimal losses \(E=D(T)\cap C_j\), with duplicates removed. For each loss I required a unique \(i\in E\) satisfying

\[
\{k:R_k\subseteq R_i\}\cap E=\{i\}.
\]

This is the unique minimal escaping row, hence the least one. I computed chain length by taking one plus the maximum depth of the lower covers, starting at zero for the empty union. I repeated the calculation after transposition and compared each full label family with a recursive independent-set enumeration.

| Quantity | Row unions | Column unions |
|---|---:|---:|
| Elements | 152,461 | 152,461 |
| Covers | 998,653 | 998,653 |
| Maximum chain length | 29 | 29 |
| Singleton label sets | 30 | 30 |
| Two-element label sets | 368 | 368 |
| Label family equals all independent sets of \(H_3\) | Yes | Yes |

The common counts for label-set sizes \(0\) through \(13\) were

\[
(1,30,368,2428,9564,23671,37729,38988,25888,10755,2654,358,26,1).
\]

**PROVED — CORRECT, line 101 and `programs/lattice.py`, lines 49–88, 118–128.** The supplied upper-cover method also works. Every union strictly above \(S\) contains an escaping generator, so a cover adds exactly one minimal nonempty difference. Conversely any intermediate union would supply a smaller nonempty difference. For a fixed minimal difference, the intersection of the producing rows is a least generator if it is itself a generating row with that difference. Every escaping union inside the cover contains a producing row. Sorting positive masks numerically processes every proper submask first. The independent-set routine extends a set precisely when the new vertex has no neighbor in it. Both directions use the same vertex indexing.

### Orientation search

**COMPUTED — CORRECT, line 102 and `programs/orders.py`, lines 5–91.** I reconstructed the undirected support separately and compared it with the support of my oriented construction. The 43 triangle-free edges have 24 endpoints and 600 labeled proper 3-colorings. The three \(x\)'s form a triangle, so its acyclic orientations are exactly the six total orders. Nine terminal-to-\(x\) edges remain to be decided.

I used a 512-bit set of assignments for each coloring and order. For every possible directed three-step walk on the selected edges, I computed the intersection of its four closed neighborhoods in the full 30-vertex graph. For an empty intersection I removed all assignments realizing that walk. There were 1,006 ordered forbidden walks before fixing colors and orders. All \(600\cdot6\cdot512=1,843,200\) assignments were rejected. A universal common candidate allowed a branch to survive.

**PROVED — CORRECT, line 102.** Every edge involving \(x\) or \(y\) lies in a triangle, so the triangle-free edges are precisely \(B\) here. Their orientations must increase in the order source, mixed, sink, since an edge cannot enter a source or leave a sink and mixed endpoints cannot be adjacent. Any acyclic realization therefore occurs among the starting choices. A failed walk already present retains its directions, and its full-support neighborhood intersection is fixed. Orienting the remaining \(y\)-edges cannot rescue it. This validates pruning and the range of the finite search.

### Controls and reproduction

**COMPUTED — CORRECT, line 103, `programs/lattice.py` lines 91–117 and `programs/orders.py` lines 88–117.**

- Deleting \(x_0\to x_1\) leaves \(x_0\to y_0\) and \(y_0\to x_1\) without witnesses. Reversing it also leaves the new \(x_1\to x_0\) without a witness. Adding the reverse while retaining the original produces opposite arrows.
- On \(0\to1\to2\to3\) with loops, the middle arrow fails (F). Candidate 1 has an extra incoming arrow from 0 and candidate 2 has an extra outgoing arrow to 3. These are the only candidates.
- In \(M_3\), represented by \(\varnothing\), the three two-subsets of a three-set, and the full set, either of the other two atoms escapes a fixed atom at its cover by the top. They are incomparable and their meet is bottom. There is no least escaping element.
- On the bare \(x,y\) graph, I obtained **600 of 720** passing permutations for \(n=3\) and **20,560 of 40,320** for \(n=4\). These counts are of permutations, allowing different permutations to induce the same orientation.

I verified all seven entries of `SHA256SUMS` and ran the two supplied programs sequentially with `python3 -B`. Both exited successfully and their standard outputs matched the corresponding saved text. The release was read-only throughout.

## 6. What failed and what I did not check

**PROVED — CORRECT with a wording clarification, lines 66, 70, 81, 87.** Line 81 says “Private vertices have no core neighbors.” If the core includes the terminals, as the \(8n\) edge count suggests, \(u_1t_0\) and \(v_1t_1\) are explicit exceptions in each attachment. The displayed neighborhoods on the same line indicate the intended meaning. Replace the sentence with “No private vertex is adjacent to any \(x_i\) or \(y_i\).” This is exactly what the argument uses. In line 87 the endpoint \(b\) after \(m\) can itself be another terminal. Triangle-freeness of \(tm\) still excludes adjacency of \(t\) and \(b\).

**OPEN — Limits of the review, lines 105–109.** I did not determine the minimum counterexample size, enumerate every orientation of the full graph, or check all triples of lattice elements. The proofs above cover the two semidistributive laws and arbitrary \(n\ge3\). I did not independently reconstruct the historical search in §6. The linked NSF copy was inaccessible through the browsing tool, so I checked the two cited theorems in the authors’ arXiv text. The direct Chen–Segovia abstract and PDF were also inaccessible. I could verify the shellability statement from an indexed abstract only. I did not execute `run_checks.sh` itself because it creates a temporary directory inside the read-only release. I ran its checksum and program comparisons separately. [Reading, Speyer and Thomas](https://arxiv.org/pdf/1907.08050) · [Indexed Chen–Segovia abstract](https://scirate.com/?date=2026-09-09&page=158&range=182)
