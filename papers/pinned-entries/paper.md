# Avoiding pinned entries in odd-order Latin squares with a maximum subsquare

2026-12-30 (version 2)

> **Status.** AMR-2026-299, version 2. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. Computer-assisted proof. The finite exclusions use exhaustive matching tests. The results for aligned arrays over an idempotent core have written proofs. A separate session of OpenAI Codex ([ANS-1697](../../reviews/ANS-1697-codex-review-AMR-2026-299.md)), the same kind of system as the author, reviewed an earlier draft of version 1. The reviewer corrected the opening verdict from CORRECT to WRONG in §2. An order-11 transversal avoids the entire outer diagonal. The revision corrects the bound on the number of entries from each array, restricts the odd-intersection conclusion to even core order and proves the exact minimum for aligned cyclic arrays over an idempotent core. Another separate OpenAI Codex session verified the repairs and independently reproduced the finite tests and controls. The publication edits were not reviewed again. [Ghafari and Wanless](https://arxiv.org/pdf/2412.12466v1#page=16) pose the question. Mann’s parity theorem for even core order appears in [Wanless, Theorem 4.6](https://users.monash.edu.au/~iwanless/papers/transurveyBCC.pdf#page=8) and [Ghafari and Wanless, equation (16)](https://arxiv.org/pdf/2607.17547#page=18). The overlap check used the preprint and the journal metadata and abstract. The thesis text and a complete citation history were unavailable. No human has checked anything. No novelty claim is made.
>
> **Lean 4 (version 2).** Lean checks simultaneous avoidance in Section 5. For q ≥ 6, an idempotent core of order q − 1 and three identical allowed arrays, some transversal avoids any prescribed set of at most ⌈q/4⌉ entries. The check covers the aligned construction. The broader computational searches are outside this file. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and compared its statement with the report. See the [proof and checking instructions](lean/README.md).

## 1. Question and results

A Latin square of order $`n`$ uses $`n`$ labels in each of three coordinate types. It is a set of triples (row, column, symbol) in which every pair of coordinates of different types occurs exactly once. A partial transversal has no coordinate repeated within its type. A transversal is a partial transversal of size $`n`$. An entry is pinned if at least one transversal exists and every transversal contains the entry. Afsane Ghafari and Ian M. Wanless ask in [1, §4, p. 16]

> It is also open for odd orders > 9 whether there are latin squares that contain any pinned entry.

We exclude pinning in the following classes. The common hypothesis is a subsquare of order $`m`$ in order $`2m+1`$. This is the largest possible proper subsquare, since a row outside it needs $`m`$ outside symbols in its columns. The three arrays in the table are defined in §2. In the table the core is **any** Latin square of order $`m`$.

| Order | Condition on the three arrays | Computer-assisted conclusion |
|---|---|---|
| 11 | Two cyclic, one arbitrary | No pinned entry |
| 13 | Two cyclic, one arbitrary | No pinned entry |
| 13, 17 | All three given by differences in the same group | Two disjoint transversals |

The two specified cyclic arrays in each of the first two rows use the same cyclic indexing of the outer diagonal. The groups used in the last row are $`\mathbb Z_7`$ and either $`\mathbb Z_9`$ or $`\mathbb Z_3^2`$, respectively. All difference labellings are independent. At order 13 even with the third array arbitrary, **every** three-entry partial transversal of the core extends while avoiding any one specified outer diagonal entry. At this order every transversal meets the outer diagonal in an odd number of entries. At order 11 the intersection can be empty.

Section 5 proves simultaneous avoidance for aligned arrays over an idempotent core. In the aligned cyclic case the minimum intersection with the outer diagonal is zero for even outer order and one for odd outer order. We also give an exact test for a single arc per array over an even cyclic core. These results leave the unrestricted question for odd orders greater than nine unresolved.

## 2. Normal form and completion

Use disjoint inner and outer index sets $`I,Q`$ of orders $`m,q=m+1`$ in each coordinate. Write $`S`$ for the core on $`I`$. In each of three arrays $`X,Y,Z`$ colour all arcs $`a\to b`$ on $`Q`$ with $`a\ne b`$ by $`I`$. Each colour occurs once at every tail and once at every head. Equivalently the colour classes partition the arcs into fixed-point-free permutations. Take the entries

```math
(i,j,S(i,j))\quad(i,j\in I),\qquad (a,a,a)\quad(a\in Q),
```

```math
(X(a,b),a,b),\qquad (b,Y(a,b),a),\qquad (a,b,Z(a,b))\quad(a\ne b).
```

These rules give the Latin property. For example, each inner row has all inner symbols in the core and all outer symbols from its $`X`$ colour. Each outer row $`b`$ gets all outer symbols except $`b`$ from $`Y`$, then $`b`$ on the diagonal and all inner symbols from $`Z`$. In an inner column its $`Y`$ colour supplies all outer symbols. In outer column $`a`$ the outgoing $`X`$ arcs supply all outer symbols except $`a`$, the diagonal supplies $`a`$ and the incoming $`Z`$ arcs supply every inner symbol.

Conversely, in any square with such a subsquare, each outer row and column has exactly one outer symbol in the outer block. Each outer symbol occurs there once, since its other $`2m`$ occurrences are in the two mixed blocks. Relabel the outer coordinates to put these entries on the diagonal $`D`$ as above. For distinct outer indices $`a,b`$, the column-symbol pair $`(a,b)`$ forces an inner row, the symbol-row pair $`(a,b)`$ an inner column and the row-column pair $`(a,b)`$ an inner symbol. These are exactly the three arc colours above. Fixing either endpoint in one array forces distinct colours by uniqueness of coordinate pairs, hence all $`m`$ colours. Cyclic rotation of coordinates permutes the arrays cyclically. Interchanging two coordinates exchanges two arrays and reverses all arcs.

A difference array has colour $`x(b-a)`$ for a bijection $`x:Q\setminus\{0\}\to I`$ in a common abelian group on $`Q`$. Cyclic means using the cyclic group in this common indexing. When two arrays are cyclic take them to be $`X,Y`$ by rotation. Reversing arcs preserves the difference property by composing each label map with negation.

If a transversal takes $`m-k`$ core entries, exactly $`k`$ entries of each array fill the missing inner rows, columns and symbols respectively. Subtracting these $`m-k+3k`$ entries from $`m+q`$ gives

```math
\#(T\cap D)=q-2k,\qquad 0\le k\le\lfloor q/2\rfloor.
```

For even $`m`$, the number $`q`$ is odd, so the intersection is odd and positive, as in [3, Theorem 4.6]. For odd $`m`$, the value $`k=q/2`$ gives zero and is attained in §5. For the finite constructions we choose $`k=\lfloor m/2\rfloor`$, leaving two diagonal entries at order 11 and one at orders 13 and 17. Fix a core partial transversal of length $`m-k`$ with missing sets $`I_1,I_2,I_3`$. Choose $`R\subseteq Q`$ of size $`2k`$ and use $`D`$ on its complement. The necessary and sufficient remaining choices are three sets of $`k`$ arcs, one set per array, using exactly the respective missing colours. The following three pairs of lists must each partition $`R`$ without repetitions.

- The tails of $`X`$ and heads of $`Z`$ fill the columns.
- The heads of $`X`$ and tails of $`Y`$ fill the symbols.
- The heads of $`Y`$ and tails of $`Z`$ fill the rows.

Indeed these conditions are precisely the three outer coordinate tests. An index can occur in different coordinate types. In particular the tails and heads of $`X`$ may overlap.

## 3. Orders 13 and 17

**Computed extension test.** With three difference arrays, replace the missing colours by their inverse images under the three label maps. For every ordered triple of $`k`$-subsets of nonzero group elements, try the test in §2. Since $`2k<q`$ in these tests, translating every endpoint by the same group element preserves the differences and can put an unused vertex at zero. Try every $`2k`$-set $`R`$ avoiding zero. The program `groups.cpp` places one required difference at a time, trying each free tail and removing its head from the appropriate second list. A tail determines its head by addition. The recursion considers all such choices, restoring the lists after failure. Each of the three lists starts with $`2k`$ elements and loses $`k`$ to each of two arrays, so placing every difference is equivalent to filling all three lists. The counts cover all triples in each row.

| Group | Size of each subset | Successful triples | Total |
|---|---:|---:|---:|
| Cyclic 6 | 2 | 364 | 1,000 |
| Cyclic 7 | 3 | 8,000 | 8,000 |
| Cyclic 9 | 4 | 343,000 | 343,000 |
| Elementary abelian 9 | 4 | 343,000 | 343,000 |

**Disjointness.** In the three full cases $`m=2k`$. Choose a partial transversal in the core of size $`k`$ and extend it. Choose another on the complementary rows, starting in a column unused by the first core part. This greedy construction works because after $`j<k`$ choices a new row has at least $`m-2j`$ available cells. Extend the second one. The two core parts share no entry. The missing row sets are disjoint. The two used column sets have union of size at least $`k+1`$, so at most $`k-1`$ columns are missing from both. At most $`k`$ symbols are missing from both. Each common missing label rules out at most one translation of the second completion, since each uses just one arc of that label in that array and matching their tails fixes the translation. The one diagonal entry rules out one more translation. At most $`2k<q`$ translations are lost, proving disjointness.

**Arbitrary third array at order 13.** Write $`U,V`$ for the two prescribed difference sets of size three. A completion uses one member of $`D`$, indexed by $`d`$. We require $`d\ne0`$, after translating the forbidden index to zero and transporting the arbitrary colouring along with it.

For each $`U,V`$ form a table $`M(A,E)`$ of possible $`d`$ for the remaining three rows $`A`$ and columns $`E`$ to be filled by $`Z`$. For $`d=0`$ permute the six nonzero vertices into six symbol slots, the first three for $`X`$ heads and the last three for $`Y`$ tails, in increasing difference order in each block. Subtract the first three differences and add the last three to obtain the used columns and rows. Reject repeats within each list and occurrences of zero. Take complements within the six vertices and translate the result by all seven shifts, recording the shift as $`d`$. The minimum number of nonempty pairs $`(A,E)`$ was 273 out of 1,225 over all $`U,V`$.

For the three required $`Z`$ colours take their arc-disjoint derangements $`f,g,h`$. For each disjoint unordered pair $`f,g`$ mark every off-diagonal arc outside their union which, together with one arc from each of $`f,g`$, gives three distinct rows and three distinct columns and has $`M(A,E)\setminus\{0\}\ne\varnothing`$. The following finite assertion suffices.

**Computed.** Among the remaining unmarked arcs there is never a whole derangement. Thus some arc of $`h`$ works. The maximum number left was nine, so counting to six alone would be insufficient. With unrestricted $`d`$ the corresponding maximum was six.

The program `seven.cpp` lists all 1,854 derangements. Disjointness here means having no arc in common. It tabulates possible third arcs for each pair of arcs, takes unions over the first and second permutations, removes their arcs, and tests containment of each derangement whenever at least seven arcs remain. It uses 68 representatives of the 400 ordered pairs $`U,V`$ under simultaneous multiplication by units modulo seven. This action fixes zero and permutes the unrestricted derangements, so covers every case. As a negative control, when $`U=V=\{1,2,3\}`$ the three permutations written in image order as `1032564`, `2304615`, `3456021` admit precisely $`d=1,\ldots,6`$. Prescribing an arbitrary single value of $`d`$ would be too strong.

To avoid a particular core entry start the partial transversal with a different entry in its row. To avoid an array entry start with a core entry using its inner coordinate. Greedy extension to size three works as above. For a member of $`D`$ use the restricted test. This proves the order-13 assertion with arbitrary $`Z`$.

## 4. Order 11

The first row of the difference test in §3 shows that some triples of prescribed difference sets fail at $`k=2`$. Here we vary the core partial transversal and keep $`Z`$ arbitrary. Force $`0\in R`$, thus avoiding the diagonal entry at zero. Optionally forbid the $`X`$ arc $`0\to t`$ for one nonzero $`t`$.

Fix a pair $`H`$ of missing symbols. In the core, each of the three other symbols gives a permutation from rows to columns. Their graphs are disjoint. Conversely, for the following test it suffices to consider every unordered triple of such disjoint permutations. For each triple form a set $`W`$ of pairs of missing row and column sets. Pick one cell of each permutation with distinct rows and columns and record the two unused rows and two unused columns. Identify the two inner coordinate alphabets independently with differences $`1,\ldots,5`$ using $`X,Y`$.

For each unordered pair of disjoint derangements $`f,g`$ on six vertices, form the set $`B`$ of pairs of two-element difference sets that pass §2 using one arc each of $`f,g`$ for $`Z`$. These play the role of the two symbols in $`H`$. Call the pair exceptional if some $`W`$ misses $`B`$ entirely.

**Computed.** There are 11,040 permutation triples and 10,640 derangement pairs. For each of the six tests (no extra exclusion, then $`t=1,\ldots,5`$), exactly **two** pairs are exceptional. In `six.cpp` the two sets are 100-bit masks. For each four-set containing zero, select the tails of the two $`X`$ arcs, then assign the two remaining symbols to the tails of $`Y`$. Check distinctness and containment at each step. Record the two remaining row and column sets and try the two $`Z`$ arcs against that list. This enumerates exactly the conditions of §2.

The five actual $`Z`$ permutations give ten distinct unordered pairs. At least eight choices of $`H`$ therefore work for each test, irrespective of the core. A forbidden core entry can be avoided by putting its symbol in $`H`$ (four choices). For a forbidden $`Z`$ entry keep its colour out of $`H`$ (six choices). To avoid an $`X`$ entry translate its tail to zero and use the corresponding extra exclusion. Interchange outer row and column roles by transposing the whole square to handle $`Y`$, which exchanges $`X,Y`$ and reverses all arcs. For any forbidden diagonal entry translate its index to zero. These relabellings preserve the hypotheses. This proves the order-11 assertion.

## 5. Two infinite families

**Simultaneous avoidance.** Suppose $`S(i,i)=i`$ and $`X=Y=Z=K`$ with any allowed colouring. Given a core transversal, name the row, column and symbol of each of its entries by the same new label before choosing the arrays. This makes the core idempotent. Every set of at most $`t=\lceil q/4\rceil`$ entries can be avoided when $`q\ge6`$.

Start with the inner diagonal and $`D`$. On an arc $`a\to b`$ of colour $`i`$ replace the three diagonal entries at $`i,a,b`$ by

```math
(i,a,b),\quad (b,i,a),\quad (a,b,i).
```

In each coordinate the new entries use exactly $`i,a,b`$ once each, so arcs with pairwise disjoint endpoints and distinct colours give simultaneous replacements. In particular every array entry and each initial diagonal entry lies on a transversal.

Let $`f`$ forbidden entries be array entries. They exclude at most $`f`$ arcs. For each forbidden outer diagonal vertex still present choose an outgoing arc with unused endpoints and colour. After $`j`$ choices at least $`q-1-3j-f`$ choices remain, by counting used heads, colours and exclusions. Then for each forbidden inner diagonal colour still present choose an arc of that colour. Its permutation loses at most $`4j`$ arcs at used vertices and at most $`f`$ by exclusion. Each choice removes at least one further forbidden diagonal entry and never restores one. Thus whenever another step is needed, $`j+f\le t-1`$. This gives $`4j+f\le4(t-1)<q`$. For $`j\ge1`$ subtract at least one to obtain $`3j+f<q-1`$, and for $`j=0`$ use $`f\le t-1<q-1`$. Both choices therefore succeed. Off-diagonal core entries are absent throughout. The replacements avoid all forbidden entries.

**Exact minimum for aligned cyclic arrays.** Keep the idempotent core and take $`X=Y=Z=K`$ with $`K(a,b)=x(b-a)`$ modulo $`q`$ for any bijection of the nonzero differences onto $`I`$. Write $`h=\lfloor q/2\rfloor`$. Use the replacements above on the arcs

```math
a\longrightarrow q-1-a,\qquad 0\le a<h.
```

The tails run from $`0`$ to $`h-1`$ and the heads from $`q-1`$ down to $`q-h`$. These intervals are disjoint. The differences $`q-1-2a`$ lie between one and $`q-1`$ and decrease strictly, so they are distinct nonzero residues. The replacements use $`h`$ distinct inner colours and leave precisely $`q-2h`$ members of $`D`$. This attains the lower bound in §2. The minimum is **zero for even** $`q`$ and **one for odd** $`q`$. In the odd case translating all endpoints makes any prescribed member of $`D`$ the unique intersection.

For example, use disjoint copies of $`\mathbb Z_5`$ and $`\mathbb Z_6`$, with $`S(i,j)=3(i+j)`$ modulo five and $`x(d)=d-1`$ for representatives $`1,\ldots,5`$. Multiplication by three is invertible modulo five and $`6i=i`$ there, so the core is Latin and idempotent. The arcs $`0\to5,1\to4,2\to3`$ have colours $`4,2,0`$. Their nine replacement entries together with the inner diagonal entries at $`1,3`$ form an order-11 transversal with $`k=3`$ and empty intersection with $`D`$.

**Even cyclic core.** Let $`m=2h\ge4`$, take $`S(i,j)=i+j-h`$ modulo $`m`$ and let the arrays use cyclic differences with labels $`x,y,z`$. A transversal meeting $`D`$ in $`q-2`$ entries exists exactly when some nonzero difference $`d`$ satisfies

```math
z(d)=x(d)+y(d)\pmod m .
```

In that case there is no pinned entry. Indeed the sum of all residues is $`h`$ modulo $`m`$. A full core transversal would give symbol sum $`2h-mh=0`$ modulo $`m`$, impossible. For a partial transversal of length $`m-1`$ missing row $`i`$, column $`j`$ and symbol $`s`$ the sum gives $`h-s=2h-i-j-(m-1)h`$, hence $`s=i+j`$. With just two outer vertices in use, the $`X`$ arc $`a\to b`$ forces $`Y`$ to take symbol $`a`$ and row $`b`$, and $`Z`$ to take row $`a`$ and column $`b`$. This proves necessity.

For holes at the three zero indices use rows $`1,\ldots,2h-1`$ with columns $`r+h-1`$ for $`r\le h`$ and $`r-h`$ otherwise. These use every nonzero column once and give first the odd and then the nonzero even symbols. Negating rows and columns also negates symbols and yields a disjoint partial transversal. Away from $`h`$ the columns differ by one up to sign, and at $`h`$ they are $`2h-1`$ and $`1`$. Translating rows and columns by $`i,j`$ adds $`i+j`$ to symbols, giving both choices for the holes $`(x(d),y(d),z(d))`$ when the equation holds. Append the three entries on the indicated arc and the remaining diagonal. The disjoint inner choices avoid any specified core entry. Of the $`q`$ translations of the arc, at most one uses a specified array entry. Taking a specified outer vertex as tail removes its diagonal entry. This proves avoidance in all cases. Since the core has no full transversal, $`k=0`$ is impossible and the maximum intersection with $`D`$ is then $`q-2`$.

## 6. Verification and scope

The finite proofs use exhaustive searches over the stated matching data. The accompanying checks also enumerate transversals directly on five small squares. They detect a pin in [2, (14)] at order five and no transversal in the cyclic square of order six. For the aligned order-11 example in §5, the counts at intersection sizes zero, two, four and six are respectively 3,816, 792, 90 and 15. For $`m=6`$ in the even-core construction, put $`i=d-1`$ using representatives from 1 to 6 and take $`x=y=i`$ and $`z=2i+\lfloor i/3\rfloor+e`$ modulo six. For $`e=0,1`$ the respective counts meeting $`D`$ in five entries are 168 and 0, and those meeting it in three entries are 2,212 and 3,948. Failure of the one-arc condition alone cannot certify pinning.

**Scope.** The order-11 proof uses only $`k=2`$ witnesses. The order-13 and order-17 proofs use only $`k=3,4`$, respectively. The exact minimum in §5 assumes an idempotent core and identical cyclic arrays. We have no general minimum for arbitrary arrays and no resolution of the question in [1] for unrestricted odd orders greater than nine.

The question and references are retained from the supplied draft. For this revision we read the draft, its programs and the accompanying review. We did not consult the external papers, check later versions, repeat the literature search or enumerate unrestricted Latin squares. The computational checks are described in the [README](README.md).

## References

1. Afsane Ghafari and Ian M. Wanless, [*Latin Squares whose transversals share many entries*](https://arxiv.org/pdf/2412.12466v1#page=16), §4.
2. Afsane Ghafari and Ian M. Wanless, [*Latin Squares whose transversals intersect in unusual ways*](https://arxiv.org/pdf/2607.17547#page=18), §§5–6.
3. Ian M. Wanless, [*Transversals in Latin Squares: A Survey*](https://users.monash.edu.au/~iwanless/papers/transurveyBCC.pdf#page=8), Theorem 4.6.

## Changes

Version 2 (2026-12-30) adds the Lean proof and its checking instructions. The mathematical statements and written proofs are those of version 1.

Version 1, 2026-12-27. Corrected the bound in §2 to $`k\le\lfloor q/2\rfloor`$ and restricted the universal odd-intersection assertion to even $`m`$. Distinguished the values chosen for the finite constructions from this bound. Replaced the claimed minimum of two for even $`q`$ in the aligned cyclic family by an explicit construction attaining zero. Added the order-11 example and its enumeration, and tightened the order-seven control to check the exact omission set. The exclusions in §1 use the same finite tests as in the draft.
