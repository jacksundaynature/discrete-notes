# Error-correcting locating-dominating sets in the square grid: the minimum density is 2/3

2026-12-27 (version 2)

> **Status.** AMR-2026-209, version 2. An AI system from Anthropic wrote the original report. Google Gemini reviewed earlier drafts ([GEM-010](../../reviews/GEM-010-gemini-review-209.md), [GEM-013](../../reviews/GEM-013-gemini-review-209.md)). [ANS-1058](../../reviews/ANS-1058-codex-review-errld-square-209.md) (OpenAI Codex) confirmed the mathematical results of the version 2 draft, independently checked the certificate and small tori, and audited Lean definitions and statements without rebuilding. OpenAI Codex contributed the hand proof in Section 3A. Google Gemini reviewed that section with its boundary estimates and found it correct up to one missing reference in the case $`ABF`$, since added ([GEM-015](../../reviews/GEM-015-gemini-review-209.md)); Anthropic Claude checked its inequality with a separate program on all 5,188 admissible patterns and the cancellation on 60 random tori. The computer-assisted second proof uses Lemma 2. Lean checks the original rectangle bound, the minimum density on rectangles, Theorem 2, Lemma 1 on locally finite simple graphs and the second construction. The hand transfers, ball argument and small-torus table are outside the formalization. See Sections 6 and 10. No human has checked any proof, computation or citation. No peer review. Novelty is not claimed. The [journal version](https://doi.org/10.1142/S1793830925500491) has not been read and may contain a proof.

## Abstract

Jean and Seo (arXiv:2212.08193, Conjecture 1) conjectured that the minimum density of an error-correcting locating-dominating set in the infinite square grid is $`2/3`$. We prove this for their limsup over graph-distance balls. We give two proofs of the lower bound. The hand proof uses two polynomial functions and twelve cases up to reflection. The computer-assisted proof uses a table of 62 nonzero values. In both proofs differences between adjacent windows cancel on summation. They also give $`|S|\ge2mn/3`$ on every torus $`C_m\square C_n`$ with $`m,n\ge3`$. A diagonal construction attains equality in the plane and on tori with both periods divisible by three. Lean 4 checks Theorems 1 and 2 from detector reports using the table for the lower bounds.

## 1 Definitions and results

The square grid has vertex set $`\mathbb Z^2`$; two vertices are adjacent if they differ by $`(\pm1,0)`$ or $`(0,\pm1)`$. $`N(v)`$ and $`N[v]=N(v)\cup\lbrace v\rbrace`$ are the open and closed neighbourhoods. A set $`S`$ of vertices carries detectors. If there is an intruder at the vertex $`x`$, the detector $`w\in S`$ should report $`\tau_x(w)=2`$ if $`w=x`$, $`1`$ if $`w\in N(x)`$, and $`0`$ otherwise. Without an intruder every detector should report $`0`$; we write $`\tau_\emptyset`$ for this. The set $`S`$ is an *error-correcting locating-dominating set* (ERR:LD set) if the position of the intruder, or its absence, is determined by the reports even when at most one detector reports a wrong value.

Jean and Seo characterize these sets (arXiv:2212.08193v1, Corollary 2.2, quoted):

> A set $`S\subseteq V(G)`$ is an ERR:LD set if and only if the following are true: i. $`\forall v\in V(G),\ |N[v]\cap S|\ge3`$; ii. $`\forall v,u\in V(G)`$ with $`u\ne v`$, $`|((N(v)\cap S)\triangle(N(u)\cap S))-\lbrace v,u\rbrace|\ge3-|\lbrace v,u\rbrace\cap S|`$.

**Lemma 1.** This characterization holds in every simple graph.

*Proof.* Some word of reports is within one error of both $`\tau_x`$ and $`\tau_y`$ if and only if $`\tau_x`$ and $`\tau_y`$ differ in at most two detectors. Indeed, for zero or one disagreement take the first word. For two, change one differing entry of the first to the corresponding entry of the second. Conversely, disagreements lie in the union of the two sets of erroneous coordinates, even for infinitely many detectors. So $`S`$ is an ERR:LD set if and only if $`\tau_x`$ and $`\tau_y`$ differ in at least three detectors for all $`x\ne y`$ in $`V\cup\lbrace\emptyset\rbrace`$. The words $`\tau_v`$ and $`\tau_\emptyset`$ differ in the detectors of $`N[v]`$; this is condition i. Let $`u\ne v`$ be vertices. A detector at $`u`$ reports 2 for $`u`$ and 0 or 1 for $`v`$, so $`\tau_u`$ and $`\tau_v`$ differ there, and similarly at $`v`$. Another detector $`w`$ distinguishes $`u`$ and $`v`$ exactly if it is adjacent to exactly one of them. So the number of detectors in which $`\tau_u`$ and $`\tau_v`$ differ is

```math
\delta(u,v)=|\lbrace u,v\rbrace\cap S|+|((N(u)\triangle N(v))\cap S)\setminus\lbrace u,v\rbrace| ,
```

and $`\delta(u,v)\ge3`$ is condition ii. ∎

The lower bound uses necessity of i and ii. The constructions use sufficiency.

**Theorem 1.** Let $`S`$ be an ERR:LD set of the square grid, $`D`$ its complement, and $`m,n\ge1`$. Every rectangle $`R`$ of $`m\times n`$ vertices satisfies

```math
|D\cap R|\le\frac{mn}3+\frac{2m+3n+5}3\le\frac{mn}3+2(m+n),\qquad|S\cap R|\ge\frac{2mn-2m-3n-5}3 .
```

There is an ERR:LD set of density exactly $`2/3`$.

Jean and Seo ([JS, p. 7](https://arxiv.org/pdf/2212.08193#page=7)) use the upper density over graph-distance balls about a fixed vertex $`v`$,

```math
\limsup_{r\to\infty}\frac{|S\cap B_r(v)|}{|B_r(v)|},\qquad
B_r(v)=\lbrace w:d(v,w)\le r\rbrace .
```

In fact the rectangle estimate gives a lower limit of at least $`2/3`$ along every sequence of rectangles with both sides tending to infinity, uniformly in position. The diagonal set in Section 2 has exactly two detectors per three consecutive vertices in each row. For $`m=3k+j`$, $`0\le j<3`$, the remaining strip changes the count from $`2mn/3`$ by at most $`2n`$.

For balls, tile the plane by disjoint $`h\times h`$ squares with $`h=\lfloor\sqrt r\rfloor`$. Keep those wholly inside the ball. Every missed vertex inside has a vertex outside in the same tile, at distance at most $`2(h-1)`$. Hence the loss is at most $`|B_r|-|B_{r-2(h-1)}|=O(rh)`$ since $`|B_d|=1+2d(d+1)`$. The rectangle estimate costs $`O(1/h)`$ in density on the retained squares. Both errors tend to zero after normalization, proving the lower bound even for the liminf. Tiling instead by complete period rectangles of either construction in Section 2 leaves only $`O(r)`$ vertices uncovered and gives a limit of $`2/3`$. Thus the minimum under the source convention is $`2/3`$.

**Theorem 2.** Let $`m,n\ge3`$. Every ERR:LD set of the torus $`C_m\square C_n`$ has at least $`2mn/3`$ elements. If $`3`$ divides $`m`$ and $`n`$, the minimum is exactly $`2mn/3`$.

## 2 Upper bound

Let $`c(x,y)=(x-y)\bmod 3`$, $`D=\lbrace v:c(v)=2\rbrace`$ and $`S=\mathbb Z^2\setminus D`$, of density $`2/3`$. Two neighbours of a vertex $`v`$ have $`c=c(v)+1`$ and two have $`c=c(v)-1`$. Hence $`|N[v]\cap S|=4`$ if $`c(v)=2`$, and $`3`$ otherwise. This is condition i. We show $`\delta(u,v)\ge3`$. Let $`K=N(u)\cap N(v)`$.

- $`u,v`$ adjacent ($`K`$ is empty): $`\delta=|N[u]\cap S|+|N[v]\cap S|-|\lbrace u,v\rbrace\cap S|\ge3+3-2`$.
- $`u,v`$ not adjacent: $`\delta=|N[u]\cap S|+|N[v]\cap S|-2|K\cap S|\ge6-2|K\cap S|`$. This is at least 4 if $`|K\cap S|\le1`$. In particular it covers $`K`$ empty and $`v=u\pm(2,0)`$, $`u\pm(0,2)`$, where $`|K|=1`$.
- $`v=u+(1,1)`$, $`K=\lbrace u+(1,0),u+(0,1)\rbrace`$, with values $`c(u)+1`$ and $`c(u)-1`$. If $`c(u)=2`$, both are in $`S`$, $`|N[u]\cap S|=|N[v]\cap S|=4`$ and $`\delta=4`$. Otherwise one of the two is in $`D`$.
- $`v=u+(1,-1)`$, $`K=\lbrace u+(1,0),u+(0,-1)\rbrace`$, both with value $`c(u)+1`$, and $`c(v)=c(u)+2`$. If $`c(u)=1`$, then $`K\subseteq D`$. If $`c(u)=0`$, then $`c(v)=2`$ and $`\delta=3+4-4=3`$. If $`c(u)=2`$, then $`c(v)=1`$ and $`\delta=4+3-4=3`$.

The cases with $`v-u`$ replaced by $`u-v`$ follow by symmetry of $`\delta`$. ∎

**The set of density 2/3 is not unique.** Take no detector at the vertices with $`x\not\equiv2\pmod3`$ and $`y`$ even, and a detector everywhere else. This set of period $`3\times2`$ is also an ERR:LD set of density $`2/3`$.

*Proof.* Each even-row hole sees its two vertical neighbours and one horizontal detector. An even-row detector sees itself and both vertical neighbours. On odd rows all three horizontal positions detect. By the adjacent and nonadjacent counts above, only a diagonal pair with both common neighbours detecting needs checking. Its even-row common neighbour must be in column $`2\bmod3`$. The odd-row endpoint is in that column and has five detectors in its closed cross. Thus $`\delta\ge3+5-4=4`$. Each $`3\times2`$ period has four detectors. The adjacent holes distinguish this example from the diagonal one under grid symmetries. ∎

## 3 The window and two local inequalities

Let $`C=\lbrace1,2,3\rbrace\times\lbrace1,2\rbrace`$ and let $`W=\bigcup_{c\in C}N[c]`$, a set of 16 vertices:

```
y=3   .  o  o  o  .
y=2   o  C  C  C  o
y=1   o  C  C  C  o
y=0   .  o  o  o  .
     x=0  1  2  3  4
```

Let $`e_1=(1,0)`$, $`e_2=(0,1)`$ and $`L_i=\lbrace w\in W:w+e_i\in W\rbrace`$ (12 and 11 vertices). Call $`X\subseteq W`$ *admissible* if, with $`D=X`$ as the set of vertices without a detector, condition i holds at all $`v\in C`$ and $`\delta(u,v)\ge3`$ for all $`u\ne v`$ in $`C`$. These conditions involve only vertices of $`W`$. If $`S`$ is an ERR:LD set with complement $`D`$, then $`(D-t)\cap W`$ is admissible for every $`t\in\mathbb Z^2`$.

For the hand proof, proceed directly to Section 3A. The following lemma gives the alternative proof in Sections 4 and 5.

**Lemma 2** (computer-assisted). Let $`f`$ (on subsets of $`L_1`$) and $`g`$ (on subsets of $`L_2`$) be the functions of Section 7, with values in $`\lbrace-1,0,1\rbrace`$. Every admissible $`X`$ satisfies

```math
|X\cap C|+f(X\cap L_1)-f((X-e_1)\cap L_1)+g(X\cap L_2)-g((X-e_2)\cap L_2)\le2 .
```

*Proof.* `programs/check.py` goes through all $`2^{16}`$ subsets $`X`$ of $`W`$, keeps those that are admissible by the definition (5,188 subsets), and evaluates the left side with integers. The maximum is 2; 1,707 admissible sets attain it. ∎

Without $`f`$ and $`g`$ the inequality says that a $`2\times3`$ block has at most two vertices of $`D`$. This is false: it is only true on average.

## 3A A hand proof by transfers

OpenAI Codex contributed this proof. We use the definition of an admissible window from Section 3. The same summation will handle rectangles and tori. The idea is to count holes in the six central positions, then add differences that cancel between neighbouring windows. We choose the differences so that the corrected count is at most two even when the actual count is three or four.

### The window and its symmetries

Each letter in the diagram denotes a bit, equal to one for a hole (a vertex without a detector). The letters in the formulas for transfers refer only to the diagram. In counts such as $`|D\cap R_0|`$, $`D`$ still denotes the set of holes. We use $`k=A+B+C+D+E+F`$ for the number of central holes.

```text
          a  b  c
       y  D  E  F  s
       x  A  B  C  r
          z  t  u
```

For each of the six central positions take the closed cross formed by that position and its four neighbours. Condition i allows at most two holes in each such cross. Two diagonal centres have two common neighbours. Removing them from the union of the two closed crosses leaves the six positions where the reports differ. At most three of these six can be holes. In particular we have

```math
A+E+x+z+F+b\le3,\qquad B+F+A+t+c+s\le3
```

and the reflected inequalities. Write $`R`$ for reflection from left to right and $`U`$ for reflection from bottom to top. A superscript means substitution of the reflected letters.

On the left overlap (the four leftmost columns of the diagram) put

```math
\begin{aligned}
P&=xDb+yAt-AD+AE(x+z)+DB(y+a),\\
H&=P-P^\sigma ,
\end{aligned}
```

where $`\sigma`$ reflects just this overlap from left to right. It swaps $`(x,C),(y,F),(A,B),(D,E),(z,t),(a,b)`$. Equivalently,

```math
\begin{aligned}
H={}&xDb+yAt-AD+AE(x+z-F-b)\\
   &+DB(y+a-C-t)-CEa-FBz+BE .
\end{aligned}
```

On the bottom overlap (the three lowest rows) put

```math
\begin{aligned}
J(z,t,u;D,E,F)={}&B[t+(z+u)(1-t-E)-zu-zC-uA]\\
 &+xzC(1-t-u-r-F)+ruA(1-t-z-x-D),\\
V={}&J(z,t,u;D,E,F)-J(D,E,F;z,t,u).
\end{aligned}
```

The row $`x,A,B,C,r`$ stays fixed in the subtraction. Our correction is

```math
Q=H+H^R+V+V^U .
```

Write $`H_w,V_w`$ for evaluations in the window translated by $`w`$. Reading its left overlap after reflection $`R`$ reads the next window's left overlap in reverse column order. Since $`H^\sigma=-H`$, this gives $`(H^R)_w=-H_{w+e_1}`$. Reversing the two outer rows in the definition of $`V`$ likewise gives $`(V^U)_w=-V_{w+e_2}`$. Also $`U`$ interchanges the first two terms of $`P`$, fixes $`-AD`$ and interchanges $`AE(x+z)`$ with $`DB(y+a)`$, and $`R`$ interchanges the two last products of $`J`$ while preserving the bracket. Thus $`H^U=H`$ and $`V^R=V`$. The sum $`Q`$ is invariant under both reflections.

### The twelve cases

**Claim.** Every admissible window satisfies $`k+Q\le2`$.

The crosses at $`E,B`$ give $`k-A-C+b\le2`$ and $`k-D-F+t\le2`$. Adding gives $`k+B+E+b+t\le4`$. Thus four holes require the four corners, and three require at most one middle hole. With three corners we get $`ACD`$ up to reflection. If $`B`$ is the only middle hole, the cross at $`B`$ allows at most one of $`A,C`$ and the one at $`E`$ at most one of $`D,F`$. They must lie in opposite columns since $`ABD`$ and $`BCF`$ violate an end cross. This gives $`ABF`$. For two holes the same-row pairs give $`AB,AC`$, the vertical pairs $`AD,BE`$, and the remaining pairs $`AE,AF`$. A single hole is a corner or a middle hole.

The first column lists exactly the central bits equal to one. A product of bits is one precisely when every factor is one. The other columns follow by substitution in $`H,V`$ and their reflections.

| Central holes | $`H+H^R`$ | $`V+V^U`$ |
|---|---:|---:|
| $`\varnothing`$ | $`0`$ | $`0`$ |
| $`A`$ | $`yt`$ | $`ru(1-x-z-t)`$ |
| $`B`$ | $`0`$ | $`z+t+u-zt-zu-tu`$ |
| $`AD`$ | $`-1`$ | $`-tur-bcs`$ |
| $`AB`$ | $`0`$ | $`0`$ |
| $`AC`$ | $`0`$ | $`0`$ |
| $`AE`$ | $`x+z-b-c`$ | $`-1+2b+c-bc+ur(1-x-z)`$ |
| $`BE`$ | $`2`$ | $`-2-zu-ac`$ |
| $`AF`$ | $`yt+br`$ | $`y(c+s-1)+r(x+z-1)`$ |
| $`ACD`$ | $`-1`$ | $`0`$ |
| $`ABF`$ | $`-1`$ | $`0`$ |
| $`ACDF`$ | $`-2`$ | $`0`$ |

Here are the reductions. Whenever a cross contains two known holes, all its other bits vanish.

- **Zero or one.** With no central holes every term vanishes. With $`A`$ alone, the surviving terms are $`yt`$ and $`ru(1-x-z-t)`$. If $`t=1`$ the latter is nonpositive, and if $`t=0`$ the former vanishes. With $`B`$ alone only the bracket of the bottom $`J`$ survives. It gives $`j-\binom j2`$ for $`j=z+t+u`$, at most one for $`0\le j\le3`$.
- **Parallel pairs.** For $`AD`$ we have $`x=z=y=a=0`$, leaving $`-AD`$ and two nonpositive products. For $`AB`$ we have $`x=z=t=0`$ and $`ru=0`$ by the cross at $`C`$. For $`AC`$ we have $`t=0`$ and $`xz=ru=0`$ by the end crosses. Thus both sums vanish for $`AB`$ and $`AC`$. For $`BE`$ we have $`t=b=0`$. Each horizontal term is one, and the vertical terms are $`-1-zu`$ and $`-1-ac`$.
- **The pair $`AE`$.** The crosses at $`D,B`$ give $`y=a=t=0`$. The left and right terms become $`x+z-b`$ and $`-c`$. The bottom term is $`ur(1-x-z)`$, and the top term is $`b+c(1-b)-(1-b)`$. Hence
  ```math
  Q=-1+x+z+b(1-c)+ur(1-x-z).
  ```
  The diagonal tests at $`A,E`$ and $`C,E`$ give $`x+z+b\le1`$ and $`r+u+b\le2`$. If $`x+z=1`$, then $`b=0`$ and $`Q=0`$. Otherwise $`x+z=0`$, and at most one of $`b,ur`$ can be one, since $`b=1`$ forces $`r+u\le1`$. This proves $`Q\le0`$ even when $`b=c=1`$.
- **The pair $`AF`$.** The crosses at $`D,C`$ give $`ay=ru=0`$. Thus the left and right terms are $`yt,br`$, and the bottom and top terms are $`r(x+z-1),y(c+s-1)`$. The diagonal tests at $`A,E`$ and $`B,F`$ give $`x+z+b\le1`$ and $`t+c+s\le1`$. Therefore
  ```math
  Q=y(t+c+s-1)+r(x+z+b-1)\le0 .
  ```
- **Three or four.** For $`ACD`$, the crosses at $`A,D,B`$ give $`x=z=y=a=t=0`$, leaving $`-1-bcs`$. The cross at $`F`$ gives $`cs=0`$ since $`C=1`$. For $`ABF`$, the crosses at $`A,B,E`$ give $`x=z=t=b=0`$ and the cross at $`C`$ gives $`r=u=0`$. The diagonal test at $`B,F`$ gives $`c=s=0`$, leaving $`-1+ay=-1`$ by the cross at $`D`$. For $`ACDF`$ the end pairs force $`x,y,z,a,r,s,u,c`$ to vanish, and the middle crosses force $`t=b=0`$. Only the two negative end products remain.

In each row the sum of the two expressions is at most two minus the number of central holes. This proves the claim. ∎

### Boundary estimates

We will use $`|H|\le1`$ and $`A+B+C-V\le3`$. Reflections give the corresponding bounds at the other two edges.

Consider $`H`$ on the central square $`A,B,D,E`$. If one row has two holes, the crosses force the other row to have none. If both rows are nonempty, there is one hole in each. For $`AD`$ and $`BE`$ we get $`-1`$ and $`1`$, respectively, since the pair forces the other neighbours of both holes to vanish. For $`AE`$ we get $`x+z-F-b`$, with $`x+z+F+b\le1`$ by the diagonal test. The case $`DB`$ follows by $`U`$. If a row is empty then $`H=xDb+yAt-CEa-FBz`$. At most one positive and at most one negative product can be nonzero, since $`AD=BE=0`$.

For $`V`$, first let $`B=0`$. In the first $`J`$ the factor $`xzC=1`$ forces $`A=D=0`$ by the cross at $`A`$, so both products of the reverse $`J`$ vanish. The term left is $`1-t-u-r-F`$, between $`-1`$ and $`1`$ since $`u+r+F\le1`$ at $`C`$. The factor $`ruA=1`$ works by reflection. Interchanging the outer rows gives the same absolute bound when a product in the reverse $`J`$ is active. Otherwise $`V=0`$. Thus $`A+B+C-V\le3`$.

Now let $`B=1`$. The cross at $`B`$ gives $`A+C+t+E\le1`$. If $`E=1`$ then $`D=F=0`$ by the cross at $`E`$ and $`V=-1-zu`$, with $`A+B+C=1`$. If $`t=1`$ then $`A=C=0`$ and $`V=1-zu+DF\ge0`$. Finally let $`t=E=0`$. Both $`J`$ values lie in $`[0,1]`$. Indeed, when $`zC=uA=0`$ the first is $`z+u-zu`$. When $`zC=1`$, the bracket vanishes and the value is $`x(1-u-r-F)`$ by $`A=0`$, in $`[0,1]`$ by the cross at $`C`$. The case $`uA=1`$ follows by reflection, and swapping the outer rows gives the argument for the reverse value (the needed crosses at $`A,C`$ are preserved). Thus $`V\ge-1`$ in this last case and $`A+B+C\le2`$, as required.

### Counting a rectangle

Take $`n\ge2`$ and sum the claim over windows whose central blocks start in columns $`1,\ldots,p`$ and rows $`1,\ldots,q`$, where $`p=m+2`$ and $`q=n-1`$. In each row of windows the horizontal terms leave the left and right contributions, together at least $`-2`$. In each column of windows the vertical terms leave $`V`$ at the bottom and $`V^U`$ at the top.

We index a window by the position $`(i,j)`$ of its bottom left central bit. Let $`R_0`$ consist of columns $`3,\ldots,m+2`$ and rows $`1,\ldots,n`$. Each of its holes occurs in three horizontal positions. It occurs in two vertical positions except on the first and last rows, where it occurs only once. Let $`M`$ count the holes in the bottom triples of the first row of windows and the top triples of the last row, with multiplicity. This adds three occurrences for each boundary hole of the rectangle and possibly counts further holes outside it. Thus

```math
\begin{aligned}
6|D\cap R_0|&\le\sum_w k_w+M\\
&\le 2pq+2q+\sum_{i=1}^p\big[(A+B+C-V)_{i,1}+(D+E+F-V^U)_{i,q}\big]\\
&\le 2pq+2q+6p=2mn+4m+6n+6 .
\end{aligned}
```

For $`n=1`$ the trivial bound $`6|D\cap R_0|\le6m`$ suffices. Translation and division by six now give, for every rectangle,

```math
3|D\cap R|\le mn+2m+3n+3,\qquad
3|S\cap R|\ge2mn-2m-3n-3 .
```

This implies the rectangle estimates of Theorem 1, including the looser estimate since $`4m+3n\ge5`$. Together with Sections 1 and 2 it proves the density assertion. On the torus, Section 5 verifies admissibility of the lifted windows for all periods at least three. Summing $`k+Q\le2`$ over a period cancels both differences, giving $`6|D|\le2mn`$ and the lower bound of Theorem 2. ∎

## 4 Second proof of the rectangle bound using Lemma 2

Let $`p=m+2`$, $`q=n+1`$, $`T=\lbrace0,\dots,p-1\rbrace\times\lbrace0,\dots,q-1\rbrace`$, $`X_t=(D-t)\cap W`$ and $`h_i(t)=f_i((D-t)\cap L_i)`$, where $`f_1=f`$, $`f_2=g`$. Since $`L_i+e_i\subseteq W`$, we have $`(X_t-e_i)\cap L_i=(D-t-e_i)\cap L_i`$. So Lemma 2 for $`X_t`$ reads

```math
|X_t\cap C|+\sum_{i=1,2}\bigl(h_i(t)-h_i(t+e_i)\bigr)\le2 .
```

Sum over $`t\in T`$. The differences telescope along lines: for $`i=1`$ there are $`q`$ lines, for $`i=2`$ there are $`p`$. What remains is, for each line, a value of $`h_i`$ at its start minus one behind its end, at least $`-2`$. Hence

```math
\sum_{t\in T}|X_t\cap C|\le2pq+2q+2p=2mn+4m+6n+10 .
```

The left side is $`\sum_{c\in C}|D\cap(c+T)|`$. All six rectangles $`c+T`$ contain $`R=\lbrace3,\dots,m+2\rbrace\times\lbrace2,\dots,n+1\rbrace`$, of $`m\times n`$ vertices. So $`6|D\cap R|\le2mn+4m+6n+10`$, which is the first bound of Theorem 1. Taking the complement gives the detector bound. The looser estimate uses $`4m+3n\ge5`$. Translating $`S`$ gives the same for every rectangle of this size. With the upper bound of Section 2 this proves Theorem 1. ∎

**The order of the arguments matters.** The terms are $`f(X\cap L_1)-f((X-e_1)\cap L_1)`$ and the same for $`g`$. With the opposite signs the maximum in Lemma 2 is 6.

## 5 Tori

*Proof of Theorem 2, lower bound.* Let $`D`$ be the set of vertices without a detector on $`C_m\square C_n`$, $`\pi:\mathbb Z^2\to C_m\square C_n`$ the projection, and for a vertex $`t`$ of the torus let $`X_t=\lbrace w\in W:t+\pi(w)\in D\rbrace`$. We check that $`X_t`$ is admissible. Since $`m,n\ge3`$, $`\pi`$ is injective on $`N[c]`$, so condition i carries over. Let $`u\ne v`$ in $`C`$; then $`u'=t+\pi(u)`$ and $`v'=t+\pi(v)`$ are different. For each detector of the torus, other than $`u',v'`$, that is adjacent to exactly one of $`u',v'`$, say to $`u'`$, the corresponding neighbour of $`u`$ in the grid is not a neighbour of $`v`$ and is not $`u`$ or $`v`$. Different torus detectors have different lifts, and a detector at either endpoint lifts to that endpoint. This argument only needs injectivity on the six centres and on each closed cross, even at periods three and four. Hence $`\delta(u,v)`$ computed from $`X_t`$ is at least $`\delta(u',v')\ge3`$. Now $`(X_t-e_i)\cap L_i`$ equals $`X_{t+e_i}\cap L_i`$, so in the sum of either the inequality of Section 3A or Lemma 2 over all $`t`$ the differences cancel completely. This gives $`6|D|=\sum_t|X_t\cap C|\le2mn`$. ∎

*Upper bound.* Let $`3`$ divide $`m`$ and $`n`$ and $`S=\lbrace(x,y):x-y\not\equiv2\pmod3\rbrace`$. As in Section 2, $`|N[v]\cap S|`$ is 4 if $`c(v)=2`$ and 3 otherwise. If $`m,n\ge6`$, two vertices within two steps of each other in both coordinates have neighbourhoods as in the grid, and other pairs have disjoint closed neighbourhoods, so that $`\delta\ge6`$; hence Section 2 applies. Let $`m=3`$. The new coincidence is that $`u`$ and $`u+(1,0)`$ have the common neighbour $`w=u+(2,0)`$, and vertices $`u`$, $`u\pm(2,0)`$ are now adjacent. For such an adjacent pair $`u,v`$, $`\delta=|N[u]\cap S|+|N[v]\cap S|-|\lbrace u,v\rbrace\cap S|-2|\lbrace w\rbrace\cap S|`$. The three vertices $`u,v,w`$ have the three values of $`c`$, so two are in $`S`$: if $`w\in D`$, then $`\delta=3+3-2`$; if $`u`$ or $`v`$ is in $`D`$, then $`\delta=4+3-1-2`$. So $`\delta=4`$. If $`n=3`$, the same holds for $`u,u+(0,1)`$ with $`w=u+(0,2)`$; if $`m=n=3`$, both occur. Diagonal pairs get no further common neighbour, and the other pairs are as in Section 2. `check.py` tests all pairs for $`m,n\in\lbrace3,6,9,12\rbrace`$. ∎

**Small tori** (computation, `programs/torus.py`, complete search). For all $`3\le m\le n\le12`$ with $`mn\le36`$ the minimum is $`\lceil2mn/3\rceil`$, except for $`(m,n)=(3,4),(3,5),(3,7),(3,11),(4,4),(4,9)`$, where it is one larger. For $`(3,8)`$ the value $`2mn/3=16`$ is attained although 3 does not divide 8. So the condition in Theorem 2 is sufficient but not necessary. We have no formula for the other tori.

## 6 Checks

`bash run_checks.sh` (Python 3, standard library, about two minutes, most of it for the small tori). `check.py` does not use the program that found the inequality, and states the code conditions in the form of the four cases of Theorem 2.4 of the source paper.

- Lemma 2 as above.
- Of the 124 changes of one of the 62 values by $`\pm1`$, 122 violate the inequality.
- Stronger or weaker settings fail as they should: the bound 1 instead of 2; the same $`f,g`$ without the pair conditions; $`f=g=0`$; reversed signs.
- For the diagonal set of Section 2 the program checks the vertex condition and tests the pair conditions for $`u=(x,0)`$, $`x=0,1,2`$, and $`v`$ within distance 6 in each coordinate. The set $`x\equiv y\pmod 2`$ is rejected. For the second plane set, the program tests the six first vertices in one period and all nonzero offsets in $`[-6,6]^2`$. Periodicity covers translates, and pairs outside this range have disjoint closed neighbourhoods. On the tested tori both sets are checked at every pair.

`programs/find_certificate.py` (numpy, scipy) repeats the search for $`f`$ and $`g`$; the proof does not use it. We first computed the linear programming bound for distributions of patterns on rectangular windows with equal marginals on translated subwindows (floating point): 0.6 for 3 × 3, 0.662 for 4 × 4 and 2/3 for 5 × 4 (bounds on the density of $`S`$). The window $`W`$, the 5 × 4 rectangle without its corners, already gives 2/3, and an optimal dual solution is $`f,g`$. Optimization also helped find the coefficients in Section 3A. Its twelve cases verify the resulting rule by hand.

**Lean.** The files in `lean/` (Lean 4.33.1 with Mathlib) contain the following, with the axioms `propext`, `Classical.choice` and `Quot.sound` only, without `sorry`, `native_decide` or `bv_decide`.

- `correcting_iff`: on the square grid, the definition by detector reports is equivalent to conditions i and ii (Lemma 1). `Graph.correcting_iff` is the same for every locally finite simple graph.
- `lemma2`: Lemma 2, by kernel computation on all $`2^{16}`$ patterns.
- `lower_bound`: $`3\,|S\cap R|\ge2mn-2m-3n-5`$ for every $`m\times n`$ rectangle $`R`$ (the first bound of Theorem 1).
- `diag_correcting`, `diag_count`: the set of Section 2 is an ERR:LD set and has exactly $`2kn`$ elements in every $`3k\times n`$ rectangle.
- `min_density`: for every ERR:LD set and every $`\varepsilon>0`$ there is $`M`$ with $`|S\cap R|\ge(2/3-\varepsilon)mn`$ for every $`m\times n`$ rectangle with $`m,n\ge M`$, at any position; and some ERR:LD set has density exactly $`2/3`$ on the rectangles of width $`3k`$.
- `Torus.torusGraph_eq`: the graph used for the torus is the box product of the cycles $`C_m`$ and $`C_n`$.
- `Torus.torus_theorem`, `Torus.torus_minimum`: Theorem 2 for the definition by detector reports, with $`m,n\ge3`$: at least $`2mn/3`$ detectors, and minimum exactly $`2mn/3`$ if $`3`$ divides $`m`$ and $`n`$.
- `Second.second_correcting`, `Second.second_count`: the second set of Section 2 is an ERR:LD set and has exactly $`4kl`$ elements in every $`3k\times 2l`$ rectangle.

The Lean proof of Theorem 2 differs from Section 5. For the lower bound it pulls the set back to $`\mathbb Z^2`$, shows that the result is an ERR:LD set there, and sums Lemma 2 over a rectangle of $`km\times kn`$ vertices with $`k=m+n+1`$. In the bound for holes the error after division by $`k^2`$ is $`2(m+n)/k<2`$, and both $`6|D|`$ and $`2mn`$ are even. For the upper bound it checks the diagonal set on $`C_3\square C_3`$ by computation and transfers this along the covering $`C_m\square C_n\to C_3\square C_3`$; two distinct vertices with the same image have disjoint closed neighbourhoods because the five offsets $`0,\pm e_1,\pm e_2`$ are distinct modulo three.

The transfers of Section 3A, its sharper rectangle estimate, the table of minima of small tori and the density over balls are not in Lean. As a control, we removed one bit of one table of $`f`$ in a copy of `Certificate.lean`; the kernel then rejected two of its 16 blocks.

## 7 The functions f and g

A vertex $`(x,y)\in W`$ is written `xy`. All other subsets have value 0.

**f = 1** on these 13 sets:

```
{20 11 02}  {21 02 12}  {01 11 22}  {01 21 22}  {21 02 22}
{01 21 02 22}  {20 11 02 32}  {21 12 13}  {01 21 22 13}  {20 11 02 23}
{20 01 12 23}  {20 01 31 12 23}  {20 11 02 32 23}
```

**f = -1** on these 14 sets:

```
{20 21 12}  {11 31 12}  {21 31 12}  {10 21 32}  {11 12 32}
{20 11 12 32}  {11 31 12 32}  {11 22 32}  {31 22 13}  {10 31 22 13}
{01 31 22 13}  {10 01 31 22 13}  {10 21 32 13}  {10 21 02 32 13}
```

**g = 1** on these 17 sets:

```
{10 21}  {20 21}  {30 21}  {20 01 21}  {30 01 21}
{10 01 31}  {10 21 41}  {20 21 41}  {20 01 21 41}  {20 01 31 41}
{20 21 12}  {20 21 41 12}  {10 30 11 22}  {10 01 31 22}  {30 11 41 22}
{10 30 11 41 22}  {10 30 11 22 32}
```

**g = -1** on these 18 sets:

```
{21 12}  {20 01 31 12}  {21 41 12}  {01 11 22}  {21 22}
{30 21 22}  {01 21 22}  {30 01 21 22}  {01 11 41 22}  {21 41 22}
{01 21 41 22}  {21 32}  {01 21 32}  {11 41 32}  {20 11 41 32}
{20 31 12 32}  {10 20 31 12 32}  {20 01 31 12 32}
```

## 8 The source and earlier work

The conjecture (arXiv:2212.08193v1, page 11; fractions as in the PDF):

> To date, there is no proof of ERR:LD%(SQ) = 2/3, but our further examination strongly suggests that 2/3 is the tight bound. Therefore, we have the following conjecture, and we are working on the proof. **Conjecture 1.** ERR:LD(SQ) = 2/3.

In the same paper, Theorem 4.6 reads "24/37 ≤ ERR:LD%(SQ) ≤ 3/4" in the PDF, while the paragraph before it describes a set of density 2/3. The later version of the authors' paper on the king grid (arXiv:2201.09399v2, December 2024, Section 2) states the bounds for the square grid as $`[24/37,2/3]`$. It cites for these bounds D. Jean, S. Seo, Progress on fault-tolerant locating-dominating sets (2023, <https://doi.org/10.1142/S179383092250080X>), which we have not read. The source states the lower bound 24/37 without its proof ("due to the length"). The proofs here are self-contained.

The [journal version](https://doi.org/10.1142/S1793830925500491) has a [2025 public listing](https://www.researchgate.net/publication/389440294_Fault-tolerant_locating-dominating_sets_with_error-correction) and appeared in [volume 18, issue 3 (2026), article 2550049](https://dblp.org/rec/journals/dmaa/JeanS26). **We have not read the journal text. It may contain a proof.** The public abstract gives no square-grid value. We make no novelty claim.

**Searches for the original draft** (26 December 2026). DataCite: records related to arXiv:2212.08193 (none), full text "ERR:LD" (only the source), "error-correcting locating-dominating" (the source and arXiv:2307.16312, on open-locating-dominating sets). Two web searches for a proof of the density 2/3. Also: GitHub by arXiv number and topic, the 7 papers that Semantic Scholar lists as citing the source, and the abstract of Zenodo record 25166040 (several exact densities for related kinds of codes on lattices). We found no proof. These searches are not complete; in particular, several deposits on related problems appeared on Zenodo in late 2026.

**Method.** Lower bounds by sharing or discharging are usual for densities of codes in grids, and computer searches for such rules by linear programming are known (D. Stolee, arXiv:1409.5922, cited after the next paper; V. Salo and I. Törmä, Diddy, arXiv:2305.01375, Section 7.2). We used a similar window certificate in AMR-2026-051. No originality is claimed for the method.

## 9 Provenance

Jean and Seo posed the conjecture. An AI system from Anthropic wrote the original proofs, certificate search, checking programs, Lean files and report. OpenAI Codex found the polynomial transfers using optimization, supplied the hand proof and revised the report. Google Gemini and OpenAI Codex provided the reviews in Section 10.

## 10 Reviews and changes after them

[GEM-010](../../reviews/GEM-010-gemini-review-209.md) (Google Gemini, gemini-4-neon-high) read a draft that had Lemma 1, the diagonal set, Lemma 2 with its 62 values, the lower bound for $`(n-2)\times(n-1)`$ rectangles and a remark on large tori. Verdict: correct. It compared the source paper only through web search.

Added after GEM-010: Theorem 1 for all $`m\times n`$ rectangles with the proof of Section 4 rewritten, the second set of density 2/3, Theorem 2 with Section 5 (which replaces the remark on large tori), the programs for them, and the remark on signs. [GEM-013](../../reviews/GEM-013-gemini-review-209.md) confirmed these additions. It noted that the case $`m=n=3`$ was not spelled out in Section 5.

After GEM-013 the text clarified the two period-three directions in Section 5 and added Lean material. Version 2 extended the formalization with `Torus.lean`, `Lemma1.lean`, `Theorem2.lean` and `Second.lean`.

[ANS-1058](../../reviews/ANS-1058-codex-review-errld-square-209.md) (OpenAI Codex) reviewed the version 2 draft with bundle manifest SHA-256 beginning `3931cd2a`. Sections A and B checked the definitions, both constructions, the finite rectangle and density arguments and both torus bounds. The reviewer independently evaluated the printed 62 entries on all 5,188 admissible patterns, checked the controls, tested the constructions and recomputed all 20 small-torus minima. Section C audited the definitions and theorem statements in all six Lean files, including the additions to version 2, and read the generator. It did not reproduce the build, the axiom output or the mutation test. Section D compared the preprints and bibliographic records. The journal text remained inaccessible. The reviewer judged both theorems correct.

Section E of that report proposed the hand proof. A subsequent derivation by the same AI system found a false intermediate assertion in case $`AE`$. The pattern with holes exactly $`A,E,b,c`$ has at most two holes per cross and at most three on each diagonal support. The other pairs are covered by the counts in Section 2. Section 3A retains the product $`bc`$ and uses the diagonal test at $`C,E`$. The same system added a boundary argument that improves the constant from five to three. A separate enumeration of all 65,536 windows from detector reports confirmed both table columns, both reflections and the boundary estimates on the 5,188 admissible patterns. The values $`k+Q=0,1,2`$ occurred 1,135, 2,070 and 1,983 times respectively. These calculations are separate from the bundled certificate programs.

After that review we also made the density convention and ball estimate explicit, expanded the one-error and periodic-set proofs, clarified the torus and Lean arguments, and updated the source dates, status and review history. These revisions have had no further independent review. The Lean files, certificate and original Python programs are unchanged.

## References

- [JS] D. C. Jean, S. J. Seo, Fault-tolerant locating-dominating sets with error-correction, arXiv:2212.08193.
- [JSK] D. C. Jean, S. J. Seo, Fault-tolerant locating-dominating sets on the infinite king grid, arXiv:2201.09399.
- AMR-2026-051: [Error-detecting identifying codes](../error-detecting-identifying-codes/paper.md).

[GEM-015](../../reviews/GEM-015-gemini-review-209.md) (Google Gemini) then read the whole paper with Section 3A as its main subject and recomputed both columns of the table. Verdict: correct, with one omission: the case $`ABF`$ did not cite the cross at $`C`$. That reference has been added. The two references on automated discharging in Section 8 were added before this review.

## Changes

- 2026-12-26 (version 1): first version.
- 2026-12-26 (version 2): Theorem 2, Lemma 1 on locally finite graphs and the second set of density 2/3 are also checked in Lean 4.
- 2026-12-26 (version 2, revised after [ANS-1058](../../reviews/ANS-1058-codex-review-errld-square-209.md)). The review confirmed the two theorems, independently checked the printed certificate and small tori, audited Lean statements without a build and compared the sources. After the review we added the corrected hand proof by OpenAI Codex with explicit rectangle bounds, the ball-density convention and proof, the second construction by hand, and clarifications on report distance, periodic checks, Lean, the journal issue and review scope. The transfer proof and the new rectangle constant have no Lean formalization.
