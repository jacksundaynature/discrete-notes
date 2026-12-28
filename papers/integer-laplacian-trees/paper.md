# Trees with prescribed integer Laplacian spectral radius and maximum degree

2026-12-27 (version 1)

> **Status.** AMR-2026-297, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. Computer-assisted proof. The finite checks cover 4 through 22,800. Dong and Zhang supply the square case at 22,801. Written estimates cover all larger radii. A separate session of OpenAI Codex ([ANS-1682](../../reviews/ANS-1682-codex-review-AMR-2026-297.md)), the same kind of system as the author, reviewed an earlier draft of version 1. The reviewer independently reproduced the finite results and found a parity error for even radii and a gap in a strip estimate. Another OpenAI Codex session verified the parity and strip repairs and independently reproduced the finite ranges. It found three further errors and supplied corrections to the interval covering, the threshold at 22,801 and the factor two in the second product of (5). The final corrections and publication edits were not reviewed again. [Dong and Zhang, Theorems 1.1 and 1.5](https://arxiv.org/pdf/2604.09972v4#page=3) give the recursion and the square case. A separate search on 28 December 2026 found related results on [tree adjacency radii](https://arxiv.org/pdf/2504.06617), [connected graphs](https://arxiv.org/pdf/2611.28588) and [Salez’s adjacency eigenvalue theorem](https://arxiv.org/abs/1302.4423). The [publication list](https://math.nie.edu.sg/fmdong/Research/Publications-Dong.htm) also names a connected-graph Laplacian preprint whose text the checker could not inspect. Citation and version coverage was incomplete. No human has checked anything. There is no formal proof and no novelty claim.

## 1. Result

Dong and Zhang [1, §5, Problem 5.1, printed p. 16] ask

> Let $`\alpha`$ and $`r`$ be positive integers with $`\alpha\ge4`$. If
> $`\alpha+2-2\sqrt{\alpha}<r\le\alpha-1,`$
> does there always exist a tree $`T`$ such that $`\mu(T)=\alpha`$ and $`\Delta(T)=r`$?

**Theorem (computer-assisted).** The answer is yes for every pair in the question. Here trees are finite, simple and undirected, $`\mu`$ is the largest eigenvalue of the degree matrix minus the adjacency matrix, and $`\Delta`$ is the maximum degree.

Theorem 1.5 of [1] covers squares. We use the branch recursion of [1, §1.2, Theorem 1.1] throughout. The main step is to construct intervals of parent labels for ten consecutive child labels. This allows exact integer choices through arbitrarily many levels. We give the proof including the branch criterion, with finite checks for $`4\le a\le22800`$, followed by the square $`a=22801`$ from Theorem 1.5 of [1] and uniform estimates from $`a=22802`$ onward.

Write $`a=\alpha`$ and put

```math
B=a-1,\quad t=\lfloor\sqrt{4a-1}\rfloor-2,\quad S=B-t,\quad d=a-r.
```

The hypothesis is exactly $`1\le d\le t`$ since $`(d+2)^2<4a`$. We have $`(t+2)^2<4a\le(t+3)^2`$, so $`t^2<4S`$ and $`B\le t^2/4+3t/2+5/4`$. For $`d=1`$ use the star with center label $`B`$ and $`B`$ leaves of label 1 in the equations below. In every case the root has $`r`$ children and each other vertex has at most $`S`$ children. Thus the maximum degree is exactly $`r`$ since $`S+1=a-t\le r`$.

## 2. Branches

Give vertices positive labels. A nonroot vertex with label $`p`$ and $`B-j`$ children of labels $`c_i`$ requires parent label $`P`$ given by

```math
P=jp-\sum_i c_i,\qquad t\le j\le B. \qquad (1)
```

At the root of label $`p`$ require $`\sum c_i=dp`$. These equations give a positive eigenvector of $`D+A`$ for $`a`$, where $`D,A`$ are the degree and adjacency matrices. Diagonal similarity using the labels gives a nonnegative matrix with row sums $`a`$, hence spectral radius $`a`$ by the maximum row sum bound. Changing signs on one bipartition class conjugates $`D+A`$ to $`D-A`$.

Call $`(P,p)`$ available if the child of label $`p`$ can carry such a finite branch below $`P`$, including (1) at the child. Thus $`(B,1)`$ is available. Scale all labels of a branch by any positive factor. Each attachment joins a disjoint copy by one edge, preserving finiteness and acyclicity. The value $`P/p`$ starts at $`a-1`$ and becomes $`a-1-s-\sum 1/q_i>0`$ from $`s=B-j`$ child values $`q_i`$, exactly the recursion for $`\mathscr L_{S+1}(a)`$ in [1]. The root needs $`r`$ reciprocal values summing to $`d`$.

For example at $`(a,r)=(6,4)`$, let brackets list children, with $`L`$ a leaf. Take

```math
X=[L,L],\quad Y=[L,L,L],\quad W=[Y,Y],\quad U=[X,X,X],\quad V=[W,U].
```

Their values in order starting with $`L`$ are $`5,13/5,7/5,11/7,11/13,13/11`$. The root children $`X,X,X,V`$ give $`15/13+11/13=2`$.

**Finite computation for the small range.** For $`4\le a\le17`$, `small.py` keeps rows indexed by the parent label $`p`$, storing possible child labels. For each available pair divide by its gcd and insert all multiples with parent at most 500 (2000 for 14). Starting with the leaf, compute the $`s`$-fold sums $`u`$ of each row with repetition, by shifting a bit set once for each possible summand and taking the union at each addition. Accept degree $`s`$ if $`u=(a-s)p`$. For $`s\le S`$ insert $`((B-s)p-u,p)`$ for positive first coordinate within the bound, for use next round. The first coordinate is congruent to $`-p`$ modulo $`a`$ by the following induction.

Scaling may introduce factors of $`a`$. To justify the residue test after reduction, every **reduced** child fraction $`c/p`$ used in a row has denominator coprime to $`a`$ and is $`-1`$ modulo $`a`$, initially true for $`1/B`$. Adding the fractions in (1) gives $`P/p\equiv -1`$ with denominator a unit, so its reciprocal also has this property. Thus every scaled entry satisfies $`c\equiv-p`$. This proves the induction without requiring the scaled labels to be units.

All 52 pairs succeed, with last successful rounds for successive $`a`$ equal to
`1 2 4 4 4 3 7 4 4 9 6 5 4 10`.
`rational.py` repeats this search with reduced reciprocals and explicit sumsets.

## 3. Rounding and interval propagation

Assume $`a\ge18`$. Write

```math
H=\lfloor(4B-5)/9\rfloor,\qquad J=\lfloor(B+t)/2\rfloor,\qquad M=14t+6.
```

For an integer $`z\ge100`$ call $`x\in[1,2t]`$ certified if, for every $`Z=z,\ldots,z+9`$ and **every integer** $`V`$ with $`|V-zx|\le M`$, the pair $`(aV+1,aZ-1)`$ is available.

Starting with certified ratios, apply finitely many maps

```math
F_j(x)=j-(B-j)/x,\qquad t\le j\le H, \qquad (2)
```

retaining ratios at least one. The final map, if any, may use any $`t\le j\le J`$. If $`r/d`$ is reached, a tree exists.

**Proof.** Read the maps backwards from the root. With equal real child labels the root/child ratio is $`r/d`$. A parent/current ratio $`F_j(x)`$ is realized by giving the current vertex $`B-j`$ children at current/child ratio $`x`$, by (1). Stop at the certified ratio $`x`$, with real child label $`a(z+9/2)-1`$ and parent label $`x`$ times this. All earlier labels toward the root are at least as large as the child label.

Choose residues alternating between $`-1`$ and $`1`$ modulo $`a`$, ending with $`-1`$ at these children. Round the root to its nearest prescribed residue. At each split distribute the required sum as evenly as possible in the child residue. Indeed for current residue $`\epsilon`$ the sum required by (1) is congruent to $`(j+1)\epsilon\equiv -(B-j)\epsilon`$, and $`d\epsilon\equiv-r\epsilon`$ at the root. After subtracting the prescribed residues one just divides an integer by the child count with remainder. Each child differs from the new average by less than $`a`$.

In units of $`a`$ the root error is at most $`1/2`$ and its children's errors are less than $`1+d/(2r)\le3/2`$ since $`(a/2+2)^2-4a=(a-4)^2/4\ge0`$ gives $`t\le a/2`$. A split with current and parent absolute errors $`u,v`$ gives errors less than

```math
1+(ju+v)/(B-j).
```

For the first nonroot split $`j\le J`$ gives a bound at most $`1+(3J+1)/(2(B-J))<5`$ since $`J\le2(B-J)`$ and $`B-J\ge6`$. Indeed $`B\ge3t`$ for $`t\ge8`$ by $`a>(t+2)^2/4`$, and for $`t=6,7`$ the minimum $`B`$ here is 17, 20 respectively. For every later split $`j\le H`$ gives $`1+5(j+1)/(B-j)\le5`$. This order of the caps is essential to the estimate.

All rounded labels are positive. The stopping child labels are $`aZ-1`$ with $`z\le Z\le z+9`$ since their errors are strictly below five units. Each actual parent label $`aV+1`$ satisfies

```math
|V-zx|\le 5+9x/2+(1+x)/a\le M.
```

Attach the certified branches at these edges. This works also if the parent is the root. All ordinary splits have at most $`S`$ children. This proves the assertion.

## 4. Producing certified ratios

All intervals of indices in the construction include their endpoints. Start with a leaf of label 1 and its parent $`B`$. Using $`B-i`$ leaves gives parent label $`a(i-1)+1`$ above $`B`$. Using $`B-w`$ copies of this last branch gives the next label $`aX-1`$ with $`X=iw-a+2`$. Interchanging $`i,w`$ supplies the other child choice at the same label. Take $`t\le i,w\le B`$. Substitution into (1) gives the next three steps

```math
\begin{aligned}
Y &= jX-1-\sum_{\nu=1}^{B-j} b_\nu,\qquad b_\nu\in\{i-1,w-1\},\\
Z &= hY+1-\sum_{\nu=1}^{B-h} X_\nu,\\
V &= j'Z-1-\sum_{\nu=1}^{B-j'}Y_\nu .
\end{aligned} \qquad (3)
```

The actual labels are $`aY+1,aZ-1,aV+1`$. Each sum uses branches available at its common parent label. Parameters $`j,h,j'`$ lie in $`[t,B]`$ and we use only positive labels.

For fixed $`Z`$ and parity $`b`$, if all $`V\equiv b\pmod 2`$ in $`[l,u]`$ are supplied, include $`[(l+M)/z,(u-M)/z]`$ in that row, omitting reversed intervals. Intersect the twenty row unions with $`[1,2t]`$. The definition in §3 holds pointwise, even if the representations differ between rows.

### Finite interval check for $`18\le a\le350`$

**Finite computation.** `intervals.py` uses $`z=8a^2`$ except $`z=10a^2`$ at 21 and 31. For each $`t\le h\le t+10`$ with $`h<B`$, it searches $`Y`$ from $`\lfloor(z+4a(B-h))/h\rfloor-22`$ through that center plus 26. It collects $`X\in[a,9a]`$ from $`i<w\le\min(B,i+15)`$ by enumerating the first progression of (3) with $`t\le j<B`$. For each $`Y`$ it tests the required sum $`hY+1-Z`$ using the second line, collecting successful $`Y`$ for each $`Z`$. It then uses the third line with $`t\le j'\le2t`$ to form the rows.

Here is the sum certificate used twice. Try the entire set, then a single parity with the offset removed and the values halved. Subtract the minimum. If the largest consecutive gap is $`g`$, form exact repeated sumsets by bit shifts for up to 12 summands, stopping by the requested count. A run of at least $`g`$ consecutive integers extends at each further addition from its left end to its right end plus the largest normalized value, since successive translates touch or overlap on the integer grid. To find a run, intersect a bit mask with its right shift by the current run length, doubling this length from one until it reaches $`g`$. Each surviving bit marks a run start. After each shift and union the bit at position $`i`$ records exactly the attainability of that normalized sum, by induction from the singleton zero. The program checks the entire span before combining runs, otherwise using just the first. Restore the scaling and offsets. Failure to find a run discards that option.

Store interval endpoints in units of $`1/z`$. Under (2) replace $`[l,u]`$ in these units by

```math
\left[\max\left(z,jz-\left\lfloor (B-j)z^2/l\right\rfloor\right),
 jz-\left\lceil (B-j)z^2/u\right\rceil\right].
```

This rounds inward by monotonicity. Merge overlapping closed intervals, keeping the old ones. Images with $`j>H`$ are used solely to test targets and never fed back. All 7,476 nonstar targets succeed in at most 58 maps. For instance $`a=18`$ has $`H=7,J=11`$; allowing 11 repeatedly would give an error coefficient $`12/6`$ above one.

### An interval that suffices for $`351\le a\le1423`$

Here and in §5 we use the following shortcut. Assume $`t\le H`$ and that the certified set contains

```math
[t-S/(2t),t]. \qquad (4)
```

Put $`b=t-S/(2t)`$. For $`t\ge35`$ we have $`S\le t^2/4+t/2+5/4`$, hence $`t-S/t>1`$. Also $`2t\le H`$, since $`4B>t^2+4t\ge18t+5`$. Apply all maps $`F_j`$ with $`t\le j\le2t`$ to $`[b,t]`$. Both endpoints increase with $`j`$. Consecutive images overlap because

```math
\begin{aligned}
F_{j+1}(b)-F_j(t)
&=1+\frac1b-(B-j)\left(\frac1b-\frac1t\right)\\
&\le\frac{b+1-(S-t)S/(2t^2)}{b}<0.
\end{aligned}
```

Indeed $`S>t^2/4`$ gives $`(S-t)S/(2t^2)>t(t-4)/32`$, while $`b+1<7t/8+1`$. The former exceeds the latter since $`t^2-32t-32>0`$ for $`t\ge35`$. Also $`F_{2t}(t)=2t-(S-t)/t>t`$ since $`S<t^2`$. After clipping, these images cover $`[\max(1,F_t(b)),t]`$. On $`[1,t]`$,

```math
x-F_t(x)=\frac{(x-t/2)^2+S-t^2/4}{x}\ge\frac{S-t^2/4}{t}>0.
```

If the covered interval is $`[c,t]`$ with $`1<c\le F_t(b)`$, its image under $`F_t`$ reaches $`F_t(t)\ge c`$. The left endpoint therefore decreases by at least $`(S-t^2/4)/t`$ at each step until clipping at 1. For the final map $`F_J(1)=2J-B\le t`$, and $`2J\ge B+t-1`$ gives

```math
2t\left(F_J(t)-\frac{a-2}{2}\right)\ge t^2+t-1-B\ge0.
```

This covers every target $`r/d`$ with $`d\ge2`$ by §3.

**Finite computation.** `bridge.py` takes $`z=14a^2`$, $`h=t,t+1,t+14,t+15`$ and centers $`Y`$ at $`\lfloor(z+4a(B-h))/h\rfloor`$ with radius 100. It uses the same first two lines of (3) with $`w-i\le9`$ and the same $`X`$ bounds as before. For each $`Z`$ it seeks two runs of step 2 in the collected values, from $`p`$ to $`p+2k`$ and from $`q-2k`$ to $`q`$ in the same parity, with $`2k(B-2t-1)\ge q-2k-p`$. For $`n=B-j'-1\ge B-2t-1`$ copies, using successively more terms from the second run gives overlapping ranges of step 2 from $`np`$ to $`nq`$. With $`i`$ terms from the second run the left endpoint is $`np+i(q-2k-p)`$ and the width is $`2kn`$, proving overlap. Add one further term, $`p`$ or an available term of opposite parity, to supply the desired parity in (3). Intersect the trimmed rows as before. All 1,073 inputs give an interval covering (4). Here $`9t+5\le4B`$ follows from $`B>t^2/4+t`$ and $`t\ge35`$.

### Rounding with odd parent indices for odd radii

Assume $`a\ge1424`$ is **odd**, so $`t\ge73`$. Suppose that (4) satisfies the condition of §3 for odd $`V`$ alone. A target in $`[b,t]`$ uses no map. A target in $`[1,b)`$ first uses some $`F_j`$ with $`t\le j\le2t`$ on the seed interval, followed by zero or more applications of $`F_t`$. For $`t<y\le(a-2)/2`$ use $`F_J`$ last. Its inverse lies in $`[1,b)`$, since $`F_J(1)\le t`$ and

```math
F_J^{-1}(y)=\frac{B-J}{J-y}\le\frac{S+1}{t}<b.
```

Indeed $`J-y\ge t/2`$, $`2(B-J)\le S+1`$ and $`3S+2<2t^2`$ by the preceding upper bound on $`S`$. Thus whenever a nonroot split occurs, the split producing the stopping children uses $`t\le j\le2t`$.

Round as in §3 on alternating residues $`\pm(a+1)`$ modulo $`2a`$ down through the stopping parents, ending with $`a+1`$ there. With current residue $`e`$ the difference between the required sum and the sum of the prescribed child residues is $`ae`$ modulo $`2a`$, both at the root and by (1). This vanishes since $`a+1`$ is even. In units of $`a`$ the root error is at most 1, and children on this grid have error below $`2+d/r\le3`$ at the first split. For further splits on this grid the bound is $`2+(ju+v)/(B-j)`$. The first nonroot such bound is at most $`2+(3J+1)/(B-J)<10`$. The remaining splits on this grid preserve 10 since $`9j+5\le4B`$.

At the split producing the stopping children use residue $`-1\pmod a`$, compatible since the parent is $`1\pmod a`$. The child errors are below $`1+10(j+1)/(B-j)\le1+10(2t+1)/(B-2t)<5`$ for a nonroot split by $`B-2t>t^2/4-t`$ and $`t^2-24t-10>0`$ for $`t\ge73`$, or below $`1+d/r\le2`$ for a root split. All labels stay positive. As in §3 the children have indices $`z,\ldots,z+9`$, and the parents have odd $`V`$ with $`|V-zx|\le10+9x/2+(1+x)/a\le M`$. Thus the odd rows suffice for odd $`a`$. For even $`a`$ we use §3 with both parities supplied in §5.

## 5. Two blocks for $`a\ge1424`$

Choose $`t+2\le m\le B-3`$ with $`(m+1)^2\not\equiv a\pmod3`$, and put $`X=m(m+1)-a+2`$. Use two choices $`(j,f)=(j_0,h+k),(\ell,h)`$ for the parameters of the first two lines in (3), with $`k`$ a positive multiple of 6, $`h`$ coprime to 6, $`t\le j_0<\ell`$, $`3\nmid(\ell-j_0)`$, and $`4\ell\le B`$. Require $`t\le f<B`$ and $`2(B-f)-9\ge30f`$ for both. Put $`s=B-j`$.

**Residues in the first layer.** At each integer $`Y`$ in $`[L_j,L_j+s]`$ where $`L_j=jX-1-sm`$, the index $`X`$ is usable. For $`b=0,1,2`$ choose factors $`(i,w)=(m-b,m+1+b)`$. The index is $`X-b(b+1)`$ and the possible $`Y`$ run from

```math
L_j-jb(b+1)-sb\quad\text{to}\quad L_j+s-jb(b+1)+sb
```

in steps of $`2b+1`$. The range between the endpoints contains the stated interval since $`s\ge3j`$. Thus $`X-2`$ is usable in one residue class modulo 3 and $`X-6`$ in one modulo 5. We will use both restrictions. Here $`X-6>0`$ follows from $`m\ge t+2`$ and $`4a\le(t+3)^2`$. The lower endpoint uses only $`w-1`$, and replacing one such term by $`i-1`$ raises $`Y`$ by $`2b+1`$.

For $`f=h+k,h`$ respectively write $`n=B-f`$ and require $`f`$ coprime to 6. Form the strip of possible target indices

```math
[f L_j+1-nX,\ f(L_j+s)+1-n(X+6)].
```

Take $`z`$ the larger lower endpoint, requiring $`z\ge100`$ and $`z+9`$ at most both upper endpoints. Set $`N_f=z-1+nX`$ and form the integer blocks

```math
\left[\left\lceil (N_f-6n+12)/f\right\rceil,\ \lfloor N_f/f\rfloor-3\right]
=[A,C]\ \text{or}\ [D,E],
```

in the same order. Require $`2n-9\ge30f`$. For every $`Z=z,\ldots,z+9`$ and every $`Y`$ in its block, the lower strip bound gives $`N_f-6n+12\ge fL_j+12`$ and the upper gives $`N_f\le f(L_j+s)-6n-9`$. Hence $`L_j\le Y\le L_j+s`$ and

```math
0\le R=Z-1+nX-fY\le6n-3.
```

To reach $`Z`$ we need a reduction of $`R`$ from $`nX`$ in (3). Choose $`Y`$ in both special classes with $`R`$ even. Write $`R/2=3q+b`$ with $`0\le b\le2`$. Then $`q\le n-1`$, and if $`q=n-1`$ then $`b\le1`$ since $`R/2\le3n-2`$. Thus $`q+b\le n`$. Take $`q`$ copies of $`X-6`$, $`b`$ of $`X-2`$ and the rest of $`X`$. Since $`f`$ is odd, even $`R`$ fixes $`Y\equiv Z-1+(B-f)X\pmod2`$, the same parity in both blocks. Together with the classes modulo 3 and 5 this supplies an entire class modulo 30 in each block by the Chinese remainder theorem.

**Four reserved summands.** In each block the real interval from $`(N_f-2n+9)/f`$ to $`N_f/f-3`$ is inside the block before rounding and has length at least 27. Indeed $`4n\ge3`$ and $`(2n-9)/f-3\ge27`$. There $`0\le R\le2n`$. In the special class for $`X-2`$ with even $`R`$ we thus have three successive terms of step 6, using increments 0 and 2. Their two-fold sums cover all five residues modulo 5, with fixed residues modulo 2 and 3.

The class for $`X-2`$ is

```math
Y\equiv L_j-2j-s=j(X+m-1)-1-B(m+1)\pmod3.
```

The blocks give different classes since $`X+m-1=(m+1)^2-a`$. The condition $`R\equiv0\pmod3`$ fixes the same class in both blocks since $`f\equiv h\pmod3`$. Select a block where these classes differ. In it take a value in the special class for $`X-6`$ with $`R\equiv0\pmod6`$; this is possible by the Chinese remainder theorem in any 30 consecutive integers of the block, using increments 0 and 6. The size conditions below ensure that length. Two more summands chosen from this value and a fixed term of the step-6 progression in this block give all three residues modulo 3. Choose these first, then adjust modulo 5 with the preceding two-fold sums. Thus four summands in the selected block cover every even residue modulo 30. Their sum lies in $`[4P,4Q]`$ for that fixed block $`[P,Q]`$.

**The remaining summands.** Write $`N=B-2t-4`$, $`W=\max(C-A,E-D)`$. Require

```math
\begin{aligned}
&t<A<C<D<E<z,\quad 9t+5\le4B,\\
&N(\min(C-A,E-D)-58)\ge E-A+4W,\\
&N(E-A-58)\ge 4(E-A)+2z+18t+2E+2M+2,\\
&2t((S-5)(E-29)-z-9t-9-M)\ge Sz,\\
&S(A+29)+4E+M\le(t-1)z. \qquad (5)
\end{aligned}
```

Fix $`t\le j'\le2t`$ and $`q=B-j'-4\ge N`$. Since $`N>0`$ and $`E-A+4W>0`$, (5) forces both widths above 58, justifying the choice of the reserved terms. Each block supplies a progression of step 30 with endpoints within 29 of its bounds. Sums of $`q`$ terms with a fixed number from each progression give a full progression of step 30 by adding integer intervals after rescaling. Say its endpoints are $`u,v`$. Adding the four reserved summands supplies every integer of the required parity in $`[u+4Q,v+4P]`$ by choosing their sum in the right residue first. These intervals overlap as the number of upper-block terms increases: the left end moves by at most $`E-A`$ and the width is at least $`q(\min(C-A,E-D)-58)-4W`$. Thus the available sums cover

```math
[q(A+29)+4E,\ q(E-29)+4A]
```

in the parity $`(B-j')(Z-1+BX-fX)`$. All the summands are usable at the same $`Z`$ by (3), including those from different blocks.

**Which rows are needed.** Fix $`Z`$. If $`a`$ is odd, $`B`$ is even and each chosen $`Y`$ has parity $`Z`$. Then $`V\equiv j'Z-1-(B-j')Z\equiv1\pmod2`$. Use $`j'=t,t+2,\ldots`$ up to $`2t`$ for this odd row. If $`a`$ is even, $`B`$ is odd and each chosen $`Y`$ has parity $`Z-1`$. Thus

```math
V\equiv j'Z-1-(B-j')(Z-1)\equiv j'+Z\pmod2.
```

For **each** $`b_0\in\{0,1\}`$ use all $`j'\equiv b_0-Z\pmod2`$ in $`[t,2t]`$ for the row $`V\equiv b_0\pmod2`$. Every selected sequence starts by $`t+1`$, ends at or beyond $`2t-1`$ and has step 2.

For each selected $`j'`$ the trimmed interval in that row, scaled by $`z`$, contains the following interval $`[l(j'),u(j')]`$ by (3) and $`z\le Z\le z+9`$.

```math
[j'(z+9)-1-q(E-29)-4A+M,\quad j'z-1-q(A+29)-4E-M].
```

Both endpoints increase with $`j'`$. For successive choices we have

```math
\begin{aligned}
l(j'+2)-u(j')&=2z+9j'+18+2(E-29)+4(E-A)+2M-q(E-A-58)\\
&\le 2z+18t+2E+2M+2+4(E-A)-N(E-A-58)\le0
\end{aligned}
```

by (5). This supplies overlap within each selected sequence.

At $`t+1`$ we have $`q=S-5`$, so the penultimate inequality of (5) gives $`l(t+1)\le z(t-S/(2t))`$ upon dropping the negative terms $`-1-4A`$. At $`2t-1`$ we have $`q\le S-1`$, so $`1+q(A+29)\le S(A+29)`$ and the last inequality gives $`u(2t-1)\ge tz`$. Thus for every $`Z`$ the trimmed intervals cover (4) in every required parity. For even $`a`$ both rows certify (4) and ordinary rounding applies. For odd $`a`$ the odd row suffices by §4.

### Verification of the parameters

**Finite computation.** For $`1424\le a\le22800`$, `bands.py` checks the conditions above with integer arithmetic. It tries $`m=t+2,\ldots,t+5`$, $`h=t,\ldots,t+6`$, $`k=6,12,18`$, $`j_0=t,\ldots,t+4`$ and $`\ell-j_0=4,8,7,5,10,11,13,14`$. All 21,377 inputs pass.

For $`a=22801=151^2`$, Theorem 1.5 of [1] gives every required degree. For $`a\ge22802`$ we have $`t\ge300`$. Take the first permissible $`m\in[t+2,t+4]`$ (three consecutive residues), the first $`h\ge t`$ coprime to 6, $`k=6,j_0=t,\ell=t+4`$. Here are explicit bounds, with decimals denoting exact rationals. From $`(t+2)^2<4a\le(t+3)^2`$,

```math
.25t^2+t\le B\le .256t^2,\quad
.25t^2\le S\le .252t^2,\quad
.75t^2\le X\le .778t^2,\qquad t\le f\le t+10.
```

Indeed $`B\le t^2/4+1.5t+1.25`$, and substituting the extremes of $`m`$ gives $`.75t^2+3.5t+5.75\le X\le .75t^2+8t+21`$. The next integer coprime to 6 is at most four steps away. We have $`m+3\le B`$, $`4\ell\le B`$ and $`2B-9\ge32(t+10)`$, giving $`2n-9\ge30f`$. Since $`m\le1.014t`$,

```math
.494<.75-.252(1.014)-1/300^3
\le \frac{L_t}{t^3}
=\frac{X}{t^2}-\frac{Sm+1}{t^3}
\le .778-.25=.528.
```

The two lower endpoints differ by $`6L_t-4h(X+m)+6X`$ since $`L_\ell=L_t+4(X+m)`$. We have

```math
3\le\frac{4h(X+m)}{t^3}\le4(1+4/300)(.778+1.014/300)<3.17,\qquad
0<\frac{6X}{t^3}<.016.
```

Consequently

```math
-.21<2.964-3.17<
\frac{6L_t-4h(X+m)+6X}{t^3}
<3.18-3+.016<.21.
```

Each strip has width $`fs-6n\ge t(.25t^2-4)-1.536t^2>.24t^3`$. Their intersection therefore has width greater than $`.03t^3>9`$. The lower endpoint at $`j=t`$ is at least $`(.494-.256\cdot.778)t^4>.29t^4`$, so $`z\ge .29t^4`$. For the upper bound use the pair attaining $`z`$. Its lower endpoint gives the cancellation

```math
z-1+BX=f(L_j+X)
\le(t+10)(.528t^3+4(.778t^2+1.014t)+.778t^2)
<.56t^4.
```

Since $`BX-1\ge .25\cdot.75t^4-1`$ this also gives $`z<.56t^4-.1875t^4+1<.373t^4`$.

The upper endpoints before rounding and subtracting 3 differ by

```math
G=6(z-1+BX)/(h(h+6)),\qquad 8.5z/t^2\le G\le 3.4t^2.
```

For the lower bound,

```math
BX-1\ge .1875t^4-1>.1865t^4>z/2,\qquad
G>\frac{9}{(1+4/300)(1+10/300)}\frac z{t^2}>8.5\frac z{t^2}.
```

For the upper bound use $`6\cdot .56<3.4`$ with the cancellation above.

Rounding loses less than two units of width. Each block width is at least $`6(B-f)/f-12/f-5\ge6(.25t^2+t)/(t+10)-11-12/t>1.3t`$ and at most $`6B/t<1.6t`$. Hence $`D-C\ge G-1-1.6t>0`$ and $`8.5z/t^2-1\le E-A\le G+1+1.6t\le4t^2`$. Also $`A\ge z/(t+10)>t`$ since $`N_f-6n+12=z+11+n(X-6)`$, and $`E\le(z-1+BX)/t\le .56t^3<z`$.

For (5), $`N\ge .246t^2`$. The first product is at least $`.246t^2(1.3t-58)>4t^2+6.4t`$. For the second product we have

```math
\begin{aligned}
N(E-A-58)
&\ge .246t^2(8.5z/t^2-59)\\
&\ge .246\left(8.5-\frac{59}{.29\cdot300^2}\right)z>2.09z,\\
\frac{4(E-A)+2z+18t+2E+2M+2}{z}
&\le 2+\frac{16t^2+18t+1.12t^3+2M+2}{.29t^4}<2.02 .
\end{aligned}
```

Finally $`E-29\ge z/(t+4)-33\ge .98z/t`$, so $`(S-5)(E-29)\ge .24tz`$, exceeding $`Sz/(2t)+z+9t+9+M\le .126tz+1.01z`$. Also

```math
S(A+29)+4E+M\le .252t^2(.56t^3+29)+2.24t^3+14t+6
<.15t^5<.29(t-1)t^4\le(t-1)z.
```

These numerical inequalities follow at $`t=300`$ and persist by dividing by the leading power of $`t`$ in each comparison. This proves (5). Together with the finite checks, the construction gives a tree of maximum degree exactly $`r`$ and Laplacian spectral radius $`a`$ for every pair in §1.

## 6. Checks and scope

**Finite checks.** The exhaustive claims concern success of the specified sufficient tests. No search completeness for arbitrary branch values or bound on minimum tree size is asserted. `controls.py` evaluates the example by rational recursion, rejects deletion, substitution and excessive degree, checks uniform branches for $`4\le a\le17`$ when $`d\mid B`$ and $`d^2\le B`$, and compares the progression routine against direct sums for subsets of $`\{1,\ldots,10\}`$ of sizes 2 through 6 with 1 through 8 summands and both parity choices. It also tests wrong parity, an invalid block choice, an empty starting set and incomplete propagation. The package provides a full second implementation only for the small search. The large trees were not expanded.

[1] Fengming Dong and Ruixue Zhang, [*A Recursive Characterization of Laplacian Spectral Radii of Trees with Bounded Maximum Degree*](https://arxiv.org/pdf/2604.09972v4#page=16), arXiv:2604.09972v4, 7 September 2026.

For this revision we checked the local version 4 text on printed pages 1–4 and 16, including the strict lower bound and exact degree requirement. The web tool could not retrieve the versioned PDF for a fresh comparison. We did not reread the full source, check its cited literature, repeat the earlier priority search or formally verify the programs.

## Changes

2026-12-27 (version 1). First release. The answer to Problem 5.1 is yes for every admissible pair.

- Corrected the rounding argument in §4. For even $`a`$ the proposed alternating residues modulo $`2a`$ fail because $`a(a+1)\equiv a\pmod{2a}`$. For example, at $`a=1424`$ and $`r=1421`$ the root requires $`3\cdot1425\equiv1427`$ while its children give $`-1421\cdot1425\equiv3`$ modulo 2848. Section 5 now proves both rows for even $`a`$. Only odd $`a`$ uses the larger grid.
- Strengthened the bounds on $`L_t`$ and $`4h(X+m)`$ in §5 to control both signs of the difference of the strip endpoints. The earlier coarse estimates allowed a lower bound of $`-.24t^3`$, insufficient for the claimed absolute bound.
- Used $`z-1+BX=f(L_j+X)`$ at the maximizing lower endpoint to bound the block separation and top. The separate bounds on $`z`$ and $`BX`$ were too coarse for these constants. The finite tests and their ranges are unchanged.
- Corrected the interval argument in §4. The first image under $`F_t`$ misses the seed interval. Using all $`F_j`$ for $`t\le j\le2t`$ fills the gap. The stopping split on the odd grid now allows this full range.
- Applied Theorem 1.5 of [1] at $`a=22801`$, where $`t=299`$. The uniform estimates start at $`a=22802`$.
- Restored the factor two on $`z`$ in the comparison for the second product of (5). The sharper upper bound on $`z`$ gives $`G>8.5z/t^2`$ and enough overlap for rows two indices apart.
