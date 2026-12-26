# The product image of belief propagation for the antiferromagnetic Potts model: when it is convex, and why universal fields do not exist

2026-12-26 (version 2). Version 2 adds a second proof for three colours, with a description of the set by linear inequalities (Proposition 2.3), and a Lean proof of the whole classification. The theorems are the same.

> **Status.** AMR-2026-098. Written by AI systems (Anthropic Claude; a first example, by OpenAI Codex, is in [ANS-761](../../reviews/ANS-761-codex-attack-potts.md)). Codex reviewed the text before the last corrections ([ANS-800](../../reviews/ANS-800-codex-potts-classification.md)): both theorems and their proofs correct, corrections asked for in the comparison with the sources. They were made in version 1; Section 8 lists them; except for one replaced proof step they were not reviewed again. The classification of Theorem 1 is proved in Lean ([lean](lean/README.md)); Theorem 2 is not. Codex compared the Lean statements with the text ([ANS-813](../../reviews/ANS-813-codex-potts-lean.md), [ANS-833](../../reviews/ANS-833-codex-potts-lean-full.md)). **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed.
>
> **Earlier results.** Two records of 2026-12-01 contain special cases. Zixuan He [H] has the nonconvexity for $`q=4`$, $`d=2`$, $`0\le\beta\lt1`$, and for $`q=3`$, $`d=2`$, $`\beta=0`$ the full image without fixed universal fields. DannyExperiments [D] has the equality of the images without fixed universal fields for $`\beta=0`$, $`q=d+1`$ and for $`q=3`$, $`d=2`$, $`0\lt\beta\lt1`$, the latter with the winding number argument that we use in Section 2. So the first negative answer to Question 4 of [LMP] that we know is in [H], and the first ones to Question 3 are in [H] and [D]. What is added here is listed in Section 6.

## Abstract

Liu, Mani and Pernice (arXiv:2411.06541) ask if the set of outputs of the belief propagation functional on product measures is convex for the antiferromagnetic Potts model with $`q\ge3`$ colours (their Question 4). We answer this for all $`q`$, all degrees $`d\ge2`$ and all $`0\le\beta\le1`$. For $`0\lt\beta\lt1`$ the set is convex if and only if $`q\le3`$. For $`\beta=0`$ it is convex if and only if $`q\le3`$ or $`d\ge q-1`$. For $`\beta=1`$ it is a point. We also show that for all $`q\ge3`$, $`d\ge2`$, $`0\le\beta\lt1`$ there are no universal external fields as in their Question 1, not even random ones, and for no strictly monotone potential, if the fields are required to be defined for every input. For $`0\lt\beta\lt1`$ and continuous potentials this is true even if only inputs with full support are considered. So for $`q=3`$ the images agree but universal fields do not exist, which gives a negative answer to their Question 3 also for random fields. This closes the route to Jerrum's conjecture through these questions. It says nothing about the truth of that conjecture.

## 1 Results

**The setting.** Let $`q,d\ge2`$, $`0\le\beta\le1`$, $`s=1-\beta`$ and $`A=\mathbf 1\mathbf 1^\top-sI_q`$. For a probability measure $`\mu`$ on $`[q]^d`$ and a colour $`c`$ let

```math
G_c(\mu)=\mathbb E_{\tau\sim\mu}\prod_{i=1}^dA_{c,\tau(i)}=\mathbb E_{\tau\sim\mu}\,\beta^{n_c(\tau)},\qquad F_c(\mu)=\frac{G_c(\mu)}{\sum_bG_b(\mu)},
```

where $`n_c(\tau)`$ is the number of $`i`$ with $`\tau(i)=c`$, and $`0^0=1`$. If $`\beta=0`$, then $`F`$ is defined only for $`\mu`$ with $`\sum_bG_b(\mu)\gt0`$; this is no restriction if $`d\lt q`$. Let $`\mathcal F`$ be the set of all $`F(\mu)`$, and $`\mathcal F^{\mathrm{prod}}`$ the set of all $`F(\nu)`$ with a product measure $`\nu=u_1\otimes\dots\otimes u_d`$. For these

```math
G_c(\nu)=\prod_{i=1}^d\bigl(1-s\,u_i(c)\bigr).
```

For a word $`\tau`$ let $`Z_\tau=\sum_cG_c(\delta_\tau)`$. Then $`F(\mu)`$ is the average of the points $`F(\delta_\tau)`$, $`Z_\tau\gt0`$, with weights proportional to $`\mu(\tau)Z_\tau`$, and every convex combination of these points occurs. So $`\mathcal F`$ is the convex hull of the points $`F(\delta_\tau)`$ with $`Z_\tau\gt0`$, and also of $`\mathcal F^{\mathrm{prod}}`$ [LMP, Lemma A.1]. Hence $`\mathcal F^{\mathrm{prod}}`$ is convex if and only if $`\mathcal F^{\mathrm{prod}}=\mathcal F`$.

**Theorem 1.** *Let $`q,d\ge2`$.*

1. *If $`0\lt\beta\lt1`$, then $`\mathcal F^{\mathrm{prod}}`$ is convex if and only if $`q\le3`$.*
2. *If $`\beta=0`$, then $`\mathcal F^{\mathrm{prod}}`$ is convex if and only if $`q\le3`$ or $`d\ge q-1`$.*
3. *If $`\beta=1`$, then $`\mathcal F^{\mathrm{prod}}`$ is a point.*

Question 4 of [LMP] is about $`q\ge3`$ and $`\max\{0,1-q/(d+1)\}\le\beta\le1`$. In this range $`\beta=0`$ occurs only for $`d\le q-1`$. So the answer is yes for $`q=3`$, and for $`q\ge4`$ it is no, except for $`\beta=1`$ and for $`(\beta,d)=(0,q-1)`$. In particular it is no for all $`q\ge4`$, $`d\ge2q`$ and $`1-q/(d+1)\le\beta\lt1`$, the range of [LMP, Theorem 1.4]. In a table, for the range of Question 4:

| $`q`$ | $`d`$ | $`\beta`$ in the range | convex | earlier |
|---|---|---|---|---|
| $`3`$ | $`2`$ | $`0\le\beta\lt1`$ | yes | [D]; $`\beta=0`$ also [H] |
| $`3`$ | $`\ge3`$ | $`1-3/(d+1)\le\beta\lt1`$ | yes | |
| $`4`$ | $`2`$ | $`0\le\beta\lt1`$ | no | [H] |
| $`\ge5`$ | $`2\le d\le q-2`$ | $`0\le\beta\lt1`$ | no | |
| $`\ge4`$ | $`q-1`$ | $`\beta=0`$ | yes | [D] |
| $`\ge4`$ | $`q-1`$ | $`0\lt\beta\lt1`$ | no | |
| $`\ge4`$ | $`\ge q`$ | $`1-q/(d+1)\le\beta\lt1`$ | no | |
| $`\ge3`$ | $`\ge2`$ | $`\beta=1`$ | yes, a point | trivial |

Nothing in this range is left open.

**Universal fields.** For $`\lambda\in\mathbb R_{\ge0}^{d\times q}`$ let $`(\lambda\star\mu)(\tau)\propto\mu(\tau)\prod_j\lambda_{j,\tau(j)}`$, which is defined if the right side is not identically zero. The index $`i`$ in $`(\lambda\star\mu)_i`$ denotes the $`i`$-th marginal. Question 1 of [LMP] asks for a monotone function $`\varphi`$ and a probability distribution $`\xi`$ on tuples $`(\lambda^{(1)},\dots,\lambda^{(d)})`$, independent of $`\mu`$, with

```math
\varphi\bigl(F_c(\mu)\bigr)=\mathbb E_\xi\,\varphi\Bigl(F_c\Bigl(\bigotimes_{i=1}^d(\lambda^{(i)}\star\mu)_i\Bigr)\Bigr)\qquad\text{for all colours }c \qquad\text{(U)}
```

for every $`\mu`$. If $`\xi`$ is a point mass and $`\varphi=\mathrm{id}`$, these are the universal fields of Weitz's reduction [LMP, Proposition 1.2], which exist for $`q=2`$ if all entries of $`A`$ are positive. If $`A`$ has zeros, the fields of [LMP, Proposition 1.2] can have zeros, too, and are then undefined for some $`\mu`$.

**Theorem 2.** *Let $`q\ge3`$, $`d\ge2`$, $`0\le\beta\lt1`$, and let $`\varphi:[0,1]\to\mathbb R`$ be strictly monotone.*

1. *There is no $`\xi`$ such that for every $`\mu`$ for which $`F(\mu)`$ is defined, the right side of (U) is defined almost surely and (U) holds.*
2. *If $`\beta\gt0`$ and $`\varphi`$ is continuous, there is not even a $`\xi`$ such that this is true for every $`\mu`$ with full support.*

**Corollary.** *Let $`q=3`$, $`d\ge2`$ and $`0\le\beta\lt1`$. Then $`\mathcal F^{\mathrm{prod}}=\mathcal F`$, but there are no universal fields, neither fixed nor random.*

## 2 Three colours

**Lemma 2.1.** *Let $`q=3`$, $`0\lt\beta\lt1`$, $`d\ge1`$. For $`n=(n_1,n_2,n_3)`$ with $`n_1+n_2+n_3=d`$ let $`P_n`$ be the point of the simplex proportional to $`(\beta^{n_1},\beta^{n_2},\beta^{n_3})`$. The convex hull of the $`P_n`$ is a polygon with the $`3d`$ vertices $`P_n`$, $`n_1n_2n_3=0`$. Its edges join $`P_n`$ and $`P_{n'}`$ if $`n,n'`$ have a common zero and $`n'-n=e_a-e_b`$ for two colours $`a,b`$.*

*Proof.* By symmetry take $`n=(k,d-k,0)`$ and $`n'=(k+1,d-k-1,0)`$ with $`0\le k\lt d`$. We use the chart in which the third coordinate is $`1`$. It is defined on all $`P_n`$, and it preserves lines and sides, since the third coordinate is positive. The point $`P_{(a,b,c)}`$ becomes $`(x,y)=(\beta^{a-c},\beta^{b-c})`$, so $`xy=\beta^{d-3c}\ge\beta^d`$. The points with $`c=0`$ lie on the strictly convex curve $`xy=\beta^d`$. Let $`\ell`$ be the line through $`P_n`$ and $`P_{n'}`$. The other points with $`c=0`$ lie strictly above $`\ell`$. A point with $`xy\ge\beta^d`$ that is not strictly above $`\ell`$ lies between the curve and the chord, so $`xy`$ is at most the maximum on the chord, which is attained at its midpoint and is $`\beta^d(1+\beta)^2/(4\beta)`$. If $`c\ge1`$, then $`xy\ge\beta^{d-3}`$. But $`(1+\beta)^2\beta^2\lt4`$, so $`\beta^d(1+\beta)^2/(4\beta)\lt\beta^{d-3}`$, and points with $`c\ge1`$ are strictly above $`\ell`$. So the segment from $`P_n`$ to $`P_{n'}`$ is an edge. The $`3d`$ edges that we get in this way form a closed cycle through all $`P_n`$ with $`n_1n_2n_3=0`$, so they are the whole boundary. $`\square`$

**Proposition 2.2.** *If $`q=3`$, $`0\lt\beta\lt1`$ and $`d\ge2`$, then $`\mathcal F^{\mathrm{prod}}=\mathcal F`$.*

*Proof.* Let $`X=(\Delta_3)^d`$ be the space of the $`(u_1,\dots,u_d)`$. It is convex. As $`\beta\gt0`$, the map $`F:X\to\mathcal F`$ is defined and continuous on $`X`$. By [LMP, Lemma A.1], $`\mathcal F`$ is the polygon of Lemma 2.1. We define a closed path $`\gamma`$ in $`X`$ with $`3d`$ steps. Start with $`u_1=\dots=u_d=e_1`$. In the steps $`1,\dots,d`$ move $`u_1`$, then $`u_2`$, and so on up to $`u_d`$, linearly from $`e_1`$ to $`e_2`$, the others being fixed. In the next $`d`$ steps move $`u_1,\dots,u_d`$ in this order from $`e_2`$ to $`e_3`$, and in the last $`d`$ steps from $`e_3`$ to $`e_1`$. Then $`\gamma`$ ends where it starts.

Consider a step, say from $`e_1`$ to $`e_2`$, in which $`k`$ of the $`u_j`$ are already $`e_2`$. Only one $`u_i`$ moves, so $`G`$ is an affine function of the parameter $`t\in[0,1]`$, $`G(t)=(1-t)G(0)+tG(1)`$, where $`G(0)`$ and $`G(1)`$ are the vectors of the counts $`(d-k,k,0)`$ and $`(d-k-1,k+1,0)`$. As the sums of the coordinates of $`G(0)`$ and $`G(1)`$ are positive, $`F`$ runs from $`P_{(d-k,k,0)}`$ to $`P_{(d-k-1,k+1,0)}`$ on the segment between them, and strictly monotonically, since the two points are different. By Lemma 2.1 this segment is an edge. In the $`3d`$ steps each of the $`3d`$ edges occurs exactly once, and consecutive steps use adjacent edges. So $`F\circ\gamma`$ runs once around the boundary of the polygon.

Let $`p`$ be an interior point of the polygon, and suppose that $`p\notin F(X)`$. The winding number of $`F\circ\gamma`$ around $`p`$ is $`\pm1`$. Fix $`x_0\in X`$. The loops $`\gamma_\theta=(1-\theta)\gamma+\theta x_0`$, $`0\le\theta\le1`$, are in $`X`$, so $`F\circ\gamma_\theta`$ is a homotopy of loops in the plane without $`p`$ from $`F\circ\gamma`$ to a constant loop, whose winding number is $`0`$. This is a contradiction. So $`F(X)`$ contains the interior of the polygon, and it contains the boundary, which is the image of $`\gamma`$. $`\square`$

For $`d=2`$ this is the proof in [D].

**Linear inequalities.** There is also an elementary proof, which describes the polygon by inequalities. It comes from the Lean file.

**Proposition 2.3.** *Let $`q=3`$, $`0\lt\beta\lt1`$, $`d\ge1`$. A point $`x`$ of the simplex belongs to $`\mathcal F^{\mathrm{prod}}`$ if and only if all $`x_c\gt0`$ and*

```math
(1+\beta)\,x_c\le\frac{x_a}{\beta^i}+\frac{x_b}{\beta^j}\qquad\text{for all orders }a,b,c\text{ of the three colours and all }i,j\ge0\text{ with }i+j=d-1. \qquad\text{(2.1)}
```

*The same is true for $`\mathcal F`$. So $`\mathcal F^{\mathrm{prod}}=\mathcal F`$, and the set is convex.*

There are $`3d`$ different inequalities in (2.1), one for each edge in Lemma 2.1: equality holds at the points $`P_n`$ and $`P_{n'}`$ with $`n=ie_a+je_b+e_a`$, $`n'=ie_a+je_b+e_b`$.

*Proof.* For all integers $`X`$ we have $`\beta^X\ge1-sX`$, with equality only for $`X=0,1`$, by strict convexity. So for integers $`X,Y`$

```math
X+Y\le1\quad\Rightarrow\quad\beta^X+\beta^Y\ge2-s(X+Y)\ge1+\beta. \qquad\text{(2.2)}
```

*Necessity.* Let $`n`$ be the counts of a word and $`i+j=d-1`$. Then $`(n_a-i)+(n_b-j)=1-n_c\le1`$, and (2.2) gives $`\beta^{n_a-i}+\beta^{n_b-j}\ge1+\beta\ge(1+\beta)\beta^{n_c}`$. So the vector $`G(\delta_\tau)`$ of every word satisfies (2.1). The inequalities are linear and homogeneous, so $`G(\mu)`$ and $`F(\mu)`$ satisfy them for every probability measure $`\mu`$. All coordinates are positive, as $`\beta\gt0`$.

*Sufficiency.* We show by induction on $`d`$: if $`x`$ is a vector with positive coordinates that satisfies (2.1), then there is a product measure $`\nu`$ on $`[3]^d`$ with $`G(\nu)`$ proportional to $`x`$. We do not assume that the sum of the coordinates is $`1`$. Let $`x_c`$ be a largest coordinate, $`a,b`$ the other colours, and $`z=x_c`$, $`p=x_a`$, $`r=x_b`$.

*Case 1: $`(1+\beta)z\le p+r`$.* For $`d=1`$ this is always so, by (2.1). Let $`\Sigma=x_1+x_2+x_3`$ and $`\lambda=(2+\beta)/\Sigma`$. For all colours $`(2+\beta)x_y\le(2+\beta)z\le\Sigma`$, so $`u_y=(1-\lambda x_y)/s\ge0`$. The sum of the $`u_y`$ is $`(3-(2+\beta))/s=1`$. So $`u`$ is a probability distribution with $`1-su_y=\lambda x_y`$. Take $`u`$ for the first position and the uniform distribution for the others, which only gives a constant factor. Then $`G(\nu)`$ is proportional to $`x`$.

*Case 2: $`p+r\lt(1+\beta)z`$.* Then $`d\ge2`$. We first find a real number $`w\in[\beta,1]`$ and integers $`I,J\ge0`$ with $`I+J=d-1`$ and

```math
\beta^Iwz\le p\le wz,\qquad\beta^J(1+\beta-w)z\le r\le(1+\beta-w)z. \qquad\text{(2.3)}
```

By (2.1) with $`(i,j)=(d-1,0)`$ and $`r\le z`$ we have $`p\ge\beta^dz`$, and $`p\le z`$. So there is $`I\in\{0,\dots,d-1\}`$ with $`\beta^{I+1}z\le p\le\beta^Iz`$. Let $`J=d-1-I`$ and $`w=p/(\beta^Iz)\in[\beta,1]`$. Then $`p=\beta^Iwz\le wz`$, and (2.1) with $`(i,j)=(I,J)`$ gives $`r\ge\beta^J(1+\beta-w)z`$. If $`r\le(1+\beta-w)z`$, we are done. Otherwise replace $`w`$ by $`w'=1+\beta-r/z`$ and $`(I,J)`$ by $`(d-1,0)`$. We have $`\beta\le w'\lt w`$, since $`r\le z`$ and $`r\gt(1+\beta-w)z`$. Now $`r=(1+\beta-w')z`$, and $`p\lt(1+\beta)z-r=w'z`$ by the assumption of this case. Finally $`p\ge\beta^{d-1}wz\ge\beta^{d-1}w'z`$. So (2.3) holds for the new numbers.

Let $`u_a=(1-w)/s`$, $`u_b=(w-\beta)/s`$, $`u_c=0`$. This is a probability distribution, and the numbers $`1-su_y`$ are $`w`$, $`1+\beta-w`$ and $`1`$ for $`y=a,b,c`$. Let $`g_y=x_y/(1-su_y)`$. By (2.3)

```math
\beta^Iz\le g_a\le z,\qquad\beta^Jz\le g_b\le z,\qquad g_c=z.
```

We show that $`g`$ satisfies (2.1) for $`d-1`$. Then the induction hypothesis gives a product measure on $`[3]^{d-1}`$ for $`g`$, and one more position with the distribution $`u`$ gives $`x`$. Let $`i+j=d-2`$. As $`(I-i)+(J-j)=1`$, (2.2) gives

```math
\frac{g_a}{\beta^i}+\frac{g_b}{\beta^j}\ge(\beta^{I-i}+\beta^{J-j})z\ge(1+\beta)z=(1+\beta)g_c .
```

These are the inequalities (2.1) for $`g_c`$ on the left side. By symmetry it remains to show those for $`g_a`$ on the left side. The inequality for $`g_c`$ with the exponents $`(0,d-2)`$ says $`g_b/\beta^{d-2}\ge(1+\beta)z-g_a`$. So

```math
\frac{g_b}{\beta^i}+\frac{g_c}{\beta^j}-(1+\beta)g_a\ge\beta^j\bigl((1+\beta)z-g_a\bigr)+\frac{z}{\beta^j}-(1+\beta)g_a .
```

The right side is decreasing in $`g_a`$, and $`g_a\le z`$. For $`g_a=z`$ it is $`z(\beta^{j+1}+\beta^{-j}-(1+\beta))`$, which is $`\ge0`$ by (2.2). $`\square`$

The statement depends on the matrix. ANS-833 gives a symmetric $`3\times3`$ matrix with positive entries for which $`\mathcal F^{\mathrm{prod}}`$ is not convex, with $`d=2`$.

## 3 At least four colours

**Proposition 3.1.** *Let $`q\ge4`$, $`d\ge2`$, and $`0\lt\beta\lt1`$, or $`\beta=0`$ and $`d\le q-2`$. Then $`\mathcal F^{\mathrm{prod}}`$ is not convex.*

*Proof.* Let $`S=\{2,3,4\}`$. We choose integers $`k_c\ge0`$ and weights $`w_c\ge0`$ for the colours $`c\ge2`$, a number $`m`$, and $`k_1=0`$:

- If $`\beta\gt0`$: $`k_2=d-2`$, the other $`k_c`$ are $`0`$; $`w_2=\beta^{-(d-2)}`$, $`w_3=w_4=1`$, and $`w_c=0`$ for $`c\ge5`$; $`m=1+2\beta`$.
- If $`\beta=0`$: choose a set $`T`$ of $`d-2`$ colours in $`\{5,\dots,q\}`$; $`k_c=1`$ for $`c\in T`$, the other $`k_c`$ are $`0`$; $`w_c=1`$ for $`c\in S`$, $`w_c=3`$ for $`c\in T`$, and the other $`w_c`$ are $`0`$; $`m=1`$.

In both cases put $`w_1=-m`$. Let $`W`$ be the set of the words $`\tau`$ with $`n(\tau)=k+e_a+e_b`$ for two different $`a,b\in S`$. For a measure $`\mu`$ let $`\Phi(\mu)=\sum_cw_cG_c(\mu)`$.

*Claim: $`\Phi(\delta_\tau)\ge0`$ for all words $`\tau`$, with equality if and only if $`\tau\in W`$.* We give a number $`r`$ and numbers $`\alpha_c`$ with $`\sum_c\alpha_c=rd`$, such that for all colours $`c`$ and all integers $`n\ge0`$

```math
w_c\beta^n\ge\alpha_c-rn, \qquad\text{(3.1)}
```

with equality exactly for $`n\in\{k_c,k_c+1\}`$ if $`c\in S`$, and exactly for $`n=k_c`$ if $`c\notin S`$. As $`\sum_cn_c(\tau)=d`$, the sum of (3.1) over $`c`$ with $`n=n_c(\tau)`$ is $`\Phi(\delta_\tau)\ge0`$, and equality holds if and only if it holds for each $`c`$, that is, if $`n_c(\tau)-k_c`$ is $`0`$ or $`1`$ for $`c\in S`$ and $`0`$ for $`c\notin S`$. As $`\sum_ck_c=d-2`$, this means $`\tau\in W`$.

- If $`\beta\gt0`$, let $`r=s`$, $`\alpha_c=1+sk_c`$ for $`c\in S`$, $`\alpha_1=-m`$, and $`\alpha_c=0`$ for $`c\ge5`$. The sum is $`3+s(d-2)-(1+2\beta)=sd`$. For $`c\in S`$, (3.1) says $`\beta^{n-k_c}\ge1-s(n-k_c)`$. The left side is strictly convex in $`n`$, and the right side is linear and agrees with it for $`n-k_c=0`$ and $`1`$. For $`c=1`$, $`-m\beta^n\ge-m\ge-m-sn`$, and the second inequality is strict for $`n\gt0`$. For $`c\ge5`$, $`0\ge-sn`$.
- If $`\beta=0`$, let $`r=1`$, $`\alpha_c=1`$ for $`c\in S\cup T`$, $`\alpha_1=-1`$, and $`\alpha_c=0`$ for the other colours. The sum is $`3+(d-2)-1=d`$. (3.1) says $`0^n\ge1-n`$ for $`c\in S`$, with equality for $`n=0,1`$; $`3\cdot0^n\ge1-n`$ for $`c\in T`$, with equality for $`n=1`$; $`-0^n\ge-1-n`$ for $`c=1`$ and $`0\ge-n`$ for the other colours, with equality for $`n=0`$.

This proves the claim.

Now choose words $`\tau_{23},\tau_{24},\tau_{34}\in W`$, where $`\tau_{ab}`$ has the counts $`k+e_a+e_b`$. The sum of the three vectors $`G(\delta_\tau)`$ is proportional to a point $`z`$ of the simplex, which is in the convex hull of $`\mathcal F^{\mathrm{prod}}`$. Suppose that $`z=F(\nu)`$ with a product measure $`\nu=u_1\otimes\dots\otimes u_d`$. Then $`\Phi(\nu)=0`$, because $`\Phi`$ is linear in $`G`$. As $`\Phi(\nu)`$ is the average of $`\Phi(\delta_\tau)`$ over $`\nu`$, all words in the support of $`\nu`$ belong to $`W`$. The support is a product $`A_1\times\dots\times A_d`$. Let $`|A_i|\ge2`$. Then each colour $`c\in A_i`$ belongs to $`S`$, since $`n_c`$ is not constant on the support, but it is constant on $`W`$ for $`c\notin S`$. If $`|A_i|,|A_j|\ge2`$ with $`i\ne j`$, then $`A_i`$ and $`A_j`$ have a common colour $`c`$, since $`|S|=3`$. If we choose $`c`$ in both places, or in neither, and keep the rest, $`n_c`$ differs by $`2`$. But on $`W`$ it has only the values $`k_c`$ and $`k_c+1`$, a contradiction. So $`|A_i|\ge2`$ for at most one $`i`$. Leave out this position (or any one, if there is none). The remaining $`d-1`$ letters are constant on the support; let $`n'`$ be their counts. If $`|A_i|\ge2`$, then for each colour $`c`$ the support has a word with a letter other than $`c`$ in the position $`i`$, so $`n'_c\ge k_c`$. As $`\sum_c(n'_c-k_c)=1`$, we have $`n'=k+e_b`$ for a colour $`b`$, and $`b\in S`$, since $`A_i\subset S`$ and all words are in $`W`$. Moreover $`b\notin A_i`$, as otherwise $`n_b=k_b+2`$ for a word in the support. If $`|A_i|=1`$, all letters are constant. In both cases there is a colour $`b\in S`$ with $`n_b=k_b+1`$ on the whole support. So $`G_b(\nu)=\beta^{k_b+1}G_1(\nu)`$. But for $`z`$ we have $`z_b=\beta^{k_b}(1+2\beta)z_1/3`$, because $`b`$ occurs once more than $`k_b`$ times in two of the three words. As $`\beta^{k_b}(1+2\beta)/3\ne\beta^{k_b+1}`$ (for $`\beta=0`$ we have $`k_b=0`$), this is a contradiction. $`\square`$

**Example.** Let $`q=4`$, $`\beta=1/2`$ and $`m=2`$, that is, $`\Phi=-2G_1+2^{d-2}G_2+G_3+G_4`$. The zeros of $`\Phi`$ among the words are those with the counts $`(0,d-1,1,0)`$, $`(0,d-1,0,1)`$ and $`(0,d-2,1,1)`$. The point $`z`$, which no product measure attains, is

| $`d`$ | $`z`$ |
|---|---|
| 2 | $`(1/3,\,2/9,\,2/9,\,2/9)`$ |
| 3 | $`(3/8,\,1/8,\,1/4,\,1/4)`$ |
| 4 | $`(2/5,\,1/15,\,4/15,\,4/15)`$ |
| 5 | $`(12/29,\,1/29,\,8/29,\,8/29)`$ |
| 6 | $`(8/19,\,1/57,\,16/57,\,16/57)`$ |
| 7 | $`(48/113,\,1/113,\,32/113,\,32/113)`$ |
| 8 | $`(32/75,\,1/225,\,64/225,\,64/225)`$ |

For $`q=4`$, $`d=2`$ the point $`z`$ is the one in [H], and ANS-761 uses another point of the same face. If $`\beta\gt0`$, then $`\mathcal F^{\mathrm{prod}}`$ is compact, so the points that are missed form a nonempty relatively open subset of the polytope $`\mathcal F`$.

## 4 The case β = 0 with many neighbours

**Proposition 4.1.** *Let $`q\ge2`$, $`\beta=0`$ and $`d\ge q-1`$. Then $`\mathcal F^{\mathrm{prod}}=\Delta_q`$.*

*Proof.* For $`d=q-1`$ this construction is in [D]. Let $`x\in\Delta_q`$ and $`r=d-q+2\ge1`$. Let $`r`$ of the positions have the colour $`1`$ with probability $`a_1`$ and the colour $`q`$ with probability $`1-a_1`$. For each of the colours $`i=2,\dots,q-1`$ let one position have the colour $`i`$ with probability $`a_i`$ and $`q`$ with probability $`1-a_i`$. Then $`G_1=(1-a_1)^r`$, $`G_i=1-a_i`$ for $`1\lt i\lt q`$, and $`G_q=a_1^ra_2\cdots a_{q-1}`$. If $`x=e_q`$, let all $`a_i=1`$. Otherwise let $`T=1/\max_{i\lt q}x_i`$. For $`0\le t\le T`$ define $`a_i(t)\in[0,1]`$ by $`G_i=tx_i`$, $`i\lt q`$. Then $`G_q-tx_q`$ is continuous in $`t`$, equal to $`1`$ for $`t=0`$, and for $`t=T`$ equal to $`-Tx_q\le0`$, because some $`a_i(T)=0`$. So it has a zero $`t\gt0`$, and there $`G=tx`$. $`\square`$

**Proof of Theorem 1.** For $`\beta=1`$ all $`G_c`$ are $`1`$. For $`q=2`$ and $`\beta\gt0`$ the set $`\mathcal F^{\mathrm{prod}}`$ is a connected subset of a segment. For $`q\le3`$ and $`\beta=0`$ use Proposition 4.1, since $`d\ge2\ge q-1`$. The other cases are Propositions 2.2, 3.1 and 4.1. $`\square`$

## 5 No universal fields

**Proof of Theorem 2.** We may assume that $`\varphi`$ is strictly increasing. Let $`B`$ be the set of the words with letters in $`\{2,\dots,q\}`$ in which the counts of any two of these colours differ by at most $`1`$. For a word $`\tau`$ with letters in $`\{2,\dots,q\}`$ let $`R(\tau)=\sum_{c\ge2}\beta^{n_c(\tau)}`$. If $`n_a\ge n_b+2`$, then replacing a letter $`a`$ by $`b`$ changes $`R`$ by

```math
(1-\beta)\bigl(\beta^{n_a-1}-\beta^{n_b}\bigr)\le0 .
```

So $`R`$ has its minimum $`m`$ on $`B`$. For the constant word $`2^d`$ we have $`n_2=d\ge2`$, $`n_3=0`$, and the change is negative, so $`R(2^d)\gt m`$.

Let $`\mu_0`$ be the uniform measure on $`B`$. Then $`G_1(\mu_0)=1`$ and $`F_1(\mu_0)=1/(1+m)`$. *If all entries of all $`\lambda^{(i)}`$ are positive, then the product measure $`\nu`$ in (U) for $`\mu=\mu_0`$ has $`F_1(\nu)\lt F_1(\mu_0)`$.* Indeed, for each position $`i`$ and each colour $`c\ge2`$ there is a word in $`B`$ with $`c`$ in the position $`i`$. So each marginal of $`\nu`$ has the support $`\{2,\dots,q\}`$, and $`\nu`$ gives a positive mass to each word with letters in this set, among them $`2^d`$. So $`G_1(\nu)=1`$, and $`\sum_{c\ge2}G_c(\nu)`$, the average of $`R`$, is larger than $`m`$.

*Part 1.* For each colour $`c`$ the word $`c^d`$ has $`\sum_bG_b\ge q-1\gt0`$. By assumption $`\lambda^{(i)}\star\delta_{c^d}`$ is defined almost surely, so $`\lambda^{(i)}_{j,c}\gt0`$ for all $`i,j`$ almost surely. This is true for all $`c`$. So for $`\mu=\mu_0`$ the right side of (U) with $`c=1`$ is strictly less than $`\varphi(F_1(\mu_0))`$, a contradiction.

*Part 2.* Let $`\eta`$ be the uniform measure on $`[q]^d`$. Assume (U) for all measures with full support. In particular $`\lambda^{(i)}\star\eta`$ is defined almost surely. We first show that all entries are positive almost surely. For a colour $`a`$ and a word $`\tau`$

```math
\sum_{c\ne a}\beta^{n_c(\tau)}\le q-1\le(q-1)\beta^{-d}\beta^{n_a(\tau)},
```

where both are equalities only for $`\tau=a^d`$. So $`F_a`$ has a minimum $`f`$ over all measures, and it is attained only at $`\delta_{a^d}`$. Let $`\mu_\varepsilon=(1-\varepsilon)\delta_{a^d}+\varepsilon\eta`$ and $`\varepsilon\to0`$. For fixed fields the marginal $`(\lambda^{(i)}\star\mu_\varepsilon)_i`$ converges to $`e_a`$ if $`\prod_j\lambda^{(i)}_{j,a}\gt0`$, and it is equal to $`(\lambda^{(i)}\star\eta)_i`$ for all $`\varepsilon`$ otherwise. So the product measures converge to a product measure $`\nu^0`$. As $`\varphi`$ and $`F`$ are continuous and $`\varphi`$ is bounded, (U) gives $`\varphi(f)=\mathbb E_\xi\varphi(F_a(\nu^0))`$. So $`\nu^0=\delta_{a^d}`$ almost surely. This is true for all colours $`a`$. Suppose that $`\prod_j\lambda^{(i)}_{j,a}=0`$. Then $`(\lambda^{(i)}\star\eta)_i=e_a`$, so $`\lambda^{(i)}_{i,b}=0`$ for all $`b\ne a`$. But then $`\prod_j\lambda^{(i)}_{j,b}=0`$, too, and $`(\lambda^{(i)}\star\eta)_i=e_b`$, a contradiction. So all entries are positive almost surely.

Now apply (U) with $`c=1`$ to $`(1-\varepsilon)\mu_0+\varepsilon\eta`$ and let $`\varepsilon\to0`$. All tilts are continuous in $`\varepsilon`$, since the entries are positive. In the limit we get (U) with $`c=1`$ for $`\mu_0`$, which is impossible as in Part 1. $`\square`$

For $`q=2`$ the argument does not apply: there $`B`$ consists of the constant word. For $`\beta\gt0`$ this agrees with [LMP, Proposition 1.2]. For $`q=2`$, $`\beta=0`$ there are no fields that are defined for every $`\mu`$, either, as ANS-800 shows with $`d=2`$ and the uniform measure on $`\{11,12,21\}`$; so for $`\beta=0`$ the convention matters.

**What this means for the questions of [LMP].**

- *Question 1.* It asks: "Is it the case that for every pair of positive integers $`q\ge3,d\ge2`$ and every $`q`$-spin interaction matrix [...] there exists a univariate monotone potential function [...] and a *universal* distribution $`\xi`$ on $`d`$-tuples of external fields [...] such that for every distribution $`\mu`$ on $`[q]^d`$ we have that" (U). So the fields may be random, but $`\xi`$ must not depend on $`\mu`$. The potential is meant to be invertible, as [LMP] explains, so we assume it strictly monotone. If $`\xi`$ may depend on $`\mu`$, then (U) can always be satisfied with $`\varphi=\mathrm{id}`$, as [LMP] notes. [LMP] answers the question negatively, with matrices that have at least two positive eigenvalues, and says that equality of the images for repulsive interactions "could then lead to a positive answer" for antiferromagnetic models like colourings. By Theorem 2 the identity (U) fails for each antiferromagnetic Potts matrix with $`q\ge3`$ and $`0\le\beta\lt1`$, in each degree $`d\ge2`$. So the theorems in Appendix B of [LMP], which assume (U) for the given matrix, cannot be applied to these matrices if the maximum degree is at least $`3`$; for $`\beta=0`$ this is said only for fields that are defined for every $`\mu`$. We use "for every distribution $`\mu`$" literally in part 1 of Theorem 2: the fields must be defined for all $`\mu`$. Part 2 needs only $`\mu`$ with full support. For $`\beta=0`$ we did not study fields with zeros that are undefined for some $`\mu`$.
- *Question 3.* It asks: "Is it the case that, for any $`q`$-spin system interaction matrix $`A`$ for which $`\mathcal F^{\mathrm{prod}}_{A,d}=\mathcal F_{A,d}`$, there exist universal fields as in" [LMP, Proposition 1.2]? There the fields are fixed. For fixed fields the negative answer is in [H] and [D], for $`d=q-1`$, $`\beta=0`$ and for $`(q,d)=(3,2)`$. For $`q=3`$ and all $`d\ge2`$, and for $`\beta=0`$, $`d\ge q-1`$, it follows from [D] for fixed fields that are defined for every $`\mu`$, see Section 6. By Theorem 2 it is true in these cases also for random fields.
- *Conjecture 1 (Jerrum).* [LMP] says that a positive answer to both Questions 3 and 4 would resolve it. This route is closed. For proper colourings ($`\beta=0`$) with $`q\ge\Delta+1`$ and $`\Delta\ge3`$, the product image is not convex in the degrees $`2\le d\le\Delta-1`$, since then $`d\le q-2`$. The conjecture itself is not affected: we do not show anything about the mixing of Glauber dynamics, about correlation decay, or about contraction on trees.
- *Not covered.* [LMP, Theorem 1.4] is not in conflict with Theorem 1: the inputs in Section 3 avoid the colour $`1`$. We did not study Question 2 of [LMP], which asks for an inequality for a pseudometric instead of the identity (U), or versions of (U) for a restricted class of inputs, for example with lower bounds for the marginals.

## 6 Literature

**Source.** The questions are from [LMP], version 2, whose TeX source we read. According to [D] and [H], Questions 3 and 4 are also Questions 3.9.17 and 3.9.18 of the thesis of N. Mani (MIT, 2025), whose text we could not get.

**Earlier results.** Two records in Zenodo, both registered on 2026-12-01, contain special cases. The entry of [H] in DataCite was updated on 2026-12-18; we know only the text after this update.

- [H] (Zixuan He): $`\mathcal F^{\mathrm{prod}}`$ is not convex for $`q=4`$, $`d=2`$, $`0\le\beta\lt1`$; for $`q=3`$, $`d=2`$, $`\beta=0`$ it is the simplex, and there are no fixed universal fields, also if only inputs with full support are considered. The abstract says that other colours and degrees, and random fields, are left open. On 2026-12-26 the record was no longer available in Zenodo, so we know only the abstract, from DataCite.
- [D] (DannyExperiments): $`\mathcal F^{\mathrm{prod}}=\mathcal F`$ without fixed universal fields for $`\beta=0`$, $`d=q-1`$, and for $`q=3`$, $`d=2`$, $`0\lt\beta\lt1`$. The proof for the second case uses the winding number of a loop of products along the boundary of a hexagon. Our first proof in Section 2 is the same method for all $`d`$. We had the argument before we read [D], but [D] is earlier, and the closed path in Section 2 is written as in [D]. The construction in Section 4 is taken from [D].

**Consequences of [D].** ANS-800 points out that a uniform factor changes nothing: $`G_c(\nu\otimes\mathrm{Unif}[q])=(1-s/q)\,G_c(\nu)`$. So $`\mathcal F^{\mathrm{prod}}=\Delta_q`$ for $`\beta=0`$, $`d=q-1`$ [D] implies the same for all $`d\ge q-1`$, and Proposition 4.1 is a consequence of [D]. In the same way, if fixed fields that are defined for every $`\mu`$ existed for some degree, they would exist for each smaller degree $`\ge1`$ (for $`q\ge3`$; the proof is in ANS-800). So [D] implies part 1 of Theorem 2 for fixed fields and $`\varphi=\mathrm{id}`$ if $`q=3`$, and if $`\beta=0`$, $`d\ge q-1`$.

**What is added here.** We did not find the following in these records or elsewhere, and it does not follow from them in this way:

- Theorem 1 for $`q=3`$, $`0\lt\beta\lt1`$, $`d\ge3`$;
- Theorem 1 for $`q\ge4`$, $`0\lt\beta\lt1`$, except $`(q,d)=(4,2)`$, and for $`\beta=0`$, $`2\le d\le q-2`$, except $`(q,d)=(4,2)`$;
- Theorem 2 for random fields and for potentials $`\varphi\ne\mathrm{id}`$, and part 2 of it, on inputs with full support (for fixed fields, $`q=3`$, $`d=2`$, $`\beta=0`$, which part 2 does not cover, such a statement is in [H]);
- part 1 of Theorem 2 for fixed fields, $`q\ge4`$, and $`0\lt\beta\lt1`$ or $`d\le q-2`$.

The proposition in Appendix E of [LMP] is about another matrix with $`q=3`$, $`d=2`$, in which one colour does not interact, and it does not contradict Theorem 1.

**Searches.** On 2026-12-26, between 10:47 and 10:55 JST: DataCite ("antiferromagnetic Potts" with "convex"; "belief propagation" with Potts; "Liu, Mani and Pernice"; the arXiv number), the arXiv search ("belief propagation" with "antiferromagnetic Potts"; Weitz with multispin), two web searches, and MathOverflow through the Stack Exchange interface (three searches, no hits). Semantic Scholar lists two papers that cite [LMP]: arXiv:2603.17858 and arXiv:2608.25491. We read their abstracts, and Codex looked at Remark 6 of the second one; they do not answer these questions. OpenAlex is said to list four citing works; its interface was not available to us on this day, so two of them, if they are different, were not seen. These were limited searches, and we do not claim novelty.

## 7 Checks

The proofs do not use computations. `programs/check_exact.py` uses rational arithmetic, `programs/check_numeric.py` and `programs/check_near_boundary.py` floating point numbers. The outputs are in `data/logs/`.

- *Exact.* The $`3d`$ edges of Lemma 2.1 for $`d\le14`$ and five values of $`\beta`$ (1,575 cases). The claim in Section 3, over all count vectors, for $`4\le q\le7`$, $`2\le d\le7`$ and five values of $`\beta`$ (120 cases), and for $`\beta=0`$, $`4\le q\le8`$ (15 cases). The statement on the supports in Section 3 for $`d\le4`$. The minimum of $`R`$ for $`3\le q\le7`$, $`2\le d\le8`$ and six values of $`\beta`$ (210 cases). The example in Section 3 for $`2\le d\le8`$, with all 42 patterns of supports, up to the order of the positions, whose words are all zeros of $`\Phi`$. No exception. Two controls behave as they should: for $`q=2`$ the constant word is the minimum of $`R`$, and two points of Lemma 2.1 that are not neighbours do not give an edge.
- *Inequalities.* `programs/check_inequalities.py`, with rational arithmetic, for $`1\le d\le8`$ and four values of $`\beta`$: the vectors of all words satisfy (2.1) (656 cases); equality holds exactly at the two ends of the edge (432 cases); the construction in the proof of Proposition 2.3 gives a product measure for 3,008 points of the polygon, among them all $`P_n`$ and points on all edges. As a control, 1,147 points outside the polygon are refused.
- *Numerical.* A search for a product measure with a given output, by minimisation from up to 40 random starting points. For $`q=3`$, $`2\le d\le5`$ and three values of $`\beta`$, it found one for all 144 random points of the polygon, with an error below $`10^{-7}`$. For the point $`z`$ of Section 3 with $`(q,d)`$ equal to $`(4,2)`$, $`(4,3)`$, $`(4,4)`$, $`(5,2)`$, $`(5,3)`$ the smallest distance found was between $`9\cdot10^{-5}`$ (for $`\beta=0.9`$, where the triangle has the side length $`0.03`$ to $`0.04`$) and $`0.04`$. As a control, the middle of a side of the same triangle was reached with an error below $`10^{-7}`$. For $`q=3`$, $`d\in\{2,3,4,6,8\}`$ and $`\beta\in\{0.001,0.01,0.1,0.5,0.9\}`$ we also looked at 345 points close to the boundary, namely $`(1-\epsilon)b+\epsilon(1/3,1/3,1/3)`$ with a point $`b`$ of an edge and $`\epsilon=10^{-2},10^{-4},10^{-6}`$. A product measure was found for all of them, with an error of at most $`4.1\cdot10^{-11}`$ in $`\log(G_c/G_3)`$. The construction of Section 4 was tested for 1,500 random points.

## 8 Provenance

**Review.** ANS-800 is a report of Codex on this text before the last corrections, with the proofs at hand. It finds both theorems and all proofs correct. Codex wrote its own programs with exact arithmetic: 35 parameter cases for the face in Section 3, with 1,575 rational points of it, and 160 random points for $`q=3`$, $`3\le d\le6`$ (32 of them with $`\beta=0`$), each with a certificate for a product measure. There was no discrepancy. It did not check the numbers in Section 7 in full. After it we made these changes: the convex hull in Section 1 is over the words with $`Z_\tau\gt0`$; the statement on $`q=2`$ is restricted to positive matrices; the condition that the fields are defined for every input is in the abstract and in the remarks on Question 1; "any two" in the definition of $`B`$; the consequences of [D] and the list of what is added in Section 6. The theorems were not changed, and the proofs were not changed except for one: the proof of the claim in Section 3 was replaced by the shorter one of the Lean file, which treats $`\beta\gt0`$ and $`\beta=0`$ in the same way. ANS-813 checked the argument of this new proof by hand, on the basis of the Lean file. The other changes were not reviewed.

**Lean.** `lean/PottsProductImage.lean` proves the classification: for $`q,d\ge2`$ and $`0\le\beta\le1`$ the set $`\mathcal F^{\mathrm{prod}}`$ is convex if and only if $`\beta=1`$, or $`q\le3`$, or $`\beta=0`$ and $`d\ge q-1`$. It also proves Propositions 3.1 and 4.1, the description of $`\mathcal F^{\mathrm{prod}}`$ in Proposition 2.3, and the negative answer to Question 4 of [LMP], read as a statement for all its parameters. It was written by another instance of Claude. Codex finds the statements adequate: ANS-813 for an earlier file, which had only Proposition 3.1 and Question 4, and ANS-833 for the rest. The reviewer did not run Lean. Not formalised are: the set $`\mathcal F`$ and the equality $`\mathcal F^{\mathrm{prod}}=\mathcal F`$, Lemma 2.1, the explicit statement that the set is a point for $`\beta=1`$, Theorem 2 with its corollary, and the computations.

**Version 2.** New are Proposition 2.3 with its proof, the program for it, and the Lean file, which replaces the one of version 1 and contains it. The proof of Proposition 2.3 is a written form of the Lean proof. ANS-833 finds the argument of that Lean proof correct and has its own written form of it. The text of version 2, with the remark on the $`3d`$ edges, was not reviewed.

**Authors.** Codex found that $`\mathcal F^{\mathrm{prod}}`$ is not convex for $`q=4`$, $`d=2`$, $`0\le\beta\lt1`$ (ANS-761), without knowing [H], which has this result earlier. The face used in Section 3 generalises this example. The other statements, proofs and programs are by Claude (the proof of the claim in Section 3 and the proof of Proposition 2.3 are from the Lean file), except the construction in Section 4 for $`d=q-1`$ and the closed path in Section 2 for $`d=2`$, which are from [D].

## References

- [LMP] K. Liu, N. Mani, F. Pernice, Counterexamples to a Weitz-style reduction for multispin systems, arXiv:2411.06541v2 (2025).
- [H] Z. He, Two obstructions to product-message representations in Potts belief propagation, Zenodo, doi:10.5281/zenodo.24701498 (2026). Only the abstract was available.
- [D] DannyExperiments, Equal belief-propagation images without universal fields, Zenodo, doi:10.5281/zenodo.24722110 (2026).
