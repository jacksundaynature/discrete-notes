# Distance-two mutual visibility and domination in hypercubes

2026-12-27 (version 1)

> **Status.** AMR-2026-303, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. Computer-assisted partial answer. The two infinite families have written proofs. The dimension-nine bound uses the published domination number and code classification totals. A separate session of OpenAI Codex ([ANS-1706](../../reviews/ANS-1706-codex-review-AMR-2026-303.md)), the same kind of system as the author, reviewed an earlier draft of version 1. The reviewer independently reproduced the finite bounds and flagged the direction of the zero-change condition at total size 39. The revision allows ball–half overlaps in either search order and makes clear that at total size 39 the unrestricted zero-change bound applies to the size-20 side. The size-19 side needs the restriction to holes. Another separate OpenAI Codex session verified both repairs, independently reproduced all 21 small-cover decisions and checked the dimension-nine bounds using the published inputs. The publication edits were not reviewed again. [Babu, Brešar, Lakshmanan S and Samadi, Propositions 16–17](https://arxiv.org/pdf/2510.10284v1#page=14) give the upper bound and the class structure. The cases of length one less than a power of two follow by the Hamming construction and volume. [Wu and Chen](https://arxiv.org/pdf/2203.16901) discuss ordinary domination, [Östergård and Blass](https://doi.org/10.1109/18.945268) give the dimension-nine covering number and [Kokkala and Östergård](https://arxiv.org/pdf/1607.01605#page=7) give the classification totals. [Axenovich and Liu](https://arxiv.org/abs/2402.04791) study [ordinary mutual-visibility coloring](https://arxiv.org/abs/2411.12124). A [later paper on Hamming graphs](https://arxiv.org/pdf/2609.31427#page=3) cites the journal article. The overlap check used the [preprint](https://arxiv.org/abs/2510.10284v1) for Question 1. The full [journal text](https://doi.org/10.2989/16073606.2026.2717535) and a complete citation history were unavailable. No human has checked anything. There is no formal proof and no novelty claim.

## 1. Question and results

Babu, Brešar, Lakshmanan S and Samadi [1, §8, p. 18, Question 1](https://arxiv.org/pdf/2510.10284v1#page=18) ask

> Does $`\chi_{\mu_2}(Q_n)=\gamma(Q_n)`$ hold for all $`n\in\mathbb N`$?

Write $`\chi_n=\chi_{\mu_2}(Q_n)`$. The vertices are binary words of length $`n`$, adjacent at Hamming distance one. In [1, pp. 2–3], a color class requires, for each pair, a shortest path of length at most two whose internal vertices are outside the class. The minimum number of parts in such a partition is $`\chi_n`$. Adjacent vertices may have the same color. Ordinary domination requires every vertex outside the dominating set to have a neighbor in it. Thus $`\gamma(Q_n)`$ is the minimum number of closed balls $`B(c)`$ of radius one covering the cube.

**Proved.** For each $`r\ge1`$,

```math
\chi_n=\gamma(Q_n)=2^{n-r}\qquad(n=2^r-1\ \text{or}\ n=2^r).
```

At powers of two at least eight, every class in every optimal coloring lies in a ball. The proof extends the even-dimensional excess argument for domination to classes that escape all balls.

**Proved with finite checks.** Equality holds through dimension eight. The values in increasing dimension starting at one are $`1,2,2,4,7,12,16,32`$. In dimensions five and six, the possible numbers of classes outside all balls at optimum are respectively $`\{0,1,3\}`$ and $`\{0,4\}`$. In dimension nine,

```math
59\le\chi_9\le\gamma(Q_9)=62.
```

With $`k=59,60,61`$ colors the number of exceptional classes must lie respectively in $`[3,5],[2,8],[1,10]`$. These intervals are necessary conditions. The exact value in dimension nine and the universal question remain open here.

## 2. Two kinds of blocks

A *half* consists of the four vertices of one parity in a coordinate 3-cube. Balls and halves satisfy the path condition. Two neighbors of a center can use the other common neighbor, and any two members of a half can use either common neighbor.

Here is a direct derivation of the part of [1, §6, Propositions 16–17, pp. 14–15] we use. Translate a class to include zero and view words as sets of coordinates. Nonzero members are singletons or pairs. Each singleton belongs to every pair, and the pairs intersect one another. With no pair use the ball at zero. With one pair, including both singletons would give a square, whose diagonals fail visibility. Otherwise a ball at an endpoint of the pair suffices. If two pairs share an element and every pair contains it, use the ball at that singleton. Given $`ij,ik`$, a pair missing $`i`$ must be $`jk`$. No other pair or singleton can then occur, so the class is exactly a half. No ball contains a half. After translating one member to zero, zero is too far from the pairs and no singleton belongs to all three. Any three vertices of a half share a neighbor, since after translating one to zero the other two pairs intersect.

Thus $`\chi_n`$ equals the minimum size of a cover by balls and halves. Assign each vertex to one containing block and discard any empty classes. Conversely enlarge each class contained in a ball to such a ball and keep the exceptions. When counting exactly $`t`$ exceptions in an optimal partition, retain the full disjoint halves and assign them first. A cover of optimal size with these disjoint halves always works this way, since every remaining block is necessary.

Write $`N=2^n`$, with $`b`$ balls, $`t`$ halves and $`k=b+t`$. Splitting a half into two pairs and using common neighbors gives

```math
N\le(n+1)b+4t,\qquad \chi_n\le\gamma(Q_n)\le b+2t.
```

## 3. Even dimensions

**Theorem.** In every even dimension $`n\ge2`$, any such cover satisfies

```math
2^n\le nb+\frac{8(n-1)}n t.
```

**Proof.** Discard repeated centers, writing $`D`$ for the remaining set and $`b`$ for its size. Assign each vertex outside the balls to just one containing half. Let $`T_j`$ be the set assigned to half $`j`$, $`s_j`$ its size and $`T`$ the indicator of their union. This trimming matters. For example, at a vertex covered only by three overlapping halves the excess would be two, and twice the excess would exceed the three half incidences.

Let $`A`$ sum a function over a closed ball. Define $`E=A1_D+T-\mathbf1`$. It is nonnegative and vanishes off the balls. Where it is positive, at least two centers occur in the closed ball. Hence

```math
\sum_{x\notin D}(AE)(x)
=\sum_y E(y)(n+1-(A1_D)(y))
\le(n-1)\left((n+1)b+\sum_j s_j-N\right).
```

Two distinct balls intersect in zero or two vertices and each ball has odd size. Modulo two we have $`A^2=I`$ and $`A\mathbf1=\mathbf1`$. Therefore $`AE\equiv1_D+AT+\mathbf1`$. Outside the centers and all supports of $`A1_{T_j}`$ modulo two, $`AE`$ is at least one. Denote the individual support sizes by $`w_j`$. Combining the two estimates gives

```math
nN\le n^2b+\sum_j((n-1)s_j+w_j).
```

For an intact half the eight vertices in the 3-cube have counts one or three, and each outside direction supplies four more odd counts. Thus $`w_j=4(n-1)`$. For $`s_j\le3`$, use $`w_j\le(n+1)s_j`$, giving a summand at most $`6n\le8(n-1)`$ for $`n\ge4`$. In dimension two there are no halves. Restoring any discarded centers only increases the bound. This proves the theorem.

For $`n=2^r-1`$, label coordinates by all nonzero binary vectors of length $`r`$. The sum of the labels at the ones, over the binary field, defines a surjective linear map. Its kernel has size $`2^{n-r}`$ and covers by balls, since any nonzero sum can be canceled with one flip. Volume gives equality for $`n\ge3`$, and one ball suffices for $`n=1`$.

For $`n=2^r`$, copy the preceding kernel into both layers along the last coordinate. For $`n\ge8`$ the coefficient of a half in the theorem is strictly smaller than $`n`$, giving the lower bound and forcing zero exceptions at equality. For $`n=2,4`$ the volume bounds round up to two and four. The one-vertex cube also has both values one if included. The ordinary domination bound [2] alone leaves open the cost of the exceptional classes.

## 4. Dimensions five and six

Integers denote binary words padded on the left. Here are ball centers followed by the exceptional classes in braces.

```text
5   0 1 2 15 23 28 27
5   0 15 25 26 28 23             {0 3 5 6}
5   9 10 20 23                   {0 3 5 6} {12 15 29 30} {17 18 24 27}
6   0 1 2 15 28 23 57 58 59 39 44 52
6   49 23 28 26 41 15 36 34      {0 3 5 6} {56 59 61 62} {39 46 54 63} {1 8 16 25}
```

**Hand proof for five.** Append a parity bit to make vertices even and centers odd. Equal original words get opposite appended bits, words at distance one get equal appended bits and larger distances cannot decrease. Thus each ball becomes the six even neighbors of its odd center. Each half varies in three original coordinates, fixing the appended bit. Pad to six blocks with balls if necessary. Volume gives $`t\le2`$. A coordinate slice contains 16 even vertices and gets $`b+4a`$ ball incidences when $`a`$ centers are on that side, since each contributes five there and every other center contributes one.

* With one half, split on a varying coordinate. Each side needs $`5+4a+2\ge16`$, requiring six centers in total.
* With two halves the volumes sum to 32, forcing disjointness. Modulo four, each coordinate varies in zero or two halves, since a varying half contributes two to a side. The triples coincide. The four centers have pairwise distances at least four. Their sum over six pairs is at least 24 and each coordinate contributes at most four, forcing every split to be balanced. The slice equation now places the two fixed triples opposite in every position. A center must disagree with each triple in at least two positions, since otherwise it has an even neighbor inside that half. The disagreements sum to three.
* With six balls, the sum of pair distances is at most $`6\cdot9=54`$, so at least three pairs have distance two. If no triple meets, their overlaps cost at least six vertices. Otherwise three distinct neighbors of one word have exactly that one common neighbor, and each pair has two. Inclusion-exclusion gives waste five already. Both exceed the available four.

**Exhaustive check.** The rows give all volume-allowed tests at the two budgets shown. Padding by balls covers smaller solutions. The examples above certify every positive entry. Excluding the smaller budget proves optimality, and the covers using balls alone then give the same domination numbers.

| Dimension | Blocks | Feasible exception counts | Excluded counts |
|---|---:|---|---|
| 5 | 6 | none | 0–2 |
| 5 | 7 | 0, 1, 3 | 2, 4, 5 |
| 6 | 11 | none | 0–4 |
| 6 | 12 | 0, 4 | 1, 2, 3, 5, 6 |

In `programs/small.cpp`, let $`U`$ be the uncovered vertices and $`P`$ the union of the halves chosen so far. A new half must avoid $`P`$ but may overlap earlier balls. For remaining budgets $`b,t`$ the slack is $`(n+1)b+4t-|U|`$. Reject negative slack. A block $`C`$ uses up $`|C\setminus U|`$ units of slack, so reject it if this exceeds the available amount. Choose an uncovered vertex with the fewest eligible blocks and try every such block, removing its vertices from $`U`$, adding them to $`P`$ only for a half, and decrementing the corresponding budget.

Each completion contains an eligible block through the branching vertex. Selecting that block leaves all the others available. When $`U`$ is empty the search accepts if all required halves have been used. This rule suffices by considering a minimum cover. Every block then has a private vertex, so along a branch following this cover the search cannot finish early. Any unused padding balls are harmless. Thus the lower-budget tests detect a minimum cover if one exists within budget. Once that budget is excluded, the same induction detects every attainable optimal exception count. The conversion in §2 assigns the halves first regardless of search order.

With no halves fix the ball at zero. Otherwise fix $`\{0,3,5,6\}`$ by translation and coordinate permutation. For a second half use one disjoint representative per orbit generated by adjacent swaps within the first three and within the remaining coordinates, and translation by 3. Each generator preserves the first half, so even a subgroup suffices. The searches use 9 and 18 second choices respectively. These symmetries operate in the original cube. Unrestricted permutations after appending parity can turn a half into a square on projection.

## 5. Dimension nine

We use the published result $`\gamma(Q_9)=62`$ [3]. A direct upper certificate [4] is in `programs/controls.py`. In particular $`t\ge62-k`$. We prove that for $`k\le61`$,

```math
7b+4t=7k-3t\ge396.
```

Combining $`7k-3t\ge396`$ with $`k+t\ge62`$ gives $`10k\ge396+3\cdot62=582`$, hence $`k\ge59`$. For $`59\le k\le61`$ we obtain $`62-k\le t\le\lfloor(7k-396)/3\rfloor`$, giving the intervals in §1. All computations for this lower bound concern small packings, without enumerating the proposed colorings.

### 5.1. Gaining vertices from extra balls

Append parity as in §4, now in length ten. Discard repeated centers first. This preserves coverage and decreases both the budget and the expression for which we seek a lower bound. Choose a maximum packing of $`a`$ disjoint balls from the cover. Its odd centers form a code of minimum distance four. Each other ball meets at least one packed ball. Two distinct odd centers share even neighbors exactly at distance two, when flipping either differing bit gives the two common neighbors. Meeting two packed balls therefore costs at least four distinct points. Call a center meeting just one a replacement for that partner. The replacement and its partner differ in two bits.

Choose a maximal family of replacements with disjoint contributions outside the packing and let its size be $`f`$. Two chosen replacements cannot have the same partner. Otherwise they must be at distance two from each other, since at distance at least four they would enlarge the packing. Translate the partner to zero. The replacements are intersecting pairs $`ij,ik`$ with common neighbors $`i,ijk`$. Only the first belongs to the partner's ball. The second lies outside the entire packing because neither replacement meets any other packed ball. This contradicts disjoint contributions.

Replacements with different partners cannot meet inside the packing either. Every simultaneous choice of one endpoint per pair therefore gives a packing of size $`a`$. Each remaining center contributes at most seven new points, since even a single-partner replacement must meet a previously chosen contribution. Consequently

```math
512\le10a+8f+7(b-a-f)+4t=7b+4t+3a+f.
```

If $`f=0`$, all remaining balls contribute at most six, giving $`512\le6b+4t+4a`$.

### 5.2. Nine-bit tests

A code here has constant parity and minimum distance four. A family of independent changes designates distinct words and gives each a distance-two alternative. Every simultaneous choice of old or new words must still give a code of the original size. Write $`F(S)`$ for the maximum number of simultaneous independent changes. For a code $`S`$ let $`H(S)`$ be the words of opposite parity at distance at least three from every member. Use $`F_H(R)`$ when all alternatives for $`R\subseteq H(S)`$ must stay in $`H(S)`$.

**Proved.** A nine-bit code has size at most 20. Translate to even parity. Represent each coordinate by a sign. Sum the squares of the nine column sums and the 36 sums of products of two distinct columns. An ordered pair of rows at distance $`d`$ contributes

```math
9-2d+\frac{(9-2d)^2-9}{2},
```

giving $`45,-3,-3,13`$ at distances $`0,4,6,8`$. Each row has at most one distance-eight partner as two such partners would be too close. For size $`m`$ the sum is at most $`48m-3m^2+16m`$, negative for $`m\ge22`$. Indeed the diagonal contributes $`45m`$, the baseline off the diagonal is $`-3m(m-1)`$ and each ordered distance-eight pair adds 16. At 21 there are at most 20 such ordered pairs by matching. The total is then at most $`48\cdot21-3\cdot21^2+320=5`$ although 45 odd sums were squared.

**Computed using [5].** The bounds used below are as follows.

* For sizes 18, 19 and 20, $`F(S)`$ is at most 6, 3 and 1 respectively.
* For $`m=20`$, the distance-two graph on $`H(S)`$ has no induced matching of size 11. Thus any compatible opposite code has at most ten independent changes inside the holes, since a simultaneous family gives that many edges with no further edges among their endpoints.
* For each listed **ordered** pair $`(m,\ell)=(|S|,|R|)`$, the table bounds $`F_H(R)`$ with $`S`$ fixed. In the rows $`(20,19)`$ and $`(20,20)`$ the size-20 first side also satisfies $`F(S)=0`$ even without the opposite-side restriction. A compatible pair of size-20 sides exists.

| First size | Opposite size | Bound | Counts in order from zero up to the bound |
|---:|---:|---:|---|
| 19 | 18 | 2 | 325, 952, 215 |
| 19 | 19 | 1 | 52, 44 |
| 20 | 16 | 4 | 999, 2004, 6556, 3584, 764 |
| 20 | 17 | 2 | 324, 864, 688 |
| 20 | 18 | 1 | 122, 104 |
| 20 | 19 | 0 | 20 |
| 20 | 20 | 0 | 1 |

The counts sum over one representative per first-side type and all opposite sets individually. Translating both sides by the same odd word if needed makes the first side even. This preserves distances, compatibility and both change counts.

**Computed counterexample to reversing the unrestricted bound.** Take $`S`$ to be seed $`Y`$ in §5.4 with 509 deleted, and take the following opposite set $`R`$.

```text
319 22 44 64 122 138 157 179 199 233 244 273 290 331 348 357 388 440 466 494
```

Direct comparison gives minimum distance four on each side and minimum cross-distance three. Changing 308 to 500 flips two bits and preserves distance at least four from the other 18 words of $`S`$. Thus $`F(S)\ge1`$. But 500 is one bit from 244 in $`R`$. With $`R`$ fixed, the row $`(20,19)`$ after parity normalization gives $`F_{H(R)}(S)=0`$, where holes for an odd first side are defined by swapping parities. The program checks the example directly.

### 5.3. Slicing the packing

Suppose $`7b+4t\le395`$. For $`b\ge55`$ this permits only 55 balls and at most two halves or 56 balls and none. Either contradicts $`b+2t\ge62`$. Since $`f\le b-a`$, the packing estimate forces $`2a\ge512-395-54=63`$.

Fix any of the ten coordinates. Let $`h`$ pairs cross it. In the two sides let $`u,v`$ count the positions that stay on that side, including respectively $`p,q`$ changeable positions. Thus $`u+v=a-h`$ and $`p+q=f-h`$. Delete the coordinate. For **each** $`0\le j\le h`$, obtain nine-bit sides of opposite parity with

```math
x=u+j,\qquad y=v+h-j.
```

Both are codes, and opposite words are at distance at least three. Within a side the deleted bits agree, so distances there are preserved. Across sides the distance drops by exactly one from at least four. Since the choices in §5.1 are simultaneous, the $`p,q`$ internal changes remain available in every split, including when the opposite side is fixed. In particular $`u+h\le20`$ and $`v+h\le20`$ by taking the two extreme splits. Adding gives $`a+h\le40`$. The two separate maxima $`u+h,v+h`$ generally occur at different choices. For example with $`u=17,v=15,h=3`$ they are 20 and 18, but no choice gives 19 on both sides.

Here is the complete integer check. For each $`32\le a\le40`$ and $`0\le f\le54-a`$, try $`0\le h\le\min(f,40-a)`$. Try $`0\le p\le f-h`$ and $`p\le u\le a-h-q`$ with $`q,v`$ determined as above. Retain $`h`$ if some such choice passes the following tests for every $`j`$. Use each of $`(x,y,p,q)`$ and $`(y,x,q,p)`$ as $`(m,\ell,r,s)`$.

* Require both sizes at most 20. Bound $`r`$ by the unrestricted maximum for size $`m`$ when $`m\in\{18,19,20\}`$.
* If $`m=20`$, require $`s\le10`$. If $`(m,\ell)`$ appears in the table, bound $`s`$ by its row.
* Require $`r=0`$ for $`(m,\ell)\in\{(20,19),(20,20)\}`$. At a split of 19 and 20 the orientation with 20 first thus forces both internal counts to vanish. The reverse orientation gives only the ordinary size-19 bound on its first side.

Each change crosses exactly two coordinates, so the ten values of $`h`$ sum to $`2f`$. Therefore the retained list must be nonempty with minimum at most $`f/5`$ and maximum at least $`f/5`$. These are necessary tests only.

| Packing size | 32 | 33 | 34 | 35 | 36 | 37 | 38 | 39 | 40 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---|
| Largest surviving change count | 20 | 15 | 14 | 10 | 8 | 5 | 2 | 0 | 0 |

Through 38 this gives $`3a+f\le116`$, contradicting the required 117. At 39 and 40 use the zero-change estimate. Indeed,

```math
6b+4t+4a=\frac23(7b+4t)+\frac43k+4a
\le\frac{2\cdot395+4\cdot61}{3}+160<512.
```

This proves the claimed inequality.

### 5.4. Reproducing the finite lemma

The external classification totals of Kokkala and Östergård [5, §4.1, p. 7] are 2041, 33 and 2 types of even nine-bit codes of sizes 18, 19 and 20 under coordinate permutations and even translations. The following generation needs only those totals. The seeds are decimal nine-bit words.

```text
X = 0 255 27 291 195 45 149 325 393 113 78 54 390 170 338 284 228 216 360 432
Y = 3 269 282 308 57 326 85 360 111 371 144 407 165 427 190 449 204 219 226 509
Z = 0 54 57 85 111 165 204 226 269 326 360 371 427 432 449 509 90 147 414
```

`programs/nine.py` checks every retained code. For sizes 19 and 20, label each word by its counts at distances four and eight. For each root sort the list of distances to each word paired with that word's label, then sort all root lists. Keep one code per signature. Delete one word from $`X,Y`$, then for four rounds keep all current representatives and try each legal change at distance two. The totals are 8, 15, 24, 30 and 32. Add $`Z`$ to reach 33.

For size 18 delete one word from every size-19 representative. For each ordered pair of words record their distance and the nine counts of other words by their two distances in $`\{4,6,8\}^2`$. Sort these records first within each root, then sort the rows. Each count is below 32 and is stored in a separate base-32 digit. This gives 376 signatures. Close under all valid one-word substitutions, including words already admissible before deletion, to get 2041. Coordinate permutations and even translations preserve every distance used in the signatures. They also carry all holes and legal changes bijectively to their counterparts, so one representative per type suffices. Meeting the published totals proves completeness even if a signature could in principle merge types.

To evaluate changes, list all alternatives at distance two from exactly one original word. Join alternatives with distinct originals and mutual distance at least four. A clique is precisely a simultaneous family. Each alternative already avoids all unchanged words except its own original, and the edges enforce all remaining pairwise constraints. The search tests sizes downward from one above each claimed upper bound. Any larger family would contain such a subfamily. To enumerate opposite codes, join words in $`H(S)`$ at distance at least four and list cliques at each target size. Branch on a word, intersecting the remaining candidates with its neighbors when including it. A greedy partition into independent sets bounds future clique size by its number of parts. For changes, process vertices in reverse order of greedy color, deleting each after its inclusion branch. The remaining prefix uses at most the current color index, so a smaller index than the outstanding target rules it out. The size-18, 19 and 20 frequencies by number of changes, starting at zero, are

```text
18    1  0  21  150  632  797  440
19    2  3   5   23
20    1  1
```

For size 20 there are $`256-9\cdot20=76`$ holes because the distance-four condition prevents sharing any distance-one neighbor. The 76 holes are sent to `programs/pairs.cpp`. Connect words at distance two. Omit isolated vertices, then omit a maximum-degree vertex or pair it with each neighbor in turn, removing both closed neighborhoods in the latter branches. These cases exhaust induced matchings since endpoints in distinct pairs must be nonadjacent. Fewer than twice the outstanding target vertices cannot suffice. Both graphs admit ten pairs and exclude eleven.

### 5.5. A local obstruction

The 62 centers in [4], transcribed in `programs/controls.py`, have respectively 40, 14 and 8 balls with six, eight and ten private vertices. Deleting center 8 alone exposes $`0,8,10,12,24,40,136,264`$. If $`r`$ balls are deleted and $`u`$ balls and $`t`$ halves added to reach at most 61 blocks, then $`6r\le10u+4t`$ and $`r\ge u+t+1`$. Thus $`2u\ge t+3`$. Adding only halves after deletions cannot work.

## 6. Scope and sources

The checks for §4 use no published domination values. Section 5 relies on the lower bound in [3] and the classification totals in [5]. The original computations behind those papers were not repeated. All four programs in this release were rerun sequentially. The logs cover the searches described here. No exhaustive search of dimension-nine colorings was undertaken. The value in [3] was checked through [2] and the [covering record](https://leapsinbounds.org/constants/covering-code-2-9-1/), without reading the full original paper. We used the versioned preprint [1]. We did not check the journal text, compare the certificate transcription anew with [4] or rerun the earlier exploratory programs. The embedded centers are checked directly against every vertex.

This revision did not repeat the earlier literature search, check all subsequent publications or assess priority.

1. Saneesh Babu, Boštjan Brešar, Aparna Lakshmanan S, Babak Samadi. [Distance mutual-visibility coloring: relations with (total) domination, exact distance graphs and graph products](https://arxiv.org/pdf/2510.10284v1).
2. Ying-Sian Wu and Jun-Yo Chen. [Improved Lower Bounds on the Domination Number of Hypercubes and Binary Codes with Covering Radius One](https://arxiv.org/pdf/2203.16901), especially the introduction, table and reference 8.
3. P. R. J. Östergård and U. Blass, On the size of optimal binary codes of length 9 and covering radius 1. *IEEE Transactions on Information Theory* **47** (2001), 2556–2557. [Bibliographic record and bound](https://leapsinbounds.org/constants/covering-code-2-9-1/).
4. [62-center binary covering certificate](https://github.com/daniel-munro/leaps-in-bounds/blob/main/certificates/covering-code/covering-code-2-9-1-upper-62.yml). Words interpreted most significant bit first.
5. Janne I. Kokkala and Patric R. J. Östergård. [The chromatic number of the square of the 8-cube](https://arxiv.org/pdf/1607.01605#page=7).

## Changes

Version 1, 2026-12-27. Section 4 now tracks vertices of selected halves separately from covered vertices. This permits ball–half overlaps in either search order. The revised search reproduces the same decisions in dimensions five and six. The logs include the expanded search and the example in §5.2. Sections 5.2–5.3 specify the ordered domains of the change bounds. A checked example shows why the size-19 side at total 39 needs the restriction to holes. The integer maxima and the conclusion are unchanged.

Equality holds for powers of two and their predecessors and throughout dimensions one to eight. The possible exceptional counts at optimum in dimensions five and six are respectively $`\{0,1,3\}`$ and $`\{0,4\}`$. We obtain $`59\le\chi_9\le\gamma(Q_9)=62`$. The exact value in dimension nine and the universal equality remain unresolved here.
