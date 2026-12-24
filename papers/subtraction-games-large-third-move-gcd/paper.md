# Subtraction games {a, b, c} with large c: when the least period is a greatest common divisor

2026-12-25 (version 1)
Rendering note: all formulas are displayed correctly only in the [version on the site](https://jacksundaynature.github.io/discrete/papers/subtraction-games-large-third-move-gcd/).
> **Status.** AMR-2026-063. Written by an AI system (Anthropic Claude). Another AI system (OpenAI Codex) reviewed an earlier form of this text in report ANS-631, and notes in Japanese, which are not published here, in reports ANS-618, ANS-621, ANS-625 and ANS-634. ANS-631 found the proofs correct and asked for one correction, outside of the proofs, which is made here. Theorem 1.4 and Corollary 1.5 were added later. Their proofs were reviewed in ANS-634 and found correct, but in the Japanese note, not in this English form; see Section 11. Nothing here is checked in Lean. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed.

## Abstract

This text continues AMR-2026-061. In the subtraction game with the moves $`a\lt b\lt c`$ let $`p`$ be the least eventual period of the Grundy values. Ward conjectured for $`c\ne a+b`$ that $`p`$ divides at least one of the sums $`a+b`$, $`a+c`$, $`b+c`$ and that $`p`$ is the greatest common divisor of those sums that it divides. The first statement was proved in AMR-2026-061 for all $`c`$ that are large enough, depending on $`a`$ and $`b`$. Here we prove a part of the second one. Let $`b\ge3a`$ and let $`c`$ be large enough. If $`p`$ divides at least two of the three sums, then it is the greatest common divisor of those that it divides. For $`b\lt3a`$ we prove this if the residue $`r`$ of $`c`$ modulo $`a+b`$ satisfies $`\delta\le r\le a+b-\delta`$, where $`\delta`$ is the distance from $`b`$ to the nearest odd multiple of $`a`$, and in a few other cases. If $`\delta\le5`$ and $`b\ge3a`$, then we prove the second statement in full for large $`c`$. In general two cases remain open. First, for $`b\lt3a`$ and the remaining residues, all of which satisfy $`r\lt\delta`$ or $`r\gt a+b-\delta`$, we prove this only under a condition that we cannot verify in general. Second, $`p`$ could be a proper divisor of $`a+b`$ that divides neither $`a+c`$ nor $`b+c`$; we exclude this only under conditions, for example if a certain cyclic word of signs, which belongs to the final state of the game, is not a power of a shorter word. So the second statement is not proved in general, even for large $`c`$. The main tool is a picture in the plane, in which the number of components of a set does not grow from one interval of length $`c`$ to the next.

## 1 Results

Let $`1\le a\lt b\lt c`$ be integers and let $`p`$ be the least eventual period of the Grundy sequence $`g(n)=\mathop{\mathrm{mex}}\nolimits\lbrace g(n-a),g(n-b),g(n-c)\rbrace`$, where terms with a negative argument are left out. Let $`h=a+b`$ and

```math
\delta=|(b\bmod2a)-a| .
```

We write [I] for AMR-2026-061, and for example [I, 3.2] for Lemma 3.2 there. By the *gcd statement* we mean that $`p`$ is the greatest common divisor of those of the sums $`a+b`$, $`a+c`$, $`b+c`$ that it divides.

By [I, Theorem A], for large $`c`$ in a fixed residue class modulo $`h`$ either $`p=a+c`$, or $`p=b+c`$, or $`p`$ divides $`a+b`$. In the first two cases the gcd statement holds. So let $`p`$ divide $`a+b`$. **The gcd statement is not proved here in full. It remains open, for large $`c`$, in the following two cases:**

- **$`p`$ divides $`a+b`$ and no other sum.** Then the gcd statement says $`p=a+b`$. We prove this only under conditions: Theorems 1.3 and 1.4, Corollary 1.5, and Section 6 of [I].
- **$`p`$ divides $`a+b`$ and another sum, $`b\lt3a`$, and the residue $`r`$ of $`c`$ modulo $`h`$ is close to $`0`$, that is $`r\lt\delta`$ or $`r\gt h-\delta`$.** Here we prove the gcd statement only for some $`r`$ (Theorem 1.1) or under the condition $`(\ast)`$ below (Theorem 1.2).

By computation we found no exception in either case. Section 8 says more about what remains.

**Theorem 1.1.** *Let $`1\le a\lt b`$ and $`0\le r\lt h`$, and suppose that one of the following holds:*

1. *$`b\ge3a`$;*
2. *$`\delta\le r\le h-\delta`$;*
3. *$`2a\lt b\lt3a`$ and $`r\le b-2a`$;*
4. *$`r=0`$.*

*Then for all large enough $`c\equiv r\pmod h`$: if $`p`$ divides at least two of the sums $`a+b`$, $`a+c`$, $`b+c`$, then the gcd statement holds.*

So, under the conditions of 1.1, only the first of the two open cases remains: the gcd statement can fail only if $`p`$ is a proper divisor of $`a+b`$ that divides neither $`a+c`$ nor $`b+c`$.

*Example.* For $`\lbrace7,26,1984\rbrace`$ we have $`p=11`$. It divides $`a+b=33`$ and $`a+c=1991`$, but not $`b+c=2010`$, and $`\gcd(33,1991)=11`$. Here $`h=33`$, $`\delta=5`$ and $`r=4`$, so the first condition holds and the second one does not.

**What we use from [I].** Let $`\gcd(a,b,r)=1`$. There is a sequence $`Y_0,Y_1,\dots`$ of subsets of $`\mathbb Z/h`$, which depends only on $`a,b,r`$. For large $`c\equiv r`$, $`Y_t`$ is the set of the residues of the $`n\in[(t+1)c-h,(t+1)c)`$ with $`g(n)=0`$. We write $`x\oplus j=x+ja`$ and $`x\ominus j=x-ja`$; note $`x\ominus1=x+b`$. A *kink* of a set $`Y`$ is an $`x`$ with $`x\notin Y`$ and $`x\oplus1\notin Y`$, and $`K_t`$ is the set of the kinks of $`Y_t`$. The set $`K_0`$ consists of $`\delta`$ consecutive residues. For $`x\in K_t`$ exactly one of $`x+r`$, $`x+r\oplus1`$ is in $`Y_{t+1}`$; the *sign* $`s_t(x)`$ is $`+1`$ if it is $`x+r`$, and $`-1`$ otherwise. A kink $`x`$ of $`K_t`$ is an *overlap* if $`x+r\in K_t`$. It is *isolated* if $`x\oplus1`$ and $`x\ominus1`$ are not in $`K_t`$.

*The case (H)* is that $`Y_{t+1}=Y_t`$ from some $`t`$ on. We then write $`Y`$ for the final row, $`K`$ for the set of its kinks, and $`s(x)`$ for the signs. For large $`c\equiv r`$, $`p=a+c`$ or $`p=b+c`$ if (H) does not hold, and otherwise $`p=q`$, where $`q`$ is the least $`q\ge1`$ with $`Y+q=Y`$. The row $`Y`$ is *uniform of sign $`s`$&#8203;* if $`K\ne\emptyset`$ and all signs are $`s`$, and *mixed* if both signs occur. For $`K=\emptyset`$ the gcd statement holds [I, 6.3]. If $`Y`$ is mixed, then $`q`$ divides neither $`a+c`$ nor $`b+c`$, and the gcd statement is equivalent to $`q=h`$; if $`Y`$ is uniform of sign $`s`$, it is equivalent to $`q=\gcd(h,r+sa)`$ [I, 6.2].

We say that $`x\in K_t`$ is of *type X* in the lap $`t`$ if $`x`$, $`x+r`$ and $`x+r\oplus1`$ are all in $`K_t`$. Consider the condition

> $`(\ast)`$ If $`x`$ and $`x+1`$ are both of type X in a lap $`t`$, then $`s_t(x)=s_t(x+1)`$.

**Theorem 1.2.** *Let $`\gcd(a,b,r)=1`$ and suppose that $`(\ast)`$ holds in all laps. Suppose that (H) holds and that $`Y`$ is uniform of sign $`s`$. Then $`q=\gcd(h,r+sa)`$, and the gcd statement holds for all large $`c\equiv r\pmod h`$.*

**Theorem 1.3.** *Let $`\gcd(a,b,r)=1`$, $`\delta\ge1`$ and $`\delta\le r\le h-\delta`$. Suppose that (H) holds and that $`|K|=\delta`$, that is, no kink ever vanishes. If $`Y`$ is mixed, then $`q=h`$. So the gcd statement holds for all large $`c\equiv r\pmod h`$, for mixed and for uniform $`Y`$.*

For the next theorem let (H) hold with $`K\ne\emptyset`$. The map $`\varphi(x)=x+r\oplus s(x)`$ takes each kink of $`Y`$ to its image, which is a kink of the same row, and it is a permutation of $`K`$ [I, 3.5]. For a cycle of $`\varphi`$ with $`\ell`$ elements we read the signs along the cycle and get a cyclic word $`w`$ of the length $`\ell`$. There is a largest $`k\ge1`$ with $`w=v^k`$ for a word $`v`$. We call $`w`$ *primitive* if $`k=1`$.

**Theorem 1.4.** *Let $`\gcd(a,b,r)=1`$, let $`(\ast)`$ hold in all laps, and let (H) hold with $`K\ne\emptyset`$. Then for each cycle of $`\varphi`$ the number $`h/q`$ divides $`k`$. In particular it divides the number of the signs $`+1`$ and the number of the signs $`-1`$ in the cycle.*

*Let $`Y`$ also be mixed. If the word of one cycle is primitive, then $`q=h`$, and the gcd statement holds for all large $`c\equiv r\pmod h`$. This is so if in one cycle the numbers of the two signs are coprime, and if $`|K|\le3`$.*

**Corollary 1.5.** *Let $`1\le a\lt b`$ and $`\delta\le5`$. If $`b\ge3a`$, then the gcd statement holds for all large enough $`c`$. If $`b\lt3a`$, it holds for all large enough $`c`$ whose residue $`r`$ modulo $`h`$ satisfies $`\delta\le r\le h-\delta`$.*

By [I, 6.4(d)] $`h/q`$ divides the numbers of the two signs in the whole row. Theorem 1.4 is stronger, as it is about each single cycle, but it needs $`(\ast)`$. Theorems 1.3 and 1.4 do not contain each other: 1.3 needs no knowledge of the final row.

*Proof of 1.1 from 1.2 and Lemma 5.1.* Lemma 5.1 says that each of the four conditions implies $`(\ast)`$, if $`\gcd(a,b,r)=1`$. Let $`e=\gcd(a,b,r)=\gcd(a,b,c)`$. If we divide $`a,b,c,r`$ by $`e`$, then $`h`$, $`\delta`$, $`p`$ and the three sums are divided by $`e`$, too, and the four conditions remain true. So let $`e=1`$. If (H) does not hold, then $`p`$ is $`a+c`$ or $`b+c`$, and for $`c\gt h`$ it divides no other one of the three sums. In the case (H) $`p`$ divides $`a+b`$. If $`K=\emptyset`$, the gcd statement holds. If $`Y`$ is mixed, $`p`$ divides no other sum. If $`Y`$ is uniform, 1.2 applies. $`\square`$

In these terms, after the cases that are covered here and in [I], the remaining questions concern mixed rows, and uniform rows for which $`(\ast)`$ is not known. As in [I], we do not say how large $`c`$ must be.

**The idea.** We compare $`Y_t`$ with $`Y_t-1`$, the same row moved by one residue. The places where they differ form a set $`D_t`$. In a suitable plane picture $`D_0`$ is connected, and the number of components does not grow. So $`D_t`$ is connected in the end. If all signs are equal, the final row has the period $`e=\gcd(h,r+sa)`$, and modulo $`e`$ the picture collapses to a circle, in which a connected set is an arc. An arc has no symmetry, and this gives $`q=e`$. If both signs occur, then the kinks form curves in the plane, which do not cross, and each component lies between two of them. A symmetry of the row that moves a component to itself also preserves such a curve, and so it is a symmetry of the word of signs along the curve. This gives Theorem 1.4.

## 2 One lap

Let $`F_t=Y_t+r`$. In this section and the next one $`\gcd(a,b,r)=1`$ and $`t`$ is fixed. We write $`Y=Y_t`$, $`Y'=Y_{t+1}`$, $`K=K_t`$, and $`v=x+r`$.

**Lemma 2.1.**

1. *If $`x\in K`$ is not an overlap, then $`Y'`$ and $`Y`$ agree at $`v`$ and at $`v\oplus1`$.*
2. *If $`x\notin K`$ and $`x\ominus1\notin K`$, then $`v\in Y'`$ if and only if $`x\notin Y`$.*
3. *If $`x,x\oplus1\in K`$, then $`v,v\oplus2\in Y'`$ and $`v\oplus1\notin Y'`$.*
4. *If $`x\ominus1,x\in K`$, then $`x+r\notin K`$ and $`x-r\notin K`$.*
5. *If $`x`$ is an overlap of sign $`-1`$, then $`x`$ is isolated and $`v\oplus1\in K`$.*

*Proof.* (1) is [I, 3.2(a),(b)], and (3) is [I, 3.4(a)].

(2) If $`x\in Y`$, then $`v\in F_t`$, so $`v\notin Y'`$ [I, 2.2(3)]. If $`x\notin Y`$, then $`x\oplus1`$ and $`x\ominus1`$ are in $`Y`$, because $`x`$ and $`x\ominus1`$ are not kinks. So $`v\oplus1,v\ominus1\in F_t`$ are not in $`Y'`$, and $`v\notin F_t`$. Then $`v\in Y'`$ by [I, 2.2(3)].

(4) By [I, 3.1(a)] $`t\ge1`$, and by [I, 3.1(c)] $`x\in F_{t-1}`$. So $`x`$ is the image of a kink of the sign $`-1`$ [I, 3.2(c)]. If $`x+r`$ or $`x-r`$ were in $`K`$, then $`x`$ would be one of the two kinks of an overlap. By [I, 3.3] both of them are images of kinks with equal signs, which form an overlap and survive, and by [I, 3.4] this sign is $`+1`$. Contradiction.

(5) By [I, 3.4(b)] $`x`$ or $`v`$ is not isolated. If $`x\oplus1\in K`$, then $`x`$ has the sign $`+1`$ by [I, 3.4(a)]. And $`x\ominus1\in K`$ is impossible by (4), as $`x+r\in K`$. So $`x`$ is isolated and $`v`$ is not. If $`v\ominus1\in K`$, then $`v-r\notin K`$ by (4), but $`v-r=x`$. So $`v\oplus1\in K`$. $`\square`$

By (5), an overlap of sign $`-1`$ is of type X.

## 3 The picture in the plane

**Two fields.** We fix a residue $`x_0`$ and assign to $`(n,j)\in\mathbb Z^2`$ the residue $`x_0+nr+ja`$. As $`\gcd(a,b,r)=1`$, each residue occurs. We call $`n`$ the *line* of the point. The point is *even* or *odd* as $`n+j`$ is. For the row $`Y`$ let

```math
S(n,j)=\begin{cases}1_Y(x_0+nr+ja)&\text{if }n+j\text{ is even,}\\1-1_Y(x_0+nr+ja)&\text{if }n+j\text{ is odd.}\end{cases}
```

Let $`S'`$ be the field of $`Y'`$. The edge between $`(n,j)`$ and $`(n,j+1)`$ is a *wall* of $`S`$ if $`S(n,j)\ne S(n,j+1)`$. This means that both residues are in $`Y`$ or both are not. As $`Y`$ is independent, it means that the first one is a kink. So:

> At a wall the even point has the value $`0`$ and the odd point the value $`1`$.

Lemma 2.1 says, with "the edge $`j`$ of the line $`n`$" for the edge between $`(n,j)`$ and $`(n,j+1)`$:

- **(W0)** If no wall of the line $`n-1`$ ends at $`(n-1,j)`$, then $`S'(n,j)=S(n-1,j)`$.
- **(W1)** If the edge $`j`$ is a wall in the line $`n-1`$ and not in the line $`n`$, then $`S'(n,j)=S'(n,j+1)=S(n,j)=S(n,j+1)`$.
- **(W2)** Let the edge $`j`$ be a wall in both lines $`n-1`$ and $`n`$. This is an overlap. Then $`S(n,j)=S(n-1,j+1)`$ and $`S(n,j+1)=S(n-1,j)`$. For the sign $`+1`$ we have $`S'(n,j)=S'(n,j+1)=S(n-1,j)`$, and we call the overlap *ordinary*. For the sign $`-1`$ we have $`S'(n,j)=S'(n,j+1)=S(n-1,j+1)`$, and we call it *exceptional*. In this case the edge $`j+1`$ is a wall of the line $`n`$, too.
- **(W3)** If the edges $`j`$ and $`j+1`$ are walls of the line $`n`$, then $`S'(n+1,j)=S'(n+1,j+1)=S'(n+1,j+2)=S(n,j)`$.
- **(W4)** Always $`S'(n,j)\in\lbrace S(n-1,j),S(n,j)\rbrace`$.
- **(W5)** If the edge $`j`$ is a wall in the line $`n-1`$, then $`S'(n,j)=S'(n,j+1)`$.

Here (W0) is 2.1(2), (W1) is 2.1(1), (W3) is 2.1(3), and (W2) follows from the definition of the sign and 2.1(5). (W5) says that exactly one of $`x+r`$ and $`x+r\oplus1`$ is in $`Y'`$ for a kink $`x`$ of $`Y`$. (W4) follows from (W0) to (W2): if walls end at $`(n-1,j)`$ on both sides, the second one is not an overlap by 2.1(4), so that (W1) holds for it.

Let $`R`$ and $`R'`$ be the fields that belong in the same way to the rows $`Y-1`$ and $`Y'-1`$. The rules hold for them, too, and a kink $`x-1`$ of $`Y-1`$ has the same sign as the kink $`x`$ of $`Y`$. Let

```math
P=\lbrace S=1,R=0\rbrace,\qquad M=\lbrace S=0,R=1\rbrace,
```

and $`P'`$, $`M'`$ in the same way for $`S'`$, $`R'`$. The union $`P\cup M`$ consists of the points whose residue is in

```math
D(Y)=\lbrace x:1_Y(x+1)\ne1_Y(x)\rbrace .
```

**The graph.** On $`P`$ we join each point $`(n,j)`$ to its four neighbours $`(n,j\pm1)`$, $`(n\pm1,j)`$ and to the two points $`(n+1,j+1)`$ and $`(n-1,j-1)`$, as far as they are in $`P`$. We do the same on $`M`$. Points of $`P`$ and $`M`$ are never neighbours in a line: between them there would be a wall of $`S`$, in which the point of $`P`$ is odd, and a wall of $`R`$, in which it is even.

Let $`\Lambda=\lbrace(n,j):nr+ja\equiv0\pmod h\rbrace`$. A translation by an element of $`\Lambda`$ preserves $`S`$ and $`R`$ if the element is even; if it is odd, it replaces them by $`1-S`$ and $`1-R`$, and so exchanges $`P`$ and $`M`$. In both cases it maps components of $`P\cup M`$ to components. Let $`\nu(Y)`$ be the number of the orbits of $`\Lambda`$ on the set of components. In terms of residues, it is the number of components of the graph on $`D(Y)`$ with the edges $`x,x+a`$; $`x,x+r`$ if $`1_Y(x)\ne1_Y(x+r)`$; and $`x,x+r+a`$ if $`1_Y(x)=1_Y(x+r+a)`$.

**Theorem 3.1.** *If $`(\ast)`$ holds in the lap $`t`$, then $`\nu(Y_{t+1})\le\nu(Y_t)`$.*

*Proof.* Two symmetries shorten the proof. If we exchange $`S`$ and $`R`$, then $`P`$ and $`M`$ are exchanged. If we replace $`S`$ by $`1-R`$ and $`R`$ by $`1-S`$ and exchange even and odd, then $`P`$, the graph and all rules remain the same; we call this *duality*. By the first symmetry we only have to consider $`P`$.

An *arc* is a maximal set of successive points of $`P`$ in a line. It may be the whole line. It is never a half-line, because each line is periodic. We need four facts.

- **(V)** If $`(n-1,j),(n,j)\in P`$, then $`(n,j)\in P'`$. This is (W4).
- **(I)** If $`(n,j-1),(n,j),(n,j+1)\in P`$, then $`(n+1,j)\in P'`$. This is (W0).
- **(V′)** If $`(n-1,j),(n,j),(n,j\pm1)\in P`$, then $`(n,j\pm1)\in P'`$, with the same sign in both places. If $`S(n-1,j\pm1)=1`$, then $`S'(n,j\pm1)=1`$ by (W4). Otherwise the edge between $`j`$ and $`j\pm1`$ is a wall in the line $`n-1`$ and not in the line $`n`$, and $`S'(n,j\pm1)=1`$ by (W1). For $`R`$ the proof is the same.
- **(A)** At an end of an arc there is a wall of exactly one of $`S`$ and $`R`$, because the next point is not in $`P\cup M`$. If it is a wall of $`S`$, the end point is odd; if it is a wall of $`R`$, it is even. So the two ends of an arc with one point are of the same kind. Moreover, a point of $`P`$ is odd if a wall of $`S`$ ends at it, on either side, and even if a wall of $`R`$ does. So no wall of the other field ends at an end point.

For an arc $`J`$ of the line $`n`$ let

```math
T_1(J)=\lbrace(n+1,i)\in P':(n,i)\in J\rbrace,\qquad T_2(J)=\lbrace(n,i)\in J:(n-1,i)\in P\rbrace,
```

and $`T(J)=T_1(J)\cup T_2(J)`$. By (V), $`T_2(J)\subset P'`$.

**Step 1.** *(a) $`T(J)`$ lies in one component of $`P'`$. (b) If $`(n,j)`$ is the left end of $`J`$ and $`(n,j)\in P'`$, and if $`T(J)\ne\emptyset`$, then $`(n,j)`$ is in the same component.*

(a) For $`|J|=1`$ this is clear. Let $`|J|=2`$. If $`T_2(J)\ne\emptyset`$, then both points of $`J`$ are in $`P'`$ by (V) and (V′), and each point of $`T_1(J)`$ is above one of them. If $`T_2(J)=\emptyset`$, the points of $`T_1(J)`$ are neighbours. Let $`|J|\ge3`$ or let $`J`$ be a whole line. By (I), $`T_1(J)`$ contains all points above inner points of $`J`$, so it is a set of successive points. A point of $`T_2(J)`$ that is an inner point of $`J`$ is below one of them. If it is an end point, the next point of $`J`$ is in $`P'`$ by (V′), and it is an inner point.

(b) For $`|J|=1`$, a point of $`T_1(J)`$ is above $`(n,j)`$. For $`|J|=2`$, $`T_1(J)`$ contains $`(n+1,j)`$ or $`(n+1,j+1)`$, which are both joined to $`(n,j)`$, or $`T_2(J)\ne\emptyset`$, and then $`(n,j)`$ is in $`T_2(J)`$ or beside a point of it. For $`|J|\ge3`$, $`(n+1,j+1)\in T_1(J)`$ by (I). $`\square`$

**Step 2.** *Let $`C`$ be a component of $`P`$. We consider the edges that join different arcs of $`C`$.*

*Vertical edges.* If $`(n-1,j),(n,j)\in P`$ are in the arcs $`I`$ and $`J`$, then $`(n,j)`$ is in $`T_1(I)`$ and in $`T_2(J)`$.

*Diagonal edges.* Let $`(n,j)`$ and $`(n+1,j+1)`$ be in $`P`$. If $`(n,j+1)`$ or $`(n+1,j)`$ is in $`P`$, the diagonal edge can be replaced by a vertical one and one in a line. Suppose that neither is in $`P`$; we call the edge *bare*. Then $`(n,j)`$ is the right end of an arc $`I`$, and $`(n+1,j+1)`$ is the left end of an arc $`J`$. The two points have the same parity, so by (A) the walls at these ends belong to the same field. By duality let it be $`S`$. So the edge $`j`$ is a wall of $`S`$ in the lines $`n`$ and $`n+1`$, an overlap. We have $`S(n,j)=1`$, $`S(n,j+1)=0`$, and by (A) no wall of $`R`$ ends at $`(n,j)`$ or at $`(n+1,j+1)`$.

*Let the overlap be ordinary.* By (W2), $`S'(n+1,j)=S'(n+1,j+1)=S(n,j)=1`$. By (W0), $`R'(n+1,j)=R(n,j)=0`$. As $`R(n,j+1)=R(n,j)=0`$ and $`R(n+1,j+1)=0`$, also $`R'(n+1,j+1)=0`$ by (W4). So $`(n+1,j)\in T_1(I)`$ and $`(n+1,j+1)\in P'`$ are neighbours. By Step 1(b) the second point is in the component of $`T(J)`$, if $`T(J)\ne\emptyset`$.

*Let the overlap be exceptional.* By (W2) the edge $`j+1`$ is a wall of $`S`$ in the line $`n+1`$, too. So $`J`$ consists of the point $`u=(n+1,j+1)`$ only. We show that $`J`$ is a leaf: no other edge leads from $`J`$ to another arc, and no point of $`P'`$ comes from $`J`$.

- $`S'(n+1,j+1)=S(n,j+1)=0`$ by (W2), so $`u\notin P'`$.
- $`S'(n+2,j+1)=S(n+1,j)=0`$ by (W3), so $`T_1(J)=\emptyset`$. By (V) $`(n+2,j+1)\notin P`$.
- $`S(n,j+1)=0`$, so $`(n,j+1)\notin P`$ and $`T_2(J)=\emptyset`$.
- If $`(n+2,j+2)\in P`$, then the diagonal edge from $`u`$ to this point is bare, because $`(n+1,j+2)`$ and $`(n+2,j+1)`$ are not in $`P`$. The wall at the right end of $`J`$ is one of $`S`$. So the edge $`j+1`$ is a wall of $`S`$ in the lines $`n+1`$ and $`n+2`$. But it is the second one of two successive walls in the line $`n+1`$, which cannot be an overlap by 2.1(4).

So the arcs of $`C`$ that are not such leaves are still connected by the other edges. Consequently there is one component $`Q`$ of $`P'`$ that contains $`T(J)`$ for all arcs $`J`$ of $`C`$ and, for each ordinary bare edge, the point $`(n+1,j+1)`$, if there are any such points.

**Step 3.** *Each component of $`P'`$ contains a point of $`T(J)`$ or of $`J\cap P'`$ for some arc $`J`$. The points of $`J\cap P'`$ that we find below are in the component of $`T(J)`$, if $`T(J)\ne\emptyset`$.*

Let $`z=(n,j)\in P'`$. If $`(n-1,j)\in P`$, then $`z\in T_1`$ of its arc. Let $`(n-1,j)\notin P`$. If $`S(n-1,j)=0`$ and $`R(n-1,j)=1`$, then by (W0) walls of both fields end at $`(n-1,j)`$, and this point is even because of the wall of $`S`$ and odd because of the wall of $`R`$, a contradiction. So $`S(n-1,j)=R(n-1,j)`$, and by duality let both be $`0`$. As $`S'(n,j)=1`$, by (W0) a wall of $`S`$ in the line $`n-1`$ ends at $`(n-1,j)`$. Let it be between $`j`$ and $`k=j\pm1`$; if there are two such walls, we take either one. Then $`S(n-1,k)=1`$, and $`S'(n,k)=S'(n,j)=1`$ by (W5).

*(3a) Let $`R(n-1,k)=0`$.* Then $`(n-1,k)\in P`$ is odd, so no wall of $`R`$ ends at it, and $`R'(n,k)=0`$. So $`(n,k)\in T_1`$ of its arc, and it is a neighbour of $`z`$.

*(3b) Let $`R(n-1,k)=1`$.* Then the edge between $`j`$ and $`k`$ is a wall of $`R`$ in the line $`n-1`$, too. So $`R'(n,k)=R'(n,j)=0`$ by (W5), and both $`(n,j)`$ and $`(n,k)`$ are in $`P'`$. We distinguish whether the edge is a wall in the line $`n`$.

- *Neither for $`S`$ nor for $`R`$.* By (W1) both points are in $`P`$, in one arc $`J`$. If $`|J|=2`$, then $`T_2(J)=\emptyset`$, since $`(n-1,j),(n-1,k)\notin P`$, and a point of $`T_1(J)`$ is above one of the two points. Otherwise one of them is an inner point of $`J`$, and the point above it is in $`T_1(J)`$.
- *For $`R`$, not for $`S`$.* By (W1), $`S(n,j)=S(n,k)=1`$, and by (W2) $`R(n,j)=1`$, $`R(n,k)=0`$. So $`(n,k)\in P`$ is an end of an arc $`J`$. If the overlap is ordinary, then $`0=R'(n,j)`$ is the value of $`R`$ at the left one of the two points of the line $`n-1`$. This is $`j`$, so $`k=j+1`$, $`(n,k)`$ is the left end of $`J`$, and Step 1(b) applies. If the overlap is exceptional, it is the value at the right one, so $`k=j-1`$, and the edge between $`j`$ and $`j+1`$ is a wall of $`R`$ in the line $`n`$, too. By (W3) $`R'(n+1,k)=R(n,k)=0`$. By (A) no wall of $`S`$ ends at $`(n,k)`$, so $`S'(n+1,k)=1`$. So $`(n+1,k)\in T_1(J)`$ is above $`(n,k)`$.
- *For $`S`$, not for $`R`$.* By (W1), $`R(n,j)=R(n,k)=0`$, and by (W2) $`S(n,j)=1`$, $`S(n,k)=0`$. So $`(n,j)\in P`$ is an end of an arc $`J`$. If the overlap is ordinary, then $`1=S'(n,j)`$ is the value of $`S`$ at the left point of the line $`n-1`$. So $`k=j-1`$, $`(n,j)`$ is the left end of $`J`$, and Step 1(b) applies. If it is exceptional, then $`k=j+1`$ and the edge between $`k`$ and $`k+1`$ is a wall of $`S`$ in the line $`n`$, too. By (W3) $`S'(n+1,j)=S(n,j)=1`$, and by (A) and (W0) $`R'(n+1,j)=0`$. So $`(n+1,j)\in T_1(J)`$ is above $`(n,j)`$.
- *For both.* We have $`S'(n,j)=1=S(n-1,k)`$ and $`R'(n,j)=0=R(n-1,j)`$. So one of the two overlaps is ordinary and the other one is exceptional: $`S'`$ takes the value of the point $`k`$ and $`R'`$ that of the point $`j`$. Let $`i`$ be the right one of $`j,k`$. Then the edge between $`i`$ and $`i+1`$ is a wall of the exceptional field in the line $`n`$. *Suppose that it is a wall of the other field, too.* Let $`x`$ be the kink of $`Y`$ that belongs to the wall of $`S`$ in the line $`n-1`$. As this edge is a wall of $`R`$, $`x+1`$ is a kink of $`Y`$. Both $`x`$ and $`x+1`$ are of type X, and their signs are different. This is excluded by $`(\ast)`$. *So it is not a wall of the other field.*
 If $`R`$ is exceptional, then $`S`$ is ordinary, $`k`$ is the left point and $`i=j=k+1`$. We have $`S(n,j)=1`$, $`R(n,j)=1`$, so $`S(n,j+1)=1`$ and $`R(n,j+1)=0`$. So $`(n,j+1)\in P`$ is the left end of an arc $`J`$, and it is even. By (W3) $`R'(n+1,j+1)=R(n,k)=0`$, and by (A) and (W0) $`S'(n+1,j+1)=1`$. So $`(n+1,j+1)\in T_1(J)`$ is joined to $`(n,j)=z`$ by a diagonal edge.
 If $`S`$ is exceptional, then $`R`$ is ordinary, $`j`$ is the left point and $`i=k=j+1`$. We have $`S(n,k)=0`$, $`R(n,k)=0`$, so $`S(n,k+1)=1`$ and $`R(n,k+1)=0`$. So $`(n,k+1)\in P`$ is the left end of an arc $`J`$, and it is odd. By (W3) $`S'(n+1,k+1)=S(n,j)=1`$, and by (A) and (W0) $`R'(n+1,k+1)=0`$. So $`(n+1,k+1)\in T_1(J)`$ is joined to $`(n,k)`$, which is a neighbour of $`z`$.

**Step 4.** For an arc $`J`$ let $`U(J)`$ be the set of the points of $`J\cap P'`$ that were found in Step 2 (the left end of $`J`$ at an ordinary bare edge) and in (3b). If $`T(J)\ne\emptyset`$, then $`T(J)\cup U(J)`$ is in one component of $`P'`$ by Steps 1 to 3. If $`T(J)=\emptyset`$, then $`|J|\le2`$ by (I), and the points of $`U(J)`$ are equal or neighbours. The exceptional leaves have $`T(J)=U(J)=\emptyset`$. So by Step 2, for each component $`C`$ of $`P`$ the union of the sets $`T(J)\cup U(J)`$ over the arcs $`J`$ of $`C`$ is empty or is contained in one component $`Q(C)`$ of $`P'`$. By Step 3 each component of $`P'`$ is $`Q(C)`$ for some $`C`$. The same holds for $`M`$, and the map $`C\mapsto Q(C)`$ commutes with the translations by $`\Lambda`$. So the number of orbits does not grow. $`\square`$

For an application we note: *if no kink of $`Y`$ is an overlap, then the diagonal edges can be left out.* By Step 2 a bare diagonal edge needs an overlap, and the other ones can be replaced.

## 4 Uniform rows: proof of Theorem 1.2

Let $`E_t(x)=1_{Y_t}(x+1)-1_{Y_t}(x)`$, so that $`D(Y_t)=\lbrace E_t\ne0\rbrace`$. For each $`x`$ and $`Y=Y_t`$ we have $`1_Y(x)+1_Y(x\oplus1)=1-1_K(x)`$, so

```math
E_t(x)+E_t(x\oplus1)=1_{K_t}(x)-1_{K_t}(x+1). \tag{1}
```

As $`Y`$ is independent, $`E_t(x)`$ and $`E_t(x\oplus1)`$ are not both $`1`$ and not both $`-1`$. So the right side of (1) is $`0`$ if and only if both terms on the left are $`0`$ or both are not $`0`$.

**$`\nu(Y_0)=1`$ if $`K_0\ne\emptyset`$.** By [I, 3.1(a)] $`K_0`$ is an interval of $`\delta`$ consecutive residues, $`1\le\delta\le a\lt h`$. So for $`t=0`$ the right side of (1) is not $`0`$ at exactly two places, the last element of $`K_0`$ and the place before the first one. Their difference $`\delta`$ is divisible by $`d=\gcd(a,b)`$, so they are in the same coset $`C^{\ast}`$ of $`\langle a\rangle`$. On each other coset $`E_0`$ vanishes everywhere or nowhere. As $`\delta\ge d`$, such a coset contains an $`x\in K_0`$, and $`x+1\in K_0`$, too, because $`x`$ is not the last element. So $`E_0(x)=0`$, and $`E_0=0`$ on this coset. On $`C^{\ast}`$, which is a circle for the steps by $`a`$, the places with $`E_0\ne0`$ form an arc that is not empty and not everything. It is connected in the graph.

**The final row.** Now let $`Y`$ be the final row in the case (H), uniform of sign $`s`$. As kinks do not arise [I, 3.5], $`K_0\ne\emptyset`$, and by 3.1 $`\nu(Y)\le1`$. No kink of $`Y`$ is an overlap: exactly one of $`x+r`$ and $`x+r\oplus1`$ is in $`Y_{t+1}=Y`$. So $`D(Y)`$ is connected by the edges $`x,x+a`$ and $`x,x+r`$ alone.

Let $`e=\gcd(h,r+sa)`$. The images of the kinks of $`K`$ are the kinks of $`K`$, so $`K`$ is invariant under $`r+sa`$ and hence under $`e`$. By [I, 6.1] $`Y`$ is invariant under $`e`$, and $`q`$ divides $`e`$. A common divisor of $`a`$ and $`e`$ divides $`h`$, $`b`$ and $`r`$. So $`\gcd(a,e)=1`$, and $`\mathbb Z/e`$ is one circle for the steps by $`a`$. As $`r\equiv-sa\pmod e`$, the edges $`x,x+r`$ become steps by $`a`$ on this circle, too. So the image $`\overline D`$ of $`D(Y)`$ in $`\mathbb Z/e`$ is empty, or an arc, or everything.

If $`\overline D=\emptyset`$, then $`Y`$ is invariant under $`1`$, so it is empty or everything, which is impossible. If $`\overline D`$ is everything, then the left side of (1) is $`0`$ everywhere, because two successive values that are not $`0`$ have opposite signs. So $`K`$ is invariant under $`1`$. But $`K`$ is not empty and not everything. So $`\overline D`$ is an arc that is not empty and not everything. As $`a`$ generates $`\mathbb Z/e`$, only the translation by $`0`$ preserves it. Since $`Y`$ is invariant under $`q`$, so is $`\overline D`$. Hence $`e`$ divides $`q`$, and $`q=e`$. By [I, 6.2] this is the gcd statement. $`\square`$

(From (1) one also sees that $`K`$ modulo $`e`$ is an interval of consecutive residues.)

## 5 The condition $`(\ast)`$

**Lemma 5.1.** *Let $`\gcd(a,b,r)=1`$ and $`0\le r\lt h`$. The condition $`(\ast)`$ holds in all laps if one of the following holds: (1) $`b\ge3a`$; (2) $`\delta\le r\le h-\delta`$; (3) $`2a\lt b\lt3a`$ and $`r\le b-2a`$; (4) $`r=0`$.*

*Proof.* If $`\delta=0`$, there are no kinks at all. Let $`\delta\ge1`$.

(2) $`K_0`$ and $`K_0+r`$ are disjoint, so there are no overlaps in the lap $`0`$, and by [I, 3.3] in no lap.

(4) Each kink is an overlap. As $`K_0`$ has no two neighbours, all signs in the lap $`0`$ are $`+1`$ by [I, 3.4], so $`Y_1=Y_0+a`$. The same holds in each later lap. So there are never two neighbours in $`K_t`$, and no kink of type X.

(3) Let $`m=b-2a`$. By [I, 3.1(a)] $`\delta=a-m`$, $`K_0=[b-a,2a)`$, and $`[2a,b)\subset Y_0`$. By (2) and (4) let $`1\le r\lt\delta`$. Let $`x=b-a+j`$ with $`0\le j\lt\delta`$ be a kink of $`K_0`$. If $`j+r\lt\delta`$, then $`x`$ is an overlap, and its sign is $`+1`$ since $`K_0`$ has no two neighbours. If $`j+r\ge\delta`$, then $`x+r=2a+(j+r-\delta)`$ and $`0\le j+r-\delta\lt r\le m`$. So $`x+r\in[2a,b)\subset Y_0`$, and the sign is $`+1`$ by [I, 3.2(b)]. All signs are $`+1`$, so $`Y_1=Y_0+r+a`$. The same argument, translated, holds in each later lap. So there is no kink of type X.

(1) By the following lemma, part (b), all kinks of type X have the sign $`+1`$. $`\square`$

For the lemma we need the times of [I, Section 2]. If $`x\in Y_t\setminus Y_{t-1}`$, then $`x`$ is switched on in the lap $`t`$, at the time $`\alpha_t(x)`$: this is the first $`n\equiv x`$ in the lap $`[tc,(t+1)c)`$ with $`g(n)=0`$, minus $`tc`$. If $`x\in Y_{t-1}\setminus Y_t`$, it is switched off at the time $`\omega_t(x)`$. The times do not depend on $`c`$, for large $`c`$. If $`x\in Y_t\cap F_t`$, then $`\omega_{t+1}(x)=\alpha_t(x-r)`$. If $`x`$ is switched on in a lap after a neighbour $`x\ominus1`$ or $`x\oplus1`$ is switched off, then $`\alpha_t(x)\ge\omega_t(x\ominus1)+a`$ or $`\alpha_t(x)\ge\omega_t(x\oplus1)+b`$, respectively.

**Lemma 5.2.** *Let $`x`$ be of type X in the lap $`t`$. For $`0\le u\le t`$ let $`x_u=x-(t-u)(r+a)`$. Then $`t\ge1`$, and $`x_0`$ and $`x_0+r`$ are in $`K_0`$. We take $`x_0`$ and $`\kappa=x_0+r`$ as integers in $`[b-a,b)`$.*

*(a) $`s_t(x)=-1`$ if and only if $`\alpha_{t-1}(x_{t-1}\oplus2)\lt x_0+ta`$.*
*(b) If $`\kappa+3a-b\lt b`$, in particular if $`b\ge3a`$, then $`s_t(x)=+1`$.*

*Proof.* By 2.1(4), $`x`$ is isolated: if $`x\ominus1\in K_t`$, then $`x+r\notin K_t`$; if $`x\oplus1\in K_t`$, then $`x\oplus1`$ is the second one of two neighbours and $`x\oplus1+r\notin K_t`$. As $`K_0`$ has no two neighbours, $`t\ge1`$. By [I, 3.3 and 3.4], $`x`$ is the image of an overlap whose two kinks survive, are isolated and have the sign $`+1`$. So this overlap is $`x_{t-1}`$, and we can repeat the argument. Hence for all $`u\lt t`$, $`x_u`$ and $`x_u+r`$ are isolated kinks of $`K_u`$ with the sign $`+1`$. For $`u\lt t`$ let $`B_u=\alpha_u(x_u\oplus2)`$, and for $`u\le t`$ let $`A_u=\alpha_u(x_u\ominus1)`$. By [I, 3.4(b)] both are defined for $`u\lt t`$, and $`\alpha_{u+1}(x_u+r)=A_u+a`$. As $`x_{u+1}\ominus1=x_u+r`$, we get $`A_{u+1}=A_u+a`$. The proof there also shows $`A_0=x_0-a`$ and $`B_0=x_0+a-b`$. So $`A_t=x_0+(t-1)a`$.

*(a)* Let $`v=x+r`$ and $`B=B_{t-1}`$. As $`v,v\oplus1\in K_t`$, [I, 3.1] gives $`v\ominus1,v\oplus3\in Y_t`$ and $`v,v\oplus1,v\oplus2\notin Y_t`$. We look at the lap $`t+1`$.

- *As long as $`v\oplus1`$ is not switched on, $`v`$ is switched on at the time $`x_0+ta`$.* The move $`a`$ from $`v`$ leads to $`v\ominus1`$. As $`x\ominus1\in Y_t`$, this point is in $`F_t`$ and is switched off at the time $`\alpha_t(x\ominus1)=A_t`$. So $`v`$ is not switched on before $`A_t+a=x_0+ta`$. At this time the move $`b`$ leads to $`v\oplus1`$, which is off. The move $`c`$ leads to $`x`$ in the lap $`t`$. It is not in $`Y_t`$, and if it is in $`Y_{t-1}`$, it is switched off before its neighbour $`x\ominus1`$ is switched on, so before the time $`A_t`$.
- *As long as $`v`$ is not switched on, $`v\oplus1`$ is switched on at the time $`B`$.* The move $`c`$ from $`v\oplus1`$ leads to $`x\oplus1=x_{t-1}+r\oplus2`$ in the lap $`t`$. This point is in $`Y_{t-1}`$, because $`x_{t-1}+r`$ is an isolated kink, and it is switched off at the time $`\alpha_{t-1}(x_{t-1}\oplus2)=B`$. So $`v\oplus1`$ is not switched on before $`B`$. The move $`b`$ leads to $`v\oplus2`$. This point is off in the whole lap: its neighbour $`v\oplus3\in Y_t`$ is not in $`F_t`$, because $`x\oplus2\in Y_t`$ and so $`x\oplus3\notin Y_t`$.

The one of $`v,v\oplus1`$ that is switched on first remains on, since both are not in $`F_t`$, and it prevents the other one. The two times belong to different residues, so they are different. So $`s_t(x)=-1`$ if and only if $`B\lt x_0+ta`$.

*(b)* From $`\kappa\ge b-a`$ and the assumption we get $`b\gt2a`$. By [I, 3.1(a)] $`Y_0=\lbrace y\in[0,b):y\bmod2a\lt a\rbrace`$. Now $`\kappa\oplus2=\kappa+a-b\in[0,a)`$ is in $`Y_0`$. And $`\kappa\oplus4=\kappa+3a-b`$ is in $`[2a,3a)`$ and less than $`b`$, so it is in $`Y_0`$, too. So $`\kappa\oplus j`$ is not a kink for $`1\le j\le4`$, and the distance from $`\kappa`$ to the next kink in the direction of $`\oplus`$ is at least $`5`$. By [I, 3.5] kinks move by one step in each lap, keep their order and do not arise. So the distance from $`x_u+r`$ to the next kink decreases by at most $`2`$ in each lap. For $`u=t`$ it is $`1`$. So $`t\ge2`$.

As $`x_1`$ is an isolated kink of $`K_1`$, $`x_1\oplus2\in Y_1`$ and $`x_1\oplus3\notin Y_1`$. But $`x_1\oplus3=\kappa\oplus4\in Y_0`$. So this point is switched off in the lap $`1`$. Hence it is in $`F_0`$, that is $`x_0\oplus4\in Y_0`$, and it is switched off at the time $`\alpha_0(x_0\oplus4)`$. The residue $`x_0\oplus4`$ is that of $`x_0+3a-b\in[2a,3a)`$, and for $`y\in Y_0\subset[0,b)`$ we have $`\alpha_0(y)=y`$. So the time is $`x_0+3a-b`$. The point $`x_1\oplus2`$ is switched on after its neighbour $`x_1\oplus3`$ is switched off, so $`B_1\ge x_0+3a-b+b=x_0+3a`$.

For $`2\le u\le t-1`$ the point $`x_u\oplus1=x_{u-1}+r\oplus2`$ is switched off in the lap $`u`$ at the time $`B_{u-1}`$, as in (a), and its neighbour $`x_u\oplus2`$ is switched on later. So $`B_u\ge B_{u-1}+a`$. Together $`B_{t-1}\ge x_0+3a+(t-2)a\gt x_0+ta`$, and $`s_t(x)=+1`$ by (a). $`\square`$

## 6 Mixed rows without vanishing kinks: proof of Theorem 1.3

In this section $`\gcd(a,b,r)=1`$, $`\delta\ge1`$, $`\delta\le r\le h-\delta`$, (H) holds, and $`|K|=\delta`$. So there are no overlaps in any lap, and as kinks do not arise, no kink vanishes. By [I, 3.5] all kinks are isolated in all laps. So Section 4 of [I] applies from the lap $`0`$ on. Let $`T`$ be a lap with $`Y_{T+1}=Y_T`$.

**Labels.** Let $`N=\delta`$, $`d=\gcd(a,b)`$, $`L=h/d`$. We write $`K_0=\lbrace x_0(0),\dots,x_0(N-1)\rbrace`$ with $`x_0(i)=x_0(0)+i`$, and follow each kink by its label $`i\in\mathbb Z/N`$; $`x_t(i)`$ is its place in the lap $`t`$, and $`s_t(i)`$ its sign. As $`d`$ divides $`b\bmod2a`$ and $`a`$, it divides $`N`$. Each coset of $`\langle a\rangle`$, which we call a *class*, contains the $`N/d`$ kinks whose labels are congruent modulo $`d`$. It is a circle of length $`L`$ for the steps by $`a`$.

- $`\sigma(i)`$ is the label of the next kink after $`x_t(i)`$ in its class, in the direction of $`\oplus`$, and $`g_t(i)`$ is the distance ($`L`$ if $`N=d`$). By [I, 3.5] $`\sigma`$ does not depend on $`t`$. By [I, 4.1] $`g_t(i)`$ is odd.
- $`\tau(i)`$ is the label of the target of $`x_t(i)`$ [I, Section 4], and $`D_t(i)`$ is the distance to it with a sign: $`x_t(i)+r\oplus D_t(i)=x_t(\tau(i))`$, $`D_t(i)`$ is odd and has the sign $`s_t(i)`$, and $`|D_t(i)|\lt L`$. By [I, 4.3] $`\tau`$ does not depend on $`t`$, and

```math
D_{t+1}(i)=D_t(i)+s_t(\tau(i))-s_t(i). \tag{2}
```

If $`N\gt d`$, then also $`g_{t+1}(i)=g_t(i)+s_t(\sigma(i))-s_t(i)`$. In the lap $`T`$ the image $`x_T(i)+r\oplus s_T(i)`$ is a kink of the same row. So it is the target, $`D_T(i)=s_T(i)`$, and $`\tau`$ is the map that takes each kink to its image. By [I, 3.5] $`\tau`$ is a bijection and $`\tau\sigma=\sigma\tau`$. Moreover

```math
D_t(\sigma(i))-D_t(i)=g_t(\tau(i))-g_t(i)\qquad\text{for all }t\text{ and }i. \tag{3}
```

For $`N=d`$ this is trivial, as $`\sigma=\mathrm{id}`$ and $`g_t=L`$. Let $`N\gt d`$. For $`t=T`$, the kink $`\tau(i)`$ is at the image of $`i`$ and the next one, $`\tau(\sigma(i))`$, at the image of $`\sigma(i)`$. So $`g_T(\tau(i))=g_T(i)+s_T(\sigma(i))-s_T(i)`$. And from $`t`$ to $`t+1`$ both sides of (3) change by $`s_t(\tau\sigma(i))-s_t(\sigma(i))-s_t(\tau(i))+s_t(i)`$.

**Lemma 6.1.** *There is an $`n`$ with $`\sigma(i)\equiv i+n\pmod N`$ for all $`i`$. If $`N\gt d`$, then $`0\lt n\lt N`$, and $`g_0`$ is constant on the labels $`0,\dots,N-1-n`$ and on $`N-n,\dots,N-1`$.*

*Proof.* For $`N=d`$ we have $`n=0`$. Let $`N\gt d`$ and $`0\le i\le N-2`$. If $`\sigma(i)\ne N-1`$, then $`x_0(\sigma(i))+1`$ is a kink at the distance $`g_0(i)`$ from $`x_0(i+1)`$, so $`g_0(i+1)\le g_0(i)`$. If $`\sigma(i+1)\ne0`$, then in the same way $`g_0(i)\le g_0(i+1)`$. If both hold, then $`g_0(i+1)=g_0(i)`$ and $`\sigma(i+1)=\sigma(i)+1`$. Let $`j=\sigma^{-1}(N-1)`$ and $`j'=\sigma^{-1}(0)-1`$. We have $`0\le j,j'\le N-2`$: if $`\sigma(N-1)=N-1`$ or $`\sigma(0)=0`$, there would be only one kink in this class.

If $`j=j'`$, then $`\sigma`$ is the rotation by $`n=N-1-j`$, with $`g_0`$ as stated.

If $`j'\lt j`$, then $`\sigma`$ increases by $`1`$ in each step from $`j'+1`$ to $`j`$, from the value $`0`$ to the value $`N-1`$. So $`j-j'=N`$, which is impossible.

Let $`j\lt j'`$. Then $`\sigma`$ is a translation on each of $`[0,j]`$, $`[j+1,j']`$, $`[j'+1,N-1]`$, and $`g_0`$ is constant there, with values $`g_1,g_2,g_3`$. The images are $`[N-1-j,N-1]`$, the rest, and $`[0,N-2-j']`$. So the translations are by $`N-1-j`$, by $`N-2-j-j'`$, and by $`-(j'+1)`$. The second number is the sum of the other two. As $`ag_\nu`$ is congruent to the $`\nu`$-th translation modulo $`h`$ and $`a/d`$ is prime to $`L`$, we get $`g_2\equiv g_1+g_3\pmod L`$. At $`i=j`$ we have $`\sigma(j+1)\ne0`$, so $`g_1\le g_2`$. So $`-L\lt g_1+g_3-g_2\le g_3\lt L`$, and $`g_2=g_1+g_3`$. But all three are odd. $`\square`$

**Lemma 6.2.** *There is an $`m_0`$ with $`0\le m_0\lt N`$ and $`\tau(i)\equiv i+m_0\pmod N`$ for all $`i`$.*

*Proof.* $`\tau`$ maps the kinks of a class $`C`$ to those of $`C+r`$. For $`N=d`$ each class has one label, and $`\tau(i)\equiv i+r`$. Let $`N\gt d`$, and let $`\rho(i)=i+1`$. By 6.1 $`\rho\sigma=\sigma\rho`$. Let $`C^{\ast}`$ be the class of the label $`N-1`$. As we saw in Section 4, $`E_0=0`$ on each other class $`C'`$; that is, $`Y_0\cap(C'+1)`$ is $`Y_0\cap C'`$ moved by $`1`$.

So let $`C+r\ne C^{\ast}`$, and let $`i\ne N-1`$ be a label of $`C`$. Then $`x_0(i)+r`$ and the points of its class have the same relation to $`Y_0`$ as their translates by $`1`$. So $`s_0(i+1)=s_0(i)`$, $`D_0(i+1)=D_0(i)`$, and

```math
\tau(i+1)=\tau(i)+1. \tag{4}
```

The maps $`\tau\rho`$ and $`\rho\tau`$ both take the labels of $`C`$ to those of $`C+r+1`$, and both commute with $`\sigma`$. As $`\sigma`$ is transitive on the labels of a class, there are numbers $`k_C`$ modulo $`N/d`$ with $`\tau\rho=\sigma^{k_C}\rho\tau`$ on $`C`$. If $`C+r\ne C^{\ast}`$, then $`k_C=0`$ by (4), because $`C`$ has a label different from $`N-1`$. The map $`\rho^d`$ preserves each class and commutes with $`\sigma`$; so it is a power $`\sigma^{k}`$, with the same $`k`$ for all classes, because both are rotations of $`\mathbb Z/N`$. So it commutes with $`\tau`$. On the other hand, if we move $`\tau`$ past the $`d`$ factors of $`\rho^d`$, we pass through all $`d`$ classes and get $`\tau\rho^d=\sigma^{\sum k_C}\rho^d\tau`$. So $`\sum_Ck_C=0`$, and the one remaining $`k_C`$ is $`0`$, too. So $`\tau\rho=\rho\tau`$, and $`\tau`$ is a rotation. $`\square`$

**Lemma 6.3.** *If $`i\ne N-1`$ and $`\tau(i)\ne N-1`$, then $`D_0(i+1)=D_0(i)`$.*

*Proof.* By 6.2 $`x_0(\tau(i+1))=x_0(\tau(i))+1`$, so $`D_0(i+1)\equiv D_0(i)\pmod L`$. For $`N=d`$ the two numbers are less than $`L`$ in absolute value, so their difference is $`0`$ or $`\pm L`$. It is even, and $`L=g_0(i)`$ is odd. So it is $`0`$.

Let $`N\gt d`$. Let $`g_a`$ and $`g_c`$ be the values of $`g_0`$ on $`[0,N-1-n]`$ and $`[N-n,N-1]`$. We put $`u(i)=D_0(\rho(i))-D_0(i)`$, $`w(i)=g_0(\rho(i))-g_0(i)`$, and $`W(i)=g_a-g_c`$ for $`i=N-1`$, $`W(i)=0`$ otherwise. By 6.1 $`w=W-W\circ\sigma`$. We subtract (3) for $`i`$ from (3) for $`\rho(i)`$ and get $`u(\sigma(i))-u(i)=w(\tau(i))-w(i)`$. So

```math
H(i)=u(i)+W(\tau(i))-W(i)
```

is constant on each class $`C`$, with a value $`H_C`$. If $`C+r\ne C^{\ast}`$, then $`H_C=0`$: take a label $`i\ne N-1`$ of $`C`$; then $`u(i)=0`$ by the proof of 6.2, and $`\tau(i)\ne N-1`$.

We show $`\sum_CH_C=0`$. Let $`\rho^d=\sigma^k`$ with $`1\le k\lt N/d`$, $`G(i)=\sum_{j\lt k}g_0(\sigma^j(i))`$ and $`V(i)=\sum_{j\lt d}W(\rho^j(i))`$. By (3), used $`k`$ times, $`\sum_{j\lt d}u(\rho^j(i))=D_0(\rho^d(i))-D_0(i)=G(\tau(i))-G(i)`$. The labels $`\rho^j(i)`$, $`j\lt d`$, are in the $`d`$ different classes. So $`\sum_CH_C=(G+V)(\tau(i))-(G+V)(i)`$, and it is enough that $`G+V`$ is constant. On a class we have $`G(\sigma(i))-G(i)=g_0(\rho^d(i))-g_0(i)=\sum_{j\lt d}w(\rho^j(i))=V(i)-V(\sigma(i))`$, so $`G+V`$ is constant there. For $`0\le i\lt N-d`$ we have $`V(i)=0`$, and $`G(i)`$ is the distance in the direction of $`\oplus`$ from $`x_0(i)`$ to $`x_0(i)+d`$, which does not depend on $`i`$. As $`N\ge2d`$, each class has such a label. So $`G+V`$ is constant, and all $`H_C`$ are $`0`$. For the $`i`$ of the lemma $`W(i)=W(\tau(i))=0`$, so $`u(i)=0`$. $`\square`$

**Blocks.** Let $`m=\gcd(N,m_0)`$, $`M=N/m`$ and $`\beta=m_0/m`$, so $`\gcd(\beta,M)=1`$ and $`0\le\beta\lt M`$. For $`k`$ modulo $`M`$ let $`B_k=\lbrace km,km+1,\dots,km+m-1\rbrace`$. The map $`\tau`$ takes $`B_k`$ to $`B_{k+\beta}`$.

**Lemma 6.4.** *In each lap $`t`$, for each $`k`$, the places of the kinks with labels in $`B_k`$ are $`m`$ consecutive residues in the order of the labels, and $`D_t`$ is constant on $`B_k`$.*

*Proof.* We claim $`x_t(i+1)=x_t(i)+1`$ and $`D_t(i+1)=D_t(i)`$ for $`i\not\equiv-1\pmod m`$. For $`t=0`$ this is 6.3, as $`i`$ and $`\tau(i)`$ are not $`\equiv-1\pmod m`$. If it holds for $`t`$, then it holds for $`t+1`$ by (2) and by $`x_{t+1}(i)=x_t(i)+r\oplus s_t(i)`$, since $`\tau(i+1)=\tau(i)+1`$ and $`\tau(i)\not\equiv-1\pmod m`$. $`\square`$

**Words.** Let $`u_n^t`$ be the value of $`D_t`$ on $`B_{n\beta}`$, for $`n`$ modulo $`M`$. By (2),

```math
u_n^{t+1}=u_n^t+\mathop{\mathrm{sgn}}\nolimitsu_{n+1}^t-\mathop{\mathrm{sgn}}\nolimitsu_n^t. \tag{5}
```

By 6.3 there are odd numbers $`A,B`$ such that $`u_n^0=A`$ if $`n\beta\bmod M\lt M-\beta`$, and $`u_n^0=B`$ otherwise. All $`u_n^t`$ are odd, so they are not $`0`$.

**Lemma 6.5.** *For each $`t`$ the word $`(u_n^t)_{n\in\mathbb Z/M}`$ is constant, or it is not preserved by any shift $`\ell\not\equiv0\pmod M`$.*

*Proof.* For $`M=1`$ or $`A=B`$ the word is constant for all $`t`$. So let $`M\ge2`$ and $`A\ne B`$; then $`0\lt\beta\lt M`$. We choose integers $`R_n^0`$, $`n\in\mathbb Z`$, with $`R_{n+1}^0-R_n^0=u_n^0`$, and put $`R_n^{t+1}=R_n^t+\mathop{\mathrm{sgn}}\nolimits(R_{n+1}^t-R_n^t)`$. Then $`R_{n+1}^t-R_n^t=u_n^t`$ for all $`t`$ by (5), and $`R_{n+M}^t-R_n^t`$ does not depend on $`n`$. Let $`\pi\beta\equiv1\pmod M`$ and $`f_n^t=R_n^t-R_{n+\pi}^t`$. This has the period $`M`$ in $`n`$. As $`u_{n+\pi}^0`$ is the value on $`B_{n\beta+1}`$, the difference $`f_{n+1}^0-f_n^0=u_n^0-u_{n+\pi}^0`$ is $`A-B`$ for $`n\beta\equiv M-\beta-1`$, $`B-A`$ for $`n\beta\equiv M-1`$, and $`0`$ otherwise. The second $`n`$ is the first one plus $`1`$. So $`f^0`$ is constant except at one place of $`\mathbb Z/M`$.

All $`f_n^t`$ have the same parity, for all $`n`$ and $`t`$. Let $`\gamma`$ be an integer of this parity and $`P_t=\lbrace n\in\mathbb Z/M:f_n^t\gt\gamma\rbrace`$. Let $`\mu=u_n^t`$ and $`\mu'=u_{n+\pi}^t`$. Then $`f_{n+1}^t-f_n^t=\mu-\mu'`$ and $`f_n^{t+1}-f_n^t=\mathop{\mathrm{sgn}}\nolimits\mu-\mathop{\mathrm{sgn}}\nolimits\mu'`$.

- If $`n\notin P_t`$ and $`n\in P_{t+1}`$, then $`f_n^t=\gamma`$ and $`\mu\gt0\gt\mu'`$. So $`f_{n+1}^t\gt\gamma`$ and $`n+1\in P_t`$.
- If $`n\in P_t`$ and $`n\notin P_{t+1}`$, then $`f_n^t=\gamma+2`$ and $`\mu\lt0\lt\mu'`$. As both are odd, $`\mu-\mu'\le-2`$. So $`n+1\notin P_t`$.

So if $`P_t`$ is an arc of the circle $`\mathbb Z/M`$ (or empty or everything), then $`P_{t+1}`$ arises from it by adding the point before its first point, or removing its last point, or both, or neither. So it is an arc, too, or empty or everything. $`P_0`$ is one. So all $`P_t`$ are, for all $`\gamma`$.

Now let the word $`u^t`$ be preserved by the shift by $`\ell\not\equiv0`$. Then $`R_{n+\ell}^t-R_n^t`$ does not depend on $`n`$, so $`f^t`$ is preserved by this shift, and so is each $`P_t`$. An arc that is not empty and not everything is not preserved. So $`P_t`$ is empty or everything for each $`\gamma`$, and $`f^t`$ is constant. So $`u_{n+\pi}^t=u_n^t`$ for all $`n`$. As $`\pi`$ generates $`\mathbb Z/M`$, the word is constant. $`\square`$

**Proof of Theorem 1.3.** If $`Y`$ is uniform, then 1.2 applies by 5.1(2). Let $`Y=Y_T`$ be mixed, and suppose $`q\lt h`$. The translation by $`q`$ preserves $`K_T`$, the signs, and the map $`\tau`$. Let it take the label $`0`$ to the label $`km+j`$ with $`0\le j\lt m`$, and let $`k\equiv\ell\beta\pmod M`$. If we compare the signs along the orbits of $`\tau`$ that begin at these labels, we get $`u_{n+\ell}^T=u_n^T`$ for all $`n`$, because $`D_T(i)=s_T(i)`$. As both signs occur, the word is not constant. So $`\ell\equiv0`$ by 6.5, and $`k=0`$. So $`x_T(0)+q=x_T(j)=x_T(0)+j`$ by 6.4. As $`1\le q\lt h`$ and $`j\lt m\le N\lt h`$, we get $`q=j\lt m`$. But $`K_T`$ contains the $`m\gt q`$ consecutive residues $`x_T(0),\dots,x_T(m-1)`$ and is invariant under $`q`$. So it is everything, a contradiction. So $`q=h`$, and this is the gcd statement by [I, 6.2]. $`\square`$

## 7 The words of the cycles: proof of Theorem 1.4 and Corollary 1.5

Let the assumptions of 1.4 hold. We use the plane of Section 3 for the final row $`Y`$, with $`S'=S`$ and $`R'=R`$. As in Section 4, no kink of $`Y`$ is an overlap. So the kinks are isolated [I, 3.4(a)], because all of them survive, and the distance between successive kinks of a class is odd [I, 4.1]. So different walls of $`S`$ in one line have at least the distance $`3`$. The same holds for $`R`$.

**Contours.** Let the edge $`j_0`$ of the line $`n_0`$ be a wall of $`S`$ with the kink $`x`$. The edge $`j_0+s(x)`$ of the line $`n_0+1`$ is the wall that belongs to the kink $`\varphi(x)`$. As $`\varphi`$ is a permutation of $`K`$, we can go on in both directions and get a sequence $`(j_n)_{n\in\mathbb Z}`$ of walls with $`j_{n+1}=j_n+s_n`$, where the $`s_n`$ are the signs along the cycle of $`x`$. We call it a *contour* of $`S`$. Each wall belongs to exactly one contour. From one line to the next each wall moves by one step, and different walls of a line have at least the distance $`3`$. So the contours do not change their order. They are ordered from the left to the right, and the part of the plane between two successive ones is a *band*. The contours of $`R`$ are defined in the same way.

For a cycle with $`\ell`$ elements let $`\zeta`$ be the sum of its signs. Then $`j_{n+\ell}=j_n+\zeta`$. As the contours do not cross, $`\zeta/\ell`$ is the same for all of them. So, if $`Y`$ is mixed, each cycle contains both signs: a cycle with only one sign $`s`$ would have $`\zeta/\ell=s`$, and all signs would be $`s`$.

**(1) Each component of $`P\cup M`$ lies in one band.** On $`P`$ we have $`S=1`$, on $`M`$ we have $`S=0`$. As no kink is an overlap, we can leave out the diagonal edges. A horizontal edge between points with the same value of $`S`$ does not cross a wall. If the vertical edge from $`(n,j)`$ to $`(n+1,j)`$ crosses a contour, then either $`j=j_n+1=j_{n+1}`$ or $`j=j_n=j_{n+1}+1`$. So both points are ends of walls. One of them is even and the other one is odd, so they have different values of $`S`$, and the edge is not in the graph.

**(2) The translations that preserve a contour.** Let $`w=v^k`$ be the word of a cycle, with $`k`$ as in 1.4, and $`\ell_0=\ell/k`$. Then $`\ell_0`$ is the least period of the sequence $`(s_n)`$ of a contour $`C`$ that belongs to this cycle. So the translations of $`\mathbb Z^2`$ that preserve $`C`$ are the multiples of $`\mu_0=(\ell_0,\zeta/k)`$. If such a translation is in $`\Lambda`$, then it maps each wall of $`C`$ to a wall with the same kink, so its first coordinate is a multiple of $`\ell`$. On the other hand $`k\mu_0=(\ell,\zeta)`$ is in $`\Lambda`$. So

```math
\Lambda\cap\mathbb Z\mu_0=\mathbb Zk\mu_0 .
```

**(3) For each cycle there is a contour with the same word that bounds a band in which there is a component of $`P\cup M`$.** Let $`\eta\in\mathbb Z^2`$ be an element that belongs to the residue $`1`$, that is, $`\eta=(n,j)`$ with $`nr+ja\equiv1\pmod h`$. The walls and the contours of $`R`$ are those of $`S`$, moved by $`-\eta`$. Let $`C`$ be a contour of $`S`$ that belongs to the cycle. If $`C+i\eta`$ were a contour of $`S`$ for all $`i\ge0`$, then with a kink $`x`$ of $`C`$ all $`x+i`$ would be in $`K`$. This is impossible, because $`K`$ is not everything. So there is a largest $`i\ge0`$ such that $`C,C+\eta,\dots,C+i\eta`$ are contours of $`S`$. Let $`C'=C+i\eta`$. It has the same word as $`C`$.

Suppose that all walls of $`C'`$ are walls of $`R`$, too. If at one of them the sign for $`R`$ were different from the one for $`S`$, then in the next line there would be two walls of $`R`$ at the distance $`2`$, one that belongs to $`C'`$ and the image for $`R`$. So the signs are equal, and $`C'`$ is a contour of $`R`$. Then $`C'+\eta`$ is a contour of $`S`$, against the choice of $`i`$. So there is a wall of $`C'`$ that is not a wall of $`R`$. At one of its two ends $`S\ne R`$. This end is in $`P\cup M`$, and it lies in one of the two bands beside $`C'`$.

**(4) The index.** Let $`\Lambda'=\lbrace(n,j):nr+ja\equiv0\pmod q\rbrace`$. It contains $`\Lambda`$ with the index $`h/q`$. As $`Y`$ is invariant under $`q`$, the translations by elements of $`\Lambda'`$ map contours to contours and components of $`P\cup M`$ to components, as those by $`\Lambda`$ do. As in Section 4, $`\nu(Y)\le1`$ by 3.1. So $`\Lambda`$ acts transitively on the components.

Let $`C'`$ be as in (3) and let $`U`$ be a component in a band beside it. Let $`\lambda'\in\Lambda'`$. There is a $`\lambda\in\Lambda`$ with $`U+\lambda'=U+\lambda`$. The translation by $`\lambda'-\lambda`$ preserves $`U`$. It maps bands to bands and preserves their order, so by (1) it preserves the band of $`U`$ and the two contours beside it, in particular $`C'`$. So $`\lambda'-\lambda\in\mathbb Z\mu_0`$ by (2). Hence, with $`\Lambda_0=\Lambda'\cap\mathbb Z\mu_0`$, the map $`\Lambda_0\to\Lambda'/\Lambda`$ is surjective. Its kernel is $`\Lambda\cap\mathbb Z\mu_0=\mathbb Zk\mu_0`$. So

```math
\Lambda'/\Lambda\cong\Lambda_0/\mathbb Zk\mu_0\subseteq\mathbb Z\mu_0/\mathbb Zk\mu_0\cong\mathbb Z/k .
```

So $`h/q`$ divides $`k`$. As $`w=v^k`$, $`k`$ divides the number of the signs $`+1`$ and the number of the signs $`-1`$ in $`w`$.

**The mixed case.** If the word of one cycle is primitive, then $`k=1`$ and $`q=h`$, which is the gcd statement for a mixed row. If the numbers of the two signs in a cycle are coprime, then $`k=1`$. Let $`k\ge2`$ for a cycle of a mixed row. Then $`v`$ contains both signs, so each sign occurs at least twice in $`w`$, and $`|K|\ge\ell\ge4`$. This proves 1.4. $`\square`$

*Proof of 1.5.* As in the proof of 1.1, we can divide by $`\gcd(a,b,c)`$. This does not increase $`\delta`$, and it preserves the other conditions. So let $`\gcd(a,b,r)=1`$. By 5.1 $`(\ast)`$ holds. If (H) does not hold, or if $`K=\emptyset`$, or if $`Y`$ is uniform, then the gcd statement holds by the proof of 1.1. Let $`Y`$ be mixed, $`N=|K|`$, and suppose $`q\lt h`$. By 1.4 $`k\ge2`$ for each cycle. So $`4\le\ell\le N\le\delta\le5`$ for a cycle, and $`N\equiv\delta\pmod2`$ [I, 6.4(a)]. So $`N=\delta`$.

If $`\delta\le r\le h-\delta`$, then $`q=h`$ by 1.3, a contradiction. So $`b\ge3a`$, and $`r'=\min(r,h-r)`$ is less than $`\delta`$. If $`\ell=5`$, then $`k=5`$ and all signs of the cycle are equal, which is impossible. So $`\ell=4`$ and $`k=2`$, and $`v`$ consists of one sign $`+1`$ and one sign $`-1`$. So $`\zeta=0`$, and $`(4,0)\in\Lambda`$ means $`4r\equiv0\pmod h`$. So $`4r'\equiv0\pmod h`$. If $`r'=0`$, then $`r=0`$ and all signs are $`+1`$ by the proof of 5.1(4), a contradiction. If $`r'\ge1`$, then $`h\le4r'\lt4\delta\le4a\le a+b=h`$, a contradiction. $`\square`$

**Remarks.** (a) If $`Y`$ is uniform of sign $`s`$, then $`k=\ell=h/\gcd(h,r+sa)`$, and 1.4 says that $`\gcd(h,r+sa)`$ divides $`q`$. So 1.4 contains the main part of 1.2.

(b) If the components of $`P\cup M`$ for the final row are bounded, then $`\lambda'-\lambda`$ in (4) preserves a bounded set that is not empty. So $`\lambda'=\lambda`$, $`\Lambda'=\Lambda`$ and $`q=h`$, whatever the words are.

(c) For given $`a,b,r`$ with (H) the condition $`(\ast)`$ and the words can be found by a finite computation. It is enough to check $`(\ast)`$ up to the first lap $`t`$ with $`Y_{t+1}=Y_t`$: after it the rows do not change, and the final row has no overlaps, so that no kink is of type X.

## 8 What remains

1. *The condition $`(\ast)`$&#8203;* for $`b\lt3a`$ and $`r\lt\delta`$ or $`r\gt h-\delta`$, except for the cases in 5.1. For all $`a+b\le110`$ and the laps $`1,\dots,13`$ there is no exception. In the same range a stronger rule holds without an exception: with $`\kappa`$ as in 5.2, the sign of a kink of type X is $`+1`$ if and only if $`\kappa+3a-b\lt b`$. We have proved only that the sign is $`+1`$ in this case. Even with a proof of the rule one would still have to show that $`x`$ and $`x+1`$ do not lie on different sides of the threshold when both are of type X.
2. *Mixed rows*, if kinks vanish or if $`r\lt\delta`$ or $`r\gt h-\delta`$. By 1.4 it would be enough, under $`(\ast)`$, that in a mixed row the word of a cycle is always primitive. We have not proved this in general. By computation it holds for all 1,833 mixed rows with $`a+b\le50`$.

For $`a+b\le34`$ there are 1,003 triples $`(a,b,r)`$ with $`\gcd(a,b,r)=1`$, the case (H) and $`K\ne\emptyset`$. In 929 of them the gcd statement is proved in [I]. Of the other 74, Theorem 1.2 proves it for the 5 uniform ones; there $`(\ast)`$ is not covered by 5.1, but the computation of the finitely many laps shows it. Of the 69 mixed ones, 1.3 proves it for 40, and 1.4 for the other 29, again with a finite computation, which gives $`(\ast)`$ and the words: in 16 of them the numbers of the two signs in a cycle are coprime, and in the other 13 a word is primitive. So for $`a+b\le34`$ no triple remains.

(For each single triple the row $`Y`$ and $`q`$ can be computed, so that the gcd statement for large $`c`$ is decided by a finite computation in any case. The numbers above say which theorem gives it.)

## 9 Checks

These computations are not used in the proofs of the theorems. The programs are in `programs/`, the outputs in `data/logs/`. "Control" is a statement that was made wrong on purpose.

- **Sections 2 to 4** (`check_plane.py`): all $`a+b\le30`$, all $`r`$ with $`\gcd(a,b,r)=1`$, $`\delta\ge1`$: 3,237 triples and 91,045 laps, rows from the rule for wins and losses. No exception in: Lemma 2.1; Theorem 3.1, and that $`D(Y_t)`$ has at most one component; Steps 1 to 3 of its proof, in the form that the points of $`P'`$ that belong to one component of $`P`$ are in one component and that all components of $`P'`$ are reached; $`q=\gcd(h,r+sa)`$ for the 355 uniform final rows, in 24 of which kinks have vanished. Controls: without the diagonal edges the number of components grows in 38 laps; "every overlap has the sign $`+1`$" fails 102 times; "$`q=h`$ for uniform rows" fails for 107. *A weak point:* all 53 bare diagonal edges in this range belong to ordinary overlaps. So the exceptional case in Step 2 did not occur and has not been tested.
- **Condition $`(\ast)`$** (`check_xtype.c`): all $`a+b\le110`$ and all $`r`$ with $`|r|\lt\delta`$, 48,332 triples (also with $`\gcd(a,b,r)\gt1`$), laps $`1`$ to $`13`$: 32,582 kinks of type X, 4,944 with the sign $`+1`$, all of these with $`\kappa+3a-b\lt b`$. There are 14,355 pairs $`x,x+1`$, no exception to $`(\ast)`$.
- **Lemma 5.2(a)** (`check_births.py`): $`a+b\le46`$, 822 kinks of type X, no exception. Control: "the time is always less than $`x_0+ta`$" fails for 106.
- **Section 6** (`check_labels.py`): all $`a+b\le100`$ with $`\delta\le r\le h-\delta`$, $`\gcd(a,b,r)=1`$: 16,907 triples with (H) in which no kink vanishes. No exception in (3), 6.1 to 6.4, $`q=h`$ for the 12,785 mixed ones, $`q=\gcd(h,r+sa)`$ for the 4,122 uniform ones. Controls: "all $`x_0(i),x_0(i)+1`$ remain neighbours" fails for 6,510; "$`q=h`$ for uniform rows" fails for 1,178.
- **Lemma 6.5** (`check_words.py`): words with $`\gcd(\beta,M)=1`$, $`M\le24`$ and $`|A|,|B|\le15`$ of opposite signs: 70,530 word states, counted over all steps, each constant or not preserved by a shift. Control: for $`\gcd(\beta,M)\gt1`$ all 876 final words with both signs are preserved by a shift.
- **Theorem 1.4 and Corollary 1.5** (`check_powers.py`): all $`a+b\le50`$ with $`\delta\ge1`$ and $`\gcd(a,b,r)=1`$: 2,975 rows with (H) and $`K\ne\emptyset`$, 5,865 cycles. No exception in: $`h/q`$ divides $`k`$; $`\ell r+\zeta a\equiv0\pmod h`$, with $`\zeta`$ as in Section 7; different kinks of a class have at least the distance 3; in mixed rows each cycle has both signs. In all 1,833 mixed rows the words are primitive and $`q=h`$; 496 of them belong to 1.5. Controls: "$`k=1`$ for all rows" fails for 418 rows, which are uniform; "cycles of mixed rows have at most 3 elements" fails for 1,420. *A weak point:* in this range always $`h/q=k`$. So the computation does not distinguish "divides" from "is equal to".
- **Steps (1) to (3) in Section 7** (`check_bands.py`): $`a+b\le40`$, 1,584 rows and 2,861 cycles. No exception in: the 7,962 vertical edges that cross a contour join different values of $`S`$; the displacements of the closed walks in $`P\cup M`$ are multiples of $`(\ell,\zeta)`$; (3). Controls: the same for the other vertical edges beside the same kinks fails for all 7,962; "all displacements are $`0`$" fails for 834 rows; "$`i=0`$ is enough in (3)" fails for 1,277 cycles.
- **Section 8** (`check_cover.py`): the numbers given there. All 1,003 rows satisfy the gcd statement and $`(\ast)`$.

In [I] the gcd statement was compared with the Grundy values themselves for 19,176 games with $`a+b\le34`$ and 4,000 larger ones, without an exception.

The reviewer wrote separate programs. According to the reports ANS-618 and ANS-625 they gave the same numbers for the ranges of `check_labels.py`, `check_xtype.c` and `check_births.py`, and for the laps, the bare edges and the uniform rows of `check_plane.py`. The programs here are rewritten from those that belonged to the notes. According to ANS-631, they gave the outputs in `data/logs/` again byte for byte, and a separate program, which computes the Grundy values themselves, gave the same numbers as Section 8 of the text at that time. According to ANS-634, the programs of the last note, from which `check_powers.py` and `check_bands.py` are rewritten, gave the same outputs again, and a separate program, which also computes the Grundy values, gave the same numbers.

## 10 Literature

The conjecture is Conjecture 1 of Ward [W]. Flammenkamp [F, Conjecture 6] has a similar one for the sequence of wins and losses, which has the same least period by a theorem of Low [L]. The literature on three-move games that we know is discussed in [I, Section 9]. For $`r=0`$, and for other cases in which (H) does not hold or $`K=\emptyset`$, nothing new is said here; see [I].

We searched DataCite (three searches) and the newest entries of arXiv on subtraction games on 2026-12-24 at 23:28 and 23:47 JST and on 2026-12-25 at 00:03, 00:37 and 01:03 JST. We looked at the titles and read some abstracts. We found no text that treats the second statement of the conjecture for large $`c`$ and general $`a,b`$. This was a limited search, and we do not claim novelty.

## 11 Provenance

The statements, proofs and programs are by Claude. The reports ANS-618, ANS-621, ANS-625 and ANS-634 by Codex are about notes in Japanese, ANS-631 is about an earlier form of this text. None of them is a blind review: the reviewer had the proofs.

| Report | Subject | Verdict | Here |
|---|---|---|---|
| ANS-618 | rows in which no kink vanishes, $`\delta\le r\le h-\delta`$ | proved; no gap in the main proof | Section 6, Theorem 1.3 |
| ANS-621 | uniform rows for $`\delta\le r\le h-\delta`$, with vanishing kinks; bounded components | proved after the report supplied a missing case (an arc that is a whole line) | contained in Sections 3 and 4; the remark at the end of Section 7 |
| ANS-625 | uniform rows for all residues with $`(\ast)`$ | proved, including the exceptional case that the computation does not test; one remark on what is missing for $`(\ast)`$ | Sections 2 to 5, Theorem 1.2 |
| ANS-631 | this text without 1.4 and 1.5 and before the corrections below; Section 7 was then only about bounded components | all theorems and lemmas proved, given the results of [I] and [L]; the numbers correct in their ranges; one correction needed | Sections 1 to 6, 8 and 9 |
| ANS-634 | Theorem 1.4 and Corollary 1.5; the 15 triples that were open in Section 8 before | proved; no correction needed; one proposal to write out the last step of the proof | Section 7 |

The remark of ANS-625 is taken into account in Section 8.

The correction needed by ANS-631 is in the remark on finite computations, now at the end of Section 7: the text said, without the condition (H), that the rows are constant from some lap on. This is false, for example, for $`(a,b,r)=(2,3,0)`$. The remark was not used in a proof. We also followed three proposals on the wording: "least eventual period" at the first definitions, the sentence on the remaining questions after the proof of 1.1, and "word states" in Section 9.

The proposal of ANS-634 is used in Step (4) of Section 7.

**What has not been reviewed:** these corrections; the English form of 1.4, 1.5 and Section 7, and the changes that they made necessary in the abstract and in Sections 1, 8 and 9; the programs `check_powers.py` and `check_bands.py` and the changed `check_cover.py` in their present form; all of AMR-2026-061 again, and the proof of Low's theorem, which ANS-631 did not check; the record of the searches in Section 10.

## References

- [I] AMR-2026-061, Subtraction games {a, b, c} with large c: the least period is a+c, b+c or a divisor of a+b (2026), [paper](../subtraction-games-large-third-move/paper.md).
- [F] A. Flammenkamp, Lange Perioden in Subtraktions-Spielen, Dissertation, Universität Bielefeld (1997), https://wwwhomes.uni-bielefeld.de/achim/diss.ps.gz.
- [L] R. M. Low, Equality of outcome and Grundy periods in three-move subtraction games, arXiv:2612.36820v1 (2026).
- [W] M. D. Ward, A conjecture about periods in subtraction games, arXiv:1606.04029 (2016).
