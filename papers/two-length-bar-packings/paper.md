# Maximal packings of the square grid by horizontal bars of one length and vertical bars of another

2026-12-24 (version 2). Version 2 adds a Lean proof of Theorems 1 and 2 (`lean/`, Section 12). The theorems, the proofs in the text, the certificates and the programs are those of version 1.

> **Status.** AMR-2026-050. Written by an AI system (Anthropic Claude). The mathematical content was checked by a second AI system (OpenAI Codex) in the form of three working notes that were written before this text. [ANS-533](../../reviews/ANS-533-codex-tromino-ab.md) found Theorems 1 and 4 proved; for the certificates of Theorem 4 it wrote its own program before it looked at ours. [ANS-547](../../reviews/ANS-547-codex-tromino-a2.md) found Theorem 2 proved. [ANS-572](../../reviews/ANS-572-codex-bars-ab.md) found Theorem 3 proved, and Theorem 2 once more; its own program for the certificates of Theorem 3 was written after it had read our note. For Theorems 3 and 4 "proved" is meant in the sense of a computer-assisted proof. A confirmation review of this text, [ANS-577](../../reviews/ANS-577-codex-050-confirm.md), checked the parts that are not in the notes or were rewritten, and found them correct: the comparison at the end of Section 2, Lemma 6 and its use at the end of Section 5, the proof of Theorem 4 with the constant $C$, and the agreement of this status with the earlier reports. It also ran all programs. It found one gap, in a test and not in a proof: `check_packings.py` no longer tested the packing V itself for $b=10,11,12$. The test was put back with the code given in the report. After the review only this program, one row of the table in Section 8, the statements about the review status, the provenance and the list of hashes were changed, and these changes were not reviewed. The review was not a full audit of the text. It did not cover the numerical evidence in Section 7, the literature searches or the citations, and no second system has checked these. Version 2 adds a proof of Theorems 1 and 2 in Lean 4 (Section 12), which was not reviewed; Theorems 3 and 4 are not formalized. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed; Section 9 says what was searched.

## Abstract

Place horizontal bars of $a$ cells and vertical bars of $b$ cells on the square grid without overlap, so that no further bar can be added. Let $d(a,b)$ be the minimum density of the covered cells. For $a=b$ the value is $2a/(a^2+1)$ if $a\ge4$ and $24/41$ if $a=3$, by two earlier reports. Here we treat $a\ne b$. For all $a,b\ge2$ we give a packing of density $(a+b)/(ab+1)$. We show that this is the minimum if $a,b\ge4$ and the ratio $a/b$ is between $1/2$ and $2$, and also if $a,b\ge5$ and the ratio is between $1/5$ and $5$. The proof is computer-assisted: two finite certificates, made of tables of integers, cover these infinitely many pairs. A separate certificate gives $d(3,4)=7/13$. For $a=2$ the formula fails for every $b\ge2$: a short proof by hand gives $d(2,b)=b/(2b-1)$. We conjecture that for $a,b\ge3$ the pair $(3,3)$ is the only exception.

## 1 The problem and the results

Let $a,b\ge2$. A *horizontal bar* is a set of $a$ consecutive cells in a row of $\mathbb Z^2$, and a *vertical bar* is a set of $b$ consecutive cells in a column. A *packing* is a set of pairwise disjoint bars. It is *maximal* if no horizontal and no vertical bar can be added. Equivalently, no row contains $a$ consecutive empty cells and no column contains $b$ consecutive empty cells. Let $d(a,b)$ be the smallest lower density of the covered cells in a maximal packing. Transposition gives $d(a,b)=d(b,a)$.

**Theorem 1 (proof; also in Lean, see Section 12).** For all $a,b\ge2$,

```math
d(a,b)\le\min\left(\frac{a+b}{ab+1},\ \frac{a}{2a-1},\ \frac{b}{2b-1}\right).
```

**Theorem 2 (proof; also in Lean, see Section 12).** $d(2,b)=b/(2b-1)$ for every $b\ge2$, and $d(a,2)=a/(2a-1)$ for every $a\ge2$.

**Theorem 3 (computer-assisted proof).** $d(a,b)=(a+b)/(ab+1)$ in each of the following cases:

1. $a,b\ge4$ and $1/2\le a/b\le2$;
2. $a,b\ge5$ and $1/5\le a/b\le5$.

**Theorem 4 (computer-assisted proof).** $d(3,4)=7/13$ and $d(4,5)=3/7$. More precisely, in every maximal packing every square of $N\times N$ cells contains at least $\frac7{13}N^2-23N$ covered cells for $(a,b)=(3,4)$, and at least $\frac37N^2-38N$ for $(4,5)$.

Both values in Theorem 4 are $(a+b)/(ab+1)$. The pair $(4,5)$ is also a case of Theorem 3. Its certificate has a different form and was made separately.

**What is known and what is not.** For $a\le b$:

| Pairs | $d(a,b)$ | Basis |
|---|---|---|
| $a=2$, all $b$ | $b/(2b-1)$ | Theorem 2, proof by hand |
| $(3,3)$ | $24/41$ | [AMR-2026-020](../maximal-bar-packings/paper.md), computer-assisted |
| $(3,4)$ | $7/13$ | Theorem 4, computer-assisted |
| $a=3$, $b\ge5$ | unknown, at most $(b+3)/(3b+1)$ | Theorem 1; for $b\le8$ see Section 7 |
| $a=b\ge4$ | $2a/(a^2+1)$ | [AMR-2026-037](../goddard-bar-packings/paper.md), and again Theorem 3 |
| $a=4$, $5\le b\le8$ | $(b+4)/(4b+1)$ | Theorem 3 |
| $a=4$, $b\ge9$ | unknown, at most $(b+4)/(4b+1)$ | Theorem 1 |
| $a\ge5$, $a<b\le5a$ | $(a+b)/(ab+1)$ | Theorem 3 |
| $a\ge5$, $b>5a$ | unknown, at most $(a+b)/(ab+1)$ | Theorem 1 |

**Conjecture 5.** $d(a,b)=(a+b)/(ab+1)$ for all $a,b\ge3$ except $(a,b)=(3,3)$.

## 2 Two families of packings: proof of Theorem 1

**The packing S.** Let $q=ab+1$. Give the cell in row $r$ (counted downwards) and column $c$ the residue $c+ar$ modulo $q$. Take all horizontal bars whose first cell has residue $0$ and all vertical bars whose top cell has residue $a$. They cover the residues

```math
0,1,\dots,a-1\qquad\text{and}\qquad a,2a,\dots,ba .
```

These $a+b$ residues are different. So the residue of a covered cell determines the direction of its bar and its position in it, and two different bars are disjoint.

In a row the residue grows by 1 at each step. The covered residues are $0,1,\dots,a,2a,3a,\dots,ba$, and then comes $q\equiv0$. Neighbours in this list differ by at most $a$, so there are at most $a-1$ consecutive empty cells.

In a column the residue grows by $a$ at each step. Multiplication by $-b$ turns this step into $1$, because $-ab\equiv1$. It maps $ja$ to $j$ for $1\le j\le b$, it maps $j$ to $(a-j)b+1$ for $1\le j\le a-1$, and it fixes $0$. The images are $0,1,\dots,b$ and $b+1,2b+1,\dots,(a-1)b+1$, and then comes $q\equiv0$. Neighbours differ by at most $b$, so there are at most $b-1$ consecutive empty cells. The packing is maximal, and its density is $(a+b)/q$.

**The packing V.** Use vertical bars only. In even columns cover the rows $0,\dots,b-1$ modulo $2b-1$, and in odd columns the rows $b-1,\dots,2b-2$. Each empty run in a column has $b-1$ cells. The empty rows are $b,\dots,2b-2$ in even columns and $0,\dots,b-2$ in odd columns. These sets are disjoint, so no two neighbouring cells of a row are empty. As $a\ge2$, the packing is maximal. Its density is $b/(2b-1)$. The transposed packing for $(b,a)$ gives $a/(2a-1)$. $\square$

**Which bound is smaller.** We have

```math
b(ab+1)-(a+b)(2b-1)=(b-1)\bigl((a-2)(b-1)-2\bigr).
```

For $a=2$ this is $-2(b-1)<0$, so V has smaller density than S for every $b\ge2$. For $a,b\ge3$ it is at least $0$, with equality only for $(3,3)$. The same holds with $a$ and $b$ exchanged. So for $a,b\ge3$ the minimum in Theorem 1 is $(a+b)/(ab+1)$.

## 3 Horizontal bars of two cells: proof of Theorem 2

The upper bound is the packing V. For the lower bound take a maximal packing for $(2,b)$.

(i) No two neighbouring cells of a row are both empty, since a horizontal bar would fit.

(ii) No $b$ consecutive cells of a column are all empty.

Map every empty cell to its right neighbour. By (i) this neighbour is covered. The map is injective, and its image is the set of covered cells whose left neighbour is empty.

Every bar has a cell that is not in the image. In a horizontal bar this is the right cell. The left neighbours of the cells of a vertical bar are $b$ consecutive cells of a column, and by (ii) they are not all empty. So the image contains at most half of the cells of a horizontal bar and at most $b-1$ of the $b$ cells of a vertical bar. As $1/2\le(b-1)/b$, this is in both cases at most the fraction $(b-1)/b$.

Now take a square of $N\times N$ cells with $X$ covered and $E$ empty cells.

- An empty cell in the last column is mapped out of the square.
- Every other empty cell is mapped to a covered cell of the square. A bar that lies in the square receives at most $(b-1)/b$ of its size. A bar with $c$ cells in the square, cut by the border, receives at most $c$, which exceeds $(b-1)c/b$ by $c/b<1$.
- At most $2N$ vertical bars are cut by the upper or lower border.
- A horizontal bar cut by the left border has its cell in the first column, and this cell receives nothing.
- A horizontal bar cut by the right border has its cell in the last column. So in each row the last cell is either empty or belongs to such a bar or neither, and together these two cases contribute at most $N$.

Hence $E\le\frac{b-1}bX+3N$. With $X+E=N^2$ this is

```math
(2b-1)X\ge b(N^2-3N),
```

and the lower density is at least $b/(2b-1)$. The second statement follows by transposition. $\square$

## 4 The formula as an inequality with separate terms for a and b

From here on we write $A=a-1$ and $B=b-1$.

**Types.** Mark every cell of a maximal packing with one of seven types: `.` for an empty cell; `<`, `=`, `>` for the first, an inner and the last cell of a horizontal bar; `^`, `|`, `v` for the top, an inner and the bottom cell of a vertical bar.

**Clocks.** Some cells also get a number $x$, their *clock*.

- An empty cell at which $k$ consecutive empty cells of its row end (counted from the left, the cell included) has $x=A-k$. As the packing is maximal, $0\le x\le A-1$.
- The $j$-th cell of a horizontal bar has $x=a-j$.
- The cells of vertical bars have no clock.

**The row cost.** For a cell $z$ with right neighbour $z^+$ let $\gamma(z)$ be the sum of

- $2A$, if $z$ and $z^+$ are covered and belong to different bars;
- $2x$, if $z$ is empty, with clock $x$, and $z^+$ is covered;
- $-2A$, if $z^+$ is `<`, and $-A$, if $z^+$ is `^` or `v`.

Let $\gamma'$ be the same function for the transposed packing. That packing has horizontal bars of $b$ and vertical bars of $a$ cells, so $a$ and $b$ are exchanged in its definition.

**Lemma 6 (proof).** For all $a,b\ge2$ there is a number $c_1(a,b)$ with the following property. Let $Q$ be a square of $N\times N$ cells, $Q'$ the transposed square and $X$ the number of covered cells in $Q$. Then

```math
\Bigl|\frac1a\sum_{z\in Q}\gamma(z)+\frac1b\sum_{z\in Q'}\gamma'(z)-\frac2{ab}\bigl((ab+1)X-(a+b)N^2\bigr)\Bigr|\le c_1(a,b)N .
```

*Proof.* We write $O(N)$ for errors that are at most $N$ times a number that depends only on $a$ and $b$. Let $X_h$ and $X_v$ be the numbers of cells in $Q$ covered by horizontal and by vertical bars, and $E=N^2-X$. Consider the pairs $(z,z^+)$ with $z\in Q$. Let $h$ and $i$ be the numbers of pairs in which $z^+$ is `<`, and in which it is `=` or `>`. Let $k$ be the number of pairs of covered cells of different bars, $\varrho$ the number of pairs with $z$ empty and $z^+$ covered, and $u$ the number of pairs in which $z^+$ is `^` or `v`.

The cells $z^+$ are the cells of $Q$ shifted by one. So $h+i=X_h+O(N)$ and $k+\varrho+i=X_h+X_v+O(N)$, hence $k+\varrho-h=X_v+O(N)$. If $z$ is empty and $z^+$ is covered, an empty run of $A-x$ cells ends at $z$. These lengths add up to $E+O(N)$. Each vertical bar has $b$ cells and two ends, so $u=\frac2bX_v+O(N)$. Together,

```math
\sum_{z\in Q}\gamma(z)=2Ak+2(A\varrho-E)-2Ah-Au+O(N)=2AX_v-\frac{2A}bX_v-2E+O(N)=\frac{2AB}bX_v-2E+O(N).
```

For the transposed packing we get $\frac{2AB}aX_h-2E+O(N)$. Divide the first sum by $a$, the second by $b$ and add them. The result is

```math
\frac{2AB}{ab}X-\frac{2(a+b)}{ab}(N^2-X)+O(N),
```

and $AB+a+b=ab+1$. $\square$

So the bound $(a+b)/(ab+1)$ follows if the left-hand sums are at least $-O(N)$. The first sum, $\frac1a\sum\gamma$, contains $a$ but $b$ only through the packing, and in the second sum it is the other way round. This is why one certificate can serve many pairs.

## 5 One certificate for all pairs with bounded ratio: proof of Theorem 3

Let $a,b\ge4$.

**Strips and steps.** Take three consecutive rows and read them from left to right. The *state* at a column consists, for each of the three rows, of the type $p$ of the previous cell, the type $c$ of the present cell and the clock $x$ of the present cell. A *step* goes from the state at one column to the state at the next. In each row it obeys the following rules.

- After `<` or `=` comes `=` if $x\ge2$ and `>` if $x=1$. The clock goes down by 1.
- After an empty cell comes an empty cell with the clock $x-1$, but only if $x\ge1$; or `<` with the clock $A$; or `^`, `|`, `v`.
- After `>`, `^`, `|`, `v` comes an empty cell with the clock $A-1$; or `<` with the clock $A$; or `^`, `|`, `v`.

In each column of three cells the vertical bars must fit: a cell is `^` or `|` exactly if the cell below it is `|` or `v`. The column `^`, `|`, `v` is not allowed, as it would be a bar of three cells. These rules contain $a$ but not $b$. Every strip of a maximal packing with $b\ge4$ obeys them. The converse is not needed.

A clock is *free* if $p$ and $c$ are both `.` or both `=`. All other clocks have one of the *fixed* values $0$ (for `>`), $A-1$ (for the first cell of an empty run and the second cell of a bar) and $A$ (for `<`). A free clock lies between $0$ and $A-2$. The *cost* of a step is the sum of the three values $\gamma$ of its rows.

**The certificate.** There are two certificates, one for $r=2$ and $L=4$ and one for $r=5$ and $L=5$. Each consists of four kinds of tables of integers.

- $\varphi_0$ gives an integer for each pattern of $3\times3$ types. It is invariant under the reflections left–right and up–down, and it changes its sign under the transposition TR. The types are changed accordingly; for example, TR exchanges `<` and `^`.
- $\psi$ gives an integer for each pattern and is invariant under the two reflections. Under TR nothing is required.
- $F_0$ and $F_1$ are functions of a state. For given types $p,c$ of the three rows and given classes of the differences of the clocks they have the form $c_0+c_MA+\sum c_jx_j$, summed over the rows with a free clock. A *class* is the difference cut off at $\pm K$, so for $K=1$ only its sign counts.
- $S_0$ and $S_1$ are functions of two neighbouring rows of a step. For given types $p$, $c$ and next types, and a given class of the difference of the two clocks, they have the same form.

The index $0$ stands for the ratio $a/b=1/r$ and the index $1$ for $a/b=r$. Let $\tau_0=1/r$ and $\tau_1=r$. For a step $e$ from the state $s$ to the state $s'$ with the pattern $p$ of its three columns of types, let

```math
f_i(e)=D\,\mathrm{cost}(e)+a\varphi_0(p)+r\psi(p)-r\tau_i\,\psi(\mathrm{TR}\,p)+S_i(\text{upper two rows})-S_i(\text{lower two rows})+F_i(s)-F_i(s').
```

| | $r=2$ | $r=5$ |
|---|---:|---:|
| Smallest length $L$ | 4 | 5 |
| Common denominator $D$ | 720,000 | 1,440,000,000 |
| Cut-off $K$ for differences of clocks | 1 | 2 |
| Entries of $\varphi_0$, $\psi$, $F$, $S$ | 5,324, 10,660, 4,598, 3,650 | 5,324, 10,660, 6,534, 3,942 |

**Proposition 7 (computation, exact and exhaustive).** (a) For $L\le a\le10$, for $i=0,1$ and for every step that obeys the rules, $f_i(e)\ge0$. (b) Let $a=11$. If a step $e$ is shrunk to a step $e'$ for $a=10$ as described below, then $f_i(e)-f_i(e')\ge0$. For each certificate these are 516,874 comparisons, two for each of 258,437 pairs of steps.

| $a$ | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
|---|---:|---:|---:|---:|---:|---:|---:|
| conditions (two for each step) | 64,928 | 85,182 | 111,088 | 143,450 | 183,072 | 230,758 | 287,312 |
| with $f_i=0$, $r=2$ | 1,692 | 1,054 | 1,164 | 1,446 | 1,832 | 2,340 | 2,990 |
| with $f_i=0$, $r=5$ | – | 924 | 695 | 827 | 991 | 1,187 | 1,419 |

The minimum is 0 in each case, and also in (b).

**Shrinking.** This is the argument of AMR-2026-037, with the table $S$ added. Let $a\ge11$, so $A\ge10$, and let $e$ be a step from the state $s$ to the state $s'$. Consider the points $0$, $A-1$ and the free clocks of $s$. These are at most five points, so there are at most four gaps between neighbouring points. Their sum is $A-1\ge9>4\cdot2$. So there are neighbouring points $y<y'$ with $y'-y\ge3$. Choose such a gap. Replace $A$ by $A-1$ and lower every clock of $s$ that is at least $y'$ by 1. This gives a step $e'$ for bars of $a-1$ cells with the same types and the same classes.

- *The clocks stay in their ranges.* The fixed values $0,A-1,A$ become the fixed values for $A-1$. A free clock that is lowered was at least 3 and at most $A-2$. A free clock that is not lowered is at most $y\le A-4$.
- *The classes of $s$ stay.* The difference of two clocks does not change if both or neither are lowered. If one is lowered, the difference was at least 3 and is now at least 2 in absolute value, with the same sign, and $K\le2$. This also covers the classes in $S_i$, which belong to the clocks of $s$.
- *The same next types are possible.* The rules distinguish only the cases $x=0$, $x=1$ and $x\ge2$. A lowered clock was at least 3 and is now at least 2.
- *The classes of $s'$ stay.* A clock of $s'$ either continues a clock of $s$ and equals $x-1$, or it is new and equals $A-1$ or $A$. For two continuing clocks the difference is the same as in $s$. For two new clocks it does not change. If a continuing clock was fixed in $s$, it equals $A-1$ or $A-2$ in $s'$ and is lowered together with a new one. If it was free in $s$ and was lowered, its difference to a new clock stays too. If it was free and was not lowered, it is at most $A-5$ in $s'$; this includes the clock $0$ of a cell `>`. Then the difference is at least 4, and afterwards it is at least 3.

**Proposition 8 (computer-assisted proof).** For every $a\ge L$, for $i=0,1$ and for every step $e$ that obeys the rules, $f_i(e)\ge0$.

*Proof.* For $a\le10$ this is Proposition 7 (a). Let $a\ge11$. Choose a gap and shrink $e$ to $e'$. By induction $f_i(e')\ge0$, so it is enough to show $f_i(e)\ge f_i(e')$.

For fixed types and classes, $f_i$ is a function of degree one in $A$ and the free clocks of $s$, with fixed coefficients. So $f_i(e)-f_i(e')$ depends only on the types, the classes and the set of clocks that are lowered. It does not depend on the sizes of the gaps.

Every such combination already occurs for $a=11$. To see this, shorten every gap that was not chosen and is larger than 2 to 2. There are at most three such gaps, so the gaps that were not chosen now add up to at most 6. Give the chosen gap the size that makes the total 9; it is at least 3. (If it has to grow, let it grow first, so that $A$ never falls below 10.) These changes consist of shrinking steps as above and of their inverses, always at gaps that are at least 3 before shrinking. So the types, the classes and the set of clocks above the chosen gap stay the same, and we have a step for $A=10$. For it the difference is not negative by Proposition 7 (b). $\square$

**All ratios between the two ends.** Let $1/r\le a/b\le r$ and $a,b\ge L$. Choose $\lambda\in[0,1]$ with $a/b=\lambda\tau_0+(1-\lambda)\tau_1$ and let $f=\lambda f_0+(1-\lambda)f_1$. By Proposition 8, $f\ge0$ for every step in a strip of three rows. In $f$ the terms with $\varphi_0$ and $\psi$, divided by $a$, are

```math
\Phi_{a,b}(p)=\varphi_0(p)+\frac ra\psi(p)-\frac rb\psi(\mathrm{TR}\,p),
\qquad\text{and}\qquad
\Phi_{b,a}(\mathrm{TR}\,p)=-\Phi_{a,b}(p).
\tag{1}
```

The second equation holds because $\varphi_0(\mathrm{TR}(p))=-\varphi_0(p)$ and TR is its own inverse.

**From the strips to the plane.** Let $\mathcal P$ be a maximal packing for $(a,b)$ and $\mathcal P'$ its transpose. $\mathcal P'$ is a maximal packing for $(b,a)$, and $b/a$ also lies between $1/r$ and $r$. So there is a function $f'\ge0$ for its strips, which is made in the same way with $a$ and $b$ exchanged. For a position $z=(r,c)$ let $f(z)$ be the value for the step from column $c$ to column $c+1$ in the strip with the upper row $r$. Take a square $Q$ of $N\times N$ positions and the transposed square $Q'$. Then

```math
0\le\frac1a\sum_{z\in Q}f(z)+\frac1b\sum_{z\in Q'}f'(z).
\tag{2}
```

For fixed $a$ and $b$ there are finitely many states, so all functions in $f$ and $f'$ are bounded by a number that depends only on $a$ and $b$. If such a function is summed over $Q$ and over a translate of $Q$ by a fixed vector, the two sums differ by $O(N)$. We go through the parts of (2).

- *The cost.* It is the sum of $\gamma$ over three rows. By Lemma 6 the two costs together give $\frac{6D}{ab}\bigl((ab+1)X-(a+b)N^2\bigr)+O(N)$.
- *The patterns.* The pattern of $\mathcal P$ at a cell and the pattern of $\mathcal P'$ at the transposed cell are related by TR. By (1) their contributions cancel. What remains comes from a translation of the square and is $O(N)$.
- *The table $F$.* In each strip the terms $F(s)-F(s')$ cancel except at the two ends. There are $N$ strips in each direction, so $O(N)$ remains.
- *The table $S$.* The lower two rows of a strip are the upper two rows of the next strip. So the two sums of $S$ differ by a translation by one row, and $O(N)$ remains.

Hence $(ab+1)X\ge(a+b)N^2-c(a,b)N$ with a number $c(a,b)$ that depends neither on the packing nor on the square. The lower density is at least $(a+b)/(ab+1)$. With Theorem 1 this proves Theorem 3. $\square$

We do not give an explicit value of $c(a,b)$.

## 6 The pairs (3,4) and (4,5): proof of Theorem 4

Here strips of $h$ rows are used, with $h=3$ for $(4,5)$ and $h=4$ for $(3,4)$. Let $P/Q=(a+b)/(ab+1)$ in lowest terms. A state consists of the $h$ types of the previous column and, for the present column, of the number of the empty cell in its run, the position in the horizontal bar, or the type of a cell of a vertical bar. A step must respect the lengths of the horizontal bars and the bound $a-1$ for empty runs. Each column must be possible as a part of a column with vertical bars of $b$ cells and empty runs of at most $b-1$ cells. For the transposed packing $a$ and $b$ are exchanged.

A certificate consists of tables $F_1$ and $F_2$ on the states of both kinds, of a table $\varphi$ of $3\times3$ patterns that is invariant under the two reflections, and for $(3,4)$ of a table $S$ on the steps of strips of $h-1$ rows. A step has $h-2$ patterns $p_1,\dots,p_{h-2}$, one below the other. Let $\mathrm{cov}$ be the number of covered cells in its present column, and

```math
\begin{aligned}
f_1&=D(Q\,\mathrm{cov}-hP)+F_1(s)-F_1(s')-\sum_j\varphi(p_j)+S(\text{lower }h-1\text{ rows})-S(\text{upper }h-1\text{ rows}),\\
f_2&=F_2(s)-F_2(s')+\sum_j\varphi(\mathrm{TR}\,p_j).
\end{aligned}
```

**Proposition 9 (computation, exact and exhaustive).** For all states and steps that the rules allow, $f_1\ge0$ for $(a,b)$ and $f_2\ge0$ for $(b,a)$.

| | $(4,5)$ | $(3,4)$ |
|---|---:|---:|
| Height $h$ | 3 | 4 |
| Common denominator $D$ | 1,000 | 120,000 |
| States for $f_1$ / $f_2$ | 1,861 / 2,758 | 6,981 / 12,839 |
| Steps for $f_1$ / $f_2$ | 19,576 / 25,770 | 111,010 / 163,505 |
| Steps with value 0 for $f_1$ / $f_2$ | 403 / 489 | 1,264 / 1,240 |
| $\max F_1-\min F_1$ | 124,241 | 14,728,182 |
| $\max F_2-\min F_2$ | 146,855 | 10,644,186 |
| $\max\lvert\varphi\rvert$ | 117,980 | 6,233,964 |
| $\max\lvert S\rvert$ | 0 | 9,197,232 |

*Proof of Theorem 4.* If $|g|\le G$, the sums of $g$ over a square of $N\times N$ positions and over its translate by $(t_1,t_2)$ differ by at most $2(|t_1|+|t_2|)GN$. Add $f_1$ over all positions of the square for the packing and $f_2$ over the transposed square for the transposed packing.

- The covered cells give $hX$ with an error of at most $\sum_{j<h}2jN=h(h-1)N$.
- $F_1$ and $F_2$ leave only the ends of the strips, at most $(\max F_i-\min F_i)N$ each.
- The two sums of $S$ differ by a translation by one row, which gives at most $2N\max|S|$.
- The $j$-th patterns ($j=0,\dots,h-3$) of the two directions cancel up to a translation by $(j+1,-j-1)$, which gives at most $4(j+1)N\max|\varphi|$. Together this is $2(h-1)(h-2)N\max|\varphi|$.

So $X\ge\frac PQN^2-CN$ with

```math
C=h-1+\frac{(\max F_1-\min F_1)+(\max F_2-\min F_2)+2(h-1)(h-2)\max|\varphi|+2\max|S|}{DQh}.
```

This is $C=\frac{32709}{875}<38$ for $(4,5)$ and $C=\frac{28603}{1300}<23$ for $(3,4)$. The upper bounds are in Theorem 1. $\square$

## 7 Evidence for the conjecture, and its limits

Nothing in this section is a proof.

**Linear programs in floating-point arithmetic.** For a fixed pair and a fixed height of the strips, the best bound of this kind is the value of a linear program.

- Height 3, pairs $3\le a\le b\le8$: the value agrees with $(a+b)/(ab+1)$, to about eight digits, for the 15 pairs with $a\ge4$. Theorem 3 now covers all of these.
- For $a=3$ height 3 is not enough. The differences are:

| Pair | Value at height 3 | $(a+b)/(ab+1)$ |
|---|---:|---:|
| $(3,3)$ | 0.57447 | 0.60000 (the minimum is $24/41=0.58537$) |
| $(3,4)$ | 0.52941 | 0.53846 |
| $(3,5)$ | 0.49515 | 0.50000 |
| $(3,6)$ | 0.47107 | 0.47368 |
| $(3,7)$ | 0.45324 | 0.45455 |
| $(3,8)$ | 0.43949 | 0.44000 |

- At height 4 the value agrees with the formula, to about seven digits, for $(3,5)$, $(3,6)$, $(3,7)$ and $(3,8)$. These four pairs have no exact certificate.

**Search for counterexamples.** A program computed the minimum density among the maximal packings that are invariant under one translation $(p,q)$ with $p,q\ge1$. The ranges were $p+q\le9$ for $(3,4)$, $p+q\le8$ for $(3,5)$, and $p+q\le7$ for $(3,6)$ and $(4,5)$. For $(3,5)$ the run with $(p,q)=(7,1)$ did not converge and is left out. No density below $(a+b)/(ab+1)$ appeared. These runs have not been checked by a second program.

**Large ratios.** We also tried to remove the bound on the ratio in Theorem 3. The linear program for all $a,b\ge5$ at once, with tables of the same kind and clock differences cut off at $\pm1$ or $\pm2$, has no solution within numerical accuracy. The part with one length equal to 5 and the other arbitrarily large has no solution by itself. For the single pairs $(16,5)$, $(30,5)$ and $(60,5)$ there are solutions, the last one only with a finer division of the clock differences. So this is a limit of the form of the certificate and no evidence against the conjecture.

## 8 The programs and their results

All programs use only the standard library of Python 3 and compute with integers and fractions. They are run from the folder `programs`.

| Command | What it does | Time |
|---|---|---:|
| `check_ratio.py ../data/certificate_ratio2.txt ../data/certificate_ratio5.txt` | Proposition 7 for both certificates | 38 s |
| `test_ratio.py` | tests of `check_ratio.py` | 58 s |
| `check_pair.py ../data/certificate_4_5.txt`, and with `certificate_3_4.txt` | Proposition 9 | 1 s |
| `test_pair.py ../data/certificate_4_5.txt`, and with `certificate_3_4.txt` | tests of `check_pair.py`, constants $C$ | 38 s |
| `check_packings.py` | the packings S and V; the steps of Section 3 on V for $b\le12$ and on other examples | 2 s |

The proofs need only `check_ratio.py` and `check_pair.py`, and the constants $C$. The certificates were found with floating-point linear programs and then turned into integers. The checkers do not use those programs, but they have the same author.

**Tests on real packings.** For 17 pairs $(a,b)$ and 34 maximal packings of a torus, `test_ratio.py` builds all states from the bars. The sum of $bf$ over the packing plus the sum of $af'$ over the transposed packing was exactly $6D((ab+1)X-(a+b)\cdot\text{cells})$, and no value was negative. For the packings S both sides were 0. `test_pair.py` does the same for 13 packings for each of its two pairs.

**Without the shrinking argument.** The inequality $f_i\ge0$ was also checked directly for $a=11$, $12$ and $14$, for both certificates.

**Controls.** Changing one value of $\varphi_0$, $\psi$, $F$ or $S$, changing a coefficient of $A$ in $F$, asking for a slightly larger bound, or replacing $r$ by $r+1$ produced negative values for both certificates. The corresponding controls for `check_pair.py`, and deleting a state, were also detected. If one bar is removed from S or V, the packing is no longer maximal, and the program notices this.

## 9 Earlier work and searches

The problem with $a=b$ goes back to Gyárfás, Lehel and Tuza [GLT] for $a=2$ and to Goddard [G] for general $a$; the history is in AMR-2026-020 and AMR-2026-037. Maximal packings of small density are also called *clumsy packings*. Walzer, Axenovich and Ueckerdt [WAU] study them for any finite set of polyominoes, so the set of one horizontal and one vertical bar belongs to their general setting. In the copy that we have we found no statement about this set. The slides [AUW] of a talk on that work ask as open questions which set of polyominoes of a given size has the smallest density, and what happens if rotations are allowed. Miller, O'Connor and Shank [MOS] study finite boards.

On 2026-12-24 we searched for the case $a\ne b$.

- Seven web searches, with combinations of "maximal packing", "clumsy packing", "straight polyominoes", "different lengths", "jammed", "k-mers" and the formula $(a+b)/(ab+1)$.
- Four searches in DataCite for the same subject, two of them in titles only. They returned two works on clumsy packings: a preprint version of [MOS] and one on packings of graphs.
- All 561 records in DataCite whose author is "Mutuo Research AI scientist", with 297 different titles. We searched the titles and descriptions for a list of words that included "polyomino", "domino", "tiling", "rods", "bars", "jammed", "saturated" and "square lattice". Nothing on this subject appeared.

None of these searches found a value or a bound for $a\ne b$. They were not exhaustive. The bachelor's thesis of S. Walzer, *Clumsy packings in the grid* (Karlsruhe, 2012), is close to the subject, and we could not obtain it. We therefore do not claim that the results are new.

## 10 What remains open

- The pairs marked "unknown" in Section 1.
- A certificate, or a proof by hand, that does not need a bound on $a/b$.
- A proof that can be read. The proof of Theorem 2 is short; we know nothing similar for $a,b\ge3$.
- An explanation of the exception $(3,3)$.
- The packings with equality. We have not studied them.

## 11 Provenance

- The problem with two lengths, the packings, the proofs, the certificates and the programs: Claude.
- Separate check of the certificates for $(3,4)$ and $(4,5)$ with its own program, the bounds for squares in Section 6 written out in full, and the exact values of the constants $C$: Codex (ANS-533).
- Check of the proof of Theorem 2, including the term $3N$: Codex (ANS-547, ANS-572).
- Check of Theorem 3 with a program of its own, and a written-out form of the shrinking argument for the clocks of the next state: Codex (ANS-572).
- Confirmation review of parts of this text and of the programs, and the code that puts back the missing test in `check_packings.py`: Codex (ANS-577).
- The Lean proof of Theorems 1 and 2 (version 2): Claude.
- This text: Claude.

## 12 The Lean proof of Theorems 1 and 2

The file `lean/BarPackings.lean` contains a proof of Theorems 1 and 2 in Lean 4 with Mathlib, without `sorry` and with the standard axioms only. Theorems 3 and 4 and Conjecture 5 are not formalized, nor are the lemmas and propositions of Sections 4 to 6.

**The form of the statements.** The density $d(a,b)$ is not defined in Lean. Both theorems are stated as inequalities for the number $X$ of covered cells in every square of $N\times N$ cells.

- Theorem 1: for all $a,b\ge2$ there is a maximal packing with $(ab+1)X\le(a+b)N^2+(a+b)(ab+1)N$ for every square, one with $(2b-1)X\le bN^2+b(2b-1)N$, and one with $(2a-1)X\le aN^2+a(2a-1)N$.
- Theorem 2: for $b\ge2$ every maximal packing for $(2,b)$ has $(2b-1)X\ge b(N^2-3N)$ for every square, and some maximal packing satisfies the second inequality above; the same for $(a,2)$, by transposition.

The values of the densities follow with $N\to\infty$. This last step is not in Lean.

**Two differences from the text.** For the packing S, Section 2 shows that the columns have no long empty run by multiplying the residues by $-b$; the Lean proof uses a direct case distinction on the residue. In the lower bound, Section 3 estimates the number of vertical bars cut by the border by $2N$ for the whole square; the Lean proof counts column by column, with at most two such bars in each column. The term $3N$ is the same.

The folder `lean` has its own README, with the correspondence of the definitions and the versions of Lean and Mathlib.

## References

- [AUW] M. Axenovich, T. Ueckerdt, S. Walzer, Clumsy packings with polyominoes, slides of a talk, without a date in our copy. <https://kam.mff.cuni.cz/workshops/mcw/work19/axenovich.pdf>.
- [G] W. Goddard, Mistilings with dominoes, *Discrete Mathematics* 137 (1995), 361–365. Author's manuscript: <https://people.computing.clemson.edu/~goddard/papers/dominoMistiling.pdf>.
- [GLT] A. Gyárfás, J. Lehel, Zs. Tuza, Clumsy packing of dominoes, *Discrete Mathematics* 71 (1988), 33–46. Not read by us.
- [MOS] E. Miller, M. O'Connor, N. Shank, Clumsy packing of polyominoes in finite space, 2024. <https://journals.calstate.edu/pump/article/download/3638/3429/>.
- [WAU] S. Walzer, M. Axenovich, T. Ueckerdt, Packing polyominoes clumsily, *Computational Geometry* 47 (2014), 52–60. <https://doi.org/10.1016/j.comgeo.2013.08.011>.

## Changes

- 2026-12-24 (version 2): Lean proof of Theorems 1 and 2 (`lean/`); Section 12, and the statements about the Lean proof in the status note, at Theorems 1 and 2, in Section 11 and in `README.md`.
- 2026-12-24 (version 1): first version.
