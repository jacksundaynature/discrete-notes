# Non-transitive st-orientations of graphs of small diameter

2026-12-26 (version 1)

> **Status.** AMR-2026-201. Written by an AI system, Anthropic Claude. A separate review by OpenAI Codex, [ANS-1042](../../reviews/ANS-1042-codex-review-ntst-diameter-201.md), found no theorem or corollary that needs to be withdrawn; it found two statements wrong as written (the empty graph had to be excluded in Lemmas 5 and 6, and one sentence in the proof of Lemma 7 was false) and asked for the program of the independent check to be included. These were corrected and the program was added; **the corrections were not reviewed again. Not peer reviewed. No human has checked any proof, computation or citation.** Nothing is formalized. Novelty is not claimed (Section 6).

## Abstract

An st-orientation of a graph is an acyclic orientation with $`s`$ as its only source and $`t`$ as its only sink. An arc is transitive if there is another directed path from its tail to its head. Binucci, Liotta, Montecchiani, Ortali and Piselli showed that it is NP-hard to decide whether a graph with given vertices $`s,t`$ has an st-orientation without transitive arcs, even for graphs of diameter at most six. They noted that the problem is easy for diameter at most two and asked about diameters three to five. We show that it is NP-complete for graphs of diameter exactly $`d`$, for every $`d\ge3`$. The same holds for the classes of graphs of diameter at most $`d`$. The reductions start from the recognition of cover graphs of posets, which is NP-complete by a theorem of Nešetřil and Rödl. On the way we show that recognising cover graphs remains NP-complete for graphs of diameter three.

## 1. The question and the results

All graphs are finite and simple. An orientation is *non-transitive* if it has no arc $`(u,v)`$ for which there is another directed path from $`u`$ to $`v`$. Binucci et al. [BLMOP, Section 4] define:

> **Non-Transitive st-Orientation (NT-st-Orientation)**
> Input: An undirected graph $`G=(V,E)`$, and two vertices $`s,t\in V`$.
> Output: An non-transitive st-orientation $`O`$ of $`G`$ such that vertices $`s`$ and $`t`$ are the source and sink of $`D_O(G)`$, respectively.

Here an st-orientation is acyclic and has the single source $`s`$ and the single sink $`t`$ [BLMOP, Section 2]. The vertices $`s`$ and $`t`$ are part of the input; the edge $`st`$ is not required, and the graphs are not restricted to planar ones. [BLMOP, Section 2] assumes that the input graph is connected; all graphs constructed below are connected (for Sections 2 and 3 this uses $`V_0\ne\emptyset`$). A remark in [BLMOP, Section 1] concerns the variant in which $`s`$ and $`t`$ are not given; we do not treat it. They prove NP-hardness for graphs of diameter at most six [BLMOP, Theorem 2] and state in their list of open problems [BLMOP, Section 5]:

> "Similarly, one can observe that the problem is easy for graphs of diameter at most two, while it remains open the complexity for diameter in the interval [3, 5]."

We read the question as asking for the complexity on the class of graphs of diameter at most $`d`$, and also on the class of graphs of diameter exactly $`d`$, for $`d=3,4,5`$. The problem is in NP. Hardness for the graphs of diameter exactly $`d`$ implies hardness for the larger class of graphs of diameter at most $`d`$, because the reduction may output graphs of the smaller class. The results below cover both readings.

**Theorem 1.** NT-st-Orientation is NP-complete for graphs of diameter exactly $`4`$, and for graphs of diameter at most $`4`$.

**Corollary 2.** For every $`d\ge4`$, NT-st-Orientation is NP-complete for graphs of diameter exactly $`d`$, and for graphs of diameter at most $`d`$. In particular this holds for $`d=5`$.

**Theorem 3.** NT-st-Orientation is NP-complete for graphs of diameter exactly $`3`$, and for graphs of diameter at most $`3`$.

**Theorem 4.** Recognising cover graphs of posets is NP-complete for graphs of diameter exactly $`3`$.

The easy case of diameter at most two is the observation of [BLMOP], quoted above; we have not checked it. If it holds, NT-st-Orientation is polynomial for diameter at most two and NP-complete for every fixed diameter $`d\ge3`$.

The *cover graph* of a finite poset joins $`x`$ and $`y`$ if one covers the other. A graph is a cover graph if and only if it has an acyclic non-transitive orientation, with no condition on sources and sinks: orient each edge upwards. Conversely, in an acyclic non-transitive orientation, order the vertices by reachability; an arc cannot have an element strictly between its ends, since that would give a second path, and two comparable vertices that are not adjacent have an element strictly between them, so the arcs are exactly the covering pairs. Deciding this is NP-hard by [NR, Theorem 1.1], which states: "The following decision problem is NP-hard. Instance: A (undirected) graph $`G`$. Problem: Is $`G`$ a cover graph of a poset?" It is in NP. According to [NR, Section 1], Brightwell [Br] found another proof of this result; we have not read [Br]. The problem goes back to Ore [O]. Theorems 1 and 3 are reductions from it, and Theorem 4 is the step that brings the diameter down to three.

## 2. Diameter four and more

**Construction H.** Let $`G_0`$ be a graph with a nonempty vertex set $`V_0`$. (For the empty graph the equivalence below fails, since $`s`$ and $`t`$ would be isolated; a reduction replaces an empty input by the one-vertex graph $`K_1`$, which is a cover graph like the empty graph.) The graph $`H(G_0)`$ consists of $`G_0`$, two new vertices $`s,t`$, and for each $`v\in V_0`$ two new vertices $`p_v,q_v`$ with the edges $`sp_v`$, $`p_vv`$, $`vq_v`$, $`q_vt`$.

**Lemma 5.** Let $`V_0\ne\emptyset`$. Then $`G_0`$ is a cover graph if and only if $`H(G_0)`$ with the given $`s,t`$ has a non-transitive st-orientation, and the diameter of $`H(G_0)`$ is exactly $`4`$.

*Proof.* Suppose $`D_0`$ is an acyclic non-transitive orientation of $`G_0`$. Add the arcs $`s\to p_v\to v\to q_v\to t`$ for all $`v`$. The result $`D`$ is acyclic, because a directed cycle could not pass through $`s`$, $`t`$, a $`p_v`$ (whose only in-neighbour is $`s`$) or a $`q_v`$ (whose only out-neighbour is $`t`$), so it would lie in $`D_0`$. Every vertex other than $`s`$ has an in-neighbour and every vertex other than $`t`$ has an out-neighbour (for $`s`$ and $`t`$ themselves this uses $`V_0\ne\emptyset`$), so $`s`$ and $`t`$ are the only source and sink. A directed path that leaves $`V_0`$ enters some $`q_v`$ and then ends at $`t`$; a directed path that enters $`V_0`$ from outside comes from some $`p_v`$, which can only be reached from $`s`$. Hence a directed path between two vertices of $`V_0`$ stays in $`V_0`$, and no arc of $`D_0`$ is transitive in $`D`$. The arc $`(s,p_v)`$ is not transitive because $`s`$ is the only in-neighbour of $`p_v`$; $`(p_v,v)`$ is not, because $`v`$ is the only out-neighbour of $`p_v`$; similarly for $`(v,q_v)`$ and $`(q_v,t)`$.

Conversely, let $`D`$ be a non-transitive st-orientation of $`H(G_0)`$. Its restriction to the induced subgraph $`G_0`$ is acyclic, and it is non-transitive because a second path inside $`G_0`$ would be a second path in $`D`$. So $`G_0`$ is a cover graph.

Distances: $`s`$ and $`t`$ are at distance $`2`$ from every vertex of $`V_0`$, and $`d(s,t)=4`$, since the neighbours of $`s`$ are the $`p_v`$, those of $`t`$ are the $`q_v`$, and no $`p_v`$ is adjacent to a $`q_w`$. Two vertices of $`V_0`$ are joined through $`p_u,s,p_w`$ by a path of length $`4`$, a vertex of $`V_0`$ and a $`p_w`$ or $`q_w`$ by a path of length at most $`3`$, two $`p`$'s or two $`q`$'s by a path of length $`2`$, and $`p_u,q_w`$ by $`p_u,u,q_u,t,q_w`$. So the diameter is $`4`$. ∎

*Proof of Theorem 1.* The map that sends $`G_0`$ to $`(H(G_0),s,t)`$, after replacing an empty $`G_0`$ by $`K_1`$, is computable in polynomial time, so Lemma 5 and [NR, Theorem 1.1] give NP-hardness for diameter exactly $`4`$, and hence for diameter at most $`4`$. Membership in NP is clear. ∎

*Proof of Corollary 2.* Let $`k=d-4`$. Add new vertices $`s_1,\dots,s_k`$ and the path $`s_k,s_{k-1},\dots,s_1,s`$ to $`H(G_0)`$, and take $`s_k`$ and $`t`$ as source and sink. Given an acyclic non-transitive orientation of $`G_0`$, orient the path from $`s_k`$ to $`s`$ and the rest as in Lemma 5. The new arcs are not transitive, because their tails have no other out-neighbour. Every directed path that uses a new arc starts on the new path, so no arc of $`H(G_0)`$ gets a second path. The converse holds as in Lemma 5, whatever the orientation does on the new vertices: a directed path inside $`G_0`$ is also a directed path in the whole graph, so the restriction to $`G_0`$ is acyclic and non-transitive. Every vertex of $`H(G_0)`$ is within distance $`4`$ of $`s`$, and $`d(s_k,t)=k+4`$, so the diameter is exactly $`d`$. ∎

## 3. Diameter three, given cover graphs of diameter three

**Construction H⁺.** For $`V_0\ne\emptyset`$, add to $`H(G_0)`$ two vertices $`h,x`$ with the edges $`sh`$, $`ht`$, and $`xp_v`$, $`xq_v`$ for all $`v\in V_0`$.

**Lemma 6.** Let $`V_0\ne\emptyset`$. Then $`G_0`$ is a cover graph if and only if $`H^+(G_0)`$ with the given $`s,t`$ has a non-transitive st-orientation, and the diameter of $`H^+(G_0)`$ is $`\max(3,\min(\mathrm{diam}\,G_0,4))`$, where the diameter of a disconnected graph is infinite.

*Proof.* Given an acyclic non-transitive orientation $`D_0`$ of $`G_0`$, orient as in Lemma 5 and add $`s\to h\to t`$ and $`p_v\to x\to q_w`$ for all $`v,w`$. Acyclicity and the uniqueness of source and sink are seen as before: $`x`$ is entered only from the $`p`$'s and left only towards the $`q`$'s. As before, a directed path that leaves $`V_0`$ never returns, and one that enters $`V_0`$ from outside starts at $`s`$ through some $`p_v`$; so the arcs of $`D_0`$ stay non-transitive. For the new arcs: $`p_v`$ has only the in-neighbour $`s`$; the out-neighbours $`v`$ and $`x`$ of $`p_v`$ cannot reach each other, because $`x`$ is entered only from $`p`$'s and $`x`$ reaches only $`q`$'s and $`t`$; the in-neighbours of $`x`$ are $`p`$'s, none of which reaches another; the out-neighbours of $`x`$ are $`q`$'s, none of which reaches another; the in-neighbours $`v`$ and $`x`$ of $`q_v`$ cannot reach each other for the same reason as above; $`q_v`$ and $`h`$ have the single out-neighbour $`t`$, and $`h`$ the single in-neighbour $`s`$.

Conversely, the restriction of a non-transitive st-orientation to $`G_0`$ is acyclic and non-transitive, as before.

Distances: $`d(s,t)=2`$ through $`h`$. Every vertex of $`V_0`$ is at distance $`2`$ from $`s`$, $`t`$ and $`x`$, and at distance $`3`$ from $`h`$. Each $`p_u`$ is at distance $`2`$ from every $`p_w`$ and $`q_w`$ (through $`s`$ or $`x`$), at distance at most $`3`$ from every vertex $`w`$ of $`V_0`$ (through $`x,q_w`$), and at distance $`3`$ from $`t`$; symmetrically for $`q_u`$. The vertex $`x`$ is at distance $`2`$ from $`s`$ and $`t`$ and at distance $`3`$ from $`h`$. The vertex $`h`$ is at distance $`2`$ from every $`p_w`$ and $`q_w`$. Two vertices $`u,w`$ of $`V_0`$ have distance $`\min(d_{G_0}(u,w),4)`$: a path that leaves $`V_0`$ at a vertex $`z`$ goes to $`p_z`$ or $`q_z`$, then to one of $`s,t,x`$, none of which has a neighbour in $`V_0`$, and returns to $`V_0`$ only through some $`p_{z'}`$ or $`q_{z'}`$; so it has length at least $`4`$, and $`u,p_u,s,p_w,w`$ has length $`4`$. Finally $`d(s,q_v)=3`$, since $`s`$ and $`q_v`$ have no common neighbour. ∎

So Theorem 3 follows from Theorem 4.

## 4. Cover graphs of diameter three

**Construction C.** Let $`G_1`$ be a graph with vertex set $`V_1`$, $`|V_1|\ge2`$. For every ordered pair $`(u,w)`$ of distinct vertices add two new vertices $`a_{uw},b_{uw}`$ and the edges $`u\,a_{uw}`$, $`a_{uw}b_{uw}`$, $`b_{uw}w`$. Add two further vertices $`y_A,y_B`$, with $`y_A`$ adjacent to all $`a_{uw}`$ and $`y_B`$ adjacent to all $`b_{uw}`$. Call the result $`C(G_1)`$.

**Lemma 7.** $`G_1`$ is a cover graph if and only if $`C(G_1)`$ is a cover graph. The diameter of $`C(G_1)`$ is $`3`$.

*Proof.* If $`C(G_1)`$ is a cover graph, so is its induced subgraph $`G_1`$: restricting an acyclic non-transitive orientation keeps both properties.

Let $`D_1`$ be an acyclic non-transitive orientation of $`G_1`$, and write $`u\leadsto w`$ if $`D_1`$ has a directed path from $`u`$ to $`w`$. Orient $`u\to a_{uw}`$, $`w\to b_{uw}`$, $`y_A\to a_{uw}`$, $`y_B\to b_{uw}`$, and the middle edge as $`a_{uw}\to b_{uw}`$ if not $`w\leadsto u`$, and as $`b_{uw}\to a_{uw}`$ otherwise. In the second case not $`u\leadsto w`$, because $`D_1`$ is acyclic. No arc leaves the new vertices towards $`V_1`$, $`y_A`$ or $`y_B`$. Both hubs are sources. After a path first enters an $`a`$- or $`b`$-vertex it can use at most one further arc, the matching edge, after which it ends. So the orientation is acyclic, and a directed path between two vertices of $`V_1`$ stays in $`D_1`$; the arcs of $`D_1`$ stay non-transitive. Consider the gadget of $`(u,w)`$; write $`a,b`$ for $`a_{uw},b_{uw}`$.

- $`(a,b)`$ or $`(b,a)`$: its tail has no other out-neighbour.
- $`(y_A,a)`$: the in-neighbours of $`a`$ other than $`y_A`$ are $`u`$ and possibly $`b`$. The vertex $`y_A`$ reaches only $`a`$-vertices and, through arcs $`a_{u'w'}\to b_{u'w'}`$, $`b`$-vertices that are sinks. It does not reach $`u`$, and it reaches $`b`$ only if $`a\to b`$, in which case $`b`$ is not an in-neighbour of $`a`$. The arc $`(y_B,b)`$ is symmetric.
- $`(u,a)`$: a second path from $`u`$ to $`a`$ would have to enter $`a`$ from $`b`$ (it cannot come through $`y_A`$, a source), so $`b\to a`$, and reach $`b`$ from $`w`$, which needs $`u\leadsto w`$. But $`b\to a`$ is chosen only when not $`u\leadsto w`$.
- $`(w,b)`$: symmetrically, a second path would need $`a\to b`$ and $`w\leadsto u`$, and $`a\to b`$ is chosen only when not $`w\leadsto u`$.

So $`C(G_1)`$ is a cover graph.

Distances: two vertices $`u,w`$ of $`V_1`$ are joined by $`u,a_{uw},b_{uw},w`$. The vertex $`a_{uw}`$ reaches every vertex $`z\in V_1`$ by $`a_{uw},y_A,a_{zz'},z`$ for any $`z'\ne z`$, every $`a`$-vertex through $`y_A`$, every $`b`$-vertex $`b_{u'w'}`$ by $`a_{uw},y_A,a_{u'w'},b_{u'w'}`$, the vertex $`y_B`$ by $`a_{uw},b_{uw},y_B`$; symmetrically for $`b`$-vertices. The vertex $`y_A`$ is at distance $`2`$ from every vertex of $`V_1`$ and every $`b`$-vertex, and $`d(y_A,y_B)=3`$. So the diameter is at most $`3`$, and it is $`3`$ because $`y_A`$ and $`y_B`$ have no common neighbour. ∎

*Proof of Theorem 4.* $`C(G_1)`$ has $`|V_1|+2|V_1|(|V_1|-1)+2`$ vertices. Lemma 7 and [NR, Theorem 1.1] give NP-hardness for diameter exactly $`3`$, since the graphs with at most one vertex can be decided directly; membership in NP is clear. ∎

*Proof of Theorem 3.* For a graph $`G_1`$ with at least two vertices, $`H^+(C(G_1))`$ with its $`s,t`$ has a non-transitive st-orientation if and only if $`G_1`$ is a cover graph (Lemmas 6 and 7), and its diameter is $`\max(3,\min(3,4))=3`$ by Lemma 6. This gives NP-hardness for diameter exactly $`3`$ and hence for diameter at most $`3`$. ∎

## 5. Computations

`check.py` uses exact integer bit masks.

- A search for non-transitive st-orientations along topological orders agrees with the enumeration of all orientations on $`400`$ random graphs with $`3`$ to $`7`$ vertices. It is used for the larger graphs below.
- Lemma 5 and Corollary 2 for $`d=5`$: for all $`75`$ graphs $`G_0`$ on $`1`$ to $`4`$ labelled vertices, $`G_0`$ is a cover graph (by enumeration of its orientations) exactly when $`H(G_0)`$, and the graph of Corollary 2 for $`d=5`$ (one new vertex $`s_1`$ joined to $`s`$), has a non-transitive orientation with the prescribed source and sink. The diameters are $`4`$ and $`5`$. As controls, joining $`s`$ directly to $`V_0`$ instead of through the $`p_v`$, or $`t`$ instead of through the $`q_v`$, changes the answer for $`7`$ of the graphs on $`2`$ or $`3`$ vertices.
- Lemma 6: the same comparison for $`H^+(G_0)`$, and its diameter is $`\max(3,\min(\mathrm{diam}\,G_0,4))`$, for all graphs on $`1`$ to $`4`$ labelled vertices.
- Lemma 7: for every graph $`G_1`$ on $`2`$ to $`5`$ labelled vertices and every acyclic non-transitive orientation of it ($`4472`$ orientations), the orientation of $`C(G_1)`$ defined in the proof is acyclic and non-transitive, and $`C(G_1)`$ has diameter $`3`$. As a control, orienting every middle edge as $`a\to b`$ fails for every orientation of a graph on $`3`$ vertices that has a directed path of positive length.
- Theorem 3: for every graph $`G_1`$ on $`2`$ to $`4`$ labelled vertices and every acyclic non-transitive orientation of it ($`241`$ orientations), the orientations of the proofs of Lemmas 7 and 6, applied one after the other, give a non-transitive st-orientation of $`H^+(C(G_1))`$, which has diameter $`3`$. The converse direction (restriction) was not run through the search for these graphs, because they are too large for it.

**Limits of the checks.** The reduction from $`G_1`$ to $`H^+(C(G_1))`$ was not checked from end to end in both directions: only the forward direction, through the orientations of the proofs, was checked for the composition. On all graphs checked, the graphs that are not cover graphs contain a triangle. A triangle-free graph with chromatic number at most $`3`$ is a cover graph (orient each edge from the smaller to the larger colour; a second path between the ends of an arc would, with the arc, need a colour strictly between them and so form a triangle), and every triangle-free graph with at most $`10`$ vertices has chromatic number at most $`3`$, since the smallest triangle-free graph with chromatic number $`4`$ is the Grötzsch graph with $`11`$ vertices [Ch] (literature, not checked). So the checks do not exercise the reductions on triangle-free graphs that are not cover graphs, which are the hard inputs. The proofs do not depend on the computations.

**Independent check.** A separate AI agent checked Lemma 5 and the equivalence in Lemma 7 with its own program, written without seeing ours. The program and its run records are included unchanged in the folder `independent-check/`. For all connected graphs $`G_0`$ with $`1`$ to $`9`$ vertices up to isomorphism ($`273{,}193`$ graphs), $`G_0`$ is a cover graph if and only if $`H(G_0)`$ has a non-transitive st-orientation, and the diameter of $`H(G_0)`$ is $`4`$. As controls, omitting the $`p_v`$ or the $`q_v`$ gives $`89`$ disagreements each on the graphs with at most $`7`$ vertices. For all connected graphs $`G_1`$ with $`2`$ to $`7`$ vertices up to isomorphism ($`995`$ graphs), $`G_1`$ is a cover graph if and only if $`C(G_1)`$ is, and the diameter of $`C(G_1)`$ is $`3`$. As controls, also admitting the pairs with $`u=w`$, which creates triangles $`u\,a_{uu}b_{uu}`$, makes the equivalence fail for every cover graph; omitting the edges $`a_{uw}b_{uw}`$ gives diameter $`4`$; and omitting the edges at $`y_B`$ gives a disconnected graph. The same limitation applies: on these graphs the non-cover graphs contain triangles.

**Computation by the reviewer.** The reviewer of [ANS-1042](../../reviews/ANS-1042-codex-review-ntst-diameter-201.md) tested the Grötzsch graph, which is triangle-free and has $`11`$ vertices: it has no acyclic non-transitive orientation, so it is not a cover graph, and the diameters of $`H`$, of the graph of Corollary 2 for $`d=5`$, of $`H^+`$, of $`C`$ and of $`H^+\circ C`$ applied to it are $`4,5,3,3,3`$. The negative answers for the constructed graphs follow by restriction (Lemmas 5 to 7); the reviewer measured their diameters and did not enumerate their orientations.

## 6. Earlier work

Searched on 2026-12-26: the papers citing [BLMOP] in Semantic Scholar (two: Döcker and Linz, arXiv:2608.28654, on cubic graphs, which does not treat the diameter; and a short version of [BLMOP]); DataCite (words of the topic); the web (two searches); and issues and repositories on GitHub (the arXiv numbers of [BLMOP] and of the earlier paper of Binucci, Didimo and Patrignani in all versions, and words of the topic, also in several collections of open problems). The code search of GitHub was not used. The closest item found on GitHub, a contribution to a collection of open problems in phylogenetics (vltanh/phylogenetics-open-questions, pull request 1822), concerns a question of [DL] (NP-completeness on cubic graphs of girth six) and does not treat the diameter. An answer for diameters three to five was not found; "not found" means only that. The reductions in [BLMOP] start from Not-All-Equal 3-SAT and reach diameter six by adding one vertex joined to many gadgets; the reductions here start from cover graphs instead, where sources and sinks are free, and use $`s`$ and $`t`$ themselves as the vertices that make distances short. Directed paths through $`s`$ or $`t`$ cannot make an arc of $`G_0`$ transitive, because a directed path through $`s`$ starts at $`s`$ and one through $`t`$ ends at $`t`$. We do not know whether Theorem 4 is known; [NR] and [Br] were not read for this point beyond the statement quoted from [NR].

## References

- [BLMOP] C. Binucci, G. Liotta, F. Montecchiani, G. Ortali, T. Piselli, On the parameterized complexity of computing st-orientations with few transitive edges, J. Graph Algorithms Appl. 29(1) (2025) 247–266; arXiv:2306.03196; MFCS 2023. Sections 2, 4 and 5 read.
- [Br] G. Brightwell, On the complexity of diagram testing, Order 10 (1993) 297–303. Not consulted.
- [Ch] V. Chvátal, The minimality of the Mycielski graph, in: Graphs and Combinatorics, Lecture Notes in Math. 406, Springer, 1974, 243–246. Not consulted.
- [DL] J. Döcker, S. Linz, Orientations without transitive arcs for cubic graphs and phylogenetic networks, arXiv:2608.28654v1. Read in part.
- [NR] J. Nešetřil, V. Rödl, More on the complexity of cover graphs, Comment. Math. Univ. Carolin. 36 (1995) 269–278. Theorem 1.1 and the introduction read.
- [O] O. Ore, Theory of Graphs, AMS Colloquium Publications 38, 1962. Not consulted; cited after [DL].
