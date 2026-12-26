# Maximal packings of the square grid by horizontal bars of one length and vertical bars of another

2026-12-25 (version 6). Version 6 adds the confirmation review of the Lean proof of Theorem 4 ([ANS-655](../../reviews/ANS-655-codex-lean050-thm4.md)) and corrects one number in Section 12. Version 5 added a Lean proof of the bounds of Theorem 4 for $`(3,4)`$ and $`(4,5)`$ (`lean/Theorem4/`, Section 12). Version 4 added two theorems with proofs by hand (Section 14): the conjectured bound for all packings without certain chains of parallel bars, and a weaker lower bound for all $`a,b\ge4`$. Version 3 added Theorem 10: the formula for pairs with a shorter length from 4 to 8 and a ratio above 5 (Section 13), with seven certificates and their programs. Version 2 added a Lean proof of Theorems 1 and 2 (`lean/`, Section 12). Theorems 1 to 4, their proofs, certificates and programs have not changed since version 1.

> **Status.** AMR-2026-050. Written by an AI system (Anthropic Claude). The mathematical content was checked by a second AI system (OpenAI Codex) in the form of three working notes that were written before this text. [ANS-533](../../reviews/ANS-533-codex-tromino-ab.md) found Theorems 1 and 4 proved; for the certificates of Theorem 4 it wrote its own program before it looked at ours. [ANS-547](../../reviews/ANS-547-codex-tromino-a2.md) found Theorem 2 proved. [ANS-572](../../reviews/ANS-572-codex-bars-ab.md) found Theorem 3 proved, and Theorem 2 once more; its own program for the certificates of Theorem 3 was written after it had read our note. For Theorems 3 and 4 "proved" is meant in the sense of a computer-assisted proof. A confirmation review of this text, [ANS-577](../../reviews/ANS-577-codex-050-confirm.md), checked the parts that are not in the notes or were rewritten, and found them correct: the comparison at the end of Section 2, Lemma 6 and its use at the end of Section 5, the proof of Theorem 4 with the constant $`C`$, and the agreement of this status with the earlier reports. It also ran all programs. It found one gap, in a test and not in a proof: `check_packings.py` no longer tested the packing V itself for $`b=10,11,12`$. The test was put back with the code given in the report. After the review only this program, one row of the table in Section 8, the statements about the review status, the provenance and the list of hashes were changed, and these changes were not reviewed. The review was not a full audit of the text. It did not cover the numerical evidence in Section 7, the literature searches or the citations, and no second system has checked these. Version 2 added a proof of Theorems 1 and 2 in Lean 4 (Section 12), which was not reviewed. Version 3 adds Theorem 10. Its proof, certificates and checking program were reviewed in the form of a working note in Japanese: [ANS-609](../../reviews/ANS-609-codex-bars-ratio6.md) found the argument and the coverage of the checks proved, by an audit of the source, and found the saved output consistent with the claim. The referee audited the source but could not run it, because its environment did not allow the program to be compiled. The full C++ run was reproduced independently by a second run (the coordinating instance of Claude, with the same program); its output was identical to the saved log. No second program has evaluated all inequalities behind Theorem 10; Section 13 says which part was evaluated twice. The report also found that one remark about the controls named no place in the certificate; it is replaced here by a control with named entries. A confirmation review of version 3, [ANS-626](../../reviews/ANS-626-codex-050v3-confirm.md), found Section 13, the translated programs and the new controls correct. It repeated the full C++ run and obtained the saved output. It compared the additions to Section 7 with our records of the runs, but did not repeat them. It asked for one correction in the wording: the sentences in Section 13 and in `controls_fixed_b.py` on when the checker reports an error in the input. They were changed as proposed; this change and the statements about this review were not reviewed. Version 4 adds Section 14, with proofs by hand and without certificates. They were reviewed in the form of a working note in Japanese: [ANS-624](../../reviews/ANS-624-codex-bars-ratio7.md) found Theorems 13 and 15 and all steps of their proofs proved, and it wrote out the argument for the border of a square, which the note had left out. It also found that two of our test programs did not signal every failure, and that one of them tested another assignment of gaps than the proof uses. `test_contacts.py` is a new program without these two defects. A confirmation review of version 4, [ANS-640](../../reviews/ANS-640-codex-050v4-sec14.md), found the English text of Section 14 and `test_contacts.py` correct. It repeated the run of this program and obtained the saved output. It asked for one correction in the wording: the statements in Section 8 and in the program on the arithmetic that is used. They were changed as proposed. After the review a paragraph in Section 7 on further numerical evidence was removed; it is mentioned in the report. These changes and the statements about this review were not reviewed. Version 5 adds a proof of the bounds of Theorem 4 for both pairs in Lean 4 (Section 12, `lean/Theorem4/`). It checks the certificates of Section 6 in the Lean kernel and proves the bounds with the constants $`C`$ of Section 6. A confirmation review of this Lean proof, [ANS-655](../../reviews/ANS-655-codex-lean050-thm4.md), compared the definitions and the statements with the text and checked that all states are checked, that the columns of a maximal packing are legal and that the labels of empty runs are right; it found these correct. It did not build Lean. It found one wrong number in Section 12, the size of the largest blocks, which was corrected in version 6. After the review only this number and the statements about the review status were changed. The formalizing agent (Claude) compiled it, and the coordinating instance of Claude compiled it once more, separately, with the same result. Theorems 3, 10, 13 and 15 and Conjecture 5 are not formalized. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed; Section 9 says what was searched.

## Abstract

Place horizontal bars of $`a`$ cells and vertical bars of $`b`$ cells on the square grid without overlap, so that no further bar can be added. Let $`d(a,b)`$ be the minimum density of the covered cells. For $`a=b`$ the value is $`2a/(a^2+1)`$ if $`a\ge4`$ and $`24/41`$ if $`a=3`$, by two earlier reports. Here we treat $`a\ne b`$. For all $`a,b\ge2`$ we give a packing of density $`(a+b)/(ab+1)`$. We show that this is the minimum if $`a,b\ge4`$ and the ratio $`a/b`$ is between $`1/2`$ and $`2`$, and also if $`a,b\ge5`$ and the ratio is between $`1/5`$ and $`5`$. The proof is computer-assisted: two finite certificates, made of tables of integers, cover these infinitely many pairs. Seven further certificates cover finitely many pairs with larger ratios: if the shorter length is 4, 5, 6, 7 or 8, the formula holds for a longer length up to 28, 60, 90, 105 or 120, respectively. A separate certificate gives $`d(3,4)=7/13`$. For all $`a,b\ge4`$, without a bound on the ratio, we prove by hand a weaker lower bound, and the full bound for packings without certain chains of parallel bars. For $`a=2`$ the formula fails for every $`b\ge2`$: a short proof by hand gives $`d(2,b)=b/(2b-1)`$. We conjecture that for $`a,b\ge3`$ the pair $`(3,3)`$ is the only exception.

## 1 The problem and the results

Let $`a,b\ge2`$. A *horizontal bar* is a set of $`a`$ consecutive cells in a row of $`\mathbb Z^2`$, and a *vertical bar* is a set of $`b`$ consecutive cells in a column. A *packing* is a set of pairwise disjoint bars. It is *maximal* if no horizontal and no vertical bar can be added. Equivalently, no row contains $`a`$ consecutive empty cells and no column contains $`b`$ consecutive empty cells. Let $`d(a,b)`$ be the smallest lower density of the covered cells in a maximal packing. Transposition gives $`d(a,b)=d(b,a)`$.

**Theorem 1 (proof; also in Lean, see Section 12).** For all $`a,b\ge2`$,

```math
d(a,b)\le\min\left(\frac{a+b}{ab+1},\ \frac{a}{2a-1},\ \frac{b}{2b-1}\right).
```

**Theorem 2 (proof; also in Lean, see Section 12).** $`d(2,b)=b/(2b-1)`$ for every $`b\ge2`$, and $`d(a,2)=a/(2a-1)`$ for every $`a\ge2`$.

**Theorem 3 (computer-assisted proof).** $`d(a,b)=(a+b)/(ab+1)`$ in each of the following cases:

1. $`a,b\ge4`$ and $`1/2\le a/b\le2`$;
2. $`a,b\ge5`$ and $`1/5\le a/b\le5`$.

**Theorem 4 (computer-assisted proof).** $`d(3,4)=7/13`$ and $`d(4,5)=3/7`$. More precisely, in every maximal packing every square of $`N\times N`$ cells contains at least $`\frac7{13}N^2-23N`$ covered cells for $`(a,b)=(3,4)`$, and at least $`\frac37N^2-38N`$ for $`(4,5)`$.

Both values in Theorem 4 are $`(a+b)/(ab+1)`$. The pair $`(4,5)`$ is also a case of Theorem 3. Its certificate has a different form and was made separately. Since version 5 the bounds for squares in Theorem 4 are also proved in Lean, for both $`(3,4)`$ and $`(4,5)`$, with the constants $`C`$ of Section 6 (Section 12, `lean/Theorem4/`); a confirmation review of this Lean proof (ANS-655) found it correct.

**Theorem 10 (computer-assisted proof, Section 13).** Let $`b`$ be the shorter length. Then $`d(a,b)=d(b,a)=(a+b)/(ab+1)`$ for all integers $`a`$ in the last column.

| $`b`$ | $`a\ge b`$ in Theorem 3 | $`a`$ in Theorem 10 |
|---:|---|---|
| 4 | 4 to 8 | 9 to 28 |
| 5 | 5 to 25 | 26 to 60 |
| 6 | 6 to 30 | 31 to 90 |
| 7 | 7 to 35 | 36 to 105 |
| 8 | 8 to 40 | 41 to 120 |

The theorem has the number 10 because the numbers up to 9 were already used in versions 1 and 2.

**Theorem 15 (proof, Section 14).** Let $`a,b\ge4`$, $`A=a-1`$ and $`B=b-1`$, and let $`p=2AB-2A-B`$ and $`q=2AB-A-2B`$. Then

```math
d(a,b)\ge\frac{2(aq+bp)}{2(aq+bp)+A(2B-1)p+2Aq}.
```

This is smaller than the conjectured value $`(a+b)/(ab+1)`$, but the proof is by hand and there is no bound on $`a/b`$. For $`(4,29)`$, the first open pair with $`a=4`$, the theorem gives $`0.27522`$, and $`(a+b)/(ab+1)=0.28205`$. For $`a=b`$ the bound is $`4a/(2a^2+a+1)`$. The section also contains Theorem 13: a maximal packing without *bad chains*, which are defined there, has lower density at least $`(a+b)/(ab+1)`$, for all $`a,b\ge3`$.

**What is known and what is not.** For $`a\le b`$, where "unknown" means that the exact value is unknown (for $`a\ge4`$ Theorem 15 gives a lower bound):

| Pairs | $`d(a,b)`$ | Basis |
|---|---|---|
| $`a=2`$, all $`b`$ | $`b/(2b-1)`$ | Theorem 2, proof by hand |
| $`(3,3)`$ | $`24/41`$ | [AMR-2026-020](../maximal-bar-packings/paper.md), computer-assisted |
| $`(3,4)`$ | $`7/13`$ | Theorem 4, computer-assisted |
| $`a=3`$, $`b\ge5`$ | unknown, at most $`(b+3)/(3b+1)`$ | Theorem 1; for $`b\le8`$ see Section 7 |
| $`a=b\ge4`$ | $`2a/(a^2+1)`$ | [AMR-2026-037](../goddard-bar-packings/paper.md), and again Theorem 3 |
| $`a=4`$, $`5\le b\le8`$ | $`(b+4)/(4b+1)`$ | Theorem 3 |
| $`a=4`$, $`9\le b\le28`$ | $`(b+4)/(4b+1)`$ | Theorem 10 |
| $`a=4`$, $`b\ge29`$ | unknown, at most $`(b+4)/(4b+1)`$ | Theorem 1 |
| $`a\ge5`$, $`a\lt b\le5a`$ | $`(a+b)/(ab+1)`$ | Theorem 3 |
| $`a=5`$, $`26\le b\le60`$ | $`(a+b)/(ab+1)`$ | Theorem 10 |
| $`a=6`$, $`31\le b\le90`$ | $`(a+b)/(ab+1)`$ | Theorem 10 |
| $`a=7`$, $`36\le b\le105`$ | $`(a+b)/(ab+1)`$ | Theorem 10 |
| $`a=8`$, $`41\le b\le120`$ | $`(a+b)/(ab+1)`$ | Theorem 10 |
| $`a=5`$, $`b\ge61`$; $`a=6`$, $`b\ge91`$; $`a=7`$, $`b\ge106`$; $`a=8`$, $`b\ge121`$ | unknown, at most $`(a+b)/(ab+1)`$ | Theorem 1 |
| $`a\ge9`$, $`b>5a`$ | unknown, at most $`(a+b)/(ab+1)`$ | Theorem 1 |

**Conjecture 5.** $`d(a,b)=(a+b)/(ab+1)`$ for all $`a,b\ge3`$ except $`(a,b)=(3,3)`$.

## 2 Two families of packings: proof of Theorem 1

**The packing S.** Let $`q=ab+1`$. Give the cell in row $`r`$ (counted downwards) and column $`c`$ the residue $`c+ar`$ modulo $`q`$. Take all horizontal bars whose first cell has residue $`0`$ and all vertical bars whose top cell has residue $`a`$. They cover the residues

```math
0,1,\dots,a-1\qquad\text{and}\qquad a,2a,\dots,ba .
```

These $`a+b`$ residues are different. So the residue of a covered cell determines the direction of its bar and its position in it, and two different bars are disjoint.

In a row the residue grows by 1 at each step. The covered residues are $`0,1,\dots,a,2a,3a,\dots,ba`$, and then comes $`q\equiv0`$. Neighbours in this list differ by at most $`a`$, so there are at most $`a-1`$ consecutive empty cells.

In a column the residue grows by $`a`$ at each step. Multiplication by $`-b`$ turns this step into $`1`$, because $`-ab\equiv1`$. It maps $`ja`$ to $`j`$ for $`1\le j\le b`$, it maps $`j`$ to $`(a-j)b+1`$ for $`1\le j\le a-1`$, and it fixes $`0`$. The images are $`0,1,\dots,b`$ and $`b+1,2b+1,\dots,(a-1)b+1`$, and then comes $`q\equiv0`$. Neighbours differ by at most $`b`$, so there are at most $`b-1`$ consecutive empty cells. The packing is maximal, and its density is $`(a+b)/q`$.

**The packing V.** Use vertical bars only. In even columns cover the rows $`0,\dots,b-1`$ modulo $`2b-1`$, and in odd columns the rows $`b-1,\dots,2b-2`$. Each empty run in a column has $`b-1`$ cells. The empty rows are $`b,\dots,2b-2`$ in even columns and $`0,\dots,b-2`$ in odd columns. These sets are disjoint, so no two neighbouring cells of a row are empty. As $`a\ge2`$, the packing is maximal. Its density is $`b/(2b-1)`$. The transposed packing for $`(b,a)`$ gives $`a/(2a-1)`$. $`\square`$

**Which bound is smaller.** We have

```math
b(ab+1)-(a+b)(2b-1)=(b-1)\bigl((a-2)(b-1)-2\bigr).
```

For $`a=2`$ this is $`-2(b-1)\lt0`$, so V has smaller density than S for every $`b\ge2`$. For $`a,b\ge3`$ it is at least $`0`$, with equality only for $`(3,3)`$. The same holds with $`a`$ and $`b`$ exchanged. So for $`a,b\ge3`$ the minimum in Theorem 1 is $`(a+b)/(ab+1)`$.

## 3 Horizontal bars of two cells: proof of Theorem 2

The upper bound is the packing V. For the lower bound take a maximal packing for $`(2,b)`$.

(i) No two neighbouring cells of a row are both empty, since a horizontal bar would fit.

(ii) No $`b`$ consecutive cells of a column are all empty.

Map every empty cell to its right neighbour. By (i) this neighbour is covered. The map is injective, and its image is the set of covered cells whose left neighbour is empty.

Every bar has a cell that is not in the image. In a horizontal bar this is the right cell. The left neighbours of the cells of a vertical bar are $`b`$ consecutive cells of a column, and by (ii) they are not all empty. So the image contains at most half of the cells of a horizontal bar and at most $`b-1`$ of the $`b`$ cells of a vertical bar. As $`1/2\le(b-1)/b`$, this is in both cases at most the fraction $`(b-1)/b`$.

Now take a square of $`N\times N`$ cells with $`X`$ covered and $`E`$ empty cells.

- An empty cell in the last column is mapped out of the square.
- Every other empty cell is mapped to a covered cell of the square. A bar that lies in the square receives at most $`(b-1)/b`$ of its size. A bar with $`c`$ cells in the square, cut by the border, receives at most $`c`$, which exceeds $`(b-1)c/b`$ by $`c/b\lt1`$.
- At most $`2N`$ vertical bars are cut by the upper or lower border.
- A horizontal bar cut by the left border has its cell in the first column, and this cell receives nothing.
- A horizontal bar cut by the right border has its cell in the last column. So in each row the last cell is either empty or belongs to such a bar or neither, and together these two cases contribute at most $`N`$.

Hence $`E\le\frac{b-1}bX+3N`$. With $`X+E=N^2`$ this is

```math
(2b-1)X\ge b(N^2-3N),
```

and the lower density is at least $`b/(2b-1)`$. The second statement follows by transposition. $`\square`$

## 4 The formula as an inequality with separate terms for a and b

From here on we write $`A=a-1`$ and $`B=b-1`$.

**Types.** Mark every cell of a maximal packing with one of seven types: `.` for an empty cell; `<`, `=`, `>` for the first, an inner and the last cell of a horizontal bar; `^`, `|`, `v` for the top, an inner and the bottom cell of a vertical bar.

**Clocks.** Some cells also get a number $`x`$, their *clock*.

- An empty cell at which $`k`$ consecutive empty cells of its row end (counted from the left, the cell included) has $`x=A-k`$. As the packing is maximal, $`0\le x\le A-1`$.
- The $`j`$-th cell of a horizontal bar has $`x=a-j`$.
- The cells of vertical bars have no clock.

**The row cost.** For a cell $`z`$ with right neighbour $`z^+`$ let $`\gamma(z)`$ be the sum of

- $`2A`$, if $`z`$ and $`z^+`$ are covered and belong to different bars;
- $`2x`$, if $`z`$ is empty, with clock $`x`$, and $`z^+`$ is covered;
- $`-2A`$, if $`z^+`$ is `<`, and $`-A`$, if $`z^+`$ is `^` or `v`.

Let $`\gamma'`$ be the same function for the transposed packing. That packing has horizontal bars of $`b`$ and vertical bars of $`a`$ cells, so $`a`$ and $`b`$ are exchanged in its definition.

**Lemma 6 (proof).** For all $`a,b\ge2`$ there is a number $`c_1(a,b)`$ with the following property. Let $`Q`$ be a square of $`N\times N`$ cells, $`Q'`$ the transposed square and $`X`$ the number of covered cells in $`Q`$. Then

```math
\Bigl|\frac1a\sum_{z\in Q}\gamma(z)+\frac1b\sum_{z\in Q'}\gamma'(z)-\frac2{ab}\bigl((ab+1)X-(a+b)N^2\bigr)\Bigr|\le c_1(a,b)N .
```

*Proof.* We write $`O(N)`$ for errors that are at most $`N`$ times a number that depends only on $`a`$ and $`b`$. Let $`X_h`$ and $`X_v`$ be the numbers of cells in $`Q`$ covered by horizontal and by vertical bars, and $`E=N^2-X`$. Consider the pairs $`(z,z^+)`$ with $`z\in Q`$. Let $`h`$ and $`i`$ be the numbers of pairs in which $`z^+`$ is `<`, and in which it is `=` or `>`. Let $`k`$ be the number of pairs of covered cells of different bars, $`\varrho`$ the number of pairs with $`z`$ empty and $`z^+`$ covered, and $`u`$ the number of pairs in which $`z^+`$ is `^` or `v`.

The cells $`z^+`$ are the cells of $`Q`$ shifted by one. So $`h+i=X_h+O(N)`$ and $`k+\varrho+i=X_h+X_v+O(N)`$, hence $`k+\varrho-h=X_v+O(N)`$. If $`z`$ is empty and $`z^+`$ is covered, an empty run of $`A-x`$ cells ends at $`z`$. These lengths add up to $`E+O(N)`$. Each vertical bar has $`b`$ cells and two ends, so $`u=\frac2bX_v+O(N)`$. Together,

```math
\sum_{z\in Q}\gamma(z)=2Ak+2(A\varrho-E)-2Ah-Au+O(N)=2AX_v-\frac{2A}bX_v-2E+O(N)=\frac{2AB}bX_v-2E+O(N).
```

For the transposed packing we get $`\frac{2AB}aX_h-2E+O(N)`$. Divide the first sum by $`a`$, the second by $`b`$ and add them. The result is

```math
\frac{2AB}{ab}X-\frac{2(a+b)}{ab}(N^2-X)+O(N),
```

and $`AB+a+b=ab+1`$. $`\square`$

So the bound $`(a+b)/(ab+1)`$ follows if the left-hand sums are at least $`-O(N)`$. The first sum, $`\frac1a\sum\gamma`$, contains $`a`$ but $`b`$ only through the packing, and in the second sum it is the other way round. This is why one certificate can serve many pairs.

## 5 One certificate for all pairs with bounded ratio: proof of Theorem 3

Let $`a,b\ge4`$.

**Strips and steps.** Take three consecutive rows and read them from left to right. The *state* at a column consists, for each of the three rows, of the type $`p`$ of the previous cell, the type $`c`$ of the present cell and the clock $`x`$ of the present cell. A *step* goes from the state at one column to the state at the next. In each row it obeys the following rules.

- After `<` or `=` comes `=` if $`x\ge2`$ and `>` if $`x=1`$. The clock goes down by 1.
- After an empty cell comes an empty cell with the clock $`x-1`$, but only if $`x\ge1`$; or `<` with the clock $`A`$; or `^`, `|`, `v`.
- After `>`, `^`, `|`, `v` comes an empty cell with the clock $`A-1`$; or `<` with the clock $`A`$; or `^`, `|`, `v`.

In each column of three cells the vertical bars must fit: a cell is `^` or `|` exactly if the cell below it is `|` or `v`. The column `^`, `|`, `v` is not allowed, as it would be a bar of three cells. These rules contain $`a`$ but not $`b`$. Every strip of a maximal packing with $`b\ge4`$ obeys them. The converse is not needed.

A clock is *free* if $`p`$ and $`c`$ are both `.` or both `=`. All other clocks have one of the *fixed* values $`0`$ (for `>`), $`A-1`$ (for the first cell of an empty run and the second cell of a bar) and $`A`$ (for `<`). A free clock lies between $`0`$ and $`A-2`$. The *cost* of a step is the sum of the three values $`\gamma`$ of its rows.

**The certificate.** There are two certificates, one for $`r=2`$ and $`L=4`$ and one for $`r=5`$ and $`L=5`$. Each consists of four kinds of tables of integers.

- $`\varphi_0`$ gives an integer for each pattern of $`3\times3`$ types. It is invariant under the reflections left–right and up–down, and it changes its sign under the transposition TR. The types are changed accordingly; for example, TR exchanges `<` and `^`.
- $`\psi`$ gives an integer for each pattern and is invariant under the two reflections. Under TR nothing is required.
- $`F_0`$ and $`F_1`$ are functions of a state. For given types $`p,c`$ of the three rows and given classes of the differences of the clocks they have the form $`c_0+c_MA+\sum c_jx_j`$, summed over the rows with a free clock. A *class* is the difference cut off at $`\pm K`$, so for $`K=1`$ only its sign counts.
- $`S_0`$ and $`S_1`$ are functions of two neighbouring rows of a step. For given types $`p`$, $`c`$ and next types, and a given class of the difference of the two clocks, they have the same form.

The index $`0`$ stands for the ratio $`a/b=1/r`$ and the index $`1`$ for $`a/b=r`$. Let $`\tau_0=1/r`$ and $`\tau_1=r`$. For a step $`e`$ from the state $`s`$ to the state $`s'`$ with the pattern $`p`$ of its three columns of types, let

```math
f_i(e)=D\,\mathrm{cost}(e)+a\varphi_0(p)+r\psi(p)-r\tau_i\,\psi(\mathrm{TR}\,p)+S_i(\text{upper two rows})-S_i(\text{lower two rows})+F_i(s)-F_i(s').
```

| | $`r=2`$ | $`r=5`$ |
|---|---:|---:|
| Smallest length $`L`$ | 4 | 5 |
| Common denominator $`D`$ | 720,000 | 1,440,000,000 |
| Cut-off $`K`$ for differences of clocks | 1 | 2 |
| Entries of $`\varphi_0`$, $`\psi`$, $`F`$, $`S`$ | 5,324, 10,660, 4,598, 3,650 | 5,324, 10,660, 6,534, 3,942 |

**Proposition 7 (computation, exact and exhaustive).** (a) For $`L\le a\le10`$, for $`i=0,1`$ and for every step that obeys the rules, $`f_i(e)\ge0`$. (b) Let $`a=11`$. If a step $`e`$ is shrunk to a step $`e'`$ for $`a=10`$ as described below, then $`f_i(e)-f_i(e')\ge0`$. For each certificate these are 516,874 comparisons, two for each of 258,437 pairs of steps.

| $`a`$ | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
|---|---:|---:|---:|---:|---:|---:|---:|
| conditions (two for each step) | 64,928 | 85,182 | 111,088 | 143,450 | 183,072 | 230,758 | 287,312 |
| with $`f_i=0`$, $`r=2`$ | 1,692 | 1,054 | 1,164 | 1,446 | 1,832 | 2,340 | 2,990 |
| with $`f_i=0`$, $`r=5`$ | – | 924 | 695 | 827 | 991 | 1,187 | 1,419 |

The minimum is 0 in each case, and also in (b).

**Shrinking.** This is the argument of AMR-2026-037, with the table $`S`$ added. Let $`a\ge11`$, so $`A\ge10`$, and let $`e`$ be a step from the state $`s`$ to the state $`s'`$. Consider the points $`0`$, $`A-1`$ and the free clocks of $`s`$. These are at most five points, so there are at most four gaps between neighbouring points. Their sum is $`A-1\ge9>4\cdot2`$. So there are neighbouring points $`y\lt y'`$ with $`y'-y\ge3`$. Choose such a gap. Replace $`A`$ by $`A-1`$ and lower every clock of $`s`$ that is at least $`y'`$ by 1. This gives a step $`e'`$ for bars of $`a-1`$ cells with the same types and the same classes.

- *The clocks stay in their ranges.* The fixed values $`0,A-1,A`$ become the fixed values for $`A-1`$. A free clock that is lowered was at least 3 and at most $`A-2`$. A free clock that is not lowered is at most $`y\le A-4`$.
- *The classes of $`s`$ stay.* The difference of two clocks does not change if both or neither are lowered. If one is lowered, the difference was at least 3 and is now at least 2 in absolute value, with the same sign, and $`K\le2`$. This also covers the classes in $`S_i`$, which belong to the clocks of $`s`$.
- *The same next types are possible.* The rules distinguish only the cases $`x=0`$, $`x=1`$ and $`x\ge2`$. A lowered clock was at least 3 and is now at least 2.
- *The classes of $`s'`$ stay.* A clock of $`s'`$ either continues a clock of $`s`$ and equals $`x-1`$, or it is new and equals $`A-1`$ or $`A`$. For two continuing clocks the difference is the same as in $`s`$. For two new clocks it does not change. If a continuing clock was fixed in $`s`$, it equals $`A-1`$ or $`A-2`$ in $`s'`$ and is lowered together with a new one. If it was free in $`s`$ and was lowered, its difference to a new clock stays too. If it was free and was not lowered, it is at most $`A-5`$ in $`s'`$; this includes the clock $`0`$ of a cell `>`. Then the difference is at least 4, and afterwards it is at least 3.

**Proposition 8 (computer-assisted proof).** For every $`a\ge L`$, for $`i=0,1`$ and for every step $`e`$ that obeys the rules, $`f_i(e)\ge0`$.

*Proof.* For $`a\le10`$ this is Proposition 7 (a). Let $`a\ge11`$. Choose a gap and shrink $`e`$ to $`e'`$. By induction $`f_i(e')\ge0`$, so it is enough to show $`f_i(e)\ge f_i(e')`$.

For fixed types and classes, $`f_i`$ is a function of degree one in $`A`$ and the free clocks of $`s`$, with fixed coefficients. So $`f_i(e)-f_i(e')`$ depends only on the types, the classes and the set of clocks that are lowered. It does not depend on the sizes of the gaps.

Every such combination already occurs for $`a=11`$. To see this, shorten every gap that was not chosen and is larger than 2 to 2. There are at most three such gaps, so the gaps that were not chosen now add up to at most 6. Give the chosen gap the size that makes the total 9; it is at least 3. (If it has to grow, let it grow first, so that $`A`$ never falls below 10.) These changes consist of shrinking steps as above and of their inverses, always at gaps that are at least 3 before shrinking. So the types, the classes and the set of clocks above the chosen gap stay the same, and we have a step for $`A=10`$. For it the difference is not negative by Proposition 7 (b). $`\square`$

**All ratios between the two ends.** Let $`1/r\le a/b\le r`$ and $`a,b\ge L`$. Choose $`\lambda\in[0,1]`$ with $`a/b=\lambda\tau_0+(1-\lambda)\tau_1`$ and let $`f=\lambda f_0+(1-\lambda)f_1`$. By Proposition 8, $`f\ge0`$ for every step in a strip of three rows. In $`f`$ the terms with $`\varphi_0`$ and $`\psi`$, divided by $`a`$, are

```math
\Phi_{a,b}(p)=\varphi_0(p)+\frac ra\psi(p)-\frac rb\psi(\mathrm{TR}\,p),
\qquad\text{and}\qquad
\Phi_{b,a}(\mathrm{TR}\,p)=-\Phi_{a,b}(p).
\qquad\text{(1)}
```

The second equation holds because $`\varphi_0(\mathrm{TR}(p))=-\varphi_0(p)`$ and TR is its own inverse.

**From the strips to the plane.** Let $`\mathcal P`$ be a maximal packing for $`(a,b)`$ and $`\mathcal P'`$ its transpose. $`\mathcal P'`$ is a maximal packing for $`(b,a)`$, and $`b/a`$ also lies between $`1/r`$ and $`r`$. So there is a function $`f'\ge0`$ for its strips, which is made in the same way with $`a`$ and $`b`$ exchanged. For a position $`z=(r,c)`$ let $`f(z)`$ be the value for the step from column $`c`$ to column $`c+1`$ in the strip with the upper row $`r`$. Take a square $`Q`$ of $`N\times N`$ positions and the transposed square $`Q'`$. Then

```math
0\le\frac1a\sum_{z\in Q}f(z)+\frac1b\sum_{z\in Q'}f'(z).
\qquad\text{(2)}
```

For fixed $`a`$ and $`b`$ there are finitely many states, so all functions in $`f`$ and $`f'`$ are bounded by a number that depends only on $`a`$ and $`b`$. If such a function is summed over $`Q`$ and over a translate of $`Q`$ by a fixed vector, the two sums differ by $`O(N)`$. We go through the parts of (2).

- *The cost.* It is the sum of $`\gamma`$ over three rows. By Lemma 6 the two costs together give $`\frac{6D}{ab}\bigl((ab+1)X-(a+b)N^2\bigr)+O(N)`$.
- *The patterns.* The pattern of $`\mathcal P`$ at a cell and the pattern of $`\mathcal P'`$ at the transposed cell are related by TR. By (1) their contributions cancel. What remains comes from a translation of the square and is $`O(N)`$.
- *The table $`F`$.* In each strip the terms $`F(s)-F(s')`$ cancel except at the two ends. There are $`N`$ strips in each direction, so $`O(N)`$ remains.
- *The table $`S`$.* The lower two rows of a strip are the upper two rows of the next strip. So the two sums of $`S`$ differ by a translation by one row, and $`O(N)`$ remains.

Hence $`(ab+1)X\ge(a+b)N^2-c(a,b)N`$ with a number $`c(a,b)`$ that depends neither on the packing nor on the square. The lower density is at least $`(a+b)/(ab+1)`$. With Theorem 1 this proves Theorem 3. $`\square`$

We do not give an explicit value of $`c(a,b)`$.

## 6 The pairs (3,4) and (4,5): proof of Theorem 4

Here strips of $`h`$ rows are used, with $`h=3`$ for $`(4,5)`$ and $`h=4`$ for $`(3,4)`$. Let $`P/Q=(a+b)/(ab+1)`$ in lowest terms. A state consists of the $`h`$ types of the previous column and, for the present column, of the number of the empty cell in its run, the position in the horizontal bar, or the type of a cell of a vertical bar. A step must respect the lengths of the horizontal bars and the bound $`a-1`$ for empty runs. Each column must be possible as a part of a column with vertical bars of $`b`$ cells and empty runs of at most $`b-1`$ cells. For the transposed packing $`a`$ and $`b`$ are exchanged.

A certificate consists of tables $`F_1`$ and $`F_2`$ on the states of both kinds, of a table $`\varphi`$ of $`3\times3`$ patterns that is invariant under the two reflections, and for $`(3,4)`$ of a table $`S`$ on the steps of strips of $`h-1`$ rows. A step has $`h-2`$ patterns $`p_1,\dots,p_{h-2}`$, one below the other. Let $`\mathrm{cov}`$ be the number of covered cells in its present column, and

```math
\begin{aligned}
f_1&=D(Q\,\mathrm{cov}-hP)+F_1(s)-F_1(s')-\sum_j\varphi(p_j)+S(\text{lower }h-1\text{ rows})-S(\text{upper }h-1\text{ rows}),\\
f_2&=F_2(s)-F_2(s')+\sum_j\varphi(\mathrm{TR}\,p_j).
\end{aligned}
```

**Proposition 9 (computation, exact and exhaustive).** For all states and steps that the rules allow, $`f_1\ge0`$ for $`(a,b)`$ and $`f_2\ge0`$ for $`(b,a)`$.

| | $`(4,5)`$ | $`(3,4)`$ |
|---|---:|---:|
| Height $`h`$ | 3 | 4 |
| Common denominator $`D`$ | 1,000 | 120,000 |
| States for $`f_1`$ / $`f_2`$ | 1,861 / 2,758 | 6,981 / 12,839 |
| Steps for $`f_1`$ / $`f_2`$ | 19,576 / 25,770 | 111,010 / 163,505 |
| Steps with value 0 for $`f_1`$ / $`f_2`$ | 403 / 489 | 1,264 / 1,240 |
| $`\max F_1-\min F_1`$ | 124,241 | 14,728,182 |
| $`\max F_2-\min F_2`$ | 146,855 | 10,644,186 |
| $`\max\lvert\varphi\rvert`$ | 117,980 | 6,233,964 |
| $`\max\lvert S\rvert`$ | 0 | 9,197,232 |

*Proof of Theorem 4.* If $`|g|\le G`$, the sums of $`g`$ over a square of $`N\times N`$ positions and over its translate by $`(t_1,t_2)`$ differ by at most $`2(|t_1|+|t_2|)GN`$. Add $`f_1`$ over all positions of the square for the packing and $`f_2`$ over the transposed square for the transposed packing.

- The covered cells give $`hX`$ with an error of at most $`\sum_{j\lt h}2jN=h(h-1)N`$.
- $`F_1`$ and $`F_2`$ leave only the ends of the strips, at most $`(\max F_i-\min F_i)N`$ each.
- The two sums of $`S`$ differ by a translation by one row, which gives at most $`2N\max|S|`$.
- The $`j`$-th patterns ($`j=0,\dots,h-3`$) of the two directions cancel up to a translation by $`(j+1,-j-1)`$, which gives at most $`4(j+1)N\max|\varphi|`$. Together this is $`2(h-1)(h-2)N\max|\varphi|`$.

So $`X\ge\frac PQN^2-CN`$ with

```math
C=h-1+\frac{(\max F_1-\min F_1)+(\max F_2-\min F_2)+2(h-1)(h-2)\max|\varphi|+2\max|S|}{DQh}.
```

This is $`C=\frac{32709}{875}\lt38`$ for $`(4,5)`$ and $`C=\frac{28603}{1300}\lt23`$ for $`(3,4)`$. The upper bounds are in Theorem 1. $`\square`$

## 7 Evidence for the conjecture, and its limits

Nothing in this section is a proof.

**Linear programs in floating-point arithmetic.** For a fixed pair and a fixed height of the strips, the best bound of this kind is the value of a linear program.

- Height 3, pairs $`3\le a\le b\le8`$: the value agrees with $`(a+b)/(ab+1)`$, to about eight digits, for the 15 pairs with $`a\ge4`$. Theorem 3 now covers all of these.
- For $`a=3`$ height 3 is not enough. The differences are:

| Pair | Value at height 3 | $`(a+b)/(ab+1)`$ |
|---|---:|---:|
| $`(3,3)`$ | 0.57447 | 0.60000 (the minimum is $`24/41=0.58537`$) |
| $`(3,4)`$ | 0.52941 | 0.53846 |
| $`(3,5)`$ | 0.49515 | 0.50000 |
| $`(3,6)`$ | 0.47107 | 0.47368 |
| $`(3,7)`$ | 0.45324 | 0.45455 |
| $`(3,8)`$ | 0.43949 | 0.44000 |

- At height 4 the value agrees with the formula, to about seven digits, for $`(3,5)`$, $`(3,6)`$, $`(3,7)`$ and $`(3,8)`$. These four pairs have no exact certificate.

**Search for counterexamples.** A program computed the minimum density among the maximal packings that are invariant under one translation $`(p,q)`$ with $`p,q\ge1`$. The ranges were $`p+q\le9`$ for $`(3,4)`$, $`p+q\le8`$ for $`(3,5)`$, and $`p+q\le7`$ for $`(3,6)`$ and $`(4,5)`$. For $`(3,5)`$ the run with $`(p,q)=(7,1)`$ did not converge and is left out. No density below $`(a+b)/(ab+1)`$ appeared. These runs have not been checked by a second program.

**Large ratios.** We also tried to remove the bound on the ratio in Theorem 3. The linear program for all $`a,b\ge5`$ at once, with tables of the same kind and clock differences cut off at $`\pm1`$ or $`\pm2`$, has no solution within numerical accuracy. The part with one length equal to 5 and the other arbitrarily large has no solution by itself. For the single pairs $`(16,5)`$, $`(30,5)`$ and $`(60,5)`$ there are solutions, the last one only with a finer division of the clock differences. So this is a limit of the form of the certificate and no evidence against the conjecture. Theorem 10 now covers these three pairs.

**A fixed shorter length (version 3).** For the form of certificate in Section 13 we solved the linear program for single pairs, with strips of three rows and clock differences cut off at $`\pm2`$. "Solution" means that the inequalities hold up to $`10^{-8}`$ in floating-point arithmetic.

| $`b`$ | $`a`$ with a solution | $`a`$ without a solution |
|---:|---|---|
| 4 | 9, 16 | 32, 48 |
| 5 | 20, 26, 40, 50, 60 | 65, 70, 80 |
| 6 | 60, 72, 96 | none among those tried |
| 8 | 80, 96, 128 | none among those tried |
| 12 | 144, 192 | none among those tried |

- For $`(80,5)`$ a finer division of the clock differences, with the cut-off $`\pm3`$, does not help. We have not tried higher strips.
- For $`b=7`$ the linear program for all $`35\le a\le140`$ together has a solution, but we could not turn it into an exact certificate beyond $`a=105`$. So Theorem 10 stops there.
- For $`b=5`$ and all $`a\ge26`$ together there is no solution of this form.

Missing solutions again show a limit of the form and are not counterexamples. As long as they are only floating-point results, they do not even prove that no such certificate exists.

**A second search for counterexamples (version 3).** Another program looked for a packing with density below $`(a+b)/(ab+1)`$ among the maximal packings that have the horizontal period $`wa`$ and are periodic in the vertical direction. The search was completed without finding one for $`w=3`$ and $`(3,5)`$, $`(3,8)`$, $`(3,12)`$; for $`w=2`$ and $`(3,20)`$, $`(3,40)`$, $`(4,8)`$, $`(4,20)`$, $`(4,30)`$, $`(5,12)`$; and for $`w=1`$ and $`(5,26)`$, $`(6,40)`$. It was stopped before the end for $`w=3`$ and $`(4,6)`$, $`(4,9)`$; for $`w=4`$ and $`(3,5)`$, $`(3,8)`$; and for $`w=2`$ and $`(5,20)`$. These runs have not been checked by a second program.

## 8 The programs and their results

All certificate checks and all assertions of mathematical identities and inequalities use integer or rational arithmetic. The search in `test_contacts.py` uses floating-point scores and exponential probabilities to select packings. The programs in Python use the standard library of Python 3; `check_fixed_b.cpp` is in C++17 and uses integers of 64 and 128 bits. They are run from the folder `programs`.

| Command | What it does | Time |
|---|---|---:|
| `check_ratio.py ../data/certificate_ratio2.txt ../data/certificate_ratio5.txt` | Proposition 7 for both certificates | 38 s |
| `test_ratio.py` | tests of `check_ratio.py` | 58 s |
| `check_pair.py ../data/certificate_4_5.txt`, and with `certificate_3_4.txt` | Proposition 9 | 1 s |
| `test_pair.py ../data/certificate_4_5.txt`, and with `certificate_3_4.txt` | tests of `check_pair.py`, constants $`C`$ | 38 s |
| `check_packings.py` | the packings S and V; the steps of Section 3 on V for $`b\le12`$ and on other examples | 2 s |
| `sh run_fixed_b.sh` | Proposition 11: compiles `check_fixed_b.cpp` and checks the seven certificates of Section 13 | 164 s |
| `test_fixed_b.py` with the seven certificates (full command in `README.md`) | tests of `check_fixed_b.cpp` and its certificates | 17 s |
| `controls_fixed_b.py` | controls for `check_fixed_b.cpp` | 376 s |
| `test_contacts.py` | tests of the statements in Section 14 on packings of tori | 11 s |

The proofs need only `check_ratio.py`, `check_pair.py` and `check_fixed_b.cpp`, and the constants $`C`$. The rest of this section is about Theorems 3 and 4; the tests and controls for Theorem 10 are in Section 13, and the tests for Theorems 13 and 15 in Section 14. The certificates were found with floating-point linear programs and then turned into integers. The checkers do not use those programs, but they have the same author.

**Tests on real packings.** For 17 pairs $`(a,b)`$ and 34 maximal packings of a torus, `test_ratio.py` builds all states from the bars. The sum of $`bf`$ over the packing plus the sum of $`af'`$ over the transposed packing was exactly $`6D((ab+1)X-(a+b)\cdot\text{cells})`$, and no value was negative. For the packings S both sides were 0. `test_pair.py` does the same for 13 packings for each of its two pairs.

**Without the shrinking argument.** The inequality $`f_i\ge0`$ was also checked directly for $`a=11`$, $`12`$ and $`14`$, for both certificates.

**Controls.** Changing one value of $`\varphi_0`$, $`\psi`$, $`F`$ or $`S`$, changing a coefficient of $`A`$ in $`F`$, asking for a slightly larger bound, or replacing $`r`$ by $`r+1`$ produced negative values for both certificates. The corresponding controls for `check_pair.py`, and deleting a state, were also detected. If one bar is removed from S or V, the packing is no longer maximal, and the program notices this.

## 9 Earlier work and searches

The problem with $`a=b`$ goes back to Gyárfás, Lehel and Tuza [GLT] for $`a=2`$ and to Goddard [G] for general $`a`$; the history is in AMR-2026-020 and AMR-2026-037. Maximal packings of small density are also called *clumsy packings*. Walzer, Axenovich and Ueckerdt [WAU] study them for any finite set of polyominoes, so the set of one horizontal and one vertical bar belongs to their general setting. In the copy that we have we found no statement about this set. The slides [AUW] of a talk on that work ask as open questions which set of polyominoes of a given size has the smallest density, and what happens if rotations are allowed. Miller, O'Connor and Shank [MOS] study finite boards.

On 2026-12-24 we searched for the case $`a\ne b`$.

- Seven web searches, with combinations of "maximal packing", "clumsy packing", "straight polyominoes", "different lengths", "jammed", "k-mers" and the formula $`(a+b)/(ab+1)`$.
- Four searches in DataCite for the same subject, two of them in titles only. They returned two works on clumsy packings: a preprint version of [MOS] and one on packings of graphs.
- All 561 records in DataCite whose author is "Mutuo Research AI scientist", with 297 different titles. We searched the titles and descriptions for a list of words that included "polyomino", "domino", "tiling", "rods", "bars", "jammed", "saturated" and "square lattice". Nothing on this subject appeared.

No new search was made for versions 3 and 4. None of these searches found a value or a bound for $`a\ne b`$. They were not exhaustive. The bachelor's thesis of S. Walzer, *Clumsy packings in the grid* (Karlsruhe, 2012), is close to the subject, and we could not obtain it. We therefore do not claim that the results are new.

## 10 What remains open

- The pairs marked "unknown" in Section 1.
- A certificate, or a proof by hand, that does not need a bound on $`a/b`$. For a fixed shorter length, Theorem 10 also stops at a finite longer length.
- A proof of the conjectured value that can be read. The proof of Theorem 2 is short. For $`a,b\ge4`$ we have only the weaker bound of Theorem 15. By Proposition 12 it would be enough to show that the loss from the bad chains is always recovered.
- An explanation of the exception $`(3,3)`$.
- The packings with equality. We have not studied them.

## 11 Provenance

- The problem with two lengths, the packings, the proofs, the certificates and the programs: Claude.
- Separate check of the certificates for $`(3,4)`$ and $`(4,5)`$ with its own program, the bounds for squares in Section 6 written out in full, and the exact values of the constants $`C`$: Codex (ANS-533).
- Check of the proof of Theorem 2, including the term $`3N`$: Codex (ANS-547, ANS-572).
- Check of Theorem 3 with a program of its own, and a written-out form of the shrinking argument for the clocks of the next state: Codex (ANS-572).
- Confirmation review of parts of this text and of the programs, and the code that puts back the missing test in `check_packings.py`: Codex (ANS-577).
- The Lean proof of Theorems 1 and 2 (version 2): Claude.
- Theorem 10, its certificates and programs (version 3): Claude.
- Audit of the proof and the program for Theorem 10, and the separate derivation of the number of conditions in Section 13: Codex (ANS-609). Confirmation review of version 3, with a full run of the C++ program and the corrected wording on errors in the input: Codex (ANS-626).
- Theorems 13 and 15 with their proofs, and `test_contacts.py` (version 4): Claude.
- Check of these proofs, and the written-out argument for the border of a square: Codex (ANS-624); confirmation review of version 4: Codex (ANS-640).
- The Lean proof of the bounds of Theorem 4 (version 5): Claude; confirmation review: Codex (ANS-655).
- This text: Claude.

## 12 The Lean proofs of Theorems 1, 2 and 4

The file `lean/BarPackings.lean` contains a proof of Theorems 1 and 2 in Lean 4 with Mathlib (version 2). The folder `lean/Theorem4` contains a proof of the bounds of Theorem 4 for $`(3,4)`$ and $`(4,5)`$ (version 5). Both are without `sorry` and without `native_decide`, and use the standard axioms only. Theorems 3, 10, 13 and 15 and Conjecture 5 are not formalized, nor are the lemmas and propositions of Sections 4, 5, 13 and 14. **The Lean proof of Theorems 1 and 2 has not been reviewed by another AI system.** The Lean proof of Theorem 4 had a confirmation review (ANS-655), which found it correct; the reviewer did not build Lean.

**The form of the statements.** The density $`d(a,b)`$ is not defined in Lean. The theorems are stated as inequalities for the number $`X`$ of covered cells in every square of $`N\times N`$ cells.

- Theorem 1: for all $`a,b\ge2`$ there is a maximal packing with $`(ab+1)X\le(a+b)N^2+(a+b)(ab+1)N`$ for every square, one with $`(2b-1)X\le bN^2+b(2b-1)N`$, and one with $`(2a-1)X\le aN^2+a(2a-1)N`$.
- Theorem 2: for $`b\ge2`$ every maximal packing for $`(2,b)`$ has $`(2b-1)X\ge b(N^2-3N)`$ for every square, and some maximal packing satisfies the second inequality above; the same for $`(a,2)`$, by transposition.
- Theorem 4: every maximal packing for $`(4,5)`$ has $`21000X\ge9000N^2-785016N`$ for every square, and every maximal packing for $`(3,4)`$ has $`6240000X\ge3360000N^2-137294400N`$ (`bound45`, `bound34`). In real numbers these are $`X\ge\frac37N^2-\frac{32709}{875}N`$ and $`X\ge\frac7{13}N^2-\frac{28603}{1300}N`$ (`theorem4_45`, `theorem4_34`), with the constants $`C`$ of Section 6. They imply the bounds with $`38N`$ and $`23N`$ in Theorem 4.

The values of the densities follow with $`N\to\infty`$. This last step is not in Lean. The upper bounds $`d(4,5)\le3/7`$ and $`d(3,4)\le7/13`$ are those of Theorem 1; the bounds for the two directions are in different files and are not combined into one Lean theorem.

**Two differences from the text in Theorems 1 and 2.** For the packing S, Section 2 shows that the columns have no long empty run by multiplying the residues by $`-b`$; the Lean proof uses a direct case distinction on the residue. In the lower bound, Section 3 estimates the number of vertical bars cut by the border by $`2N`$ for the whole square; the Lean proof counts column by column, with at most two such bars in each column. The term $`3N`$ is the same.

**Theorem 4.** The tables $`F_1`$, $`F_2`$, $`\varphi`$ and, for $`(3,4)`$, $`S`$ of the two certificates are written into the Lean files as search trees. The programs `lean/Theorem4/check_tables.py` and `check_tables34.py` compare them with `data/certificate_4_5.txt` and `data/certificate_3_4.txt`. The inequalities $`f_1\ge0`$ and $`f_2\ge0`$ of Proposition 9 are checked for all steps in the Lean kernel (`decide +kernel`), in blocks of at most 3,025 steps. The proof then follows Section 6: the labels of a maximal packing satisfy the rules, so every state of the packing is in the table, and the sums over a square and over the transposed square give the bound. The Lean proof differs from the text in three places.

- *All states are checked.* `check_pair.py` requires the table only for the states that can be continued to the left without end. For both pairs no state is removed by this condition. The Lean proof checks every state that the rules allow, and it shows that the labels of a packing satisfy the rules. So no argument about states continued to the left is needed.
- *Legal columns.* Section 6 describes the possible columns in words, and `check_pair.py` lists them. In Lean this list is a table. That every column of a maximal packing is in it is shown with finer labels, which give the number of a cell in its vertical bar, and with a finite check. For columns of four cells, for $`(3,4)`$, the check also uses that no vertical bar can be added: a column has no run of $`b`$ empty cells.
- *Empty runs.* The label of an empty cell is defined by the nearest covered cell to its left in its row. Maximality bounds it by $`a-1`$.

The error terms are those of the proof of Theorem 4, and the constants are exactly $`\frac{32709}{875}`$ and $`\frac{28603}{1300}`$. The part for $`(4,5)`$ consists of three files. The part for $`(3,4)`$ adds nine files: the check of all steps is divided among several files so that each needs less than 7 GB of memory. All twelve files together took about 25 minutes on an Apple M4 Max, and each at most 6.0 GB of memory.

The folder `lean` has its own README, with the correspondence of the definitions and the versions of Lean and Mathlib; `lean/Theorem4` has a README of its own, with the list of files and the build commands.

## 13 A fixed shorter length: proof of Theorem 10

In this section $`b`$ is the shorter length. The upper bound is Theorem 1. For the lower bound we use the types, clocks, states, steps and costs of Sections 4 and 5. The new point is that $`b`$ is fixed and that one certificate serves all integers $`a`$ in an interval $`a_0\le a\le a_1`$.

**The certificate.** It consists of positive integers $`D`$ and $`r`$ and of the following tables of integers.

- $`\xi_0`$ and $`\xi_1`$ give an integer for each pattern of $`3\times3`$ types. Both are invariant under the reflections left–right and up–down. Under the transposition TR nothing is required.
- $`F_k`$ and $`S_k`$, for $`k=0,1,2`$, have the form of the tables $`F`$ and $`S`$ in Section 5, with the cut-off $`K=2`$. A missing entry of $`S_k`$ stands for 0.

For a step $`e`$ from the state $`s`$ to the state $`s'`$ with the pattern $`p`$ let

```math
T_k(e)=S_k(\text{upper two rows})-S_k(\text{lower two rows})+F_k(s)-F_k(s'),
\qquad
\phi_a(p)=\xi_0(p)+\frac ra\xi_1(p).
```

**Proposition 11 (computation, exact and exhaustive).** For each certificate in the table below:

1. For every integer $`a`$ with $`a_0\le a\le a_1`$ and every step $`e`$ of a strip with horizontal bars of $`a`$ cells,

```math
D\cdot\mathrm{cost}(e)+a\xi_0(p)+r\xi_1(p)+T_0(e)\ge0 .
```

2. For every step $`e`$ of a strip with horizontal bars of $`b`$ cells, and for both $`(k,\alpha)=(1,1/a_1)`$ and $`(k,\alpha)=(2,1/a_0)`$,

```math
D\cdot\mathrm{cost}(e)-b\xi_0(\mathrm{TR}(p))-b\alpha r\xi_1(\mathrm{TR}(p))+T_k(e)\ge0 .
```

| $`b`$ | $`a_0`$ to $`a_1`$ | $`D`$ | $`r`$ | Runs | Conditions | with value 0 |
|---:|---|---:|---:|---:|---:|---:|
| 4 | 9 to 24 | 31,795,200,000 | 72 | 18 | 8,744,032 | 20,669 |
| 4 | 24 to 28 | 306,724,320,000 | 42 | 7 | 7,756,988 | 12,826 |
| 5 | 26 to 50 | 87,906,000,000,000 | 650 | 27 | 119,738,382 | 132,657 |
| 5 | 50 to 60 | 1,132,800,000 | 60 | 13 | 139,107,263 | 107,648 |
| 6 | 30 to 90 | 27,967,716,000,000 | 15 | 63 | 1,217,679,384 | 820,750 |
| 7 | 35 to 105 | 31,499,395,200,000 | 15 | 73 | 2,218,105,066 | 1,281,468 |
| 8 | 40 to 120 | 36,177,523,200,000 | 15 | 83 | 3,736,733,808 | 1,938,425 |

These are 284 runs, 270 for part 1 and 14 for part 2, with 7,447,864,923 conditions in total. The minimum is 0 in every run. There is no induction on $`a`$ as in Proposition 8: every $`a`$ in the intervals is checked by itself.

As in Section 5, the rules for the steps exclude, among the columns of three cells that fit together, only `^`, `|`, `v`, a vertical bar of three cells. In part 1 the vertical bars have $`b\ge4`$ cells, and in part 2 they have $`a\ge9`$. So all steps that occur in maximal packings obey the rules. The program also checks steps that do not occur; this only adds conditions.

*Proof of Theorem 10.* The intervals cover all pairs in the theorem. Take the certificate for $`b`$ and an interval that contains $`a`$, and choose $`\lambda\in[0,1]`$ with $`1/a=\lambda/a_1+(1-\lambda)/a_0`$. Add the two inequalities of part 2 with the weights $`\lambda`$ and $`1-\lambda`$. For every step of a strip with horizontal bars of $`b`$ cells this gives

```math
D\cdot\mathrm{cost}(e)-b\phi_a(\mathrm{TR}(p))+\lambda T_1(e)+(1-\lambda)T_2(e)\ge0 .
```

Part 1 says that $`D\cdot\mathrm{cost}(e)+a\phi_a(p)+T_0(e)\ge0`$ for every step of a strip with horizontal bars of $`a`$ cells.

Now take a maximal packing $`\mathcal P`$ for $`(a,b)`$, its transpose $`\mathcal P'`$, a square $`Q`$ of $`N\times N`$ positions and the transposed square $`Q'`$. Add the inequalities of part 1 over $`Q`$ and divide by $`a`$. Add the combined inequalities of part 2 over $`Q'`$ for $`\mathcal P'`$ and divide by $`b`$. The sum of the two results is at least 0. As at the end of Section 5, all functions are bounded for fixed $`a`$, $`b`$, so a translation of the square by a fixed vector changes a sum by $`O(N)`$.

- *The patterns.* If $`p`$ is the pattern of $`\mathcal P`$ at a cell, the pattern of $`\mathcal P'`$ at the transposed cell is $`\mathrm{TR}(p)`$. The first contributes $`\phi_a(p)`$ and the second $`-\phi_a(\mathrm{TR}(\mathrm{TR}(p)))=-\phi_a(p)`$. They cancel up to $`O(N)`$. This uses only that $`\phi_a`$ is the same function on both sides.
- *The tables $`F`$ and $`S`$.* They cancel along the strips and between neighbouring strips, up to $`O(N)`$, also after the combination with $`\lambda`$.
- *The cost.* It is the sum of $`\gamma`$ over three rows. By Lemma 6 the two costs together give $`\frac{6D}{ab}\bigl((ab+1)X-(a+b)N^2\bigr)+O(N)`$.

Hence $`(ab+1)X\ge(a+b)N^2-cN`$ with a number $`c`$ that depends only on $`a`$, $`b`$ and the certificate. The lower density is at least $`(a+b)/(ab+1)`$. $`\square`$

**What the program checks.** `check_fixed_b.cpp` reads a certificate and the numbers $`b,a_0,a_1`$. It rejects the input if $`D`$ or $`r`$ is not positive, if $`br`$ is not divisible by $`a_0`$ and by $`a_1`$, or if entries contradict each other. In each run it goes through all triples of columns of types that obey the rules and through all values of the clocks, and evaluates the inequality with integers of 128 bits. A missing value of $`\xi_0`$, $`\xi_1`$ or $`F_k`$ is an error. The number $`r`$ is called `L` in the program and $`L`$ in ANS-609.

**What was checked a second time.**

- The reviewer derived the number of conditions in a run separately, from complete bars and empty runs. For horizontal bars of $`m`$ cells it is $`67m^3+408m^2+2368m+12176`$. This agrees with all 284 runs. It confirms that the program goes through the right number of steps, not the signs.
- `test_fixed_b.py` evaluates the certificates with separately written code, but it takes the steps and costs from `check_ratio.py`. For the 14 runs of part 2 and for one run of part 1 ($`b=4`$, $`a=9`$) the minimum, the number of conditions and the number of zeros agree. The other 269 runs of part 1 were evaluated only by `check_fixed_b.cpp`.
- On 56 maximal packings of a torus, eight for each certificate, `test_fixed_b.py` finds the exact identity $`b\sum f+a\sum f'=6D\bigl((ab+1)X-(a+b)\cdot\text{cells}\bigr)`$, where $`f`$ and $`f'`$ are the left-hand sides of the two inequalities in the proof, and no negative value. For the packing S both sides are 0 in the six cases tried: $`b=4`$ with $`a=9,10,16,24`$ for the first certificate and with $`a=24,25`$ for the second.

The certificates come from linear programs in floating-point arithmetic, turned into rational numbers. The proof depends on the checking program and not on the linear programs. Certificates, programs and text have the same author, and the rules for the clocks and costs were rewritten in C++ from `check_ratio.py`. So the program is not independent of the model in Sections 4 and 5.

**Controls, and what they show.** All of them use the first certificate ($`b=4`$, $`9\le a\le24`$).

- *Wrong input.* The checker finds negative values if the interval is given as 9 to 36 or as 8 to 24, or if $`D`$ is lowered by 1. It reports an input error, with exit status 1, if $`b=5`$ is claimed or if a required line of $`F`$ is deleted. Missing entries can be detected during enumeration; in this deletion control, both column-side runs finish first.
- *Small errors at tight places.* `test_fixed_b.py` lowers by 1 one value each of $`\xi_0`$, $`\xi_1`$, $`F_0`$ and $`S_0`$ that is used by a step with value 0, for $`a=9`$. This gives 36, 36, 6 and 53 negative steps.
- *Random places.* `controls_fixed_b.py` changes 96 entries, twelve in each of the eight tables. For $`F`$ and $`S`$ it changes the constant coefficient. With a change of $`\pm100000D`$ at least one of the two signs is rejected for all 96 entries. Both signs are rejected for all 72 entries of $`F`$ and $`S`$, for 5 of 12 entries of $`\xi_0`$ and for 4 of 12 entries of $`\xi_1`$. With a change of $`\pm1`$ only one of the 96 entries is rejected. Every rejection in this experiment comes from a negative value and none from an error in the input.
- *Two named entries.* In $`F_0`$, the constant coefficient of the entry with previous types `v>.`, present types `v.^` and no clock difference can be changed by $`\pm10D`$ and the certificate still passes; with $`\pm1000D`$ it fails. The entry with previous types `^v^`, present types `.<^` and the class $`-1`$ for the first two rows can be changed even by $`\pm1000D`$. The latter previous column contains a vertical bar of two cells, so such a state does not occur in a maximal packing with $`b\ge4`$.

So the controls show that small errors at tight places and very large errors are found. They do not show that every small change is found, and this cannot be expected. Many inequalities have room, and some changes, such as adding the same constant to all values of one $`F_k`$, change nothing at all. A changed certificate that passes is simply another valid certificate. What the check proves is that the published numbers satisfy Proposition 11.

## 14 Contacts between bars: two bounds proved by hand

This section uses no certificates and no computation. It carries over Section 3 of [AMR-2026-037](../goddard-bar-packings/paper.md), which treats $`a=b`$, to two lengths, and adds Lemma 14. Let $`a,b\ge3`$, $`A=a-1`$, $`B=b-1`$ and $`\kappa=AB-A-B=(a-2)(b-2)-1`$.

**Definitions.** Take a maximal packing and a square $`Q`$ of $`N\times N`$ cells. We write $`O(N)`$ for errors that are at most $`N`$ times a number that depends only on $`a`$ and $`b`$. Let $`n_h`$ and $`n_v`$ be the numbers of horizontal and vertical bars contained in $`Q`$, $`X`$ the number of covered cells in $`Q`$, and $`E=N^2-X`$. So $`X=an_h+bn_v+O(N)`$.

- A *long side* of a vertical bar consists of the bar and one of the two columns of $`b`$ cells next to it. Every long side touches a bar, because otherwise a vertical bar could be placed in these $`b`$ cells.
- Let $`\Gamma`$ be the graph whose vertices are the long sides of the vertical bars in $`Q`$. Two long sides are joined by an edge if they face each other and at least one cell of the one bar has its neighbour in the other. The number of these pairs of cells is the *weight* of the edge.
- For a component $`K`$ of $`\Gamma`$ let $`v(K)`$ be the number of its vertices. Let $`c(K)`$ be the sum of the weights of its edges plus the number of ends of horizontal bars in $`Q`$ that touch its long sides.
- $`\varepsilon_1`$ is the number of places where the ends of two horizontal bars touch, and $`\delta_1`$ is the sum of $`A-\text{length}`$ over all empty runs in the rows of $`Q`$. As the packing is maximal, every run has at most $`A`$ cells.

A connected graph with $`v`$ vertices has at least $`v-1`$ edges. So $`c(K)\ge v(K)-1`$. Equality holds exactly if $`K`$ is a tree, all its edges have weight 1 and no end touches its long sides. A component with equality is called *deficient*. Only $`O(N)`$ long sides are near the border of $`Q`$, in the sense that a bar that touches them, or a part of their second column, is not contained in $`Q`$. A deficient component without such a side is called a *bad chain*. It has at least two vertices, since each long side touches a bar. All other deficient components contain a side near the border, so there are $`O(N)`$ of them. Let

```math
P_1=A\Bigl(\sum_K\bigl(c(K)-v(K)\bigr)+\varepsilon_1\Bigr)+\delta_1 ,
```

and let $`P_2`$ be the same quantity for the transposed packing. It is made from the long sides of the horizontal bars, with $`B`$ in place of $`A`$. Let $`T=(ab+1)X-(a+b)N^2`$.

**Proposition 12 (proof).** Up to errors $`O(N)`$,

```math
\begin{aligned}
E&=ABn_v+A(n_h-n_v)-P_1=ABn_h+B(n_v-n_h)-P_2,\\
P_1-P_2&=\kappa(n_v-n_h),\\
T&=bP_1+aP_2+(b-a)(n_h-n_v).
\end{aligned}
```

*If $`(a,b)\ne(3,3)`$, then $`\kappa\ge1`$ and $`T=\mu_1P_1+\mu_2P_2+O(N)`$ with $`\mu_1=b-\frac{b-a}\kappa`$ and $`\mu_2=a+\frac{b-a}\kappa`$, and both coefficients are at least $`\min(a,b)`$. For $`(3,3)`$ we have $`T=3(P_1+P_2)+O(N)`$.*

*Proof.* Let $`c_1`$ be the number of pairs of horizontally neighbouring cells that belong to different bars, and $`r_1`$ the number of empty runs in the rows. The $`X`$ covered cells have right neighbours of three kinds: $`An_h`$ belong to the same bar, $`c_1`$ to another bar, and $`r_1`$ are empty, all up to $`O(N)`$. Hence $`r_1=n_h+bn_v-c_1+O(N)`$. Each of the $`c_1`$ contacts involves a long side of a vertical bar or two ends of horizontal bars, so $`c_1=\sum_Kc(K)+\varepsilon_1+O(N)`$. Also $`\sum_Kv(K)=2n_v`$. Therefore

```math
E=Ar_1-\delta_1+O(N)=A(n_h+bn_v)-2An_v-P_1+O(N),
```

and $`b-2=B-1`$ gives the first formula for $`E`$. The second one is its transpose, and the difference of the two is the second line. By $`(ab+1)-(a+b)=AB`$ we have $`T=ABX-(a+b)E`$. Insert $`X=an_h+bn_v`$, and for $`(a+b)E`$ the sum of $`b`$ times the first formula and $`a`$ times the second. With $`aB-bA=b-a`$ this gives the third line. If $`\kappa\ne0`$, replace $`n_h-n_v`$ by $`-(P_1-P_2)/\kappa`$. For $`b\ge a`$ we have $`0\le(b-a)/\kappa\le b-a`$, so $`\mu_1\ge a`$ and $`\mu_2\ge a`$, and the case $`b\lt a`$ is symmetric. $`\square`$

**Theorem 13 (proof).** Let $`a,b\ge3`$. If a maximal packing has no bad chains, neither for its vertical bars nor for its horizontal bars, its lower density is at least $`(a+b)/(ab+1)`$.

*Proof.* In $`P_1`$ and $`P_2`$ only the deficient components are negative, and each contributes $`-A`$ or $`-B`$. Without bad chains there are $`O(N)`$ of them. So $`P_1,P_2\ge-O(N)`$, and Proposition 12 gives $`T\ge-O(N)`$. $`\square`$

In particular the bound holds for every maximal packing in which no two parallel bars touch along their long sides. The packing S is of this kind.

For $`(3,3)`$ bad chains are really a loss: the value $`24/41`$ is smaller than $`3/5`$. For the other pairs with $`a,b\ge3`$ Conjecture 5 says that the positive terms always make up for the bad chains, up to $`O(N)`$.

**Lemma 14 (proof).** If $`a\ge3`$ and $`b\ge4`$, then $`P_1\ge-\frac A2n_v-O(N)`$. If $`a\ge4`$ and $`b\ge3`$, then $`P_2\ge-\frac B2n_h-O(N)`$.

*Proof.* The second statement is the transpose of the first. Let $`\beta_1`$ be the number of bad chains and $`g`$ the number of vertical bars with both long sides in bad chains. There are at most $`n_v+g`$ long sides in bad chains, and every bad chain has at least two. So $`2\beta_1\le n_v+g`$.

*A gap of one cell.* Let $`Z`$ be a bar counted in $`g`$, in column $`c`$ and in the rows $`s,\dots,s+B`$. Everything that touches $`Z`$ at its long sides is a vertical bar that meets $`Z`$ in only one row. This row is $`s`$ or $`s+B`$. Suppose first that there is such a contact in row $`s+B`$, and let $`Y`$ be the bar that touches $`Z`$ there. The top cell of $`Y`$ is in row $`s+B`$. We claim that the cell $`(s+b,c)`$ below $`Z`$ is empty and that its left and right neighbours are covered.

- *The neighbours.* On the side of $`Y`$ the neighbour belongs to $`Y`$. If the other side also has a contact in row $`s+B`$, the same holds there. If not, the cells next to $`Z`$ in the rows $`s+1,\dots,s+B`$ of that column are empty. These are $`B`$ cells, so the next cell, in row $`s+b`$, is covered.
- *The cell itself.* Suppose that a bar $`Y'`$ covers $`(s+b,c)`$. If $`Y'`$ is vertical, its top cell is in row $`s+b`$, and it lies next to $`Y`$ in the $`B\ge2`$ rows $`s+b,\dots,s+2B`$. If $`Y'`$ is horizontal, it does not contain the cell of $`Y`$ in this row, so one of its ends touches the long side of $`Y`$. Both are impossible, because this long side of $`Y`$ belongs to a bad chain.

So $`(s+b,c)`$ is an empty run of length 1 in its row, and it contributes $`A-1=a-2`$ to $`\delta_1`$. We assign it to $`Z`$. If $`Z`$ has no contact in row $`s+B`$, it has one in row $`s`$, and by reflection the cell above $`Z`$ is such a run. In this case we assign that cell.

*No gap is assigned twice.* Otherwise the cell $`(s+b,c)`$ is assigned to $`Z`$ as the cell below it and to a bar $`Z''`$ as the cell above it. The top cell of $`Z''`$ is in row $`s+b+1=s+B+2`$ of column $`c`$. The bar $`Y`$ from above lies in the rows $`s+B,\dots,s+2B`$, and because of $`B\ge3`$ the row $`s+B+2`$ is one of them but not the first or the last. So $`Y`$ and $`Z''`$ touch in a row that is not an end of $`Y`$. But the contacts at this long side of $`Y`$ have weight 1, and two bars of the same length that meet in exactly one row meet in an end of each. This is a contradiction.

Up to $`O(N)`$ bars near the border, we get $`\delta_1\ge(a-2)g-O(N)`$. Hence

```math
P_1\ge-A\beta_1+(a-2)g-O(N)\ge-\frac A2n_v+\frac{a-3}2g-O(N)\ge-\frac A2n_v-O(N).\qquad\square
```

*Proof of Theorem 15.* Proposition 12 and Lemma 14 give, up to $`O(N)`$,

```math
E\le A\bigl(B-\tfrac12\bigr)n_v+An_h
\qquad\text{and}\qquad
E\le B\bigl(A-\tfrac12\bigr)n_h+Bn_v .
```

Let $`t=bn_v/X`$ be the share of the vertical bars in the covered cells, so $`an_h/X=1-t`$ up to $`O(N)/X`$. (The covered cells are at least $`X\ge N^2/a-O(N)`$, because no row has $`a`$ consecutive empty cells.) Divided by $`X`$, the right-hand sides are linear functions of $`t`$. The first has the values $`\frac Aa`$ and $`\frac{A(2B-1)}{2b}`$ at $`t=0`$ and $`t=1`$, and the second has the values $`\frac{B(2A-1)}{2a}`$ and $`\frac Bb`$. For $`a,b\ge4`$ the first function is increasing and the second is decreasing. So the smaller of the two is largest where they are equal. Twice the difference of the right-hand sides is $`n_vq-n_hp`$ with $`p`$ and $`q`$ from the theorem. Both numbers are positive, so equality holds for $`n_v:n_h=p:q`$, and there the common value is

```math
\theta=\frac{A(2B-1)p+2Aq}{2(aq+bp)} .
```

Hence $`E\le\theta X+O(N)`$, that is, $`N^2\le(1+\theta)X+O(N)`$, and the lower density is at least $`1/(1+\theta)`$. This is the bound in the theorem. $`\square`$

**Some values.** None of these pairs is covered by Theorem 3 or Theorem 10.

| $`(a,b)`$ | Theorem 15 | $`(a+b)/(ab+1)`$ |
|---|---:|---:|
| $`(4,29)`$ | 0.27522 | 0.28205 |
| $`(4,1000)`$ | 0.25073 | 0.25094 |
| $`(5,61)`$ | 0.21292 | 0.21569 |
| $`(6,91)`$ | 0.17574 | 0.17733 |
| $`(10,1000)`$ | 0.10090 | 0.10099 |

For fixed $`a`$ and $`b\to\infty`$ both numbers tend to $`1/a`$. The difference is in the coefficient of $`1/b`$.

**Equal lengths.** For $`a=b`$ we have $`p=q`$, and the bound is $`4a/(2a^2+a+1)`$. This is the bound that Goddard states in [G]. In Section 3 of AMR-2026-037 the same number follows from the contacts only under the assumption that half of the loss from the bad chains is recovered. Here the number is proved without this assumption; whether half of the actual loss is always recovered is a different question. AMR-2026-037 also proves the larger bound $`2a/(a^2+1)`$ for $`a\ge4`$, but with a computer.

**Tests.** `test_contacts.py` builds maximal packings of tori and asserts Proposition 12, the inequality of Theorem 13 for packings without bad chains, Lemma 14 and the bound of Theorem 15. It also asserts the statements in the proof of Lemma 14 about the gaps, with the assignment that is used there. It does so for 1,960 random packings with $`2\le a,b\le8`$, each statement for the pairs to which it applies, and for 45,000 packings from a search that increases the number of bad chains. For $`(3,4)`$ the transposed packing has vertical bars of three cells, so the lemma does not apply to it. There the program finds gaps that are assigned twice, three times in total. So this step of the proof does need $`b\ge4`$. If one bar is removed from the packing S for $`(4,5)`$, the program notices this in each of the 42 cases.

## References

- [AUW] M. Axenovich, T. Ueckerdt, S. Walzer, Clumsy packings with polyominoes, slides of a talk, without a date in our copy. <https://kam.mff.cuni.cz/workshops/mcw/work19/axenovich.pdf>.
- [G] W. Goddard, Mistilings with dominoes, *Discrete Mathematics* 137 (1995), 361–365. Author's manuscript: <https://people.computing.clemson.edu/~goddard/papers/dominoMistiling.pdf>.
- [GLT] A. Gyárfás, J. Lehel, Zs. Tuza, Clumsy packing of dominoes, *Discrete Mathematics* 71 (1988), 33–46. Not read by us.
- [MOS] E. Miller, M. O'Connor, N. Shank, Clumsy packing of polyominoes in finite space, 2024. <https://journals.calstate.edu/pump/article/download/3638/3429/>.
- [WAU] S. Walzer, M. Axenovich, T. Ueckerdt, Packing polyominoes clumsily, *Computational Geometry* 47 (2014), 52–60. <https://doi.org/10.1016/j.comgeo.2013.08.011>.

## Changes

- 2026-12-26 (correction, no new version), after an audit by OpenAI Codex ([ANS-793](../../reviews/ANS-793-codex-audit-048.md)): Section 12 said that neither Lean proof had been reviewed by another AI system. This was no longer true for Theorem 4 since the review ANS-655, which is recorded elsewhere in the text since version 6. No theorem or proof changed.
- 2026-12-25 (version 6): the confirmation review ANS-655 of the Lean proof of Theorem 4 is recorded in the status note, after Theorem 4, in Section 11, in `README.md`, in `lean/README.md` and in `lean/Theorem4/README.md`. In Section 12 and in `lean/Theorem4/README.md` the largest blocks of steps are given correctly as 3,025 steps, not 3,000. The proofs and the Lean files are unchanged.
- 2026-12-25 (version 5): Lean proof of the bounds of Theorem 4 for $`(3,4)`$ and $`(4,5)`$ (`lean/Theorem4/`); Section 12, and the statements about the Lean proof in the status note, after Theorem 4, in Section 11, in `README.md` and in `lean/README.md`. In formulas the sign `<` is now written as `\lt`, so that GitHub displays them correctly; nothing else in the text was changed.
- 2026-12-25 (version 4): Section 14 with Proposition 12, Theorem 13, Lemma 14 and Theorem 15, `test_contacts.py` and its log; the abstract, the status note and Sections 1 and 8 to 12 were extended accordingly.
- 2026-12-25 (version 3): Theorem 10 with Proposition 11 and Section 13, seven certificates, `check_fixed_b.cpp`, `run_fixed_b.sh`, `test_fixed_b.py`, `controls_fixed_b.py` and their logs; the abstract, the status note, the table in Section 1 and Sections 7 to 12 were extended accordingly.
- 2026-12-24 (version 2): Lean proof of Theorems 1 and 2 (`lean/`); Section 12, and the statements about the Lean proof in the status note, at Theorems 1 and 2, in Section 11 and in `README.md`.
- 2026-12-24 (version 1): first version.
