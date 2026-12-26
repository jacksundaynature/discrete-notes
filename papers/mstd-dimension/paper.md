# How small can an MSTD set of dimension $`d`$ be?

2026-12-24 (version 1)

> **Status.** AMR-2026-032. Written by an AI system (Anthropic Claude). A second AI system (OpenAI Codex) reviewed the notes and programs behind the results (reports [ANS-469](../../reviews/ANS-469-codex-mstd-dim.md), [ANS-471](../../reviews/ANS-471-codex-mstd-prior.md), [ANS-485](../../reviews/ANS-485-codex-mstd-lower.md), [ANS-486](../../reviews/ANS-486-codex-mstd-m3-13.md)) and then the whole text ([ANS-497](../../reviews/ANS-497-codex-mstd-paper.md)). The last report found the claims correct and one small gap, the case $`k=0`$ in Section 5; its repair is included. After that report only this repair, the status lines, file names and formatting were changed. Theorem 2 and the value $`m(2)=11`$ are computer-assisted. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed; where we say that something was not found, we name the places searched.

## Abstract

A finite set $`A`$ in a torsion-free abelian group is an MSTD set if $`|A+A|>|A-A|`$. Let $`m(d)`$ be the smallest size of an MSTD set of affine dimension $`d`$. It is known that $`m(1)=8`$ (Hegarty) and $`m(2)=11`$ (Zhu; the example is due to Wilcox). We prove that $`2d-64\sqrt d\le m(d)\le(16/3)d+O(1)`$. The upper bound glues blocks along a common line. The lower bound counts coincidences among the differences and sums of $`A`$ with $`d+1`$ independent points of $`A`$. We also show $`13\le m(3)\le15`$, where the lower bound uses a finite search, and $`m(4)\le21`$. For sets that are symmetric except for one point we prove $`|A|\ge3(d-1)+1`$. Finally, we report a Lean 4 proof of a theorem of Zhu: there are infinitely many affine classes of MSTD sets of $`k`$ integers for every $`k\ge11`$.

## 1. Results

All sets are finite subsets of rational vector spaces. The *dimension* of $`A`$ is the dimension of its affine hull; $`A`$ need not generate a given lattice. A symmetric set, $`A=c-A`$, has $`|A+A|=|A-A|`$, so it is not an MSTD set.

**Theorem 1.**

- (a) $`m(d)\le\frac{16}3d+O(1)`$ for $`d\to\infty`$; more precisely $`m(3t+1)\le16t+5`$, $`m(3t+2)\le16t+11`$, $`m(3t+3)\le16t+17`$ for $`t\ge1`$, and $`m(d)\le6d-1`$ for all $`d\ge2`$;
- (b) $`m(d)\ge2d-64\sqrt d`$ for all $`d\ge1`$.

So $`2\le\liminf m(d)/d\le\limsup m(d)/d\le16/3`$. The constant 64 is not optimised, and (b) says nothing for $`d\le1024`$, where the bound is not positive. Its content is asymptotic.

**Theorem 2** (computer-assisted lower bound). $`13\le m(3)\le15`$.

**Theorem 3.** If $`A=P\cup\lbrace e\rbrace`$ is an MSTD set of dimension $`d`$, with $`P=c-P`$ and $`e\notin P`$, then $`|A|\ge3(d-1)+1`$.

**Remark (two notions of dimension).** The *Freiman dimension* of $`A`$ is the largest dimension of a set with the same pattern of equalities $`a+b=a'+b'`$; it can be larger than the dimension of $`A`$. It is the dimension used in Appendix B of [3]. A set of the largest dimension has the same $`|A+A|`$ and $`|A-A|`$, and generic projections lower the dimension without changing the pattern. So $`m(d)`$ is also the smallest size of an MSTD set of Freiman dimension at least $`d`$, and it is nondecreasing in $`d`$.

| $`d`$ | 1 | 2 | 3 | 4 | 7 | 10 |
|---|---|---|---|---|---|---|
| $`m(d)`$ | 8 | 11 | 13–15 | $`\le21`$ | $`\le37`$ | $`\le53`$ |

We conjecture that $`m(3)=15`$. We do not know the limit of $`m(d)/d`$, or whether it exists.

## 2. Earlier work

- **Hegarty [1]**: no MSTD set has fewer than eight elements, and there is one of size eight up to affine maps. So $`m(1)=8`$.
- **Wilcox [2]**: a log file of 2013-06-27 lists planar MSTD sets, the first with eleven points. So $`m(2)\le11`$.
- **Zhu [3]** (2026-12-16): let $`H(k)`$ be the number of MSTD sets of $`k`$ integers up to affine equivalence. Main Theorem 1 gives $`H(k)=0,1,9,44,\infty`$ for $`k\le7`$, $`k=8`$, $`9`$, $`10`$, and $`k\ge11`$. It answers questions of Hegarty [1] and Nathanson [4]. By its Proposition 6 and Appendix B, a finite $`H(k)`$ means that no MSTD set of size $`k`$ has dimension at least two, so $`m(2)=11`$. We proved the same theorem before we knew of [3], but later than [3]; Section 8 says what remains of that work.
- **Zhu [3], the criterion**: Lemma 4 below is Zhu's. The sufficient direction is the construction principle in Section 6 of [3]. The algebra of the other direction is in the proof of Proposition 2 of [3].
- **Herrmann [5]** classifies small MSTD sets in arbitrary fields, up to size nine.
- **Kim and Miller [6]** construct generalised MSTD sets in $`\mathbb Z^d`$. We have read only its abstract.
- **Nathanson [8]** proves that every finite set of real numbers is Freiman isomorphic to a set of integers (Theorem 5). With Hegarty's theorem it follows that an MSTD set of real numbers has at least eight elements, and that one with eight elements is Freiman isomorphic to $`\lbrace0,2,3,4,7,11,12,14\rbrace`$ (Theorem 6). Every Freiman isomorphism from this set into a 2-divisible group is an affine map (Theorem 7).
- **Difference sets and dimension**: Freiman, Heppes and Uhrin proved $`|A-A|\ge(d+1)|A|-d(d+1)/2`$. For fixed $`d\ge4`$, Mudgal [9] proved $`|A-A|\ge(2d-2+\frac1{d-1})|A|-O_d(|A|^{1-\delta})`$ with $`\delta=\delta(d)>0`$. Conlon and Lim [7] proved the sharp bound $`|A-A|\ge(2d-2+\frac1{d-1})|A|-(2d^2-4d+3)`$ when $`|A|`$ is large in terms of $`d`$; Stanchescu had conjectured it for all finite $`A`$. None of these gives Theorem 1(b) when combined with $`|A+A|\le n(n+1)/2`$, $`n=|A|`$. For the first, the gap between the two bounds is $`(n-d)(n-d-1)/2\ge0`$. The last two concern $`|A|`$ large in terms of $`d`$. Even if the bound of [7] held for all sizes, it would stay below $`n(n+1)/2`$ for every $`n`$ when $`d\ge3`$ (Codex, ANS-485). The proof below compares sums and differences together.

In [3] we did not find $`m(d)`$ for $`d\ge3`$, an example of dimension three, the gluing lemma, or Theorems 1 and 3. We also did not find them with web searches, DataCite and arXiv on 2026-12-24, and a separate search by Codex did not find Theorem 1(b) or a stronger general bound. These are statements about our searches only. We have not read Ruzsa's paper on sums of sets in several dimensions or Stanchescu's papers.

## 3. Symmetric sets with one more point

**Lemma 4** (Zhu [3]). Let $`P=-P\ne\varnothing`$, $`e\notin P`$ and $`A=P\cup\lbrace e\rbrace`$. Then $`A`$ is an MSTD set if and only if

- (i) $`2e\notin P+P`$, and
- (ii) every $`p\in P`$ occurs in a triple $`p+q+r=e`$ with $`q,r\in P`$.

In this case $`|A+A|=|A-A|+1`$.

*Proof.* Let $`T=(P+P)\cup(P+e)`$. Then $`A+A=T\cup\lbrace2e\rbrace`$. Since $`0\in P+P`$, we have $`A-A=T\cup(P-e)`$. So $`A`$ is an MSTD set if and only if $`2e\notin T`$ and $`P-e\subseteq T`$, and then the excess is one. As $`e\notin P`$, $`2e\notin P+e`$. If $`p-e=q+e`$, then $`2e=p-q\in P+P`$. So under (i) the second condition says $`P-e\subseteq P+P`$, which is (ii). $`\square`$

**Lemma 5** (gluing). Let $`(P_i,e)`$, $`i=1,\dots,t`$, satisfy (i) and (ii) in spaces $`V_i`$ of dimension $`d_i`$, with $`e\ne0`$. Let $`V`$ be the sum of the $`V_i`$ amalgamated along $`\mathbb Qe`$; its dimension is $`1+\sum(d_i-1)`$. If all sets $`P_i\cap\mathbb Qe`$ are equal, then $`(\bigcup P_i,e)`$ satisfies (i) and (ii).

*Proof.* (ii) holds inside each $`P_i`$. Suppose $`2e=p+q`$ with $`p\in P_i`$, $`q\in P_j`$, $`i\ne j`$. Then $`p=2e-q\in V_i\cap V_j=\mathbb Qe`$. So both points lie on $`\mathbb Qe`$, hence both in $`P_i`$, against (i) for $`P_i`$. $`\square`$

### Proof of Theorem 1(a)

**Block of dimension 2.** Let $`e=(3,0)`$ and let $`P`$ consist of $`\pm x_1,\dots,\pm x_5`$ with
```math
x_1=(5,0),\;x_2=(7,0),\;x_3=(3,1),\;x_4=(-1,1),\;x_5=(-5,1).
```
Condition (ii) follows from
```math
2x_1-x_2=-x_1+x_3-x_5=x_2-x_4+x_5=x_2-x_3+x_4=e.
```
With $`e`$ this is Wilcox's set up to an affine map.

**Block of dimension 4.** Let $`e=(3,0,0,0)`$ and let $`P`$ consist of $`\pm x_1,\dots,\pm x_{10}`$ with

$`x_1=(-4,-1,0,0)`$, $`x_2=(2,0,0,-1)`$, $`x_3=(-2,-1,1,-1)`$, $`x_4=(2,-1,1,-1)`$, $`x_5=(-5,-1,0,-1)`$,
$`x_6=(1,1,0,1)`$, $`x_7=(-6,-1,0,0)`$, $`x_8=(6,-1,1,-1)`$, $`x_9=(5,0,0,0)`$, $`x_{10}=(7,0,0,0)`$.

Condition (ii) follows from the eight identities (found by Codex and by us)
```math
\begin{aligned}e&=2x_9-x_{10}=x_7-x_1+x_9=x_4-x_8+x_{10}=x_5+x_6+x_{10}\\&=x_8-x_3-x_9=x_1+x_2-x_5=x_3-x_4+x_{10}=-x_2-x_6-x_7.\end{aligned}
```

In both blocks (i) is a finite check, and the points on $`\mathbb Qe`$ are $`\pm5`$ and $`\pm7`$ times the first unit vector. Off this line there are 6 and 16 points. Gluing $`t`$ blocks of dimension 4 and $`j`$ blocks of dimension 2 gives an MSTD set of dimension $`1+3t+j`$ with $`5+16t+6j`$ points. $`\square`$

We computed the sizes for some of these sets. The pair $`(|A+A|,|A-A|)`$ is $`(182,181)`$, $`(566,565)`$ and $`(1166,1165)`$ for $`t=1,2,3`$ and $`j=0`$.

### An example of dimension 3

Let $`e=(1,0,0)`$ and let $`P`$ consist of $`\pm x_1,\dots,\pm x_7`$ with

$`x_1=(1,-2,2)`$, $`x_2=(1,0,-2)`$, $`x_3=(1,2,0)`$, $`x_4=(3,0,2)`$, $`x_5=(5,0,-2)`$, $`x_6=(5,0,0)`$, $`x_7=(5,2,-2)`$.

Then $`2e\notin P+P`$ and
```math
e=x_3+x_5-x_7=x_1+x_7-x_6=x_2+x_6-x_5=x_6-x_2-x_4=x_4-x_1-x_3 .
```
So $`m(3)\le15`$. Here $`|A+A|=96`$ and $`|A-A|=95`$.

## 4. Proof of Theorem 3

We may take $`P=-P`$; then $`e\ne0`$, since $`A`$ is not symmetric. Work in the quotient $`V/\mathbb Qe`$, of dimension $`d-1`$. Let $`m'`$ be the number of pairs $`\pm p`$ of $`P`$ outside $`\mathbb Qe`$; their images span the quotient. Choose triples $`p+q+r=e`$ one after another, each containing a pair that no earlier triple contains, until all $`m'`$ pairs are covered. A triple does not contain both $`p`$ and $`-p`$, because the third point would be $`e\notin P`$. So a new pair has a nonzero coefficient, and the chosen relations are independent. A triple covers at most three pairs, so there are at least $`m'/3`$ relations. Hence $`d-1\le2m'/3`$ and $`|A|\ge2m'+1\ge3(d-1)+1`$. $`\square`$

## 5. Proof of Theorem 1(b)

Let $`A`$ be an MSTD set of dimension $`d`$ with $`n`$ points. Let $`I\subset A`$ be a set of $`D=d+1`$ affinely independent points, $`X=A\setminus I`$ and $`k=|X|`$. If $`k\ge D`$ then $`n\ge2D`$, so let $`k\lt D`$. If $`k=0`$, then $`A=I`$ and $`|A-A|-|A+A|=D(D-1)+1-\frac12D(D+1)=\frac12(D-1)(D-2)\ge0`$, so $`A`$ is not an MSTD set. Hence $`1\le k\lt D`$. (Codex added the case $`k=0`$ in ANS-497.) Letters $`a,b,c,i,i'`$ denote elements of $`I`$. The sums $`a+b`$ of unordered pairs are distinct, and so are the differences $`a-b`$ with $`a\ne b`$.

**Two graphs on $`X`$.** Let $`G`$ have the edges $`xx'`$, $`x\ne x'`$, with $`x+x'\in I+I`$, and let $`\alpha`$ be their number. Let $`W=X-I`$ and, for $`w\in W`$, $`C_w=\lbrace x\in X:x-w\in I\rbrace`$. Put $`\beta=kD-|W|=\sum_w(|C_w|-1)`$. Choose a spanning tree on every $`C_w`$, and let $`F`$ be the union of these trees. If $`x,x'\in C_w`$ are distinct, then $`x-x'=i-i'`$ determines $`i`$, $`i'`$ and $`w`$. So the trees have no common edge, and $`F`$ has $`\beta`$ edges.

**Step 1.** $`|A-A|\ge D(D-1)+1+2kD-2\beta-4\alpha-6k`$.

*Proof.* $`A-A`$ contains $`I-I`$, $`W`$ and $`-W`$. If $`x-i=a-c`$, then $`x=i+a-c`$ with $`c\ne i,a`$, since $`x\notin I`$. So $`x`$ determines $`\lbrace i,a\rbrace`$, and $`|W\cap(I-I)|\le2k`$. The same holds for $`-W`$. If $`x-i=i'-x'`$, then $`x+x'=i+i'`$. An edge of $`G`$ gives at most four such values, and a point $`x=x'`$ at most two. So $`|W\cap(-W)|\le4\alpha+2k`$. $`\square`$

**Step 2.** $`|A+A|\le D(D+1)/2+kD+k(k+1)/2-\alpha`$. Count $`I+I`$, $`X+I`$, and the sums in $`X+X`$ that are not in $`I+I`$.

Since $`|A+A|>|A-A|`$, Steps 1 and 2 give
```math
\tfrac12D^2+kD-\tfrac12k^2<3\alpha+2\beta+\tfrac32D+\tfrac{13}2k-1.\qquad\text{(1)}
```

**Step 3.** Let $`N(x)`$ be the set of neighbours of $`x`$ in $`G`$.

- (i) *At most $`2|N(x)|`$ edges of $`F`$ have both ends in $`N(x)`$.* Each $`x'\in N(x)`$ is $`a+c-x`$ for a unique $`\lbrace a,c\rbrace`$. Let $`x'\in C_w`$, $`w=x'-i`$. If $`i\in\lbrace a,c\rbrace`$, then $`w`$ is $`c-x`$ or $`a-x`$. If not, then $`w+x=a+c-i`$ determines $`a,c,i`$, so $`w`$ does not have the first form, and $`x'`$ is the only point of $`C_w\cap N(x)`$. So if $`C_w\cap N(x)`$ has two points, then $`w=c-x`$ for some $`c`$, and it consists of the $`x'`$ whose pair contains $`c`$. A forest on this set has fewer edges than points, and each $`x'`$ is counted for at most two $`c`$.
- (ii) *$`G`$ has at most $`k^2`$ triangles.* Count triangles $`xyz`$ with a chosen root $`x`$. Let $`x+y=S_3`$, $`x+z=S_2`$, $`y+z=S_1`$ with $`S_j\in I+I`$, so $`2x=S_2+S_3-S_1`$. Let $`t`$ be the number of summands of $`S_1`$ that cancel.
  - If $`t=0`$, then $`x`$ determines $`S_1`$ and the four summands of $`S_2+S_3`$. There are at most three triangles for each $`x`$.
  - If $`t=1`$, let $`a`$ be the cancelled summand; it is in $`S_2`$ or $`S_3`$, say in $`S_3=x+y`$. The other summand of $`S_1`$ is determined by $`x`$. So $`x`$, $`y`$ and one of the two summands of $`S_3`$ determine the triangle. There are at most $`2g(x)`$ triangles for each $`x`$, where $`g(x)=|N(x)|`$.
  - If $`t=2`$, then $`2x=c+c'`$, and $`c\ne c'`$ since $`x\notin I`$. As $`x\ne y,z`$, we have $`S_1\ne S_2,S_3`$. So, up to exchanging $`c`$ and $`c'`$, $`S_1=f+h`$, $`S_3=f+c`$, $`S_2=h+c'`$ and $`y=f+\frac12(c-c')`$. Here $`f\ne c'`$ since $`y\ne x`$. So the coordinates of $`y`$ are $`1,\frac12,-\frac12`$ or $`\frac32,-\frac12`$, and $`y`$ determines $`c`$, $`c'`$ and $`x`$. There are at most $`k(k-1)`$ rooted triangles of this kind.

  Every triangle has three roots, so their number is at most $`\frac13(3k+2\sum g(x)+k(k-1))\le k^2`$, because $`\sum g(x)\le k(k-1)`$.
- (iii) *$`G`$ and $`F`$ have at most $`4k`$ common edges.* Let $`x+x'=a+c`$ and $`x-x'=i-i'`$. Then $`2x=a+c+i-i'`$. If $`i'\ne a,c`$, then $`x`$ determines $`i'`$ and the multiset $`\lbrace a,c,i\rbrace`$, so there are at most three choices for each $`x`$. If $`i'=a`$, then $`x=\frac12(c+i)`$ and $`x'=a+\frac12(c-i)`$, and $`x'`$ determines the edge as in (ii).

**Step 4.** $`3\alpha+2\beta\le k^2-\alpha+12k^{3/2}+8k`$.

*Proof.* Remove from $`F`$ its common edges with $`G`$, and call the rest $`F'`$; it has at least $`\beta-4k`$ edges. Let $`g(y)`$ and $`f(y)`$ be the degrees of $`y`$ in $`G`$ and $`F'`$, and $`s(y)=k-g(y)-f(y)\ge0`$. For an edge $`xy`$ of $`G`$ let $`\tau(x,y)`$ be the number of common points of $`N(x)`$ and the neighbourhood of $`y`$ in $`G\cup F'`$. Then $`s(y)\ge g(x)-\tau(x,y)`$. The sum of $`\tau(x,y)`$ over ordered edges is at most six times the number of triangles of $`G`$ plus $`2\sum_x2g(x)`$, by (i). So it is at most $`6k^2+8\alpha\le10k^2`$. Call $`y`$ *big* if $`g(y)\ge\sqrt k`$. At most $`k\sqrt k`$ edges of $`G`$ have an end that is not big. For big $`y`$, average over $`x\in N(y)`$ and then sum over $`y`$:
```math
\sum_ys(y)\ \ge\sum_{\substack{xy\in G\\x,y\text{ big}}}\Bigl(\frac{g(x)}{g(y)}+\frac{g(y)}{g(x)}\Bigr)-\frac{10k^2}{\sqrt k}\ \ge\ 2(\alpha-k^{3/2})-10k^{3/2}=2\alpha-12k^{3/2}.
```
Since $`3g+2f=2k-2s+g`$, summing over $`y`$ and halving gives
```math
3\alpha+2|F'|=k^2-\sum_ys(y)+\alpha\le k^2-\alpha+12k^{3/2}.\qquad\square
```

**End of the proof.** By (1) and Step 4, and $`k\lt D`$,
```math
\tfrac12(D-k)(D+3k)=\tfrac12D^2+kD-\tfrac32k^2<12k^{3/2}+\tfrac{29}2k+\tfrac32D<12D^{3/2}+16D.
```
Since $`D+3k\ge D`$, this gives $`D-k\lt 24\sqrt D+32`$. So $`n=D+k>2D-24\sqrt D-32=2d-24\sqrt{d+1}-30\ge2d-64\sqrt d`$. $`\square`$

**Remark.** The leading terms of this count cannot give a constant larger than 2. The symmetric set $`\lbrace\pm v_1,\dots,\pm v_d\rbrace`$, with independent $`v_i`$, has dimension $`d`$ and $`2d`$ points. With $`I=\lbrace v_1,-v_1,v_2,\dots,v_d\rbrace`$ we have $`\alpha=0`$ and $`\beta=\binom{d-1}2`$, and both sides of (1) are $`d^2`$ up to $`O(d)`$. This set is balanced, so it does not show that the constant 2 is best possible for MSTD sets. We expect a larger constant, and by analogy with Theorem 3 perhaps at least 3, but this is only a guess. A result on the stability of sets close to equality in (1) would be one possible way to it.

## 6. Large centres in dimension at least three

For $`s\in A+A`$ let $`r(s)`$ be the number of $`(a,b)\in A^2`$ with $`a+b=s`$.

**Lemma 6.** Let $`w(r)=(r-2)(r-4)-3\cdot\mathbf1[r\text{ odd}]`$. If $`A`$ is an MSTD set of dimension at least three and $`|A|=n`$, then
```math
\sum_{r(s)\ge6}w(r(s))\ge\frac{2n^2-26n+108}3 .
```

*Proof.* Let $`S=|A+A|`$. Exactly $`n`$ of the $`r(s)`$ are odd, those with $`s=2a`$, and $`\sum r(s)=n^2`$. We have $`r^2\le6r-8+3\cdot\mathbf1[r\text{ odd}]`$ for $`1\le r\le5`$, and $`r^2=6r-8+3\cdot\mathbf1[r\text{ odd}]+w(r)`$ for all $`r`$. So $`E=\sum r(s)^2\le6n^2+3n-8S+\Sigma`$, where $`\Sigma`$ is the sum in the lemma. On the other hand $`E=n^2+2\sum_{j=1}^t\delta_j^2`$, where $`\delta_1,\dots,\delta_t`$ are the multiplicities of the differences up to sign. Their sum is $`N=n(n-1)/2`$. The vertices of the convex hull of $`A-A`$ come in at least three pairs $`\pm v`$, and a vertex has multiplicity one. For the other $`t-3`$ differences use $`\delta^2\ge5\delta-6`$ or $`\delta^2\ge7\delta-12`$, which hold for all integers. With $`t\le(S-2)/2`$ we get $`\Sigma\ge2S-8n+24`$ and $`\Sigma\ge2n^2-10n+60-4S`$. Add twice the first to the second. $`\square`$

The right-hand side is positive and $`w`$ is increasing for $`r\ge6`$. So there is always a centre with $`r(s)\ge6`$, and if the largest $`r(s)`$ is $`p`$, there are at least $`(2n^2-26n+108)/(3w(p))`$ centres with $`r(s)\ge6`$. For $`n=12`$ this gives at least 4, 3 and 2 centres for $`p=6,7,8`$.

## 7. No example of dimension three with at most twelve points

Let $`A`$ be an MSTD set of dimension at least three, let $`p=\max r(s)`$, and move the centre to $`0`$. Then $`A=P\cup E`$ with $`P=-P`$, $`|P|=p`$ and $`6\le p\le|A|-1`$. Let $`T=(P+P)\cup(P+E)`$. Then
```math
|A+A|-|A-A|=|(E+E)\setminus T|-|(A-E)\setminus T|.\qquad\text{(2)}
```

**The search.** Start with free variables for the pairs of $`P`$ and the points of $`E`$. A state is a quotient of this free space with a list of *marked* differences, which are required to lie outside $`T`$ and to be pairwise distinct. Take the next difference $`a-e`$ ($`a\in A`$, $`e\in E`$) that is not in $`T`$ and not equal to a marked one. Either it equals an element of $`T`$, or it equals a marked difference, or it is marked. The first two cases add a linear relation. Drop a state if two points of $`A`$ coincide, if some $`r(s)`$ exceeds $`p`$, if the condition on the marks fails, if the number of marks reaches $`|(E+E)\setminus T|`$, or if the dimension falls below three. Under a quotient map $`|(E+E)\setminus T|`$ cannot increase. So the path that is true for $`A`$ is not dropped, and it ends at a state whose generic configuration is an MSTD set. It is enough to test the generic configuration of every state. In dimension four only one more relation is allowed, and the program lists the relations that can remove enough differences at once.

**Centres first.** For twelve points and $`p=8,7,6`$ the search starts from smaller quotients. By Lemma 6 there are at least 1, 2 and 3 further centres with $`r(s)\ge6`$. Each has three disjoint pairs with the same sum. We impose the equations for one further centre if $`p=8`$ and for two if $`p=7`$ or $`6`$, up to the symmetries of the labels, and then run the same search.

**Arithmetic.** The programs work modulo a prime. The relations are signed sums of at most four points, and by Hadamard's inequality the minors that matter are smaller than the prime. For twelve points the rows have norm at most $`\sqrt{10}`$ (a row $`\pm4e_i`$ can be replaced by $`e_i`$) and the ranks are at most seven, so the minors are at most $`10^{7/2}\lt 3163`$; the prime is 16381. So dependence modulo the prime is the same as over $`\mathbb Q`$.

| points | $`p`$ | further centres imposed | states | MSTD sets found |
|---|---|---|---|---|
| 12 | 11 | 0 | 2,740 | 0 |
| 12 | 10 | 0 | 807,542 | 0 |
| 12 | 9 | 0 | 579,505 | 0 |
| 12 | 8 | 1 | 897,686 | 0 |
| 12 | 8 | 0 | 15,350,662 | 0 |
| 12 | 7 | 2 | 256,049 | 0 |
| 12 | 6 | 2 | 6,875,463 | 0 |

`SEARCH.md` gives the details of the search. The second row for $`p=8`$ repeats that case without Lemma 6. Its count is a sum over ten parts, each of which repeats a small common beginning. The programs are `programs/flat5.cpp` (no imposed centres) and `programs/flat6.cpp`.

The same search without imposed centres finds nothing for eleven points and $`p=6,\dots,10`$. No MSTD set with at most ten points has dimension two or more, by [3] and by our own search. So $`m(3)\ge13`$, and with Section 3 this proves Theorem 2.

**Controls.** With dimension one allowed, the programs find the 9 classes of nine integers and the 44 classes of ten integers in [3]. The centre-first programs find exactly those classes that have enough further centres, in all twelve settings tried. In dimension three, with 15 points, $`p=14`$ and one further centre imposed, `flat6` records 64 configurations. Of these, 48 have $`(|A+A|,|A-A|)=(96,95)`$, among them the example of Section 3, and 16 have $`(94,93)`$. These are counts of recorded configurations, not of affine classes.

## 8. A Lean proof of the infinite half of Zhu's theorem

The file `lean/MSTD.lean` proves

```lean
theorem MSTDSize.infinite_classes {k : ℕ} (hk : 11 ≤ k) : (classes k).Infinite
```

where `classes k` is the set of classes of sets of $`k`$ integers with $`|A-A|\lt |A+A|`$, for the equivalence $`B=uA+v`$ with rational $`u\ne0`$ and $`v`$. This is the statement $`H(k)=\infty`$ for $`k\ge11`$ of [3]. The proof does not follow the construction in [3]. It uses other planar families with three rows and two single examples, of sizes 12 and 14. The only axioms are `propext`, `Classical.choice` and `Quot.sound`. The finite classification, and Sections 3–7 of this text, are not formalised.

## 9. What was checked by whom

| Part | Label | Checked again by |
|---|---|---|
| Lemma 4 (Zhu), Lemma 5, Theorem 1(a), Theorem 3, the examples | proof | ANS-469, with one repair: $`P\ne\varnothing`$ in Lemma 4 |
| Theorem 1(b), Lemma 6 | proof | ANS-485, which also made the constants explicit; ANS-497, with the case $`k=0`$. The steps were tested on many small sets by both systems |
| The remark on Freiman dimension in Section 1 | proof | ANS-497, which contains a complete proof |
| No example with 11 points in dimension 3 | computation | ANS-469: code audited; $`p=10,9,8,7`$ run again, logs of $`p=6`$ checked |
| No example with 12 points in dimension 3 | computation | ANS-486: code audited; $`p=11,10,9`$, the first row for $`p=8`$, $`p=7`$ and four of the forty parts for $`p=6`$ run again with identical output. The second row for $`p=8`$ was run by us after that; ANS-497 inspected its logs |
| Overlap with [3] | literature | ANS-471 |
| Section 8 | Lean | compiles without `sorry` or `native_decide`; ANS-471 compared the statement with [3]. The reviewer did not run Lean |

## 10. Provenance

- **Zhu [3]**: $`H(k)`$, hence $`m(2)=11`$, and Lemma 4. **Wilcox [2]**: the planar example with eleven points.
- **Claude (Anthropic)**: the gluing lemma, the blocks and examples of dimension 3 and 4, Theorems 1 and 3, Lemma 6, the programs, the Lean file and this text.
- **Codex (OpenAI)**: the repair of Lemma 4, the inequality $`r^2\le6r-8+3\cdot\mathbf1[r\text{ odd}]`$ used in Lemma 6, the statement of the condition on the marks, the case $`k=0`$ in Section 5, the certificate for the block of dimension 4, the explicit constants in Section 5 (a first version had only $`O(\sqrt d)`$) and the present form of Step 3(ii), and the comparison with [3].

## References

1. P. V. Hegarty, Some explicit constructions of sets with more sums than differences, *Acta Arith.* 130 (2007), 61–77; arXiv:math/0611582.
2. J. Wilcox, mstd2d, GitHub repository wilcoxjay/mstd2d, commit f48e61522286 (2013-06-27), file `3x8.log`.
3. Zhu ZiZheng (朱子正), Sets of integers with more sums than differences: exhaustive enumeration of affine equivalence classes and the limiting probability for random subsets, Zenodo, 2026-12-16, doi:10.5281/zenodo.25297494. (Read: the English version, Sections 1–6 and Appendix B.)
4. M. B. Nathanson, Problems in additive number theory, V: Affinely inequivalent MSTD sets, *North-Western European J. of Math.* 3 (2017); arXiv:1609.01700.
5. Y. Herrmann, A classification of small MSTD sets in arbitrary fields, arXiv:2608.22189v2.
6. E. Kim, S. J. Miller, Constructions of generalized MSTD sets in higher dimensions, arXiv:2009.02758v2. (Read: abstract only.)
7. D. Conlon, J. Lim, Difference sets in $`\mathbb R^d`$, arXiv:2110.09053v2. (Read: introduction. The Freiman–Heppes–Uhrin bound is quoted from there.)
8. M. B. Nathanson, MSTD sets and Freiman isomorphisms, arXiv:1609.04578v5. (Read: Theorems 5–7.)
9. A. Mudgal, New lower bounds for cardinalities of higher dimensional difference sets and sumsets, *Discrete Analysis* 2022:15; arXiv:2110.11300v2. (Read: introduction and the statement of Theorem 1.2.)

## Changes

- 2026-12-26 (correction, no new version): the first line of `programs/lower.py`, a comment, claimed more than the program checks; found in the audit [ANS-790](../../reviews/ANS-790-codex-audit-029.md). The program itself and the text are unchanged.
- Version 1 (2026-12-24): first version.
