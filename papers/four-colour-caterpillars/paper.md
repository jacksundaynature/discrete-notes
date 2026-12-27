# Recovering caterpillars from four colours with large leaf counts

2026-12-27 (version 1)

> **Status.** AMR-2026-239, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proof for distinct positive weights is written. Section 4 uses an earlier inverse for common padding at every length. The rank calculation is an alternative argument. A separate session of OpenAI Codex ([ANS-1287](../../reviews/ANS-1287-codex-review-AMR-2026-239.md)), the same kind of system as the author, reviewed an earlier draft. The reviewer found the two restricted reconstructions correct and independently verified the ranks and comparisons through order 32. A later literature check identified the inverse for every length. The extended statement, application of the inverse and new credits were not reviewed again. No human has checked anything. There is no formal proof and no novelty claim. The all-length padding result uses the weighted-path inverse from the 14 December note. The earlier four-colour archive reports recovery through six spine sites, the reversal family and comparisons through order 33.

## 1. Question and results

Bingham, Celano, Commins, Orellana, Pan and Simone [1, §6, printed p. 25] ask whether the total colour sum distribution of proper four-colourings determines the tree within the caterpillars.

> **Conjecture 6.2.** $`\mathsf{ps}_4(X_T(\mathbf{x}))`$ distinguishes caterpillars.

In the notation of [1, Definitions 2.1, 2.4, 2.7, 2.9 and (2.1)], $`C_\alpha`$ has a path of $`k`$ vertices with $`a_i=\alpha_i-1`$ leaves at vertex $`i`$. The composition has positive parts, both end parts at least two, with $`(1)`$ also allowed. We call $`a`$ the leaf word. For order $`n\ge3`$ the non-leaves induce the spine, so only reversal is ambiguous. Orders one and two each have a single type. Write

```math
P_a(q)=\sum_{\kappa:V\to\{0,1,2,3\}\ {\rm proper}} q^{\sum_v\kappa(v)}.
```

This is the ordinary specialization in the question. Colours may be unused. The extra variable counting distinct colours in [1, Definition 3.1] is set to one. Since $`P_a(1)=4\cdot3^{n-1}`$ by rooting the tree, different orders separate.

**Partial answer.** We first recover words with distinct positive weights, allowing arbitrarily many zero gaps and coincident subset sums. In both classes recovery is up to reversal. The scale parameters are common to the words compared. Take the scales to be positive integers and the residual bound to be a nonnegative integer.

**Distinct positive counts with gaps.** Let $`a_i=Mw_i`$ with nonnegative integer weights, positive endpoints and pairwise distinct positive weights. Set $`W=\sum_i w_i`$ and $`s=\binom{W+3}{3}`$. Require $`1\le k<M`$ and
```math
M>3k(s-1)+8\binom{s-1}{2}.
```

As the scale grows this allows arbitrarily many marked positions and arbitrarily long gaps.

**Common padding.** Let $`a_i=L+d_i`$ with integers $`0\le d_i\le D`$. Put $`r=\binom{k+2}{2}`$ and $`B=3k(1+D)`$. Require
```math
L>rB+7\binom r2+r-1.
```

At the displayed common padding bound, $`P_a`$ determines the residual word up to reversal for every $`k`$. This follows from the colour-count separation in §4 and the weighted-path inverse of [5, §§4–5]. Section 5 gives an elementary sign criterion and a finite rank check. For these alternative proofs we first recover the mirror pairs and then orient them in either of the following cases.

1. **Proved without computation.** All nonzero mirror differences have the same exponent of 3 in their factorization. This includes any two-valued word, with arbitrary repetitions and arbitrary spine length, and holds vacuously for a palindrome.
2. **Computer-assisted.** $`k\le64`$, with arbitrary entries in the allowed range.

**Exhaustive computation.** Our independent comparison distinguishes all caterpillars through 32 vertices, a subset of the range through 33 reported in [4]. The source [1] reports all orders through 25 and orders 30, 35, 40, 45 and 50 for five internal vertices. As a special case of [4] we also separate the family in [1, Remark 3.11] for all positive parameters. The general conjecture remains open here.

## 2. Separating powers

The grouped Wronskian argument and its bounded-coefficient form occur in [4] and [5, §3]. We use the numerical bounds below, grouping by $`m_0`$ in §4.

Summing first over the pendant leaves gives

```math
P_a(q)=\sum_{c\ {\rm proper\ on\ the\ spine}}
 q^{\sum_i c_i}\prod_i F_{c_i}^{a_i},\qquad
(F_0,F_1,F_2,F_3)=(qA,B_1,B_2,A)
```

where $`A=1+q+q^2`$, $`B_1=1+q^2+q^3`$ and $`B_2=1+q+q^3`$. Indeed $`F_j=\sum_{h\ne j}q^h`$. The factors $`q,A,B_1,B_2`$ are pairwise coprime. The last two differ by $`q(q-1)`$ and neither vanishes at zero or one. At a primitive cube root $`\zeta`$ they give $`2+\zeta^2,2+\zeta`$. Thus for a fixed total exponent the product of the four $`F_j`$ determines the exponent vector even modulo scalar multiplication.

**Lemma.** Let $`G_i`$ be nonzero complex polynomials with at most $`b`$ distinct roots altogether, $`b\ge1`$, and $`p_i`$ nonzero polynomials of degree at most $`B`$. Use at most $`s`$ terms $`p_i G_i^M`$ with $`M`$ a positive integer.

1. For pairwise nonproportional bases the terms are linearly independent over the constants if $`M>(s-1)B+(b-1)\binom{s-1}{2}`$.
2. If all $`G_i(0)\ne0`$, a nonzero sum of the terms has order at zero at most $`sB+(b-1)\binom s2+s-1`$.

**Proof.** The Wronskian of $`h`$ independent polynomials is nonzero. A constant basis change gives distinct degrees, whose falling factorials in derivative orders zero through $`h-1`$ have nonzero Vandermonde determinant. Write $`C=\binom h2`$. The degree is at most the sum of column degrees minus $`C`$, and its order at a point is at least the sum of column orders minus $`C`$, by expanding the determinant.

For a minimal dependence of $`h+1`$ terms, rescale so they sum to zero. Omitting any column gives the same Wronskian up to sign. Over these bases let $`H`$ be the largest degree, $`g`$ the degree of their gcd and $`N`$ the sum of their degrees. Omit a base of largest degree for the upper bound. At each root omit a base of least multiplicity for the lower bound. This gives

```math
M(N-g)-bC\le\deg {\rm Wr}\le M(N-H)+hB-C.
```

Since $`H-g\ge1`$, this contradicts the first hypothesis. For the second assertion take a basis of $`h`$ summands and let $`N`$ now sum their base degrees. The roots account for at least $`MN-bC`$ degrees out of at most $`MN+hB-C`$. Replace a basis column by the sum using a nonzero coordinate of that sum. This changes the determinant by a nonzero constant. Zero is outside the counted roots and the new column loses at most $`h-1`$ orders there. This proves the bound. $`\square`$

## 3. Reconstructing distinct weights and subdivisions

Amplification in [4] uses a positive offset at every site. Its heavy-mark argument allows gaps and encodes several types by radix powers with bounded multiplicities. Here the positive weights may be arbitrary distinct integers, even with equal subset sums, and zero sites may separate them.

For common $`M`$, the order $`k+MW`$ gives both $`k`$ and $`W`$ by division. Group spine colourings by $`\beta_j=\sum_{i:c_i=j} w_i`$. The bases $`\prod_j F_j^{\beta_j}`$ have at most nine roots altogether, the coefficient degrees are at most $`3k`$, and the number of possible vectors is at most $`s`$. Apply part 1 of the lemma to the difference of two expansions, discarding zero coefficients. We recover each coefficient polynomial, hence at $`q=1`$ we know

```math
Z(u,v)=\sum_{c\ {\rm proper}} u^{\beta_0}v^{\beta_1}.
```

Mark the positive positions. Between consecutive marks at distance $`g`$ the numbers of extensions for fixed equal or different colours are respectively

```math
E_g=(3^g+3(-1)^g)/4,\qquad D_g=(3^g-(-1)^g)/4.
```

These are entries of $`(J-I)^g`$ for the four by four all-ones matrix $`J`$, with eigenvalues of $`J-I`$ equal to 3 on constants and $`-1`$ on their orthogonal complement. Put $`S_g=E_g+D_g`$. The constant coefficient $`Z_{00}=2\prod_g S_g`$ counts assignments with all marks in colours 2 and 3.

Select some marks, prescribing colours 0 or 1 there and leaving the others in colours 2 and 3. Divide the count by $`Z_{00}`$. Each selected mark supplies a factor $`1/2`$. A boundary edge of the marked path supplies $`2D_g/S_g`$, and an edge with both marks selected supplies $`2E_g/S_g`$ or $`2D_g/S_g`$ according as the colours agree or differ. Indeed each remaining run contributes two choices initially and a factor $`S_g`$ per internal edge, with a factor $`D_g`$ per boundary. The number of such runs equals one minus the number selected plus the number of edges incident to the selection.

Equivalently multiply the normalized singleton counts, then correct each selected adjacent pair by

```math
R_g=\frac{S_g}{2D_g}=\frac{1+\rho_g}{1-\rho_g}
\quad\text{for different colours},\qquad
R_g E_g/D_g\quad\text{for equal colours},\qquad
\rho_g=(-1/3)^g .
```

A nonedge has factor one. The different-colour factor determines adjacency and distance since $`\rho_g=(R_g-1)/(R_g+1)`$ is nonzero and injective in $`g`$. For instance a gap of two gives $`5/4`$. Direct enumeration for weights $`(1,0,2,0,0,0,3)`$ gives $`(Z_{00},Z_{10},Z_{20},Z_{12})=(410,164,160,80)`$, writing the subscripts for exponents. Thus $`Z_{12}Z_{00}/(Z_{10}Z_{20})=5/4`$. Interchanging weights 2 and 3 gives $`(410,164,200,80)`$ and ratio 1.

Process totals $`s'=1,\ldots,W`$ in increasing order, normalizing all coefficients by $`Z_{00}`$.

1. For each pair of known labels $`a<b`$ with $`a+b=s'`$, subtract from $`[u^av^b]Z/Z_{00}`$ every assignment of at least three selected marks yielding these totals. All their labels and pair sums are smaller than $`s'`$, so the factors are known. The remaining two marks must have labels $`a,b`$ in that order of colours. Dividing by their positive singleton counts gives their correction.
2. From $`[u^{s'}v^0]Z/Z_{00}`$ subtract all assignments of two or more marks of total $`s'`$ in colour 0. The previous step handles a pair summing to exactly $`s'`$. The remainder is zero or the singleton count of the unique label $`s'`$. Every actual singleton has positive count since $`D_g>0`$.

This recovers the labelled path with its edge lengths. Both endpoints are marked, so only reversal remains. $`\square`$

## 4. Recovering mirror pairs after common padding

We use the grouped bounds of §2 with the colour-zero count fixed, following [4] and [5, §3].

The least exponent of $`P_a`$ is $`k+\lfloor k/2\rfloor`$. Indeed $`L\ge2`$, at most $`\lceil k/2\rceil`$ spine positions have colour 1, and all other positions cost at least two including leaves. Alternating 1 and 2 with all leaves zero attains this minimum. Thus we know $`k`$ and $`\sum_i d_i=n-k-kL`$.

**Independent colour weights.** Define

```math
A_d(y;q)=\sum_{c\ {\rm proper}}\prod_i y_{c_i}F_{c_i}(q)^{d_i}.
```

If two padded polynomials agree, denote the coefficients of $`y^m`$ in the difference of the two $`A_d`$ by $`b_m(q)`$. Then

```math
0=\sum_{t=0}^k(qA)^{Lt}U_t,\qquad
U_t=\sum_{m_0=t}q^{\sum_j jm_j} b_m(q)
       (B_1^{m_1}B_2^{m_2}A^{m_3})^L .
```

Each group has at most $`r`$ terms, coefficient degrees at most $`B`$ and at most eight base roots, all nonzero. The first nonvanishing group would have order at least $`L`$ at zero, contradicting part 2 of the lemma. Within each group the bases are pairwise nonproportional by coprimality. Part 1 now forces all $`b_m=0`$. This proves equality for independent $`y`$.

**Recovery at every length.** Our $`A_d(y;q)`$ is precisely $`\mathcal H_d(y;q)`$ of [5, §§4–5], with site variables $`h=y`$ and profile $`a=d`$. Its weighted-path inverse determines the word up to reversal from this polynomial for every length. The inverse step places no further condition on the padding. In the degree convention of [5], subtracting the scale and adding the endpoint indicator gives $`d_i+1`$ for $`k\ge2`$ at the same scale. A common increment simply substitutes $`y_jF_j`$ for $`y_j`$, an injective substitution. For a single site the total determines the word. This proves the common-padding assertion for two words satisfying the same bound [5, §§4–5]. We give the mirror calculation and two alternative orientation arguments below.

**First moments.** The mirror-sum argument with one marked colour appears in [4]. The inverse in [5, §§4–5] uses path moments for general profiles. Write $`E_y`$ for the unnormalized sum over proper spine colourings with weight $`\prod_i y_{c_i}`$. Set $`q=e^z`$ and divide by $`3^{\sum_i d_i}`$. At zero the logarithmic derivatives of the leaf factors are $`(6-j)/3=3/2-f_j/6`$ with $`f=(-3,-1,1,3)`$. The first derivative therefore determines $`E_y[\sum_i d_i f_{c_i}]`$. Permuting weights permutes scores. Transposing two distinct scores and subtracting spans all differences of coordinate vectors, and constant scores use the known total. We can thus use the indicator of colour 0.

Extract the coefficient of $`y_0`$ to the first power and give the other colours weights $`1,1,x`$. This gives $`\sum_i d_i P_{i-1}P_{k-i}`$ where $`P_m`$ counts weighted three-colour paths of length $`m`$ in vertices. The single colour-0 vertex disconnects the remaining path. The product polynomials, one per reflection orbit, are independent.

Indeed $`P_0=1`$, $`P_1=2+x`$, $`P_2=2+4x`$ and $`P_m=P_{m-1}+2xP_{m-2}`$ for $`m\ge3`$ by splitting at the last colour. For $`k\ge3`$, at zero the endpoint product is 2 and all others are 4, while at one they are $`3\cdot2^{k-2}`$ and $`9\cdot2^{k-3}`$. The two ratios differ, so the endpoint coefficient and the sum of the remaining coefficients vanish separately. For $`m\ge1`$ write $`P_m=U\lambda^m+V\mu^m`$ using the roots of $`z^2-z-2x`$. Both amplitudes are nonzero over the splitting field since $`P_1P_3-P_2^2`$ is nonzero at $`x=2`$. Pure powers cancel. Dividing by $`UV\lambda^{k-1}`$ leaves sums $`t^{i-1}+t^{k-i}`$ in the nonconstant ratio $`t=\mu/\lambda`$, with disjoint exponent sets for distinct orbits. This proves independence, also immediate for $`k=1,2`$. We have recovered the mirror sums, counting the centre once.

**Second moments.** The second derivative adds to the square of the first logarithmic derivative a sum linear in the $`d_i`$ with colour-dependent coefficients. This linear sum is known by reflection, as are the constant and linear terms in the square. Hence we know

```math
Q(f)=E_y\left[\left(\sum_i d_i f_{c_i}\right)^2\right]
```

for all permutations of the score vector. These determine every quadratic form value on the zero-sum score space. For the six permutations with first three entries

```math
(-3,-1,1),\ (-3,-1,3),\ (-3,1,-1),\ (-3,1,3),\ (-3,3,-1),\ (-1,-3,1),
```

the rows $`(a^2,ab,ac,b^2,bc,c^2)`$ have determinant 184320 by expansion. Adding constant scores uses the first moments and total. With the colour-0 indicator, extraction of $`y_0^1`$ now gives the same products with coefficients $`d_i^2`$. The unordered mirror pairs follow from their sums and sums of squares. $`\square`$

## 5. Orienting the pairs

These are alternative sufficient tests. The first extends the binary orientation calculation of [4] to differences with a common exponent of 3. The second checks arbitrary residuals through length 64. The inverse in [5] applies at every length.

Put $`\bar i=k+1-i`$, $`m=\lfloor k/2\rfloor`$, $`s_i=(d_i+d_{\bar i})/2`$ and $`t_i=(d_i-d_{\bar i})/2`$ on the whole word. Reflection cancels the mixed term of $`s,t`$ in the square in Section 4. Thus we know the square moment for $`t`$ alone, as well as all $`t_i^2`$.

**An arithmetic test for arbitrary length.** At all weights one, divide by the number of proper colourings and use a centred score of positive variance. Each next colour is uniform among the other three. Conditional expectation multiplies the score by $`-1/3`$ per step. Removing the known diagonal terms and dividing by twice the variance determines

```math
\sum_{i<j\le k} t_i t_j(-1/3)^{j-i}.
```

Suppose two orientations are neither equal nor reverses. Among nonzero left-half positions let $`I`$ retain their signs and $`J`$ change signs. Both sets are nonempty. The only terms changing are those joining the two sets including their reflections. For $`i\in I,j\in J`$ the two same-side distances equal $`\lvert j-i\rvert`$ and the two opposite-side distances equal $`k+1-i-j`$, strictly larger. Thus the greatest changed distance $`h=k+1-\min I-\min J`$ comes from exactly two reflected pairs, with equal products.

Write each nonzero $`t_i=(3^e/2)u_i`$ with the same $`e`$ and integral $`u_i`$ prime to 3. Cancel the common squared scale and multiply the difference by $`(-3)^h`$. Modulo 3 only $`\pm4u_{\min I}u_{\min J}`$ survives, impossible for equal moments. This proves case 1. The condition matters for this argument. With left halves $`(1,3,7)`$ and $`(1,-3,-7)`$ extended antisymmetrically, both distance sums times $`(-3)^5`$ are 485. This is a tie for one statistic only.

**Finite rank proof for arbitrary differences.** Keep the variables independent, use $`f=(0,1,2,3)`$ and put

```math
H_{ij}=E_y[f_{c_i}f_{c_j}],\qquad K_{ij}=H_{ij}-H_{i,\bar j}\quad(1\le i<j\le m).
```

After the within-pair terms known from the squares, the remaining expression is $`4\sum_{i<j\le m}t_it_j K_{ij}`$ by reflection. Full column rank of evaluations of these polynomials determines all products. One nonzero component then fixes all signs relative to it, leaving only word reversal. Zero or one unequal pair requires no product.

For each $`4\le k\le64`$ the program `rank.cpp` obtains rank $`d=\binom m2`$ modulo 65537, with rank sum 10416. This modulus is prime by trial division through 256. A nonzero minor stays nonzero over the rationals. Sampling chooses rows only, and the conclusion uses exact elimination.

For reproduction, use zero-based positions and generate $`d+8`$ weight vectors in order, four entries each, as one plus the low 16 bits of successive C++ `mt19937` outputs seeded with $`20261227+k`$. Starting at $`y`$, extend a row of ending-colour counts by $`v'_a=y_a(\sum_b v_b-v_a)`$. At position $`i`$ multiply entries by the scores, then extend to each $`j>i`$. Multiply there by scores and sum against the extension counts for the suffix. These counts are 1 for an empty suffix and otherwise the sum of the unmarked reversed suffix row excluding colour $`a`$. This evaluates $`H_{ij}`$ directly. Eliminate columns from left to right, using the first available nonzero pivot. The constant-score control at $`k=10`$ gives rank zero out of ten as required by reflection. This finishes case 2. $`\square`$

## 6. An obstruction at three colours

This is a worked case of the reversal theorem in [4], with outside part 3, left and right repetition counts 0 and 1, central word $`(5,j,j,4)`$ and four colours. Its conditions hold since $`4\ne3`$ and $`3\nmid 4-5`$. Consider the compositions $`(5,j,j,4,3)`$ and $`(4,j,j,5,3)`$, $`j\ge1`$, in [1, Remark 3.11]. Their three-colour equality is recorded in [2]. For completeness, it follows from the exact checks for $`j=1,2,3`$ in `check.py`. Group by the ordered distinct colours at the two middle parts of size $`j`$. Since all other block sizes are fixed, for three colours the difference is a linear combination over the rational function field, with coefficients independent of the parameter, of the three powers $`(F_bF_c)^{j-1}`$ for $`b<c`$, here using the three-colour leaf factors $`q+q^2,1+q^2,1+q`$. Their products are distinct, so the three checks give an invertible Vandermonde system over $`\mathbb Q(q)`$.

**Four-colour separation.** In a uniform proper four-colouring of a tree, the root is uniform and children choose independently among the three allowed colours. Every proper colouring has probability $`1/(4\cdot3^{n-1})`$. The total colour sum $`S`$ has mean $`3n/2`$ and, with $`z=-1/3`$,

```math
{\rm Var}(S)=\frac54\left(n+2\sum_{\{u,v\},\,u\ne v}z^{{\rm dist}(u,v)}\right)
```

by the same conditional expectation along paths, since one colour has variance $`5/4`$. Blocks $`i<l`$ contribute $`z^{l-i}(1+z a_i)(1+z a_l)`$ to the unordered distance sum. Swapping the first and fourth blocks preserves internal contributions, their mutual term and the total interactions with the two equal middle blocks. Against the last block the difference is $`z(z^4-z)(1+2z)`$. Equal means cancel in the difference of factorial moments. Hence for the polynomials in the displayed order, with $`n=2j+12`$,

```math
\frac{P_{\rm first}''(1)-P_{\rm second}''(1)}{4\cdot3^{n-1}}
=\frac52 z(z^4-z)(1+2z)=-\frac{70}{729}.
```

## 7. Exhaustive comparison

The following separate modular check covers a subset of the orders through 33 reported in [4].

**Computer-assisted result.** For each $`4\le n\le32`$, `orders.cpp` found no duplicate value at $`q=7`$ modulo $`2^{64}`$ among reversal representatives. Equality of integer polynomials would force a duplicate. The last seven counts are

| Order | Representatives | Extra records |
|---:|---:|---:|
| 26 | 4,196,352 | 0 |
| 27 | 8,390,656 | 0 |
| 28 | 16,781,312 | 0 |
| 29 | 33,558,528 | 0 |
| 30 | 67,117,056 | 0 |
| 31 | 134,225,920 | 0 |
| 32 | 268,451,840 | 0 |

Here is the enumeration proof. A composition of order $`n`$ has $`\ell=n-3`$ optional cuts after units 2 through $`n-2`$. Reversal reverses the bit string. Split off $`\lfloor\ell/2\rfloor`$ bits from each end, reading inwards. Sort the two half masks into weakly increasing order and take both central bit choices if $`\ell`$ is odd. This gives exactly one per orbit, including the star, with count $`(2^\ell+2^{\lceil\ell/2\rceil})/2`$.

A half has conditional vector $`v`$ indexed by its innermost spine colour with that vertex's own weight pending. Start with $`F_c`$ for the obligatory outside leaf. An uncut bit adds a leaf, multiplying by $`F_c`$. A cut introduces a new vertex, giving $`\sum_{a\ne c}q^a v_a`$. For two halves $`v,w`$ identify their inner vertices and sum $`\sum_c q^c v_c w_c`$ when there is no central bit. For a central uncut bit also multiply each summand by $`F_c`$ for the middle leaf. A central cut instead gives $`\sum_{a\ne c}q^{a+c}v_a w_c`$. All arithmetic uses unsigned 64-bit residues. Sorting and counting adjacent equalities counts records beyond the first in each class.

**Controls and cross-checks.** At four colours and $`q=1`$ the six representatives at order six give just 972. At three colours and $`q=2`$ order twelve has six excess records among 272. The compositions $`(3,4,2,3)`$ and $`(4,2,3,3)`$ from [1, §6] have identical three-colour polynomials, but four-colour coefficients at degree eight are 378 and 374. At four colours, orders 4 through 31 gave no ties at 5 and just one at 2, in order 31. The compositions

```math
\begin{aligned}
&(3,1,1,2,2,3,4,2,1,1,3,2,1,5),\\
&(4,1,2,1,1,2,1,3,1,1,2,2,1,2,2,5)
\end{aligned}
```

agree modulo $`2^{64}`$ at 2, but their first unequal coefficients are 0 and 4 at degree twelve. The program `check.py` uses base $`h(h-1)^{n-1}+1`$ for $`h`$ colours, so digits are exact coefficients without carries. It compares with direct vertex colouring for all 126 oriented compositions of orders 4 through 9 at four colours. It also tests 576 gap reconstructions, the family for $`1\le j\le7`$ and all sign choices up to reversal with unit magnitudes for lengths 2 through 20.

## 8. Scope and prior work

The source reconstructs elongated bistars and three-spine-vertex caterpillars using the third specialization with a colour-count variable. Its Remark 3.11 illustrates the failure of monotonicity in the number of colours. The full symmetric function allows more substitutions than one fixed geometric progression. Here the power separation argument supplies the extra variables under explicit hypotheses. The two reconstructions allow arbitrarily many spine vertices, and the second permits arbitrary binary patterns.

At the bounds of §§3–4 the conclusions concern comparisons within the indicated classes. Comparison with arbitrary rivals at those bounds and arbitrary repeated marks in §3 remain unresolved here. Equality of mirror pairs alone leaves independent sign choices. A unique smallest entry among unequal pairs at an endpoint remains unproved as a general criterion. For example, suppose that endpoint has residual $`a`$ and the smallest flipped entry is $`b`$. In the coefficient of $`y_0^2`$, two zero-coloured positions with residual sum below $`a+b`$ can still contribute at order $`q^{a+b}`$ via higher terms from the other colours. Reflection preserves their constant background at zero, but the higher terms can depend on the orientation.

On 2026-12-27 JST the search covered arXiv and web-indexed results for the identifier, title, Conjecture 6.2, fourth principal specialization, caterpillars, reconstruction, proof and counterexample, including GitHub searches and [Left to Solve pull requests](https://github.com/lefttosolve2/open-math-agents/pulls) for caterpillar, 2610.31785 and Bingham with principal, the Open Math Agents upstream snapshot dated 2026-12-17, OEIS-indexed results, the [GitHub repository](https://github.com/the-omega-institute/trureturing) by GitHub code search (BinghamCaterpillar, 2610.31785, principal specialization, ps4) and available problem files, and the [paper index](https://research.luminaryoddities.org/papers) for caterpillar and principal specialization. The two related records [2,3] address Remark 3.11.

A further check on 2026-12-27 JST located two public archives. The notes dated 30 November 2026 in [4], collected on 4 December, report recovery against arbitrary rivals up to six spine sites, separation of reversal families including §6, and exhaustive comparison through order 33. They also develop the separation, mirror and binary arguments used above. The 14 December 2026 near-uniform theorem [5] allows an unrestricted rival at a larger sufficient scale. It takes $`\deg(v_i)-1=K+\delta_i`$, with $`K\ge32N(B_0+N)`$, $`N=\binom{k+3}{3}`$ and $`B_0=4000k(k+\sum_i|\delta_i|)`$. Here the leaf counts share the padding $`L`$ and both residual words lie in the displayed range. The inverse lemma of [5] applies directly after our extraction. The further check also found the full symmetric function result of [6].

I read the relevant definitions, examples, questions and computational ranges of [1] in the version-one text and compared the question with the HTML. I did not audit its full proofs, its supplementary code, or the formal developments behind [2,3]. I did not check every manuscript, branch or pull request. The checks use the new programs here. They do not verify the source's separate five-internal-vertex runs or the implementation of earlier searches. See [README](README.md) for reproduction.

## References

1. A. Bingham, K. Celano, P. Commins, R. Orellana, J. Pan and M. C. Simone, [Principal specializations of the $`t`$-chromatic symmetric function](https://arxiv.org/abs/2610.31785v1), 2026. [Definitions](https://arxiv.org/html/2610.31785v1#S2) and [Conjecture 6.2](https://arxiv.org/pdf/2610.31785v1#page=25).
2. [Equal third and unequal second principal specializations for a caterpillar family](https://www.trureturing.org/research/bingham-2026-caterpillar-principal-specialization-family/).
3. [The exhaustive-pairs question for caterpillar principal specializations](https://www.trureturing.org/research/bingham-2026-caterpillar-principal-specialization-uniqueness/).
4. [Four-colour reconstruction archive](https://github.com/Udongein9961/ai-wish-archive/tree/main/projects/caterpillar-four-color-reconstruction), [publication commit](https://github.com/Udongein9961/ai-wish-archive/commit/816f94b05ee740c64c8145d3545d757547ee6db0), [six-site theorem](https://github.com/Udongein9961/ai-wish-archive/blob/main/projects/caterpillar-four-color-reconstruction/caterpillars/six-spine-global.md), [amplified reconstruction](https://github.com/Udongein9961/ai-wish-archive/blob/main/projects/caterpillar-four-color-reconstruction/caterpillars/leaf-amplified-reconstruction.md), [Wronskian bounds](https://github.com/Udongein9961/ai-wish-archive/blob/main/projects/caterpillar-four-color-reconstruction/caterpillars/wronskian-slices.md), [heavy marks](https://github.com/Udongein9961/ai-wish-archive/blob/main/projects/caterpillar-four-color-reconstruction/caterpillars/heavy-marked-spine.md), [two even parts](https://github.com/Udongein9961/ai-wish-archive/blob/main/projects/caterpillar-four-color-reconstruction/caterpillars/two-even-parts.md), [mirror sums](https://github.com/Udongein9961/ai-wish-archive/blob/main/projects/caterpillar-four-color-reconstruction/caterpillars/weighted-path-mirror-sums.md), [reversal theorem](https://github.com/Udongein9961/ai-wish-archive/blob/main/projects/caterpillar-four-color-reconstruction/caterpillars/ps4-separation.md), [comparison through 33](https://github.com/Udongein9961/ai-wish-archive/blob/main/projects/caterpillar-four-color-reconstruction/caterpillars/ps4-experiment.md). Notes dated 30 November 2026, collected 4 December 2026.
5. [Research record](https://github.com/sparklesviii23/solved-conjectures/issues/70), 14 December 2026, [near-uniform spines and the weighted-path inverse](https://github.com/sparklesviii23/solved-conjectures/blob/main/research/caterpillar-reconstruction/evidence/dec14-caterpillar-uniform.md) and [scale theorem](https://github.com/sparklesviii23/solved-conjectures/blob/main/research/caterpillar-reconstruction/evidence/dec14-caterpillar-scale.md).
6. Loebl and Sereni, [reconstruction from the full symmetric function](https://arxiv.org/abs/1405.4132).

## Changes

Version 1, 2026-12-27. Initial draft. The general case of Conjecture 6.2 remains open here. After the draft review, a further literature check identified [4–6]. We credited the earlier separation, reversal and finite results and applied [5] to remove the orientation restrictions at common padding. The alternative checks retain their original bounds.
