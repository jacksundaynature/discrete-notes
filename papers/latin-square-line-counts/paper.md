# Line counts in association schemes containing a Latin square graph

2026-12-27 (version 1)

> **Status.** AMR-2026-305, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. Written proof. The computations are supplementary. A separate session of OpenAI Codex ([ANS-1720](../../reviews/ANS-1720-codex-review-AMR-2026-305.md)), the same kind of system as the author, reviewed version 1. The reviewer checked the single-square proof and the counterexamples and independently reproduced the ranks, intersection numbers and both controls. The reviewer could not access reference 5. Another separate OpenAI Codex session checked that reference, the source quotation and both arguments and independently reproduced the ranks, field counts and failed refinement. No proof repair was required. The publication edits were not reviewed again. [Van Dam, Koolen and Xiong, Proposition 7.4](https://arxiv.org/pdf/2604.06538v2#page=15) prove the lattice case. Their [Lemma 2.1](https://arxiv.org/pdf/2604.06538v2#page=3) gives the final spectral implication and their [81-vertex scheme](https://arxiv.org/pdf/2604.06538v2#page=6) supplies the five-coordinate counterexample. The family in §3 uses [van Dam and Muzychuk, §5.4, Proposition 3](https://doi.org/10.1016/j.jcta.2009.03.018). The strict-type exclusions in [van Dam, Koolen and Xiong, §7.1](https://arxiv.org/pdf/2604.06538v2#page=12) and [Liu, Theorem 1](https://zenodo.org/records/23256528/files/manuscript.pdf) assume type information about both relations. The overlap search had incomplete citation coverage. No human has checked anything. There is no formal proof and no novelty claim.

## Answer and scope

**Proved.** If the graph of a single Latin square is one relation of a symmetric association scheme, every strongly regular relation has Latin square type. In fact, every other nonidentity relation has a constant number of neighbors on each line missing the vertex. Each line is a row, column or symbol class. The proof uses symmetry to relate sums over intersecting lines, then uses triangles whose three edges come from different line classes.

In [1, §7.3, p. 15], immediately after Proposition 7.4 on the lattice graph (agreement in row or column), van Dam, Koolen and Xiong write:

> We suspect that this proposition holds more generally by replacing the lattice graph by Latin square graphs, but we have not been able to prove this.

For one Latin square, the vertices are its cells, adjacent when distinct and agreeing in row, column or symbol [2]. Another convention [3, Definition 2.5] uses $`LS_m(n)`$, with $`n^2`$ points carrying $`m`$ coordinates on $`n`$ labels each. Every two coordinates give every ordered pair exactly once. Distinct points are adjacent if they agree in some coordinate. The quoted sentence leaves the convention unspecified.

**Proved.** For unrestricted $`m`$ the answer is negative. Section 3 explains how known cyclotomic schemes give counterexamples, including the one on 81 vertices in [1, p. 6]. The line-count theorem concerns $`m=3`$.

We follow [1, §§2.1–2.2]. A symmetric association scheme partitions ordered pairs into nonempty symmetric relations, including the diagonal, whose adjacency matrices span a real matrix algebra. The algebra contains the identity and the sum of the relation matrices is the all-ones matrix. Its matrices commute since their products are symmetric. Each relation is regular by commutation with the all-ones matrix $`J`$. A strongly regular graph is a nontrivial relation of a two-class scheme, equivalently a regular simple graph with edges and nonedges and constant common-neighbor counts on each of those two sets of distinct pairs. This includes disjoint unions of equal cliques. Latin square **type** requires order $`n^2`$, valency $`t(n-1)`$ and eigenvalues $`n-t,-t`$ on $`\mathbf1^\perp`$ for positive integers $`n,t`$.

## 1. A matrix determined by its entries on lines

Let $`A`$ be the adjacency matrix of the graph of a Latin square of order $`n\ge3`$. Each cell lies on three lines, one of each class. Lines in different classes meet once. Write $`u_L`$ for the indicator of a line and $`W`$ for the span of $`u_L-\mathbf1/n`$. The three spaces of centered functions of one coordinate are mutually orthogonal by unique intersection. Each has dimension $`n-1`$. Consequently

```math
A+3I=\sum_L u_Lu_L^{\mathsf T},\qquad
E=\frac{A+3I}{n}-\frac{3J}{n^2}
```

where $`E`$ is the orthogonal projection onto $`W`$. Indeed each class contributes $`n`$ times the projection onto functions constant on its lines, with the constants counted three times. Thus $`A`$ has valency $`3(n-1)`$ and acts by $`n-3`$ on $`W`$ and by $`-3`$ on the remaining $`(n-1)(n-2)`$ dimensions orthogonal to $`\mathbf1`$ and $`W`$. Both spaces occur. The quadratic with these two roots applied to $`A`$ is a multiple of $`J`$, giving strong regularity.

**Lemma.** Suppose $`D`$ is a real symmetric matrix with columns in $`W`$ and $`D_{xy}=0`$ whenever $`x,y`$ lie on a common line, including $`x=y`$. Then $`D=0`$.

**Proof.** Write $`d(L,y)=u_L^{\mathsf T}D e_y`$ and $`s(L,M)=u_L^{\mathsf T}D u_M`$, with $`e_y`$ a coordinate vector. Since $`(A+3I)D=nD`$,

```math
nD_{xy}=\sum_{L\ni x} d(L,y).
```

For the three lines $`R,C,S`$ through $`x`$, sum over $`y\in R`$. The left side and $`s(R,R)`$ vanish, so $`s(C,R)+s(S,R)=0`$. Cycling the three lines and using symmetry gives three pairwise sums equal to zero. Hence all three terms $`s(R,C),s(C,S),s(S,R)`$ vanish. This covers every pair of intersecting lines in distinct classes.

Fix $`L`$ and sum $`nD_{yx}=\sum_{M\ni y}d(M,x)`$ over $`x\in L`$. By symmetry, only the line $`L_y`$ through $`y`$ parallel to $`L`$ can contribute, giving

```math
n d(L,y)=\sum_{M\ni y}s(L,M)=s(L,L_y).
```

Thus $`d(L,y)`$ depends only on the unordered parallel pair, with value zero for equal lines.

Take two cells $`x=(a,b,c), y=(a,b',c')`$ in the same row with $`b\ne b'`$. The cell $`z=(a',b',c)`$ exists uniquely and $`a'\ne a`$. Write $`u,v,w`$ for the three values of $`d`$ on the row, column and symbol pairs in these triples. Applying the first identity to $`xy,yz,zx`$ gives

```math
v+w=u+w=u+v=0.
```

All three values vanish. Any two distinct parallel lines meet a common transverse line in two distinct cells, so this argument with permuted coordinates covers every parallel pair. The first identity now gives $`D=0`$. $`\square`$

For the lattice graph, the corresponding eigenspace consists of sums of centered row and column functions. Vanishing on the row and column through one cell already forces such a function to vanish everywhere, as in [1, Lemma 7.3]. For three coordinates this inference fails (Section 4). The lemma uses the constraints at all cells together.

## 2. Uniformity and strong regularity

**Theorem.** Suppose $`A`$ is a whole relation of a symmetric association scheme. Then $`E`$ is primitive in its algebra. For every other nonidentity relation $`B`$ of valency $`k`$ and every line $`L`$,

```math
B u_L=t(\mathbf1-u_L),\qquad t=\frac{k}{n-1}.
```

In particular $`t`$ is a positive integer. Thus every vertex has exactly this many neighbors in the relation on each line missing it. Every strongly regular relation is of Latin square type.

**Proof.** Let $`F`$ be any scheme algebra element with $`EF=F`$. Its entries are constant on each relation. Subtract a multiple of $`E`$ to make its diagonal zero, possible since $`E_{xx}=3(n-1)/n^2`$. The resulting matrix $`D`$ has $`AD=(n-3)D`$, and its entries on edges of $`A`$ have a common value. The diagonal of $`AD`$ is zero, so this value is zero. The lemma forces $`D=0`$. Hence the ideal generated by $`E`$ is one-dimensional, proving primitivity.

In particular $`BE=\beta E`$. Its diagonal is $`-3k/n^2`$ by disjointness, giving $`\beta=-k/(n-1)`$. Apply this to $`u_L-\mathbf1/n`$ and use regularity to obtain the formula.

If $`B`$ is strongly regular, let $`r`$ be its other restricted eigenvalue besides $`-t`$. Both occur because a scalar action on $`\mathbf1^\perp`$ would make all off-diagonal entries equal. Now $`(B+tI)(B-rI)`$ is a multiple of $`J`$. Comparing diagonal entries and row sums yields

```math
n^2(k-tr)=(k+t)(k-r).
```

Putting $`k=t(n-1)`$ and dividing by $`nt(n-1)`$ gives $`r=n-t`$. The graph $`A`$ itself has the required type by Section 1. For order two the single-square graph is complete, leaving no other relation and no strongly regular graph under the two-class definition. Order one supplies no nonidentity relation. $`\square`$

## 3. The convention with more coordinates

The following application uses established schemes. In [4, §5.4, Proposition 3] take cyclotomic index $`p+1`$ in characteristic $`p`$, so $`p\equiv-1\pmod{p+1}`$ and every fusion is a scheme. We give the details directly to make the graph identification and the obstruction explicit.

**Proposition.** For each odd prime $`p`$, put $`q=p^2`$. There is a symmetric scheme on $`q^2`$ vertices with an $`LS_{(q+1)/2}(q)`$ relation and a strongly regular relation of valency $`(p-1)(q+1)`$ outside Latin square type.

**Proof.** In $`F=\mathbb F_{q^2}`$ take a generator $`g`$ of the multiplicative group. Define relations $`A,B,C`$ by nonzero differences with exponents respectively odd, divisible by $`p+1`$, and all remaining exponents. These sets are disjoint and stable under negation since $`(q^2-1)/2`$ is divisible by $`p+1`$. Their sizes are $`(q^2-1)/2`$, $`(p-1)(q+1)`$ and $`(p-1)^2(q+1)/2`$.

View $`F`$ as a plane over $`K=\mathbb F_q`$. The nonzero vectors in each direction are a coset of $`K^\times=\langle g^{q+1}\rangle`$. Thus the odd exponents select half the directions. Take one linear functional with each selected direction as kernel. Any two of these coordinates determine a point bijectively, and agreement in one coordinate gives exactly the edges of $`A`$. Two coordinates can serve as row and column, with each remaining coordinate defining a Latin square orthogonal to all the others.

Here are details of closure. Define the norm $`N:F\to K`$ by $`N(x)=x^{q+1}`$. Put $`T(u)=u+u^p`$ on $`K`$, and $`\psi(u)=\exp(2\pi i T(u)/p)`$. Since $`N(g)`$ generates $`K^\times`$, the differences for $`B`$ are precisely those with norm in $`\mathbb F_p^\times`$. Use the characters $`\chi_b(x)=\psi(bx+(bx)^q)`$. For $`b\ne0`$ the argument maps onto $`K`$ and $`T(1)=2`$, so the character is nontrivial. Translation then forces its sum to be zero. Applying this to character quotients gives an orthogonal basis, on which each adjacency matrix acts by summing the character over its differences.

For $`b\ne0`$ exactly one direction has trivial character, namely the kernel of $`x\mapsto bx+(bx)^q`$. All other directions contribute $`-1`$ each after zero is removed. The nonzero solutions of $`z^{q-1}=-1`$ have exponents congruent to $`(q+1)/2`$ modulo $`q+1`$, hence odd. Dividing that line by $`b`$ gives the kernel. Thus $`A`$ acts by $`(q-1)/2`$ for square $`b`$ and $`-(q+1)/2`$ otherwise.

Choose $`0\ne c\in\ker T`$. Then $`c^p=-c`$, $`c^2\in\mathbb F_p^\times`$ and $`\ker T=c\mathbb F_p`$. For $`d\in K^\times`$, translating by $`b^q/d`$ gives

```math
\sum_{x\in F}\psi(dN(x))\chi_b(x)
=\psi(-N(b)/d)\left(1+(q+1)\sum_{u\in K^\times}\psi(du)\right)
=-q\,\psi(-N(b)/d),
```

since every nonzero norm has $`q+1`$ preimages. Average with $`d=ac`$ over $`a\in\mathbb F_p`$ to select $`T(cN(x))=0`$, equivalently $`N(x)\in\mathbb F_p`$. For $`b\ne0`$ the zero frequency contributes zero. Removing $`x=0`$ gives the eigenvalue of $`B`$

```math
-1-\frac qp\sum_{a\in\mathbb F_p^\times}\psi(-N(b)/(ac)).
```

Inversion permutes the nonzero scalars, so the sum is $`p-1`$ if $`T(N(b)/c)=0`$ and $`-1`$ otherwise. The zero-trace condition is equivalent to $`N(b)\in c^2\mathbb F_p=\mathbb F_p`$. Hence the eigenvalues are $`p-1-q`$ on the frequency set for $`B`$ and $`p-1`$ on the other nonzero frequencies.

It follows that $`I,A,B,C=J-I-A-B`$ are diagonal in this basis with values constant on the four frequency sets corresponding to the four difference sets. These four matrices are linearly independent by disjoint support, so they span that entire four-dimensional algebra, proving closure. Both restricted eigenvalues occur since all three nonzero difference sets are nonempty. The two restricted eigenvalues make $`B`$ strongly regular by the same quadratic argument as in Section 1. But

```math
\frac{(p-1)(q+1)}{q-1}=p-1+\frac{2}{p+1}
```

is nonintegral. For $`p=3`$ these are the odd classes together and the two separate even classes modulo four, giving $`LS_5(9)`$ and two graphs of valency 20. The interchange of the two even classes is multiplication by $`g^2`$. $`\square`$

## 4. Finite checks and limits

**Computed.** The proofs above are independent of the following tests.

- `programs/lines.py` enumerates all reduced squares (first row and column in natural order) of orders 3, 4 and 5. For each coordinate and each nonzero label take the indicator of that label minus the indicator of zero in the same coordinate. These columns form a matrix $`U`$ and a basis of $`W`$. Every symmetric matrix with columns in $`W`$ has the form $`UHU^{\mathsf T}`$ with $`H`$ symmetric, by projecting on both sides. Restriction to diagonal and edge positions had full rank modulo 101 for all 1, 4 and 56 squares respectively, with ranks 21, 45 and 78. A nonzero full minor modulo 101 certifies real full rank.
- **Control.** In the cyclic square of order five let $`g=(0,1,-1,1,-1)`$. Put $`g(i)+g(j)-g(i+j)`$ in column $`(0,0)`$ and zeros elsewhere, using indices modulo five. The column lies in $`W`$ and vanishes on all three lines through zero since $`g(-i)=-g(i)`$. The matrix has entry 3 at $`((1,1),(0,0))`$. The program confirms failure of uniqueness without symmetry. Thus checking a single column as in the lattice argument need not suffice.
- `programs/field.py` constructs fields for $`p=3,5`$ by testing powers of a polynomial residue. For each of the 81 and 625 differences respectively it counts all intermediate vertices for every product, using translation to start at zero. All products were constant on each relation. The valencies of $`B`$ were 20 and 104, with adjacent and nonadjacent common-neighbor counts $`(1,6)`$ and $`(3,20)`$ respectively.
- **Control.** For $`p=3`$ keep the three directions with exponents $`1,3,5`$ modulo ten as $`A'`$ and separate the two remaining odd directions together. The entries of $`A'B`$ on $`A'`$ took the three values 2, 5 and 8. Thus this partition fails the scheme axiom.

We did not enumerate schemes or classify individual $`m\ge4`$. The wording of [1] does not distinguish the conventions. The theorem applies to every single square. The examples rule out the unrestricted extension.

## References

1. E. R. van Dam, J. H. Koolen and Y. Xiong, [*Almost amorphic association schemes*](https://arxiv.org/pdf/2604.06538v2#page=15), arXiv:2604.06538v2, §§2.1–2.2, 4 and 7.3.
2. P. J. Cameron, [*Equitable partitions of Latin square graphs*](https://cameroncounts.wordpress.com/2018/02/06/equitable-partitions-of-latin-square-graphs/), section “Latin square graphs”.
3. H.-J. Ge and J. H. Koolen, [*On co-edge-regular graphs with 4 distinct eigenvalues*](https://arxiv.org/pdf/2503.12025#page=5), Definition 2.5.
4. E. R. van Dam and M. Muzychuk, [*Some implications on amorphic association schemes*](https://doi.org/10.1016/j.jcta.2009.03.018), J. Combin. Theory Ser. A **117** (2010), 111–127, §5.4, Proposition 3.
5. Y. Liu, [*Mixed Latin square types in association schemes*](https://doi.org/10.5281/zenodo.23256527), Theorem 1. This concerns coexistence of the two strict types. It does not force a general strongly regular relation to have one of those types.

## Changes

- 2026-12-27 (version 1). First version. Proved line uniformity for a single square and recorded the counterexamples for unrestricted arrays.
