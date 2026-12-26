# Acyclic cuts in tournaments: NP-completeness for fixed bounds

2026-12-26 (version 1)

> **Status.** AMR-2026-189. Written by AI systems, OpenAI Codex and Anthropic Claude. The reduction and Theorem 2 are by Codex ([ANS-1001](../../reviews/ANS-1001-codex-attack-k22-tournament.md)). Claude checked the proof line by line, rewrote and shortened it, extended Theorem 1 from the bounds $`2,2`$ to all fixed bounds, and wrote a separate program. A separate review by Codex, [ANS-1027](../../reviews/ANS-1027-codex-review-acycliccuts-189.md), found both theorems and all four lemmas correct; it gave a proof for one control that the program had checked only in part (Section 7). This proof and two small changes of wording were added; they were not reviewed again. A provisional inference in ANS-1001 (its lines 147 to 153, that one separator supplies both colour orders) was withdrawn by Codex in ANS-1027; it is not used here. **Not peer reviewed. No human has checked any proof, computation or citation.** Nothing is formalized. Novelty is not claimed (Section 7).

## Abstract

For fixed numbers $`k_1,k_2`$ we consider the question whether the vertices of a given tournament can be partitioned into sets $`V_1,V_2`$ with $`|V_i|\ge k_i`$ such that the arcs between $`V_1`$ and $`V_2`$ form an acyclic digraph. If one of the numbers is $`1`$, this is trivial. We show that it is NP-complete for every fixed pair $`k_1,k_2\ge2`$. We also show that a natural algorithm, which guesses a bounded number of vertices on each side, draws all forced conclusions and puts the remaining vertices on one side, fails on some tournaments, although it had made no error on thousands of small ones.

## 1. Results

A *cut* of a tournament is a partition of its vertex set into two *sides*. We call it *acyclic* if the arcs between the sides form a digraph without directed cycles, and *proper* if both sides have at least two vertices. Bang-Jensen, Picasarri-Arrieta and Yeo asked:

> **Problem 3** [BPY, page 4]. What is the complexity of deciding for given numbers $`k_1,k_2\geqslant1`$ whether a tournament $`T`$ contains a spanning acyclic bipartite tournament $`B=(V_1,V_2,A)`$ where $`|V_i|\geqslant k_i`$ for $`i=1,2`$?

They do not say whether $`k_1,k_2`$ belong to the input, and they do not single out fixed numbers or the case $`k_1=k_2=2`$; so the source does not state that the case of fixed numbers is open. If they do, the problem is NP-complete by [AMR-2026-153](../acyclic-cuts-tournaments/paper.md), where the case of fixed numbers was left open. If $`k_1=1`$ or $`k_2=1`$, the answer is yes if and only if there are at least $`k_1+k_2`$ vertices, because a cut with a single vertex on one side is acyclic.

**Theorem 1.** For all fixed $`k_1,k_2\ge2`$ it is NP-complete to decide whether a tournament has an acyclic cut whose sides have at least $`k_1`$ and $`k_2`$ vertices. This remains true for tournaments with the following property:

```math
\text{for any two vertices } u\ne v \text{ there is a vertex } w \text{ with } u\to w\to v.\qquad\text{(H)}
```

For tournaments with at least four vertices, (H) means that no acyclic cut has a side with exactly two vertices (Section 2). Theorem 1 contains the theorem for numbers in the input.

**Theorem 2.** Let $`b\ge4`$. Consider the following procedure for finding a proper acyclic cut. For all choices of at most $`b`$ vertices, with prescribed sides and at least two on each side: determine the sides of further vertices by any rules that are valid for every acyclic cut with the prescribed sides; then put all remaining vertices on one side, or all on the other, and test whether the cut is acyclic. There are tournaments with a proper acyclic cut for which this procedure finds none. For $`b=4`$ there is one with $`1661`$ vertices.

## 2. Preliminaries

Colour the sides $`0`$ and $`1`$. A bipartite tournament with a directed cycle has one of length $`4`$, because a chord between vertices at distance three on a longer cycle shortens it. So a cut is not acyclic if and only if there is a directed $`4`$-cycle whose vertices have alternating colours. We use this in the following form.

**(R)** *In an acyclic cut let $`x\ne y`$ have the same colour, and let $`x\to u\to y`$ with $`u`$ of the other colour. Then every $`z`$ with $`y\to z\to x`$ has the colour of $`x`$ and $`y`$.*

If $`\{u,v\}`$ is a side of a cut, the cut is acyclic if and only if there are not both a path $`u\to w\to v`$ and a path $`v\to w'\to u`$. This gives the statement about (H).

For the reduction let $`R(a,b,c,d)`$ be the condition on four colours that $`a=c\ne b=d`$ does **not** hold. The tournament on $`v_0,v_1,v_2,v_3`$ with $`v_0\to v_1\to v_2\to v_3\to v_0`$, $`v_0\to v_2`$, $`v_1\to v_3`$ has only this directed $`4`$-cycle. So a cut of it is acyclic if and only if the colours satisfy $`R`$.

**Formulas.** We reduce from 3-SAT; literals in a clause may be repeated. For a formula with $`\nu`$ variables take $`d=2\nu+2`$ *columns*: $`A`$ and $`B`$, and columns $`x,\bar x`$ for each variable. If the columns get colours with $`A=0`$ and $`B=1`$, then

- $`R(x,A,\bar x,A)`$ and $`R(x,B,\bar x,B)`$ hold if and only if $`x`$ and $`\bar x`$ have different colours;
- if this is so for all variables, $`R(l_1,\bar l_2,l_3,B)`$ fails if and only if $`l_1=l_2=l_3=0`$.

So the formula is satisfiable if and only if there are colours of the columns with $`A=0`$, $`B=1`$ that satisfy the $`q=2\nu+(\text{number of clauses})`$ constraints given by the first item for each variable and by the second for each clause.

## 3. The construction

**Two small tournaments.** A number $`m`$ stands for the set of the positions of the ones in its binary expansion, starting with position $`0`$. Let $`F`$ be the tournament on $`0,\dots,12`$ and $`C`$ the one on $`0,\dots,6`$ in which the out-neighbourhoods of the vertices are, in this order,

```math
\begin{aligned}
F:&\quad 2794,\ 5500,\ 3001,\ 5616,\ 7841,\ 6080,\ 3732,\ 7426,\ 2641,\ 5258,\ 6405,\ 4650,\ 325;\\
C:&\quad 70,\ 108,\ 16,\ 37,\ 11,\ 85,\ 28.
\end{aligned}
```

Further let $`D=8064`$, the set $`\{7,\dots,12\}`$, and

| $`p`$ | $`B_{p,0}`$ | $`B_{p,1}`$ | $`B_{p,2}`$ |
|---|---:|---:|---:|
| 0 | 2757 | 3008 | 3717 |
| 1 | 5538 | 5890 | 5896 |

Colour $`p`$ belongs to the vertices of $`F`$ of parity $`p`$: even is $`0`$, odd is $`1`$.

**Lemma 3.**

1. If $`i<j`$ have different parity, then $`i\to j`$ in $`F`$. The only proper acyclic cut of $`F`$ is the one into even and odd vertices.
2. The seven sets $`D,B_{p,h}`$ are pairwise incomparable. If $`M`$ is one of them and $`i`$ a vertex of $`F`$, then $`M\setminus\{i\}`$ and $`N_F^+(i)`$ are incomparable.
3. $`B_{p,h}`$ and $`D`$ contain the same vertices of parity $`1-p`$. There are $`i<7\le j`$ of parity $`p`$ with $`i\in B_{p,h}`$ and $`j\notin B_{p,h}`$.
4. Every vertex of $`C`$ has an in-neighbour, and an out-neighbour different from $`r`$ for each $`r\in\{0,1,2,3\}`$.
5. Let $`X`$ be a set of at least two vertices of $`C`$ such that $`N_C^+(j)\setminus N_C^+(i)\subseteq X`$ for all $`i<j`$ in $`X`$. Then $`0,1\in X`$.

*Proof.* These are finite statements about the given numbers, checked by the function `finite_facts` in `check.py`. For 5 it suffices to start with each of the $`21`$ pairs and to add the required vertices. $`\square`$

**The vertices.** The tournament $`T`$ consists of $`0,\dots,6`$ of $`F`$, then a sequence of *slots* separated by *separators*, then $`7,\dots,12`$ of $`F`$. This gives the vertices an order, up to the order within slots. The vertices in between are *ordinary vertices*, each in one column, and *anchors*. An anchor has a colour $`p`$ and a type $`h\in\{0,1,2\}`$.

A *triangle of colour $`p`$&#8203;* consists of three anchors of colour $`p`$ and types $`0,1,2`$ with $`0\to1\to2\to0`$. There is a separator after every slot, also after the last one; it consists of a triangle of colour $`0`$ followed by a triangle of colour $`1`$. The triangles of the last separator are called $`G_0`$ and $`G_1`$.

Number the columns $`0,\dots,d-1`$, beginning with $`A,B`$. Column $`i`$ contains a *first* vertex $`f_i`$, a *last* vertex $`l_i`$, vertices $`c_0,\dots,c_6`$, and for its $`t`$-th occurrence in the list of constraints a *port* $`p_t`$ and three vertices $`w_{t,0},w_{t,1},w_{t,2}`$. The slots are, in this order:

1. one slot for each of $`f_0,\dots,f_{d-1}`$;
2. for each constraint one slot with its four ports $`v_0,v_1,v_2,v_3`$, with the arcs given in Section 2;
3. for each column, and for $`t=1,2,\dots`$, three slots for $`w_{t,0},w_{t,1},w_{t,2}`$;
4. for each column one slot with $`c_0`$, an anchor $`a`$ of colour $`0`$, $`c_1`$, an anchor $`b`$ of colour $`1`$, where $`a,b`$ have type $`0`$ and $`c_0\to a\to c_1\to b\to c_0`$, $`a\to b`$; then five slots for $`c_2,\dots,c_6`$;
5. one slot for each of $`l_{d-1},\dots,l_0`$, in this reverse order.

**The arcs.** Arcs inside $`F`$ are as in $`F`$. The out-neighbours in $`F`$ of an ordinary vertex are $`D`$, those of an anchor $`B_{p,h}`$. An arc is *forward* if it goes from the earlier to the later vertex. The arcs not yet given are:

- *Anchors.* Between anchors of different colours: forward. Between anchors of the same colour that are not in one triangle: backward.
- *Anchors and ordinary vertices:* forward, except that every vertex of $`G_0`$ beats $`f_A`$ and every vertex of $`G_1`$ beats $`f_B`$.
- *Ordinary vertices of different columns:* forward.
- *Ordinary vertices of one column.* $`f_i`$ loses to all others and $`l_i`$ beats all others. The arcs among $`c_0,\dots,c_6`$ are those of $`C`$. Each port beats $`c_3`$ and loses to the other $`c_j`$; $`w_{t,j}`$ beats $`c_j`$ and loses to the others. Ports in different slots: forward. The vertices $`w_{t,\cdot}`$ beat $`p_t`$ and lose to all other ports of the column. Finally $`w_{t,0}\to w_{t,1}\to w_{t,2}\to w_{t,0}`$, and for $`t<u`$ we have $`w_{t,i}\to w_{u,j}`$ if and only if $`j\not\equiv i+1\pmod3`$.

There are $`8d+13q`$ slots, and

```math
|V(T)|=13+59d+94q.
```

## 4. If $`F`$ is cut properly

**Lemma 4.** Consider an acyclic cut of $`T`$ whose restriction to $`F`$ is proper, and let the even vertices of $`F`$ have colour $`0`$. Then every anchor has its own colour, all vertices of a column have the same colour, and $`A`$ has colour $`0`$ and $`B`$ colour $`1`$.

*Proof.* By Lemma 3.1 the vertices of $`F`$ have the colours of their parity.

*Anchors.* Let $`g`$ be an anchor of colour $`p`$, and $`i<7\le j`$ as in Lemma 3.3. So $`g\to i`$ and $`j\to g`$. Let $`i<m<j`$ with $`m`$ of the other parity. Then $`g\to i\to m\to j\to g`$. If $`g`$ had the colour $`1-p`$, the colours would alternate.

*Backward arcs.* Let $`x`$ be earlier than $`y`$, both ordinary vertices, in different slots, with $`y\to x`$. If $`x`$ has colour $`1`$ and $`y`$ colour $`0`$, take a separator between them, and $`u`$ in its first and $`v`$ in its second triangle. Then $`x\to u\to v\to y\to x`$ has the colours $`1,0,1,0`$, a contradiction. If $`x`$ has colour $`0`$ and $`y`$ colour $`1`$ and there are two separators between them, take $`u`$ of colour $`1`$ in the first and $`v`$ of colour $`0`$ in the second one; this is a contradiction too. The same holds if $`y`$ is an anchor of a later triangle with $`y\to x`$ and there are one or two separators, respectively, between $`x`$ and the separator of $`y`$.

*Columns.* There are at least two separators between $`f_i`$ and $`l_i`$, and $`l_i\to f_i`$. So they have the same colour. Let $`z`$ be another vertex of the column. Then $`z\to f_i`$ and $`l_i\to z`$ are backward arcs between different slots. If $`z`$ had a different colour, then for one of them the earlier vertex would have colour $`1`$ and the later one colour $`0`$.

*Constants.* The arcs from $`G_0`$ to $`f_A`$ and from $`G_1`$ to $`f_B`$ are backward arcs with at least two separators in between, so $`f_A`$ has colour $`0`$ and $`f_B`$ colour $`1`$. $`\square`$

## 5. If $`F`$ is not cut properly

**Lemma 5.** If an acyclic cut of $`T`$ has at most one vertex of $`F`$ in one colour, then it has at most one vertex of $`T`$ in this colour.

*Proof.* Call vertices of this colour *exceptional* and the others *normal*.

Suppose that $`i\in F`$ is exceptional, and that there is another exceptional vertex $`x`$; it is not in $`F`$. By Lemma 3.2 there are normal $`z,z'\in F`$ with $`x\to z\to i`$ and $`i\to z'\to x`$, a contradiction. So let all vertices of $`F`$ be normal. In the same way, by Lemma 3.2, any two exceptional vertices have the same out-neighbours in $`F`$. So either all exceptional vertices are anchors of the same colour and type, or they are all ordinary. Suppose that $`x`$ and $`y`$ are exceptional and $`x`$ is earlier than $`y`$ (in a slot with several ordinary vertices the order does not matter below).

**Anchors.** Let $`x,y`$ have colour $`p`$ and type $`h`$. Every anchor of another colour or type is normal. We find normal $`z`$ with $`y\to z\to x`$. If $`x`$ is in a triangle, let $`z`$ be its in-neighbour there. If $`x`$ is not in a triangle but $`y`$ is, let $`z`$ be the out-neighbour of $`y`$ there. If neither is, both have type $`0`$ and they are in different slots; let $`z`$ be a vertex of type $`1`$ in a triangle of colour $`p`$ between them. We also find an anchor $`u`$ of colour $`1-p`$ between them, so that $`x\to u\to y`$: for two triangles, or two anchors $`a`$, or two anchors $`b`$, it is in a triangle between them. For $`a`$ and an earlier triangle of colour $`0`$, or $`b`$ and a later triangle of colour $`1`$, take the other triangle of the same separator or of the separator after the slot. For $`a`$ and a later triangle of colour $`0`$ take $`u=b`$ from the slot of $`a`$, and for $`b`$ and an earlier triangle of colour $`1`$ take $`u=a`$ from the slot of $`b`$. This contradicts (R).

**Ordinary vertices.** Now all anchors are normal. If $`x`$ and $`y`$ are in different slots, there is an anchor $`u`$ in a separator between them, and $`x\to u\to y`$. So by (R):

```math
\text{if } x \text{ is in an earlier slot than } y \text{ and } y\to z\to x, \text{ then } z \text{ is exceptional.}\qquad\text{(1)}
```

*Two exceptional vertices in one column.* We exclude the possible pairs one after the other.

- *Two of the $`c_j`$.* If $`c_0,c_1`$ are exceptional, then $`c_0\to a\to c_1\to b\to c_0`$ is a contradiction. Otherwise the set $`X`$ of the $`j`$ with $`c_j`$ exceptional satisfies the condition of Lemma 3.5 by (1), so it contains $`0`$ and $`1`$.
- Let the *middle* vertices be the ports and the $`w_{t,j}`$. Each middle vertex $`x`$ beats exactly one $`c_r`$; put $`r(x)=r`$, so $`r(p_t)=3`$ and $`r(w_{t,j})=j`$. *A middle vertex $`x`$ and $`c_i`$.* By Lemma 3.4 there is $`j\ne r(x)`$ with $`c_i\to c_j\to x`$. So $`c_j`$ is exceptional.
- *Middle vertices $`x,y`$ with $`r(x)\ne r(y)`$.* They are in different slots; let $`x`$ be earlier. Then $`y\to c_{r(y)}\to x`$, and $`c_{r(y)}`$ is exceptional.
- *Ports $`p_t,p_u`$ in different slots, $`t<u`$.* As $`p_u\to w_{t,0}\to p_t`$, $`w_{t,0}`$ is exceptional.
- *Ports $`p_t,p_u`$ in the same slot.* The cycle $`p_u\to w_{t,0}\to p_t\to w_{u,0}\to p_u`$ shows that $`w_{t,0}`$ or $`w_{u,0}`$ is exceptional.
- *$`w_{t,j},w_{u,j}`$ with $`t<u`$.* With indices modulo $`3`$, $`w_{u,j}\to w_{t,j-1}\to w_{t,j}`$, so $`w_{t,j-1}`$ is exceptional.
- *$`f_i`$ or $`l_i`$ and another vertex.* For $`f_i`$ and a middle vertex $`y`$ we have $`y\to c_{r(y)}\to f_i`$; for $`f_i`$ and $`c_j`$ take an out-neighbour of $`c_j`$ among the $`c`$'s in place of $`c_{r(y)}`$. For a middle vertex $`x`$ and $`l_i`$ we have $`l_i\to c_j\to x`$ with $`j\ne r(x)`$; for $`c_j`$ and $`l_i`$ take an in-neighbour of $`c_j`$. For $`f_i`$ and $`l_i`$ take any $`c_j`$.

In each case a pair excluded before would be exceptional.

*In different columns, in different slots.* Let $`x`$ be in column $`i`$ and $`y`$ in column $`j`$, $`x`$ earlier. If $`l_i`$ is later than $`y`$, then $`y\to l_i\to x`$, so $`x`$ and $`l_i`$ are exceptional, which is excluded. Otherwise $`y`$ is later than $`l_i`$, so $`y=l_j`$ with $`j<i`$. Then $`f_j`$ is earlier than $`f_i`$ and so earlier than $`x`$, and $`y\to f_j\to x`$. So $`f_j`$ and $`l_j`$ are exceptional, which is excluded.

*In different columns, in the same slot.* Then $`x,y`$ are ports, and $`y\to l_i\to x\to l_j\to y`$ shows that $`l_i`$ or $`l_j`$ is exceptional, which is excluded. $`\square`$

## 6. Proofs of the theorems

**Lemma 6.** The proper acyclic cuts of $`T`$ are, up to exchange of the colours, in bijection with the satisfying assignments of the formula. In each of them both sides have more than $`3(8d+13q)`$ vertices.

*Proof.* Let a proper acyclic cut be given. By Lemma 5 its restriction to $`F`$ is proper. Let the even vertices of $`F`$ have colour $`0`$. By Lemma 4 the cut is determined by the colours of the columns, $`A=0`$ and $`B=1`$, and by Section 2 the constraints hold because of the slots of the ports. As every separator has a triangle of each colour, the sizes are as stated.

Conversely, take colours of the columns from a satisfying assignment and give all anchors their own colours and the vertices of $`F`$ those of their parity. Consider an arc between vertices of different colours that is not inside a slot. It is forward: this holds in $`F`$ by Lemma 3.1, between ordinary vertices of different columns, between anchors of different colours, between an ordinary vertex and an anchor since $`G_0`$ and $`f_A`$ have the same colour, as do $`G_1`$ and $`f_B`$, and between $`F`$ and the other vertices since by Lemma 3.3 an anchor of colour $`p`$ has the arcs to the vertices of parity $`1-p`$ that are given by $`D`$. So a directed cycle in the cut would lie in one slot. A slot of a constraint contains none because $`R`$ holds, and in the slot of $`c_0,a,c_1,b`$ one colour occurs only once, because $`c_0,c_1`$ have the same colour and $`a,b`$ have different ones. $`\square`$

**Proof of Theorem 1.** The problem is in NP: for a given partition one can check the sizes and acyclicity. Given a formula, add variables that do not occur in clauses until $`d\ge\max(k_1,k_2)`$; this is a constant number. The construction takes polynomial time. If the formula is satisfiable, $`T`$ has an acyclic cut with more than $`3(8d+13q)\ge\max(k_1,k_2)`$ vertices on both sides by Lemma 6. If $`T`$ has an acyclic cut whose sides have at least $`k_1,k_2\ge2`$ vertices, it is proper, and the formula is satisfiable by Lemma 6. As no acyclic cut of $`T`$ has a side with exactly two vertices, $`T`$ has the property (H). $`\square`$

**Proof of Theorem 2.** Take the formula without clauses with $`b+1`$ variables. By Lemma 6 $`T`$ has $`2^{b+1}`$ proper acyclic cuts up to exchange of the colours. Suppose that the procedure finds an acyclic cut from some choice of vertices. It is proper, so it comes from colours of the columns. For some variable no vertex of the columns $`x,\bar x`$ has been chosen. Exchanging the colours of these two columns gives another acyclic cut with the same prescribed sides. So valid rules determine the side of no vertex of these columns, and all of them were put on the same side at the end. But $`x`$ and $`\bar x`$ have different colours in every proper acyclic cut, a contradiction. For $`b=4`$ we have $`d=12`$, $`q=10`$ and $`13+59\cdot12+94\cdot10=1661`$ vertices. $`\square`$

## 7. Computations and earlier work

**Computations.** `check.py` works with exact integers and constructs $`T`$ from the description in Section 3.

- The statements of Lemma 3 hold. They fail after changing $`F`$ in one arc, for the transitive tournament in place of $`C`$, and with two equal sets $`B_{p,h}`$.
- For six formulas with at most two variables, with $`131`$ to $`1119`$ vertices, all acyclic cuts of $`T`$ were determined, by adding the vertices one after the other. The proper ones are exactly those belonging to satisfying assignments; for two unsatisfiable formulas there are none. The others are the empty cut and the cuts with a single vertex on one side. All these $`T`$ have the property (H).
- Without the arcs from $`G_0`$ to $`f_A`$ and from $`G_1`$ to $`f_B`$ there are further proper cuts.
- If all anchors of one colour $`p`$ have the same out-neighbours in $`F`$, the first separator triangle of colour $`p`$ is one side of a proper acyclic cut (proof from [ANS-1027](../../reviews/ANS-1027-codex-review-acycliccuts-189.md), Section 8): its three vertices then have the same out-neighbours outside the triangle, in $`F`$ by the change, among the other anchors by the rules between triangles, and among the ordinary vertices by position, since this triangle is not terminal; an alternating $`4`$-cycle across the cut would need two of them with different out-neighbours. `check.py` verifies this for both colours in the tournament with $`131`$ vertices, and that the same set is not a side of an acyclic cut with the original sets $`B_{p,h}`$.
- For the tournament with $`1661`$ vertices the $`32`$ cuts were checked directly. For $`12`$ random choices of four vertices the side of every vertex was determined that is forced by alternating $`4`$-cycles, repeatedly; both completions failed. Theorem 2 is proved for all choices, not by this sample.

Lemma 3 needs a computation, although a small one; the other parts of the proofs do not. In experiments with random tournaments with at most $`13`$ vertices, the procedure of Theorem 2 with $`b=4`$ had found a cut in all of the more than $`8000`$ cases with property (H) and a proper acyclic cut that were tried. These experiments are not included here.

**Earlier work.** Searched on 2026-12-26: DataCite (words of the topic, and one author of many recent solutions together with tournaments), arXiv, the web, the papers citing [BPY] in Semantic Scholar (four, searched by words), and issues in collections of open problems on GitHub. The code search of GitHub was not available. "Not found" means only that. An answer for fixed bounds was not found. [BPY], Theorem 21, decides in polynomial time whether a tournament has a cut that is acyclic and whose sides also induce acyclic digraphs; so with this additional condition the resulting problem is in P. AMR-2026-153 has more on related papers.

## 8. Contributions and review

| Part | Found by | Checked by |
|---|---|---|
| Reduction for the bounds $`2,2`$, Lemmas 3 to 6, Theorem 2 | Codex ([ANS-1001](../../reviews/ANS-1001-codex-attack-k22-tournament.md)) | Claude: line by line, separate program; Codex ([ANS-1027](../../reviews/ANS-1027-codex-review-acycliccuts-189.md)), with separate programs |
| All fixed bounds; one group of constraints removed; proof for anchors in Lemma 5 simplified | Claude | Codex ([ANS-1027](../../reviews/ANS-1027-codex-review-acycliccuts-189.md)) |
| Proof for the second control in Section 7 | Codex ([ANS-1027](../../reviews/ANS-1027-codex-review-acycliccuts-189.md)) | Claude: program |
| Literature | Codex and Claude | Codex (ANS-1027), in part |

## References

- [BPY] J. Bang-Jensen, L. Picasarri-Arrieta, A. Yeo, Acyclic dichromatic number of oriented graphs, arXiv:2511.20246v1. Read in part.
- NP-completeness of 3-SAT: R. M. Karp, Reducibility among combinatorial problems, in: Complexity of Computer Computations, 1972. Standard; not consulted.
