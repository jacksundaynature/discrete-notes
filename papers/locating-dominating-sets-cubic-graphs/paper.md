# Locating-dominating sets in connected cubic graphs

2026-12-27 (version 1)

> **Status.** AMR-2026-219, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text. Google Gemini identified a gap in a draft ([GEM-038](../../reviews/GEM-038-gemini-review-219.md)) and found the corrected version 1 correct ([GEM-041](../../reviews/GEM-041-gemini-review-219.md)). Anthropic Claude commissioned the report. No human has checked anything. There is no formal proof and no claim of novelty.

## Abstract

We study Open Problems 22 and 23 of Chakraborty, Hakanen and Lehtilä [1]. In a connected twin-free cubic bipartite graph of order $`n`$ other than the cube, we prove that a locating-dominating set of size at most

```math
\frac n2-\left\lceil\frac{n}{16382}\right\rceil
```

exists. The proof replaces three vertices on one side by two on the other and packs these exchanges at separated centers. We construct twin-free examples of density $`3/7`$ and examples with twins of density tending to $`4/9`$, both in the bipartite class. A computation through order 18 finds five connected cubic graphs up to isomorphism attaining half the order. The existence of infinite equality families and the sharp asymptotic bounds in the two classes of [1] remain unresolved here.

## 1. Questions and notation

All graphs are finite, undirected and simple. Write $`N(v)`$ for the neighbors of $`v`$ and $`N[v]=N(v)\cup\{v\}`$. Open twins have equal open neighborhoods, closed twins equal closed neighborhoods. A twin-free graph has neither. For $`D\subseteq V(G)`$ the trace of $`v`$ is $`I_D(v)=N(v)\cap D`$. A **locating-dominating set** (LD-set) requires nonempty, pairwise distinct traces on the vertices outside $`D`$. Write $`\gamma^{\mathrm{LD}}(G)`$ for its minimum size (the LD-number). Every superset of an LD-set is an LD-set, since restricting the remaining traces to the old set preserves domination and all distinctions.

Chakraborty, Hakanen and Lehtilä ask the following questions in [Section 5, p. 22 of the second arXiv version](https://arxiv.org/pdf/2406.19278#page=22).

**Problem 22** asks whether infinitely many pairwise nonisomorphic connected cubic graphs attain half their order as LD-number.

**Problem 23** asks for the asymptotically sharp upper bound on the LD-number of connected cubic graphs of order at least ten.

They consider both allowing twins and forbidding them. For the upper bounds in Section 4 we use their Corollary 18 as a published input. It gives $`\gamma^{\mathrm{LD}}(G)\le n/2`$ for a connected cubic graph of order $`n`$ other than $`K_4`$ and $`K_{3,3}`$. [Corollary 18, p. 19](https://arxiv.org/pdf/2406.19278#page=19)

## 2. A saving in the twin-free bipartite case

**Theorem 1 (proved).** Let $`G`$ be connected, twin-free, cubic and bipartite, with parts $`A,B`$. Put $`m=|A|=|B|=n/2`$, by counting edges. The cube $`Q_3`$ has LD-number four. Every other such graph satisfies

```math
\gamma^{\mathrm{LD}}(G)\le m-\lceil m/8191\rceil .
```

**Proof.** Call the elements of $`A`$ letters and the vertices of $`B`$ rows, identifying each row with its three neighbors. Write $`abc`$ for $`\{a,b,c\}`$. Rows are distinct and every letter occurs in three rows. No pair of letters occurs together three times, since they would be open twins. Call a letter saturated once all three of its rows have been specified. In the graph $`H`$ on the letters, join two letters if they occur together. It is connected since every two-step segment from $`A`$ to $`A`$ along a path in $`G`$ gives a step in $`H`$.

### The exchange

Start with the LD-set $`A`$. Take two rows $`P,Q`$ through a letter $`a`$, choose $`x\in P\setminus Q`$ and $`y\in Q\setminus P`$, and replace $`a,x,y`$ by $`P,Q`$. The removed letters see $`\{P,Q\},\{P\},\{Q\}`$, respectively. The other outside vertices are unselected rows, whose traces lie in $`A`$. Thus the exchange succeeds precisely when the unselected rows have distinct nonempty remainders after deletion of $`a,x,y`$. Call $`a`$ a **good center** if some such exchange succeeds.

Write $`x\sim_F y`$ for distinct letters if there are rows $`xuv,yuv`$. Call this a conflict. A row through $`x`$ can witness at most one conflict for $`x`$, since the opposite pair $`uv`$ occurs at most twice. An empty remainder requires the unselected row $`axy`$. Two distinct rows with equal remainders have symmetric difference contained in $`\{a,x,y\}`$ and of positive even size, hence of size two. They witness a conflict between removed letters. In particular it suffices that $`axy`$ be absent and the removed letters be pairwise nonconflicting.

### Finding a good center

We show that every letter $`a`$ lies within distance two in $`H`$ of a good center unless $`G=Q_3`$ up to isomorphism. Let $`t(a)`$ count the letters occurring twice with $`a`$. Delete $`a`$ from its three rows to obtain three distinct pairs. Each intersection of two pairs accounts for at most one repeated letter, and none belongs to all three. This gives the four patterns below, up to relabeling. Letters in each initial pattern are distinct.

**Case 1, $`t(a)=0`$.** The rows are $`axy,ade,afg`$. Call $`xy,de,fg`$ the groups. A member $`z`$ is unavailable if it conflicts with $`a`$, equivalently if some row consists of $`z`$ and a different whole group. For each such row draw an arrow from the group of $`z`$ to the other group, labeled by $`z`$. Each group receives at most one arrow by the pair bound. Two available letters from different groups that do not conflict give the required exchange at $`a`$, using their rows through $`a`$.

Each available letter has at most two conflicts with available letters of other groups. Its row through $`a`$ cannot witness one, since the partner of that letter in the group occurs only once with $`a`$. Each other row witnesses at most one. Moreover, if $`xde`$ gives an incoming arrow to $`de`$, conflicts of $`d,e`$ with an available outside letter $`z`$ via that row require $`zxe`$ or $`zxd`$, respectively. At most one member can use that row this way, since $`x`$ already occurs in $`axy,xde`$ and the two required rows would be distinct.

Let $`h`$ count unavailable letters. There are at most three arrows, so $`h\le3`$.

- If $`h\le2`$, at least four letters are available. With at least five, any one has at least three available partners outside its group. With four of types $`2,1,1`$, a singleton has three partners. In either case at least one partner works. For types $`2,2,0`$, both unavailable letters label arrows from the empty group, necessarily one to each full group. In a full group some member cannot use the incoming row for a conflict with either available partner, leaving just one row for two partners.
- If $`h=3`$, each group receives one arrow and each unavailable letter labels exactly one. For types $`2,1,0`$, write $`de`$ for the full group and $`zz'`$ for the group with only $`z`$ available. Its incoming row is $`wzz'`$. A conflict of $`z`$ with $`d`$ or $`e`$ via this row would need $`dwz'`$ or $`ewz'`$. But $`z'`$ occurs in $`azz'`$, in $`wzz'`$ and in its outgoing row. The latter contains a whole group besides $`z'`$, whereas the unavailable $`w`$ belongs to the empty group. Neither required row exists. Thus only one row remains for two partners.
- For $`h=3`$ of types $`1,1,1`$, the arrows form a directed three-cycle, since each group sends and receives one and loops are impossible. Relabel so the arrow rows are $`xde,dfg,fxy`$. The unavailable letters $`x,d,f`$ are saturated. The row $`fxy`$ cannot witness a conflict of $`y`$ with $`e`$ or $`g`$, since no further row contains $`f,x`$ together. Again $`y`$ has only one remaining row for two partners.

Thus $`a`$ is good.

**Case 2, $`t(a)=1`$.** The rows are $`abx,aby,acd`$. Continue to call a letter available if it does not conflict with $`a`$.

If $`bcd`$ occurs, $`b`$ is saturated. A conflict of $`x`$ with $`a`$ would need $`bxy`$ or $`xcd`$. The former is impossible by saturation and the latter would make $`c,d`$ twins in $`acd,bcd,xcd`$. Likewise $`y`$ is available. A conflict of $`c`$ with $`a`$ would need $`bcx`$ or $`bcy`$, both impossible. Neither $`acd`$ nor $`bcd`$ can witness a conflict of $`c`$ with $`x,y`$, since the opposite pairs $`ad,bd`$ occur only once. Choose a letter from $`x,y`$ avoiding the at most one conflict from the last row of $`c`$. Remove it with $`a,c`$ and select its row through $`a`$ and $`acd`$.

Suppose $`bcd`$ is absent. Then $`a,b`$ do not conflict. At most one of $`c,d`$ conflicts with $`a`$, since that requires the last row at $`b`$ to be one of $`bcx,bcy,bdx,bdy`$. If both are available, at most one conflicts with $`b`$. Indeed, the pairs $`ax,ay`$ occur only once each, so both conflicts would need $`buv,cuv,duv`$, making $`u,v`$ twins. Select $`abx,acd`$ and remove $`a,b`$ and an available nonconflicting choice from $`c,d`$.

Otherwise relabel to have $`bcx`$, leaving $`d`$ available. If $`b,d`$ do not conflict, use the same exchange with $`d`$. If they conflict, the only possible witness opposite $`bcx`$ is $`dcx`$. We now have

```math
abx,\quad aby,\quad acd,\quad bcx,\quad dcx.
```

These saturate $`a,b,c,x`$. Write the last row through $`d`$ as $`duv`$. Both $`u,v`$ avoid those four saturated letters. **Order them so that $`u\ne y`$**, possible since they are distinct. At center $`d`$ select $`acd,duv`$ and remove $`d,c,u`$. The rows $`bcx,dcx`$ leave $`bx,x`$. The two other rows through $`u`$ are outside the display because $`u\ne y`$, and avoid $`a,b,c,x,d`$ by saturation. They leave distinct pairs avoiding $`b,x`$. All other unselected rows have size three. Thus $`d`$ is a good neighbor of $`a`$.

**Case 3, $`t(a)=2`$.** The rows are $`abc,abd,ace`$. If $`bcd`$ occurs, select $`abc,ace`$ and remove $`a,b,e`$. The rows $`abd,bcd`$ leave $`d,cd`$. The two remaining rows through $`e`$ avoid the saturated $`a,b,c`$ and leave distinct pairs different from $`cd`$. No other unselected row changes. For $`bce`$ interchange $`b,c`$ and $`d,e`$.

Suppose both $`bcd,bce`$ are absent. Select $`abd,ace`$ and remove $`a,d,e`$. The row $`abc`$ alone leaves $`bc`$. Rows containing both $`d,e`$ leave distinct singletons, since $`a`$ is saturated and rows are distinct. Two further rows losing the same one letter cannot coincide after deletion. Thus failure requires $`duv,euv`$. Here $`u,v`$ lie outside $`\{a,b,c,d,e\}`$ since $`a`$ is saturated and $`b,c`$ have only one incidence left each. If either $`d`$ or $`e`$ has $`t\le1`$, Cases 1 and 2 give a good center within distance two of $`a`$.

Otherwise the last row through $`d`$ must repeat two letters from the disjoint pairs $`ab,uv`$, one from each by row distinctness. Since $`a`$ is saturated, this row is $`bdf`$ for $`f\in\{u,v\}`$. Similarly the last row through $`e`$ is $`ceg`$ for $`g\in\{u,v\}`$. Select $`abc,ace`$ and remove $`a,b,e`$. The complete list of changed unselected rows is

```math
abd\mapsto d,\qquad bdf\mapsto df,\qquad ceg\mapsto cg,\qquad euv\mapsto uv .
```

These remainders are distinct even if $`f=g`$, and all untouched rows have size three.

**Case 4, $`t(a)=3`$.** The rows are $`abc,abd,acd`$. If $`bcd`$ occurs, these four rows saturate all four letters. Connectivity gives the cube, which is $`K_{4,4}`$ minus a perfect matching (pair opposite binary triples). Otherwise the last row at $`b`$ contains neither $`a`$ nor both of $`c,d`$. If it misses both $`c,d`$, then $`t(b)=1`$ and Case 2 suffices. If it contains just $`c`$, the rows at $`b`$ are $`bac,bad,bcu`$ with $`acd`$ present, exactly the first subcase of Case 3 after relabeling. The choice of $`d`$ instead of $`c`$ is symmetric. This proves the distance claim.

### Packing the exchanges

Take an inclusion-maximal set $`S`$ of good centers at pairwise distances at least five in $`H`$. Every good center lies within four steps of $`S`$, so the radius-six balls about $`S`$ cover $`A`$. The first step from a root gives at most six neighbors. At distance $`j\ge1`$, a row joining a vertex to its predecessor on a shortest path has a third letter at distance at most $`j`$. Only the other two rows can lead forward, giving at most four new neighbors per vertex. Each ball therefore contains at most

```math
1+6\sum_{i=0}^5 4^i=8191
```

letters, so $`|S|\ge\lceil m/8191\rceil`$.

Make one successful exchange per center. Each removed triple lies within one step of its center, so different triples are at distance at least three. No row meets two triples. Each selected row meets its own triple, so row selections are disjoint and each removed letter keeps its local trace. These nonempty traces in $`B`$ distinguish all removed letters. Unselected rows have nonempty traces in $`A`$. Changed rows have size below three after deletion, so cannot collide with untouched rows. Within an exchange the local test applies. Across exchanges a common surviving letter in two changed rows would put two removed letters at distance at most two, impossible. This gives an LD-set of size $`m-|S|`$.

Finally a part of the cube is an LD-set. Three selections on one side leave the fourth vertex there undominated. A split of one and two gives the two outsiders opposite the single selection only one possible nonempty trace. Monotonicity thus excludes every size below four. This proves Theorem 1. $`\square`$

## 3. Two exact families

**Theorem 2 (proved).** For any connected cubic graph $`H`$ of order $`h`$, replace each vertex by a block with center $`c`$, ordinary vertices $`x_1,x_2,x_3`$ and ports $`p_1,p_2,p_3`$. Join $`c`$ to every $`x_i`$, and $`x_i`$ to $`p_j`$ for $`i\ne j`$. Assign the three incident edges bijectively to the ports at each vertex and join the assigned ports at the ends of each edge. The resulting graph $`T(H)`$ is connected, twin-free and cubic, and satisfies

```math
|V(T(H))|=7h,\qquad \gamma^{\mathrm{LD}}(T(H))=3h.
```

If $`H`$ is bipartite, so is $`T(H)`$.

**Proof.** Each block is a cube with one vertex deleted. The added matching completes all degrees, and connectivity follows from $`H`$. A triangle could use at most one matching edge, and one edge cannot take a cycle out of a block and back. The blocks are bipartite, so there are no triangles and hence no adjacent vertices with equal closed neighborhoods. Within a block the ordinary vertices have distinct neighborhoods containing $`c`$, the center sees just the three ordinary vertices, and the ports have distinct internal pairs and an external neighbor each. Across blocks every vertex sees at least two vertices of its own block and at most one of any other. This excludes open twins. For a bipartite base give all ports and the center the color of the base vertex, and ordinary vertices the opposite color. This respects every edge.

Selecting all ordinary vertices gives the center a triple and the ports three different pairs within each block. The blocks use disjoint trace coordinates. Conversely a block with at most two selections could be augmented to exactly two by monotonicity. External selections can help only ports. The following list covers all pairs.

- Two ports leave the center undominated.
- Two ordinary vertices leave the third ordinary vertex undominated.
- The center and one ordinary vertex leave the other two ordinary vertices with trace $`\{c\}`$.
- The center and a port give both ordinary neighbors of that port the same trace.
- An ordinary vertex and a port leave two ordinary vertices with at most the one nonempty trace consisting of that port.

Each block therefore costs at least three. $`\square`$

For example, take two cycles of length $`s\ge3`$ with corresponding vertices joined. Assign ports $`1,2,3`$ in order to predecessor, successor and the edge between cycles. This gives order $`14s`$ and LD-number $`6s`$, with a bipartite graph for every even $`s\ge4`$.

**Theorem 3 (proved).** For $`k\ge2`$ take blocks indexed modulo $`k`$, each a complete bipartite graph between $`\{a_i,x_i,y_i\}`$ and $`\{b_i,u_i,v_i\}`$ with the edge $`a_ib_i`$ deleted. Add $`b_i a_{i+1}`$ for every $`i`$. This connected cubic bipartite graph $`R_k`$ has order $`6k`$ and

```math
\gamma^{\mathrm{LD}}(R_k)=3k-\lfloor k/3\rfloor .
```

**Proof.** The connecting edges restore the missing degrees and preserve the displayed bipartition. Even at $`k=2`$ they have distinct endpoints. Each LD-set must meet both open twin pairs $`x_i,y_i`$ and $`u_i,v_i`$ in every block, since unselected twins have equal traces. Call $`a_i,b_i`$ ports.

Fix an LD-set $`D`$. Let $`q`$ blocks have exactly two selections and $`r`$ have at least four. In a two-selection block we can name the choices $`x_i,u_i`$. Then $`y_i,v_i`$ see just $`u_i,x_i`$, respectively. To distinguish $`a_i`$ from $`y_i`$ and $`b_i`$ from $`v_i`$ requires selection of $`b_{i-1},a_{i+1}`$. All $`2q`$ required ports are distinct, since each port has just one external edge. A three-selection block contributes at most one port. Hence

```math
2q\le(k-q-r)+2r=k-q+r,\qquad
|D|\ge 2q+3(k-q-r)+4r=3k-q+r.
```

Thus $`3(q-r)\le k-2r\le k`$, proving the lower bound.

For the converse select $`x_i,u_i`$ everywhere. Leave both ports unselected in blocks $`3j`$ for $`0\le j<\lfloor k/3\rfloor`$. In each remaining block select the port facing such a block if possible, otherwise $`a_i`$. With at least two intervening blocks between successive marked positions around the cycle whenever any are marked, the requirements never compete. For $`k=2`$ there are no marked positions.

In a marked block the traces at $`y_i,v_i,a_i,b_i`$ are

```math
\{u_i\},\qquad\{x_i\},\qquad\{u_i,b_{i-1}\},\qquad\{x_i,a_{i+1}\}.
```

With $`a_i`$ selected the traces at $`y_i,v_i,b_i`$ are

```math
\{u_i\},\qquad\{a_i,x_i\},\qquad\{x_i\}\cup(D\cap\{a_{i+1}\}).
```

With $`b_i`$ selected the traces at $`y_i,v_i,a_i`$ are

```math
\{u_i,b_i\},\qquad\{x_i\},\qquad\{u_i\}\cup(D\cap\{b_{i-1}\}).
```

Each list has distinct nonempty entries, each containing an ordinary selected vertex visible only inside that block. This proves the matching upper bound. $`\square`$

In particular $`R_2`$ attains half the order. The LD-numbers for $`k=2,3,4`$ are $`6,8,11`$, and every $`k\ge3`$ gives a strict saving.

## 4. Consequences for the two problems

**Proved.** Theorem 1 excludes an infinite equality family in the connected twin-free cubic bipartite class. With twins allowed, the bipartite family $`R_k`$ has equality exactly at $`k=2`$. For each class $`\mathcal C`$ below put

```math
\rho(\mathcal C)=\lim_{M\to\infty}\sup\left\{
\frac{\gamma^{\mathrm{LD}}(G)}{|V(G)|}:G\in\mathcal C,\ |V(G)|\ge M
\right\}.
```

The suprema are nonincreasing and the constructions supply arbitrarily large orders, so the limit exists. The following bounds use [1, Corollary 18] for the first two upper bounds.

| Connected cubic graphs | Lower bound | Upper bound |
|---|---:|---:|
| Twins allowed | $`4/9`$ | $`1/2`$ |
| Twin-free | $`3/7`$ | $`1/2`$ |
| Twin-free bipartite | $`3/7`$ | $`1/2-1/16382`$ |

Indeed, $`(3k-\lfloor k/3\rfloor)/(6k)\to4/9`$. The even cycle lengths in Theorem 2 give $`3/7`$ throughout an infinite bipartite sequence. Dividing Theorem 1 by $`n`$ gives the last upper bound.

## 5. Finite checks (computed)

We used nauty 2.8.9 `geng -cd3D3 n` for each even order from 4 to 18. The table counts records up to isomorphism as generated. Within each class **max** is the largest LD-number and **half** counts equality with half the order. The last two columns count twin-free bipartite graphs and the individual letters on both sides lacking a successful exchange at their own center.

| Order | With twins | max | half | Twin-free | max | half | Bipartite twin-free | Failed centers |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 4 | 1 | 3 | 0 | 0 | — | 0 | 0 | 0 |
| 6 | 1 | 4 | 0 | 1 | 3 | 1 | 0 | 0 |
| 8 | 2 | 4 | 1 | 3 | 4 | 1 | 1 | 8 |
| 10 | 7 | 5 | 1 | 12 | 4 | 0 | 1 | 0 |
| 12 | 33 | 6 | 1 | 52 | 5 | 0 | 3 | 0 |
| 14 | 188 | 6 | 0 | 321 | 6 | 0 | 8 | 2 |
| 16 | 1340 | 7 | 0 | 2720 | 7 | 0 | 23 | 5 |
| 18 | 11987 | 8 | 0 | 29314 | 8 | 0 | 89 | 16 |

The twin-free equality graphs were the triangular prism and the cube. The order-12 example is $`R_2`$. In the labels of `output/check.txt` its two blocks have $`(a,x,y;b,u,v)`$ equal to $`(2,0,1;7,6,8)`$ and $`(3,4,5;11,9,10)`$. That file gives all five edge lists, witnesses and traces in increasing outside-vertex order. Exhausting sizes one below half and exactly half in table order (cube first at order eight) gave zero at the smaller size and $`20,56,32,64,128`$ at half. Deleting any one selection from each witness failed.

**Verification method.** For $`b=|D|`$ at most $`b`$ outsiders can have singleton traces. Counting incidences gives $`2(n-b)-b\le3b`$, hence $`b\ge\lceil n/3\rceil`$. The first program enumerates sets from this bound in increasing size, testing traces directly. A second program decodes the graph separately, checks connectivity, cubicity, twins and the witness, and excludes a solution of size at most $`b-1`$ by hitting the sets

```math
N[v]\quad(v\in V),\qquad
\{u,v\}\cup\bigl(N(u)\triangle N(v)\bigr)\quad(u\ne v).
```

The first constraints require domination. Each pair constraint selects an endpoint or a distinguishing neighbor. A pair constraint of size two detects twins, since the vertices agree on all other coordinates. The search branches on the first selected member of an unmet constraint in a fixed order, excluding preceding choices. Disjoint remaining candidate sets require separate choices, giving a pruning bound. Both programs agreed on all 45,982 inputs. As negative controls the second search found solutions when given the optimum as budget on the last records of orders 12 and 18.

For all 125 twin-free bipartite inputs, both parts were checked by direct traces and by testing for an empty row or a symmetric difference contained in the removed triple among unselected rows. All eight cube centers failed. Every other failed center had a good neighbor. The general proofs use no enumeration.

## 6. Review and scope

Google Gemini's review GEM-038 of the earlier draft identified two errors. Both objections are valid.

- **Case 2 of Theorem 1.** In the last subcase the row $`duv`$ can contain $`y`$. Choosing $`u=y`$ would make $`aby`$ another row through $`u`$ meeting saturated letters. The explicit choice $`u\ne y`$ repairs the proof, including the bipartite upper bound in Section 4. The regression test uses the incidence rows `abx aby acd bcx dcx dyv ypq vpr vqr pqr` and removes $`d,c,v`$ with $`acd,dyv`$ selected. Case 1 now uses only the counting argument.
- **Subdivided cube.** In the representation $`A_iB_j`$ for $`i\ne j`$ with indices zero through three, subdivide $`A_0B_1`$ by $`r`$. The earlier selection $`\{r,A_2,B_1,B_2\}`$ gives both $`B_0,B_3`$ the trace $`\{A_2\}`$, since $`r`$ is adjacent only to $`A_0,B_1`$. The example has been dropped from the argument. The regression test also checks the replacement $`\{r,A_2,B_2,B_3\}`$ directly.

GEM-038 checked the draft mathematics and performed separate calculations on the supplied graphs. It did not read the source paper or the supplied program code, regenerate the catalogs, or check this revised text. GEM-041 found version 1 correct and independently computed the LD-numbers on the supplied catalogs. It did not inspect or run the supplied programs. For this version we read the definitions, Corollary 18 and the questions in the arXiv PDF marked v2. We did not independently reprove that corollary, read the journal version separately or conduct an exhaustive literature search. We regenerated the catalogs with the same generator and compared them byte for byte. Completeness and uniqueness up to isomorphism rely on `geng`. We did not independently classify the graphs or exhaust larger orders.

Run `sh run_checks.sh` to verify the checksums and reproduce Section 5 and the two regression tests from the included data. The README describes the inputs and dependencies.

**Open here.** Beyond the twin-free bipartite restriction, this report settles neither version of Problem 22. It gives no twin-free equality example on at least ten vertices and determines neither sharp asymptotic constant of Problem 23.

## References

1. Dipayan Chakraborty, Anni Hakanen and Tuomo Lehtilä, *The n/2-bound for locating-dominating sets in subcubic graphs*, [arXiv:2406.19278v2](https://arxiv.org/abs/2406.19278v2), 2 October 2026, Corollary 18 and Open Problems 22–23.

## Changes

- 2026-12-27 (version 1). First release. Incorporated the corrections from GEM-038 described in Section 6.
