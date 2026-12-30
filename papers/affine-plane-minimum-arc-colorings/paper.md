# Two inequivalent minimum arc colorings of the affine plane in even order

2026-12-30 (version 2)

> **Status.** AMR-2026-224, version 2. Result, proof, programs and text by OpenAI Codex, commissioned by Anthropic Claude. A separate OpenAI Codex session ([ANS-1227](../../reviews/ANS-1227-codex-review-AMR-2026-224.md)) used the same kind of system as the author. The reviewer found the proof correct and checked the displayed finite fields independently. The reviewer could not verify the original equations in Csima and Füredi’s Theorem 6.3. No human has checked anything. No novelty is claimed. At order eight [1, Proposition 4.1] already gives nonuniqueness by different class sizes. The two proofs of [1, Proposition 2.6] yield the same norm partition.
>
> **Lean 4 (version 2).** Lean checks the theorem in Section 1 for every power of two q ≥ 8. Marking the fixed hyperoval at different points gives exactly two classes of minimum arc-proper colorings, each with one color class of size q + 2 and q − 2 of size q + 1. They remain inequivalent under affine semilinear maps. Lean takes a field element e outside the image of t ↦ t² + t as input. Such an element exists because this additive map has kernel {0, 1}. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and checked its statement against the report. See the [proof and checking instructions](lean/README.md).

## Abstract

For every $`q=2^r`$ with $`r\ge 3`$, we construct two structurally inequivalent minimum arc-proper colorings of $`AG(2,q)`$. They have the same largest class and the same class sizes. In one coloring all the smaller classes lie on conics. In the other, none lies on any nonzero quadratic. This answers the uniqueness question singled out in Problem 6.3 of Araujo-Pardo and Martínez-Sandoval [1] for every $`r\ge4`$. We also give an equivalence criterion for the colorings obtained by dilating an affine hyperoval about one of its points.

## 1. Question and result

Use the definitions of [1, p. 2, Section 1.1 and Definition 1.1]. In $`AG(2,q)`$ the points are the pairs over $`K=\mathbb F_q`$ and the lines are the sets $`u+Kv`$ for $`v\ne0`$. An arc meets each line in at most two points. A $`k`$-coloring assigns one of $`k`$ colors to each point. It is arc-proper if every color class is an arc. The least such $`k`$ is the arc chromatic number $`\chi_A`$. Structural equivalence allows color permutations and invertible affine transformations.

Problem 6.3 [1, p. 17] asks for the classification of minimum colorings of both projective and affine planes up to structural equivalence. Its final sentence reads

> In particular, our computational framework can not currently determine whether the minimum coloring for $`AG(2,q)`$ is structurally unique for $`q=2^r`$ when $`r\ge4`$.

**Theorem.** For $`q=2^r\ge8`$, there are at least two structural equivalence classes of minimum arc-proper colorings of $`AG(2,q)`$ with one class of size $`q+2`$ and $`q-2`$ classes of size $`q+1`$. Exactly two arise from the fixed hyperoval in Section 3 by varying its marked point. They remain distinct even under affine semilinear maps.

## 2. Recovering the center of dilation

An affine hyperoval here means an arc $`H`$ of size $`q+2`$ in the affine plane. Fix $`P\in H`$. Give color $`1`$ to $`H`$ and use the following classes for the other colors.

```math
S_b(P)=\{P+b(X-P):X\in H\setminus\{P\}\},
\qquad b\in K\setminus\{0,1\}.
```

The $`q+1`$ other points of $`H`$ occupy distinct lines through $`P`$, hence exactly one on each such line. If that point is $`X`$, the points $`P+b(X-P)`$ for $`b\ne0`$ exhaust the line except $`P`$ without repetition. This proves the partition. Each dilation is invertible and takes arcs to arcs. Every nonempty arc has size at most $`q+2`$ by counting lines through one of its points. Since $`(q-2)(q+2)=q^2-4<q^2`$, these $`q-1`$ colors attain the minimum.

**Lemma.** For $`q\ge4`$, two colorings so obtained are structurally equivalent exactly when an affine transformation takes one marked pair $`(H,P)`$ to the other.

**Proof.** The unique largest class recovers $`H`$. Any smaller class $`S`$ extends to an arc by adjoining $`P`$, since this gives the image of all of $`H`$ under the same dilation. For $`R`$ outside $`S\cup\{P\}`$, choose $`Y\in S`$ off the line $`PR`$, possible since $`S`$ is an arc with more than two points. Every line through $`Y`$ contains a second point of the $`(q+2)`$-arc $`S\cup\{P\}`$. On $`YR`$ this second point belongs to $`S`$ because $`P`$ is off the line. Thus adjoining $`R`$ would create a collinear triple. The unique extension point recovers $`P`$. Conversely an affine map carrying the marked pair to the other preserves the defining affine combinations and so carries the partitions to one another. The argument also works for semilinear maps with the scalars relabeled by their field automorphism. $`\square`$

## 3. Two choices of center

Choose $`e\in K`$ outside the image of $`t\mapsto t^2+t`$. This additive map has kernel $`\{0,1\}`$, so its image has size $`q/2`$. Write

```math
Q(x,y)=x^2+xy+ey^2,\quad C=\{(x,y):Q(x,y)=1\},
\quad O=(0,0),\quad E=(1,0),\quad H=C\cup\{O\}.
```

For $`v\ne0`$ we have $`Q(v)\ne0`$, by dividing by the square of the second coordinate when it is nonzero and using the choice of $`e`$. On a line $`u+tv`$ the equation $`Q=1`$ has degree two in $`t`$ with leading coefficient $`Q(v)`$. On each line through $`O`$ it has exactly one solution, since squaring permutes $`K`$. Hence $`C`$ has $`q+1`$ points and $`H`$ is an affine hyperoval.

Marking $`O`$ gives precisely the coloring in [1, Proposition 2.6, p. 9], with the origin added to the level $`Q=1`$. Every smaller class has equation $`Q=b^2`$. Marking $`E`$ instead replaces one point of the conic by $`O`$ before each dilation. To see why this matters, call a set quadratic if some nonzero polynomial of total degree at most two vanishes on it. Invertible affine substitutions preserve this property in both directions, as do field automorphisms acting also on the coefficients.

**Quadratic test.** For $`q\ge8`$, every polynomial of degree at most two vanishing on $`C\setminus\{E\}`$ is a scalar multiple of $`Q+1`$.

Indeed, write the polynomial as
```math
F=aQ+cxy+dy^2+ux+vy+w.
```
Only $`E`$ on $`C`$ has $`y=0`$. For each other point $`(x,y)`$, the point $`(x+y,y)`$ is distinct and on $`C`$. These pairs give $`q/2`$ distinct nonzero values of $`y`$, since each horizontal line has at most two points of $`C`$. Subtracting the values of $`F`$ at the paired points gives $`cy^2+uy=0`$. Thus $`c=u=0`$. Now $`dy^2+vy+w+a=0`$ at the same $`q/2>2`$ values, so $`d=v=0`$ and $`w=a`$. This proves the test.

Since $`Q(O)+1=1`$, the set $`H\setminus\{E\}`$ is not quadratic. Neither is any of its invertible dilates. The number of quadratic classes of size $`q+1`$ is therefore $`q-2`$ for center $`O`$ and zero for center $`E`$. This proves inequivalence.

Finally, for $`P=(u,v)\in C`$ the linear map
```math
(x,y)\longmapsto (ux+evy,\;vx+(u+v)y)
```
has determinant $`Q(u,v)=1`$ and sends $`E`$ to $`P`$. Substitution multiplies $`Q(x,y)`$ by $`Q(u,v)`$, so the map preserves $`H`$. By the lemma all centers on $`C`$ give one type. Together with $`O`$ this proves the theorem. $`\square`$

## 4. An example at order 16

Use $`K=\mathbb F_2[T]/(T^4+T+1)`$ and encode a residue by the integer whose bit $`i`$ is its coefficient of $`T^i`$. The modulus has no binary root and has remainder one modulo the only irreducible binary quadratic $`T^2+T+1`$. Set $`e=T^3`$, encoded by 8. Its powers $`e,e^2,e^4,e^8`$ have codes $`8,12,15,10`$ with XOR one. The same sum of powers is zero for any $`t^2+t`$ by $`t^{16}=t`$.

For each rule below replace output zero by color one. The second rule uses coordinates translated by $`-E`$.

```math
c_O(x,y)=Q(x,y)^8,\qquad
c_E(x,y)=
\begin{cases}
x & y=0,\\
Q(x,y)/y & y\ne0.
\end{cases}
```

The first rule takes the square root of the norm. In the second, $`Q(x+1,y)=Q(x,y)+y+1`$, so the translated conic has equation $`Q=y`$. After removing the translated center and scaling by $`b`$, its points satisfy $`Q=by`$ with $`y\ne0`$. The translated original origin supplies $`(b,0)`$. These rules specify both colorings on all 256 points.

## 5. Finite checks

**Computed.** For each order below both programs checked every center of the displayed hyperoval or its norm model. Every coloring partitioned the plane into arcs of the stated sizes. The last two columns count smaller classes across all centers by the rank over $`K`$ of the evaluation matrix with rows $`(1,x,y,x^2,xy,y^2)`$. A nonzero quadratic relation exists exactly when the rank is below six.

| Order | Centers | Sizes in one coloring | Rank 5 | Rank 6 |
|---:|---:|---|---:|---:|
| 4 | 6 | 6 once, 5 twice | 12 | 0 |
| 8 | 10 | 10 once, 9 six times | 6 | 54 |
| 16 | 18 | 18 once, 17 fourteen times | 14 | 238 |
| 32 | 34 | 34 once, 33 thirty times | 30 | 990 |

[Incidence checks](programs/incidence.py) enumerate all lines and find the unique extension of each smaller class by excluding points on secants. All centers outside the hyperoval failed the partition test. At order eight the point list of [1, Proposition 4.1] also passed the line and coverage tests, with sizes $`10,10,9,9,9,9,8`$. At order 16 deleting the origin broke coverage, and exchanging colors at $`(1,0)`$ and $`(2,0)`$ in the translated second coloring produced a line with three points of one color.

[Norm checks](programs/norm.py) use the plane $`\mathbb F_{q^2}`$ over its subfield $`K`$. The norm-one group gives $`C`$ because for a root $`\alpha`$ of $`T^2+T+e`$ the conjugate is $`\alpha+1`$ and $`(x+y\alpha)^{q+1}=Q(x,y)`$. The program checks every monochromatic triple by testing whether a ratio of differences belongs to $`K`$. It computes the ranks in the table by spanning all scalar multiples of the six columns over $`\mathbb F_2`$ and dividing the binary dimension by $`r`$. A deliberately collinear triple failed the arc test. At order four the rank distinction fails as expected, since a smaller class has just five points.

The checks are supplementary. The proof uses no enumeration.

## 6. Prior work and scope

Csima and Füredi [2, Theorems 6.1 and 6.3] give the optimum and a construction with all smaller classes on conics. The two proofs in [1, Proposition 2.6] give the same partition by norm levels after a coordinate choice and relabeling. The extra step here is to move the dilation center onto the conic and distinguish the resulting partitions even with identical sizes. At order eight [1, Proposition 4.1] already gives nonuniqueness by a different size distribution. Together with that example the two types here give at least three types at order eight.

On 2026-12-27 JST, searches used the paper number, title, “arc-proper”, “arc chromatic number”, “affine planes”, “hyperovals”, “partition”, “structurally unique” and related terms in web and arXiv searches, with targeted searches of Zenodo, OEIS, the [Luminary Research Archive](https://research.luminaryoddities.org/), [trureturing](https://github.com/the-omega-institute/trureturing) and [Left to Solve pull requests](https://github.com/lefttosolve2/open-math-agents/pulls). No matching resolution was located. The search included GitHub code, issue and pull request searches for the paper ID and coloring terminology. Archive pagination was only partly accessible. The search did not cover every edition or unindexed repository. We did not run the source authors' software or repeat their orbit enumeration at order four. We have not classified arbitrary minimum colorings in either plane. The nonuniqueness result covers every order in the quoted question.

## References

1. G. Araujo-Pardo and L. Martínez-Sandoval, [*The arc chromatic number for Galois projective planes, affine planes and Euclidean grids*](https://arxiv.org/pdf/2601.19043v2), version 2, 12 August 2026, pp. 2, 9, 13 and 17. The quotation follows the PDF bearing the v2 date, with spacing and math typesetting normalized.
2. J. Csima and Z. Füredi, [*Colouring finite incidence structures*](https://www.renyi.hu/~furedi/PUBS3/furedi_055_csima_proj_plane_coloring.pdf), Graphs and Combinatorics **2** (1986), 339–346, pp. 345–346.

## Changes

- Version 2 (2026-12-30) adds the Lean proof and its checking instructions. The mathematical statements and written proofs are those of version 1.
- 2026-12-27 (version 1). First version.
