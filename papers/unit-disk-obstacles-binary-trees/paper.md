# Linear-size unit-disk obstacle representations of rooted binary trees

2026-12-26 (version 1).

> **Status.** AMR-2026-149. Written by AI systems. The construction and the proof were found by an AI system (OpenAI Codex, ANS-880, Section 3 (not included here)). Claude (Anthropic) checked the proof line by line, rewrote the parts on disjointness, clear edges and the width bound, wrote its own programs from the description (Section 8), and searched for earlier work (Section 9). A second Codex run reviewed an earlier draft ([ANS-925](../../reviews/ANS-925-codex-review-disk-obstacles-149.md)): correct, with a simplification. That draft had the factor 20, the width bound $`O(n^{13})`$, central disks and one extra contour disk. **Afterwards** Claude changed the constants (factor 3, width $`O(n^7)`$) and, following the review, removed the central disks. A third Codex run reviewed the changed version ([ANS-964](../../reviews/ANS-964-codex-confirm-disk-obstacles-149.md)): **correct**. After that review we changed only the remark on smaller exponents, the description of the width computation (adding `widths_full.py`) and the opening comment of `sweep_case3.py`; these last edits have not been reviewed. Not peer reviewed; no human has checked the proofs. We claim no novelty.

## Abstract

Di Giacomo, Haase, Kindermann and Liotta (arXiv:2611.36677v2) showed that every rooted binary tree with $`n`$ vertices has a strictly upward planar unit-disk obstacle representation on a polynomial grid with $`O(n\log n)`$ disks, got $`O(n)`$ disks for complete binary trees, and asked whether $`o(n\log n)`$ is possible for all binary trees. We give such a representation with $`O(n)`$ disks for every rooted binary tree. Vertices and disk centres are integer points; the height is $`O(n)`$. The width bound is $`O(n^{7})`$; we do not know the true order.

## 1 The question and the result

From [1]: "An obstacle representation of a graph $`G`$ consists of a set of pairwise-disjoint simply-connected closed regions in the plane, called obstacles, and a one-to-one mapping of the vertices of $`G`$ to points in the plane such that two vertices are adjacent in $`G`$ if and only if the line segment connecting the two corresponding points does not intersect any obstacle." In a planar representation no two edges cross; in a unit-disk representation every obstacle is a disk of radius one; a drawing of a rooted tree is *strictly upward* if every child lies strictly below its parent. Section 6 of [1] asks: "Does every rooted binary tree admit a strictly upward planar unit-disk obstacle representation on an integer grid of polynomial size with $`o(n\log n)`$ obstacles?"

"Binary" means at most two children; no left/right order is given with the tree.

**Theorem.** Every rooted binary tree on $`n\ge1`$ vertices has a strictly upward planar straight-line drawing with integer vertex coordinates and $`O(n)`$ pairwise disjoint closed disks of radius 1 with integer centres such that the segment between two vertices misses all disks exactly if they are adjacent. Drawing and disks fit in a box of width $`O(n^{7})`$ (indeed $`O(n^{a})`$ for every $`a>1+\log_2 36=6.17\ldots`$) and height $`O(n)`$.

Since $`O(n)=o(n\log n)`$, the answer is yes. Without the integer grid a linear number of disks is already known: Theorem 3 of [1] gives $`O(n)`$ disks for every rooted tree in the real RAM model. What is new relative to [1] in the theorem is the linear number together with integer points on a grid of polynomial size, for all binary trees.

## 2 The vertices

We use coordinates $`(x,t)`$ with $`t`$ increasing **downwards** (the Cartesian point is $`(x,-t)`$). Every child is two rows below its parent.

At each vertex put the child with the larger subtree on the right (ties arbitrary) and a single child on the right. For the subtree at $`v`$ let $`n_v`$ be its number of vertices, $`L_v,R_v`$ the horizontal distances from $`v`$ to its leftmost and rightmost vertex, $`W_v=L_v+R_v`$, and $`a_v`$ ($`b_v`$) the number of vertices on the path from $`v`$ that follows only left (only right) children, $`v`$ included.

Draw bottom up. To attach a child $`w`$ to $`v`$ on side $`\sigma`$ ($`+1`$ right, $`-1`$ left) let $`(I,h)=(L_w,a_w)`$ if $`\sigma=+1`$ and $`(R_w,b_w)`$ if $`\sigma=-1`$, and
```math
D=2I+1000+20h .
```
($`I`$ is the extent of the child's drawing towards $`v`$; $`h`$ is the number of vertices on its contour facing $`v`$.) If $`w`$ has a child on the same side $`\sigma`$, let $`e`$ be the horizontal length of that edge. Put
```math
d=\begin{cases}3D & \text{if such an }e\text{ exists and }3D/4\le e\le 23D/10,\\ D&\text{otherwise,}\end{cases}
```
and place $`w`$ at horizontal distance $`d`$ on side $`\sigma`$, with its whole drawing. Then:

1. The subtree of $`w`$ lies wholly on side $`\sigma`$ of $`v`$; its nearest column is at distance $`d-I\ge I+1000+20h\ge1020`$ from $`x_v`$.
2. For two consecutive edges in the same direction, the lower one of length $`e`$ and the upper one of length $`d`$: $`e+8\le 4d/5`$ or $`e>23d/10`$. (Note $`d\ge D\ge1020`$. If $`d=D`$: either $`e<3D/4`$, and $`3d/4+8\le4d/5`$; or $`e>23D/10`$. If $`d=3D`$: $`e\le 23D/10=23d/30`$, and $`23d/30+8\le 4d/5`$.)
3. The drawing is planar and strictly upward: the two child subtrees of a vertex occupy disjoint column intervals on opposite sides of it, and the edges from $`v`$ run in the strip between row $`t_v`$ and row $`t_v+2`$. Edges in that strip that start at different vertices lie in disjoint column intervals (their subtrees).

**(1) Displacement.** If $`z`$ is a descendant of $`v`$, $`k`$ edges below, and the first step goes right, then $`x_z-x_v\ge20k`$; symmetrically for left.
*Proof.* Cut the path into blocks, each a right step followed by $`j\ge0`$ left steps. For the block starting at $`y`$ with right child $`w`$, the end of the block is in the subtree of $`w`$, reached by $`j`$ left steps, so $`a_w\ge j+1`$, and it is at least $`d-L_w\ge 20a_w\ge20(j+1)`$ to the right of $`y`$. Add up. $`\square`$

## 3 The disks

For each edge $`vw`$ on side $`\sigma`$ use local coordinates $`(p,q)\mapsto(x_v+\sigma p,\,t_v+q)`$, so $`w=(d,2)`$, and add:

* **row disks** at $`(p,2)`$ for $`p=3,7,14,28,56,\dots`$ (doubling from 7), up to the last term $`\le 48d/100`$; if that term is $`<45d/100`$ add $`p=\lfloor 48d/100\rfloor`$;
* the **beyond disk** at $`(d+8,1)`$;
* **contour disks** at $`(j+3,2j)`$ for $`2\le j\le h`$ (none if $`h=1`$).

The largest row offset $`P`$ satisfies $`45d/100\le P\le 48d/100`$; consecutive offsets differ by at least 3 and have ratio at most $`7/3`$ (the appended offset is at least $`48d/100-1-45d/100>3`$ beyond its predecessor, and at most twice it since the last doubling term exceeds $`24d/100`$).

## 4 The disks are disjoint and no edge or vertex is blocked

Say that the row and contour disks placed for $`v`$ and its child edges are *owned* by $`v`$, and the beyond disk of $`vw`$ is owned by $`w`$. A vertex owns at most one beyond disk, at $`(x_w+8\sigma,\,t_w-1)`$.

**Separation.** Let $`w`$ be a child of $`v`$ on side $`\sigma`$, and $`J`$ the column interval of the subtree of $`w`$. By induction every disk owned by a vertex of that subtree has its centre within 8 columns of $`J`$ (row and contour disks of an edge lie between its two ends horizontally, by the estimate below). Every disk owned by $`v`$ is at least 92 columns from $`J`$: a row disk on side $`\sigma`$ has offset at most $`48d/100`$, and $`d-I-48d/100=52d/100-I\ge 52D/100-I>500`$; a contour disk on side $`\sigma`$ has offset at most $`h+5`$, and $`d-I-h-5\ge I+19h+995`$; the beyond disk of $`v`$ (offset 8) and the disks on the other side are not closer than $`d-I-8\ge 1012`$. Hence disks of an ancestor and a descendant differ horizontally by more than 2. Two incomparable vertices lie in the two child subtrees of their lowest common ancestor, whose column intervals are at least 2040 apart, so their disks also differ by more than 2.

**Same owner.** Relative to the owner: the row disks $`(\pm p,2)`$ are at pairwise distance at least 3. Contour disks on one side differ by $`(\pm1,2)`$ or more; on opposite sides by at least 10; a row-4 contour disk $`(\pm5,4)`$ differs from every row-2 centre in both coordinates, by at least 2 in each. The beyond disk, relative to its owner, is at $`(\pm8,-1)`$, three rows from all the others. So **all centres are more than 2 apart**.

**Vertices.** By the same estimates every disk of another owner is more than 1 column away from $`x_v`$, and the own disks of $`v`$ are at distance at least 2 from $`v`$. So no disk contains a vertex.

**Edges.** Take the edge from $`v=(0,0)`$ to $`w=(d,2)`$ (local coordinates, $`t_v=\tau`$). It lies in rows $`[\tau,\tau+2]`$. A disk with centre row $`\tau-1`$ or $`\tau+3`$ meets the closed strip only at one point, on row $`\tau`$ or $`\tau+2`$ under its centre; the edge passes through these rows only at $`v`$ and $`w`$, which lie in no disk. So only centres in rows $`\tau,\tau+1,\tau+2`$ with column in $`[-1,d+1]`$ matter. By the separation estimate, such a disk is owned by $`v`$ or $`w`$ (disks of the other child subtree of $`w`$, which point back towards $`v`$, are in rows $`\ge\tau+3`$; all other owners are too far). Disks of $`w`$ with rows up to $`\tau+2`$ are only its beyond disk, at column $`d+8`$. Disks of $`v`$ in these rows and columns are the row disks on side $`\sigma`$, all in row $`\tau+2`$ (local $`(p,2)`$ with $`3\le p\le 48d/100`$); the beyond disk of $`v`$ is in row $`\tau-1`$ and its contour disks are in rows $`\ge\tau+4`$. The distance from $`(p,2)`$ to the line through $`(0,0)`$ and $`(d,2)`$ is
```math
\frac{2(d-p)}{\sqrt{d^2+4}}\ge\frac{104d/100}{\sqrt{d^2+4}}>1 .
```
So every edge is visible. $`\square`$

## 5 Ancestor and descendant are blocked

Let $`z`$ be $`k\ge2`$ edges below $`v`$, let $`vw`$ be the first edge (side $`\sigma`$, length $`d`$), and use its local coordinates. The segment $`vz`$ is $`(st,t)`$, $`0\le t\le 2k`$, and $`s\ge10`$ by (1).

**(a) $`s\le P`$.** A disk at $`(p,2)`$ meets the ray if $`p/3\le s\le p`$ (at column $`p`$ the ray has $`t=p/s\in[1,3]`$). By the ratio property the row disks cover all $`1\le s\le P`$.

**(b) $`s\ge (d+8)/2`$.** The ray is at column $`d+8`$ at a time $`t\in[0,2]`$: the beyond disk at $`(d+8,1)`$ blocks it. The segment reaches this column since $`2ks\ge 4s>d+8`$.

**(c) The remaining case** $`P<s<(d+8)/2`$ (recall $`P\ge 45d/100`$). Then $`3s-d>0`$ and $`4d/5<4s-d<d+16`$. If $`w`$ had no child on side $`\sigma`$, all its descendants would be at columns $`\le d`$, but $`z`$ is at column $`2ks\ge4s>d`$. So there is such an edge; let $`e`$ be its length. By property 2, $`e+8\le 4d/5`$ or $`e>23d/10`$.

* $`e+8\le 4d/5`$. Relative to $`w`$, at row 2 the ray is at column $`2s-d<8\le e+8`$ and at row 4 at column $`4s-d>4d/5\ge e+8`$. So the segment crosses the column $`e+8`$ between rows 2 and 4, where the beyond disk of $`w`$'s edge, at local $`(d+e+8,3)`$, has its vertical diameter. The segment reaches that column.
* $`e>23d/10`$. Put $`X=4s-d`$, the column of the ray on row 4 relative to $`w`$; $`4d/5<X<d+16<e`$. Since $`X>0`$, $`z`$ lies on side $`\sigma`$ of $`w`$. If $`k=2`$, $`z`$ is that child and $`X=e`$, impossible; so $`k\ge3`$ and the segment reaches row 6. The row disks of $`w`$'s edge reach at least $`45e/100>1035d/1000\ge d+16>X`$ (as $`d\ge 1020`$). Let $`p`$ be its first offset $`\ge X`$ and $`q`$ the one before (it exists and $`p\le 2q`$, as $`X>4d/5\ge 800`$ is in the doubling range). If $`p=X`$, the segment passes through the centre $`(p,4)`$ (relative to $`w`$). If $`q\ge 3s-d`$, then $`3s-d\le q<X`$ and the disk at $`q`$ on row 4 meets the segment: the segment is at column $`q`$ at a row in $`[3,4]`$. Otherwise $`p\le 2q<6s-2d<5s-d`$, the last step because $`s<d`$. So $`X<p<5s-d`$: the segment is at column $`p`$ (relative to $`w`$) at a row in $`(4,5)`$, and the disk at $`p`$ meets it. $`\square`$

## 6 Incomparable vertices are blocked

Let $`v`$ be the lowest common ancestor, $`z`$ the deeper endpoint (or either, if equal) and $`u`$ the other; reflect so that $`z`$ is on the right. Let $`v=v_0,v_1,\dots,v_k=z`$, "left" and "right" meant after reflection. For $`1\le i\le k`$ let $`b<i`$ be the index of the last right step $`v_bv_{b+1}`$ before $`v_i`$, and $`j=i-b`$. Take the disk on the row of $`v_i`$ at column $`c_i`$:
```math
c_i=x_{v_b}+3\ (j=1),\qquad c_i=x_{v_b}+j+3\ (j\ge2).
```
For $`j=1`$ it is the first row disk ($`p=3`$) of the edge $`v_bv_{b+1}`$, on the row of $`v_{b+1}=v_i`$. For $`j\ge2`$ the right step is followed by $`j-1`$ left steps, so the contour of $`v_{b+1}`$ facing $`v_b`$ has at least $`j`$ vertices and the contour disk exists. (After reflection the contour disks of the original tree are the mirror images, as the definition is symmetric.) The $`c_i`$ increase strictly: within a run they go $`3,5,6,7,\dots`$ from the same column, and a new base column lies beyond the previous ones by the separation estimate. All of them lie strictly between $`x_u`$ and $`x_z`$.

If $`u`$ and $`z`$ are on the same row, the centre $`c_i`$ on that row lies on the segment. Otherwise let $`g(x)`$ be the row ($`t`$-coordinate) of the line $`uz`$ at column $`x`$; $`g`$ increases strictly. Put $`f_i=g(c_i)-t_{v_i}`$. Then $`f_1>0`$ (as $`c_1=x_v+3>x_u`$ and $`t_{v_1}\le t_u`$), $`f_k<0`$ (as $`c_k<x_z`$), and $`f_{i+1}-f_i=g(c_{i+1})-g(c_i)-2>-2`$. So $`f`$ cannot jump from above 1 to below $`-1`$: some $`i`$ has $`|f_i|\le1`$, and the disk at $`(c_i,t_{v_i})`$ meets the segment. $`\square`$

Sections 4 to 6 show that the visibility graph is exactly the tree.

## 7 Size

**Width.** Let $`l,r`$ be the light (left) and heavy (right) child. From $`d\le 3D`$ one has $`d\le 6I+3000+60h`$. So when $`l`$ exists, $`L_v\le 6W_l+3000+60b_l`$, and $`R_v=\sum_i d_i`$ along the right path $`v=v_0,v_1,\dots,v_{p-1}`$, where the edge into $`v_{i+1}`$ has $`d_i\le 6L_{v_{i+1}}+3000+60a_{v_{i+1}}`$. Let $`l_i`$ be the light child of $`v_i`$ and $`s_i`$ its subtree size (0 if none). Then $`a_{v_i}\le 1+s_i`$, $`b_{l_i}\le s_i`$, $`\sum s_i\le n_v`$, $`s_i\le n_v/2`$. Substituting $`L_{v_{i+1}}\le 6W_{l_{i+1}}+3000+60b_{l_{i+1}}`$ (or 0) gives, for an absolute constant $`C`$,
```math
W_v\le 36\sum_i W_{l_i}+Cn_v .
```
Let $`a>1+\log_2 36`$, so that $`36<2^{a-1}`$. If $`W_u\le Kn_u^{a}`$ for smaller trees then $`\sum_i W_{l_i}\le K\sum_i s_i^{a}\le K(n_v/2)^{a-1}\sum_i s_i\le Kn_v^{a}/2^{a-1}`$, so $`W_v\le Kn_v^{a}`$ for $`K\ge C/(1-36/2^{a-1})`$. Taking $`a=7`$ gives $`O(n^7)`$. The disks add $`O(1)`$ to the width. The height is $`O(n)`$. We have not optimized the constants. Further changes to them give smaller exponents: about 5.6 is attainable, and the same argument permits still smaller ones (the review ANS-964 gives a parameter example near 5.2; we have not checked it by program). (The construction of ANS-880 had the factor 20 and the width bound $`O(n^{14})`$.)

**Number of disks.** There are $`n-1`$ beyond disks. *Contour disks:* $`\sum_{\text{edges}}(h-1)\le\sum_{\text{edges}}h`$. For right edges, $`h`$ counts the vertices of the left path from the child, and a vertex lies on such a path for only one right edge (go up through left steps to the first right step). So $`\sum h\le n`$ over right edges, and likewise over left edges. *Row disks:* $`O(1+\log d)`$ per edge. Here $`d\le 3(2I+1000+20h)`$. For a left edge $`I=R_w\le W_w`$ with $`|T_w|=s`$ and $`T_w`$ a light subtree. For a right edge $`I=L_w`$, which is 0 or at most $`6W_{y}+3000+60b_{y}`$ for the light child $`y`$ of $`w`$. So the edge costs $`O(1+\log(1+h)+\log(1+s))`$, where $`s`$ is the size of a light subtree, and each light subtree is used at most twice. $`\sum\log(1+h)\le\sum h\le 2n`$. Finally $`\sum_{\text{light }T_y}\log(1+|T_y|)`$ is $`O(n)`$: spread $`\log(1+s)`$ over the $`s`$ vertices of a light subtree of size $`s`$; the light subtrees containing a fixed vertex have sizes that at least double from one to the next, so the vertex receives at most $`O\bigl(\sum_{j\ge0}(j+1)2^{-j}\bigr)=O(1)`$. In total $`O(n)`$ disks. $`\square`$

## 8 Programs and checks

`programs/` (Python 3, standard library, integers and exact fractions only; a segment meets a closed disk if its squared distance to the centre is at most 1, tangency counted). Outputs are in `logs/`.

* `obst.py` builds the drawing and the disks and checks, for each tree: all disk pairs disjoint, no vertex in a disk, strict upwardness, **every** vertex pair visible exactly if it is an edge, and (in `run_all.py`, up to 130 vertices in the named families, and in all exhaustive and random runs) that edges do not cross and contain no other vertex.
* `run_all.py exh 14`: all binary trees with up to 14 vertices (smaller child first, both orders when sizes tie): no error. For $`n=14`$: 5131 trees, at most 161 disks, width at most 111,900.
* `run_all.py rand 1 1500 120`: 1500 random trees with 14 to 120 vertices: no error; at most 12.6 disks per vertex. Named families (paths with 50 and 200 vertices, complete trees with 63 and 255, a skinny tree with 150): no error.
* `cert.py`: for every non-adjacent pair, finds the disk **named in the proof** and checks that it meets the segment, and checks (1) and the inequalities used. All binary trees up to 13 vertices (4260), 2000 random trees up to 120, and a few special families: no failure. The branch of case (c) with $`e>23d/10`$ and $`q<3s-d`$ did not occur in these trees.
* `sweep_case3.py`: therefore tests the case $`e>23d/10`$ on *local* configurations (not necessarily realized by a tree): 1,321,553 choices of $`d,e,k`$ and endpoint; all three branches occurred (centre 84, $`q`$ 1,321,309, $`p`$ 160); no failure. Control: always taking the disk at $`p`$ misses in 29,745 of 36,830 cases.
* `widths.py`: the exact maximum width over all binary trees with $`n`$ vertices, by dynamic programming, up to $`n=19`$. `widths.py` keeps only Pareto-maximal states and does not record the discarded ones, so its output by itself shows only that the four maxima below are what the program computes; the program does not guarantee that this pruning is correct in general. A second program, `widths_full.py`, keeps every distinct state and gives the same maxima up to $`n=19`$. The maximum is 34,920, 93,360, 111,900 and 275,160 for $`n=8,12,14,19`$ (with the factor 20 of ANS-880: 68,040, 1,749,420, 3,523,120 and 35,391,820). These are small values of $`n`$ and say nothing about the asymptotic order.
* *Controls on the construction* (all trees up to 9 vertices and 200 random trees up to 40): replacing the factor 3 by 1 or 2 leaves visible non-edges (1985 and 706), and so does omitting the beyond disks (2189) or the row disks (4043). Omitting all contour disks produced **no** visible non-edge on these trees. This does not show that they can be removed in general; the proof uses them.

## 9 Earlier work

On 26 December 2026 we searched DataCite (title and description queries on unit-disk obstacles and binary trees, and the author name "He, Zixuan" with "obstacle" and with the authors of [1]), a web search, and the file names of seven GitHub repositories where AI systems publish solutions, plus the issues of one of them. We found only the source. Citation lists from Semantic Scholar and OpenAlex, and part of the arXiv queries, could not be fetched (rate limit), so **the forward-citation check is incomplete** and later work citing [1] may have been missed. The repository search looked at file names (several large file lists were truncated) and did not read file contents. The review ANS-925 did its own search with the same limitation. The paper's contour and horizontal-barrier ideas are the starting point of this construction. We did not find the result; this does not show that it is new.

## References

1. E. Di Giacomo, C. Haase, P. Kindermann, G. Liotta, *Planar Unit-disk Obstacle Number of Trees*, [arXiv:2611.36677v2](https://arxiv.org/abs/2611.36677v2).
