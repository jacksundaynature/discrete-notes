# TARS-graphs of proper circular-arc graphs are pancyclic

2026-12-26 (version 2)

> **Status.** AMR-2026-171. Produced by AI systems only. Reviews, by OpenAI Codex in separate runs: [ANS-1018](../../reviews/ANS-1018-codex-review-tars-171.md) (version 1, which was not published, on proper interval graphs) and [ANS-1028](../../reviews/ANS-1028-codex-confirm-tars-171v2.md) (the extension of version 2 to proper circular-arc graphs); both found the theorems correct. Those drafts used computer searches for the finite base cases of Lemmas 2 and 3. The hand proofs of the base cases given here are the reviewers', checked again for this note; this change and small edits of the text and programs made after ANS-1028 were not reviewed. All proofs are by hand; the programs are checks. Nothing here is formalized. Not peer reviewed. No human has checked any proof, computation or citation. Novelty is not claimed.

## Abstract

For a graph $`G`$, the TARS-graph $`\varepsilon(G)`$ has the dominating sets of $`G`$ as vertices; two of them are adjacent if one arises from the other by adding or removing a vertex, or by sliding a token along an edge of $`G`$. Messinger and Pipes [1] asked whether all TARS-graphs are pancyclic, or at least hamiltonian. We show that $`\varepsilon(G)`$ is pancyclic for every proper circular-arc graph $`G`$ with at least one edge, for example for cycles, powers of cycles and proper interval graphs. The general question remains open.

## 1. The question

From [1], Section 1.1: $`x\sim y`$ "if and only if 1. $`Y`$ can be obtained from $`X`$ by adding or deleting a single vertex of $`G`$; or 2. there exist vertices $`u\in X`$, $`v\in Y\setminus X`$ that are adjacent in $`G`$ such that $`Y=X\cup\{v\}\setminus\{u\}`$." From Section 4: "This leaves an important question unanswered: Are all TARS-graphs pancylic? Or, if not pancyclic, hamiltonian?" (spelling as in the original). A graph on $`N`$ vertices is pancyclic if it has a cycle of every length $`\ell`$ with $`3\le \ell\le N`$.

## 2. Sets avoiding intervals

Let $`m\ge 1`$ and let $`\mathcal I`$ be a family of sets of consecutive integers in $`\{1,\dots,m\}`$, each with at least two elements. Let $`\Delta=\Delta(m,\mathcal I)`$ consist of all $`F\subseteq\{1,\dots,m\}`$ that contain no member of $`\mathcal I`$. Let $`\Gamma=\Gamma(m,\mathcal I)`$ be the graph on $`\Delta`$ in which two sets are adjacent if they differ in one element, or one arises from the other by replacing $`i`$ with $`i+1`$ or $`i-1`$.

Assume $`m\ge2`$. Split $`\Delta`$ according to whether $`1\in F`$:

- $`D=\{F\in\Delta: 1\notin F\}`$. This is an instance on the points $`\{2,\dots,m\}`$ (keep the members of $`\mathcal I`$ not containing $`1`$).
- $`L=\{F\subseteq\{2,\dots,m\}: F\cup\{1\}\in\Delta\}`$. If $`\{1,2\}\notin\mathcal I`$, this is an instance on $`\{2,\dots,m\}`$: delete $`1`$ from the members that contain it; they keep at least two elements. If $`\{1,2\}\in\mathcal I`$, then $`2\notin F`$, and this is an instance on $`\{3,\dots,m\}`$: keep the members contained in $`\{3,\dots,m\}`$; all others are avoided automatically.

In both cases $`L\subseteq D`$, and the point $`3`$ (if $`m\ge3`$) is the first or the second point of the ground set of $`L`$. Moreover $`\Delta=D\sqcup\{F\cup\{1\}:F\in L\}`$, and adding $`1`$ to two adjacent sets of $`L`$ gives adjacent sets of $`\Delta`$.

**Splicing.** Let $`m\ge3`$, let $`Z`$ be a cycle of $`\Gamma`$ inside $`D`$ of length $`a`$ containing the path $`\{2\},\emptyset,\{3\}`$, and let $`Q`$ be a path of $`L`$ with $`r\ge2`$ vertices from $`\emptyset`$ to $`\{3\}`$. Then
$$\emptyset,\ \ (F\cup\{1\}\text{ for }F\text{ along }Q),\ \ \{3\},\ \dots\ (Z\text{ backwards})\ \dots,\ \{2\},\ \emptyset$$
is a cycle of length $`a+r`$ containing the path $`\{1\},\emptyset,\{2\}`$. Indeed, the second part starts at $`\{1\}`$, adjacent to $`\emptyset`$, and ends at $`\{1,3\}`$, adjacent to $`\{3\}`$.

**Lemma 1.** For $`m\ge2`$, $`\Gamma`$ has a Hamilton cycle containing the path $`\{1\},\emptyset,\{2\}`$.

*Proof.* Induction on $`m`$. For $`m=2`$ the cycle is $`\emptyset,\{1\},\{1,2\},\{2\}`$ if $`\{1,2\}\notin\mathcal I`$, and $`\emptyset,\{1\},\{2\}`$ otherwise (the last step replaces $`1`$ by $`2`$). Let $`m\ge3`$. By induction $`D`$ has a Hamilton cycle $`Z`$ containing $`\{2\},\emptyset,\{3\}`$. If the ground set of $`L`$ is $`\{3\}`$ only, then $`Q=\emptyset,\{3\}`$. Otherwise, by induction, $`L`$ has a Hamilton cycle containing the edge $`\emptyset\{3\}`$; removing this edge gives $`Q`$. Splice. $`\square`$

**Lemma 2.** For $`m\ge2`$ and every $`k\in\{3\}\cup\{5,6,\dots,|\Delta|\}`$, $`\Gamma`$ has a cycle of length $`k`$ containing the path $`\{1\},\emptyset,\{2\}`$.

*Proof.* Induction on $`m`$. For $`k=3`$ take $`\emptyset,\{1\},\{2\}`$. This settles $`m=2`$, where $`|\Delta|\le4`$.

*The cases $`m=3,4`$&#8203;* (this argument is due to the reviewer [3]). Write a set by listing its elements, so that $`24=\{2,4\}`$, and $`0=\emptyset`$. Put $`d=|D|`$ and $`b=|L|`$, so $`|\Delta|=d+b`$; note $`L\subseteq D`$. A cycle of length $`|\Delta|`$ through the required path is given by Lemma 1.

Let $`m=3`$. Then $`D`$ lives on $`\{2,3\}`$, so $`d\in\{3,4\}`$, and $`b\in\{2,3,4\}`$. For every $`2\le r\le b`$ the set $`L`$ has a path with $`r`$ vertices from $`0`$ to $`3`$: $`(0,3)`$; $`(0,2,3)`$ if $`b\ge3`$; $`(0,2,23,3)`$ if $`b=4`$. Splicing with the cycle $`0,2,3`$ of $`D`$ gives all lengths from $`5`$ to $`3+b`$. If $`d=4`$, the only other length is $`4+b=|\Delta|`$.

Let $`m=4`$. Then $`D`$ lives on $`\{2,3,4\}`$ and contains $`0,2,3,4,24`$, so $`d\ge5`$; and $`L`$ lives on at least two points, so $`3\le b\le d`$. By induction, applied to $`D`$ and to $`L`$, there are cycles $`Z`$ of every length $`a\in\{3\}\cup[5,d]`$ and paths $`Q`$ from $`\emptyset`$ to $`\{3\}`$ with every number $`r\in\{2,3\}\cup[5,b]`$ of vertices. The lengths $`a+2`$ and $`a+3`$ cover $`[5,d+3]`$. If $`b=3`$ this is everything, and if $`b=4`$ only $`d+4=|\Delta|`$ is left. If $`b\ge5`$, the lengths $`d+r`$ with $`r\in[5,b]`$ cover $`[d+5,d+b]`$, and it remains to get $`d+4`$. If $`d\ge6`$, take $`(d-1)+5`$. If $`d=b=5`$, then $`L=D=\{0,2,3,4,24\}`$, and
$$0,\ 1,\ 12,\ 13,\ 3,\ 4,\ 14,\ 24,\ 2$$
is a cycle of length $`9=d+4`$ containing the path $`1,0,2`$.

*The case $`m\ge5`$.* For $`k\ge5`$, splice. By induction $`a`$ can be any element of $`A=\{3\}\cup[5,|D|]`$. The path $`Q`$ can have any number $`r`$ of vertices in $`B=\{2,3\}\cup[5,|L|]`$: $`r=2`$ is the edge $`\emptyset\{3\}`$, and otherwise remove the edge $`\emptyset\{3\}`$ from a cycle of length $`r`$ given by induction. Since $`D`$ lives on at least four points, $`|D|\ge8`$ (the empty set, four singletons and three pairs of non-consecutive points); since $`L`$ lives on at least three points, $`|L|\ge5`$. Now $`A+2`$ and $`A+3`$ together cover $`[5,|D|+3]`$; the sums $`|D|+r`$ with $`r\in[5,|L|]`$ cover $`[|D|+5,|D|+|L|]`$; and $`|D|+4=(|D|-1)+5`$ with $`|D|-1\in A`$. As $`|\Delta|=|D|+|L|`$, every $`k\in[5,|\Delta|]`$ is $`a+r`$. $`\square`$

## 3. Sets avoiding cyclic intervals

Now let $`\mathcal M`$ be a family of subsets of $`\{1,\dots,m\}`$, each with at least two elements and each a *cyclic interval* (consecutive modulo $`m`$). Define $`\Delta(m,\mathcal M)`$ and $`\Gamma(m,\mathcal M)`$ as in Section 2. In particular $`\Gamma`$ still has replacements only between $`i`$ and $`i+1`$ with $`1\le i<m`$, **not** between $`m`$ and $`1`$.

Let $`m\ge2`$, $`D=\{F\in\Delta:1\notin F\}`$ and $`L=\{F\subseteq\{2,\dots,m\}:F\cup\{1\}\in\Delta\}`$. A cyclic interval not containing $`1`$ is an ordinary interval, so $`D`$ is an instance of Section 2 on $`\{2,\dots,m\}`$. The set $`L`$ is again an instance with cyclic intervals: its ground set is $`\{2,\dots,m\}`$ without the point $`2`$ if $`\{1,2\}\in\mathcal M`$ and without the point $`m`$ if $`\{m,1\}\in\mathcal M`$, so it is a segment $`\{s,\dots,t\}`$ with $`s\in\{2,3\}`$, $`t\in\{m-1,m\}`$ (possibly empty); its members are the sets $`M\setminus\{1\}`$ (for $`M\ni1`$) and $`M`$ (for $`M\not\ni1`$) that avoid the removed points. These are cyclic intervals of $`\{s,\dots,t\}`$ with at least two elements. As before $`L\subseteq D`$, $`\Delta=D\sqcup\{F\cup\{1\}:F\in L\}`$, and $`|\Delta|=|D|+|L|`$.

**Splicing.** Suppose the ground set of $`L`$ is not empty, let $`P`$ be a path of $`D`$ from $`\emptyset`$ to $`\{s\}`$ with $`a`$ vertices and $`Q`$ a path of $`L`$ from $`\emptyset`$ to $`\{s\}`$ with $`r`$ vertices. Then
$$P,\ \ (F\cup\{1\}\text{ for }F\text{ along }Q\text{ backwards})$$
is a path of $`\Gamma`$ from $`\emptyset`$ to $`\{1\}`$ with $`a+r`$ vertices: $`P`$ ends at $`\{s\}`$, which is adjacent to $`\{1,s\}`$. Adding the edge $`\{1\}\emptyset`$ gives a cycle of length $`a+r`$.

**Theorem 1.** For $`m\ge1`$, $`\Gamma(m,\mathcal M)`$ has a Hamilton path from $`\emptyset`$ to $`\{1\}`$. Hence for $`m\ge2`$ it has a Hamilton cycle.

*Proof.* Induction on $`m`$. For $`m=1`$, $`\Delta=\{\emptyset,\{1\}\}`$. Let $`m\ge2`$. If the ground set of $`L`$ is empty, then $`m=2`$ or $`3`$ and $`\{1,2\}\in\mathcal M`$, $`\Delta=D\sqcup\{\{1\}\}`$, and a Hamilton path of $`D`$ from $`\emptyset`$ to $`\{2\}`$ followed by $`\{1\}`$ (replace $`2`$ by $`1`$) works. Otherwise $`s`$ is the first point of the ground set of $`L`$, so by induction $`L`$ has a Hamilton path from $`\emptyset`$ to $`\{s\}`$. The point $`s`$ is also the first or the second point of $`\{2,\dots,m\}`$. So $`D`$ has a Hamilton path from $`\emptyset`$ to $`\{s\}`$: if $`s=2`$ by induction, and if $`s=3`$ by removing the edge $`\emptyset\{3\}`$ from the cycle of Lemma 1. Splice. $`\square`$

**Lemma 3.** For $`m\ge2`$ and every $`k\in\{3,|\Delta|\}\cup\{5,6,\dots,|\Delta|\}`$, $`\Gamma(m,\mathcal M)`$ has a cycle of length $`k`$ containing the edge $`\emptyset\{1\}`$.

*Proof.* Induction on $`m`$. For $`k=3`$ take $`\emptyset,\{1\},\{2\}`$, and $`k=|\Delta|`$ is Theorem 1; this settles $`m=2`$. Put $`d=|D|`$, $`b=|L|`$, so $`|\Delta|=d+b`$. For smaller instances Lemma 2 gives cycles of $`D`$ of every length $`a\in\{3\}\cup[5,d]`$ through $`\{2\},\emptyset,\{3\}`$, hence paths $`P`$ from $`\emptyset`$ to $`\{s\}`$ with $`a`$ vertices. If $`L`$ has a non-empty ground set, the induction gives paths $`Q`$ of $`L`$ from $`\emptyset`$ to $`\{s\}`$ with every number $`r\in\{2,3\}\cup[5,b]`$ of vertices ($`r=2`$ is the edge $`\emptyset\{s\}`$; otherwise remove that edge from a cycle of length $`r`$). Splicing gives length $`a+r`$.

*The cases $`m=3,4`$&#8203;* (this argument is due to the reviewer [4]). Write a set by listing its elements and $`0=\emptyset`$.

Let $`m=3`$. Then $`D`$ lives on $`\{2,3\}`$ and $`d\in\{3,4\}`$. If $`b=1`$, then $`|\Delta|\le5`$ and nothing is left. Otherwise, in each of $`D`$ and $`L`$ there are paths from $`0`$ to $`s`$ with every number of vertices from $`2`$ up to the size of that set: on two points $`s,u`$ they are $`(0,s)`$, $`(0,u,s)`$ and, if $`su`$ belongs to the set, $`(0,u,su,s)`$; on one point, $`(0,s)`$. Splicing gives all lengths from $`4`$ to $`d+b`$.

Let $`m=4`$. Then $`D`$ lives on $`\{2,3,4\}`$ and contains $`0,2,3,4,24`$, so $`d\ge5`$. The point $`3`$ is never removed from the ground set of $`L`$, so $`b\ge2`$. If $`b=2`$, then $`s=3`$, and splicing with $`r=2`$ gives the lengths $`5`$ and $`7,\dots,d+2=|\Delta|`$. For length $`6`$ take $`0,1,2,24,4,3`$. If $`b\ge3`$, the lengths $`a+2`$ and $`a+3`$ cover $`[5,d+3]`$. If $`b=3`$ this is everything, and if $`b=4`$ only $`d+4=|\Delta|`$ is left. If $`b\ge5`$, the lengths $`d+r`$ with $`r\in[5,b]`$ cover $`[d+5,d+b]`$, and it remains to get $`d+4`$. If $`d\ge6`$, take $`(d-1)+5`$. Otherwise $`d=b=5`$ (as $`L\subseteq D`$), so $`L=D=\{0,2,3,4,24\}`$ and $`s=2`$; splicing $`P=(0,4,24,2)`$ with $`Q=(0,3,4,24,2)`$ gives length $`9`$.

*The case $`m\ge5`$.* Here $`D`$ lives on at least four points in a row, so $`d\ge8`$, and the ground set of $`L`$ has at least two points, so $`b\ge3`$. The sums $`a+2`$ and $`a+3`$ cover $`[5,d+3]`$. If $`b=3`$ this is everything. If $`b=4`$ only $`d+4=|\Delta|`$ is left. If $`b\ge5`$, the sums $`d+r`$ with $`r\in[5,b]`$ cover $`[d+5,|\Delta|]`$, and $`d+4=(d-1)+5`$ with $`d-1\in\{3\}\cup[5,d]`$. $`\square`$

## 4. Graphs

**Theorem 2.** Let the vertices of $`G`$ be ordered $`v_1,\dots,v_n`$ ($`n\ge2`$) so that $`v_i`$ is adjacent to $`v_{i+1}`$ for $`i<n`$ and every closed neighbourhood $`N[v]`$ is a cyclic interval of this order. Then $`\varepsilon(G)`$ is pancyclic.

*Proof.* A set $`V\setminus F`$ is dominating if and only if $`F`$ contains no closed neighbourhood. With $`\mathcal M=\{N[v]\}`$ the dominating sets are therefore the complements of the members of $`\Delta(n,\mathcal M)`$. Adding or removing an element of $`F`$ is adding or removing a token, and replacing $`v_i`$ by $`v_{i+1}`$ in $`F`$ (or the reverse) is a slide along the edge $`v_iv_{i+1}`$. So $`F\mapsto V\setminus F`$ embeds $`\Gamma`$ as a spanning subgraph of $`\varepsilon(G)`$, and Lemma 3 gives cycles of all lengths except possibly $`4`$. For $`n\ge3`$ choose two vertices $`x,y`$ that are non-adjacent, or any two if $`G`$ is complete; then $`\{x,y\}`$ contains no closed neighbourhood, and $`\emptyset,\{x\},\{x,y\},\{y\}`$ is a $`4`$-cycle. For $`n=2`$, $`\varepsilon(G)`$ is a triangle. $`\square`$

**Corollary.** If $`G`$ is a proper circular-arc graph with at least one edge, then $`\varepsilon(G)`$ is pancyclic. In particular this holds for all cycles, all powers of cycles and of paths, and all proper interval graphs.

*Proof.* Take arcs representing $`G`$, none containing another, with distinct end points. Suppose first $`G`$ is connected, and order the arcs by their left end points around the circle. If an arc does not meet the next one, the arcs before it end even earlier, so there is a point of the circle between them covered by no arc; two such points would disconnect $`G`$. So at most one consecutive pair is non-adjacent, and we start the order after it. The arcs meeting an arc $`u`$ are those whose left end point lies in $`u`$, which come directly after $`u`$, and those containing the left end point of $`u`$, which, since no arc contains another, come directly before $`u`$. So $`N[u]`$ is a cyclic interval and Theorem 2 applies. If $`G`$ is disconnected, its components are proper circular-arc graphs, $`\varepsilon(G_1\cup G_2)\cong\varepsilon(G_1)\,\square\,\varepsilon(G_2)`$, an isolated vertex contributes a one-vertex factor, and by Corollary 3.3 of [1] unions of graphs with pancyclic TARS-graphs have pancyclic TARS-graphs. $`\square`$

**Scope.** Paths and complete graphs were already covered by [1], which also reports $`\varepsilon(C_4)`$ as pancyclic and a computer check that $`\varepsilon(C_8)`$ has a Hamilton cycle. Cycles $`C_n`$ and the powers $`C_n^k`$, $`P_n^k`$ are in general not forests or joins.

## 5. Computation for all small graphs

[1] reports that $`\varepsilon(G)`$ is pancyclic for every $`G`$ of order at most $`5`$, and that for every $`G`$ of order at most $`8`$ whose dominating graph has a Hamilton path, $`\varepsilon(G)`$ has a Hamilton cycle with a single slide. Using a rotation-extension heuristic (`programs/ham.cpp`) we found a Hamilton cycle in $`\varepsilon(G)`$ for every connected graph $`G`$ with $`3\le n\le 9`$ vertices, including all 261,080 graphs with $`n=9`$. The graphs are generated by `programs/gen.cpp`. As a control, the same program was run on the 21 connected graphs with $`5`$ vertices using only the addition/removal edges, and found no Hamilton cycle. This is a computation, not a proof for larger $`n`$, and it does not test pancyclicity.

## 6. Programs

`run_checks.sh` reruns everything. `programs/lemma.py` builds the cycles of Lemma 2 and checks them for every antichain of intervals (which represents every family) with $`m\le 8`$; `programs/arcs.py` does the same for Lemma 3 and every antichain of cyclic intervals with $`m\le7`$. Their base cases ($`m\le4`$ and $`m\le5`$) are found by exhaustive search, independently of the hand proofs. `programs/graphs.py` checks the cycles against the definition of $`\varepsilon(G)`$ for $`C_n^k`$ ($`k\le3`$, $`2k+1\le n\le11`$) and 400 random connected proper circular-arc graphs on $`3`$ to $`9`$ vertices, and checks that a deliberately broken cycle is rejected. Outputs are in `output/`.

## Prior work

Searched on 2026-12-26. DataCite, titles and descriptions: words on domination reconfiguration, pancyclicity, Gray codes of dominating sets and interval graphs; the names of the authors of [1]; the name He, Zixuan with these words; the number 2502.17227. Searches on GitHub (code for 2502.17227 and 2112.04448; repositories and issues for 2502.17227) found nothing. Semantic Scholar listed two works citing [1], on reconfiguration of mutual-visibility sets (arXiv:2610.24324) and on token-sliding realizability (arXiv:2606.03765); both mention [1] and neither states a result on TARS-graphs. OpenAlex did not answer. Three web searches. The honours thesis of L. Pipes, from which [1] grew, was not read. We found no statement of these results for proper interval or proper circular-arc graphs, or for cycles beyond the two cases of [1] named above.

## References

1. M.-E. Messinger and L. Pipes, On pancyclicity in a mixed model for domination reconfiguration, Discrete Mathematics and Theoretical Computer Science 28:2 (2026), #21. arXiv:2502.17227v3.
2. K. Adaricheva et al., Hamilton paths in dominating graphs of trees and cycles, Graphs and Combinatorics 38 (2022). arXiv:2112.04448.
3. OpenAI Codex, referee report on a draft of this note, [ANS-1018](../../reviews/ANS-1018-codex-review-tars-171.md), 2026.
4. OpenAI Codex, confirmation review of version 2 of this note, [ANS-1028](../../reviews/ANS-1028-codex-confirm-tars-171v2.md), 2026.
