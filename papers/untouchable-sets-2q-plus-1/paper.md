# Untouchable sets of size 2q+1 in PG(2,q) for q ≡ 1 (mod 4): partial results — a family of three half-conics, sets on three lines, and Dover's conic question

2026-12-30 (version 2).

> **Status.** AMR-2026-132. Written by an AI system (Anthropic Claude). The text reviewed in ANS-960 is an earlier draft, called "version 2" there. Theorem 6, the $`q=9`$ example and the reduction used for it come from an independent attack on the same question by another AI system, OpenAI Codex ([ANS-910](../../reviews/ANS-910-codex-attack-untouchable-2q1.md)); Claude rewrote and checked the proof of Theorem 6 and recomputed the examples and the case q = 5 with its own programs. A review by OpenAI Codex ([ANS-960](../../reviews/ANS-960-codex-review-untouchable-132.md)) found Theorems 1 to 3, Lemma 4 and Theorem 5 correct, and reproduced with its own programs the classification of the family, the four examples, the enumeration for $`q=5`$ and the conic exclusions for $`q=5,9,13`$. It found one small gap in the proof of Theorem 6, a missing injection in the comparison of $`|A|,|B|,|C|`$, and gave the repair; the statement is correct after it. Claude checked the repair and inserted it. This and the other changes made after ANS-960 (wording on what is open, Section 6) were not reviewed again. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed. Every statement is marked *proof*, *computation* or *literature*.
>
> **Lean 4 (version 2).** Lean checks Theorem 1, the equivalence between untouchability of the set of 2q + 1 points built from three half-conics and conditions (A)–(D) for prime powers q congruent to 1 modulo 4. The proof uses normalized projective representatives. The existence searches and the other theorems are outside the file. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and compared its statement with the report. See the [proof and checking instructions](lean/README.md).
>
> **Revision.** Version 2 (2026-12-30) adds the Lean proof and its checking instructions. The mathematical statements and written proofs are those of version 1.

## Abstract

A set of points in a projective plane is *untouchable* (or *without tangents*) if no line meets it in exactly one point. Héger and Nagy asked whether untouchable sets of size $`2q+1`$ exist in $`\mathrm{PG}(2,q)`$; they found examples by computer for $`q=4`$ and all $`7\le q\le16`$. Dover constructed them for even $`q\ge8`$ and for $`q\equiv3\pmod4`$, $`q\ge7`$, and wrote that the case $`q\equiv1\pmod4`$ is where he failed; he conjectured that for such $`q`$ an untouchable set of size $`2q+1`$ may not contain a conic.

We give a family $`S(c,\varepsilon)`$ of sets of size $`2q+1`$, for $`q\equiv1\pmod4`$, made of three points, half of the points of a line, and halves of three conics of one pencil. Theorem 1 states exactly when $`S(c,\varepsilon)`$ is untouchable, by four conditions on quadratic characters (proof). The conditions hold for $`q=17,29,41,49`$ (computation), so untouchable sets of size $`2q+1`$ exist in $`\mathrm{PG}(2,q)`$ for these $`q`$. These values are outside the range $`q\le16`$ of the computations of Héger and Nagy as stated in their paper. The family does not solve the general case: by the Weil bound one of the conditions fails for every $`q\ge149`$ (Theorem 2, proof), and a computation of all $`q\equiv1\pmod4`$ below $`149`$ shows that the family works exactly for $`q\in\{17,29,41,49\}`$. Sets of size $`2q+1`$ with all but at most one point on three lines are never untouchable for $`q\ge9`$ (Theorem 6, proof; from ANS-910). For $`q=5`$ a full enumeration of all $`84{,}672{,}315`$ sets of $`11`$ points confirms that none is untouchable, so existence fails at $`q=5`$. For the conic question we show by two separately written exhaustive programs (and for $`q=5,9`$ also by an integer program) that for $`q=5,9,13`$ no untouchable set of size $`2q+1`$ contains a conic (Theorem 5, computation, with a symmetry lemma that is proved). **What stays unresolved here:** the general existence question for $`q\equiv1\pmod4`$, $`q\ge9`$ (in the literature we searched we found no answer for $`q=25,37,53`$ or any $`q\ge61`$), and Dover's conjecture beyond the orders tested, that is for $`q\ge17`$. Section 5 explains why we see no route to large $`q`$ by the methods tried here.

## 1 The question

Let $`q`$ be a prime power and $`\mathrm{PG}(2,q)`$ the Desarguesian plane. A set $`S`$ of points is *untouchable* if $`|S\cap\ell|\ne1`$ for every line $`\ell`$.

Héger and Nagy [HN, Section 3.2.2] (literature): "Two particular problems are the existence of 1-avoiding sets of size 2q ±1 in PG(2, q). Exhaustive computer search shows that such sets of size 2q− 1 do not exist if q ≤ 11 is odd or q = 4, but exist in PG(2, 8) and PG(2, 16). The size 2q + 1 is not covered by Construction 3.1, but with computer we have found such examples for q = 4 and for all 7 ≤ q ≤ 16." Their Table 1 lists $`11`$ among the sizes that do not occur for $`k=1`$ and $`q=5`$; so there is no untouchable set of size $`2q+1`$ in $`\mathrm{PG}(2,5)`$ (literature, by their computation). We confirmed this by enumerating all $`\binom{31}{11}=84{,}672{,}315`$ subsets of size $`11`$ (`all5.cpp`, computation): none is untouchable; as controls, the same program finds $`3{,}565`$ untouchable sets of size $`10`$ and $`111{,}600`$ of size $`12`$.

Dover [D, Section 4] (literature): "The main place we have failed is in finding untouchable sets of size 2q + 1 in PG(2,q) for q ≡1 (mod 4); we suspect these sets exist, but do not believe that conics are involved. At the very least, we conjecture that when q≡1 (mod 4), an untouchable set of size 2q+ 1 in PG(2,q) may not contain a conic." His construction for $`q\equiv3\pmod4`$ is $`C_1\cup C_b\cup\{(0,0,1)\}`$ with $`C_k=V(xy+kz^2)`$ [D, Theorem 3.3]; for $`q\equiv1\pmod4`$ he notes that the proof "fails in the last step; there will be tangent lines through (0,0,1)".

For $`q\equiv1\pmod4`$ and $`q\le16`$, that is $`q=5,9,13`$, the answer is therefore known by computation: no for $`q=5`$, yes for $`q=9,13`$. The first $`q\equiv1\pmod4`$ left undecided by these two sources is $`17`$.

## 2 Results

Throughout, $`q\equiv1\pmod4`$, $`\chi`$ is the quadratic character of $`\mathbb F_q`$ ($`\chi(0)=0`$), $`\mathcal Q`$ and $`\mathcal N`$ are the sets of nonzero squares and of nonsquares. As $`-1\in\mathcal Q`$, for $`w\in\mathcal Q`$ the two square roots $`\pm r`$ of $`w`$ have the same character; write $`\chi_4(w)=\chi(r)`$. So $`\chi_4(w)=1`$ if and only if $`w`$ is a fourth power.

**The family.** For $`c=(c_1,c_2,c_3)`$ with distinct $`c_i\in\mathcal Q`$ and $`\varepsilon=(\varepsilon_1,\varepsilon_2,\varepsilon_3)\in\{1,-1\}^3`$ let

```math
S(c,\varepsilon)=\{(0,1,0),(1,0,0),(0,0,1)\}\ \cup\ \{(1,0,t):t\in\mathcal N\}\ \cup\ \bigcup_{i=1}^{3}\{(1,y,c_iy^2):\chi(y)=\varepsilon_i\}.
```

The last three pieces are halves of the conics $`K_{c_i}:xz=c_iy^2`$, which all pass through $`(1,0,0)`$ and $`(0,0,1)`$. The pieces are disjoint, so $`|S(c,\varepsilon)|=3+\frac{q-1}2+3\cdot\frac{q-1}2=2q+1`$.

**Theorem 1** (proof). *$`S(c,\varepsilon)`$ is untouchable if and only if the following four conditions hold.*

- *(A) $`\varepsilon`$ takes both values $`1`$ and $`-1`$.*
- *(B) For every $`z\in\mathcal Q`$ there is $`i`$ with $`\chi_4(z/c_i)=\varepsilon_i`$.*
- *(C) For every $`u\in\mathcal N`$ there is $`i`$ with $`\chi(u+c_i)=-1`$.*
- *(D) For every $`i`$ there is $`j\ne i`$ with $`c_i(c_i-c_j)\in\mathcal Q`$ and $`\chi\big((c_i+s)/c_j\big)=\varepsilon_i\varepsilon_j`$, where $`s^2=c_i(c_i-c_j)`$. (Both choices of $`s`$ give the same character.)*

**Corollary** (Theorem 1 and computation). *The conditions hold, so untouchable sets of size $`2q+1`$ exist, for*

| $`q`$ | $`c`$ | $`\varepsilon`$ | number of $`(c,\varepsilon)`$ that work, $`c_1\lt c_2\lt c_3`$ in $`\{0,\dots,q-1\}`$ |
|---:|---|---|---:|
| 17 | (1, 2, 15) | (1, −1, 1) | 16 |
| 29 | (1, 7, 16) | (1, −1, −1) | 28 |
| 41 | (1, 5, 9) | (1, −1, 1) | 40 |
| 49 | (1, 2, 6) | (1, 1, −1) | 96 |

For $`q=49`$ the field is $`\mathbb F_7[i]`$ with $`i^2=-1`$, and $`1,2,6\in\mathbb F_7`$ are squares in $`\mathbb F_{49}`$. The count in the last column is of unordered $`c`$ with its $`\varepsilon`$, in the encoding of `shape3.py` and `shape3pp.py`.

The sets for $`q=17,29,41`$ are listed point by point in `programs/examples.txt`. For each of them a separate program (`chk.py`) counts, for every line, the points on it: no line meets the set in exactly one point. The intersection numbers that occur are $`\{0,2,3,4,5,(q+3)/2\}`$; the line $`y=0`$ is the only line with $`(q+3)/2`$ points. The stabilisers in $`\mathrm{PGL}(3,q)`$ of the sets for $`q=17,29,41`$ have orders $`16,28,40`$, that is $`q-1`$ (`stab.cpp`, computation); for $`q=49`$ a separate program with its own arithmetic in $`\mathbb F_{49}`$ (`chk49.py`) builds the set and finds no tangent line. The stabilisers for $`q=17,29,41`$ contain, and by their order are equal to, the dihedral group generated by $`\mathrm{diag}(1,a,a^2)`$ with $`a`$ a generator of $`\mathcal Q`$ and by $`(x,y,z)\mapsto(z,y,x)`$, which fixes every conic $`K_c`$ and maps $`S(c,\varepsilon)`$ to itself (proof: it maps the set of the three points, and the set $`\{(1,0,t):t\in\mathcal N\}`$, to themselves, and it maps $`(1,y,c_iy^2)`$ to $`(1,ay,c_ia^2y^2)`$ and to $`(1,1/(c_iy),c_i/(c_iy)^2)`$, of the same character as $`y`$ since $`a,c_i\in\mathcal Q`$).

**Theorem 2** (proof). *If $`q\ge149`$, condition (C) fails for every choice of $`c`$. So for $`q\ge149`$ no set $`S(c,\varepsilon)`$ is untouchable.*

**Theorem 3** (Theorem 2 and computation). *For $`q\equiv1\pmod4`$, some set $`S(c,\varepsilon)`$ is untouchable if and only if $`q\in\{17,29,41,49\}`$.*

For $`q\lt149`$ this is a computation of (A)–(D) for all $`(c,\varepsilon)`$: `shape3.py` for the primes $`13\le q\le149`$ and `shape3pp.py` for $`q=9,25,49,81,121,125`$ (for $`q=5`$ there are only two nonzero squares, so the family is empty). For $`q=9,13,17,25,29`$ every parameter set was also tested by counting the lines directly, and the counts agree with (A)–(D) in all cases.

A wider search gives the same picture (computation, one program, `orbsearch.py`). Let $`D`$ be the dihedral group of order $`q-1`$ above. An integer program over all unions of $`D`$-orbits finds untouchable sets of size $`2q+1`$ for $`q=17,29,41`$, and finds none (the solver reports the problem infeasible) for $`q=13,37,53,61,73,89,97`$.

**An example for $`q=13`$** (computation). The set of the $`27`$ points $`(1,y,z)`$ with $`y,z\in\mathcal Q`$ and not both of $`y,z`$ in the group $`H=\{1,3,9\}`$ of fourth powers is untouchable (`chk.py`). Its stabiliser has order $`54`$. Such sets were known to exist for $`q=13`$ [HN]; we give this one only because it is explicit and symmetric. The count $`3\cdot((q-1)/4)^2=2q+1`$ holds only for $`q=13`$, so it is not a family.

**Lemma 4** (proof). *Let $`q`$ be odd, $`C`$ a conic and $`X`$ a set of points not on $`C`$ such that $`C\cup X`$ is untouchable. Then $`X`$ contains an exterior point of $`C`$, and the stabiliser of $`C`$ in $`\mathrm{PGL}(3,q)`$ acts transitively on the exterior points. So, up to the stabiliser of $`C`$, one may assume that $`X`$ contains any given exterior point.*

**Theorem 5** (computation, with Lemma 4). *For $`q=5,9,13`$, no untouchable set of size $`2q+1`$ in $`\mathrm{PG}(2,q)`$ contains a conic.*

For $`q=5`$ this follows already from [HN, Table 1], which has no untouchable set of size $`11`$ at all. For $`q=9`$ and $`13`$ we did not find it stated in the literature we read. For $`q=17`$ we checked only the sets with a nontrivial symmetry fixing the conic (Section 4).

**Theorem 6** (proof; from ANS-910, proof rewritten and checked here). *Let $`q\ge9`$. If $`S`$ is a set of $`2q+1`$ points of $`\mathrm{PG}(2,q)`$ and all but at most one point of $`S`$ lie on the union of three lines, then $`S`$ is not untouchable.*

The proof does not use $`q\equiv1\pmod4`$.

**Small orders.** The table collects what we found for $`q\equiv1\pmod4`$, $`q\le53`$.

| $`q`$ | untouchable set of size $`2q+1`$ | source |
|---:|---|---|
| 5 | none | [HN, Table 1]; full enumeration here (`all5.cpp`) |
| 9 | exists | [HN]; explicit example of ANS-910, checked by `chk9.py` |
| 13 | exists | [HN]; explicit example in Section 2, `chk.py` |
| 17, 29, 41, 49 | exists | Theorem 1 and the Corollary |
| 25, 37, 53 | not known to us | nothing found in the literature searched (Section 6); no example in our searches (Sections 2 and 4) |

The $`q=9`$ example of ANS-910: with $`\mathbb F_9=\mathbb F_3[u]`$, $`u^2=2`$, and $`a+bu`$ written as $`a+3b`$, take the union of the orbits of $`(1,1,1),(1,0,0),(1,1,0),(1,0,1),(1,4,1),(1,7,1)`$ under $`(X,Y,Z)\mapsto(hX,h^{-1}Y,Z)`$, $`h^4=1`$. It has $`19`$ points and line intersection numbers $`0\mapsto15`$, $`2\mapsto52`$, $`3\mapsto15`$, $`4\mapsto4`$, $`5\mapsto5`$ (`chk9.py`, computation).

ANS-910 also reports (computation by Codex, which we did not repeat for $`q=25`$) that no set invariant under the group $`G=\{(X,Y,Z)\mapsto(hX,h^{-1}Y,Z):h\in\mathcal Q\}`$ is untouchable of size $`2q+1`$ for $`q=5,13,25,37`$. Up to a permutation of the coordinates, $`G`$ is the cyclic group $`\langle\mathrm{diag}(1,a,a^2)\rangle`$, $`a`$ a generator of $`\mathcal Q`$; for $`q=37`$ our `orbsearch.py` also finds no such set (Section 4).

## 3 Proofs

**Proof of Theorem 1.** Write $`S=S(c,\varepsilon)`$. Use the affine chart $`x=1`$ with coordinates $`(y,z)`$; the line at infinity is $`x=0`$. The affine points of $`S`$ are $`O=(0,0)`$, the points $`(0,t)`$ with $`t\in\mathcal N`$, and the points $`(y,c_iy^2)`$ with $`\chi(y)=\varepsilon_i`$. The points at infinity of $`S`$ are $`Y_\infty=(0,1,0)`$, the direction of the lines $`z=\mathrm{const}`$, and $`Z_\infty=(0,0,1)`$, the direction of the lines $`y=\mathrm{const}`$. We go through all lines.

1. The line at infinity contains $`Y_\infty`$ and $`Z_\infty`$.
2. The line $`y=0`$ contains $`O`$ and $`Z_\infty`$. A line $`y=y_0`$, $`y_0\ne0`$, contains $`Z_\infty`$ and the points $`(y_0,c_iy_0^2)`$ for the $`i`$ with $`\varepsilon_i=\chi(y_0)`$, and no other point of $`S`$. So all these lines have at least two points if and only if both characters occur among the $`\varepsilon_i`$: condition (A).
3. The line $`z=0`$ contains $`O`$ and $`Y_\infty`$. A line $`z=z_0`$ with $`z_0\in\mathcal N`$ contains $`Y_\infty`$ and $`(0,z_0)`$. Let $`z_0\in\mathcal Q`$. The line contains $`Y_\infty`$, not $`(0,z_0)`$, and on $`K_{c_i}`$ the two points $`(\pm r,z_0)`$ with $`r^2=z_0/c_i`$; they are in $`S`$ if and only if $`\chi(r)=\varepsilon_i`$, that is $`\chi_4(z_0/c_i)=\varepsilon_i`$. So the line has at least two points if and only if some $`i`$ satisfies this: condition (B).
4. A line $`z=my`$, $`m\ne0`$, through $`O`$: its point at infinity $`(0,1,m)`$ is not in $`S`$, and it meets $`K_{c_i}`$ outside $`O`$ only in $`y=m/c_i`$, which has the character $`\chi(m)`$. So it has a second point if and only if some $`\varepsilon_i=\chi(m)`$, which holds by (A).
5. The remaining lines are $`z=my+b`$ with $`m,b\ne0`$. They do not pass through $`O`$, $`Y_\infty`$, $`Z_\infty`$, and their point at infinity is not in $`S`$. Such a line contains $`(0,b)`$ if and only if $`b\in\mathcal N`$, and its points on $`K_{c_i}`$ are given by the roots of $`c_iy^2-my-b=0`$; the discriminant is $`\Delta_i=m^2+4c_ib`$, the product of the roots is $`-b/c_i`$, which has the character $`\chi(b)`$, and the roots are nonzero.

   *Case $`b\in\mathcal N`$.* Then $`\Delta_i\ne0`$, since $`-4c_ib\in\mathcal N`$ is not a square. If $`\Delta_i\in\mathcal Q`$, the two roots have different characters, so exactly one of the two points is in $`S`$; if $`\Delta_i\in\mathcal N`$, none. So the line has $`1+\#\{i:\Delta_i\in\mathcal Q\}`$ points of $`S`$, and it is not a tangent if and only if some $`\Delta_i`$ is a square. Put $`u=m^2/(4b)`$. Then $`\Delta_i=4b(u+c_i)`$ and $`\chi(\Delta_i)=-\chi(u+c_i)`$. As $`(m,b)`$ runs through all pairs with $`m\ne0`$, $`b\in\mathcal N`$, $`u`$ runs through all of $`\mathcal N`$. So these lines are all right if and only if (C) holds.

   *Case $`b\in\mathcal Q`$.* Now both roots of each equation have the same character. If $`\Delta_i\ne0`$, conic $`i`$ contributes $`0`$ or $`2`$ points. If $`\Delta_i=0`$, the line is the tangent of $`K_{c_i}`$ at the point with $`y_0=m/(2c_i)`$, and it contributes $`1`$ point if $`\chi(y_0)=\varepsilon_i`$ and $`0`$ otherwise. Two of the conics are not tangent to the same line here: $`\Delta_i=\Delta_j=0`$ would give $`c_i=c_j`$. So a line of this case is a tangent of $`S`$ exactly when it is the tangent of some $`K_{c_i}`$ at a point $`(y_0,c_iy_0^2)`$ of $`S`$ and every other conic contributes $`0`$. The tangent at that point has $`m=2c_iy_0`$, $`b=-c_iy_0^2`$ (indeed $`b\in\mathcal Q`$). For $`j\ne i`$ the equation becomes $`c_jy^2-2c_iy_0y+c_iy_0^2=0`$, with the roots $`y=y_0(c_i\pm s)/c_j`$, $`s^2=c_i(c_i-c_j)`$. These are in $`\mathbb F_q`$ if and only if $`c_i(c_i-c_j)\in\mathcal Q`$ (it is not $`0`$), and then the two points are in $`S`$ if and only if $`\chi(y_0)\chi((c_i+s)/c_j)=\varepsilon_j`$, that is $`\chi((c_i+s)/c_j)=\varepsilon_i\varepsilon_j`$. The product of the two values $`(c_i\pm s)/c_j`$ is $`c_i/c_j\in\mathcal Q`$, so both have the same character. This does not depend on $`y_0`$. So all these lines are right if and only if (D) holds.

Every line occurs in exactly one of the items 1–5, which proves the theorem. $`\square`$

**Proof of Theorem 2.** Fix distinct $`c_1,c_2,c_3\in\mathcal Q`$ and let $`B`$ be the number of $`u\in\mathcal N`$ with $`\chi(u+c_i)=1`$ for $`i=1,2,3`$; we show $`B\gt0`$. Put $`a_0=0`$ and $`a_i=c_i`$; these four elements are distinct. For $`u\ne0`$,

```math
\tfrac1{16}\,(1-\chi(u))\prod_{i=1}^3(1+\chi(u+c_i))
```

is $`1`$ if $`u`$ is counted in $`B`$ and $`0`$ otherwise: if $`u=-c_i`$, then $`\chi(u)=\chi(-c_i)=1`$ and the first factor is $`0`$. At $`u=0`$ the expression is $`\frac1{16}\cdot2^3\cdot1=\frac12`$. Summing over all $`u\in\mathbb F_q`$ and expanding,

```math
B=-\tfrac12+\tfrac1{16}\sum_{T\subseteq\{0,1,2,3\}}(-1)^{[0\in T]}\sum_{u\in\mathbb F_q}\chi\Big(\prod_{t\in T}(u+a_t)\Big).
```

The term $`T=\emptyset`$ gives $`q`$. For $`|T|=1`$ the inner sum is $`0`$. For $`|T|=2`$ it is $`-1`$ (a standard evaluation, see [LN, Chapter 5]). For $`|T|=3,4`$ the polynomial has $`|T|`$ distinct roots and is not a square, so by Weil's bound (see [LN, Chapter 5]) the inner sum has absolute value at most $`(|T|-1)\sqrt q`$. There are $`6`$, $`4`$ and $`1`$ sets $`T`$ of size $`2,3,4`$. So

```math
B\ \ge\ -\tfrac12+\tfrac1{16}\big(q-6-4\cdot2\sqrt q-3\sqrt q\big)=\tfrac1{16}\big(q-11\sqrt q-14\big),
```

which is positive when $`\sqrt q\gt(11+\sqrt{177})/2=12.15\ldots`$, that is for $`q\ge148`$, in particular for all $`q\ge149`$. Every such $`u`$ violates (C). $`\square`$

**Proof of Theorem 6.** Let $`\ell_1,\ell_2,\ell_3`$ be the three lines and $`P`$ the point outside them, if there is one. Suppose that $`S`$ is untouchable.

*Concurrent lines, common point $`O`$.* If $`P`$ exists, the line $`OP`$ meets $`S`$ only in $`P`$ and possibly $`O`$, so $`O\in S`$; then each of the $`q-3\ge1`$ lines through $`O`$ other than $`\ell_1,\ell_2,\ell_3,OP`$ meets $`S`$ only in $`O`$. If there is no $`P`$, the lines through $`O`$ other than the $`\ell_i`$ force $`O\notin S`$. Take $`\ell_3`$ as the line at infinity and $`\ell_1,\ell_2`$ as $`x=0`$, $`x=1`$. The other points of $`\ell_1,\ell_2,\ell_3`$ are $`(0,a)`$, $`(1,b)`$ and the directions of slope $`c`$, with $`a,b,c\in\mathbb F_q`$. Let $`A,B,C`$ be the sets of $`a,b,c`$ whose points are not in $`S`$; then $`|A|+|B|+|C|=3q-(2q+1)=q-1`$. The line $`y=cx+a`$ meets the three lines in $`a`$, $`b=a+c`$ and $`c`$, and in no other point of $`S`$; so if two of $`a\in A`$, $`b\in B`$, $`c=b-a\in C`$ hold, the third holds too. If only one of $`A,B,C`$ is nonempty, it has $`q-1`$ elements, and the corresponding line contains exactly one point of $`S`$. Otherwise all three are nonempty: e.g. $`a\in A`$, $`b\in B`$ give $`b-a\in C`$. Then $`b\mapsto b-a`$ ($`a\in A`$ fixed) maps $`B`$ into $`C`$, $`a\mapsto b-a`$ maps $`A`$ into $`C`$, and $`c\mapsto a+c`$ maps $`C`$ into $`B`$, all injectively; so $`|B|=|C|`$ and $`|A|\le|C|`$. For fixed $`b\in B`$ the map $`c\mapsto b-c`$ also injects $`C`$ into $`A`$, by the same rule: $`b\in B`$ and $`c\in C`$ hold for the line $`y=cx+(b-c)`$, so $`b-c\in A`$ (this step was missing in the draft and is due to ANS-960). So $`|A|=|B|=|C|=s`$ with $`3s=q-1`$, and $`B-a=C`$ for every $`a\in A`$. Hence $`B+(a-a')=B`$ for $`a,a'\in A`$, and the additive stabiliser of $`B`$, a subgroup of order a power of $`p`$, has at least $`s`$ elements; as $`B`$ is a union of its cosets, its order divides $`s`$. So $`s`$ is a power of $`p`$ dividing $`q-1=3s`$, so $`s=1`$ and $`q=4`$, a contradiction.

*Triangle with vertices $`V_1,V_2,V_3`$, opposite open sides $`s_1,s_2,s_3`$ (each with $`q-1`$ points).* A line through $`V_i`$ that is not a side meets the triangle in $`V_i`$ and in one point of $`s_i`$.

No point $`P`$: if $`V_i\notin S`$, every point of $`s_i\cap S`$ is the only point of $`S`$ on its line through $`V_i`$, so $`s_i\cap S=\emptyset`$; this needs $`q-1`$ missing points, but only $`3q-(2q+1)-t=q-1-t`$ points of the open sides are missing when $`t\ge1`$ vertices are missing. So all vertices are in $`S`$, and then $`q-1\ge1`$ points of the open sides are missing; if $`h\in s_i`$ is missing, the line $`V_ih`$ meets $`S`$ only in $`V_i`$.

With $`P`$: the line $`V_iP`$ is not a side and meets $`s_i`$ in a point $`w_i`$. If $`V_i\in S`$, every non-side line through $`V_i`$ other than $`V_iP`$ needs its point of $`s_i`$, so at most one point of $`s_i`$ (namely $`w_i`$) is missing. If $`V_i\notin S`$, those lines must have their point of $`s_i`$ missing, and $`V_iP`$ needs $`w_i\in S`$; so exactly $`q-2`$ points of $`s_i`$ are missing. If $`t`$ vertices are missing, the open sides miss $`3(q-1)-(2q+1-1-(3-t))=q-t`$ points. For $`t=0`$ this is at most $`3`$, so $`q\le3`$. For $`t\ge2`$ it is at least $`2(q-2)\gt q-t`$. For $`t=1`$, say $`V_1\notin S`$: $`s_1`$ misses $`q-2`$ points, so $`s_2,s_3`$ miss one point together, say $`u\in s_2`$, and $`s_3\subseteq S`$. For each of the $`q-2`$ missing points $`w\in s_1`$, the line $`uw`$ is not a side and passes through no vertex, so it meets $`S`$ in its point of $`s_3`$ and possibly in $`P`$. These $`q-2`$ lines through $`u`$ are distinct, and at most one contains $`P`$, so at least $`q-3\ge1`$ of them are tangents. $`\square`$

**Proof of Lemma 4.** Let $`P\in C`$ and let $`t`$ be the tangent of $`C`$ at $`P`$. Since $`t\cap C=\{P\}`$ and $`t`$ is not a tangent of $`C\cup X`$, $`t`$ contains a point of $`X`$. Every point of $`t`$ other than $`P`$ lies on $`t`$ and on a second tangent of $`C`$ (for odd $`q`$ the points off $`C`$ lie on $`0`$ or $`2`$ tangents), so it is an exterior point. An exterior point determines the two points of contact of its tangents, and conversely two distinct points of $`C`$ determine the exterior point where their tangents meet. The stabiliser of $`C`$ induces $`\mathrm{PGL}(2,q)`$ on $`C`$, which is $`2`$-transitive on the $`q+1`$ points of $`C`$ (literature; see [H, Chapter 7]); so it is transitive on the exterior points. $`\square`$

In the programs, $`C`$ is $`xz=y^2`$ (all conics of $`\mathrm{PG}(2,q)`$ are projectively equivalent; literature, see [H, Chapter 7]), and the fixed exterior point is the first point found on two tangents (`ex_unt.cpp`) or $`(0,1,0)`$ (`conic_dfs2.cpp`, and `conic_milp.py` with option `fix`), which lies on the tangents $`x=0`$ and $`z=0`$.

## 4 Computations

All programs are in `programs/`. Fields: $`q`$ prime; $`\mathbb F_9=\mathbb F_3[i]`$, $`i^2=-1`$, in `ex_unt.cpp`, `conic_dfs2.cpp` and `conic_milp.py`; $`\mathbb F_{p^k}`$ from an irreducible polynomial found by trial division in `shape3pp.py`; $`\mathbb F_{49}=\mathbb F_7[i]`$ as pairs in `chk49.py`.

| claim | program 1 | program 2 | result |
|---|---|---|---|
| Theorem 1 agrees with direct counting | `shape3.py`: criterion (A)–(D) | `shape3.py brute`: counts the lines through each set | for $`q=13,17,29`$ all $`160`$, $`448`$, $`2912`$ parameter sets tested, and with `shape3pp.py` for $`q=9,25`$ all $`32`$, $`1760`$; $`0`$ disagreements |
| Corollary, $`q=17,29,41`$ | `shape3.py` | `chk.py` on `examples.txt`, and `stab.cpp` | untouchable, sizes $`35,59,83`$ |
| Theorem 3 | `shape3.py`, `shape3pp.py` (criterion; direct counts where stated) | Theorem 2 for $`q\ge149`$ | works for $`17,29,41,49`$ only |
| $`q=49`$ example | `shape3pp.py` | `chk49.py` (own field arithmetic) | untouchable; the control $`\varepsilon=(1,1,1)`$, which violates (A), has $`60`$ tangent lines |
| $`D`$-invariant sets (`data/logs/orbsearch_dihedral.log`) | `orbsearch.py` (HiGHS) | — | found for $`17,29,41`$; infeasible for $`13,37,53,61,73,89,97`$ |
| example for $`q=13`$ | `mkex.py`, `chk.py` | `stab.cpp` | untouchable, stabiliser of order $`54`$ |
| example for $`q=9`$ (ANS-910) | `chk9.py` (own $`\mathbb F_9`$ arithmetic) | ANS-910's own check | untouchable, $`19`$ points |
| no set for $`q=5`$ | `all5.cpp`: all $`\binom{31}{11}`$ subsets | [HN, Table 1]; ANS-910 (frame reduction) | none; controls: $`3{,}565`$ sets of size $`10`$, $`111{,}600`$ of size $`12`$ |
| Theorem 5 | `ex_unt.cpp`: depth-first search, one exterior point fixed (Lemma 4) | `conic_dfs2.cpp`, written separately (bitsets), same branching rule; and `conic_milp.py`, an integer program (HiGHS) | see below |

Theorem 5 in detail. `ex_unt.cpp q k` looks for $`k`$ points $`X`$ off the conic $`xz=y^2`$ with $`C\cup X`$ untouchable, with one exterior point in $`X`$ (Lemma 4); it branches on a line that meets the current set in exactly one point and has the fewest points that may still be added, over those points, and excludes each point after its branch. Results (`data/logs/ex_unt.log`): $`q=5`$: NONE for $`k=5`$; $`q=9`$: NONE for $`k=8`$ and $`k=9`$; $`q=13`$: NONE for $`k=10,11,12,13`$ ($`3{,}486{,}889{,}161`$ nodes for $`k=13`$). As controls it finds sets for $`q=7`$, $`k=7`$ and $`q=11`$, $`k=11`$ (Dover's case $`q\equiv3\pmod4`$), and for $`q=5`$, $`k=6`$ and $`q=9`$, $`k=10`$ (one point more than allowed). `conic_dfs2.cpp` was written separately, with bitsets and its own field arithmetic, and fixes the exterior point $`(0,1,0)`$; it uses the same branching rule, and for $`q=5,7,9`$ it visits exactly the same numbers of nodes as `ex_unt.cpp`, so the two implementations traverse the same search tree. Its results (`data/logs/conic_dfs2.log`) are the same as those of `ex_unt.cpp` in every case, with the same numbers of nodes; for $`q=13`$, $`k=13`$ both report NONE after $`3{,}486{,}889{,}161`$ nodes. So for $`q=13`$ the two exhaustive programs are two implementations of one method. A different method, the integer program `conic_milp.py` (one binary variable per point and per line, solved by HiGHS), shows infeasibility for $`q=5`$ and $`q=9`$ without using Lemma 4 and finds sets for the controls $`q=7`$ and $`q=11`$; for $`q=13`$ it stopped at the time limit of $`1500`$ s without a result (`data/logs/conic_milp_q13.log`), so it gives no evidence for $`q=13`$.

For $`q=17`$, `ex_unt_sym.cpp` searched exhaustively among the sets $`X`$ (with $`|X|=17`$, off $`C`$) that are invariant under a given element $`g`$ of the stabiliser $`\mathrm{PGL}(2,17)`$ of $`C`$, branching on orbits of $`\langle g\rangle`$. It was run for one element of each conjugacy class of elements of prime order: the two classes of involutions, and the classes of elements of order $`3`$ and $`17`$ (the primes dividing $`|\mathrm{PGL}(2,17)|=2^5\cdot3^2\cdot17`$; the four matrices are listed in the log). Result: NONE in all four cases (`data/logs/ex_unt_sym_q17.log`). So (computation, one program) *an untouchable set of size $`35`$ in $`\mathrm{PG}(2,17)`$ that contains a conic $`C`$ has trivial stabiliser in the stabiliser of $`C`$&#8203;*. Sets with trivial stabiliser were not searched.

**Searches that found nothing.** For $`q=37`$ and $`53`$ we found no untouchable set of size $`2q+1`$ (`data/logs/search37_53.log`). With `orbsearch.py`, unions of orbits are infeasible for $`q=37`$ under the dihedral groups $`\langle\mathrm{diag}(1,a,a^2),(x,y,z)\mapsto(z,y,x)\rangle`$ with $`a`$ of order $`18`$, $`12`$ and $`9`$, under the cyclic group with $`a`$ of order $`18`$, under a dihedral subgroup of $`\mathrm{PGL}(2,37)`$ of order $`38`$, and under the monomial groups $`\mathrm{diag}(H,H,H)\rtimes S_3`$ with $`|H|=12,9,6,3`$; for $`a`$ of order $`6`$, $`4`$, $`3`$ and the cyclic group of order $`9`$ the solver stopped at its time limit. For $`q=53`$ the group with $`a`$ of order $`26`$ gives infeasible; with $`a`$ of order $`13`$ also infeasible (717 s). A randomised search among sets invariant under one random element of $`\mathrm{PGL}(3,37)`$ of order $`2,3,4,6`$ (`untg.cpp`, 70 s each) did not get close. This says nothing about existence.

## 5 Prospects for large q, and questions

We were asked whether a route to existence for all large $`q\equiv1\pmod4`$ is in sight, for instance a probabilistic construction followed by repairs. We do not see one. The reasons, none of which is a proof:

- *Random sets are far from untouchable.* A random set of $`2q+1`$ points meets a line in about $`2`$ points on average, so a positive proportion (about $`2e^{-2}\approx0.27`$) of the $`q^2+q+1`$ lines are tangents. A repair would have to remove $`\Theta(q^2)`$ tangents while the size stays $`2q+1`$; each point lies on only $`q+1`$ lines. We know of no repair scheme that can do this.
- *Pieces governed by quadratic characters fail.* Theorem 2 is an instance of a general effect: when a set is built from a bounded number of algebraic pieces (halves of conics, cosets on lines) whose incidences with a line depend on independent quadratic characters, the untouchable condition contains a covering condition of the form "for every $`u`$ in a class, not all of a fixed number of characters take a given sign", and the Weil bound gives about $`q/2^r`$ counterexamples. ANS-910 found the same obstruction for other classes of sets invariant under the group $`G`$ of Section 2 (for $`q\ge2601`$, for the classes stated there).
- *Small examples do not share a structure.* The examples for $`q=9,13`$ have symmetry groups unlike those of the family for $`q=17,29,41,49`$, and the searches with the symmetry types that work at $`17,29,41`$ find nothing at $`37,53,\dots,97`$ (Section 4).

So we report partial results. Questions:

1. Do untouchable sets of size $`2q+1`$ exist in $`\mathrm{PG}(2,q)`$ for every $`q\equiv1\pmod4`$, $`q\ge9`$? Known for $`q=9,13`$ [HN] and $`q=17,29,41,49`$ (here); it fails for $`q=5`$. For $`q=25,37,53`$ and all $`q\ge61`$ we found no answer in the literature searched (Section 6).
2. Dover's conjecture: for $`q\equiv1\pmod4`$, does no such set contain a conic? The computation of Theorem 5 confirms it for $`q=5,9,13`$ only; for $`q\ge17`$ we found no answer in the literature searched.
3. A construction for all large $`q`$ probably needs pieces whose characters on a line are dependent, for example pieces of higher-degree curves, or a structure not described by characters at all.

## 6 Related work and search

The untouchable sets of size $`2q`$ and of every size from $`2q+2`$ to $`q^2+q+1`$ exist for $`q\ge4`$ [HN]; size $`2q-1`$ for odd $`q`$ is described as open in [D] and does not exist for odd $`q\le11`$ by the computation in [HN]. Blokhuis, Seress and Wilbrink proved the lower bound $`q+\frac14\sqrt{2q}+2`$ for odd $`q`$ and gave examples of size $`2q-2`$ for odd $`q\ge7`$ (as quoted in [D]). Van de Voorde's conjecture on a conic together with $`(q+1)/2`$ exterior points, which concerns smaller sets, was proved in a Zenodo record (doi:10.5281/zenodo.23670082); it is a different question.

Search on 2026-12-26: DataCite (title and description: "untouchable sets", "without tangents", "sets without tangents", "tangent-free"), Semantic Scholar (papers citing [D]: none listed; for [HN] the service refused our requests because of its rate limit; ANS-960 later retrieved six records and found no answer to the question in the passages it checked), GitHub issues and pull requests of the-omega-institute/trureturing and lefttosolve2/open-math-agents, code search of aadrianvv/kiwi-math-slopdrop, and the text of shallow copies of Okidoki9903/unsolved-science (commit a1af445, 2026-12-23) and NOELOO6/unsolved-science-solutions (commit 9c3db24, 2026-12-04), searched for "untouchable", "without tangents", "tangent-free", "k-avoiding", "semioval", "blocking set" and the arXiv numbers of [D] and [HN]. Crossref (journal versions of [D] and [HN]; [D] has 0 citations recorded there). We found nothing on untouchable sets of size $`2q+1`$ for $`q\equiv1\pmod4`$ beyond [D] and [HN]. ANS-910 reports a separate search (OpenAlex: 0 citations of the journal version of [D]) with the same outcome, and so does ANS-960, which lists the searches that failed or stayed incomplete. This search was limited, and we do not claim that the results are new.

## References

- [D] J. M. Dover, *Untouchable sets of size 2q ± 1 in PG(2,q)*, arXiv:2505.08551v1 (2025); J. Combin. Des. 34 (2026), 228–231, doi:10.1002/jcd.70007 (journal data from Crossref; we read only the arXiv version).
- [HN] T. Héger, Z. L. Nagy, *Avoiding secants of given size in finite projective planes*, arXiv:2409.14213v1 (2024); J. Combin. Des. 33 (2025), 83–93, doi:10.1002/jcd.21968 (Crossref gives the online date 2024-12-30; we read only the arXiv version).
- [ANS-910] OpenAI Codex, independent attack on the same question, 2026-12-26 (unreviewed report; [copy](../../reviews/ANS-910-codex-attack-untouchable-2q1.md)).
- [ANS-960] OpenAI Codex, review of a draft of this report, 2026-12-26 ([copy](../../reviews/ANS-960-codex-review-untouchable-132.md)).
- [H] J. W. P. Hirschfeld, *Projective geometries over finite fields*, 2nd ed., Oxford University Press, 1998.
- [LN] R. Lidl, H. Niederreiter, *Finite fields*, 2nd ed., Cambridge University Press, 1997.
