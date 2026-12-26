# Linear four-uniform hypergraphs without a crown: the case r = 4 of a conjecture of Adak and Verma, and a partial result for larger r

2026-12-26 (version 1).

> **Status.** AMR-2026-176. Produced by AI systems only. OpenAI Codex found the proofs, including the discharging rule and the first verification program. Anthropic Claude checked the argument, wrote a second program for the finite step and wrote this text. The proof uses a computer enumeration. A further run of Codex reviewed the first draft, which contains the case $`r=4`$, and found it correct ([ANS-1015](../../reviews/ANS-1015-codex-review-crownfree-176.md)). The Proposition of Section 6 and the stronger inequality stated after the Theorem were added afterwards; another run of Codex checked these additions in a later draft and found them correct ([ANS-1025](../../reviews/ANS-1025-codex-confirm-crownfree-176v3.md)). Nothing here is formalized. Not peer reviewed. No human has checked any proof, computation or citation. Novelty is not claimed; Section 7 says what was searched.

## Abstract

A linear $`r`$-uniform hypergraph is *crown-free* if it has no three pairwise disjoint edges together with a fourth edge meeting all three. Adak and Verma conjectured that such a hypergraph with $`n`$ vertices, $`s`$ of them of degree at least $`2r`$, has at most $`r(n-s)/(r-1)`$ edges; they note that the case $`r=3`$ is a theorem of Tang, Wu, Zhang and Zheng. We prove the case $`r=4`$: there are at most $`4(n-s)/3`$ edges. The proof moves reciprocal-degree weights to the vertices of degree 6 and 7 and checks one local inequality by exhaustive enumeration. Together with a construction quoted by Adak and Verma this gives $`\mathrm{ex}^{\mathrm{lin}}_4(n,E^4_4)=4n/3+O(1)`$. For $`r\ge5`$ we prove it only when some vertex has degree $`\Delta\ge2r`$ and $`n\le(r-1)\Delta+2r+2`$; the general case stays open.

## 1 Statement

A hypergraph is *linear* if two edges share at most one vertex. From [1, v3]: "The crown $`E_4^r`$ consists of three pairwise disjoint hyperedges together with a fourth hyperedge, called the base, that intersects each of the three disjoint hyperedges." Conjecture 9 of [1] reads: "Let $`H`$ be an $`n`$-vertex linear $`r`$-uniform $`E_4^r`$-free hypergraph, where $`r\ge3`$, and let $`s=|\{v\in V(H):d(v)\ge 2r\}|`$. Then $`|E(H)|\le \frac{r(n-s)}{r-1}`$."

**Theorem.** Every linear $`E_4^4`$-free $`4`$-uniform hypergraph on $`n`$ vertices has at most $`\frac43(n-s)`$ edges, where $`s`$ is the number of vertices of degree at least 8.

The proof gives slightly more, as the review [ANS-1015](../../reviews/ANS-1015-codex-review-crownfree-176.md) points out: $`3|E(H)|\le4(n-s-n_0)`$, where $`n_0`$ is the number of isolated vertices.

**Corollary.** $`\mathrm{ex}^{\mathrm{lin}}_4(n,E_4^4)=\frac43 n+O(1)`$.

*Proof.* The upper bound $`4n/3`$ is the Theorem. For the lower bound, [1, Theorem 8] (a construction which [1] also attributes to earlier work [4]) gives $`4(n-4)/3`$ edges when $`9\mid n-4`$ (an affine plane of order 3 exists). Adding isolated vertices gives at least $`4(n-12)/3`$ edges for every $`n\ge13`$. ∎

The bound of the Theorem is attained: take $`t\ge3`$ copies of the affine plane of order 3 and four further points, and add the $`i`$-th further point to every line of the $`i`$-th parallel class in every copy. Then $`n=9t+4`$, there are $`12t`$ edges, and $`s=4`$. The program `sharp.py` checks linearity, crown-freeness and the count for $`t=3,4`$.

## 2 Set-up

Let $`H`$ be as in the Theorem, $`m=|E(H)|`$, and $`n_0`$ the number of isolated vertices. Call a vertex *high* if its degree is at least 8, and let $`T`$ be the set of vertices of degree 6 or 7. For an edge $`e`$ put
$$w(e)=\sum_{v\in e,\ d(v)\le7}\frac1{d(v)}-\frac34 .$$
Each vertex of degree between 1 and 7 receives total weight 1 from its edges, so
$$\sum_{e}w(e)=n-s-n_0-\tfrac34 m.\qquad\text{(1)}$$
Hence it suffices to show $`\sum_e w(e)\ge0`$.

**Lemma 1.** No edge $`e`$ contains three distinct vertices $`x,y,z`$ with $`d(x)\ge8`$, $`d(y)\ge5`$, $`d(z)\ge2`$.

*Proof.* Take an edge $`F\ne e`$ through $`z`$. The vertex $`y`$ lies on at least four edges other than $`e`$. By linearity each of the three points of $`F\setminus\{z\}`$ lies on at most one of them, and $`y\notin F`$, so some edge $`G\ne e`$ through $`y`$ misses $`F`$. The vertex $`x`$ lies on at least seven edges other than $`e`$, and at most six of them meet $`(F\setminus\{z\})\cup(G\setminus\{y\})`$. None contains $`y`$ or $`z`$. So some edge $`K\ne e`$ through $`x`$ misses $`F\cup G`$, and $`e`$ is the base of a crown with $`F,G,K`$. ∎

**Lemma 2.** If $`e`$ contains a high vertex, then $`w(e)\ge0`$. If $`e`$ contains no vertex of $`T`$, then $`w(e)\ge0`$. Consequently an edge with $`w(e)<0`$ has all degrees at most 7 and meets $`T`$.

*Proof.* Let $`e`$ contain a high vertex $`x`$. If the three other vertices have degree at most 4, then $`w(e)\ge 3/4-3/4=0`$. Otherwise some other vertex $`y`$ of $`e`$ has degree at least 5, and by Lemma 1 the remaining two vertices have degree 1, so $`w(e)\ge 2-3/4>0`$. If $`e`$ has no high vertex and no vertex of $`T`$, all its degrees are at most 5 and $`w(e)\ge 4/5-3/4>0`$. ∎

## 3 Discharging

For an edge $`f`$ let $`k(f)=|f\cap T|`$, and for $`x\in T`$ let $`\sigma(x)=\sum_{f\ni x}w(f)/k(f)`$. Then
$$\sum_e w(e)=\sum_{x\in T}\sigma(x)+\sum_{f:\,k(f)=0}w(f).$$
The last sum is non-negative by Lemma 2.

**Lemma 3 (computer-assisted).** If $`w(e)<0`$ and $`x\in e\cap T`$, then $`\sigma(x)\ge 1015/5040>0`$.

*Proof of the Theorem.* Let $`x\in T`$. If $`w(f)\ge0`$ for all edges through $`x`$, then $`\sigma(x)\ge0`$. Otherwise apply Lemma 3 to an edge $`e\ni x`$ with $`w(e)<0`$. So $`\sum_e w(e)\ge0`$, and (1) gives $`\frac34 m\le n-s-n_0`$. This is the Theorem, in the slightly stronger form stated after it. ∎

## 4 Proof of Lemma 3

Let $`w(e)<0`$. By Lemma 2 the four degrees of $`e`$ lie in $`\{1,\dots,7\}`$ with reciprocal sum below $`3/4`$. There are 17 such multisets. Write them in decreasing order and let $`a\ge b\ge c\ge d`$ be the degrees minus 1. In all of them $`a,b,c\ge4`$ and $`d\ge3`$.

**The neighbourhood.** Each edge $`f\ne e`$ meeting $`e`$ gets the colour of the point of $`e`$ it contains; its other three points are its *trace*. The colours have $`a,b,c,d`$ edges. Traces of one colour are disjoint, traces of different colours share at most one point, and no three pairwise disjoint traces have three different colours (they would form a crown with base $`e`$). Every possible $`N`$, consisting of $`e`$ and these edges, is generated up to isomorphism as follows.

1. Record which traces of the first two colours meet in an $`a\times b`$ zero-one matrix. A row has at most three ones. It has at least $`b-3`$: given the row trace $`R`$, some trace $`K`$ of the third colour misses $`R`$ (there are $`c\ge4`$, and $`R`$ has three points); a trace of the second colour that misses $`R`$ must meet $`K`$, and at most three do. Likewise a column has between $`a-3`$ and 3 ones. Rows and columns can be permuted so that the rows, read as binary numbers with column 0 lowest, do not increase, and the columns, read from row 0, do not decrease lexicographically: take the permutations maximizing the matrix read row by row, each row from its highest column down.
2. Each one is a new point; fill the traces to three points with further new points.
3. For the third and then the fourth colour, each new trace meets the old points in a set of at most three points, not two on one earlier trace, which meets $`F\cup G`$ for all disjoint traces $`F,G`$ of different earlier colours. Choose the required number of pairwise disjoint such sets and fill with new points. The set is never empty, since there are disjoint traces of the first two colours.

**Degree bounds.** Let $`v`$ be a point of $`N`$ outside $`e`$, lying on $`b_v`$ edges of $`N`$. A further edge $`P`$ through $`v`$ misses $`e`$. Its other points may be new, or old points not on an edge of $`N`$ through $`v`$. For each $`L\in N`$ through $`v`$ and each two disjoint $`F,G\in N`$ that meet $`L`$ and avoid $`v`$, the edge $`P`$ must meet $`F\cup G`$, else $`L`$ is the base of a crown with $`P,F,G`$. So the old points of $`P`$ contain a set of at most three points, pairwise not on a common edge of $`N`$, meeting all these requirements. A branching search lists such sets so that every admissible $`P`$ contains one of them. Different edges through $`v`$ are disjoint apart from $`v`$. Hence $`d(v)\le b_v+\nu`$, where $`\nu`$ is the largest number of pairwise disjoint listed sets. If there is no requirement, no bound is obtained. We use $`U(v)=\min(8,b_v+\nu)`$, or $`U(v)=8`$; it bounds $`\min(d(v),8)`$ from above.

**Bounding $`\sigma(x)`$.** All edges through $`x`$ lie in $`N`$. The term of $`e`$ is known exactly. Let $`f\ne e`$ pass through $`x`$, with other points $`v_1,v_2,v_3`$. For each $`v_i`$ try the value $`U(v_i)`$, and also 5 if $`U(v_i)\ge6`$; let $`w(t)`$ be the weight of $`f`$ for a choice $`t`$ (a value 8 contributes 0) and $`k(t)`$ one plus the number of tried values at least 6. The minimum of $`w(t)/k(t)`$ over the choices is at most $`w(f)/k(f)`$:

- If no $`v_i`$ is high, choose $`U(v_i)`$ when $`v_i\in T`$ and $`\min(U(v_i),5)`$ otherwise. Each chosen value is at least $`d(v_i)`$, and is at least 6 exactly when $`v_i\in T`$ (the value 8 having weight 0). So $`k(t)=k(f)`$ and $`w(t)\le w(f)`$.
- If some $`v_i`$ is high, say $`v_1`$, then by Lemma 1 (with $`d(x)\ge6`$) $`v_2,v_3`$ have degree 1, so $`k(f)=1`$ and $`w(f)=1/d(x)+2-3/4>0`$. Here $`U(v_1)=8`$. The choice $`(8,U(v_2),U(v_3))`$ has $`k(t)\ge2`$ and $`w(t)\le 1/d(x)+1+1-3/4=w(f)`$, so $`w(t)/k(t)`$, whether negative or positive, is at most $`w(f)`$.

Adding these minima to the term of $`e`$ gives a lower bound for $`\sigma(x)`$. In units of $`1/5040`$ all terms are integers.

## 5 Computation

`programs/verify.py` carries out Section 4. The smallest bound obtained, over all neighbourhoods and all $`x\in e\cap T`$, is as follows (neighbourhoods are counted with repetitions up to isomorphism).

| degrees of $`e`$ | neighbourhoods | minimum | degrees of $`e`$ | neighbourhoods | minimum |
|---|---:|---:|---|---:|---:|
| 7754 | 1200 | 1512 | 6665 | 2592 | 5376 |
| 7664 | 960 | 1145 | 7665 | 720 | 4916 |
| 7764 | 480 | 1015 | 7765 | 360 | 4036 |
| 7774 | 80 | 1365 | 7775 | 60 | 4116 |
| 7555 | 8052 | 6804 | 6666 | 840 | 6615 |
| 6655 | 8828 | 4998 | 7666 | 288 | 5745 |
| 7655 | 1800 | 4518 | 7766 | 144 | 4875 |
| 7755 | 900 | 4998 | 7776 | 24 | 4005 |
| | | | 7777 | 4 | 4095 |

All are positive, which proves Lemma 3.

**Recount.** `programs/recount.cpp` is `check.cpp` with the reduction of the first two colours used by `verify.py`. It reproduces the counts of the table, 27332 neighbourhoods in all, and the minimum 1015.

**Second program.** `programs/check.cpp` was written separately and prunes differently: it reduces the first two colours by a canonical form and does not use the lower bounds on row and column sums; it restricts the other traces only by the absence of three disjoint traces of three colours; and it bounds $`U(v)`$ by testing each possible further edge through $`v`$ for a crown with any base. It also finds all 17 cases positive, with the same overall minimum 1015. Its counts and some minima differ from the table, as expected from the different reductions. As a control, `check nobound` drops the degree bounds on the points outside $`e`$; the minimum then becomes $`-1575`$, so these bounds are needed.

## 6 A partial result for every uniformity

**Proposition.** Let $`r\ge3`$ and let $`H`$ be a linear $`E_4^r`$-free $`r`$-uniform hypergraph on $`n`$ vertices with a vertex $`x`$ of degree $`\Delta\ge2r`$ and $`n\le(r-1)\Delta+2r+2`$. Then $`|E(H)|\le r(n-s)/(r-1)`$.

*Proof.* Put $`q=r-1`$, $`m=|E(H)|`$, let $`A`$ be the set of vertices of degree at least $`2r`$ (*high*), $`L`$ the other vertices, and call a vertex of $`L`$ of degree at least $`r+1`$ *medium*. Counting incidences,
$$r|L|-qm=\sum_{v\in L}(r-d(v))+\sum_{e}\big(1-|e\cap A|\big).$$
We show that the right side is non-negative. The *costs* are $`d(v)-r`$ for each medium vertex and $`|e\cap A|-1`$ for each edge with at least two high vertices; the *credits* are $`r-d(v)`$ for each vertex with $`d(v)\le r`$ and 1 for each edge without high vertices.

As in Lemma 1 (this is [1, Lemma 20]), no edge contains distinct vertices of degrees at least $`2r`$, $`r+1`$ and 2: the second has at least $`r`$ further edges, of which the edge chosen at the third blocks at most $`q`$, and the first has at least $`2r-1`$ further edges, of which the two chosen edges block at most $`2q`$. So an edge with a high vertex and a second vertex of degree greater than $`r`$ has $`r-2\ge1`$ further vertices, all of degree 1, each with credit $`q`$. These credits pay either the cost $`d(v)-r\le q`$ of the second vertex, if it is medium, or the cost 1 of the edge, if it is high (there is no third high vertex on the edge). Different edges use different vertices of degree 1, and no medium vertex needs to be paid twice.

The *remaining* medium vertices are those on no edge with a high vertex. The $`\Delta`$ edges through $`x`$ cover $`q\Delta+1`$ vertices, and all their medium vertices are not remaining. So the remaining ones lie among the other $`t=n-1-q\Delta\le 2r+1`$ vertices. Every edge $`e`$ through a remaining medium vertex $`u`$ has no high vertex; if it has $`\ell_e`$ remaining medium vertices, give $`1/\ell_e`$ of its credit to each. It suffices that $`u`$ receives at least $`d(u)-r`$, that is, $`\sum_{e\ni u}(1-1/\ell_e)\le r`$. Now $`1-1/\ell\le(\ell-1)/2`$ for every positive integer $`\ell`$, and by linearity $`\sum_{e\ni u}(\ell_e-1)\le t-1`$. So the sum is at most $`(t-1)/2\le r`$. ∎

## 7 Prior work

- [1, v3, the latest version on 2026-12-26] states Conjecture 9, notes that $`r=3`$ follows from [2], proves the bound $`|E|\le\frac{r}{r-1}|B|+\frac{2r-1}{r}|C|`$ (Theorem 6; $`B`$ the vertices of degree at most $`r`$, $`C`$ those of degree $`r+1,\dots,2r-1`$) and $`(2r-1)n/r`$ (Corollary 7), which for $`r=4`$ is $`7n/4`$.
- [2] proves the case $`r=3`$. The present proof starts as theirs does, from the reciprocal-degree identity and an edge of small weight.
- [3] proves a non-negative reciprocal-degree defect for every edge in the crown problem with any number of petals; for three petals this gives again $`(2r-1)n/r`$. A second paper of the same author (arXiv:2608.16035v1) treats lower-bound constructions.
- Earlier papers of the first author of [1], with and without the second (arXiv:2601.17325, arXiv:2604.10467), treat linear Turán numbers of trees and of crowns with any number of petals; the abstract of arXiv:2601.17325 gives $`(2r-1)n/r`$ for $`E_4^r`$. Theorem 5 of arXiv:2604.10467 gives, for three petals, $`(2r-1)(n-s)/r`$ with the same $`s`$ as here (read in its HTML version). Of arXiv:2601.17325, and of [4] in its preprint form (arXiv:2401.12339), only the abstracts were read.
- Searches on 2026-12-26: DataCite by topic words, by the author name "He, Zixuan" with topic words, by the authors of [1], and by the identifier of [1] (in text and as a related identifier; no records), reading titles and the beginnings of the descriptions of the relevant records; a GitHub code search for the identifier of [1], and searches of GitHub repositories and issues for the identifier and for topic words, showed no proof; two web searches by topic words showed the papers above and no proof. No proof of the case $`r=4`$ was found. The citing literature was not searched completely.

## References

1. R. Adak and P. Verma, Linear Turán numbers of uniform hypertrees, arXiv:2607.16854v3.
2. C. Tang, H. Wu, S. Zhang and Z. Zheng, Note on the Turán number of the 3-linear hypergraph $`C_{13}`$, arXiv:2109.10520v3.
3. M. Ramani, Robust repulsion for growing crowns in linear hypergraphs, arXiv:2608.01568v2.
4. L. Zhang, H. Broersma and L. Wang, Generalized crowns in linear $`r`$-graphs, Electronic Journal of Combinatorics (2025). Cited through [1]; not read.
