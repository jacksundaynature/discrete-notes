# Codes in regular graphs can be moved to connected graphs

2026-12-25 (version 1).

> **Status.** AMR-2026-075. Written by an AI system (Anthropic Claude). A second AI system (OpenAI Codex) reviewed a working note in Japanese with the same results ([ANS-678](../../reviews/ANS-678-codex-connected-codes.md)). It found the theorem and the corollary proved, found an error in a test program that does not affect the proof, and asked for corrections about earlier work. These changes were made afterwards. A second review ([ANS-682](../../reviews/ANS-682-codex-075-english.md)) read the English text as a proof. It found the theorem and the corollary proved and asked for two small corrections in the text, in the proof of Lemma 2 and in Section 7. They were made afterwards and were not reviewed again. Nothing here is formalized. Not peer reviewed. No human has checked any proof, computation or citation. Novelty is not claimed.

## Abstract

We consider eight kinds of vertex sets that locate an intruder in a graph: identifying codes, locating-dominating sets, and the redundant, error-detecting and error-correcting variants of both. Let d ≥ 3, and let S be a set of one of these kinds in a d-regular graph with at least two components. We show that a few edges can be exchanged such that the graph stays d-regular and becomes connected, and S is still a set of the same kind. So for every positive number n of vertices the minimum size of such a set over all d-regular graphs is attained by a connected graph. This answers a question that was left open in AMR-2026-064. For d = 2 the statement about the minimum is false for identifying codes.

## 1 Definitions and results

Graphs are finite and simple. Let $`S`$ be a set of vertices, the *detectors*. Let $`T_v=N[v]\cap S`$, $`B_v=N(v)\cap S`$ and $`a_v=|B_v|`$. For $`v\notin S`$ we have $`T_v=B_v`$. We call this set the *trace* of $`v`$ and also write $`A_v`$ for it. The set $`S`$ is

- an *identifying code* (ID) if the sets $`T_v`$ of all vertices are nonempty and different;
- a *locating-dominating set* (LD) if the traces of all vertices outside $`S`$ are nonempty and different;
- a *redundant identifying code* (RED:IC) if $`|T_v|\ge2`$ for all $`v`$ and $`|T_u\triangle T_v|\ge2`$ for all $`u\ne v`$;
- an *error-detecting identifying code* (DET:IC) if $`|T_v|\ge2`$ for all $`v`$, and $`|T_u\setminus T_v|\ge2`$ or $`|T_v\setminus T_u|\ge2`$ for all $`u\ne v`$;
- an *error-correcting identifying code* (ERR:IC) if $`|T_v|\ge3`$ for all $`v`$ and $`|T_u\triangle T_v|\ge3`$ for all $`u\ne v`$;
- a *redundant locating-dominating set* (RED:LD) if $`|T_v|\ge2`$ for all $`v`$; $`(B_u\triangle A_v)\setminus\lbrace u\rbrace\ne\emptyset`$ for all $`u\in S`$, $`v\notin S`$; and $`|A_u\triangle A_v|\ge2`$ for all $`u\ne v`$ outside $`S`$;
- an *error-detecting locating-dominating set* (DET:LD) if $`|T_v|\ge2`$ for all $`v`$; $`B_u\ne B_v`$ for all $`u\ne v`$ in $`S`$; $`|A_v\setminus B_u|\ge2`$ or $`B_u\not\subseteq A_v`$ for all $`u\in S`$, $`v\notin S`$; and $`|A_u\setminus A_v|\ge2`$ or $`|A_v\setminus A_u|\ge2`$ for all $`u\ne v`$ outside $`S`$;
- an *error-correcting locating-dominating set* (ERR:LD) if $`|T_v|\ge3`$ for all $`v`$, and $`|(B_u\triangle B_v)\setminus\lbrace u,v\rbrace|\ge3-|\lbrace u,v\rbrace\cap S|`$ for all $`u\ne v`$.

For the last six kinds these are the characterizations of Jean and Seo, as quoted in AMR-2026-058 and AMR-2026-072. We say *code* for a set of any of the eight kinds.

**Theorem 1.** Let $`d\ge3`$, let $`G`$ be a $`d`$-regular graph with at least two connected components, and let $`S`$ be a code of one of the eight kinds in $`G`$. Then there is a $`d`$-regular graph on the same vertex set that has one component less and in which $`S`$ is a code of the same kind.

The theorem does not assume that $`S`$ is small, and there is no condition on the number of vertices. Applied repeatedly, it gives a connected graph.

**Corollary 2.** Let $`d\ge3`$. For each of the eight kinds and every positive integer $`n`$, the minimum size of a code over all $`d`$-regular graphs with $`n`$ vertices is equal to the minimum over the connected ones. If there is no code for the latter, there is none for the former.

What this adds to the earlier reports of this series:

- AMR-2026-064 determines the minimum for ID and LD, for all $`d\ge3`$ and $`n`$, over all $`d`$-regular graphs, and says that connected graphs were not examined. By Corollary 2 its values also hold for connected graphs.
- For RED:IC, DET:IC and ERR:IC, AMR-2026-058 already gives connected graphs for all large $`n`$ and in other ranges. Corollary 2 covers all $`n`$.
- For RED:LD, DET:LD and ERR:LD, version 2 of AMR-2026-072 gives connected graphs for all large $`n`$, and for RED:LD in a larger range. Again Corollary 2 covers all $`n`$.

**The case d = 2.** Here the connected graphs are the cycles, and Corollary 2 is false for ID. By an exhaustive computation, the minimum for the cycle $`C_{11}`$ is 7, but $`C_5\cup C_6`$ has an identifying code with $`3+3=6`$ elements. For $`n=13`$ the minimum for $`C_{13}`$ is 8, and $`C_5\cup C_8`$ has one with $`3+4=7`$ elements. For the other seven kinds we found no such example with $`n\le13`$. For DET:IC and ERR:IC no cycle with at most 13 vertices has a code.

## 2 Exchanging two edges

Let $`K_1`$ and $`K_2`$ be two components of $`G`$. *Exchanging* an edge $`pq`$ of $`K_1`$ and an edge $`xy`$ of $`K_2`$ means that we remove them and add the edges $`py`$ and $`qx`$. The degrees do not change, and the new edges were not there before. If at least one of the two removed edges is not a bridge, then $`K_1`$ and $`K_2`$ become one component: the component of that edge stays connected without it, and the other one falls into at most two parts, each of which gets a new edge.

An edge is a *DD edge* if both ends are detectors, a *cross edge* if exactly one is, and an *NN edge* if none is. Let $`H`$ be the subgraph induced by $`S`$; so $`a_u`$ is the degree of a detector $`u`$ in $`H`$.

We often use the following observation. Let $`M`$ and $`Z`$ be subsets of $`K_1`$, $`q\in M`$, $`y\in K_2`$ and $`M'=(M\setminus\lbrace q\rbrace)\cup\lbrace y\rbrace`$. Then

$$|M'\setminus Z|\ge|M\setminus Z|,\qquad Z\setminus M'\supseteq Z\setminus M,\qquad|M'\triangle Z|\ge|M\triangle Z|.\qquad(1)$$

**Lemma 1** (two cross edges). Let $`x_1y_1`$ and $`x_2y_2`$ be cross edges of $`K_1`$ and $`K_2`$ with $`y_1,y_2\in S`$. Replace them by $`x_1y_2`$ and $`x_2y_1`$. Then $`S`$ is still a code of the same kind

- for the four kinds RED and ERR, always;
- for DET:IC and DET:LD, if $`|A_{x_1}|\ge3`$ and $`|A_{x_2}|\ge3`$;
- for ID and LD, if $`|A_{x_1}|`$ and $`|A_{x_2}|`$ are both at least 2, or both 1, or if $`|A_{x_1}|=1\lt|A_{x_2}|`$ and no $`z\in K_2`$ has $`T_z=\lbrace y_2\rbrace`$ (for LD, no $`z\in K_2\setminus S`$).

*Proof.* Only the traces of $`x_1`$ and $`x_2`$ change. They become $`A_1'=(A_{x_1}\setminus\lbrace y_1\rbrace)\cup\lbrace y_2\rbrace`$ and $`A_2'=(A_{x_2}\setminus\lbrace y_2\rbrace)\cup\lbrace y_1\rbrace`$. The sizes are the same, and $`A_1'`$ and $`A_2'`$ are disjoint. By symmetry we look at $`A_1'`$.

*RED, ERR and DET.* For the unchanged sets in $`K_1`$ we use (1). For the conditions between $`x_1`$ and a detector $`u\in K_1`$ in the LD variants note that the new element $`y_2`$ is different from $`u`$, and that $`B_u\not\subseteq A_{x_1}`$ implies $`B_u\not\subseteq A_1'`$, since $`y_2\notin B_u`$. Now let $`Z`$ be an unchanged set $`T_z`$ or $`B_z`$ with $`z\in K_2`$. Then $`A_1'\setminus Z`$ contains $`A_{x_1}\setminus\lbrace y_1\rbrace`$, which has at least 1 element for RED and at least 2 for ERR and DET. This is enough for DET, and for the conditions with a detector in RED:LD and ERR:LD. In the remaining cases for RED and ERR we have $`|Z|\ge2`$ and $`|Z|\ge3`$, respectively, so $`Z\setminus\lbrace y_2\rbrace`$ has at least 1 or 2 elements, and they are not in $`A_1'`$ either. So the symmetric difference has at least 2 or 4 elements. The same holds for $`A_1'`$ and $`A_2'`$, which are disjoint.

*ID and LD.* If both sizes are at least 2, then $`A_1'`$ and $`A_2'`$ contain elements of both components, unlike the unchanged sets. If both sizes are 1, then $`A_1'=\lbrace y_2\rbrace`$ and $`A_2'=\lbrace y_1\rbrace`$, and before the exchange only $`x_2`$ and $`x_1`$ had these sets. In the third case $`A_1'=\lbrace y_2\rbrace`$ is different from the other sets by assumption, and $`A_2'`$ contains elements of both components. ∎

**Lemma 2** (two DD edges). Let $`uv`$ and $`xy`$ be DD edges of $`K_1`$ and $`K_2`$. Replace them by $`uy`$ and $`vx`$. Then $`S`$ is still a code of the same kind

- for LD, RED:LD and ERR:LD, always; for ERR:IC, if $`a_u\ge3`$ and $`a_x\ge3`$;
- for RED:IC, if $`a_u+a_y\ge4`$ and $`a_v+a_x\ge4`$;
- for ID, if $`a_u\ge2`$ and $`a_v\ge2`$;
- for DET:LD, if $`a_u,a_v,a_x,a_y\ge2`$; for DET:IC, if moreover $`a_u\ge3`$ and $`a_x\ge3`$.

*Proof.* The traces of the vertices outside $`S`$ do not change. This settles LD. The sets $`B_u,B_v,B_x,B_y`$ change, for example $`B_u'=(B_u\setminus\lbrace v\rbrace)\cup\lbrace y\rbrace`$. The numbers $`a_u,a_v,a_x,a_y`$ do not change. We look at $`u`$; the arguments for $`v`$, $`x`$ and $`y`$ are the same.

*RED:IC, DET:IC, ERR:IC.* For unchanged sets in $`K_1`$ we use (1). The set $`T_u'`$ contains $`u`$ and $`y`$, and $`T_v'`$ contains $`v`$ and $`x`$, and none of these four elements is in both sets. The sets $`T_u'`$ and $`T_x'`$ are disjoint. For an unchanged set $`Z`$ in $`K_2`$ we have $`|T_u'\setminus Z|\ge a_u`$ and $`|Z\setminus T_u'|\ge|Z|-1`$. This is enough: for RED the sum is at least $`1+1`$, for ERR at least $`2+2`$, and for DET we have $`a_u\ge2`$. Finally $`u`$ and $`y`$ are now adjacent, and $`|T_u'\setminus T_y'|=a_u-1`$ and $`|T_y'\setminus T_u'|=a_y-1`$. For RED we need $`a_u+a_y\ge4`$. For DET we need at least one of $`a_u-1`$ and $`a_y-1`$ to be at least 2; this follows from $`a_u\ge3`$. For the pair $`v,x`$, the corresponding condition follows from $`a_x\ge3`$. For ERR we need $`a_u+a_y\ge5`$; this holds since $`a_u\ge3`$ and $`a_y\ge2`$.

*ID.* The four changed sets contain elements of both components, unlike the unchanged ones. As before, among the four only $`T_u'=T_y'`$ and $`T_v'=T_x'`$ are possible, and they need $`a_u=1`$ and $`a_v=1`$, respectively.

*The conditions between a detector and a vertex $`w`$ outside $`S`$ for the LD variants.* First let $`w\in K_1`$. Then $`y\in B_u'\setminus A_w`$, which is enough for RED and DET. For ERR the set $`(B_u\triangle A_w)\setminus\lbrace u\rbrace`$ loses at most one element and gains $`y`$. Now let $`w\in K_2`$. For RED the set $`A_w\setminus\lbrace y\rbrace`$ is not empty. For ERR we have $`|B_u\setminus\lbrace v\rbrace|\ge1`$ and $`|A_w\setminus\lbrace y\rbrace|\ge2`$. For DET we have $`a_u\ge2`$, so $`B_u'`$ contains an element of $`K_1`$ and $`B_u'\not\subseteq A_w`$.

*Two detectors, for DET:LD and ERR:LD.* In both cases $`a_u\ge2`$. Let $`b\ne u`$ be a detector. If $`b\in K_1`$, then $`y`$ is in $`B_u'`$ but not in the set of $`b`$, and $`y`$ is neither $`u`$ nor $`b`$. If $`b\in K_2`$, let $`r\in B_u\setminus\lbrace v\rbrace`$. The only elements of $`K_1`$ in the sets of $`K_2`$ after the exchange are $`v`$ in $`B_x'`$ and $`u`$ in $`B_y'`$. So $`r`$ is not in the set of $`b`$, and $`r`$ is neither $`u`$ nor $`b`$. ∎

## 3 Components in which all cross edges are bridges

**Lemma 3.** Let $`d\ge3`$, and let $`S`$ be a code of any of the eight kinds. Let $`K`$ be a component in which every cross edge is a bridge; this includes the case that there is no cross edge. Then there is a connected set $`P\subseteq K`$ of detectors such that at most one edge joins $`P`$ to other vertices. This edge is a cross edge. So all vertices of $`P`$ have $`a=d`$, except possibly one, which has $`a=d-1`$. There is a DD edge $`uv`$ with $`u,v\in P`$ that is not a bridge, with $`a_u=d`$ and $`a_v\ge d-1`$.

*Proof.* If there is no cross edge, then $`K\subseteq S`$, since every vertex outside $`S`$ has a neighbour in $`S`$, and we take $`P=K`$. Otherwise remove all cross edges and contract each remaining connected piece to a point. The result is a tree with at least one edge. Take the piece $`P`$ that belongs to a leaf. Exactly one cross edge leaves it. If $`P`$ were outside $`S`$, each of its vertices would have a cross edge. So $`P`$ would be a single vertex of degree 1, a contradiction. So $`P\subseteq S`$. Inside $`P`$ every vertex has degree at least $`d-1\ge2`$. So there is a cycle in $`P`$, and at least one end of each of its edges has $`a=d`$. ∎

**Lemma 4.** Let $`d\ge3`$, and let $`S`$ be an ID or LD. If a component $`K`$ contains no DD edge, it contains a cross edge that is not a bridge.

*Proof.* Otherwise Lemma 3 would give a DD edge. ∎

## 4 The four kinds RED and ERR

Since $`|T_v|\ge2`$, every detector has a neighbour in $`S`$. Take two components. If both contain a cross edge that is not a bridge, we use Lemma 1. Otherwise let $`K_1`$ be a component in which all cross edges are bridges. Take $`uv`$ from Lemma 3 and any DD edge $`xy`$ of $`K_2`$ with $`a_x\ge a_y`$, and use Lemma 2. For RED:IC the condition for $`T_x`$ and $`T_y`$ gives $`(a_x-1)+(a_y-1)\ge2`$. So $`a_x\ge2`$, $`a_u+a_y\ge3+1`$ and $`a_v+a_x\ge2+2`$. For ERR:IC it gives $`(a_x-1)+(a_y-1)\ge3`$. So $`a_x\ge3`$, and $`a_u=d\ge3`$. ∎

## 5 Locating-dominating sets

**A. All cross edges of $`K_1`$ are bridges.** Take $`uv`$ from Lemma 3. If $`K_2`$ contains a DD edge, use Lemma 2. If not, let $`x_2y_2`$ with $`y_2\in S`$ be a cross edge of $`K_2`$ that is not a bridge (Lemma 4). Replace $`uv`$ and $`x_2y_2`$ by $`ux_2`$ and $`vy_2`$. Only the trace of $`x_2`$ changes, and now it contains $`u`$. Since $`a_u=d`$, no other vertex outside $`S`$ is adjacent to $`u`$. So the new trace is different from all others.

**B. Both components contain a cross edge that is not a bridge.** Let $`x_1y_1`$ and $`x_2y_2`$ be such edges. If Lemma 1 does not apply, then after renaming the components $`|A_{x_1}|=1\lt|A_{x_2}|`$, and there is $`w\in K_2\setminus S`$ with $`A_w=\lbrace y_2\rbrace`$. Use $`wy_2`$ instead of $`x_2y_2`$. Now both traces have size 1, and $`x_1y_1`$ is not a bridge. ∎

## 6 Identifying codes

**A. All cross edges of $`K_1`$ are bridges.** Take $`P`$ and $`uv`$ from Lemma 3. If $`K_2`$ contains a DD edge, use Lemma 2; we have $`a_u,a_v\ge2`$.

Suppose that $`K_2`$ contains no DD edge. Then $`T_y=\lbrace y\rbrace`$ for the detectors $`y`$ in $`K_2`$, so every trace in $`K_2`$ has at least 2 elements. Let $`x_2y_2`$ with $`y_2\in S`$ be a cross edge of $`K_2`$ that is not a bridge (Lemma 4). Replace $`uv`$ and $`x_2y_2`$ by $`ux_2`$ and $`vy_2`$. The new sets of $`x_2`$, $`y_2`$ and $`v`$ are

$$(A_{x_2}\setminus\lbrace y_2\rbrace)\cup\lbrace u\rbrace,\qquad\lbrace y_2,v\rbrace,\qquad(T_v\setminus\lbrace u\rbrace)\cup\lbrace y_2\rbrace.$$

They contain elements of both components. The first does not contain $`y_2`$, and the third has at least $`d\ge3`$ elements. So they are different from each other and from all other sets. The remaining changed set is $`T_u'=T_u\setminus\lbrace v\rbrace`$, which has $`d`$ elements.

It can happen that $`T_u'=T_t`$ for some $`t\in K_1`$. Then $`u\in T_t`$, and since all neighbours of $`u`$ are detectors, $`t`$ is a detector. Moreover $`t\in T_t\subset T_u`$ and $`a_t=d-1`$. So $`t`$ is a neighbour of $`u`$. Hence $`t\in P`$, and $`t`$ is the only vertex of $`P`$ with $`a_t=d-1`$. It has $`d-1\ge2`$ neighbours in $`S`$. One of them is not $`u`$, and it is in $`T_u`$ and thus adjacent to $`u`$. So $`ut`$ is an edge of a triangle and not a bridge. In this case we use $`ut`$ instead of $`uv`$. The arguments above remain valid, since $`a_t\ge d-1`$. If again $`T_u\setminus\lbrace t\rbrace=T_{t'}`$ with an unchanged set $`T_{t'}`$, then $`t'`$ would be a second neighbour of $`u`$ in $`P`$ with $`a_{t'}=d-1`$, a contradiction.

**B. Both components contain a cross edge that is not a bridge.** Let $`x_1y_1`$ and $`x_2y_2`$ be such edges. If Lemma 1 does not apply, then after renaming the components $`|A_{x_1}|=1\lt|A_{x_2}|`$, and there is $`z\in K_2`$ with $`T_z=\lbrace y_2\rbrace`$. If $`z\notin S`$, we use $`zy_2`$ as in Section 5. If $`z\in S`$, then $`z=y_2`$, and $`y_2`$ has no neighbour in $`S`$.

- *B1. $`K_2`$ contains a DD edge.* Then some detector $`y\in K_2`$ with $`a_y\ge1`$ has a cross edge $`xy`$. Otherwise the component of $`H`$ that contains a DD edge would be all of $`K_2`$. We use $`x_1y_1`$, which is not a bridge, and $`xy`$. If $`|A_x|\ge2`$ and some $`w\in K_2`$ has $`T_w=\lbrace y\rbrace`$, then $`w\notin S`$, since $`T_y\ne\lbrace y\rbrace`$, and we use $`wy`$ instead of $`xy`$. In each case Lemma 1 applies.
- From now on $`K_2`$ contains no DD edge. So all traces in $`K_2`$ have at least 2 elements.
- *B2. Some vertex $`x\in K_1`$ outside $`S`$ has $`|A_x|\ge2`$.* Use one of its cross edges and $`x_2y_2`$, which is not a bridge.
- From now on all traces in $`K_1`$ have exactly 1 element. So every vertex of $`K_1`$ outside $`S`$ has $`d-1\ge2`$ NN edges, and there is a cycle of NN edges. Let $`w_1w_2`$ be one of its edges. It is not a bridge.
- *B3. $`K_2`$ contains an NN edge.* Exchange it with $`w_1w_2`$. This does not change any set.
- *B4. $`K_2`$ contains no NN edge.* Then every trace in $`K_2`$ has $`d`$ elements. Replace $`w_1w_2`$ and $`x_2y_2`$ by $`w_1y_2`$ and $`w_2x_2`$. The set of $`w_1`$ becomes $`A_{w_1}\cup\lbrace y_2\rbrace`$ and contains elements of both components. The set of $`x_2`$ becomes $`A_{x_2}\setminus\lbrace y_2\rbrace`$ with $`d-1\ge2`$ elements. The other sets in $`K_2`$ have 1 or $`d`$ elements. No other set changes. ∎

## 7 Error-detecting codes

Let $`S`$ be a DET:IC or a DET:LD. We call a vertex outside $`S`$ *large* if its trace has at least 3 elements. The other vertices outside $`S`$ have traces with exactly 2 elements, which we call *pairs*. A cross edge is *good* if its end outside $`S`$ is large.

- (a) Two pairs are disjoint, since otherwise both differences would have at most one element. So every detector is in at most one pair.
- (b) For DET:IC every DD edge has an end with $`a\ge3`$, since $`|T_u\setminus T_v|\le a_u-1`$ for a DD edge $`uv`$.
- (c) For DET:LD let $`l`$ be a *leaf*, that is, a detector with $`B_l=\lbrace p\rbrace`$. Then $`p`$ is not in a pair $`A`$, since $`B_l\subseteq A`$ and $`|A\setminus B_l|=1`$ would violate the definition. Different leaves have different neighbours.

**B. Both components contain a good cross edge that is not a bridge.** Use Lemma 1.

**A. All good cross edges of $`K_1`$ are bridges.** This includes the case that there are none. Remove the good cross edges and contract the remaining pieces. Let $`Q`$ be the piece of a leaf of the resulting tree, or $`Q=K_1`$ if there is no good cross edge. At most one good cross edge leaves $`Q`$. A large vertex has at least 3 good cross edges, so $`Q`$ contains none. So $`Q`$ consists of detectors and of vertices whose traces are pairs, and it contains detectors. By (a) the detectors in $`Q`$ have $`a\ge d-1\ge2`$, except possibly one, which has $`a\ge d-2\ge1`$. Since DD edges were not removed, $`Q`$ contains with a detector its whole component in $`H`$. This component has at most one leaf and no isolated vertex, so it is not a tree. Hence there is a cycle $`C`$ of $`H`$ in $`Q`$. Its edges are not bridges, and its vertices have $`a\ge2`$.

- *A1. $`K_2`$ contains a DD edge whose ends both have $`a\ge2`$.* Use this edge and an edge of $`C`$ with Lemma 2. For DET:IC choose the names with (b).
- From now on every DD edge of $`K_2`$ contains a leaf. So the components of $`H`$ in $`K_2`$ are stars. For DET:IC this is impossible: if $`l`$ and $`l'`$ are leaves with the same neighbour $`p`$, then $`T_l=\lbrace l,p\rbrace`$ and $`T_{l'}=\lbrace l',p\rbrace`$, and if $`l`$ and $`p`$ are both leaves, then $`T_l=T_p`$. So $`S`$ is a DET:LD, and by (c) the DD edges of $`K_2`$ form a perfect matching of the detectors in $`K_2`$. Every detector in $`K_2`$ is the neighbour of a leaf. So by (c) all vertices of $`K_2`$ outside $`S`$ are large. Some good cross edge of $`K_2`$ is not a bridge: otherwise we remove all cross edges and contract the pieces, and some piece would have only one cross edge, but a DD edge has $`2(d-1)\ge4`$ cross edges and a vertex outside $`S`$ has at least 3.
- *A2. $`K_1`$ contains a good cross edge.* Use it together with a good cross edge of $`K_2`$ that is not a bridge, and Lemma 1.
- *A3. $`K_1`$ contains no good cross edge.* This case needs up to three exchanges at the same time.

**The case A3.** All traces in $`K_1`$ are pairs, and all detectors in $`K_1`$ have $`a\ge d-1\ge2`$. By (a) at most one of the two edges of $`C`$ at a vertex joins the two elements of a pair. So $`C`$ has an edge $`uv`$ such that $`\lbrace u,v\rbrace`$ is not a trace. Let $`lp`$ be a DD edge of $`K_2`$. We make the following exchanges simultaneously. If step 2 is omitted, omit the condition $`x_3\ne x_2`$ in step 3. In the verification below, statements involving an absent repair are omitted.

1. Replace $`uv`$ and $`lp`$ by $`up`$ and $`vl`$.
2. If $`u`$ is in a pair $`A_w=\lbrace u,z\rbrace`$, take a vertex $`x_2\in K_2\setminus S`$ adjacent to $`l`$, and replace $`wu`$ and $`x_2l`$ by $`wl`$ and $`x_2u`$.
3. If $`v`$ is in a pair $`A_{w'}=\lbrace v,z'\rbrace`$, take a vertex $`x_3\in K_2\setminus S`$ with $`x_3\ne x_2`$ adjacent to $`p`$, and replace $`w'v`$ and $`x_3p`$ by $`w'p`$ and $`x_3v`$.

Each of $`l`$ and $`p`$ has $`d-1\ge2`$ neighbours outside $`S`$, so the choices are possible. We have $`w\ne w'`$, $`z\ne v`$ and $`z'\ne u`$, since $`\lbrace u,v\rbrace`$ is not a trace. The new edges are different and join $`K_1`$ and $`K_2`$. The degrees, the numbers $`a`$ and the sizes of the traces do not change. We check the conditions for DET:LD.

*Two detectors.* The changed sets are $`B_l'=\lbrace v\rbrace`$, $`B_p'=\lbrace u\rbrace`$, $`B_u'=(B_u\setminus\lbrace v\rbrace)\cup\lbrace p\rbrace`$ and $`B_v'=(B_v\setminus\lbrace u\rbrace)\cup\lbrace l\rbrace`$. The other detectors in $`K_1`$ have sets with at least 2 elements, all in $`K_1`$. The other detectors in $`K_2`$ have sets with one element, in $`K_2`$. All these sets are different.

*A detector and a pair.* A pair $`A`$ and a detector $`b`$ satisfy the condition if and only if the set of $`b`$ is not contained in $`A`$. The changed pairs are $`A_w'=\lbrace z,l\rbrace`$ and $`A_{w'}'=\lbrace z',p\rbrace`$. The elements $`u`$ and $`v`$ are now in no pair.

- $`B_l'`$ and $`B_p'`$ are contained in no pair, since $`v`$ and $`u`$ are in none.
- For another detector $`b\in K_2`$ the element of $`B_b`$ is neither $`l`$ nor $`p`$. It is in $`K_2`$ and so in no pair.
- For another detector $`b\in K_1`$ the set $`B_b`$ has at least 2 elements in $`K_1`$, so it is not contained in $`A_w'`$ or $`A_{w'}'`$. For the unchanged pairs nothing has changed.
- $`B_u'`$ contains $`p`$ and an element of $`K_1`$. If it were contained in a pair, then $`B_u'=\lbrace z',p\rbrace`$ and $`B_u=\lbrace v,z'\rbrace=A_{w'}`$, which the definition excluded before the exchange. In the same way $`B_v'`$ is not contained in a pair.

*A detector and a large vertex.* An unchanged large vertex is in $`K_2`$, and its trace $`A`$ is in $`K_2`$. The sets $`B_l'`$, $`B_p'`$, $`B_u'`$, $`B_v'`$ and those of the other detectors in $`K_1`$ contain elements of $`K_1`$, so they are not contained in $`A`$. For the other detectors in $`K_2`$ nothing has changed. Now consider $`A_{x_2}'=(A_{x_2}\setminus\lbrace l\rbrace)\cup\lbrace u\rbrace`$. It contains at least 2 elements of $`K_2`$, none of them $`l`$. None of these is in $`B_l'`$, $`B_p'`$, $`B_v'`$ or in the sets of the other detectors in $`K_1`$. So the difference has at least 2 elements. For $`B_u'`$ and for the other detectors in $`K_2`$ at least one of these elements remains, and also $`u`$. The same argument with exchanged roles holds for $`A_{x_3}'=(A_{x_3}\setminus\lbrace p\rbrace)\cup\lbrace v\rbrace`$.

*Two vertices outside $`S`$.* All pairs are still disjoint. A pair in $`K_1`$ and a trace with at least 3 elements have at most one common element, and the same is true for $`A_w'`$ and $`A_{w'}'`$: each contains one element of $`K_1`$, which is neither $`u`$ nor $`v`$ and so is in no trace with at least 3 elements. So one difference has at least 2 elements. For $`A_{x_2}'`$ or $`A_{x_3}'`$ and an unchanged trace in $`K_2`$ we use (1). Finally suppose that $`|A_{x_2}\setminus A_{x_3}|\ge2`$. Then $`A_{x_2}'\setminus A_{x_3}'`$ contains $`u`$ and all elements of $`A_{x_2}\setminus A_{x_3}`$ except possibly $`l`$, so it has at least 2 elements. The other case is the same.

*Connectedness.* Remove from $`K_1`$ the edges $`uv`$, $`wu`$, $`w'v`$ and from $`K_2`$ the edges $`lp`$, $`x_2l`$, $`x_3p`$. Each remaining part contains one of the ends of these edges. The new edges connect $`u,p,x_2,w'`$ with each other, and $`v,l,w,x_3`$ with each other. The rest of the cycle $`C`$ consists of DD edges other than $`uv`$. It is still there and connects $`u`$ and $`v`$. So $`K_1\cup K_2`$ is one component. If step 2 or 3 is not needed, the same argument holds without the corresponding vertices.

This proves Theorem 1. ∎

## 8 Computations

None of the computations is used in the proof of Theorem 1 and Corollary 2. The statements about $`d=2`$ in Section 1 are computations (`two.py`). The programs use only the standard library of Python 3.

`codes.py` contains the definitions of Section 1. `join.py` follows the case distinctions of Sections 4 to 7 and makes every choice that the proof leaves free at random. After each step we check from the definitions that $`S`$ is a code of the same kind, that the graph is $`d`$-regular, and that it is connected.

- `test_small.py` takes all codes in the 41 connected $`d`$-regular graphs with $`n\le10`$ for $`d=3`$ and $`n\le8`$ for $`d=4,5`$. It joins pairs of them: all pairs of a kind and degree if there are at most 6000, and 6000 random pairs otherwise. These were 90749 pairs without a failure. The numbers of graphs agree with the sequences A002851, A006820 and A006821 of the OEIS.
- `test_cases.py` joins 75951 pairs with $`3\le d\le6`$, among them pairs made for the rare cases. There was no failure. The program requires that each of 28 cases of the proof occurs.
- *One exchange is not always enough.* `test_cases.py` contains 25 pairs for the case A3 with $`d=3`$ in which all detectors in $`K_1`$ have $`a=2`$. For none of them there is an exchange of one edge of $`K_1`$ and one edge of $`K_2`$ after which $`S`$ is still a DET:LD.
- As a control, `test_cases.py` exchanges random cross edges without the conditions of Lemma 1. For ID, LD, DET:IC and DET:LD this destroys some of the codes.
- `regression.py` contains an example of the reviewer with $`d=5`$ and 98 vertices. An earlier version of `join.py` did not require that $`u`$ is in the set $`P`$ of Lemma 3. In Section 6, case A, a second coincidence can then occur, and for this example the program returned a set that is not an identifying code. The tests above had not found this error. With the correction all 200 random choices for this example succeed.

The reviewer compared `codes.py` with a separately written program on all graphs with at most 5 vertices, and made 4787 joins with separately written checks (ANS-678, Section 5). For the condition of Lemma 2 for ID, $`a_u,a_v\ge2`$, it also made 72 exchanges between two cubes (ANS-682).

## 9 Earlier work and searches

**This series.** AMR-2026-058, Lemma 5, joins two graphs with codes of the kinds RED:IC, DET:IC or ERR:IC by the exchange of two cross edges. Lemma 1 extends it to the other kinds. The argument that some cross edge is not a bridge is used in Section 5 of AMR-2026-058 and in Section 5 of AMR-2026-072 for special graphs.

**Other work.** Foucaud and Perarnau [FP] study bounds for the size of identifying codes in terms of degrees, among others for regular graphs; we have seen the abstract. Papers about *connected identifying codes*, for example [FST], ask that the detectors induce a connected graph. This is a different condition.

On 2026-12-25 we searched arXiv, Crossref, DataCite (which covers Zenodo), the OEIS, the web, and issues, pull requests and code on GitHub. The reviewer made a separate search. We found neither the statement of Corollary 2 for any of the eight kinds, apart from the results of this series quoted above, nor an exchange of edges that preserves an arbitrary code. We read only titles and abstracts of most of the results, so such a remark may exist in a paper that we did not read.

## 10 What is not shown

- *d = 2.* For the seven kinds other than ID we do not know whether Corollary 2 holds for all $`n`$.
- *Stronger connectedness.* We did not examine whether the graph can be made 2-connected, or whether other properties, such as the girth, can be kept.
- *A formal proof.* Nothing in this report has been checked in a proof assistant.

## 11 Provenance

- The choice of the problem among several candidates, the proofs, the programs and this text: Claude.
- The error in `join.py`, the example in `regression.py`, the correction of the program, the hint to Lemma 5 of AMR-2026-058 and the correction of a citation: Codex (ANS-678).

## References

- [FP] F. Foucaud, G. Perarnau, Bounds for identifying codes in terms of degree parameters, arXiv:1103.3756. Only the abstract seen by us.
- [FST] N. Fazlollahi, D. Starobinski, A. Trachtenberg, Connected identifying codes for sensor network monitoring, *2011 IEEE Wireless Communications and Networking Conference*, <https://doi.org/10.1109/wcnc.2011.5779276>. Not seen by us; the reviewer read parts of it.
- AMR-2026-058: [The minimum size of fault-tolerant identifying codes in regular graphs with a given number of vertices](../fault-tolerant-identifying-codes-orders/paper.md).
- AMR-2026-064: [The minimum size of identifying codes and locating-dominating sets in regular graphs with a given number of vertices](../identifying-codes-regular-graphs/paper.md).
- AMR-2026-072: [The minimum size of fault-tolerant locating-dominating sets in regular graphs](../fault-tolerant-locating-dominating-sets/paper.md).

## Changes

- 2026-12-26 (correction, no new version), after an audit by OpenAI Codex ([ANS-797](../../reviews/ANS-797-codex-audit-075.md)): the abstract, Theorem 1 and `README.md` say "with at least two components" instead of "not connected", and Corollary 2 and the summaries say that $`n`$ is positive. This excludes the graph without vertices. The proof is unchanged.
- 2026-12-25 (version 1): first version.
