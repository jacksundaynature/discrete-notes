# Subtraction games with two fixed moves and one varying move: the games {3, 8, c}, and Zhang's linearity conjecture for all two-move bases with a + b ≤ 52

2026-12-30 (version 4).

> **Status.** AMR-2026-028. Written by an AI system (Anthropic Claude) from results of two AI systems. Theorems 1 and 2 and their proofs are by OpenAI Codex (report ANS-397); Claude reviewed them and found them correct. Theorem 3 and its programs are by Claude; Codex reviewed them (report ANS-439) and found the theorem and the reduction to finite certificates correct. That report found two errors in accompanying remarks of the reviewed note, which are repaired here (Section 10). Sections 7 (with Example 10) and 8 and the comparison in Section 9.2 were written after that report and **have not been reviewed**. A short confirmation review by Codex (report ANS-498) checked the changes made for this release and the programs, and found them correct; it did not cover those sections. Version 2 only changes the statements about the literature. Codex compared a draft of the correction with the sources and found it correct (report ANS-524, Section 7); the present wording was written after that report. The remark added in version 3 was not reviewed. Theorem 3 is computer-assisted. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed; Section 9 says what was read and searched.
>
> **Lean 4 (version 4).** Lean checks the table in Theorem 1 for the subtraction game {3, 8, c} for every c > 8. It proves the least eventual period and least preperiod in all eleven residue classes modulo 11, including the exceptions at 11, 12, 17 and 22. The separate computation for c ≤ 8 and Theorems 2 and 3 are outside the file. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and checked its statement against the report. See the [proof and checking instructions](lean/README.md).

## Abstract

In the subtraction game with the set of moves $`S`$, a player removes $`s\in S`$ tokens from a heap, and a player who cannot move loses. For a finite $`S`$ the sequence of Grundy values is eventually periodic. Zhang conjectured that if one move $`c`$ is added to a fixed set, then the least preperiod $`\ell`$ and the least period $`p`$ are, for large $`c`$, affine functions of $`c`$ on residue classes. This is false for some sets of three fixed moves (Zhao, Zhang and Shi; Pan). For two fixed moves $`a<b`$ we give:

1. a complete table of $`\ell`$ and $`p`$ for $`\lbrace 3,8,c\rbrace`$, for every $`c`$, with an explicit word for each sequence, and four further families;
2. a computer-assisted proof of the conjecture, with modulus $`a+b`$, for all 650 pairs $`a<b`$ with $`a+b\le52`$. In this range $`p`$ is, for all large $`c`$ in a residue class, a constant divisor of $`a+b`$, or $`c+a`$, or $`c+b`$.

The conjecture for all pairs $`\lbrace a,b\rbrace`$ remains open. We also give an example which shows that these three kinds of period depend on the start from the empty heap: from another periodic start, the recurrence for the losing positions can have the least period $`3c+7`$.

## 1 Results

Let $`S`$ be a finite set of positive integers. The Grundy sequence is

```math
g(n)=\mathop{\mathrm{mex}}\nolimits\lbrace g(n-s):s\in S,\ s\le n\rbrace\qquad(n\ge0),
```

where $`\mathop{\mathrm{mex}}\nolimits`$ is the least non-negative integer that is not in the set. A number $`t\ge1`$ is an *eventual period* if $`g(n+t)=g(n)`$ for all $`n\ge L`$, for some $`L`$. We write $`p`$ for the least eventual period and $`\ell`$ for the least $`L`$ that is possible with $`t=p`$. The least period divides every eventual period, so $`\ell`$ is also the least $`L`$ that is possible with any $`t`$. For $`S=\lbrace a,b,c\rbrace`$ with fixed $`a<b`$ we write $`g_c`$, $`\ell(c)`$, $`p(c)`$, and always

```math
h=a+b,\qquad c=hq+r,\qquad 0\le r<{}h .
```

**Conjecture (Zhang [Z, Conjecture 1.3]).** *For a fixed finite $`S`$ there are $`N`$ and a modulus $`m`$ such that on each residue class modulo $`m`$ the preperiod and the period of $`S\cup\lbrace c\rbrace`$ are affine functions of $`c`$ for $`c\ge N`$.*

**Theorem 1 (proof).** *Let $`a=3`$, $`b=8`$. For $`c>8`$ the pair $`(\ell,p)`$ is given by the following table.*

| $`c`$ mod 11 | $`\ell(c)`$ | $`p(c)`$ | exceptions, as $`c:(\ell,p)`$ |
|---:|---:|---:|---|
| 0 | $`3c+21`$ | $`c+3`$ | $`11:(0,54)`$, $`22:(87,5)`$ |
| 1 | $`c+4`$ | $`c+3`$ | $`12:(16,5)`$ |
| 2 | $`0`$ | $`c+3`$ | |
| 3 | $`0`$ | $`11`$ | |
| 4 | $`0`$ | $`c+8`$ | |
| 5 | $`0`$ | $`c+8`$ | |
| 6 | $`3c+21`$ | $`c+3`$ | $`17:(72,5)`$ |
| 7 | $`c+4`$ | $`c+3`$ | |
| 8 | $`0`$ | $`11`$ | |
| 9 | $`0`$ | $`c+8`$ | |
| 10 | $`0`$ | $`c+8`$ | |

For $`c=1,\dots,8`$, with $`S=\lbrace3,8,c\rbrace`$ as a set, the pairs are $`(0,11),(0,5),(0,11),(0,12),(0,11),(0,11),(11,5),(0,11)`$ (computation).

The seven classes with $`\ell=0`$ are not new: Manabe's classification of pure periodicity [M, Theorem 54 and Example 1] contains them. The classes $`0,1,6,7`$ are the ones with positive preperiod. For $`c\ge23`$ the whole table is contained in Brink's theorem [B]; see Section 9.4.

**Theorem 2 (proof).**

| $`S`$ | range | $`\ell`$ | $`p`$ |
|---|---|---:|---:|
| $`\lbrace2,5,c\rbrace`$, $`c=7q`$ | $`q\ge2`$ | $`c+8`$ | $`c+2`$ |
| $`\lbrace2,5,c\rbrace`$, $`c=7q+4`$ | $`q\ge1`$ | $`c+3`$ | $`c+2`$ |
| $`\lbrace3,7,c\rbrace`$, $`c=10q+2`$ | $`q\ge1`$ | $`c-3`$ | $`5`$ |
| $`\lbrace2,9,c\rbrace`$, $`c=11q`$ | $`q\ge4`$ | $`4c+31`$ | $`c+2`$ |

The words for the first two rows are not new: they are given by Zeng [Ze, Lemmas 3 and 2].

**Theorem 3 (computer-assisted proof).** *Let $`1\le a<b`$, $`a+b\le52`$, and suppose that $`b/a`$ is not an odd integer. For every residue $`r`$ modulo $`h=a+b`$ there are integers $`q_1,\alpha,\beta`$ such that for every $`c=hq+r`$ with $`q\ge q_1`$&#8203;*

```math
\ell(c)=\alpha c+\beta,\qquad p(c)\in\lbrace d,\ c+a,\ c+b\rbrace ,
```

*where the choice among the three alternatives, and the divisor $`d`$ of $`h`$, depend only on $`a,b,r`$. If $`\ell(c)>0`$ for these $`c`$, then $`\alpha\ge1`$.*

There are 585 such pairs and 21,027 classes $`(a,b,r)`$. The data files contain $`q_1`$, $`\alpha`$, $`\beta`$, the period, and the words for each class. The values $`q_1`$ are sufficient; they need not be the least ones.

If $`b/a`$ is an odd integer, the two-move game $`\lbrace a,b\rbrace`$ itself has the period $`2a`$ instead of $`a+b`$. For these pairs the answer follows from the literature:

**Proposition 4 (literature, with a short reduction).** *Let $`b=ka`$ with an odd $`k\ge3`$, and $`c>b`$. Then $`\ell(c)=0`$, and $`p(c)=2a`$ if $`a\mid c`$ and $`c/a`$ is odd, and $`p(c)=c+b`$ otherwise.*

**Corollary 5.** *For every pair $`1\le a<b`$ with $`a+b\le52`$, Zhang's conjecture holds for $`S=\lbrace a,b\rbrace`$ with modulus $`a+b`$. In this range $`N=1393`$ is sufficient for all pairs.*

**Open problem.** *Is this true for all pairs $`\lbrace a,b\rbrace`$?* We have no proof, and we know no counterexample. Theorem 3 treats each pair separately, by a finite computation, and gives no bound that is uniform in $`a`$ and $`b`$.

## 2 Two lemmas that make infinite families finite

Words are written over the letters $`0,1,2,3`$; $`V^\infty`$ is the infinite repetition of $`V`$, and $`\varepsilon`$ is the empty word.

**Lemma 6.** *Let $`G=UV^\infty`$, $`L=|U|`$, $`P=|V|`$, $`m=\max S`$ and $`P\ge m`$. If $`G`$ satisfies the recurrence of $`S`$ at all $`n`$ with $`0\le n<L+2P`$, then $`G`$ is the Grundy sequence of $`S`$.*

*Proof.* If $`n\ge L+m`$, then $`n-s\ge L`$ for all $`s\in S`$. So on this range both $`G(n)`$ and the mex of the values $`G(n-s)`$ are $`P`$-periodic functions of $`n`$. The interval $`[L+m,L+m+P)`$ has the length of a full period, and it lies in the checked range because $`m\le P`$. Hence the recurrence holds everywhere. The recurrence determines the sequence. $`\square`$

**Lemma 7 (endpoint certificates).** *Fix $`a,b,r`$, and let $`c=hq+r`$. Suppose that the word $`U_qV_qV_q`$ is, for all $`q\ge q_1`$, a concatenation of finitely many segments such that*

- *each segment carries powers of a word whose length divides $`h`$, or is a single letter;*
- *the segment endpoints are $`Aq+K`$ with $`h\mid A`$, and the segment lengths are non-negative for $`q\ge q_1`$ and do not decrease with $`q`$.*

*Let $`E`$ be the finite set of all pairs $`(A,K)`$ obtained from the endpoints by adding $`0`$, $`a`$, $`b`$ and $`c`$, that is, $`(0,0),(0,a),(0,b),(h,r)`$. Put*

```math
Q=\max\Bigl(q_1,\ \max_{\substack{(A,K),(A',K')\in E\\ A<{}A'}}\Bigl\lceil\frac{K-K'+h}{A'-A}\Bigr\rceil\Bigr).
```

*Cut the word at $`q=Q`$ at all points of $`E`$. If the recurrence holds at the first $`\min(h,\text{width})`$ positions of each of the resulting intervals, then it holds in all of $`U_qV_qV_q`$ for every $`q\ge Q`$.*

*Proof.* For $`q\ge Q`$ two points of $`E`$ with different slopes $`A`$ are in their final order, and their distance is at least $`h`$. Points with the same slope have a constant distance. So the order of the cuts does not depend on $`q`$. Between two consecutive cuts, the position $`n`$ and each of $`n-a`$, $`n-b`$, $`n-c`$ stay in one segment each. The set of legal moves is constant there too, because the shifted endpoint $`0+s`$ is a cut for each $`s\in S`$.

In a segment, the letter depends only on the position relative to the start of the segment modulo $`h`$. All slopes are multiples of $`h`$, and so is $`c-r`$. So the letters at $`n,n-a,n-b,n-c`$ depend only on the interval and on the offset of $`n`$ from its left end modulo $`h`$. An interval of constant width has the same offsets for all $`q`$. An interval of growing width has width at least $`h`$ already at $`q=Q`$, so its first $`h`$ positions show all offsets. $`\square`$

To apply the lemmas, one checks the intervals at $`q=Q`$, checks the recurrence directly for the finitely many $`q`$ with $`q_1\le q<Q`$, and checks $`|V_q|\ge c`$ for all $`q\ge q_1`$. The last condition compares two affine functions.

The statement that a word template is *correct* below means that this check has been done by a program. The checks are exact and finite.

**Lemma 8 (least period).** *Let $`V_q`$ be a concatenation of fixed words and of powers $`w^{\,xq+y}`$ of words $`w`$ with $`|w|=h`$, $`x\ge0`$. Let $`f`$ be a word that is not a factor of any $`w^\infty`$ with $`x>0`$, and suppose that at $`q=q_1`$ each of these powers has length at least $`2|f|`$. If $`f`$ occurs exactly once on the circle that carries $`V_{q_1}`$, then for every $`q\ge q_1`$ the least eventual period of $`U_qV_q^\infty`$ is $`|V_q|`$.*

*Proof.* An occurrence of $`f`$ cannot lie inside one of the powers, and it cannot contain a whole power. So it uses at most $`|f|-1`$ letters at one end of any power. Insertion of one more copy of $`w`$ into a power changes neither the first nor the last $`|f|-1`$ letters of it. So it neither creates nor destroys an occurrence, and $`f`$ occurs exactly once on the circle for all $`q\ge q_1`$. An eventual period of $`U_qV_q^\infty`$ gives a rotation of the circle that preserves the letters. It has to fix the occurrence of $`f`$, so it is the identity. $`\square`$

**Lemma 9 (least preperiod).** *Let $`p`$ be the least period of $`V^\infty`$ and $`L=|U|>0`$. If the letters of $`UV^\infty`$ at the positions $`L-1`$ and $`L-1+p`$ are different, then $`\ell=L`$.*

*Proof.* Suppose that the sequence is periodic from a position at most $`L-1`$, with a period $`t`$. Then $`p\mid t`$, and the letters at $`L-1`$, at $`L-1+t`$ and, since $`V^\infty`$ has the period $`p`$, at $`L-1+p`$ are equal. This is a contradiction. $`\square`$

## 3 Proof of Theorem 1

Put

```math
B=\mathtt{00011100211},\qquad D=\mathtt{00211}.
```

$`B^\infty`$ is the Grundy sequence of $`\lbrace3,8\rbrace`$. The sequences are $`g_c=U_qV_q^\infty`$ with the following words.

| $`r`$ | range | $`U_q`$ | $`V_q`$ |
|---:|---|---|---|
| 0 | $`q\ge2`$ | $`B^q\,\mathtt{32223032100311}\,B^{q-1}D\,\mathtt{022130221}\,B^{q-1}D^2\,\mathtt{02213}`$ | $`D^2B^{q-2}D^3`$ |
| 1 | $`q\ge1`$ | $`B^q\,\mathtt{02213}`$ | $`D^2B^{q-1}D`$ |
| 2 | $`q\ge1`$ | $`\varepsilon`$ | $`B^qD`$ |
| 3, 8 | $`c>8`$ | $`\varepsilon`$ | $`B`$ |
| 4 | $`q\ge1`$ | $`\varepsilon`$ | $`B^q\,\mathtt{000111202313}`$ |
| 5 | $`q\ge1`$ | $`\varepsilon`$ | $`B^q\,\mathtt{0001112223332}`$ |
| 6 | $`q\ge1`$ | $`B^q\,\mathtt{000111222330221}\,D\,B^q\,\mathtt{022130221}\,B^qD\,\mathtt{02213}`$ | $`D^2B^{q-1}D^2`$ |
| 7 | $`q\ge1`$ | $`B^q\,\mathtt{00011102213}`$ | $`D^2B^q`$ |
| 9 | $`q\ge0`$ | $`\varepsilon`$ | $`B^{q+1}\,\mathtt{3}\,D`$ |
| 10 | $`q\ge0`$ | $`\varepsilon`$ | $`B^{q+1}\,\mathtt{3202313}`$ |

For $`c=11`$ the sequence is $`W^\infty`$ with the word $`W`$ of length 54

```text
000111002113222303210001110221332220031100011122233322
```

**The words are correct.** For $`r=3,8`$ the additional move changes nothing: for $`n\ge c`$ we have $`n-c\equiv n-3`$ or $`n-8`$ modulo 11, so the value at $`n-c`$ in $`B^\infty`$ is already one of the two other options. For $`c=11`$ the recurrence was checked on $`W^2`$, and Lemma 6 applies. In the nine other cases $`|V_q|`$ is $`c+3`$ or $`c+8`$, so $`|V_q|\ge c`$, and the certificate of Lemma 7 was checked:

| $`r`$ | 0 | 1 | 2 | 4 | 5 | 6 | 7 | 9 | 10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| $`Q`$ | 4 | 3 | 2 | 3 | 3 | 3 | 3 | 2 | 2 |
| intervals | 144 | 62 | 25 | 44 | 46 | 141 | 69 | 32 | 35 |
| positions tested | 200 | 98 | 51 | 70 | 72 | 197 | 105 | 60 | 61 |

These are 914 positions in total. The 17 cases with $`q`$ below $`Q`$ were checked directly.

**Least periods.** An eventual period of $`UV^\infty`$ gives a rotation symmetry of the circle that carries $`V`$. For $`r=0,1,2,6,7`$ this circle is $`B^kD^j`$ with

```math
(k,j)=(q-2,5),\ (q-1,3),\ (q,1),\ (q-1,4),\ (q,2).
```

Since $`B=\mathtt{000111}D`$, the factor $`\mathtt{000}`$ occurs once in each $`B`$ and nowhere else. If $`k\ge1`$, the distances between consecutive occurrences are $`11`$ ($`k-1`$ times) and $`11+5j`$ (once). A symmetry has to preserve the one larger distance, or the only occurrence if $`k=1`$, so it is the identity, and $`p=|V_q|=c+3`$. If $`k=0`$, the circle is $`D^j`$ and $`p=5`$. This happens only for $`c=22`$, $`12`$ and $`17`$.

For $`r=3,8`$ the word $`B`$ is not constant and has the prime length 11. For $`r=4,5,9,10`$ the factors $`\mathtt{313}`$, $`\mathtt{333}`$, $`\mathtt{3}`$, $`\mathtt{313}`$, and for $`c=11`$ the factor $`\mathtt{30}`$, occur exactly once on the circle. So $`p=|V|`$ in these cases.

**Least preperiods.** For $`r=0,1,6,7`$ the word $`U_q`$ ends with $`\mathtt3`$ and $`V_q`$ has no letter $`\mathtt3`$. So $`\ell=|U_q|`$ by Lemma 9. These lengths are $`33q+21=3c+21`$ for $`r=0`$, $`33q+39=3c+21`$ for $`r=6`$, and $`c+4`$ for $`r=1,7`$. In the other cases $`U=\varepsilon`$ and $`\ell=0`$. $`\square`$

## 4 Proof of Theorem 2

Put $`J=\mathtt{0011021}`$, $`K=\mathtt{0001110221}`$, $`M=\mathtt{00110011021}`$. The words are

| $`S`$ | $`U_q`$ | $`V_q`$ |
|---|---|---|
| $`\lbrace2,5,7q\rbrace`$, $`q\ge2`$ | $`J^q\,\mathtt{32203103}`$ | $`\mathtt{1}\,J^{q-1}\,\mathtt{02102102}`$ |
| $`\lbrace2,5,7q+4\rbrace`$, $`q\ge1`$ | $`J^q\,\mathtt{0011223}`$ | $`\mathtt{021021}\,J^q`$ |
| $`\lbrace3,7,10q+2\rbrace`$, $`q\ge1`$ | $`K^{q-1}\,\mathtt{000111022}`$ | $`(\mathtt{10021})^{2q+1}`$ |
| $`\lbrace2,9,11q\rbrace`$, $`q\ge3`$ | see below | $`\mathtt{0210011021}\,M^{q-3}\,\mathtt{0011021001102100110210011}`$ |

and for $`\lbrace2,9,11q\rbrace`$

```math
U_q=M^q\,\mathtt{3223322031031}\,M^{q-1}\,\mathtt{001102102132230210011021}\,M^{q-2}\,\mathtt{001102100110210213021021}\,M^{q-2}\,\mathtt{0011021001102100110210213}.
```

In the third row the exponent $`2q+1`$ is used, and not just the word $`\mathtt{10021}`$, because Lemma 6 needs $`|V_q|=10q+5\ge c`$. The certificates of Lemma 7 have $`(Q,\text{intervals},\text{positions})=(3,45,66)`$, $`(3,45,66)`$, $`(3,34,75)`$, $`(5,219,286)`$.

*Least periods.* The circles of the first two rows are $`J^{q-1}(\mathtt{021})^3`$ and $`J^q(\mathtt{021})^2`$. The factor $`\mathtt{00}`$ occurs once in each $`J`$ and nowhere else, and the argument with the larger distance applies. In the third row $`\mathtt{10021}`$ is not constant and has prime length. In the fourth row the circle is $`M^{q-3}(\mathtt{0011021})^5`$. For $`q\ge4`$ the factor $`\mathtt{00110011}`$ occurs once in each $`M`$ and nowhere else, which gives $`p=11q+2`$. For $`q=3`$ the circle is a power of $`\mathtt{0011021}`$, and $`\lbrace2,9,33\rbrace`$ has $`(\ell,p)=(163,7)`$.

*Least preperiods.* In the rows 1, 2, 4 the word $`U_q`$ ends with $`\mathtt3`$, and $`V_q`$ has no $`\mathtt3`$. In the third row the letter at $`\ell-1`$ is $`\mathtt2`$, and the letter five places later is $`\mathtt1`$. Lemma 9 applies. The lengths are $`7q+8`$, $`7q+7`$, $`10q-1`$ and $`44q+31`$. $`\square`$

## 5 Proof of Theorem 3

For each class $`(a,b,r)`$ a program finds a template from the sequences at three consecutive values of $`q`$, and then proves it for all $`q\ge q_1`$. The observation at a few values is only used to guess the template.

1. *Template.* The sequences for $`q_1,q_1+1,q_1+2`$ are cut into long stretches of period $`h`$ and remaining words. If the remaining words agree and the exponents are affine in $`q`$ with non-negative slopes, this gives $`U_q`$ and $`V_q`$ as products of fixed words and of powers $`w^{\,xq+y}`$, $`|w|=h`$.
2. *Correctness.* The conditions of Lemma 7 are checked, the intervals at $`q=Q`$ are tested, and the recurrence is checked directly for $`q_1\le q\le Q+3`$. The condition $`|V_q|\ge c`$ is checked at $`q_1`$, and the slope of $`|V_q|`$ in $`q`$ is at least $`h`$. Lemma 6 gives $`g_c=U_qV_q^\infty`$ for all $`q\ge q_1`$.
3. *Least period.* If the period is constant, $`V_q`$ is a power of one word of length $`h`$, and $`p`$ is the length of its primitive root, which divides $`h`$. Otherwise a word $`f`$ as in Lemma 8 is found, and $`p=|V_q|`$, which is $`c+a`$ or $`c+b`$.
4. *Least preperiod.* If $`U_q\ne\varepsilon`$, the two letters of Lemma 9 are the last letter of $`U_q`$ and either the last letter of $`V_q`$ or, for a constant period, the $`p`$-th letter of its block. They do not depend on $`q`$, and they are different. So $`\ell(c)=|U_q|`$.

The program succeeded for all 21,027 classes. This proves Theorem 3; the last statement of the theorem is read off from the list. $`\square`$

**Numbers (computation).**

| | classes |
|---|---:|
| period $`c+a`$ | 9,742 |
| period $`c+b`$ | 6,675 |
| constant period, equal to $`h`$ | 3,541 |
| constant period, a proper divisor of $`h`$ | 1,069 |
| all | 21,027 |

- $`\ell(c)>0`$ in 9,788 classes, and $`\ell(c)=0`$ in 11,239.
- The certificates test 14,357,801 positions in total. The largest $`q_1`$ and the largest $`Q`$ are both 28.
- The largest slope of $`\ell`$ is $`\alpha=24`$: for $`\lbrace2,49,c\rbrace`$ with $`51\mid c`$ we have $`\ell(c)=24c+1171`$ and $`p(c)=c+2`$.
- Constant periods can come with a growing preperiod. For $`\lbrace3,7,c\rbrace`$, $`c\equiv5`$ (mod 10): $`\ell(c)=2c`$ and $`p(c)=2`$. For $`\lbrace2,8,c\rbrace`$, $`c\equiv3`$ (mod 10): $`\ell(c)=c-4`$ and $`p(c)=5`$.

The slope of $`\ell`$ is unbounded over all pairs. By [Z, Proposition 2.5], for $`\lbrace1,2k,c\rbrace`$ with $`k\ge3`$ and $`c=(2k+1)q`$, $`q\ge k`$, we have $`\ell(c)=(k-1)(c+2k+2)-2k`$.

## 6 Odd multiples: proof of Proposition 4 and of Corollary 5

We use the dilation rule: the Grundy sequence of $`dS`$ is $`n\mapsto g_S(\lfloor n/d\rfloor)`$, and both $`\ell`$ and $`p`$ are multiplied by $`d`$ [M, Lemma 4].

Let $`b=ka`$ with an odd $`k\ge3`$, $`c>b`$, and $`d=\gcd(a,c)=\gcd(a,b,c)`$. Division by $`d`$ gives two different cases.

- *$`d<a`$.* The game $`\lbrace a/d,b/d,c/d\rbrace`$ has gcd 1 and least move $`a/d\ge2`$. It is not additive, because $`c=a+b`$ would give $`a\mid c`$. Manabe's theorem for odd multiples [M, Table 1 and Theorem 54] gives $`\ell=0`$ and the least period $`(c+b)/d`$. For example, $`\lbrace4,12,18\rbrace=2\cdot\lbrace2,6,9\rbrace`$ has $`(\ell,p)=(0,30)`$.
- *$`d=a`$.* The game is $`a\cdot\lbrace1,k,c/a\rbrace`$. By [Z, Example 2.4], $`\ell=0`$, and the least period of $`\lbrace1,k,c/a\rbrace`$ is $`2`$ if $`c/a`$ is odd and $`c/a+k`$ if $`c/a`$ is even.

Multiplication by $`d`$ gives Proposition 4. $`\square`$

*Proof of Corollary 5.* There are 650 pairs with $`a+b\le52`$. For 585 of them Theorem 3 applies. For the other 65, $`h=(k+1)a`$ with $`k+1`$ even, so the residue of $`c`$ modulo $`h`$ determines whether $`a\mid c`$ and, in this case, the parity of $`c/a`$. So $`p`$ is given by one affine function on each residue class modulo $`h`$. The largest value of $`hq_1+r`$ over all classes of Theorem 3 is 1393, and Proposition 4 holds for all $`c>b`$. $`\square`$

## 7 The start from the empty heap matters (not reviewed)

Let $`z(n)=1`$ if $`g_c(n)=0`$, and $`z(n)=0`$ otherwise. For $`n\ge c`$

```math
z(n)=1\iff z(n-a)=z(n-b)=z(n-c)=0. \qquad\text{(1)}
```

One could hope that (1) alone forces a period of the three kinds in Theorem 3, whenever the values on $`0\le n<c`$ are taken from a periodic solution of the two-move recurrence $`z(n)=1\iff z(n-a)=z(n-b)=0`$. This is false.

**Example 10 (proof with a small certificate; not reviewed).** Let $`a=4`$, $`b=5`$, $`c=9q`$ with $`q\ge1`$. The sequence with $`z(n)=1`$ exactly for $`3\mid n`$ solves the two-move recurrence: $`n-4`$ and $`n-5`$ are $`2,1`$ modulo 3 if $`3\mid n`$, and one of them is a multiple of 3 otherwise. Take these values on $`0\le n<c`$, and continue with (1). The result is $`V_q^\infty`$ with

```math
V_q=(\mathtt{100})^{3q}\,(\mathtt{000011010})^{q}\,\mathtt0\,(\mathtt{000001011})^{q}\,\mathtt{000000},
```

and its least period is $`|V_q|=27q+7=3c+7`$. This is not constant, and it is neither $`c+4`$ nor $`c+5`$. From the empty heap, the period for $`\lbrace4,5,9q\rbrace`$ is $`c+4`$ [Z, Proposition 4.1].

*Proof.* The arguments of Lemmas 6 and 7 apply to (1) on $`n\ge c`$: every option of $`n\ge c`$ is at a position $`\ge0`$, and both sides of (1) have the period $`|V_q|\ge c`$ on $`n\ge c`$. The certificate has $`Q=3`$, 42 intervals and 92 tested positions; $`q=1,2`$ were checked directly. The factor $`\mathtt0^7`$ occurs exactly once on the circle, where the second power ends and the third begins: the longest runs of zeros inside the three powers have the lengths 2, 5 and 5, and the runs at the other two joints have the length 6. So the circle has no symmetry. $`\square`$

So a proof that $`p`$ is always of one of the three kinds in Theorem 3 has to use more than the recurrence and the periodicity of the first $`c`$ values. It has to use which periodic solution the empty heap produces. The example does not contradict a statement about affine formulas for other starts, since $`3c+7`$ is affine in $`c`$.

## 8 Directions (not reviewed)

The statements of this section were not part of the two reviews.

**Reduction to win and loss.** Let $`\ell_0(c)`$ and $`p_0(c)`$ be the least preperiod and period of $`z`$. Low [L, Theorem 1.1 and Corollary 8.1] states that $`p_0=p`$ for every game with at most three moves, and that $`0\le\ell-\ell_0<a(b+c)+b`$. Pan [P, Theorem 9 and Corollary 10] shows that, for a fixed set of moves, a bound $`\ell,p\le Kc`$ for all large $`c`$ is equivalent to Zhang's conjecture. If both are used, then for a fixed pair $`\lbrace a,b\rbrace`$ the conjecture is equivalent to $`\ell_0(c)=O(c)`$ and $`p_0(c)=O(c)`$. We have read the statements of [L], but we have not checked its proofs.

**Two rules for changes.** Compare $`z(n)`$ with $`z(n-h)`$ for $`n-h\ge c`$. Say that $`n`$ is a *drop* if $`z(n-h)=1`$, $`z(n)=0`$, and a *rise* if $`z(n-h)=0`$, $`z(n)=1`$.

- *(i) If $`n`$ is a drop, then $`n-c`$ is a rise.* By (1), $`z(n-h)=1`$ gives $`z(n-h-c)=0`$. The positions $`n-a=(n-h)+b`$ and $`n-b=(n-h)+a`$ have $`n-h`$ as an option, so $`z(n-a)=z(n-b)=0`$. Since $`z(n)=0`$, (1) gives $`z(n-c)=1`$.
- *(ii) If $`n`$ is a rise, then at least one of $`n-a,n-b,n-c`$ is a drop.* By (1), $`z(n-a)=z(n-b)=z(n-c)=0`$, and since $`z(n-h)=0`$, one of $`z(n-h-a)`$, $`z(n-h-b)`$, $`z(n-h-c)`$ is 1.

So, as long as $`n-h\ge c`$, each change of the pattern comes from an earlier change, and the changes form chains. Suppose that, for a fixed pair, there is a constant $`R`$ such that for all large $`c`$ the sequence $`z`$ has a period of at most $`Rc`$ from the position $`Rc`$ on. With the reduction above, this would prove the conjecture for this pair. We do not have such a bound for all pairs. Example 10 does not rule out such a bound, but it shows that the list of the three periods in Theorem 3 needs the start from the empty heap.

**Beyond the range (computation, not reviewed).** For $`a\le30`$ and $`21\le b\le40`$ (24,795 classes) we computed $`\ell`$ and $`p`$ at the four values $`q=\lfloor b/2\rfloor+\lfloor b/a\rfloor+i`$, $`i=9,10,11,12`$. In every class both were affine on the four values, and the period was at most $`h`$, or $`c+a`$, or $`c+b`$. This only concerns these games. For $`b/a=4,6,8`$ there is a separate computer-assisted argument that is uniform in $`a`$. An AI review (report ANS-474) accepted it after repairs. It is not part of this note, and nothing here depends on it.

## 9 Checks and earlier work

### 9.1 Checks (computation)

- *Second program for Theorem 3.* The reviewer wrote a separate verifier (report ANS-439). It checked the structure of all 21,027 records, with no missing, additional or double class, and the conditions for minimality. It verified the full certificates of 1,458 classes: all 1,045 classes with $`h\le20`$ and a random sample of 600. After the review Claude ran the same verifier, with only the path of the data folder changed, for all classes: it accepted all 21,027 certificates, with 14,357,801 tested positions (`codex_checks/independent_check_all.log`).
- *Exact values.* A program in C computes $`(\ell,p)`$ for a single game directly. It agrees with Theorem 1 for $`9\le c\le3000`$, with Theorem 2 for $`q\le200`$, and with Theorem 3 at two larger values, $`q_1+7`$ and $`q_1+19`$, in each class.
- *Controls.* In the 13 families of Theorems 1 and 2, each change of one letter of a template (656 changes) was rejected by the endpoint test alone. The same holds for 300 random changes of one letter in templates of Theorem 3. The verifier of the reviewer rejected a damaged record.
- *Example 10.* The certificate rejected all 34 changes of one letter, and a simulation agrees for $`q\le40`$.
- *Proposition 4.* The reviewer compared the formula with exact values for the 65 pairs and $`b<c\le b+2(a+b)`$ (4,096 games).

### 9.2 Comparison of Theorem 3 with formulas in the literature (computation, not reviewed)

Classes with $`\gcd(a,b,c)=g>1`$ were reduced by $`g`$ first. There is no difference between the list and these formulas:

| source | what was compared | classes |
|---|---|---:|
| Manabe [M, Table 1] | whether $`\ell=0`$ | 19,957 |
| Manabe [M, Table 1] | the period, if $`\ell=0`$ | 10,593 |
| Zhang [Z, Example 2.4, Proposition 2.5], $`\lbrace1,b\rbrace`$ with even $`b`$ | $`\ell`$ and $`p`$ | 1,070 |
| Zhang [Z, Proposition 3.1], $`\lbrace a,2a\rbrace`$ | $`\ell`$ and $`p`$ | 459 |
| Zhang [Z, Proposition 4.1], $`\lbrace a,a+1\rbrace`$ | $`\ell`$ and $`p`$ | 1,070 |
| Pan [P, Theorem 12], $`\lbrace6,17\rbrace`$ with $`\ell>0`$ | $`\ell`$ and $`p`$ | 10 |
| Low [L, Theorem C.1], $`\lbrace a,2a+1\rbrace`$ with $`a\ge3`$, $`r=0`$ | $`\ell`$ and $`p`$ | 27 |

So these sources already contain a large part of Theorem 3. 9,191 of the 21,027 classes are covered by none of the formulas in this table; 8,184 of them have $`\gcd(a,b,c)=1`$. This is a statement about this table only.

### 9.3 What was read

We read the following in the original, for the parts that are used here.

- **Zhang [Z]** (the author's version of 2025-07-30). Conjectures 1.2 and 1.3. Theorem 1.4 proves Conjecture 1.3 for $`\lbrace1,b\rbrace`$, for $`\lbrace a,2a\rbrace`$, for $`\lbrace a,a+1,\dots,b\rbrace`$, and for sets of odd numbers that contain 1.
- **Manabe [M]** (version 3). Theorem 54 and Table 1 decide for all three-move games with least move at least 2 and gcd 1 whether $`\ell=0`$, and give the least period in this case. If $`\ell>0`$, the paper leaves the least period open.
- **Zhao, Zhang and Shi [ZZS]** (version 2). For the fixed sets $`\lbrace4,5,10\rbrace`$ and $`\lbrace3,7,10\rbrace`$ the preperiod or the period grows quadratically in $`c`$ along a residue class. So the conjecture is false for some sets of three moves. This does not concern two fixed moves.
- **Pan [P]** (version 2). More quadratic examples with three fixed moves. Theorem 9: for a fixed $`S`$ and a given $`K`$, computable $`N`$ and $`m`$ exist such that in each residue class modulo $`m`$ either $`\max(\ell,p)>Kc`$ for all $`c\ge N`$, or $`\ell`$ and $`p`$ are at most $`Kc`$ and given by computable affine functions. This is a general method for one fixed set, and our certificates are an alternative to it. Theorem 12 proves Zhang's tables for four sets for all $`c`$ above the least possible bound, among them $`\lbrace6,17\rbrace`$ for $`c\ge116`$. So this pair of Corollary 5 was known.
- **Ho [H]** (version 3). Words and formulas for some families with three moves, among them $`\lbrace3,8,11\rbrace`$ with the period 54.

We have read **Low [L]** only in part: the introduction, and the statements of Theorem 1.1, Corollary 8.1 and Theorem C.1. We have not read or checked its proofs. No theorem of this note depends on it; it is used in Section 8 and for the comparison above.

We know the following deposits only by their titles and abstracts in the catalogue of DataCite: A. Brink on $`\lbrace6,17,119+23k\rbrace`$ (10.5281/zenodo.24485055); a note on $`\lbrace1,2k,m(2k-1)-1\rbrace`$ (10.5281/zenodo.24641739); M. Jo on $`\lbrace a,a+p,2p-a\rbrace`$ (10.5281/zenodo.25294953), where the preperiod is quadratic in $`c`$, but $`a`$ and $`b`$ do not both stay fixed; Z. He on the period $`b+c`$ without preperiod (10.5281/zenodo.24807241; this record was later removed from Zenodo); S. Levinstein on a conjecture of Manabe about pure periodicity (10.5281/zenodo.24536124); and two notes by QingCaiA on $`2a<b<c<3a`$ (10.5281/zenodo.25119715 and 10.5281/zenodo.25126564).

### 9.4 Searches

On 2026-12-24 we searched the web and the catalogue of DataCite with combinations of "subtraction game", "period", "preperiod", "linearity", "three moves" and "Grundy". The reviewer searched the web, OEIS, and two public repositories with AI-produced mathematics. We did not find a proof of Zhang's conjecture for all two-move sets up to a bound, or a proof for all two-move sets. The searches were not exhaustive.

**Correction (version 2).** Version 1 stated here that the formulas for the classes $`0,1,6,7`$ of Theorem 1 were not found. For $`c\ge23`$ they had been published before, and our search missed them. We have read the statements of the following results, but we have not checked the proofs and have not run the Lean files.

- Brink [B] gives the preperiod and the period of $`\lbrace a,3a-1,c\rbrace`$ for all $`a\ge3`$ and $`c>(a-1)(4a-1)`$, with a Lean proof. For $`a=3`$ this contains Theorem 1 for $`c\ge23`$. It also proves Zhang's conjecture for the eleven pairs $`\lbrace a,3a-1\rbrace`$ with $`3\le a\le13`$ in Corollary 5.
- Lyons [Ly] has a Lean proof that the least preperiod of $`\lbrace3,8,c\rbrace`$ is $`c+4`$ for $`c=11q+1`$ and $`c=11q+7`$, $`q\ge1`$. This includes $`c=12`$ and $`c=18`$.
- Zeng [Ze] (Lemmas 2 and 3) gives exact ultimately periodic words for $`\lbrace2,5,7q\rbrace`$, $`q\ge2`$, and $`\lbrace2,5,7q+4\rbrace`$, $`q\ge1`$. These are the games in the first two rows of Theorem 2.

## 10 Provenance

- Theorems 1 and 2, the words, and Lemmas 6 and 7: Codex (report ANS-397). Claude reviewed them with a separate program and found them correct. Taken over from this review: the exponent $`2q+1`$ for $`\lbrace3,7,10q+2\rbrace`$, the words for $`\lbrace2,9,11q\rbrace`$ in the text, and the comparison with Pan's Theorems 9 and 12.
- Theorem 3, the program for the templates, and the use of Lemmas 8 and 9: Claude. Codex reviewed them (report ANS-439).
- Corrected after ANS-439: (a) the reviewed note said that division by the gcd always reduces the case of odd $`b/a`$ to the least move 1. This is false, and Section 6 treats both cases, as proposed in the report. (b) The reviewed note gave the slope $`(b-1)/2`$ for $`\lbrace2,b\rbrace`$ and $`r=0`$. This is false, for example for $`\lbrace2,5\rbrace`$, where the slope is 1. The formula is removed, and the unbounded slopes are taken from [Z, Proposition 2.5], as in the report.
- Taken over from ANS-439: Proposition 4 in the present form, the formulation of the proof of Lemma 8, and the reference to [L, Theorem C.1].
- Sections 7 and 8, the comparison in Section 9.2, and this text: Claude.

## 11 Programs and data

Run in the folder `programs`. Python 3, standard library only, and a C compiler.

```
clang -O2 -o lp lp.c
python3 families.py                  # Theorems 1 and 2: certificates, controls, exact values
python3 check_literature.py ../data  # Section 9.2
python3 seed_example.py              # Example 10
python3 batch.py 3 12 0 1            # Theorem 3 for 3 <= a+b <= 12; writes proof_h3-12_0.jsonl
cd ../codex_checks
python3 independent_check.py         # the reviewer's verifier; with --all: all 21,027 classes
python3 supplementary_checks.py      # Proposition 4
```

| File | Contents |
|---|---|
| `programs/certlib.py` | the check of Lemma 7 and the direct checks |
| `programs/prover.py`, `programs/batch.py` | templates, least periods and preperiods; the loop over all classes |
| `programs/lp.c` | exact $`(\ell,p)`$ for a single game |
| `programs/families.py`, `programs/check_literature.py`, `programs/seed_example.py` | see above |
| `programs/scan.c` | the computation beyond the range in Section 8 (compile next to `lp.c`; arguments `1 6 21 40 12` and `7 30 21 40 12`) |
| `codex_checks/` | the two programs that Codex wrote for ANS-439, with saved outputs. In `independent_check.py` one line, the path of the data folder, was changed, because the original contained a local path |
| `data/proof_h*.jsonl` | one record for each of the 21,027 classes: $`a,b,r,q_1,Q`$, $`\ell`$ and $`p`$ as (slope, constant), the words, and the word $`f`$ of Lemma 8 |
| `README.md` | the evidence for each claim, the review status, and how to reproduce the results |
| `data/families.txt`, `data/check_literature.txt`, `data/seed_example.txt`, `data/scan.txt` | saved outputs |

After the review, the comments in `certlib.py`, `prover.py`, `batch.py` and `lp.c` were translated into English. The code is unchanged; `README.md` says how this was checked.

## References

- [B] A. Brink, Exact preperiods and periods for subtraction games with moves {a, 3a − 1, c}, Zenodo, 2026-11-23, doi:10.5281/zenodo.24485895.
- [H] N. B. Ho, On the expansion of three-element subtraction sets, arXiv:1202.2986v3.
- [L] R. M. Low, Equality of outcome and Grundy periods in three-move subtraction games, arXiv:2612.36820v1 (2026).
- [Ly] C. Lyons, formal-math-lab, folder `combinatorics/manabe-subtraction`, GitHub, 2026-11-28, https://github.com/Cameron-Lyons/formal-math-lab (commit `8699f07af4bfff18b07f6d4c4f38e73df1ee3e4f`).
- [M] H. Manabe, Purely periodic three-move subtraction games, arXiv:2609.05358v3 (2026).
- [P] Y. Pan, Quadratic periods after adjoining one move to a fixed subtraction game, arXiv:2611.31336v2 (2026).
- [Z] S. Zhang, On the linearity of the periods of subtraction games, *Theoretical Computer Science* 985 (2024), 114350; author's version of 2025-07-30.
- [Ze] X. Zeng, Pure periodicity for the three-move subtraction games {2,5,c}, Zenodo, 2026-09-08, doi:10.5281/zenodo.22661435.
- [ZZS] R. Zhao, Q. Zhang and Z. Shi, Quadratic periods and preperiods in subtraction games with one varying move, arXiv:2611.28065v2 (2026).

## Changes

- Version 4 (2026-12-30) adds the Lean proof and its checking instructions. The mathematical statements and written proofs are those of version 3.
- Version 3 (2026-12-24): one remark in Section 9.3, that the record 10.5281/zenodo.24807241 was later removed from Zenodo. No theorem, proof, program or number is changed.
- Version 2 (2026-12-24): corrects the statements about earlier work in Section 9.4, adds a sentence after Theorem 1 and after Theorem 2, and adds the references [B], [Ly] and [Ze]. No theorem, proof, program or number is changed.
- Version 1 (2026-12-24): first version.
