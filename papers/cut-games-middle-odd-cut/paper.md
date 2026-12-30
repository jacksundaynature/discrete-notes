# The partition game CUT when the least odd cut lies between twice and three times the least even cut

2026-12-30 (version 2)

> **Status.** AMR-2026-087. Written by AI systems. The statements, the proofs and the programs are by Anthropic Claude; OpenAI Codex reviewed a working note ([ANS-718](../../reviews/ANS-718-codex-cut-game.md)) and found all three theorems proved, Theorem 2 with exact computer assistance. The reviewer had the proofs, so the review was not blind. This English text was made after the review and was not reviewed; the changes are listed in Section 8. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed (Section 7).
>
> **Lean 4 (version 2).** Lean checks Theorem 1 for CUT, including the Grundy formula for y ≤ 2x − 1, the increase by 2 after x steps and the first failure at 2x + 1 when y ≥ 2x + 1. The computer-assisted periodicity result in Theorem 2 and the criterion in Theorem 3 are outside the file. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and compared its statement with the report. See the [proof and checking instructions](lean/README.md).
>
> **Revision.** Version 2 (2026-12-30) adds the Lean proof and its checking instructions. The mathematical statements and written proofs are those of version 1.
>
> **What rests on what.**
> - *Proved by hand:* Theorem 1, Theorem 3, and the argument in Section 5 that a valid certificate proves the statement for a whole family of parameters.
> - *Proved with computer certificates:* Theorem 2 and its table. The proof needs that 132 explicit tables of integer affine forms satisfy finitely many exact linear inequalities, and that the 132 parameter families cover the stated range. Both are checked by programs, in integer arithmetic. There is no proof of Theorem 2 without them.
> - *Taken from the literature:* the cases of the Corollary outside Theorems 1 and 2.
> - *Only computed, not proved:* the observation in Section 6.

## Abstract

In the game CUT with a set $`C`$ of positive integers, a move divides one heap into $`c+1`$ non-empty heaps for some $`c\in C`$. Dailly, Duchêne, Larsson and Paris conjectured that the nim-values are (ultimately) arithmetic-periodic whenever $`C`$ does not contain both 1 and 2. Let $`1\in C`$, $`2\notin C`$, let $`x`$ be the least even element of $`C`$ and $`y`$ the least odd element greater than 1. For $`y\gt3x`$ the nim-values are known from work of others. We give a closed formula for $`y\le2x-1`$. For $`2x+1\le y\le3x-1`$ we prove, with computer certificates, that the values are arithmetic-periodic without a preperiod if $`y\gt19x/9`$ or $`x\le60`$, and that they depend on $`x`$ and $`y`$ only. The conjecture remains open only for $`x\ge62`$ and $`2x+1\le y\le19x/9`$.

## 1. The game and the results

$`C`$ is a set of positive integers, finite or infinite. A move in CUT($`C`$) replaces a heap of size $`n`$ by $`c+1`$ non-empty heaps of total size $`n`$, for some $`c\in C`$; we call this a $`c`$-cut. The last player to move wins. $`G(n)`$ is the Grundy value (nim-value) of one heap of size $`n`$. The sequence is *arithmetic-periodic* with period $`p`$ and saltus $`s`$ if $`G(n+p)=G(n)+s`$ for all $`n\ge1`$; *ultimately*, if this holds from some $`n`$ on. The saltus 0 is allowed.

**Conjecture** (Dailly, Duchêne, Larsson, Paris [DDLP, Section 5]). If $`\lbrace1,2\rbrace\not\subset C`$, then the sequence of CUT($`C`$) is (ultimately) arithmetic-periodic.

From here on $`1\in C`$, $`2\notin C`$, and $`C`$ has an even element. Let

- $`x`$ be the least even element of $`C`$, so $`x\ge4`$;
- $`y`$ be the least odd element of $`C`$ that is at least 3, and $`y=\infty`$ if there is none.

**Theorem 1.** If $`y\le2x-1`$, then for all $`n\ge1`$

```math
G(n)=2\left\lfloor\frac{n-1}x\right\rfloor+\bigl((n-1)\bmod2\bigr),
```

so the period is $`x`$ with saltus 2. If $`y\ge2x+1`$, this formula holds for $`n\le2x`$ and fails at $`n=2x+1`$, where $`G(2x+1)=1`$.

**Theorem 2** (with computer certificates). Let $`2x+1\le y\le3x-1`$. If $`y\gt19x/9`$ or $`x\le60`$, then the sequence of CUT($`C`$) is arithmetic-periodic without a preperiod, and it depends on $`x`$ and $`y`$ only. In the following ranges a period and its saltus are:

| range of $`y`$ | the same with $`d=3x-y`$ | period | saltus |
|---|---|---|---|
| $`y=3x-1`$ | $`d=1`$ | $`6x`$ | 8 |
| $`(5x-2)/2\le y\le3x-3`$ | $`3\le d\le(x+2)/2`$ | $`10x`$ | 16 |
| $`(7x-1)/3\le y\lt(5x-2)/2`$ | $`(x+2)/2\lt d\le(2x+1)/3`$ | $`24x+4y+6`$ | 64 |
| $`(9x-4)/4\le y\lt(7x-1)/3`$ | $`(2x+1)/3\lt d\le(3x+4)/4`$ | $`18x`$ | 32 |

These four ranges lie completely in the part covered by the theorem. We do not claim that the periods are minimal. For the other pairs covered by the theorem the certificates contain the period, the saltus and the full table of values of the first period.

**Corollary.** The conjecture holds for every $`C`$ with $`2\notin C`$, except possibly if $`1\in C`$, $`x\ge62`$ and $`2x+1\le y\le19x/9`$.

*Proof.* If $`1\notin C`$, or if $`C\setminus\lbrace1\rbrace`$ has only odd elements, or is empty, the sequence is explicit in [DDLP, Section 2]. If $`y\gt3x`$ or $`y=\infty`$, then $`G`$ is the sequence for $`\lbrace1,x\rbrace`$, with period $`6x`$ and saltus 8 (Section 7). The other cases are Theorems 1 and 2. $`\square`$

If $`2\in C`$ and $`1\notin C`$, the first case applies as well, so the conjecture as stated is reduced to the same exception.

**Theorem 3** (a criterion for periodicity). Let $`1\in C`$, $`2\notin C`$, and write $`g(e)=G(e+1)`$ for $`e\ge0`$. A $`c`$-cut of $`e`$ is then a multiset of $`c+1`$ non-negative integers with sum $`e-c`$. Let $`p\ge1`$ and $`s=2^t`$ be such that

1. $`g(e)\lt s`$ for $`0\le e\lt p`$;
2. for every $`v\lt s`$ and every $`e\ge p`$ there is a cut of $`e`$ with value $`v`$ of the form $`M`$ or $`M\uplus\lbrace a,a\rbrace`$, where $`M`$ is a non-empty multiset of integers less than $`p`$, and $`a`$ is arbitrary.

Then $`g(qp+r)=qs+g(r)`$ for all $`q\ge0`$ and $`0\le r\lt p`$.

## 2. Excess

We use the *excess* $`e=n-1`$ of a heap and $`g(e)=G(e+1)`$, as in Theorem 3. This has three advantages: heaps of size 1 have excess 0 and value 0; every sum of excesses in a $`c`$-cut of $`e`$ is exactly $`e-c`$; and all elements of a cut of $`e`$ are less than $`e`$. The value of a multiset is the nim-sum $`\oplus`$ of the values of its elements. Two equal elements contribute 0. We use that $`a_1\oplus\dots\oplus a_m\le a_1+\dots+a_m`$.

## 3. Proof of Theorem 1

Let $`h(e)=2\lfloor e/x\rfloor+(e\bmod2)`$. Let $`y\le2x-1`$. We show $`g=h`$ by induction on $`e`$. Write $`e=qx+r`$ with $`0\le r\lt x`$.

*The value $`h(e)`$ is not reached.* We have $`h(a)\equiv a\pmod 2`$ for all $`a`$. For odd $`c`$, the value of a $`c`$-cut is congruent to $`e-c`$, and not to $`e`$, modulo 2. For even $`c`$ we have $`c\ge x`$. If the elements $`e_i=q_ix+r_i`$ of a $`c`$-cut had the value $`h(e)`$, then $`\bigoplus q_i=q`$, hence $`\sum q_i\ge q`$, and $`\sum r_i=e-c-x\sum q_i\le r-c\lt0`$, which is impossible.

*Every smaller value is reached.* Let $`v=2a+b\lt h(e)`$ with $`b\in\lbrace0,1\rbrace`$.

- $`b\equiv e\pmod2`$. Then $`a\lt q`$. Take the $`x`$-cut with one element $`ax+r`$ and $`x`$ elements $`q-a-1`$. The sum is $`e-x`$. Since $`x`$ is even, the value is $`h(ax+r)=v`$.
- $`b\not\equiv e\pmod2`$ and $`a=q`$. Then $`b=0`$ and $`e`$ is odd, and the 1-cut $`\lbrace e-1,0\rbrace`$ has the value $`2q`$.
- $`b\not\equiv e\pmod2`$ and $`a=q-1`$. The 1-cut $`\lbrace qx-1,\,r\rbrace`$ has the sum $`e-1`$. Its value is $`2(q-1)`$ plus the residue of $`x-1+r`$ modulo 2, and $`x-1+r\equiv e-1\equiv b\pmod2`$.
- $`b\not\equiv e\pmod2`$ and $`a\le q-2`$. Take the $`y`$-cut with $`ax+b`$, two elements $`t`$, and zeros, where $`2t=e-y-ax-b`$. This number is even, because $`y`$ is odd. If $`b=1`$, it is at least $`2x-1-y\ge0`$. If $`b=0`$, then $`e`$ is odd, so $`r\ge1`$, and it is at least $`2x+1-y\gt0`$. There is enough room, since $`y+1\ge4`$.

*Sharpness.* Let $`y\ge2x+1`$. For $`e\lt2x`$ we have $`q\le1`$, the last case does not occur, and the proof above gives $`g=h`$. Let $`e=2x`$. We show that 1 is not reached. An odd $`c\ge3`$ has $`c\ge y\gt e`$, so there is no such cut. A 1-cut has the sum $`2x-1`$; exactly one of its two elements is at least $`x`$, so the value is at least 2. An even cut has the even sum $`2x-c\le x`$. If an element is at least $`x`$, it is $`x`$ and the others are 0, so the value is 2. Otherwise the value is the residue of the sum modulo 2, that is 0. The value 0 is reached, by the $`x`$-cut with two elements $`x/2`$ and zeros. Hence $`g(2x)=1`$, while $`h(2x)=4`$. $`\square`$

The last statement, with the exact value $`G(2x+1)=1`$, was added by the reviewer; our note only had that the formula fails there or earlier.

## 4. Proof of Theorem 3

Induction on $`e=qp+r`$; for $`q=0`$ there is nothing to prove. Let $`q\ge1`$.

*Every smaller value is reached.* Let $`v=us+w\lt qs+g(r)`$ with $`0\le w\lt s`$. First let $`u\lt q`$. Then $`e'=e-up\ge p`$. Take the cut of $`e'`$ with value $`w`$ from condition 2 and add $`up`$ to one element $`m`$ of $`M`$. This is a cut of $`e`$ with the same number of elements. We have $`m+up\lt e`$, so $`g(m+up)=us+g(m)`$ by induction. Since $`g(m)\lt s=2^t`$, the value of the cut changes from $`w`$ to $`us+w=v`$. The pair $`a,a`$ cancels whatever $`g(a)`$ is. Now let $`u=q`$. Then $`w\lt g(r)`$, so $`r`$ has a cut with value $`w`$. Adding $`qp`$ to one of its elements gives a cut of $`e`$ with value $`qs+w`$.

*The value $`qs+g(r)`$ is not reached.* Suppose a $`c`$-cut of $`e`$ with elements $`e_i=q_ip+r_i`$, $`0\le r_i\lt p`$, has this value. By induction and condition 1, $`\bigoplus q_i=q`$ and $`\bigoplus g(r_i)=g(r)`$. From $`p\sum q_i\le e-c\lt(q+1)p`$ we get $`\sum q_i\le q`$. A nim-sum is at most the sum, so $`\sum q_i=q`$ and $`\sum r_i=r-c`$. So the $`r_i`$ are a $`c`$-cut of $`r`$ with value $`g(r)`$, which is impossible. $`\square`$

For comparison: the AP-test in [DDLP, Section 3] also proves arithmetic periodicity from a finite check, for finite $`C`$, on the range up to $`4p`$. Davis [D2] has a decision test for a proposed sequence and one finite $`C`$.

## 5. Theorem 2: certificates

Put $`d=3x-y`$. It is odd and $`1\le d\le x-1`$. An *affine form* is an expression $`\alpha x+\beta d+\gamma`$ with integers $`\alpha,\beta,\gamma`$. Since $`x`$ is even and $`d`$ is odd, its parity is that of $`\beta+\gamma`$.

**A certificate** consists of

- a set $`K`$ of parameters: all $`(x,d)`$ such that $`(x,d,1)`$ lies in the cone generated by given integer vectors. An affine form is non-negative on $`K`$ if the corresponding linear form is non-negative on the generators;
- affine forms for $`p`$, and a number $`s=2^t`$;
- a list of *windows* $`(v,\pi,l,h)`$ with $`0\le v\lt s`$, $`\pi\in\lbrace0,1\rbrace`$ and affine forms $`l,h`$ of parity $`\pi`$. The window states that $`g(e)=v`$ for all $`e\equiv\pi\pmod2`$ with $`l\le e\le h`$.

The following conditions are checked. All inequalities are between affine forms and are checked on the generators.

**(T1)** For each parity the windows fill $`[0,p)`$ without a gap or an overlap.

**(T2)** *No 1-cut of $`e\lt p`$ has the value $`g(e)`$.* For two windows with values $`u,u'`$, the 1-cuts with one element from each belong to the $`e`$ of one parity in the interval $`[l+l'+1,\,h+h'+1]`$, and all these $`e`$ occur. For each window with value $`u\oplus u'`$ and this parity, the interval lies completely below or completely above the window.

**(T3)** *No other cut of $`e\lt p`$ has the value $`g(e)`$.* The program computes finite sets $`S(v,\pi)`$ of affine forms such that $`0\in S(0,0)`$, and such that for every $`f\in S(v,\pi)`$ and every window $`(u,\rho,l,h)`$ some member of $`S(v\oplus u,\pi+\rho)`$ is at most $`f+l`$ on $`K`$. By induction on the number of elements, every multiset of integers less than $`p`$ with value $`v`$ and a sum of parity $`\pi`$ has a sum that is at least some member of $`S(v,\pi)`$. The condition is: for each window $`(v,\pi,l,h)`$, all $`f\in S(v,\pi)`$ satisfy $`f\gt h-x`$, and all $`f\in S(v,1-\pi)`$ satisfy $`f\gt h-y`$. This suffices: a $`c`$-cut of $`e\le h`$ with even $`c\ge x`$ has the sum $`e-c\le h-x`$, of the parity of $`e`$, and one with odd $`c\ge y`$ has the sum $`e-c\le h-y`$, of the other parity. So the condition covers every element of $`C`$ other than 1, and not only $`x`$ and $`y`$.

**(T4)** *Every value $`v\lt g(e)`$ is reached, for $`e\lt p`$.* Two constructions are used. The first is an interval of 1-cuts as in (T2). For the second, each $`f\in S(v,\pi)`$ is the sum of an explicit multiset $`M`$ of window minima with value $`v`$. If $`e\ge f+x`$, $`e\equiv f\pmod2`$ and $`|M|\le x-1`$, then $`M`$, two elements $`a=(e-x-f)/2`$ and zeros form an $`x`$-cut of $`e`$ with value $`v`$. In the same way one gets a $`y`$-cut if $`e\ge f+y`$, $`e\not\equiv f\pmod2`$ and $`|M|\le y-1`$. The program covers each window of value $`w`$ by such sets of $`e`$, for each $`v\lt w`$.

**(T5)** In the same way, for each $`v\lt s`$, all $`e\ge p`$ of each parity are covered.

By induction on $`e`$, (T1) to (T4) give the values of $`g`$ on $`[0,p)`$. (T5) gives condition 2 of Theorem 3: a 1-cut from windows has two elements less than $`p`$; an $`x`$-cut or $`y`$-cut as in (T4) has at least three elements outside the pair, and they are window minima or 0. So Theorem 3 gives $`g`$ everywhere. The tables were found by fitting affine forms to computed examples; this plays no role in the proof.

**The parameters are covered.** For $`k\ge0`$ let $`u_k=(2k+2,2k)`$. The vectors $`u_k,u_{k+1}`$ have determinant 4, so they generate $`(2\mathbb Z)^2`$, and exactly one point $`Q_k`$ of (even, odd) type lies in their half-open parallelogram. Hence the pairs $`(x,d)`$ with $`x`$ even, $`d`$ odd and

```math
\frac k{k+1}\le\frac dx\lt\frac{k+1}{k+2}
```

are of the form $`Q_k+iu_k+ju_{k+1}`$ with integers $`i,j\ge0`$. For each $`k=0,\dots,7`$ there is one certificate with a two-dimensional cone that has $`u_k`$ and $`u_{k+1}`$ among its directions and contains $`Q_k+Ju_{k+1}`$, so it contains all these points with $`j\ge J`$. For each $`j\lt J`$, a certificate on a half-line in the direction $`u_k`$ (or the cone) contains the points with $`i\ge i_0(j)`$, and each of the finitely many points with $`i\lt i_0(j)`$ and $`x\ge4`$ lies in some certificate. The program `covering.py` checks this. The values of $`J`$ are 2, 3, 3, 4, 4, 5, 5, 6. So all $`d/x\lt8/9`$ are covered, which is $`y\gt19x/9`$. This uses 72 certificates: 8 cones, 32 half-lines and 32 single points. The other 60 certificates are for the single points with $`4\le x\le60`$ and $`d/x\ge7/8`$. This proves the first part of Theorem 2; the certificates do not depend on the other elements of $`C`$.

**The table.** Each of the 132 certificates lies completely in one of the four ranges or completely outside of them. In the ranges, $`p`$ and $`s`$ agree with the table on all generators (`table_exact.py`). In the third range the period is $`36x-4d+6=24x+4y+6`$. The ranges satisfy $`d\le(3x+4)/4`$, and this is less than $`8x/9`$ for $`x\ge8`$; for $`x=4`$ and $`x=6`$ all $`d`$ are covered. So the ranges are covered. $`\square`$

## 6. Checks, and one observation

**Two checkers.** `prove.py` builds and checks a certificate. `check2.py` was written separately, by the same author, and accepts all 132 certificates. The reviewer wrote a third checker without using our programs; it accepts all 132 certificates (28,499 windows), and a further program of the reviewer confirms the covering and the table (ANS-718). The reviewer's programs are not included here.

**Comparison with the rules of the game.** `cut.cpp` computes the values directly from the definition. For 148 sequences with $`x\le50`$ and heap sizes up to $`\min(2p+30,900)`$, half of them with random further elements in $`C`$, the values agree with the certificates. The reviewer compared, with a program written before reading ours, $`C=\lbrace1,x,y\rbrace`$ with the largest set $`C`$ that has the same $`x`$ and $`y`$, for even $`4\le x\le20`$, odd $`3\le y\le3x+3`$ and $`n\le4x+24`$: no difference.

**Controls.** 427 damaged inputs (two values exchanged, a border between windows moved, the saltus doubled, or $`y`$ replaced by $`y\pm2`$) are all rejected.

**Observation (computed only; not proved).** The shape of the certificates changes with $`k`$, and we have no argument for all $`k`$ at once. For sample points in the interior of the sectors $`k=1,\dots,14`$ the program `sector_samples.py` looked for a period. The samples are $`x=6(k+1)(k+2)`$ and $`x+2k+2`$, with $`d`$ near the middle of the sector. The values $`g(0),\dots,g(N-1)`$ were computed with a faster rule that ignores the bound on the number of heaps in a cut, and the least $`p\le N/2`$ was taken for which $`g(i+p)-g(i)`$ is a positive constant for all $`i\lt N-p`$. Here $`N`$ is the first of $`45x,90x,150x,290x,560x`$ that gives a period, with $`N\le230000`$. For $`k=2,6,14`$ the results are regular:

| $`k`$ | $`(x,d)`$ | $`N`$ | $`p/x`$ | saltus |
|---|---|---|---|---|
| 2 | (72, 51), (78, 55) | 3240, 3510 | 18 | 32 |
| 6 | (336, 291), (350, 303) | 30240, 31500 | 34 | 64 |
| 14 | (1440, 1347), (1470, 1375) | 216000, 220500 | 66 | 128 |

This suggests the period $`(2^{j+2}+2)x`$ and the saltus $`2^{j+3}`$ in the interior of the sectors $`k=2^j-2`$. For $`k=2`$ and $`k=6`$ it is proved on the cone of the certificate. For the other sampled $`k`$ the quotient $`p/x`$ is not an integer, or no period was found (one sample with $`k=10`$ and all with $`k=11,12,13`$). All samples are in `output/sector_samples.txt`.

## 7. Earlier work and what is not known

Searched on 2026-12-26 with a web search engine, arXiv, DataCite, and the code, issue and repository search of GitHub; and separately by the reviewer (ANS-718, Section 7). Semantic Scholar and OpenAlex gave us no usable answer. "Not found" means only that.

- **Dailly, Duchêne, Larsson, Paris [DDLP]** introduced the game, solved the cases $`1\notin C`$ and $`C\setminus\lbrace1\rbrace`$ odd, and $`\lbrace1,3,2k\rbrace`$, and stated the conjecture. Their Table 1 contains, by computer, fixed small cases from the range of Theorems 1 and 2, partly with finitely many possible additions, for example $`\lbrace1,4,5\rbrace`$ and $`\lbrace1,4,9\rbrace`$. For $`\lbrace1,4,9\rbrace`$ they give period 40 and saltus 16, in agreement with Theorem 2.
- **Ellis and Thanatipanonda [ET]** determined the sequence for $`\lbrace1,x\rbrace`$, with period $`6x`$ and saltus 8, and showed that further even elements do not change it. Their Conjecture 1 is the case $`3\in C`$ of Theorem 1. Their Conjecture 2 says that $`G`$ is the sequence for $`\lbrace1,x\rbrace`$ if $`y\gt3x`$. For $`y\lt3x`$ they state no conjecture.
- **Conjecture 1** has a formal proof in the repository `trureturing` [T1]. We saw the entry, and did not build it.
- **Conjecture 2** has several public proofs: issue 19829 of `trureturing`, of 21 October 2026 [T2]; Davis, 18 November 2026 [D1], who also shows that the two sequences differ at some $`n\le4x`$ whenever $`y\lt3x`$; and Yamashita, 21 December 2026 [Y]. Issue 19829 names the case $`y\lt3x`$ as open. About [Y]: we opened the records of the three versions at Zenodo and read the description, the proof note and the supplement of version 3, which itself acknowledges the two earlier proofs; we did not open the Lean files. The reviewer could not reach these records. Nothing here depends on [Y].
- **Not found:** a statement on the sequences for $`5\le y\le3x-1`$ beyond the small cases in [DDLP] and the inequality in [D1].

**Open here:** the strip $`2x+1\le y\le19x/9`$ for $`x\ge62`$. The method extends the bound $`19/9`$ sector by sector, and does not reach all sectors. If $`1,2\in C`$, nothing is said here.

## 8. Review and changes

[ANS-718](../../reviews/ANS-718-codex-cut-game.md) reviewed a working note, with the same theorems, programs and certificates. Verdict: adequate; Theorems 1 and 3 proved; Theorem 2 proved with exact computer assistance; corrections of the text required. Its line numbers refer to that note, which is not included. The file `certificates/all.jsonl` is the reviewed file, byte by byte.

Changes after the review, **not reviewed**: this text was written from the note and the formulas were set in LaTeX. Two congruences in the proof of Theorem 1 are now written as congruences. Condition 2 of Theorem 3 says explicitly that $`M`$ is non-empty, as the reviewer proposed. The exact value $`G(2x+1)=1`$ is taken from the review. The samples and the method for the observation in Section 6 are stated, with the new program `sector_samples.py`. The description of Table 1 of [DDLP] and the statements about the sources in Section 7 are corrected. The programs `covering.py`, `table_exact.py`, `formula.py` and `tests.py` now read the file name from the command line and end with an error status if a check fails; `run_checks.sh` is new.

## References

- [DDLP] A. Dailly, É. Duchêne, U. Larsson, G. Paris, Partition games, *Discrete Appl. Math.* 285 (2020), 509–525, arXiv:1803.02621.
- [ET] P. Ellis, T. A. Thanatipanonda, The arithmetic-periodicity of CUT for $`C=\lbrace1,2c\rbrace`$, *Discrete Appl. Math.* 322 (2022), 391–403, arXiv:2203.02457.
- [T1] the-omega-institute/trureturing (GitHub), problem `ellis-thanatipanonda-2022-cut-family-a-conjecture-1`.
- [T2] the-omega-institute/trureturing (GitHub), issue 19829, <https://github.com/the-omega-institute/trureturing/issues/19829>.
- [D1] C. Davis, with OpenAI Codex, The sharp odd-cut threshold in Ellis–Thanatipanonda Family B, 1337isnot1337/solved-conjectures (GitHub), `results/cut-family-b/PROOF.md`.
- [D2] C. Davis, with OpenAI Codex, An ultimate arithmetic-periodicity test for CUT, the same repository, `results/cut-arithmetic-periodicity/PROOF.md`.
- [Y] T. Yamashita, A proof of Ellis–Thanatipanonda Conjecture 2 (Family B), with sharpness, Zenodo, doi:10.5281/zenodo.25480383 (all versions; version 3 is doi:10.5281/zenodo.25488977).
