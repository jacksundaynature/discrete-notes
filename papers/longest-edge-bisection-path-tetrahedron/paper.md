# Longest-edge bisection near the path tetrahedron: exact region and number of shapes

2027-01-02 (version 1)

> **Status.** AMR-2027-008, version 1. This report was first published on 2027-01-02 as AMR-2026-436; only its number was changed. Written by AI systems: Anthropic Claude obtained the results and wrote the proofs, the programs and this text. One review was made by a separate Anthropic Claude session ([CLA-009](../../reviews/CLA-009-claude-review-AMR-2027-008.md), a summary; Section 8); it is a system of the same family as the author, so this is not an independent check in the usual sense. **Not peer reviewed. No human has checked any proof, computation or citation.**
>
> **What is known and what is new.** That bisection of the path tetrahedron and of its affine images gives at most 36 shapes when the *marked* edges are bisected is known [M, AMP], and so is the fact that for the path tetrahedron itself the marked edges are the longest ones [AMP]. Finiteness, and the list 4, 8, 9, 13, 21, 37 of possible numbers of shapes, are known for the "nearly equilateral" family $`R_1^+`$ [TPS, PTS1]. That the orbit lengths printed in [MK] count some shapes twice, and the computed values 20 and 7 for its five families, are in [PTS2]. We found no earlier version of the following: the exact region in which longest-edge bisection is the marked bisection (Theorem 1), the formula for the number of shapes in that region (Theorem 2), a proof of finiteness for the five families of Conjecture 3.1 of [MK] in the whole conjectured ranges (Theorem 3), and the edge condition of Corollary 4, which is wider than $`R_1^+`$. Section 7 says what was searched and what could not be read.
>
> **What rests on what.** All statements have written proofs in the text. The computations of Section 6 are checks; no proof depends on them. Nothing here was formalized in a proof assistant.

## Abstract

Longest-edge bisection cuts a tetrahedron through the midpoint of its longest edge and the opposite edge, and repeats this on the pieces. We describe exactly the set of linear images of the path tetrahedron for which this process bisects the same edges as for the path tetrahedron itself. In terms of the quadratic form of the linear map it is an open convex cone given by a few linear inequalities. In this region there are at most 36 similarity classes, and the exact number is the number of orbits of the symmetry group of the form on 36 positions; it is 36, 20, 12, 8, 7 or 3. As an application we prove that the five one-parameter families in Conjecture 3.1 of Michaud and Korotov have finite orbits in the whole conjectured ranges, with 20, 20, 20, 20 and 7 similarity classes, and we give the exact intervals in which the argument works. One step further back we obtain a condition on the six edge lengths under which a tetrahedron produces at most 37 classes.

## 1. Results

**Setting.** *Longest-edge bisection* (LEB) replaces a tetrahedron $`ABCD`$ with longest edge $`AB`$ and midpoint $`M`$ of $`AB`$ by the two tetrahedra $`AMCD`$ and $`MBCD`$, and is then applied to both, and so on. Two tetrahedra are *similar* if a translation, a scaling and an element of $`O(3)`$ take one to the other; reflections are allowed, as in [MK, Definition 2.1]. The *orbit* of $`T`$ is the set of similarity classes of $`T`$ and all its descendants.

We describe lengths by a positive definite quadratic form on $`V=\mathbb R^3`$ with basis $`e_1,e_2,e_3`$,
```math
q(x)=\sum_i a_ix_i^2+2\sum_{i<{}j}b_{ij}x_ix_j,\qquad b_{ji}=b_{ij}.
```
The length of an edge is the square root of $`q`$ of its difference vector. For three vectors $`u_1,u_2,u_3`$ define tetrahedra by their vertices:
```math
\begin{aligned}
P(u)&=(0,\;u_1,\;u_1+u_2,\;u_1+u_2+u_3),\\
Q(u)&=(0,\;u_1,\;u_1+u_2,\;\tfrac12(u_1+u_2+u_3)),\\
H(u)&=(0,\;2u_1,\;u_1+u_2,\;u_1+u_2+u_3).
\end{aligned}
```
Every tetrahedron $`ABCD`$ in Euclidean space is $`H(e_1,e_2,e_3)`$ for $`e_1=\frac12(B-A)`$, $`e_2=C-\frac12(A+B)`$, $`e_3=D-C`$, with the form $`q`$ of these vectors, $`a_i=|e_i|^2`$ and $`b_{ij}=e_i\cdot e_j`$. If $`e_1,e_2,e_3`$ are orthonormal, then $`P(e)`$ is the path tetrahedron, and $`P(e),Q(e),H(e)`$ are the shapes called $`\tau^P,\tau^Q,\tau^H`$ in [MK]; they form an orbit with three elements.

A *frame* is a triple $`u=(\varepsilon_1e_{\pi(1)},\varepsilon_2e_{\pi(2)},\varepsilon_3e_{\pi(3)})`$ with signs $`\varepsilon_i`$ and a permutation $`\pi`$; there are 48 frames. The *positions* are the tetrahedra $`P(u),Q(u),H(u)`$ for all frames $`u`$, where two tetrahedra are identified if they differ by a translation, a positive scaling and possibly the map $`x\mapsto-x`$. The *marked edge* is the one from $`0`$ to $`u_1+u_2+u_3`$ in $`P(u)`$, from $`0`$ to $`u_1+u_2`$ in $`Q(u)`$, and from $`0`$ to $`2u_1`$ in $`H(u)`$.

Let $`\mathcal C`$ be the set of all $`(a,b)\in\mathbb R^6`$ with
```math
a_i>2|b_{ij}|+2|b_{ik}|\quad\text{for }\{i,j,k\}=\{1,2,3\}, \qquad\text{(1)}
```
```math
4\min(a_1,a_2,a_3)>\max_{\varepsilon}\,q(\varepsilon_1e_1+\varepsilon_2e_2+\varepsilon_3e_3), \qquad\text{(2)}
```
the maximum being over all signs. These are finitely many linear inequalities in $`(a,b)`$, so $`\mathcal C`$ is an open convex cone. By (1) its elements are strictly diagonally dominant with positive diagonal, hence positive definite. The form with $`a=(1,1,1)`$, $`b=0`$ is in $`\mathcal C`$, because $`4>3`$.

**Theorem 1.** There are 36 positions, 12 of each type, and bisecting the marked edge of a position gives two positions. For a positive definite form $`q`$ the following are equivalent:

* $`q\in\mathcal C`$;
* in all 36 positions the marked edge is the unique longest edge.

If $`q\in\mathcal C`$, then the descendants of every position under LEB are positions, all 36 positions occur among them, and there is never a tie for the longest edge. So the orbit has at most 36 elements, and it is the same for all starting positions.

In particular, every tetrahedron that is close enough to $`\tau^P`$, $`\tau^Q`$ or $`\tau^H`$ has an orbit with at most 36 elements.

Let $`W`$ be the group of the 48 linear maps that permute $`\{\pm e_1,\pm e_2,\pm e_3\}`$, and let $`K_q=\{g\in W:\ q\circ g=q\}`$. It contains $`-1`$. Put $`\overline K_q=K_q/\{\pm1\}`$.

**Theorem 2.** For $`q\in\mathcal C`$ the number of similarity classes in the orbit of a position is the number of orbits of $`K_q`$ on the 36 positions, and it equals
```math
N(q)=\frac{36+4\,i(\overline K_q)}{|\overline K_q|},
```
where $`i`$ is the number of elements of order two. Its possible values are
```math
36,\;20,\;12,\;8,\;7,\;3\qquad\text{for}\qquad |\overline K_q|=1,\;2,\;4,\;6,\;8,\;24,
```
and all of them occur in every neighbourhood of the orthonormal form. Moreover $`N(q)=36`$ if and only if

* at most one of $`b_{12},b_{13},b_{23}`$ is zero, and
* there are no $`i\ne j`$ with $`a_i=a_j`$ and $`|b_{ik}|=|b_{jk}|`$, where $`k`$ is the third index.

So 36 is the generic value: the exceptions lie in finitely many linear subspaces.

**Theorem 3.** Let $`\alpha\neq0`$, and in families 2 and 5 also $`\alpha>-\frac12`$ (for $`\alpha=-\frac12`$ these tetrahedra are degenerate). Consider the tetrahedra with vertices $`(0,0,0)`$, $`(1,0,0)`$, $`C`$, $`D`$, where $`C=(\frac12,\frac12,0)`$ and $`D=(\frac12,\frac12,\frac12)`$ except for the following change of one coordinate.

| Family of [MK, Conjecture 3.1] | Changed coordinate | Interval of the conjecture | $`q\in\mathcal C`$ exactly for | Number of classes | Printed in [MK] |
|---|---|---|---|---|---|
| 1 | $`C_1=\frac12-\alpha`$ | $`(0,\frac1{10}]`$ | $`\lvert\alpha\rvert<\frac{\sqrt2-1}4=0.1035\ldots`$ | 20 | 21 |
| 2 | $`C_2=\frac12+\alpha`$ | $`[-\frac3{50},\frac1{10}]`$ | $`-0.0669\ldots=-\frac{2-\sqrt3}4<\alpha<\frac{\sqrt2-1}4`$ | 20 | 22 to 24 |
| 3 | $`D_1=\frac12-\alpha`$ | $`(0,\frac15]`$ | $`\lvert\alpha\rvert<\frac{\sqrt2-1}2=0.2071\ldots`$ | 20 | 23, 24 or 26 |
| 4 | $`D_2=\frac12+\alpha`$ | $`[-\frac15,\frac15]`$ | $`\lvert\alpha\rvert<\frac{\sqrt2-1}2`$ | 20 | 23 to 26 |
| 5 | $`D_3=\frac12+\alpha`$ | $`[-\frac9{100},\frac15]`$ | $`-0.0917\ldots=-\bigl(\frac12-\frac1{\sqrt6}\bigr)<\alpha<\frac{\sqrt2-1}2`$ | 7 | 7 or 8 |

For all $`\alpha\neq0`$ in the interval of the fourth column the orbit is finite and has exactly the number of classes in the fifth column.

These intervals contain those of the conjecture, so the finiteness part of Conjecture 3.1 is true. The end points of the conjectured intervals, found in [MK] with steps of $`1/100`$, are the last multiples of $`1/100`$ inside ours; in families 1 and 3, where [MK] considers only $`\alpha>0`$, the other sign gives mirror images. The printed lengths are different from the numbers of classes; the reason was found by Padrón, Trujillo-Pino and Suárez [PTS2], see Section 5.

**Corollary 4.** Let $`T`$ be a tetrahedron in which two opposite edges are longer than the other four. Let $`m_1,m_2`$ be the squares of the lengths of these two, and $`o_1\le o_2\le o_3\le o_4`$ the squares of the others. If
```math
m_1+m_2<{}o_1+o_2+o_3\qquad\text{and}\qquad o_4\le2o_1,
```
then the orbit of $`T`$ under LEB is finite, and it has exactly $`1+N(q)`$ elements for a form $`q\in\mathcal C`$ given in Section 4. So their number is one of $`37,21,13,9,8,4`$.

The Sommerville tetrahedron has $`m_1=m_2=4`$ and $`o_i=3`$; so all tetrahedra near it have at most 37 classes. The family $`R_1^+`$ of [TPS, PTS1] consists of the tetrahedra with $`m_1,m_2\ge o_4`$ and $`\max(m_1,m_2)\le\frac32o_1`$. For these, finiteness and the same six numbers were proved there. If $`m_1,m_2>o_4`$ and $`\max(m_1,m_2)\le\frac32o_1`$, then $`o_1+o_2+o_3\ge3o_1\ge m_1+m_2`$, with equality only for $`m_1=m_2=\frac32o_1`$, $`o_1=o_2=o_3`$; so apart from this case and from ties with $`o_4`$ the family is contained in Corollary 4. On the other hand, in Corollary 4 the quotient of the squares of the longest and the shortest edge can be arbitrarily close to 3: for example $`m_1=2.8`$, $`m_2=1.95`$, $`o=(1,1.9,1.9,1.9)`$ is allowed.

**What already follows from the known theorem.** A tetrahedron $`H(e_1,e_2,e_3)`$ is one half of the tetrahedron with vertices $`0,2e_1,e_1+e_2\pm e_3`$. For small $`\alpha`$ the latter belongs to $`R_1^+`$. If $`a_3>a_1`$, its longest edge is $`2e_3`$, so $`H(e_1,e_2,e_3)`$ is its child, and the finiteness in Theorem 3 follows from [TPS, PTS1]. Among the multiples of $`1/100`$ in the conjectured intervals this is the case for $`\alpha\le0.04`$ in family 1, $`\alpha\ge-0.04`$ in family 2, $`|\alpha|\le0.07`$ in families 3 and 4, and $`0<\alpha\le0.04`$ in family 5. (In family 5 with $`\alpha<0`$ the longest edge is $`2e_1`$; our tetrahedron is then a descendant, but not a child, by Theorem 1.) We did not find this remark in the literature. The other values need the larger region.

## 2. Proof of Theorem 1

**Identifications.** For every frame $`u`$,
```math
\begin{aligned}
P(u)&\equiv P(-u)\equiv P(u_3,u_2,u_1),\\
Q(u)&\equiv Q(-u)\equiv Q(-u_2,-u_1,u_3),\\
H(u)&\equiv H(-u)\equiv H(-u_1,u_2,u_3).
\end{aligned} \qquad\text{(3)}
```
The first identity in each line is $`x\mapsto-x`$. For the second, $`P(-u_3,-u_2,-u_1)+(u_1+u_2+u_3)`$, $`Q(-u_2,-u_1,u_3)+(u_1+u_2)`$ and $`H(-u_1,u_2,u_3)+2u_1`$ have the same vertices as $`P(u)`$, $`Q(u)`$ and $`H(u)`$. So each position comes from at least four frames, and there are at most 12 positions of each type.

*Exactly 36.* For the orthonormal form the quotient $`q(\ell)/|\det T|^{2/3}`$, where $`\ell`$ is the longest edge of $`T`$ and $`\det T`$ the determinant of three edge vectors at a vertex, does not change under identification. It is $`3`$, $`2\cdot2^{2/3}=3.17\ldots`$ and $`4\cdot2^{-2/3}=2.51\ldots`$ for the types $`P,Q,H`$. So no position has two types. Within a type there are exactly 12 positions: the form with $`a=(20,21,23)`$, $`b_{12}=1`$, $`b_{13}=2`$, $`b_{23}=-1`$ is in $`\mathcal C`$, and only $`\pm1`$ preserve it, as the $`a_i`$ are different and no $`b_{ij}`$ is zero. If $`X(u)\equiv X(u')`$, these two are similar for this form, and Lemma 5 (a) says that $`gu`$ with $`g=\pm1`$ is one of the four frames belonging to $`X(u')`$ in (3); these four include $`-u'`$ with $`u'`$, so $`u`$ is one of them as well. (The proof of Lemma 5 (a) uses only (3) and the inequalities (5)–(7) below, not the number of positions.)

**Bisection of the marked edge.** Up to identification, the children are
```math
\begin{aligned}
P(u)&\to Q(u_1,u_2,u_3),\ Q(u_3,u_2,u_1);\\
Q(u)&\to H(u_1,u_2,u_3),\ H(u_2,-u_1,u_3);\\
H(u)&\to P(u_1,u_2,u_3),\ P(-u_1,u_2,u_3).
\end{aligned} \qquad\text{(4)}
```
Proof. Let $`s=u_1+u_2+u_3`$. The children of $`P(u)`$ are $`(0,u_1,u_1+u_2,\frac s2)=Q(u)`$ and $`(\frac s2,u_1,u_1+u_2,s)`$; the map $`x\mapsto s-x`$ takes the latter to $`(\frac s2,u_2+u_3,u_3,0)=Q(u_3,u_2,u_1)`$. The midpoint of the marked edge of $`Q(u)`$ is $`m=\frac12(u_1+u_2)`$. Twice the child $`(0,u_1,m,\frac s2)`$ is $`(0,2u_1,u_1+u_2,s)=H(u)`$. The child $`(u_1+u_2,u_1,m,\frac s2)`$, translated by $`-u_1`$ and doubled, is $`(2u_2,0,u_2-u_1,u_2-u_1+u_3)=H(u_2,-u_1,u_3)`$. The midpoint of the marked edge of $`H(u)`$ is $`u_1`$; one child is $`(0,u_1,u_1+u_2,s)=P(u)`$, and the other, $`(2u_1,u_1,u_1+u_2,s)`$, translated by $`-u_1`$, is $`(u_1,0,u_2,u_2+u_3)`$. Translated by $`-u_1`$ once more it is $`(0,-u_1,-u_1+u_2,-u_1+u_2+u_3)=P(-u_1,u_2,u_3)`$. ∎

**All positions are reached.** By (4), three steps lead from $`H(u)`$ to $`H(u')`$, where $`u'`$ arises from $`u`$ by applying, in this order, each of the following maps or not: $`(u_1,u_2,u_3)\mapsto(-u_1,u_2,u_3)`$, $`(u_1,u_2,u_3)\mapsto(u_3,u_2,u_1)`$, $`(u_1,u_2,u_3)\mapsto(u_2,-u_1,u_3)`$. These three maps generate the group of all changes of order and signs, and in a finite group every element is a product of generators without inverses. So from $`H(u)`$ every $`H(u')`$ is reached, and then by (4) every position. Every position has a descendant of type $`H`$.

**The longest edges.** Let $`q\in\mathcal C`$. We write $`\varepsilon`$&#8203;*-vector* for a vector $`\pm e_1\pm e_2\pm e_3`$. We need
```math
a_i<{}q(\pm e_j\pm e_k)\quad(j\ne k,\ i\text{ arbitrary}),\qquad\text{(5)}
```
```math
q(\pm e_j\pm e_k)<{}q(\pm e_1\pm e_2\pm e_3)\quad\text{if the signs of }e_j,e_k\text{ are the same on both sides},\qquad\text{(6)}
```
```math
q(\varepsilon)<4a_i\quad\text{for all }\varepsilon\text{-vectors }\varepsilon\text{ and all }i. \qquad\text{(7)}
```
(7) is (2), and (6) follows from (1): the difference is $`a_i\pm2b_{ij}\pm2b_{ik}>0`$ for the third index $`i`$. For (5) let first $`i=j`$: then $`q(\pm e_j\pm e_k)\ge a_j+a_k-2|b_{jk}|>a_j`$ by (1). If $`i,j,k`$ are different, choose the signs of $`e_j,e_k`$ with $`q(\pm e_j\pm e_k)=a_j+a_k+2|b_{jk}|`$ and take the mean over the sign of $`e_i`$. This gives
```math
a_i+a_j+a_k+2|b_{jk}|\le\max_\varepsilon q(\varepsilon)<4\min(a_1,a_2,a_3)\le2(a_j+a_k),
```
so $`a_i<a_j+a_k-2|b_{jk}|\le q(\pm e_j\pm e_k)`$.

The edges of the three kinds of position are, up to sign,

* $`P(u)`$: $`u_1,u_2,u_3`$; $`u_1+u_2,\ u_2+u_3`$; marked $`s`$;
* $`Q(u)`$: $`u_1,u_2`$; $`\frac12(u_1+u_2+u_3),\ \frac12(-u_1+u_2+u_3),\ \frac12(-u_1-u_2+u_3)`$; marked $`u_1+u_2`$;
* $`H(u)`$: $`u_3`$; $`u_1+u_2,\ u_2-u_1`$; $`u_1+u_2+u_3,\ -u_1+u_2+u_3`$; marked $`2u_1`$.

By (5), (6) and (7) the marked edge is longer than all others: in $`P(u)`$ by (6) and (5); in $`Q(u)`$ because $`\frac14q(\varepsilon)<a_i<q(u_1+u_2)`$; in $`H(u)`$ because $`a_i<q(\pm e_j\pm e_k)<q(\varepsilon)<4q(u_1)`$ for suitable $`\varepsilon`$.

Conversely, let $`q`$ be positive definite and let the marked edge be the unique longest edge in all positions. In $`P(u)`$ this gives $`q(s)>q(u_1+u_2)`$, that is, $`q(u_3)+2b(u_3,u_1)+2b(u_3,u_2)>0`$ for all frames, where $`b`$ is the bilinear form of $`q`$; this is (1). In $`H(u)`$ it gives $`4q(u_1)>q(u_1+u_2+u_3)`$ for all frames, which is (2).

So for $`q\in\mathcal C`$ LEB always bisects the marked edge, and the rest of Theorem 1 follows from (4). For the statement after Theorem 1 on tetrahedra near $`\tau^P,\tau^Q,\tau^H`$: such a tetrahedron is $`P(e)`$, $`Q(e)`$ or $`H(e)`$ for vectors $`e_1,e_2,e_3`$ that are, up to scaling, nearly orthonormal, and $`\mathcal C`$ is open. ∎

## 3. Proof of Theorem 2

**Lemma 5.** Let $`q\in\mathcal C`$.

(a) Let $`X\in\{P,Q,H\}`$ and let $`X(u)`$ and $`X(u')`$ be similar. Then the linear part of the similarity is, up to a positive factor, an element $`g\in K_q`$, and $`gu`$ is one of the four frames of the position $`X(u')`$ in (3).

(b) Two positions of different types are not similar.

*Proof.* A similarity is an affine bijection $`f:V\to V`$ with linear part $`g`$ and $`q(gx)=\lambda q(x)`$, $`\lambda>0`$; it satisfies $`|\det g|=\lambda^{3/2}`$.

(a) In coordinates the tetrahedra $`X(u)`$ and $`X(u')`$ have the same volume, so $`\lambda=1`$. The map $`f`$ takes the longest edge to the longest edge.

*Type P.* By (5) every edge of the form $`u_i`$ is shorter than every edge of the form $`u_j+u_k`$, for all frames at once. So $`f`$ takes the three short edges of $`P(u)`$ to the three short edges of $`P(u')`$, that is, the path $`0,u_1,u_1+u_2,s`$ to the path $`0,u_1',u_1'+u_2',s'`$, in the same or the opposite direction. In the first case $`gu=u'`$. In the second $`gu=(-u_3',-u_2',-u_1')`$.

*Type Q.* By (5) and (7) the three edges at the vertex $`\frac s2`$, with values $`\frac14q(\varepsilon)`$, are shorter than the three others. So $`f(\frac s2)=\frac{s'}2`$, and since the ends of the longest edge are preserved as a pair, $`f(u_1)=u_1'`$. If $`f(0)=0`$, then $`gu=u'`$. If $`f(0)=u_1'+u_2'`$, then $`f(u_1+u_2)=0`$, and $`gu_1=u_1'-(u_1'+u_2')=-u_2'`$, $`gu_2=0-u_1'=-u_1'`$, $`gs=s'-2(u_1'+u_2')=u_3'-u_1'-u_2'`$, so $`gu_3=u_3'`$.

*Type H.* Let $`c=u_1+u_2`$ and $`d=s`$ be the vertices not on the longest edge. Suppose $`f(c)=d'`$ and $`f(d)=c'`$. Because of $`H(u')\equiv H(-u_1',u_2',u_3')`$ we may assume $`f(0)=0`$ (this changes $`u'`$ to another frame of the same position). Then $`q(c)=q(d')`$ and $`q(d)=q(c')`$, but by (6) $`q(c)<q(d)=q(c')<q(d')=q(c)`$, a contradiction. So $`f(c)=c'`$, $`f(d)=d'`$, and $`gu_3=u_3'`$. If $`f(0)=0`$, then $`gu=u'`$. If $`f(0)=2u_1'`$, then $`gu_1=-u_1'`$ and $`g(u_1+u_2)=u_2'-u_1'`$, so $`gu=(-u_1',u_2',u_3')`$.

In all cases $`g`$ takes the frame $`u`$ to a frame, so $`g\in W`$, and $`q\circ g=q`$.

(b) Suppose that two positions of different types are similar, and let $`g`$ be the linear part of the similarity. A similarity takes the unique longest edge to the longest edge and children to children. By Theorem 1 all positions are descendants of the first one, so $`g`$ maps every position to a position. This is well defined, because a linear map commutes with scalings and with $`-1`$ and takes translates to translates; it is injective because $`g`$ is invertible. So it is a bijection of the 36 positions. By (4) the types of descendants follow in the cyclic order $`P,Q,H`$; so the bijection changes the type of all positions by the same nontrivial cyclic shift.

For a tetrahedron $`T`$ with longest edge $`\ell`$ let $`J(T)=q(\ell)/|\det T|^{2/3}`$, where $`\det T`$ is the determinant of three edge vectors at a vertex. This is invariant under similarities. Let $`\sigma=a_1+a_2+a_3`$. The determinants for $`P,Q,H`$ are $`\pm1,\pm\frac12,\pm2`$. Among the 12 positions of type $`P`$ each of the 4 pairs $`\pm\varepsilon`$ occurs 3 times as the longest edge, and the mean of $`q(\varepsilon)`$ is $`\sigma`$. Among those of type $`Q`$ each of the 6 pairs $`\pm(e_j\pm e_k)`$ occurs twice, and the mean of $`q(\pm e_j\pm e_k)`$ is $`\frac23\sigma`$. Among those of type $`H`$ each $`2e_i`$ occurs 4 times, with mean $`\frac43\sigma`$. So the means of $`J`$ over the positions of types $`P,Q,H`$ are
```math
\sigma,\qquad 2^{2/3}\cdot\tfrac23\,\sigma=1.058\ldots\sigma,\qquad 2^{-2/3}\cdot\tfrac43\,\sigma=0.839\ldots\sigma .
```
They are different, but the bijection would make them equal. ∎

**Counting.** An element $`g\in K_q`$ maps $`X(u)`$ to the similar tetrahedron $`X(gu)`$. Conversely, by Lemma 5, similar positions are in one orbit of $`K_q`$. So $`N(q)`$ is the number of orbits of $`\overline K_q\subset\overline W=W/\{\pm1\}`$ on the 36 positions.

The group $`W`$ acts simply transitively on frames. So by (3) $`\overline W`$, a group of order 24, acts transitively on the 12 positions of each type, and the stabilizer of a position has order two. Representing each class $`\pm g`$ by the one with determinant 1, we identify $`\overline W`$ with the rotation group of the cube, that is, with $`S_4`$. By (3) the stabilizer of $`P(u)`$ is generated by $`(u_1,u_2,u_3)\mapsto(-u_3,-u_2,-u_1)`$, that of $`Q(u)`$ by $`(u_1,u_2,u_3)\mapsto(u_2,u_1,-u_3)`$ (up to sign), both half-turns about an axis through the midpoints of opposite edges of the cube, and these correspond to transpositions in $`S_4`$. The stabilizer of $`H(u)`$ is generated by $`(u_1,u_2,u_3)\mapsto(u_1,-u_2,-u_3)`$ (up to sign), a half-turn about a coordinate axis, which corresponds to a product of two disjoint transpositions.

If $`G`$ acts transitively on a set with point stabilizer $`\{1,t\}`$, then $`g\ne1`$ has fixed points only if it is conjugate to $`t`$, and then it has $`|C_G(t)|/2`$ of them. In $`S_4`$ the centralizers of a transposition and of a product of two disjoint transpositions have orders 4 and 8. So a transposition fixes $`2+2+0=4`$ positions, a product of two disjoint transpositions fixes $`0+0+4=4`$, and elements of order 3 and 4 fix none. Burnside's lemma gives the formula for $`N(q)`$.

**The groups that occur.** The subgroups of $`S_4`$ up to conjugation are the trivial group, two groups of order 2, $`C_3`$, $`C_4`$, two groups of type $`C_2\times C_2`$, $`S_3`$, $`D_4`$, $`A_4`$ and $`S_4`$. We show that $`C_3,C_4,A_4`$ are not of the form $`\overline K_q`$. If $`\overline K_q`$ contains an element of order 3, then after changing signs of the basis vectors $`q`$ is invariant under the cyclic permutation of $`e_1,e_2,e_3`$, so $`a_1=a_2=a_3`$ and $`b_{12}=b_{13}=b_{23}`$, and $`\overline K_q`$ contains all permutations; this excludes $`C_3`$ and $`A_4`$ (an $`A_4`$ with transpositions generates $`S_4`$). If $`\overline K_q`$ contains an element of order 4, say $`e_1\mapsto e_2\mapsto-e_1`$, $`e_3\mapsto\pm e_3`$, then $`b=0`$ and $`a_1=a_2`$, and $`\overline K_q`$ contains a group $`D_4`$. All other subgroups $`L`$ occur: the forms invariant under $`L`$ are a linear space that contains the orthonormal form, and its generic element has as its group exactly the group of all elements fixing this space. For the trivial group, and for the groups generated by $`e_3\mapsto-e_3`$; by $`e_1\leftrightarrow e_2`$; by all sign changes; by $`e_1\leftrightarrow e_2`$ and $`e_3\mapsto-e_3`$; by all permutations; by $`e_1\leftrightarrow e_2`$ and all sign changes; and for $`W`$ itself, one sees directly that this is the group itself (always together with $`-1`$): the invariant forms are, in this order, all forms; those with $`b_{13}=b_{23}=0`$; with $`a_1=a_2,b_{13}=b_{23}`$; with $`b=0`$; with $`a_1=a_2,b_{13}=b_{23}=0`$; with $`a_1=a_2=a_3,b_{12}=b_{13}=b_{23}`$; with $`a_1=a_2,b=0`$; and the multiples of the orthonormal form. The numbers of elements of order two are $`0;1;1;3;3;3;5;9`$, and the formula gives $`36;20;20;12;12;8;7;3`$.

**The generic case.** $`\overline K_q`$ is nontrivial if and only if it contains an element of order two, since $`C_3`$ does not occur. Up to sign the elements of order two are $`e_k\mapsto-e_k`$ (with $`e_i,e_j`$ fixed), which preserves $`q`$ if and only if $`b_{ik}=b_{jk}=0`$, and $`e_i\mapsto\eta e_j,\ e_j\mapsto\eta e_i,\ e_k\mapsto e_k`$ with $`\eta=\pm1`$, which preserves $`q`$ if and only if $`a_i=a_j`$ and $`b_{ik}=\eta b_{jk}`$. This is the last statement of Theorem 2. ∎

## 4. Proof of Theorem 3 and Corollary 4

*Proof of Theorem 3.* The tetrahedra are $`H(e_1,e_2,e_3)`$ with $`e_1=(\frac12,0,0)`$, $`e_2=C-(\frac12,0,0)`$, $`e_3=D-C`$. Put $`M=\max_\varepsilon q(\varepsilon)`$. If $`b_{12}b_{13}b_{23}\ge0`$, then $`M=a_1+a_2+a_3+2(|b_{12}|+|b_{13}|+|b_{23}|)`$.

*Family 1.* $`e_2=(-\alpha,\frac12,0)`$, $`e_3=(\alpha,0,\frac12)`$, so $`a=(\frac14,\frac14+\alpha^2,\frac14+\alpha^2)`$, $`b_{12}=-\frac\alpha2`$, $`b_{13}=\frac\alpha2`$, $`b_{23}=-\alpha^2`$ and $`M=\frac34+2|\alpha|+4\alpha^2`$. Condition (2) is $`4\alpha^2+2|\alpha|<\frac14`$, that is, $`|\alpha|<\frac{\sqrt2-1}4`$. Condition (1) is $`\frac14>2|\alpha|`$ and $`\frac14+\alpha^2>|\alpha|+2\alpha^2`$, which then holds.

*Family 2.* $`e_2=(0,\frac12+\alpha,0)`$, $`e_3=(0,-\alpha,\frac12)`$, so $`a=(\frac14,(\frac12+\alpha)^2,\frac14+\alpha^2)`$, $`b_{12}=b_{13}=0`$, $`b_{23}=-\alpha(\frac12+\alpha)`$. For $`\alpha>0`$ we get $`M=\frac34+2\alpha+4\alpha^2`$ and $`\min a_i=\frac14`$, so (2) is the same inequality as in family 1. For $`\alpha<0`$ we get $`M=\frac34`$ and $`\min a_i=(\frac12+\alpha)^2`$, so (2) is $`(1+2\alpha)^2>\frac34`$, that is, $`\alpha>-\frac{2-\sqrt3}4`$. Condition (1) is $`\frac12+\alpha>2|\alpha|`$ and $`\frac14+\alpha^2>2|\alpha|(\frac12+\alpha)`$. In the interval given by (2) both hold: $`\frac12+\alpha>0.43>2|\alpha|`$, and $`2|\alpha|(\frac12+\alpha)<0.21\cdot0.61<\frac14`$.

*Families 3 and 4.* $`e_2=(0,\frac12,0)`$ and $`e_3=(-\alpha,0,\frac12)`$ or $`(0,\alpha,\frac12)`$. So $`a=(\frac14,\frac14,\frac14+\alpha^2)`$, and only one $`b_{ij}`$ is not zero, $`b_{13}=-\frac\alpha2`$ or $`b_{23}=\frac\alpha2`$. Here $`M=\frac34+\alpha^2+|\alpha|`$, and (2) is $`\alpha^2+|\alpha|<\frac14`$, that is, $`|\alpha|<\frac{\sqrt2-1}2`$. Then (1), which is $`\frac14>|\alpha|`$, holds.

*Family 5.* $`e_2=(0,\frac12,0)`$, $`e_3=(0,0,\frac12+\alpha)`$, $`b=0`$, $`a=(\frac14,\frac14,a_3)`$ with $`a_3=(\frac12+\alpha)^2`$. (1) holds, and (2) is $`1>\frac12+a_3`$ and $`4a_3>\frac12+a_3`$, that is, $`\frac16<a_3<\frac12`$. This is $`\frac1{\sqrt6}-\frac12<\alpha<\frac{\sqrt2-1}2`$.

*The numbers.* Let $`\alpha\ne0`$ be in the interval. We use the description of the elements of order two at the end of Section 3. Family 1: $`a_1\ne a_2=a_3`$, $`|b_{12}|=|b_{13}|`$, and no $`b_{ij}`$ is zero; so there is exactly one. Family 2: $`b_{12}=b_{13}=0\ne b_{23}`$, which gives one; $`a_1,a_2,a_3`$ are different, since $`(\frac12+\alpha)^2-(\frac14+\alpha^2)=\alpha`$; so there is no other. Families 3 and 4: exactly two of the $`b_{ij}`$ are zero, which gives one; $`a_1=a_2`$, but one of $`b_{13},b_{23}`$ is zero and the other is not, and $`a_3`$ is different from $`a_1,a_2`$; so there is no other. In these cases $`\overline K_q`$ has exactly one element of order two, and among the groups that occur only those of order 2 have this property; so $`N=20`$. Family 5: $`b=0`$ and $`a_1=a_2\ne a_3`$, so there are $`3+2=5`$ elements of order two, and $`N=7`$. ∎

*Proof of Corollary 4.* Let $`T=ABCD`$ with $`|AB|^2=m_1`$, $`|CD|^2=m_2`$, and first $`m_1\ge m_2`$. Let $`2e_3=B-A`$, $`2e_1=D-C`$, and let $`e_2`$ be the vector from the midpoint of $`CD`$ to the midpoint of $`AB`$. With the midpoint of $`AB`$ as origin,
```math
A=-e_3,\quad B=e_3,\quad C=-e_1-e_2,\quad D=e_1-e_2 .\qquad\text{(8)}
```
The other four edges are, up to sign, the vectors $`\varepsilon_1e_1+e_2+\varepsilon_3e_3`$. So $`\max_\varepsilon q(\varepsilon)=o_4`$, and since the mean of these four values is $`a_1+a_2+a_3`$,
```math
4a_3=m_1,\qquad4a_1=m_2,\qquad4a_2=o_1+o_2+o_3+o_4-m_1-m_2 .
```
So (2) means $`m_1,m_2>o_4`$ and $`m_1+m_2<o_1+o_2+o_3`$, which is assumed. For (1) we use that changing the sign of $`e_1`$ changes $`q(\varepsilon)`$ by $`4(\pm b_{12}\pm b_{13})`$, with independent signs; so $`4(|b_{12}|+|b_{13}|)\le o_4-o_1\le\frac12o_4`$, and $`2(|b_{12}|+|b_{13}|)\le\frac14o_4<a_1`$ by (2). The same argument works for $`a_3`$, and for $`a_2`$ with the vectors $`\varepsilon_1e_1+e_2+\varepsilon_3e_3`$ and $`-\varepsilon_1e_1+e_2-\varepsilon_3e_3`$. Hence $`q\in\mathcal C`$.

LEB bisects $`AB`$, or possibly $`CD`$ if $`m_1=m_2`$. By (8), the child with vertices $`0,B,C,D`$, translated by $`e_1+e_2`$, has the vertices $`e_1+e_2,\ e_1+e_2+e_3,\ 0,\ 2e_1`$, so it is $`H(e_1,e_2,e_3)`$; in the same way the other child is $`H(e_1,e_2,-e_3)`$. If $`CD`$ is bisected, the children are positions of type $`H`$ for the same reason, with the roles of $`e_1,e_3`$ exchanged and $`e_2`$ replaced by $`-e_2`$; this also covers the case $`m_1<m_2`$. So by Theorems 1 and 2 the orbit consists of the class of $`T`$ and $`N(q)`$ classes of positions.

It remains to show that $`T`$ is not similar to a position $`X(u)`$. Suppose it is, by a similarity from $`T`$ to $`X(u)`$ with linear part $`g`$. Since the longest edge of $`X(u)`$ is unique, $`m_1\neq m_2`$; let $`m_1>m_2`$. The children of $`T`$ are of type $`H`$, and they are similar to the children of $`X(u)`$; so by Lemma 5 (b) $`X=Q`$. The determinants of $`T`$ and $`Q(u)`$ are $`\pm4`$ and $`\pm\frac12`$, so $`|\det g|=\frac18`$ and $`\lambda=\frac14`$. Comparison of the longest edges gives $`\frac14\cdot4a_3=q(u_1+u_2)`$, which contradicts (5). ∎

## 5. Remarks

**Remark 1** (the printed orbit lengths). In [MK] a class is represented by a normal form: the longest edge is put on the segment from 0 to 1, the shortest edge adjacent to it at 0, and remaining ties are broken by an angle. [PTS2] shows that this normal form is not unique (if the shortest adjacent edge has the same length at both ends of the longest edge in one face, reflection gives a second normal form), that the perturbed Sommerville tetrahedron of [MK, Example 3.1] has 21 classes and not 25, and that the six nearly equilateral tetrahedra of [MK, Table 1] have 37 classes each, so that they are no counterexamples to the bound 37 of Adler, Trujillo-Pino, Suárez and Padrón, as Remark 3.4 of [MK] suggests. It also reports the computed values 20 and 7 for the five families. Theorem 3 proves these values. We add one observation: if every choice of the shortest adjacent edge is admitted, without the angle rule, the classes of the orbits in the five families have 21, 24, 26, 26 and 8 normal forms in total (computed at $`\alpha=\frac3{100}`$). These are exactly the largest lengths printed in [MK] for the five families. The same count gives the printed lengths 25, 13, 14 and 44 in Example 3.1 and Remark 3.3 of [MK], where the numbers of classes are 21, 12, 13 and 36. This agrees with the explanation of [PTS2]. We have not seen the program of [MK].

**Remark 2** (the boundary). If $`q`$ is positive definite and satisfies (1) and (2) with $`\ge`$ instead of $`>`$, then the marked edge is still one of the longest edges, and if it is chosen whenever there is a tie, the orbit has at most 36 elements. With another choice nothing is claimed. The regular tetrahedron with edge 1, in the form (8), has $`a=(\frac14,\frac12,\frac14)`$, $`b=0`$, which is on this boundary, as $`4a_1=1=\max_\varepsilon q(\varepsilon)`$. So with the right choices it has finitely many classes; 8 classes are known [TPS]. In [MK, Section 3.4] the orbit of the regular tetrahedron, with the choices made there, had 3793 elements after 40 steps.

**Remark 3** (outside the region). Theorem 1 says when LEB follows the marked edges. It does not say that orbits outside $`\mathcal C`$ are infinite. In families 1 and 2 at $`\alpha=\frac{11}{100}`$, just outside, we found more than 300 classes, and [MK] reports 382 for family 2 after 20 steps. That LEB can degenerate for other tetrahedra was shown in 2026 [AKS, K].

**Remark 4** (other dimensions). In dimension $`n`$ the marked bisection of the path simplex $`(0,s_1,s_2,\dots,s_n)`$, $`s_k=u_1+\dots+u_k`$, leads after $`n-1`$ steps to the simplex $`(0,s_1,\frac12s_2,\dots,\frac12s_n)`$ with the marked edge $`s_1=u_1`$. If the marked edge is the unique longest one there, then $`q(u_1+\dots+u_n)<4q(u_1)`$. Suppose this for all orders and signs of the basis vectors. The mean of $`q(\pm e_1\pm\dots\pm e_n)`$ over the signs is $`a_1+\dots+a_n`$, so $`n\min a_i\le a_1+\dots+a_n<4\min a_i`$ and $`n\le3`$. So for $`n\ge4`$ there is no form for which LEB and the marked bisection agree in all these positions, and the argument of this paper does not extend. For the orthonormal form and $`n=4`$ there is a tie.

## 6. Computations

The programs use exact rational arithmetic and only the Python standard library; `run_checks.sh` runs them in about 20 seconds.

* `programs/positions.py` generates the positions from the 48 frames (12 of each type) and checks (4) for every frame; checks on 4000 random forms, half of them in $`\mathcal C`$, that $`q\in\mathcal C`$ holds exactly when the marked edge is the unique longest edge in all positions; runs LEB for 60 random forms in $`\mathcal C`$ from random positions (36 classes each time, no tie) and for the explicit form $`a=(20,21,23)`$, $`b_{12}=1,b_{13}=2,b_{23}=-1`$ (36 classes); checks on 1500 random sets of edges that the conditions of Corollary 4 imply $`q\in\mathcal C`$, and runs LEB for 30 of them (37 classes each) and for the example after Corollary 4 (21 classes).
* `programs/symmetry.py` computes, for forms in $`\mathcal C`$ with each of the possible orders of $`\overline K_q`$ (8 forms for each order), the number of orbits of $`K_q`$ on the positions, the formula of Theorem 2, and the number of classes found by LEB; the three numbers agree.
* `programs/families.py` runs LEB for the five families at all multiples of $`\frac1{100}`$ in the conjectured intervals and near the ends of the exact intervals, both with the form $`q`$ and with the Euclidean coordinates of [MK]: 20, 20, 20, 20 and 7 classes, no ties. It also checks the ends of the intervals and the statement on $`R_1^+`$ in Section 1.
* `programs/lengths.py` is a second implementation of LEB that works with squared edge lengths only and shares no code with the others. It computes the numbers of classes and of normal forms in Remark 1.

## 7. Related work and what was searched

The bisection of marked edges goes back to [LJ, M]; the bound $`n\cdot n!\cdot2^{n-2}`$ for the number of classes, which is 36 for $`n=3`$, is in [AMP, Theorem 4.5], where it is also said that it is sharp, that it holds for affine images, and that for a special tetrahedron the marked edges are always the longest. The step from there to Theorem 1 is the question for which affine images the marked edges remain the longest ones. For nearly equilateral tetrahedra Adler stated the bound 37 in 1983; it was proved in [TPS], and the possible numbers 4, 8, 9, 13, 21, 37 were determined in [PTS1] by comparing the 37 sextuples of edges in pairs. Theorem 2 explains these numbers by the symmetry group of the form, in a larger region. The numbers in [PTS1] are larger by one because the starting tetrahedron is counted, as in Corollary 4.

Searches were made on 2027-01-02 by three sessions of the same AI system (general web search; about ten queries on longest-edge bisection with the words finite orbit, similarity classes, Michaud, Korotov, Sommerville, path and Kuhn tetrahedron, newest vertex bisection, 36, 37, and proof or comment). No proof of Conjecture 3.1 and no statement like Theorem 1 was found. A search that finds nothing does not show that nothing exists.

What was read and how: the arXiv version of [MK] (version 1, the only one) was read in the browser for the statements quoted here; of the journal version only the abstract page was read, and the conjecture may have been changed there. [PTS1], [PTS2], [TPS], [AMP], [AKS] and [K] were read through machine-made summaries of their full texts (the last part of [TPS] was not covered), so statements about them are less certain. [LJ] and [M] are cited after [AMP]. Two Zenodo records close to the subject by title could not be read: 25127646 has been removed from Zenodo, and of 22819888 (on the degeneration of LEB in dimension 3) only the title page was seen.

## 8. Review

One separate Anthropic Claude session reviewed the first draft on 2027-01-02 ([CLA-009](../../reviews/CLA-009-claude-review-AMR-2027-008.md), a summary). It had no access to the session that wrote the proofs, to our programs or to the web, and was told that the draft might be wrong. So the statements about the literature were not checked by it.

It wrote its own programs from the definitions in Section 1 and found no counterexample to Theorems 1, 2, 3 or Corollary 4: the equivalence of Theorem 1 on 6000 random forms and on 400 rays to the boundary of the region; Theorem 2 on 350 forms, with all six numbers and the criterion for 36; Theorem 3 at all multiples of 1/100 in the conjectured intervals and within $`10^{-12}`$ of both ends of ours; Corollary 4 on 260 sets of edges. It went through the proofs line by line.

It reported: a false step in the proof for family 2 at $`\alpha<-\frac12`$, and for family 5 a second interval below $`-\frac12`$ that the table did not mention (Theorem 3 now assumes $`\alpha>-\frac12`$ in these two families); a wrong sentence on the conjectured intervals; that the three types of position had not been shown to be disjoint before this was used; that the remark on the known theorem did not apply as stated to family 5 with $`\alpha<0`$; a stronger argument for Remark 4; and points of notation and wording. All of this was corrected. The corrected text was not reviewed again. No human has checked anything.

## References

* [AKS] K. A. Adiprasito, D. Kalmanovich, Y. Solomon, *Degenerating orbits of the Longest Edge Bisection process*, arXiv:2609.08846 (2026).
* [AMP] D. N. Arnold, A. Mukherjee, L. Pouly, *Locally adapted tetrahedral meshes using bisection*, SIAM J. Sci. Comput. 22 (2000), 431–448.
* [K] S. Korotov, *On degeneration of tetrahedra under longest-edge n-section refinement*, arXiv:2609.29153 (2026).
* [LJ] A. Liu, B. Joe, *On the shape of tetrahedra from bisection*, Math. Comp. 63 (1994), 141–154.
* [M] J. M. Maubach, *Local bisection refinement for n-simplicial grids generated by reflection*, SIAM J. Sci. Comput. 16 (1995), 210–227.
* [MK] J. Michaud, S. Korotov, *On the orbits of similarity classes of tetrahedra generated by the longest-edge bisection algorithm*, arXiv:2512.07315 (2025); Appl. Math. 71 (2026), 137–162.
* [PTS1] M. A. Padrón, A. Trujillo-Pino, J. P. Suárez, *Convergence of the $`R_1^+`$ tetrahedra family in iterative Longest Edge Bisection*, Math. Comput. Simulation (2025), doi:10.1016/j.matcom.2025.06.023.
* [PTS2] M. Á. Padrón, A. Trujillo-Pino, J. P. Suárez, *Non-uniqueness in the coordinate-based normalization of tetrahedral similarity classes*, arXiv:2611.12642 (2026).
* [TPS] A. Trujillo-Pino, J. P. Suárez, M. A. Padrón, *Finite number of similarity classes in Longest Edge Bisection of nearly equilateral tetrahedra*, Appl. Math. Comput. 472 (2024), 128631.
