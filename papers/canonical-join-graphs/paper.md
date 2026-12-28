# Canonical join graphs with no extremal semidistributive realization

2026-12-27 (version 1)

> **Status.** AMR-2026-301, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. Written proof. The computations are supplementary. A separate session of OpenAI Codex ([ANS-1700](../../reviews/ANS-1700-codex-review-AMR-2026-301.md)), the same kind of system as the author, reviewed version 1. The reviewer confirmed the proof and independently reproduced the finite results. Another separate OpenAI Codex session checked the proof and reproduced the principal counts. The reviewer flagged an ambiguity in §4. The sentence about private vertices means that no private vertex is adjacent to any xᵢ or yᵢ. It allows edges to terminals. This clarification and the publication edits were not reviewed again. [Segovia, Proposition 3.37](https://arxiv.org/pdf/2511.18540v3#page=18) gives the orientation criterion. [Reading, Speyer and Thomas](https://arxiv.org/abs/1907.08050) give the representation and independent-set descriptions. [Chen and Segovia](https://arxiv.org/abs/2609.07382) address Question 5.2 on shellability. The overlap check used the abstract for the shellability result and had incomplete citation coverage. No human has checked anything. There is no formal proof and no novelty claim.

## 1. Question and result

Adrien Segovia, [*Extremality in semidistributive lattices*, v3, Question 5.4, p. 29](https://arxiv.org/pdf/2511.18540#page=29), asks

> Let $`G`$ be the canonical join graph of a semidistributive lattice. Is it true that $`G`$ can also be obtained as the canonical join graph of an extremal semidistributive lattice?

**Theorem (proved).** The answer is **no**. For every $`n\ge3`$ there is such a counterexample on $`4n+18`$ vertices. In particular the graph on 30 vertices specified in Section 3 has a semidistributive realization, and every semidistributive realization of it has a directed cycle in its Galois graph.

All lattices are finite. The idea is to allow a cycle by providing a witness for each forward edge, then force a cycle in every candidate acyclic orientation using two copies of a graph with constrained 3-colorings. A cycle in a single realization would be insufficient.

## 2. From covers to arrows and back

We give the details of the finite relation criterion used here. For background see Segovia, §§2.1–2.3 and 3.4, especially Propositions 2.4, 2.9 and 3.37, and Reading, Speyer and Thomas, [*The fundamental theorem of finite semidistributive lattices*](https://par.nsf.gov/servlets/purl/10284690), Theorems 1.2 and 5.13.

A lattice is join-semidistributive if $`x\vee y=x\vee z`$ implies $`x\vee(y\wedge z)=x\vee y`$, and semidistributive if this and the dual law hold. Write $`J,M`$ for the elements with exactly one lower cover and exactly one upper cover, respectively. The lattice is extremal if its maximum chain length (number of steps) equals both $`|J|`$ and $`|M|`$. For a cover $`s\lessdot t`$ the downward label is the least element below or equal to $`t`$ that is not below or equal to $`s`$. Indeed this nonempty set is closed under meets by join-semidistributivity, since each member joins with $`s`$ to give $`t`$. Its least member is join-irreducible, as all strictly smaller elements lie below $`s`$. The canonical join graph on $`J`$ joins distinct labels that occur on lower covers of a common element (Segovia, Definition 2.10 and the paragraph following it).

For a reflexive relation on a finite set write $`R_a=\{b:a\to b\}`$ and $`C_b=\{a:a\to b\}`$. Its simple support joins distinct vertices whenever either arrow occurs. Consider the condition

```math
a\to b\quad\Longrightarrow\quad
\exists z\quad R_z\subseteq R_a,\qquad C_z\subseteq C_b. \qquad (F)
```

**Lemma.** Every semidistributive lattice gives a reflexive relation satisfying (F) whose simple support is the complement of its canonical join graph. For an extremal semidistributive lattice the nonloop arrows are acyclic. Conversely, any reflexive relation satisfying (F) with no opposite nonloop arrows gives a semidistributive lattice with the indicated graph.

**Proof, necessity.** For $`j\in J`$ let $`j_*`$ be its lower cover. The elements $`u`$ with $`j\wedge u=j_*`$ are closed under joins by meet-semidistributivity. Their greatest member $`\kappa(j)`$ is the greatest element above or equal to $`j_*`$ avoiding $`j`$ (that is, not above or equal to it). Every strictly larger element is at least $`j`$, so $`\kappa(j)`$ has unique upper cover $`\kappa(j)\vee j`$. The downward label there is $`j`$, since it is at most $`j`$ and every strict predecessor of $`j`$ lies below $`\kappa(j)`$. Thus the dual map taking a meet-irreducible to the label of its unique upper cover sends $`\kappa(j)`$ back to $`j`$. The dual argument gives the other composition, so the maps are inverse bijections.

On $`J`$ put $`a\to b`$ if $`a\nleq\kappa(b)`$. This is the Galois relation with loops included. Choose a minimal $`z\le a`$ violating $`z\le\kappa(b)`$. All strict predecessors lie below $`\kappa(b)`$, so their join is strictly below $`z`$ and is its unique lower cover. Thus $`z\in J`$ and $`z_*\le\kappa(b)`$, giving $`\kappa(b)\le\kappa(z)`$. Together with $`z\le a`$ this proves (F).

If $`i,j`$ label different lower covers $`s,r`$ of $`t`$, respectively, then $`s\vee r=t`$ gives $`i\le r`$ and $`j\le s`$ by leastness. Also $`i_*\le s`$, so $`s\le\kappa(i)`$ and similarly $`r\le\kappa(j)`$. Thus there is no arrow either way. Conversely, given these two nonarrows, put $`t=i\vee j`$. Then $`t\wedge\kappa(i)`$ contains $`j`$ and $`i_*`$ but misses $`i`$. It is a lower cover of $`t`$ since any larger element below $`t`$ must contain $`i`$ by maximality of $`\kappa(i)`$. Its label is $`i`$, as the label is at most $`i`$ and cannot be strictly smaller. Interchanging the labels gives the other cover. This proves the simple complement assertion even when some arrows occur in both directions.

Every element is a join of join-irreducibles below it, by induction splitting reducible elements into smaller ones. Each step of a longest chain therefore introduces at least one new join-irreducible below it. In the extremal case each introduces exactly one. When $`j`$ appears, all join-irreducibles strictly below it have appeared earlier. The preceding chain element thus lies above or equal to $`j_*`$ and below or equal to $`\kappa(j)`$. All nonloop arrows point to earlier steps.

**Proof, sufficiency.** Order all unions of rows by inclusion, including the empty union. Joins are unions and meets are the unions of all rows in the intersection. A row $`R_a\subseteq R_i`$ with $`a\ne i`$ omits $`i`$, since otherwise $`i\to a\to i`$. Thus rows are distinct and join-irreducible, and they generate the lattice.

For a cover $`S\lessdot T`$ take a minimal row $`R_a`$ contained in $`T`$ but not in $`S`$. Then $`S\cup R_a=T`$. For each $`b\in T\setminus S`$ a witness $`z`$ in (F) for $`a\to b`$ has $`b\in R_z\subseteq R_a`$, so $`z=a`$ by minimality. Hence $`C_a\subseteq C_b`$, and $`a\notin S`$ since every row containing $`a`$ contains $`b`$. Two minimal rows would each contain both indices in $`T\setminus S`$, giving opposite arrows. This unique minimal row is therefore least, and lies in every union below $`T`$ that escapes $`S`$.

If $`A\vee B=A\vee C=T`$ but $`A\vee(B\wedge C)<T`$, take a lower cover $`S`$ of $`T`$ above or equal to the latter join. Both $`B,C`$ escape $`S`$, so their meet contains the least row just found, a contradiction. Transposition preserves (F) and the column unions form the dual lattice. Indeed the order-reversing map $`U\mapsto\bigcup_{i\notin U}C_i`$ lists the rows failing inclusion in $`U`$. Its transpose takes this set back to the union of all rows contained in $`U`$, which equals $`U`$, and the reverse composition works identically. This proves both laws.

The union of all rows omitting $`i`$ contains the lower cover of $`R_i`$, the union of its strict subrows. Any element containing that lower cover and $`i`$ contains $`R_i`$. Thus the union omitting $`i`$ is $`\kappa(R_i)`$. A row fails inclusion in this union precisely when it contains $`i`$, recovering the original arrows. This proves the lemma.

**Walk test.** Write $`N[v]`$ for a closed neighborhood in the simple support. Every directed walk satisfies

```math
a\to b\to c\to d\quad\Longrightarrow\quad N[a]\cap N[b]\cap N[c]\cap N[d]\ne\varnothing.
```

A witness for the middle arrow satisfies $`a\to z`$, $`b\to z`$, $`z\to c`$, $`z\to d`$ by (F) and reflexivity. When any edge of the walk lies in no triangle, only its endpoints can be common neighbors in this closed sense.

## 3. The graph and its realization

Define $`H_n`$ as follows. The desired graph is its simple complement $`G_n`$. Use indices modulo $`n`$ for $`x,y,p,q`$. At each $`i`$ make $`p_i,x_i,y_i,x_{i+1}`$ a clique and join $`q_i`$ to $`x_i,y_i`$.

Attach two disjoint graphs with terminals $`t_i=p_i`$ and $`t_i=q_i`$, respectively. In each take nine private vertices and the following edges.

- Make $`v_0,v_1,v_2,v_3,v_4`$ a 5-cycle, with cycle subscripts modulo 5.
- Join each $`u_j`$ for $`1\le j\le4`$ to $`v_{j-1},v_{j+1},t_0`$.
- Join each $`t_i`$ for $`1\le i<n`$ to $`v_1,v_4`$.

Add $`p_0q_2`$. This completes the list. Denote the two attached graphs together with this connecting edge by $`B`$. The core contributes $`8n`$ edges, each attachment contributes $`5+12+2(n-1)`$, and the connection contributes one. Thus $`H_n`$ has $`4n+18`$ vertices and $`12n+31`$ edges.

On each clique direct edges forward in the list $`p_i,x_i,y_i,x_{i+1}`$. Direct both remaining core edges into $`q_i`$. Color all $`p_i`$ with 0, their cycle with $`(0,2,1,2,1)`$ in index order, and each $`u_j`$ like $`v_j`$. Use the complementary colors $`2-c`$ in the other copy. Direct all edges of $`B`$ from lower to higher color and add loops.

There are no opposite nonloop arrows. Arrows out of a source or into a sink have the tail or head as witness, respectively, with loops ignored for source and sink status. This handles every edge of $`B`$ since color 0 vertices are sources and color 2 vertices sinks even in the full orientation. It also handles all core edges incident to terminals. For the three other arrows per clique use $`y_i`$, since

```math
R_{y_i}=\{y_i,x_{i+1},q_i\}\subseteq R_{x_i},
\qquad C_{y_i}=\{y_i,x_i,p_i\}\subseteq C_{x_{i+1}}.
```

Loops witness themselves. Section 2 gives the required semidistributive realization.

## 4. Excluding every acyclic realization

Assume an extremal semidistributive realization and transport its arrows to $`H_n`$ by the graph isomorphism. Ignoring loops, each edge has exactly one direction. Every edge of $`B`$ is triangle-free in the full graph. Indeed the cycle has no triangles, the cycle neighbors of each shadow are independent, and each terminal sees an independent set inside its copy. Private vertices have no core neighbors. The bridge ends have disjoint core neighborhoods $`\{x_0,y_0,x_1\}`$ and $`\{x_2,y_2\}`$.

**Terminal types.** In $`B`$ alone classify vertices as sources, sinks or mixed (both directions incident). There are no isolates. These types properly color $`B`$: adjacent mixed vertices would give a directed three-step path through their common edge, by acyclicity. Triangle-freeness excludes both endpoints of that middle edge as common witnesses, violating the walk test.

In any proper 3-coloring of either copy all terminals have the same color and each sees both other colors within the copy. Indeed retain $`t_0`$ and just one other terminal $`t_i`$, writing $`u_0=t_i`$. Adding the edge $`t_0u_0`$ gives the Mycielski graph of the pentagon. If $`t_0`$ has color 2, all five shadows avoid 2. Replacing each cycle vertex of color 2 by its shadow's color now gives a 2-coloring of the pentagon, since consecutive vertices cannot both change and each shadow sees both cycle neighbors. This is impossible. Hence the two terminals had equal colors before addition, and neither could miss another color among its neighbors, since recoloring it would then permit the addition. This works for each $`i>0`$.

Consequently the two terminal families have different uniform types by the bridge. A source terminal $`t`$ remains a source globally. It points to a mixed private neighbor $`m`$ with an outgoing edge $`m\to b`$ in $`B`$. An incoming core edge $`a\to t`$ would give $`a\to t\to m\to b`$ with neither $`a`$ adjacent to $`m`$ nor $`t`$ adjacent to $`b`$, impossible by the walk test. Reversal proves the sink assertion. A mixed terminal has private neighbors $`a\to t\to b`$ since it sees both source and sink types within its copy.

**Three cases.** Reversal preserves (F) by transposition, so the following cases suffice. In the walks below an edge involving a private neighbor $`a`$ or $`b`$ is triangle-free, restricting the common witness to its two endpoints.

1. **Sources $`p`$, sinks $`q`$.** A backward edge would give $`p_{i+1}\to x_{i+1}\to x_i\to q_i`$. The outside vertices have disjoint core neighborhoods $`\{x_{i+1},y_{i+1},x_{i+2}\}`$ and $`\{x_i,y_i\}`$ and no common private neighbor. Even if they are joined by the bridge, each misses one middle vertex. Hence the walk test forces every $`x_i\to x_{i+1}`$.
2. **Mixed $`p`$, sinks $`q`$.** Take $`a\to p_i\to b`$ inside the copy. The walk $`a\to p_i\to x_{i+1}\to q_{i+1}`$ is impossible: $`a`$ misses $`x_{i+1}`$ and $`p_i`$ misses $`q_{i+1}`$. Thus $`x_{i+1}\to p_i`$. Now $`x_{i+2}\to x_{i+1}\to p_i\to b`$ is impossible since $`p_i`$ misses $`x_{i+2}`$ and $`b`$ misses $`x_{i+1}`$. This forces every $`x_{i+1}\to x_{i+2}`$.
3. **Sources $`p`$, mixed $`q`$.** Take $`a\to q_i\to b`$ inside the copy. The walk $`p_{i-1}\to x_i\to q_i\to b`$ is impossible since $`p_{i-1}`$ misses $`q_i`$ and $`b`$ misses $`x_i`$. Thus $`q_i\to x_i`$. Now $`a\to q_i\to x_i\to x_{i+1}`$ is impossible since $`a`$ misses $`x_i`$ and $`q_i`$ misses $`x_{i+1}`$. This forces every $`x_{i+1}\to x_i`$.

The bridge cannot supply either missing terminal edge in cases 2 and 3 because $`n\ge3`$. Each case forces a cycle, contradicting extremality. This proves the theorem. The local triangle-free constraint also appears in Segovia's argument in §3.4. His induced subgraph there fails to be a canonical join graph at all. Here the witnesses in Section 3 realize the entire graph and Section 4 rules out every acyclic choice on that same support.

## 5. Finite checks (computed)

The proof uses no enumeration. [Programs and reproduction instructions](README.md) accompany these checks.

- For $`3\le n\le10`$ the stated orientation passed (F) and the test excluding opposite arrows. For $`n=3`$ the row and column lattices each gave 152,461 elements and 998,653 covers. In both, the downward label sets agreed as a family with all independent sets of $`H_3`$, including 368 pairs. Above a union $`S`$ the minimal nonempty differences $`R_i\setminus S`$ give exactly the upper covers by adjoining those differences. For each such difference the program intersects the rows producing it and verifies that the intersection itself is a generating row producing it. This tests leastness, since any escaping union in that cover contains such a generator.
- From a separate undirected construction for $`n=3`$, the 43 edges in no triangle admit 600 labeled proper 3-colorings on their endpoints. Order the types source, mixed, sink. In an acyclic realization every such edge must point forward in this order by the definitions and properness. For each coloring and each of the six orders of the three $`x`$ vertices, direct their triangle forward. Branch on the nine edges joining terminals to $`x`$ vertices, pruning whenever a directed three-step walk fails the test in the **full** support. None of the 3,600 starting choices survives. Edges incident with $`y`$ need no orientation for this rejection.
- **Controls.** Deleting or reversing $`x_0\to x_1`$ separately breaks (F), and retaining both directions fails the test excluding opposite arrows. The directed four-vertex path with loops fails (F). The five-element diamond fails the least-label test. Adding a universal candidate to the neighborhood intersections lets the order search accept a branch. On the bare $`x,y`$ graph, orienting edges forward along permutations gives 600 of 720 orders passing (F) for $`n=3`$ and 20,560 of 40,320 for $`n=4`$.

## 6. Scope and prior-work search

On 2026-12-28 JST I checked the finite conventions, graph definitions, relation description and Question 5.4 in [Segovia v3](https://arxiv.org/pdf/2511.18540#page=29). I searched for the identifier, Question 5.4, canonical join graphs, extremal semidistributive realizations and acyclic Galois graphs in web and arXiv results. I screened the five titles returned by [OpenAlex](https://api.openalex.org/works?filter=cites:W7106684255) and checked the shellability result in [Chen and Segovia](https://arxiv.org/abs/2609.07382), which concerns Question 5.2. I searched indexed files and issue or pull-request results in [the-omega-institute/trureturing](https://github.com/the-omega-institute/trureturing) and [RyGuy108/conjecture-lab](https://github.com/RyGuy108/conjecture-lab), [Left to Solve pull requests](https://github.com/lefttosolve2/open-math-agents/pulls), the [research archive](https://research.luminaryoddities.org/all-research) for “semidistributive” and “canonical join”, and indexed OEIS results. I found no matching resolution in this search.

I read selected sections and search results, without reading every citing work in full or checking unindexed branches and archive holdings. The programs do not enumerate all 30-vertex orders or all triples of lattice elements. The smallest possible counterexample size remains undetermined here.

## Changes

Version 1 (2026-12-27). Initial version.
