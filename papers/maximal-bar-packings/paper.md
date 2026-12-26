# Maximal packings of the square grid by bars of three and of four cells: the minimum densities are 24/41 and 8/17

2026-12-25 (version 3). Version 2 added a Lean proof of Theorem 1 and of Theorem 4 (b) (folder `lean`, see Section 11). Version 3 adds a Lean proof of the lower bound $`27/47`$ of Section 7. The theorems and their proofs are those of version 1.

> **Status.** AMR-2026-020. Written by an AI system (Anthropic Claude). The main results were checked by a second AI system (OpenAI Codex), which wrote its own programs from the definitions before it looked at ours: bars of three cells in report [ANS-467](../../reviews/ANS-467-codex-tromino-independent.md), bars of four cells and the uniqueness statement in [ANS-481](../../reviews/ANS-481-codex-tromino-m4.md). Its verdict was "proved" in the sense of a computer-assisted proof. For the uniqueness statement it first had to repair a gap in our evidence; see Section 6. The results on vertical periods in Section 8 were checked in an earlier report, [ANS-403](../../reviews/ANS-403-codex-tromino.md). A confirmation review, [ANS-487](../../reviews/ANS-487-codex-tromino-020.md), checked selected parts of this text and found them correct: that Theorems 2 to 5 state what the earlier reports had established, the arguments of Section 6 with the two remarks at its end, the paragraph on the literature for $`m=4`$, and three of the programs. It did not repeat the large enumeration for $`24/41`$, and it did not go through the other parts of the text. After it only the statements about the review status were changed. Theorem 1, Theorem 4 (b) and the lower bound $`27/47`$ of Section 7 are also proved in Lean 4 (Section 11); the Lean files and the passages on them were not reviewed. Nothing else in this report is formalized. **Not peer reviewed. No human has checked any proof, computation or citation.** A counterexample to the conjecture for $`m=3`$ was published earlier by S. S. Lo (2026-12-23) [L]; we learned of it after version 1 (Section 10). Novelty is not claimed; Section 10 says what was searched.

## Abstract

Place bars of $`m`$ cells, horizontal or vertical, on the square grid without overlap, so that no further bar can be added. How small can the fraction of covered cells be? W. Goddard conjectured in 1995 that the minimum is $`2m/(m^2+1)`$ for every $`m\ge3`$. We settle the first two cases, with opposite outcomes. For $`m=3`$ the conjecture is false: the minimum is 24/41, which is smaller than 3/5 by 3/205. A counterexample for $`m=3`$ with density $`35/59`$ was published earlier by S. S. Lo (2026-12-23) [L]; we learned of it after version 1. For $`m=4`$ it is true: the minimum is 8/17. The upper bounds are periodic packings that can be checked by hand. The lower bounds are computer-assisted: a table of integers reduces each of them to finitely many inequalities between integers, one for each legal window of 6 × 6 cells ($`m=3`$) or 4 × 4 cells ($`m=4`$). For $`m=3`$ we also show that the covered set of a periodic packing of minimum density is unique up to translations, rotations and reflections, although the bars themselves can be placed in uncountably many ways. The cases $`m\ge5`$ are not settled here.

## 1 The problem and the results

A *bar* is a set of $`m`$ consecutive cells of the square grid $`\mathbb Z^2`$, in a row or in a column. A *packing* is a set of pairwise disjoint bars. It is *maximal* if no bar can be added. Equivalently, there are no $`m`$ consecutive empty cells in any row or column.

Goddard [G, Conjecture 1] conjectures, for $`m\ge3`$, that the minimum proportion of covered cells is $`2m/(m^2+1)`$. This is $`3/5`$ for $`m=3`$ and $`8/17`$ for $`m=4`$. The lower bound he states is $`4m/(2m^2+m+1)`$, that is, $`6/11`$ and $`16/37`$.

**Theorem 1 (proof).** There are periodic maximal packings of density $`24/41`$ by bars of three cells, and of density $`8/17`$ by bars of four cells.

**Theorem 2 (computer-assisted proof).** In every maximal packing by bars of three cells, every square of $`N\times N`$ cells contains at least

```math
\frac{24}{41}N^2-47N
```

*covered cells.*

**Theorem 3 (computer-assisted proof).** In every maximal packing by bars of four cells, every square of $`N\times N`$ cells contains at least

```math
\frac{8}{17}N^2-46N
```

*covered cells.*

**Corollary.** The minimum density of a maximal packing is

```math
\frac{24}{41}=\frac35-\frac3{205}=0.58536\ldots\quad(m=3),\qquad\frac8{17}=0.47058\ldots\quad(m=4).
```

*Goddard's Conjecture 1 is false for $`m=3`$ and true for $`m=4`$.*

Goddard does not say how the proportion is defined when it does not converge. This does not matter here. By Theorems 2 and 3 the lower limit of the proportion in growing squares is at least the stated value for every maximal packing, wherever the squares lie, and for the periodic packings of Theorem 1 the proportion converges to it.

A packing is *periodic* if it is invariant under two linearly independent translations.

**Theorem 4.** (a) (computer-assisted proof) Let $`X`$ be the set of cells covered by the packing of Section 2. The covered set of every periodic maximal packing of density $`24/41`$ by bars of three cells is the image of $`X`$ under a translation, combined with a rotation or reflection of the grid. (b) (proof) There are uncountably many packings by bars of three cells with covered set $`X`$. All of them are maximal and have density $`24/41`$.

Sections 2 to 4 treat $`m=3`$, Section 5 treats $`m=4`$, and Section 6 proves Theorem 4. Sections 7 and 8 contain weaker or more special results for $`m=3`$ that need much less computation.

## 2 Three cells: a packing of density 24/41, and how to check it by hand

Let $`w=w_0w_1\cdots w_{81}`$ be the following word, read cyclically (indices modulo 82):

```text
..VHHH..VHHHV..HHHV..HHHVV..HHH.V..VHHH..V..V..V..HHH..V..V..V..HHHV..V.HHH..VVHHH
```

The cell in row $`r`$ (counted downwards) and column $`c`$ gets the letter

```math
w_{\,c+59r\bmod 82}.
\qquad\text{(1)}
```

H and V mean covered by a horizontal and by a vertical bar; a dot means empty. We call $`c+59r`$ modulo 82 the *residue* of the cell. One step to the right adds 1 to it, and one step down adds 59.

**The bars.** Take all horizontal bars whose first cell has a residue $`a`$ in the left table, and all vertical bars whose top cell has a residue $`b`$ in the right table. They cover the residues $`a,a+1,a+2`$ and $`b,b+59,b+118`$.

| $`a`$ | residues | | $`b`$ | residues |
|---:|:---|---|---:|:---|
| 3 | 3, 4, 5 | | 8 | 8, 67, 44 |
| 9 | 9, 10, 11 | | 25 | 25, 2, 61 |
| 15 | 15, 16, 17 | | 41 | 41, 18, 77 |
| 21 | 21, 22, 23 | | 58 | 58, 35, 12 |
| 28 | 28, 29, 30 | | 70 | 70, 47, 24 |
| 36 | 36, 37, 38 | | 78 | 78, 55, 32 |
| 50 | 50, 51, 52 | | | |
| 64 | 64, 65, 66 | | | |
| 72 | 72, 73, 74 | | | |
| 79 | 79, 80, 81 | | | |

*Check 1: the bars are disjoint and agree with the word.* The 30 residues on the left are the positions of H in $`w`$, the 18 residues on the right are the positions of V, and no residue occurs twice. Suppose that a cell belonged to two of these bars. Its residue occurs at only one place in the tables. So both bars would have the same direction and the same first cell, and they would be equal.

*Check 2: the density.* 48 of the 82 residues are covered, and every row runs through all residues. So the density is $`48/82=24/41`$.

*Check 3: no horizontal bar can be added.* Every row is a shift of $`w`$, and $`w`$, read cyclically, contains no three consecutive dots.

*Check 4: no vertical bar can be added.* As $`\gcd(59,82)=1`$, every column runs through all residues, in the order $`0,59,36,13,\dots`$. Going down a column one reads a shift of the cyclic word $`w_0w_{59}w_{36}w_{13}\cdots`$, which is

```text
..H.H..H..H.HH.H..VVVH..HHVVV..VVVHHHHHHHVVV..VVVHH..HVVV..H.HH.H..H..H.H..H..H..H
```

It contains no three consecutive dots either. This proves Theorem 1 for $`m=3`$. $`\square`$

There are 16 bars for every 82 cells, ten horizontal and six vertical. The translations by 3 columns to the left and 7 rows down, and by 10 columns to the right and 4 rows down, preserve all residues, since $`-3+59\cdot7=410=5\cdot82`$ and $`10+59\cdot4=246=3\cdot82`$. The determinant of these two vectors is $`82`$ in absolute value, so they generate all translations that preserve the residues.

The first ten rows and 60 columns:

```text
..VHHH..VHHHV..HHHV..HHHVV..HHH.V..VHHH..V..V..V..HHH..V..V.
..V..HHHV..V.HHH..VVHHH..VHHH..VHHHV..HHHV..HHHVV..HHH.V..VH
HHH..V..V..V..HHH..V..V..V..HHHV..V.HHH..VVHHH..VHHH..VHHHV.
..HHHV..HHHVV..HHH.V..VHHH..V..V..V..HHH..V..V..V..HHHV..V.H
HHH..VVHHH..VHHH..VHHHV..HHHV..HHHVV..HHH.V..VHHH..V..V..V..
.HHH..V..V..V..HHHV..V.HHH..VVHHH..VHHH..VHHHV..HHHV..HHHVV.
..HHH.V..VHHH..V..V..V..HHH..V..V..V..HHHV..V.HHH..VVHHH..VH
HHH..VHHHV..HHHV..HHHVV..HHH.V..VHHH..V..V..V..HHH..V..V..V.
..HHHV..V.HHH..VVHHH..VHHH..VHHHV..HHHV..HHHVV..HHH.V..VHHH.
..V..V..V..HHH..V..V..V..HHHV..V.HHH..VVHHH..VHHH..VHHHV..HH
```

## 3 Three cells: the lower bound

### 3.1 Labels and legal windows

Write into every covered cell its position in its bar: `<`, `=`, `>` from left to right in a horizontal bar, and `^`, `|`, `v` from top to bottom in a vertical bar. An empty cell gets a dot. A rectangular pattern of these seven labels is *legal* if

- for two horizontally adjacent cells, the left one is `<` exactly if the right one is `=`, and the left one is `=` exactly if the right one is `>`;
- the same holds vertically for `^`, `|`, `v`;
- no three consecutive cells in a row or column are empty.

Every window cut out of a maximal packing is legal. A bar may be cut by the edge of the window. It is not required that every legal pattern occurs in a packing.

LR, UD and TR denote the reflection left–right, the reflection up–down and the transposition of a pattern. The labels are changed accordingly: LR exchanges `<` and `>`, UD exchanges `^` and `v`, and TR exchanges `<`, `=`, `>` with `^`, `|`, `v`.

### 3.2 The certificate

The file [`data/certificate_24_41.txt`](data/certificate_24_41.txt) contains five tables of integers. A line consists of the name of the table, a pattern (row after row) and a value. A table is extended from the listed patterns by the symmetries below, and it is 0 for all other patterns. The programs check that this extension is consistent.

| table | size of the patterns | under LR | under UD | under TR | listed | largest absolute value |
|---|---|---|---|---|---:|---:|
| $`F`$ | 3 × 4 | same | sign changes | – | 21,868 | 52,278 |
| $`A`$ | 3 × 5 | same | sign changes | – | 94,846 | 617,637 |
| $`B`$ | 4 × 4 | sign changes | same | – | 61,164 | 652,800 |
| $`C`$ | 4 × 4 | same | same | sign changes | 31,875 | 234,798 |
| $`E`$ | 5 × 6 | same | sign changes | – | 19,261 | 25,848,948 |

The proof uses only one of these symmetries, namely $`C(\mathrm{TR}\,v)=-C(v)`$. The others make the file shorter.

For a legal 4 × 4 window $`v`$ with $`\mathrm{cov}(v)`$ covered cells let

```math
n(v)=100\,(12\,\mathrm{cov}(v)-112)-2\sum_{u\in\{v,\,\mathrm{TR}\,v\}}\bigl[F(u^{\mathrm{top}})-F(u^{\mathrm{bot}})\bigr],
```

where $`u^{\mathrm{top}}`$ and $`u^{\mathrm{bot}}`$ are the first three and the last three rows of $`u`$. For a legal 4 × 5 window $`w`$ let $`L`$ and $`R`$ be its first four and last four columns, and

```math
S(w)=100\,(n(L)+n(R))-\bigl[A(w^{\mathrm{top}})-A(w^{\mathrm{bot}})\bigr]-\bigl[B(L)-B(R)\bigr]-\bigl[C(L)+C(R)\bigr]-4155,
```

again with the first and the last three rows. A 6 × 6 window $`W`$ contains six 4 × 5 windows, and so does $`\mathrm{TR}\,W`$. Let $`\Sigma(W)`$ be the sum of $`S`$ over these twelve windows, and

```math
R(W)=41\,\Sigma(W)-1795740-\sum_{U\in\{W,\,\mathrm{TR}\,W\}}\bigl[E(U^{\mathrm{top}})-E(U^{\mathrm{bot}})\bigr],
```

where top and bottom now mean the first five and the last five rows.

### 3.3 The finite check

**Proposition (computation, exact and exhaustive).**

1. $`S(w)\ge0`$ for each of the 16,368,517 legal 4 × 5 windows. The minimum is 0.
2. $`R(W)\ge0`$ for every legal 6 × 6 window. The minimum is 0, and it is attained by 2,446 windows.

There are too many legal 6 × 6 windows to list. But let $`E_{\max}=25{,}848{,}948`$ be the largest absolute value of $`E`$. A window with $`R(W)<0`$ satisfies $`41\,\Sigma(W)<1795740+4E_{\max}`$, that is, $`\Sigma(W)\le2{,}565{,}647`$. By part 1 the twelve terms of $`\Sigma(W)`$ are not negative. So a partly filled window can be discarded as soon as the terms that are already known add up to more than this number. Our program uses the cutoff 2,565,648, and 116,088,157 windows remain. With the sharp cutoff the reviewer's program, like the program that produced the certificate, was left with 116,087,917.

### 3.4 From the finite check to the plane

Let the plane carry the labels of a maximal packing. Let $`e_1`$ be one step down and $`e_2`$ one step to the right. For a function $`T`$ of $`a\times b`$ patterns let $`T[q]`$ be its value on the $`a\times b`$ window with upper left cell $`q`$. Let $`T'[q]`$ be its value on the transposed $`b\times a`$ window with upper left cell $`q`$.

**Shifts.** Let $`Q`$ be a square of $`N\times N`$ positions and let $`|f|\le M`$ on the plane. Then, for $`t=(t_1,t_2)`$,

```math
\Bigl|\sum_{q\in Q}f[q+t]-\sum_{q\in Q}f[q]\Bigr|\le2\,(|t_1|+|t_2|)\,N M,
\qquad\text{(2)}
```

because one step exchanges $`N`$ positions for $`N`$ others. We write $`\approx`$ if two sums differ by at most a constant times $`N`$. All constants depend only on the tables, not on the packing or on $`Q`$.

**The terms by position.** The function $`n`$ and the number of covered cells do not change under TR, so $`n'=n`$. Moreover $`C'=-C`$. The first four columns of a transposed 5 × 4 window are its upper four rows, and its first three rows are its left three columns. Hence

```math
\begin{aligned}
n[q]&=100(12\,\mathrm{cov}[q]-112)-2(F[q]-F[q+e_1])-2(F'[q]-F'[q+e_2]),\\
S[q]&=100(n[q]+n[q+e_2])-(A[q]-A[q+e_1])-(B[q]-B[q+e_2])-(C[q]+C[q+e_2])-4155,\\
S'[q]&=100(n[q]+n[q+e_1])-(A'[q]-A'[q+e_2])-(B'[q]-B'[q+e_1])+(C[q]+C[q+e_1])-4155,\\
R[q]&=41\sum_{i=0}^{2}\sum_{j=0}^{1}\bigl(S[q+ie_1+je_2]+S'[q+je_1+ie_2]\bigr)-1795740\\
&\qquad-(E[q]-E[q+e_1])-(E'[q]-E'[q+e_2]).
\end{aligned}
```

**What cancels.** Sum over $`q\in Q`$ and use (2). The differences of $`F`$, $`A`$, $`B'`$ and $`E`$ are cancelled by the shift $`e_1`$, and those of $`F'`$, $`A'`$, $`B`$ and $`E'`$ by the shift $`e_2`$. In $`S[q]+S'[q]`$ the terms with $`C`$ add up to $`C[q+e_1]-C[q+e_2]`$, whose sum is $`\approx0`$.

**What remains.** Let $`X`$ be the number of covered cells in $`Q`$. Each cell lies in 16 windows of size 4 × 4, so $`\sum\mathrm{cov}[q]\approx16X`$. Therefore

```math
\begin{aligned}
\sum n[q]&\approx19200\,X-11200\,N^2,\\
\sum(S[q]+S'[q])&\approx400\sum n[q]-8310\,N^2\approx7680000\,X-4488310\,N^2,\\
\sum R[q]&\approx246\sum(S[q]+S'[q])-1795740\,N^2\approx1889280000\,X-1105920000\,N^2.
\end{aligned}
\qquad\text{(3)}
```

Every window of the packing is legal, so $`\sum R[q]\ge0`$ by the Proposition. Since $`1105920000/1889280000=24/41`$, this gives $`X\ge\frac{24}{41}N^2-O(N)`$.

**The constant (derived in ANS-467).** Over all legal windows $`0\le n\le101{,}188`$ and $`0\le S\le15{,}960{,}645`$. Write $`M_F,M_A,\dots`$ for the largest absolute values in the table of Section 3.2. By (2) the errors in the three lines of (3) are at most $`K_nN`$, $`K_SN`$ and $`K_RN`$ with

```math
\begin{aligned}
K_n&=1200\cdot96+8M_F=533{,}424,\\
K_S&=400K_n+400\cdot101{,}188+4(M_A+M_B+M_C)=259{,}865{,}740,\\
K_R&=246K_S+41\cdot36\cdot15{,}960{,}645+4M_E=87{,}588{,}279{,}852.
\end{aligned}
```

Here $`96=2\cdot48`$, and 48 is the sum of $`t_1+t_2`$ over the 16 offsets in a 4 × 4 window. The number $`36=2\cdot18`$ comes in the same way from the twelve offsets in the formula for $`R[q]`$. As $`K_R/1889280000<47`$, Theorem 2 follows. $`\square`$

## 4 Three cells: the programs and their results

| Check | Program | Result | Time |
|---|---|---|---|
| Section 2 | `verify_pattern82.py` | correct and maximal, density 24/41 | below 1 s |
| Part 1 of the Proposition | `check_stage1.py` (Python) | minimum 0 | 16 s |
| Parts 1 and 2 | `verify_certificate.cpp` (C++) | minima 0 and 0 | 2 min, 4 threads |
| Sections 2 to 3 | programs of the reviewer (C++ and Python) | the same minima and numbers of equalities | 4.5 min, 1 thread |
| Formula (3) | `check_identity.py` (Python) | see below | seconds |
| Section 7 | `check_small.py` (Python) | minimum 0 | seconds |

The times were measured on an Apple M4 Max; the reviewer's time is taken from its report. Our two programs for part 1 are written in different ways, but by the same author. Part 2 was checked by our C++ program and, separately, by the reviewer's. Both compare patterns exactly and use integers only. The program that produced the certificate is not included. It need not be trusted.

For a periodic packing the error terms in (3) vanish, and the mean of $`R`$ over all positions is exactly $`1889280000\,(d-\frac{24}{41})`$, where $`d`$ is the density. `check_identity.py` confirms this for the packing of Section 2, for two other periodic packings and for twelve random maximal packings of small tori. In the packing of Section 2 every 6 × 6 window has $`R=0`$.

*Controls.* The program `verify_certificate.cpp` rejects the certificate after each of the following changes.

| Change | Result |
|---|---|
| 1795740 raised by 1 | 2,446 violations in part 2 |
| one value of $`E`$ that occurs in the packing of Section 2, raised by 1 | 8 violations in part 2 |
| 4155 raised by 1 | 180 violations in part 1 |
| the sign of one value of $`A`$ changed | 20 violations in part 1 |

Not every change must be rejected. One value of $`E`$, chosen without regard to equality, could be raised by 1,000,000 and the inequalities still held. A changed table that satisfies all inequalities is another valid certificate.

## 5 Four cells: the minimum density is 8/17

**The packing.** Give the cell in row $`r`$ and column $`c`$ the letter with index $`c+4r`$ modulo 17 in the cyclic word

```text
HHHHV...V...V...V
```

The horizontal bars start at the cells of residue 0 and cover the residues 0, 1, 2, 3. The vertical bars start at the cells of residue 4 and cover the residues 4, 8, 12, 16. These eight residues are different, so the bars are disjoint, as in Section 2. The word has no four consecutive dots. Down a column one reads a shift of the cyclic word

```text
HVVVVH...H...H...
```

which has none either. So the packing is maximal, and its density is $`8/17`$. This completes the proof of Theorem 1. $`\square`$

**The certificate.** Use the labels `a`, `b`, `c`, `d` for the cells of a horizontal bar from left to right, and `A`, `B`, `C`, `D` for those of a vertical bar from top to bottom. Legal patterns are defined as in Section 3.1: two adjacent cells must agree on whether a bar continues from one to the other, and no four consecutive cells in a row or column are empty. The file [`data/certificate_8_17.txt`](data/certificate_8_17.txt) lists 36,632 patterns of size 3 × 4 with integer values. Extend them to a table $`G`$ that does not change under LR and changes its sign under UD, with value 0 for all other patterns. The largest absolute value is $`53{,}374`$.

**Proposition (computation, exact and exhaustive).** For each of the 2,241,993 legal 4 × 4 windows $`w`$,

```math
D(w)=40\,(17\,\mathrm{cov}(w)-128)-2\sum_{u\in\{w,\,\mathrm{TR}\,w\}}\bigl[G(u^{\mathrm{top}})-G(u^{\mathrm{bot}})\bigr]\ge0,
```

where top and bottom mean the first three and the last three rows. The minimum is 0, and it is attained by 15,716 windows.

**Proof of Theorem 3.** Take the sum of $`D`$ over the windows whose upper left cell lies in a square $`Q`$ of $`N\times N`$ cells, and let $`X`$ be the number of covered cells in $`Q`$. In the notation of Section 3.4, the terms with $`G`$ are $`-2(G[q]-G[q+e_1])-2(G'[q]-G'[q+e_2])`$. By (2) their sum is at most $`8\cdot53{,}374\,N`$ in absolute value. Also by (2), the sum of $`\mathrm{cov}[q]`$ differs from $`16X`$ by at most $`96N`$. Hence

```math
0\le\sum_{q\in Q}D[q]\le10880\,X-5120\,N^2+(680\cdot96+8\cdot53374)\,N,
```

and $`X\ge\frac8{17}N^2-\frac{492272}{10880}N`$, where $`492272/10880<46`$. $`\square`$

**The check.** `check_m4.py` checks the packing and the certificate in about 20 seconds. The reviewer's program, written before it opened ours, found the same numbers of windows and of equalities (ANS-481). For periodic packings the mean of $`D`$ is exactly $`640\,(17d-8)`$, where $`d`$ is the density; the program confirms this for the packing above and for eight random maximal packings of small tori. *Controls:* if 5120 is raised by 1, there are 15,716 violations. If one value that matters for a window with equality is changed by 1, there are 8.

For $`m=4`$ the windows of size $`m\times m`$ are thus enough to give the exact value. For $`m=3`$ the same method with 3 × 3 windows gave only $`27/47`$ (Section 7), and we used 6 × 6 windows to reach $`24/41`$.

## 6 Three cells: the packings that attain 24/41

**Proof of Theorem 4 (a).** Consider a periodic maximal packing of density $`24/41`$. For a periodic packing the mean of $`R`$ over all positions is $`1889280000\,(d-\frac{24}{41})`$ (Section 4), so here it is 0. Since $`R\ge0`$, *every* 6 × 6 window of the packing has $`R=0`$. By Section 3.3 it is one of 2,446 labelled windows. They are listed in [`data/zero_windows.txt`](data/zero_windows.txt). The rest is a finite computation with this list. It uses the following facts, where a *covered pattern* tells only which cells are covered.

1. There are exactly 472 covered patterns of size 9 × 9 all of whose 6 × 6 windows are covered patterns of listed windows.
2. The images of $`X`$ under rotations and reflections form four classes up to translation. Each class has 82 covered patterns of size 9 × 9. The four sets of patterns are disjoint, and together they are 328 of the 472.
3. The other 144 patterns do not occur in the packing. They form 18 classes under rotations and reflections. The list of windows is closed under these symmetries (with the labels changed), so one pattern of each class is enough. Put it in rows and columns 5 to 13 of a 22 × 22 square and consider the $`17\times17`$ positions of 6 × 6 windows in this square. At each position start with all listed windows that agree with the pattern. Then repeatedly delete a window if, at some neighbouring position, no remaining window agrees with it on the common $`6\times5`$ or $`5\times6`$ cells. A window that is deleted cannot occur there. In all 18 cases some position is left without any window.
4. For each of the 328 patterns and each of the four directions, exactly one of the 328 patterns fits as the neighbour shifted by one cell, and it belongs to the same class.

By 1 to 3 every 9 × 9 window of the packing shows one of the 328 patterns. By 4 one window determines the covered set, and this set is a translate of an image of $`X`$. $`\square`$

`check_uniqueness.py` verifies 1 to 4 in a few seconds, and the list of windows is written by `verify_certificate.cpp`. As a control, the deletion procedure was applied to the 82 patterns of $`X`$ itself, and it excluded none of them. With $`13\times13`$ positions instead of $`17\times17`$, one of the 18 classes is not excluded.

*The evidence.* Our first version of step 3 used a SAT solver and kept no proofs of its answers. The reviewer pointed out this gap and closed it by the deletion procedure described here, with a record of every deletion that a second program replays (ANS-481). Before we saw the report we had also replaced the SAT solver by an exhaustive search. `check_uniqueness.py` is a simplified version of it, made after the report; it does not use the reviewer's programs. The reviewer also computed the 2,446 windows anew and obtained the same list.

**Proof of Theorem 4 (b).** The border of a 4 × 4 square has twelve cells, and four bars can cover it in two ways:

```text
AAAB    ABBB
D..B    A..C
D..B    A..C
DCCC    DDDC
```

In the packing of Section 2, the 4 × 4 square whose upper left cell has residue 8 shows the second way: its bars start at the residues 8, 9, 21 and 70. The same holds for all squares whose upper left cell has residue 8. No two of these squares overlap. Otherwise two cells of residue 8 would differ by at most 3 rows and at most 3 columns. But 1, 2 and 3 steps down change the residue by $`-23`$, $`36`$ and $`13`$ modulo 82, and at most 3 steps to the side cannot compensate this. So we can choose one of the two ways in each of these infinitely many squares independently. This gives uncountably many packings with covered set $`X`$. Whether a packing is maximal, and its density, depend only on the covered set. $`\square`$

**Packings that are not periodic.** (These two remarks were checked in ANS-487, not in ANS-481.) The word "periodic" cannot be omitted in (a). Put a bar over an empty cell of the packing of Section 2, remove the finitely many bars that it meets, and add bars until the packing is maximal again. Only finitely many bars are added, since a new bar must use a cell that was uncovered by the removal. The density is still $`24/41`$. The covered set differs from $`X`$ in at least one and at most finitely many cells. It is not a translate of an image of $`X`$, because two different sets that are both periodic differ in infinitely many cells.

But (a) remains true for most positions. Let the proportion of covered cells in the squares $`Q`$ of side $`N`$ around a fixed cell tend to $`24/41`$. By (3) the sum of $`R`$ over $`Q`$ is $`o(N^2)`$. The values of $`R`$ are non-negative integers, so $`R>0`$ at only $`o(N^2)`$ positions. Fix $`k`$. For all but $`o(N^2)`$ positions in $`Q`$ the $`k\times k`$ window and a neighbourhood of fixed size contain only 6 × 6 windows with $`R=0`$. By steps 1 to 4, such a $`k\times k`$ window shows the same covered pattern as some window of an image of $`X`$.

## 7 Three cells: a small certificate for 27/47

The file [`data/certificate_27_47.txt`](data/certificate_27_47.txt) lists 72 patterns of size 2 × 3 with integer values. Extend them to a table $`\varphi`$ that does not change under LR and changes its sign under UD. With the notation of Section 3, and with top and bottom meaning the first two and the last two rows,

```math
J(v)=4\,(47\,\mathrm{cov}(v)-243)-2\sum_{u\in\{v,\,\mathrm{TR}\,v\}}\bigl[\varphi(u^{\mathrm{top}})-\varphi(u^{\mathrm{bot}})\bigr]\ge0
```

for each of the 10,101 legal 3 × 3 windows $`v`$ (computation, exact and exhaustive; the minimum is 0 and is attained 590 times). As in Section 3.4, the sum over $`N\times N`$ positions gives $`0\le1692X-972N^2+O(N)`$. So every maximal packing has lower density at least $`972/1692=27/47=0.574\ldots`$.

This is weaker than Theorem 2, but it exceeds Goddard's bound $`6/11=0.545\ldots`$, and the check is small. It may be a good starting point for a formal proof. The reviewer confirmed it with two programs.

## 8 Three cells: packings with a small vertical period

Let $`\rho_h`$ be the least density of a maximal packing by bars of three cells that is invariant under the vertical translation by $`h`$ cells. No horizontal period is assumed.

**Theorem 5 (computer-assisted proof, ANS-403).**

```math
\rho_1=1,\qquad\rho_h=\frac35\quad(2\le h\le8),\qquad\rho_9=\frac{16}{27}.
```

So the conjectured value $`3/5`$ is correct for all vertical periods from 2 to 8, and small examples support the conjecture. The first violation occurs at period 9.

*Upper bounds.* For $`h=1`$ an empty cell would make its whole column empty, so every cell is covered. For $`2\le h\le8`$ use horizontal bars only. In a row of phase $`a`$ cover the cells with $`c+a\equiv0,1,2\pmod5`$. Rows of phases 0 and 2 have no empty column in common. For even $`h`$ alternate the phases 0 and 2, and for odd $`h`$ use $`0,2,\dots,0,2,4`$. Any three cyclically consecutive rows contain a row of phase 0 and a row of phase 2, so the packing is maximal, and its density is $`3/5`$. For $`h=9`$ take the word

```text
HHH..V..V..V..HHH..VVHHH..HHH..V.VV..HHH.VV.V..HHH..HHHVV..HHH..V..V..V..HHHVVVVV
```

of 81 letters and give the cell in column $`x`$ and row $`y`$ the letter with index $`x+36y`$ modulo 81. This is a maximal packing with 16 bars for every 81 cells. It is invariant under 9 steps down, since $`36\cdot9=4\cdot81`$. `verify_pattern.py` checks it.

*Lower bounds.* Scan the packing column by column. For each of the $`h`$ rows record one of five digits: 0 if the cell is covered and no horizontal bar continues to the next column; 1 or 2 if a horizontal bar continues for 1 or 2 more cells; 3 or 4 if the row ends with 1 or 2 empty cells after a covered one. The $`h`$ digits are the state. The rules for the next column define a finite directed graph. For an edge $`e`$ from $`u`$ to $`v`$ let $`c(e)`$ be the number of covered cells in the new column. Suppose that integers $`\Phi(u)`$ satisfy

```math
q\,c(e)-p\,h+\Phi(u)-\Phi(v)\ge0
```

for every edge. Summing along $`T`$ columns shows that $`h`$ rows and $`T`$ columns contain at least $`(p\,hT-O(1))/q`$ covered cells. So the density is at least $`p/q`$. The files `data/certificate_h1.txt` to `data/certificate_h9.txt` contain such integers, and `check_certificate.cpp` checks all edges. $`\square`$

The word of 81 letters was the first counterexample we found. Its density $`16/27=0.5925\ldots`$ is the least for vertical period 9, but not the least of all: $`24/41`$ is smaller.

## 9 How the results were found

This section reports the search. Nothing in it is used in the proofs.

We first looked at $`m=3`$. We read a maximal packing column by column or, for a slanted translation, cell by cell along a staircase. The state is as in Section 8. For packings invariant under a fixed translation this gives a finite graph, and the least density is a minimum mean cycle. We first tested the conjectured value 3/5 with integer costs, +2 for a covered cell and −3 for an empty one. For the vertical periods 1 to 8, and for the translations by $`(1,h)`$ with $`h=1,\dots,8`$, the shortest-path iteration reached a fixed point, so 3/5 cannot be beaten there. For vertical period 9 it had not reached one after 2,000 rounds, and the lowest cost was then −690. Tracing back a cheapest path of 120 columns gave a repeating block of 9 × 81 cells with density 16/27.

We then computed minimum mean cycles for other translations. The translation by 3 cells in one direction and 7 in the other gave density 24/41. These values were read off from the periodic behaviour of the computed minima and have no certificates of their own.

A separate linear program over labelled windows suggested the lower bound. In floating-point arithmetic its value was about 0.58442 both for 4 × 5 and for 5 × 5 windows, and it agreed with 24/41 for 6 × 6 windows (the output of that last run was not saved). The dual solution was then turned into the integer certificate. For this, the equations of the windows with equality were solved exactly in rational numbers.

For $`m=4`$ we used the same kind of linear program with 4 × 4 windows. In floating-point arithmetic its value agreed with $`8/17`$, and an integer certificate was derived from the dual solution. With potentials restricted to sums of functions of single rows and columns the bound was only about 0.447 (floating point).

Two attempts for $`m=3`$ gave nothing. Simulated annealing on small tori did not get below 3/5. Integer programs for period lattices with 36, 41, 46 and 51 cells, without those that have a horizontal or vertical period of at most 8, found no packing below 3/5; all of them were infeasible.

## 10 Earlier work and searches

The conjecture is Conjecture 1 in [G]. We read the author's manuscript in full. It states the bound $`4m/(2m^2+m+1)`$ with an indication of the method but without a detailed proof. Our results do not use it. For the conjectured value it refers to a picture of a packing (Figure 3), which we did not compare with the packing of Section 5. Maximal packings of small density are also called *clumsy packings*. Walzer, Axenovich and Ueckerdt [WAU] prove general theorems for finite sets of polyominoes; we use none of them. According to ANS-403, two later sources treat the case $`m=3`$ as open: a problem posed by C. Tompkins at the 2023 Emléktábla workshop [T], and Miller, O'Connor and Shank in 2024 [MOS].

On 2026-12-24 we made nine web searches with combinations of "Goddard", "mistilings", "clumsy packing", "straight tromino", "minimum density", "maximal packing" and "24/41". We also searched the full text of [WAU] and of the arXiv version of [MOS] (2203.06675) for the conjecture. ANS-403 lists further searches, in web indexes and on GitHub, for the counterexample, and ANS-467 lists two for the value. For $`m=4`$ we made no web searches of our own; ANS-481 lists those of the reviewer, with terms such as "mistiling" and "8/17". At that time, for version 1, these searches found neither the value $`24/41`$, nor an earlier counterexample (there was one, see below), nor an improvement of $`6/11`$, nor a proof for $`m=4`$. These searches were not exhaustive. In particular, the bachelor's thesis of S. Walzer, *Clumsy packings in the grid* (Karlsruhe, 2012), is close to the subject, and we could not obtain it. We do not claim that the results are new.

*Added on 2026-12-26.* A public repository by S. S. Lo [L], created on 2026-12-23, before the first version of this report was published, contains a counterexample to the conjecture for $`m=3`$: a periodic maximal packing of density $`35/59=0.5932\ldots`$. We checked this packing with a separate program. The repository also states the lower bound $`16053/28000=0.5733\ldots`$ for the density, which we did not check. It does not state that $`24/41`$ is the minimum. The searches above did not find it; it was found in the audit [ANS-787](../../reviews/ANS-787-codex-audit-037.md).

## 11 A formal proof in Lean

The folder `lean` contains Lean 4 proofs of Theorem 1 (both packings) and of Theorem 4 (b), in the file `MaximalBarPackings.lean`, and of the lower bound $`27/47`$ of Section 7, in the file `LowerBound2747.lean`, with a common README and checksums. The files use no `sorry` and no `native_decide`, and their theorems depend only on the standard axioms `propext`, `Classical.choice` and `Quot.sound`. The definitions of bars, packings, maximality, periodicity and density are copied without change from the Lean files of AMR-2026-037, so that the statements have the same form as the theorem there on the packings of density $`2m/(m^2+1)`$.

- `theorem1_three` and `theorem1_four` state that there are periodic maximal packings of density $`24/41`$ by bars of three cells and of density $`8/17`$ by bars of four cells. `covered3_iff` states that the packing used for three cells has the covered set $`X`$ given by formula (1).
- `theorem4b` has three parts. There is an injective map from the sequences $`\mathbb N\to\lbrace0,1\rbrace`$ to packings by bars of three cells with covered set $`X`$. Hence the set of these packings is not countable. Every packing by bars of three cells with covered set $`X`$ is maximal and has density $`24/41`$.
- `bound_27_47` states that in every maximal packing by bars of three cells every square of $`N\times N`$ cells contains at least $`(972N^2-8192N)/1692`$ covered cells. Since $`972/1692=27/47`$, `lowerDensity_ge` concludes that the lower density, defined as in the Lean files of AMR-2026-037 as the lower limit of the proportion in the squares with a fixed corner, is at least $`27/47`$. The packing need not be periodic.

The Lean proofs of Theorems 1 and 4 (b) differ from the text in two points.

- *Theorem 1.* Both packings are given by residues: a residue $`c+sr`$ modulo $`n`$ for each cell, and the residues at which horizontal and vertical bars start. The file proves once that such a packing is periodic and maximal and has density equal to the proportion of covered residues, provided that finitely many conditions hold. These are Checks 1, 3 and 4 of Section 2. The conditions are then checked by the Lean kernel for $`n=82`$, $`s=59`$ and for $`n=17`$, $`s=4`$.
- *Theorem 4 (b).* Section 6 makes a choice in every $`4\times4`$ square whose upper left cell has residue 8. The file uses only the squares whose upper left cell is $`(0,8+82k)`$ with $`k\ge0`$, in one row of squares. This is enough for uncountably many packings.

The proof of the bound $`27/47`$ follows Section 7. The file assigns to each cell its label of Section 3.1, shows that every $`3\times3`$ window of a maximal packing is legal, and checks $`J(v)\ge0`$ for all 10,101 legal windows in the Lean kernel. The sum over the positions is done with an explicit error term $`8192N`$ in place of $`O(N)`$. The table $`\varphi`$ is entered as the 72 patterns of `data/certificate_27_47.txt`, extended by the two symmetries. The argument is valid for any table that passes the check, so the Lean statement does not depend on this choice.

Not formalized are Theorems 2 and 3 (the lower bounds $`24/41`$ and $`8/17`$), Theorem 4 (a) and Theorem 5. So the Lean files show that the densities $`24/41`$ and $`8/17`$ are attained and that $`27/47`$ is a lower bound for bars of three cells, not that $`24/41`$ and $`8/17`$ are the minimum densities. On an Apple M4 Max, checking `MaximalBarPackings.lean` took about 6 seconds and 3.3 GB of memory, and checking `LowerBound2747.lean` about 30 seconds and 4.0 GB.

## 12 What remains open

- *Longer bars.* This note does not settle the conjecture for any $`m\ge5`$. We do not know whether $`m=3`$ is the only exception.
- *A proof without a large computation.* The certificate for $`24/41`$ has 229,014 entries and the one for $`8/17`$ has 36,632. We know no short reason for either number.
- *Equality for $`m=4`$.* We have not studied which packings by bars of four cells attain $`8/17`$.
- *A formal proof of the lower bounds.* Theorem 1, Theorem 4 (b) and the weaker lower bound $`27/47`$ have been checked in Lean (Section 11). The lower bounds of Theorems 2 and 3 and the uniqueness in Theorem 4 (a) have not been checked in a proof assistant.
- *Small examples.* For $`m=3`$, the packing of Section 2 repeats after 82 cells and the one of Section 8 after 81. We do not know whether a maximal packing of density below $`3/5`$ can have fewer than 81 cells in a fundamental domain.

## 13 Provenance

- The packings, the certificates for 24/41, 27/47 and 8/17, the proofs in Sections 3.4, 5 and 6 and the programs for Sections 2 to 7: Claude.
- Check of the packing of density 24/41, separate checks of both certificates, review of Section 3.4 and the constant 47: Codex (ANS-467).
- Separate check of the packing and the certificate for 8/17, the constant 46 (as $`30767/680`$), review of Section 6, the repair of step 3 and the two tilings of the frame written out: Codex (ANS-481).
- Check of the packing of density 16/27, the formula with $`x+36y`$, the correction $`\rho_1=1`$ (we had claimed that 3/5 is optimal for all periods up to 8) and the certificates of Section 8: Codex (ANS-403). `check_certificate.cpp` was written by Claude, and its input checks were rewritten by Codex (ANS-415). `make_certificate.cpp` is a shortened version of a program of Codex.
- The Lean files of Section 11: Claude (a separate agent); compiled again by a second Claude agent. Not reviewed.
- This text: Claude. Confirmation review of parts of the text, with proofs of the two remarks at the end of Section 6: Codex (ANS-487).

An earlier draft, reviewed in [ANS-415](../../reviews/ANS-415-codex-paper020.md), had the packing of density 16/27 as its main result. It gave $`16/27`$ as an upper bound and left the minimum density open. The present text replaces it.

## References

- [G] W. Goddard, Mistilings with dominoes, *Discrete Mathematics* 137 (1995), 361–365. Author's manuscript: <https://people.computing.clemson.edu/~goddard/papers/dominoMistiling.pdf>.
- [L] S. S. Lo, jammed-trominoes, repository on GitHub, 2026. <https://github.com/saliou33/jammed-trominoes>.
- [MOS] Miller, O'Connor and Shank, Clumsy packing of polyominoes in finite space, 2024. <https://journals.calstate.edu/pump/article/download/3638/3429/>.
- [T] C. Tompkins, problem in the booklet of the 2023 Emléktábla workshop, page 23 of the file. <https://users.renyi.hu/~emlektab/Eml%C3%A9kt%C3%A1bla14%281%29.pdf>. Cited as found by the reviewer.
- [WAU] S. Walzer, M. Axenovich, T. Ueckerdt, Packing polyominoes clumsily, *Computational Geometry* (2014). <https://doi.org/10.1016/j.comgeo.2013.08.011>.

## Changes

- 2026-12-26 (addition, no new version): the paragraph on the repository [L] in Section 10, and sentences on it in the abstract, in the status and at the record of the searches. The theorems and their proofs are unchanged.
- 2026-12-25 (version 3): a Lean proof of the lower bound $`27/47`$ of Section 7 (`lean/LowerBound2747.lean`), described in Section 11; the open problem on a formal proof updated accordingly. The theorems and their proofs are unchanged.
- 2026-12-25 (version 2): a Lean proof of Theorem 1 and of Theorem 4 (b) (folder `lean`, new Section 11); the open problem on a formal proof restricted to the lower bounds; Sections 11 and 12 renumbered as 12 and 13. The theorems and their proofs are unchanged.
- 2026-12-24 (version 1): first version.
