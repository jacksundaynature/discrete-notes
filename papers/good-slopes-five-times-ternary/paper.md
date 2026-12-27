# The sharp good-slope gap modulo five times a power of three

2026-12-27 (version 1)

> **Status.** AMR-2026-252, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proof is written. The fibre and slope calculations are supplementary. A separate session of OpenAI Codex ([ANS-1361](../../reviews/ANS-1361-codex-review-AMR-2026-252.md)), the same kind of system as the author, reviewed version 1. The reviewer verified the descent and independently reproduced the construction counts, slope set at 135 and controls. No repair was required. The publication edits were not reviewed again. No human has checked anything. There is no formal proof and no novelty claim. Bhunia gives the equality construction, the cases 15 and 45 and a descent criterion. Bhunia and Petkov leave 135 open. The overlap check cited [Badalov](https://doi.org/10.6084/m9.figshare.35201425) and [Kyzlasov](https://doi.org/10.5281/zenodo.24532320) from Petkov’s references. The original deposits were inaccessible during that check.

## 1. Question and result

Write $`Z_n=\mathbb Z/n\mathbb Z`$. For a permutation $`f`$ of $`Z_n`$, a slope $`m\in Z_n`$ is **good** if $`x\mapsto f(x)+mx`$ is bijective. Write $`D_n(f)`$ for the set of good slopes. The permutation is **extremal** if $`|D_n(f)|=\varphi(n)`$, where $`\varphi`$ counts units. We use the plus sign throughout.

Bhunia [1, Question 11.2, p. 30] asks whether, for odd $`n`$ with at least two distinct prime divisors and largest prime divisor $`q`$, every non-extremal permutation satisfies

```math
|D_n(f)|\le \varphi(n)\frac{q-2}{q-1}.
```

**Theorem.** For every $`e\ge1`$, put $`M=3^e`$, $`A=2\cdot3^{e-1}`$ and $`n=5M`$. If $`|D_n(f)|>3A`$, then $`|D_n(f)|=4A`$. The maximum for non-extremal permutations is exactly $`3A`$. In particular, at $`135`$ the maximum is $`54`$ and none of $`55,\ldots,71`$ occurs.

The cases $`e=1,2`$ follow from [1, Theorem 8.3] and [2, Theorem 9.13]. Bhunia lists $`135`$ as unsettled in [2, Table 3 and Question 10.2]. Petkov [3, abstract and Remark 7.3(iii)] also leaves it open. The construction for equality is [1, Proposition 8.8]. The proof below is self-contained. The main step compares two partitions of the inputs into five fibres. It forces preservation of congruence modulo three or five, the hypothesis needed for descent in [1, Theorem 8.6]. The argument uses both the size of the field and the fact that a vertical fibre fixes one of three input residues.

## 2. Normalization

For any odd $`n>1`$, the good slopes of a permutation miss a class modulo each prime $`p`$ dividing $`n`$ [1, Theorem 3.1]. Indeed, for $`p^d`$ exactly dividing $`n`$ put $`S=\sum_{x=0}^{n-1}x^{p-1}`$. Then $`S\equiv-n/p\not\equiv0\pmod{p^d}`$. The field sum is $`-1`$ modulo $`p`$ by Fermat's theorem. At each lift from $`p^{j-1}`$ to $`p^j`$ for $`j\ge2`$, expansion at $`x+t p^{j-1}`$ and summation over $`0\le t<p`$ multiply the preceding sum by $`p`$ modulo $`p^j`$. The linear term vanishes since $`p`$ divides the sum of the $`t`$'s, and $`2(j-1)\ge j`$. Finally each residue modulo $`p^d`$ occurs $`n/p^d`$ times.

The polynomial $`\sum_x(f(x)+Tx)^{p-1}-S`$ vanishes modulo $`p^d`$ at every good slope. Representatives of all $`p`$ classes would give an invertible Vandermonde matrix over $`Z_{p^d}`$, since their pairwise differences are units. This would annihilate the leading coefficient $`S`$, a contradiction.

Since zero is good, we can choose a unit $`u_0`$ by the Chinese remainder theorem so that $`-u_0`$ belongs to a missing class at each prime. For $`g(x)=f(x)-u_0x`$, the slopes making $`g(x)+mx`$ bijective form $`D_n(f)+u_0`$, a subset of the units. Thus $`|D_n(f)|\le\varphi(n)`$, with equality only for a translate of the full unit set. We use $`g`$ merely as a map.

## 3. Two density lemmas

Put $`R_j=Z_{3^j}`$ for $`j\ge1`$. Bars denote reduction modulo three.

**Lemma 1.** For any map $`\theta:R_j\to R_j`$, let $`H`$ consist of the parameters $`h`$ for which $`v\mapsto v+h\theta(v)`$ is bijective. If $`|H|>2\cdot3^{j-1}`$, then $`\bar\theta`$ is constant on the domain and $`H=R_j`$.

**Proof.** For $`j=1`$ all parameters work. Two different values would allow a collision by solving for $`h`$. For $`j>1`$, choose a residue class with more than two thirds of its lifts good and a good $`h_0`$ in it. Relabel by $`w=v+h_0\theta(v)`$ and put $`\eta(w)=\theta(v)`$. At $`h_0+3k`$ the map becomes $`w\mapsto w+3k\eta(w)`$. On $`w=i+3l`$ with $`i=0,1,2`$, it acts in the lower modulus by

```math
l\longmapsto l+k\eta(i+3l)\pmod{3^{j-1}}.
```

Induction on each block makes $`\bar\eta`$ a function of $`\bar w`$. All three classes of $`h`$ occur in $`H`$, so the induced maps $`\bar w\mapsto\bar w+(\bar h-\bar h_0)\bar\eta(w)`$ are permutations for all three differences. The field case gives constancy.

Now write $`\theta(i+3l)=d+3\theta_i(l)`$ with a common digit $`d`$. For any $`h`$ the blocks map to distinct residues $`i+hd`$. Within each block the map is $`l\mapsto l+h\theta_i(l)`$ up to translation. Every $`\theta_i`$ accepts the projection of $`H`$ to $`R_{j-1}`$, of size at least $`|H|/3`$. By induction every parameter works in each block, proving the assertion. $`\square`$

**Lemma 2.** On a list of $`M`$ pairs $`(s,y)`$ over $`R_e`$, suppose more than $`2A/3`$ units $`a`$ make $`y+as`$ bijective. Then all units work. Modulo three the pairs lie on a vertical line $`\bar s=i`$ or a horizontal line $`\bar y=j`$, with each of its three points occurring $`M/3`$ times.

**Proof.** Over any field, if every nonzero $`a`$ works, two entries cannot differ in both coordinates, by solving for a collision. Thus one coordinate is constant throughout. Indeed, if two first coordinates differ, their common second coordinate is forced on every other entry. The other coordinate runs over the field once for a list of field size. This proves the base case $`e=1`$, where both units must work.

For $`e>1`$ choose a nonzero class with more than two thirds of its lifts good and a good lift $`a_0`$. Index the list by $`L=y+a_0s`$. Within $`L=i+3v`$, the form at $`a_0+3h`$ acts on $`v`$ as $`v+h s(i+3v)`$ modulo $`3^{e-1}`$ after removing $`i`$ and dividing by three. Lemma 1 makes $`\bar s`$, hence $`\bar y`$, constant within each block. Each nonzero class has a good lift since fewer than $`A/3<M/3`$ units are missing. Each such lift must permute the three blocks modulo three. The field argument gives the asserted line and multiplicities.

For a vertical line, within each fixed $`\bar y=j`$ write $`s=i+3s'`$ and $`y=j+3y'`$. The reduced list accepts $`y'+as'`$ for more than two thirds of the units modulo $`3^{e-1}`$, since at most three lifts project to each unit. Induction gives all units there, and the blocks stay distinct modulo three. For a horizontal line exchange the coordinates and invert the unit, using $`y+as=a(s+a^{-1}y)`$. $`\square`$

## 4. Two columns force a congruence

Assume $`|D_n(f)|>3A`$. In Chinese remainder coordinates write $`x=(s,t)\in R_e\times\mathbb F_5`$ and $`g(x)=(y,z)`$. Put

```math
F_a=y+as,\qquad G_b=z+bt.
```

Among the $`4A`$ pairs of units $`(a,b)`$, fewer than $`A`$ fail to make $`(F_a,G_b)`$ bijective. Every column $`b`$ has a good pair, so every fibre of $`G_b`$ has size $`M`$. Some row $`a_*`$ has all four pairs good, since otherwise at least $`A`$ pairs fail.

At most two columns miss at least $`A/3`$ pairs each. In each of the remaining columns, Lemma 2 applies on every fibre of $`G_b`$, since every working $`a`$ must work there. These columns are full, meaning all units $`a`$ work. Conversely the same line description holds for any full column. Fix two distinct full columns $`b,c`$ and put $`d=c/b`$.

In a full column with $`h`$ horizontal fibres, let $`k_i`$ count vertical fibres with $`\bar s=i`$. Counting inputs with that residue gives

```math
5M/3=hM/3+k_i M.
```

Thus either all five fibres are horizontal, or there are exactly three vertical fibres, one per residue, and two horizontal fibres. Call the latter column mixed.

**Support.** Let $`W(t,z)`$ count inputs giving the indicated pair. All lines of fixed $`t`$ and all lines $`z+bt=\mu`$ for $`b\ne0`$ have weight $`M`$. Sum over these five lines through a point and add the line of fixed $`z`$. Every other point occurs once and the chosen point six times. Hence $`5M+\sum_{t'}W(t',z)=5M+5W(t,z)`$, so $`W(t,z)=r_z`$ independently of $`t`$. Write $`S=\{z:r_z>0\}`$. We have $`\sum_z r_z=M`$. If $`S`$ is a singleton, $`f`$ preserves congruence modulo five because its second component is $`z+u_5t`$, where $`u_5`$ is the reduction of $`u_0`$.

Assume henceforth that $`|S|\ge2`$. If $`b`$ is mixed, any vertical fibre $`G_b=\mu`$ contains $`r_z`$ points at $`t=(\mu-z)/b`$ for every $`z\in S`$. At fixed $`t`$ only $`M/3`$ inputs have its prescribed $`\bar s`$. Thus $`r_z\le M/3`$ and $`|S|\ge3`$.

**Two mixed columns are impossible.** Let $`\mu_i,\nu_i`$ be their respective vertical labels for $`\bar s=i`$, with matching indices. The second-column labels seen at $`G_b=\mu_i`$ form exactly

```math
d\mu_i+(1-d)S.
```

They avoid the two $`\nu_j`$ with $`j\ne i`$. Thus $`|S|=3`$ and each of these three translates contains both horizontal labels of column $`c`$. Write these distinct labels as $`v,w`$ and put $`T=(1-d)S`$. The three distinct elements $`v-d\mu_i`$ exhaust $`T`$, and adding $`w-v`$ to each still gives an element of $`T`$. A nonzero translation generates the additive group of $`\mathbb F_5`$, contradicting $`|T|=3`$.

**One mixed and one entirely horizontal column are impossible.** Take $`b`$ mixed, denote its vertical labels by $`\mu_i`$, and write $`\bar y=H_c(G_c)`$ in column $`c`$. Fix any $`r\in R_e`$. On the five inputs with $`F_{a_*}=r`$, all forms $`z+bt`$ with $`b\ne0`$ are bijective by the full row. By the field argument in Lemma 2 either $`t`$ is constant or $`z`$ is constant. If every such fibre had constant $`t`$, the number of inputs at each $`t`$ would be a multiple of five. That number is $`M=3^e`$. Thus some fibre has constant $`z=z_0`$ and runs over all $`t`$.

On this one fibre the three vertical labels $`\mu_i`$ of $`b`$ occur once each. At those inputs $`\bar y=\bar r-\bar a_* i`$ takes three different values. Thus $`H_c`$ takes all three values.

But each of the two horizontal labels $`u`$ of $`b`$ forces $`H_c`$ to be constant on $`du+(1-d)S`$ since all support values occur there. These two sets have at least three elements each, so they meet. Their union has at least four elements, since distinct translates of a proper nonempty subset of the prime field are different, and for the whole field the union has size five. Hence $`H_c`$ takes at most two values, a contradiction.

**Two entirely horizontal columns.** Write $`\bar y=H_b(G_b)=H_c(G_c)`$. For every $`u\in\mathbb F_5`$ and $`z\in S`$ there is an input with $`G_b=u`$ and this $`z`$. Consequently

```math
H_b(u)=H_c(du+(1-d)z).
```

Two different $`z`$'s give invariance of $`H_c`$ under a nonzero translation, hence constancy. The first component of $`f`$ modulo three is then a constant plus $`\bar u_0\bar s`$, with $`u_0`$ the normalizing unit of Section 2. Thus $`f`$ preserves congruence modulo three. This finishes the proof that $`f`$ preserves congruence modulo three or five.

## 5. Descent and sharpness

If $`f`$ preserves congruence modulo $`d`$ for $`n=dk`$, it induces a permutation on $`Z_d`$ and one permutation on $`Z_k`$ within each class. Indeed, write $`f(i+dv)=j_i+d f_i(v)`$ with standard residue representatives. The classes have equal size and $`f`$ is bijective. Adding $`m x`$ acts on the quotient by $`i\mapsto j_i+mi`$ and within each class by $`v\mapsto f_i(v)+mv`$ up to translation. Thus a slope works exactly when its reductions work on the quotient and every class [1, Lemma 2.4].

Proceed by induction on $`e`$. If $`d=5`$, the quotient must have four good slopes since each allows at most $`A`$ first-coordinate slopes by Section 2 on each class, and the quotient has at most four by the same bound. The common good slopes of the class permutations modulo $`M`$ number more than $`3A/4`$. After normalization of each class permutation, Lemma 2 on the shifted graph $`(s,f_i(s)-u_i s)`$ with normalizing unit $`u_i`$ gives all units in the shifted coordinates. Each good set therefore omits just one residue modulo three. Two different omissions would leave at most $`M/3`$ common slopes, so the common set has size $`A`$. The Chinese remainder theorem gives $`4A`$ slopes.

If $`d=3`$, the quotient has both possible good slopes by Section 2 and the bound of $`n/3`$ lifts per slope, since $`2n/3=5A`$ and $`n/3<3A`$. For $`e=1`$ each class permutation modulo five must have more than three good slopes, since each allows at most two quotient choices per slope. It has exactly four, and the common set also has four by the same count. This gives eight slopes.

For $`e\ge2`$ each class permutation modulo $`n/3`$ has more than $`A`$ good slopes, since each slope has three lifts. Induction gives $`4A/3`$ slopes for each. By Section 2 each set omits one class modulo three and one modulo five. Since the sets have the full unit count, they contain every residue outside those omissions. The quotient already omits one class modulo three. A second omission at three leaves at most $`4M/3=2A`$ slopes upstairs, and a second at five leaves at most $`3A`$. Thus all omissions at each prime agree and all $`4A`$ permitted pairs work. This completes the induction.

For equality below the maximum take $`f(s,t)=(s,\lambda(s)t)`$ with $`\lambda(0)=2`$ and $`\lambda(s)=1`$ elsewhere. It is bijective. A slope $`(a,b)`$ works exactly when $`1+a`$ is a unit and $`b`$ avoids $`-1,-2`$. Indeed the first output must run over $`R_e`$ and then determines $`s`$, leaving a nonzero multiplier on each five-element fibre. This gives $`3A`$ slopes. At $`135`$ these are $`15j+r`$ for $`0\le j<9`$ and $`r\in\{0,1,6,7,10,12\}`$.

## 6. Numerical checks and scope

The proof uses no computation. The files in `output/` record the following exact checks.

- `programs/slopes.py` compares direct image counts and pairwise collision masks with the predicted slope sets for the construction at $`15,45,135,175,189,405,539,1573`$, with counts $`6,18,54,100,90,162,378,1210`$ respectively. At $`135`$ the identity, doubling only multiples of five, and swapping zero and one fail the equality test at $`54`$, with counts $`72,36,1`$.
- `programs/fibres.py` checks all maps to the digits $`0,1,2`$ at moduli three and nine. The identity at $`3,9,27,81`$ meets the threshold of Lemma 1 exactly and fails its conclusion. For each ratio $`2,3,4`$ the program tries all ten three-element supports and all sixty ordered vertical triples against sixty second vertical triples or $`3^5`$ horizontal labellings. No mixed pair avoids all conflicting vertical intersections. No surjective horizontal labelling is constant on both horizontal neighbour sets. Singleton support admits matching vertical labels as a control.

These checks do not enumerate all permutations modulo $`135`$. The proof uses five labels in the intersection argument. It leaves the general bound for arbitrary odd moduli with at least two distinct prime factors unresolved.

## 7. Sources and search limits

1. D. K. Bhunia, [Extremal permutations of $`\mathbb Z_n`$ with many good slopes and applications to quantum Latin squares](https://arxiv.org/pdf/2611.01465), arXiv:2611.01465, Sections 1, 2, 3, 8 and 11.
2. D. K. Bhunia, [Good slopes, congruence preservation, and gaps over residue rings](https://arxiv.org/pdf/2611.04551), arXiv:2611.04551, Sections 9 and 10.
3. S. Petkov, [Extremal Permutations and Good-Slope Gap Bounds over Residue Rings](https://hexagonmath.org/2612.01054v1), Hexagon 2612.01054v1, [Remark 7.3](https://hexagonmath.org/pdf/2612.01054v1#page=18).

On 2026-12-27 JST the search used both arXiv identifiers, “Bhunia”, “good slopes”, “good-slope gap”, “non-extremal”, “135”, “54”, “27q” and ternary powers. It included web searches targeting arXiv, Hexagon, Figshare, Zenodo, GitHub, OEIS, Left to Solve and research.luminaryoddities.org, and a text search of an available source snapshot of [trureturing](https://github.com/the-omega-institute/trureturing) for the identifiers, author and slope terminology. No proof of this bound at $`135`$ was found in the material examined. Direct access to the Luminary Oddities index and live GitHub code search was unavailable. The search did not cover all pull requests or unindexed work. Only relevant portions of the cited works were examined. The extremal classification at all ternary depths attributed to Badalov in [3] was not checked in the original, nor were the formalization and auxiliary computations of [3] verified.

## Changes

Version 1 (2026-12-27). First version. The two-column argument proves the sharp bound for every $`5\cdot3^e`$ with $`e\ge1`$, including $`135`$.
