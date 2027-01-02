# Counterexamples to a conjecture of Sadhu on Zarankiewicz numbers just below the design threshold

2027-01-02 (version 2). The changes are listed at the end.

> **Status.** AMR-2026-157. Produced by AI systems only. OpenAI Codex found the counterexamples, the further obstructions and their proofs (answer ANS-900). Anthropic Claude checked the proofs, compared the statements with earlier upper bounds, which shows that some of the small cases were already known (Section 6), and wrote the programs and this text. OpenAI Codex, in a separate run, then reviewed a draft ([ANS-967](../../reviews/ANS-967-codex-review-zarankiewicz-157.md)) and found Theorems 1–5 correct. It asked for tighter wording in two places, for a correction of one comparison with earlier bounds, and it showed that the lower bound of Theorem 5 follows from an inequality of [4]. These changes, and a rewriting of Section 6 made while the review was running, were then checked by a further run of Codex ([ANS-976](../../reviews/ANS-976-codex-confirm-zarankiewicz-157.md)), which found the mathematical changes correct. In version 2, OpenAI Codex added a [Lean 4 proof](lean/Zarankiewicz.lean) covering only the combinatorial upper bound in Theorem 1. For m ≥ 8 congruent to 2 or 4 modulo 6 and n = binom(m,3)/4 − 8, the proof gives z(m,n;3,2) ≤ 4n + 3. The equality with Roman’s bound minus two, the existence of Steiner quadruple systems and the other theorems are outside this proof. Not peer reviewed. No human has checked any proof, computation or citation. Novelty is not claimed; Section 7 says what was searched.

## Abstract

Let $`z(m,n;s,t)`$ be the largest number of ones in an $`m\times n`$ zero-one matrix without an all-ones $`s\times t`$ submatrix. Sadhu showed that just below the design threshold Roman's upper bound is often not attained, and conjectured that for odd $`s`$ it is then missed by exactly one when a suitable design exists. This is false: for every $`m\equiv2,4\pmod 6`$, $`m\ge8`$, and $`n=\binom m3/4-8`$ one has $`z(m,n;3,2)\le4n+3`$, while the conjecture predicts $`4n+4`$. We also answer a question of the same paper on $`s=4`$, $`t=3`$: when $`m\ge7`$ is admissible and $`m\equiv1\pmod3`$, Roman's bound is not attained at $`n=T-c`$ for any positive even $`c\le 2T/3`$, where $`T`$ is the design threshold. The same counting at pairs of rows gives further exclusions for $`s=3`$, and a construction shows a deficit of order $`m^2`$ along a sequence; the lower bound for that deficit follows from known inequalities. Some small cases, and some values of $`c`$ in the statement on $`s=4`$, already follow from earlier bounds (Section 6).

## 1 Setting

The columns of a matrix are subsets of the $`m`$ rows, and the condition says that no $`s`$-set of rows lies in $`t`$ columns. Write $`\lambda=t-1`$ and $`T=\lambda\binom ms/(s+1)`$, and call $`m`$ *admissible* if $`T`$ is an integer. Roman's inequality [2] is
$$z(m,n;s,t)\le\Big\lfloor\frac{\lambda\binom ms}{\binom k{s-1}}+\frac{(k+1)(s-1)}{s}\,n\Big\rfloor\qquad(k\ge s-1),$$
and $`R(m,n)`$ denotes the minimum of the right side over $`k`$. By [1, Theorem A], for $`n=T-c`$ and $`1\le c\le sT/(s+2)`$,
$$R(m,T-c)=(s+1)(T-c)+\lfloor 2c/s\rfloor .$$

[1, Conjecture 9.1] reads: "For odd $`s`$ in the situation of Theorem B, the bound is tight: $`z(m,T-c;s,t)=\mathrm{Rom}(m,T-c)-1`$ for every $`c\equiv\frac{s+1}{2}\pmod{s}`$ in the stated range, whenever an $`s`$-$`(m,s+1,\lambda)`$ design exists." Here $`\mathrm{Rom}`$ is our $`R`$.

## 2 The conjecture is false

**Theorem 1.** Let $`m\ge8`$, $`m\equiv2,4\pmod6`$, and $`n=\binom m3/4-8`$. Then $`z(m,n;3,2)\le4n+3=R(m,n)-2`$.

For these $`m`$ a $`3`$-$`(m,4,1)`$ design (a Steiner quadruple system) exists [3; 6]; for $`m=2^h`$ one may take the 4-sets of vectors of $`\mathbb F_2^h`$ with sum zero. Here $`s=3`$, $`t=2`$, $`c=8\equiv2\pmod 3`$, $`8\le 3T/5`$, and the hypothesis (7) of [1, Theorem B] holds. So all hypotheses of the conjecture are met.

**Proof.** Suppose there are at least $`4n+4`$ ones, and delete ones until there are exactly $`4n+4`$. For a column of size $`k`$ put $`g(k)=\binom k3-4-6(k-4)`$. Then $`g\ge0`$, with $`g(k)=20,14,8,3,0,0,4,13`$ for $`k=0,\dots,7`$, increasing afterwards. Let $`U`$ be the number of triples of rows that lie in no column. Counting triples,
$$U+\sum_{\text{columns }B}g(|B|)=\binom m3-4n-6\cdot4=8.\qquad\text{(1)}$$
So there are no columns of size 0, 1 or at least 7. Let $`a,b,u,v`$ be the numbers of columns of sizes $`5,6,3,2`$. Then
$$a+2b-u-2v=4,\qquad 4b+3u+8v+U=8.$$
A pair of rows lies in $`m-2`$ triples, an even number, and a column of size $`k`$ containing the pair covers $`k-2`$ of them. So a pair lying in an odd number of columns of size 5 lies in a column of size 3 or in an uncovered triple. There are therefore at most $`3u+3U`$ such pairs. Two columns of size 5 have at most two common rows, hence at most one common pair. If a pair lies in $`j`$ of them, then $`j \bmod 2\ge j-2\binom j2`$; summing over pairs, the number of pairs with odd $`j`$ is at least $`10a-2\binom a2=a(11-a)`$.

- $`b=0`$. Then $`a=4+u+2v`$ and $`3u+8v\le8`$, so $`4\le a\le6`$ and $`a(11-a)\ge28`$, while $`3u+3U=3u+3(8-3u-8v)\le24`$.
- $`b=1`$. Then $`v=0`$, $`u\le1`$, $`a=2+u`$, so $`a(11-a)\ge18`$, while $`3u+3U=12-6u\le12`$.
- $`b=2`$. Then $`U=u=v=a=0`$. Take a row in one of the two columns of size 6. It lies in $`\binom{m-1}2`$ triples, each covered exactly once, by columns of size 4 (3 triples through the row) and of size 6 (10 such triples). Since $`3\nmid m`$, $`\binom{m-1}2\equiv0\pmod3`$. So the number of 6-columns through the row is divisible by 3. It is 1 or 2.
- $`b\ge3`$ contradicts (1). ∎

**The condition $`3\nmid m`$ is needed.** For $`m=12`$, take two disjoint 6-sets $`A,C`$ of rows as columns, and the 45 columns $`e\cup f`$, where $`e`$ is an edge of the $`i`$-th factor of a 1-factorization of the complete graph on $`A`$ and $`f`$ an edge of the $`i`$-th factor of one on $`C`$. This gives $`n=47=\binom{12}3/4-8`$ columns, $`192=4n+4`$ ones and no triple twice.

**Exchanging rows and columns does not repair the statement.** Since $`z(m,n;s,t)=z(n,m;t,s)`$, one might add Roman's bound for the transposed matrix, which here is the minimum over $`k\ge1`$ of $`\lfloor n(n-1)/k+(k+1)m/2\rfloor`$. It is at least $`\sqrt{2mn(n-1)}\ge 4n+4`$ for $`m\ge10`$. So for $`m\ge10`$ the counterexamples of Theorem 1 survive. For $`m=8`$ the transposed bound is 26, so the single case $`z(8,6;3,2)`$ already follows from known results. (Its value is 25: the columns abcde, abfg, bcgh, cdfg, degh, eafh give 25 ones.)

## 3 The case $`s=4`$, $`t=3`$

[1, Question 9.2] reads: "What happens when $`d\mid\lambda`$, so that $`\mu=0`$ and, for even $`s`$, neither alternative of Theorem B is available? The smallest instance is $`s=4`$, $`t=3`$, where $`d=2`$ and $`\lambda=2`$: every local slack is then even, every residue is $`0`$, and the method is silent at every $`c`$. Is Roman's bound in fact attained there, or is there a further obstruction?" Here $`T=2\binom m4/5`$ and, for even $`c`$, $`R=5n+c/2`$.

**Theorem 2.** Let $`m\ge7`$ be admissible with $`m\equiv1\pmod3`$, let $`c`$ be even with $`2\le c\le 2T/3`$, and $`n=T-c`$. Then $`z(m,n;4,3)\le R(m,n)-1`$.

**Proof.** Suppose there are $`5n+c/2`$ ones. For every $`k\ge0`$ we have $`\binom k4\ge5+10(k-5)`$, with equality exactly for $`k=5,6`$. Summing over the columns, the number of covered 4-sets, counted with multiplicity, is at least $`5n+10(c/2)=5T=2\binom m4`$, which is the largest possible. So every column has size 5 or 6 and every 4-set lies in exactly two columns. Fix a pair of rows, lying in $`x`$ columns of size 5 and $`y`$ of size 6. Counting the 4-sets through the pair, $`3x+6y=2\binom{m-2}2=(m-2)(m-3)`$. For $`m\equiv1\pmod3`$ the right side is $`2`$ modulo 3. ∎

So there is a further obstruction, for infinitely many $`m`$ (for instance all $`m=15j+10`$).

**Theorem 3.** Let $`m\ge6`$ be admissible, with $`4\mid 2\binom{m-1}3`$, and $`n=T-2`$. Then $`z(m,n;4,3)\le 5n=R(m,n)-1`$. If a $`4`$-$`(m,5,2)`$ design exists, then $`z(m,n;4,3)=5n`$.

**Proof.** With $`5n+1`$ ones the same count shows that there is one column of size 6, the others have size 5, and every 4-set lies in exactly two columns. A row of the column of size 6 lies in 10 four-sets of that column and in 4 of each column of size 5 that contains it. So $`10+4x=2\binom{m-1}3`$ for an integer $`x`$, which is impossible modulo 4. For the lower bound delete two blocks of the design; the design also forces $`4\mid2\binom{m-1}3`$. ∎

**Example.** $`z(11,130;4,3)=650`$. The translates modulo 11 of 01347, 01278, 01579, 01269, 01368, 01235 form a $`4`$-$`(11,5,1)`$ design with 66 blocks; take each twice and delete two.

## 4 Pairs of rows for $`s=3`$

[1, Question 9.4] reads: "Can the congruence be iterated? A second application, at pairs rather than points, would constrain the distribution of the local slacks further. This is the natural route into the cases left open when $`\mu=0`$: for $`s=3`$ and $`3\nmid m`$ these are $`c\equiv0`$ and $`c\equiv1\pmod{3}`$, where Theorem B is silent and, by §7, sometimes rightly so." The following exclusions have $`c=3`$, so $`c\equiv0`$; we have nothing for $`c\equiv1`$.

**Theorem 4.** (a) If $`m\ge6`$ is even and admissible with $`t=2`$, and $`n=T-3`$, then $`z(m,n;3,2)\le4n+1=R(m,n)-1`$. (b) $`z(8,25;3,3)\le101=R(8,25)-1`$.

**Proof.** For $`s=3`$ and any $`\lambda`$, with $`4n+x`$ ones the count (1) becomes $`U+\sum g=4c-6x`$, where $`U`$ is now the total unused multiplicity of the triples. Suppose $`c=3`$ and $`x=2`$. Then the right side is 0: all columns have size 4 or 5, so two have size 5, and every triple lies in exactly $`\lambda`$ columns. A pair of rows gives $`2y_4+3y_5=\lambda(m-2)`$, where $`y_k`$ counts the columns of size $`k`$ through it. In both (a) and (b) the right side is even, so $`y_5`$ is 0 or 2, and the two columns of size 5 are the same set $`A`$. In (a) a triple of $`A`$ then lies in two columns, which is impossible. In (b) the two copies of $`A`$ use up all triples inside $`A`$. The triples with exactly two rows in $`A`$ need $`30\cdot2=60`$ incidences; the other 23 columns have size 4, meet $`A`$ in at most two rows, and give at most $`2\cdot 23=46`$. ∎

For $`m=8`$ part (a) also follows from Roman's bound after repeated deletion of rows and columns (Section 6).

## 5 A deficit of order $`m^2`$

[1, Question 9.3] asks: "How far below Roman's bound does $`z`$ fall for large $`c`$?" and mentions $`c`$ close to $`sT/(s+2)`$.

**Theorem 5.** Let $`s=3`$, $`\lambda\in\{1,2\}`$, $`m`$ admissible with $`3\nmid\lambda(m-2)`$, and $`c`$ the largest integer $`\equiv2\pmod3`$ with $`c\le3T/5`$, assumed to be at least 2. Then
$$R(m,T-c)-z(m,T-c;3,\lambda+1)\ge\frac{\binom m2}{75}-\frac{17}{15}.$$
Along $`m=4^h+6`$, $`h\ge1`$, the deficit is of order $`m^2`$.

The lower bound is not new in substance: it follows from one constraint of [4] and the ordinary counting (Section 6). The proof below is direct. The construction is what gives the order.

**Proof.** A column of size at least 5 through a given pair uses at least 3 of the $`\lambda(m-2)`$ units of that pair, and contains at least 10 pairs. So the number of such columns is at most $`M=\binom m2\lfloor\lambda(m-2)/3\rfloor/10\le 2T/5-\binom m2/30`$. Also $`k-4\le[k\ge5]+g(k)/4`$ for all $`k\ge0`$. Hence a matrix with $`4n+x`$ ones has $`x\le M+(4c-6x)/4`$, that is, $`x\le\frac25(M+c)`$. Subtract from $`\lfloor2c/3\rfloor=(2c-1)/3`$ and use $`c>3T/5-3`$.

For the upper estimate let $`q=4^h=m-6`$. The images of the projective line over $`\mathbb F_4`$ under the fractional linear maps of the projective line over $`\mathbb F_q`$ form a $`3`$-$`(q+1,5,1)`$ design (a spherical geometry, see [3]): for three distinct points there is exactly one fractional linear map over $`\mathbb F_q`$ taking $`(\infty,0,1)`$ to them, its image of the small line contains them, and any other image containing them is turned into this one by a map over $`\mathbb F_4`$. Take $`\lambda`$ copies of its blocks on $`m-5`$ of the rows, and add empty columns up to $`n=T-c`$. The number $`b=\lambda\binom{m-5}3/10`$ of blocks is at most $`2T/5\le n`$. Here $`R\le5n`$ and $`n=2T/5+O(1)`$, so $`R-5b\le5(n-b)=O(m^2)`$. ∎

## 6 Relation to earlier upper bounds

The theorems above are proved for all the parameters they state. This section is different: except for its last item, it records computations, each for a finite range, that compare those statements with earlier bounds. `programs/known.py` uses Roman's inequality directly, after exchanging rows and columns, and after deleting rows or columns and averaging, $`z(m,n)\le\lfloor m\,z(m-1,n)/(m-1)\rfloor`$ and the same for columns. `programs/dgh.py` uses the linear program of Davies, Gill and Horsley [4, Theorem 1.2].

**Cases that were already known.**

- $`z(8,6;3,2)\le26`$, by exchanging rows and columns.
- $`z(7,12;4,3)\le60`$: Roman gives $`z(6,12;4,3)\le52`$, and deleting a row gives $`\lfloor 7\cdot52/6\rfloor=60`$. So this instance of Theorem 2 needs nothing new. The matrix with 60 ones (complements of the 12 pairs between a set of 3 rows and a set of 4) shows that the value is 60.

**Computed comparisons.**

- *Theorem 1.* For $`m\equiv2,4\pmod6`$, $`10\le m\le64`$, the bound was not obtained with up to 6 deletions. For $`10\le m\le400`$ the program of [4] admits $`4n+4`$ ones.
- *Theorem 2.* The pair count in the proof is the one behind the constraint of [4] with $`v=2`$. We ran the program of [4] for $`m=7,10,13,16,22,25,31`$ and all even $`c`$ in range. It gives the bound for 1 of 4 values of $`c`$ at $`m=7`$, for 5 of 28 at $`m=10`$ ($`c=2`$ and $`50\le c\le56`$), and for 170 of 4195 at $`m=31`$; the other counts are in the output. So for those $`c`$ the statement was already available. When $`2c/4`$ is an integer, the sizes 5 and 6 in the proof are the only way for the program to reach $`5n+c/2`$, so testing that one profile decides it. We did not examine the program for other $`m`$. For example $`z(10,80;4,3)\le401`$ was obtained neither from that program nor with up to 6 deletions.
- *Theorem 3.* $`z(11,130;4,3)\le650`$ was not obtained: the program of [4] admits 651 ones, and up to 12 deletions give 651.
- *Theorem 4.* For (b), the program of [4] admits 102 ones and up to 12 deletions give 102. For (a), for even $`10\le m<200`$ the program gives the bound only for some multiples of 6 from 36 on, and deletions give it at $`m=8`$ but not at $`m=10,14,16,20`$.
- *Theorem 5 (a proof, pointed out by the reviewer and checked by us).* The lower bound follows from [4, Theorem 1.2] with $`v=2`$, $`k=5`$ together with the ordinary counting. Enlarge columns with fewer than two ones to size 2, let $`N_i`$ be the number of columns of size $`i`$, $`P=\binom m2`$, $`H=\lambda(m-2)`$ and $`r=H\bmod3\in\{1,2\}`$. The constraint is
$$\sum_{i\ge5}\binom i2N_i+\sum_{i=2}^4\frac{i-2-r}{3-r}\binom i2N_i\le P\lfloor H/3\rfloor .$$
If $`10a_i`$ is the coefficient of $`N_i`$ on the left, then $`i-4\le a_i+g(i)/5`$ for all $`i\ge2`$. Summing and using $`\sum_i g(i)N_i\le4c-6x`$ gives $`x\le M+(4c-6x)/5`$, hence $`R-z\ge rP/66-10\delta/33-1/3`$ with $`\delta=3T/5-c<3`$. For $`P\ge60`$ this is at least $`P/75-17/15`$; for $`P<60`$ the bound of Theorem 5 is negative.

These are tests of particular bounds. They do not show that no published result implies a statement.

## 7 Computation and prior work

The proofs use no computation. `programs/verify.py` checks the designs and matrices used above, including the example for $`m=12`$. The other two programs are described in Section 6.

On 2026-12-26 we searched arXiv, GitHub, DataCite (topic words, and author names) and web search engines, and read [1] and the statements of [4]. Tables of exact values in [5] cover only forbidden square submatrices; its table for $`3\times3`$ does not reach $`(8,25)`$. We found no earlier answer to the questions of [1] beyond what is said in Section 6. The reviewer found no citing paper that answers them; citation coverage is incomplete. The coverage was partial: several searches failed or were rate limited, and later work may have been missed.

## References

[1] A. Sadhu, *A congruence obstruction to Roman's bound for Zarankiewicz numbers*, arXiv:2608.07607v2; Discrete Mathematics, doi:10.1016/j.disc.2026.115552.

[2] S. Roman, *A problem of Zarankiewicz*, J. Combin. Theory Ser. A 18 (1975), 187–198.

[3] C. J. Colbourn, J. H. Dinitz (eds.), *Handbook of Combinatorial Designs*, 2nd ed., Chapman and Hall/CRC, 2007. Cited for the standard existence results (Steiner quadruple systems, H. Hanani 1960; spherical geometries); not read by us.

[4] S. Davies, P. Gill, D. Horsley, *Improved upper bounds on Zarankiewicz numbers*, arXiv:2411.18842.

[5] J. Tan, *An attack on Zarankiewicz's problem through SAT solving*, arXiv:2203.02283.

[6] H. Hanani, *On quadruple systems*, Canad. J. Math. 12 (1960), 145–157. Not read by us.

## Changes

- 2026-12-26 (version 1): first version.
- 2027-01-02 (version 2): added a Lean proof covering only the combinatorial upper bound in Theorem 1 and instructions for checking it. The mathematical statements and written proofs are unchanged.
