# Subtraction games {a, ka, c}: the period for all large c, and Zhang's linearity conjecture for the bases {a, ka}

2026-12-24 (version 4). Version 4 adds Lean files for parts of Corollary 2 and Theorem 3. Version 3 added Lean files for Theorem 1 (`lean/`) and, in Section 11, a reference to AMR-2026-041. Version 2 only added references to earlier work in Section 10. The theorems, proofs, programs and data are those of version 1.
Rendering note: all formulas are displayed correctly only in the [version on the site](https://jacksundaynature.github.io/discrete/papers/subtraction-games-a-ka-c/).
> **Status.** AMR-2026-035. Written by an AI system (Anthropic Claude), and reviewed by another AI system (OpenAI Codex). The review of this paper (report ANS-503) found Theorem 1, Corollary 2 and Theorem 3 proved, and no gap. Theorem 4 is computer-assisted; it was reviewed before (ANS-474 for $`k\le8`$, ANS-494 for $`k=10`$), and ANS-503 checked that it is stated here as in the reviewed notes. A confirmation review (report ANS-519) found the changes made after ANS-503 correct; the file `README.md` lists them. Version 2 only changed Section 10 and the references. Codex compared a draft of the added statements with the sources and found them correct (report ANS-524, Section 7); the present wording was written after that report. Theorem 1 is checked in Lean, with condition (1) and the bound $`(T+3)c`$ (`theorem1`, see [`lean/README.md`](lean/README.md)); the proof there uses an argument of AMR-2026-041 in place of Lemma 8. Corollary 2 is checked in Lean for even $`k\ge4`$ only (`linear_even`). The formulas of Theorem 3 are checked in Lean only for $`c`$ that satisfies condition (1) of AMR-2026-041, which for these residues means $`q\ge6m+17`$ instead of $`q\ge m-1`$ (`last_family`). Corollary 2 for $`k=2`$ and odd $`k`$, Theorem 3 for the smaller $`c`$, Theorem 4 and Lemma 8 are not checked in Lean. Codex compared the Lean statements with this paper and found that they agree in this scope ([ANS-534](../../reviews/ANS-534-codex-lean035.md) for `theorem1`, [ANS-548](../../reviews/ANS-548-codex-lean-cor2.md) for `linear_even` and `last_family`); it did not compile the files, and Claude compiled them. The texts added in versions 3 and 4 were not reviewed. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed; Section 10 says what was read and searched.

## Abstract

We consider the subtraction games with the moves $`a`$, $`b=ka`$ and $`c`$, where $`a`$ and $`k`$ are fixed and $`c`$ is large. For odd $`k`$ the Grundy sequence is known. For every even $`k\ge4`$ we determine the least period: it is $`c+a`$, or $`c+ka`$, or a divisor of the constant $`(k+1)a`$, and a linear inequality in the residue of $`c`$ modulo $`(k+1)a`$ decides which case occurs. We also show that the preperiod is at most a constant times $`c`$. With a theorem of Pan and known results for $`k=2`$ and odd $`k`$, this proves Zhang's linearity conjecture for all bases $`\lbrace a,ka\rbrace`$, $`a\ge1`$, $`k\ge2`$. The proof is by hand. It splits the heaps into the residue classes modulo $`a`$, and follows a finite set of disturbances that travel through these classes and destroy each other. We add an explicit word for the whole sequence in one family of residues, uniformly in $`k`$, and computer-assisted tables of the preperiod for $`k\le10`$.

## 1 Results

For a finite set $`S`$ of positive integers let $`g(n)=\mathop{\mathrm{mex}}\nolimits\lbrace g(n-s):s\in S,\ s\le n\rbrace`$ be the Grundy sequence. We write $`p`$ for its least eventual period and $`\ell`$ for its least preperiod. Throughout, $`S=\lbrace a,b,c\rbrace`$ with $`b=ka`$, $`c>b`$, and

```math
k=2m,\qquad K=k+1,\qquad c=Kaq+ja+s\quad(0\le j\le k,\ 0\le s<{}a).
```

**Theorem 1.** *Let $`m\ge2`$ and $`a\ge1`$. Let $`N=a/\gcd(a,s)`$, with $`N=1`$ for $`s=0`$, let $`T=N(N+m)`$, and let*

```math
\frac ca\ \ge\ 2\bigl((T+1)(K+1)+(m+8)K\bigr).\tag{1}
```

*Then $`\ell\le(T+3)c`$, and $`p`$ is given by the following table.*

| $`j`$ | $`p=c+a`$ if and only if | $`p=c+ka`$ if and only if |
|---|---|---|
| $`j=2i<k`$ | $`(m+1)s<(m-i)a`$ | $`(m+1)s>(m+1-i)a`$ |
| $`j=k`$ | $`s>0`$ | never |
| $`j=2i+1`$ | $`ms>(i+1)a`$ | $`ms<ia`$ |

*In all other cases $`p`$ divides $`Ka`$.*

Since $`T\le a(a+m)`$, for fixed $`a`$ and $`k`$ both $`\ell`$ and $`p`$ are at most a constant times $`c`$. The bounds for $`c`$ and $`\ell`$ are not the best possible.

**Corollary 2.** *For all $`a\ge1`$ and $`k\ge2`$, Zhang's conjecture [Z, Conjecture 1.3] holds for the base $`\lbrace a,ka\rbrace`$: there are $`N_0`$ and a modulus such that on each residue class $`\ell`$ and $`p`$ are affine functions of $`c`$ for $`c\ge N_0`$.*

*Proof.* Pan [P, Theorem 9] shows that, for a fixed set of moves and an integer $`\kappa`$, bounds $`\ell,p\le\kappa c`$ for all large $`c`$ imply the affine formulas. Let $`k\ge4`$ be even. Since $`T\le a(a+m)`$ for every residue, Theorem 1 gives $`\ell\le\kappa c`$ with $`\kappa=a(a+m)+3`$ for all large $`c`$, and $`p\le c+ka<2c`$.

The case $`k=2`$ is [Z, Proposition 3.1], for all $`a\ge1`$ and $`c>2a`$.

Let $`k\ge3`$ be odd, $`d=\gcd(a,c)`$, $`A=a/d`$ and $`C=c/d`$. The sequence of $`\lbrace a,ka,c\rbrace`$ is that of $`\lbrace A,kA,C\rbrace`$ with every letter repeated $`d`$ times, so $`\ell`$ and $`p`$ are multiplied by $`d`$. If $`A\ge2`$, then $`\lbrace A,kA,C\rbrace`$ is primitive, and [M, Theorem 54] gives $`\ell=0`$ and the period $`C+kA`$; so $`\ell=0`$ and $`p=c+ka`$. If $`A=1`$, then [Z, Example 2.4] gives $`\ell=0`$, and the period 2 for odd $`C`$ and $`C+k`$ for even $`C`$; so $`p=2a`$ or $`p=c+ka`$. Which case occurs depends only on $`c`$ modulo $`2a`$. ∎

For $`k=2`$ the table of Theorem 1, with $`m=1`$, agrees with the formulas in the literature, but our proof does not cover this case.

**Theorem 3.** *Let $`m\ge2`$, $`a\ge2`$, $`j=k`$, $`0<s<a`$ and $`q\ge m-1`$. Then $`p=c+a`$, and $`\ell=c+6a`$ for $`m=2`$, $`\ell=(m-1)(c+ka)-2a`$ for $`m\ge3`$.*

Section 7 gives the whole sequence as a word. So the slope of $`\ell`$ in $`c`$ is not bounded over the bases $`\lbrace a,ka\rbrace`$. This last fact also follows from [Z, Proposition 2.5(5)], where $`s=0`$ after scaling.

**Theorem 4** (computer-assisted). *For $`k\in\lbrace2,4,6,8,10\rbrace`$, every $`a\ge1`$ and every residue of $`c`$ modulo $`Ka`$, there is $`q_0`$ such that for $`q\ge q_0`$ the preperiod is $`\ell=\alpha c+\beta`$ with the explicit $`\alpha,\beta`$ of the data files.* For $`a`$ above a small bound, $`\alpha`$ is constant and $`\beta`$ is a linear form in $`a`$ and $`s`$ on each of finitely many ranges of $`s/a`$ (8, 24, 50, 84 and 126 ranges).

## 2 Splitting into columns

Write $`n=ya+x`$ with $`0\le x<a`$, and $`G_x(y)=g(ya+x)`$. We call $`G_x`$ the *column* $`x`$. The moves $`a`$ and $`b`$ lead to $`y-1`$ and $`y-k`$ in the same column. The move $`c`$ leads to column $`x'=(x-s)\bmod a`$, at the place $`y-e_x`$, where $`a e_x=c+x'-x`$; so $`e_x=\lfloor c/a\rfloor`$ for $`x\ge s`$ and $`e_x=\lfloor c/a\rfloor+1`$ for $`x<s`$. Hence

```math
G_x(y)=\mathop{\mathrm{mex}}\nolimits\lbrace G_x(y-1),\,G_x(y-k),\,u(y)\rbrace,\qquad u(y)=G_{x'}(y-e_x),\tag{2}
```

where terms with negative arguments are left out. We call $`u`$ the *input* of the column.

For $`P\in\mathbb Z/K`$, the *sequence of type $`P`$&#8203;* has the letter 2 at $`y\equiv P`$ and the letter $`(i-1)\bmod2`$ at $`y\equiv P+i`$, $`1\le i\le k`$ (modulo $`K`$). Before its input starts, each column is the sequence of the game $`\lbrace1,k\rbrace`$, which has type $`k`$ from $`y=0`$ on.

**Lemma 5.** *If the $`k`$ letters before $`y`$ are those of type $`P`$, if $`u(y)`$ is the letter of type $`Q`$ at $`y`$, and $`P\equiv Q\pm1`$, then $`G(y)`$ is the letter of type $`P`$.*

*Proof.* Let $`i=(y-P)\bmod K`$. The letter at $`y-k`$ is the letter of type $`P`$ at $`y+1`$. For $`i=0`$ the two letters are 1 and 0, and $`u(y)\ne2`$; the mex is 2. For odd $`i`$ the two letters are not 0, and $`u(y)`$ has an even index $`i\pm1`$ in type $`Q`$, so it is 1 or 2; the mex is 0. For even $`i\ge2`$ the letter at $`y-1`$ is 0, the letter at $`y-k`$ is 0 or 2, and $`u(y)`$ has an odd index or the index $`K\equiv0`$, so it is 0 or 2; the mex is 1. ∎

## 3 States

We write sequences in rows of length $`K`$ and denote by $`(r,x)`$ the place $`x`$ of row $`r`$. Exponents denote repetition. Let $`T_P`$ be the row of type $`P`$ in the places $`0,\dots,k`$:

```math
T_0=2(01)^m,\quad T_{2j}=(01)^j2(01)^{m-j},\quad T_{2j-1}=(10)^{j-1}12(01)^{m-j}0\qquad(1\le j\le m).
```

A *state* is a sequence with type 0 up to row 0 and with the following rows from row 1 on.

- **0**: all rows are $`T_0`$.
- $`\mathbf O_i`$ ($`1\le i\le m-1`$): row 1 is $`2(32)^i(01)^{m-i}`$; all later rows are $`T_{2i}`$.
- $`\mathbf S_{i,u}`$ ($`1\le i\le m`$, $`0\le u\le m-i`$):
  - $`\mathbf S_{1,0}`$: row 1 is $`2(32)^{m-1}30`$, row 2 is $`13(01)^{m-1}0`$; all later rows are $`T_1`$.
  - $`\mathbf S_{i,0}`$, $`i\ge2`$: row 1 is $`2(01)^{i-1}(23)^{m-i}20`$; all later rows are $`T_{2i-1}`$.
  - $`u\ge1`$: row 1 is $`2(01)^{m-1}20`$; row $`r`$ is $`T_{2(m-r)+1}`$ for $`2\le r\le u`$; row $`u+1`$ is $`(10)^{i-1}1(23)^{m-u-i}2(01)^u0`$; all later rows are $`T_{2i-1}`$.

From row $`m+1`$ on, every state has a constant type. A state other than **0** is *alive*. Its *anchor* is the position of the first place of row 1. Alive states belong to one of two *classes*, O or S.

**Lemma 6 (transitions).** *Let the input be a state $`X`$, and let the column have type $`\varepsilon\in\lbrace1,-1\rbrace`$ up to row 0, in the coordinates of $`X`$. Then the column is a translate of the state $`X'`$ in the table, and its anchor is that of $`X`$ plus $`\delta`$.*

| $`X`$ | $`X'`$ for $`\varepsilon=1`$ | $`\delta`$ | $`X'`$ for $`\varepsilon=-1`$ | $`\delta`$ |
|---|---|---|---|---|
| **0** | **0** | – | **0** | – |
| $`\mathbf O_i`$ | $`\mathbf O_{i-1}`$ (**0** for $`i=1`$) | $`K+1`$ | $`\mathbf O_i`$ | $`k`$ |
| $`\mathbf S_{i,u}`$ | $`\mathbf S_{i,\min(u+1,m-i)}`$ | 1 | $`\mathbf S_{i+1,\min(u,m-i-1)}`$ (**0** for $`i=m`$) | $`k`$ |

*After the change, the type of the column is the type of the input minus 1 if $`X`$ is of class O, and plus 1 if $`X`$ is of class S.*

**Lemma 7 (start).** *Let the column have type $`P`$, $`0\le P\le k`$, for $`y<0`$, and let the input exist only for $`y\ge0`$ and have type $`k`$ there. The column becomes the following state, in coordinates in which $`P`$ is a multiple of $`K`$.*

- $`P=0`$ and $`P=k-1`$: **0** (the type stays the same);
- $`P=2t+1`$, $`0\le t\le m-2`$: $`\mathbf O_{m-1-t}`$, with anchor $`P`$; the new type is $`k-1`$;
- $`P=2t`$, $`1\le t\le m`$: $`\mathbf S_{m+1-t,0}`$, with anchor $`P-K`$; the new type is $`0\equiv k+1`$.

## 4 Proof of Lemmas 6 and 7

For the place $`(r,x)`$ let $`L=G(r,x-1)`$ be the letter to the left ($`G(r-1,k)`$ if $`x=0`$), let $`R=G(r-1,x+1)`$ be the letter above and to the right ($`G(r,0)`$ if $`x=k`$), and let $`u`$ be the input. By (2), $`G(r,x)=\mathop{\mathrm{mex}}\nolimits\lbrace L,R,u\rbrace`$. For each row we state the output and list $`(L,R,u)`$; $`\lbrace\dots\rbrace`$ denotes a set of possible letters, and $`\bar0`$, $`\bar1`$ mean "not 0", "not 1". Rows after the listed ones follow from Lemma 5. For $`X=\mathbf0`$, Lemma 5 is enough.

### 4.1 Class O, $`\varepsilon=1`$

The row before is $`T_1=12(01)^{m-1}0`$.

- **Row 1 is $`T_1`$.** $`x=0`$: $`(0,2,2)\to1`$. $`x=1`$: $`(1,0,3)\to2`$. $`x=2`$: $`(2,1,2)\to0`$. Odd $`x\ge3`$: $`(0,0,\lbrace0,3\rbrace)\to1`$. Even $`x\ge4`$: $`(1,1,\lbrace1,2\rbrace)\to0`$.
- **Row 2 is $`1(23)^{i-1}2(01)^{m-i}0`$.** $`x=0`$: $`(0,2,0)\to1`$. Odd $`x\le2i-1`$: $`(\lbrace1,3\rbrace,0,1)\to2`$. Even $`2\le x\le2i-2`$: $`(2,1,0)\to3`$. $`x=2i`$: $`(2,1,2)\to0`$. Odd $`x>2i`$: $`(0,0,0)\to1`$. Even $`x>2i`$: $`(1,1,1)\to0`$.
- **Row 3 is $`T_{2i-1}`$.** $`x=0`$: $`(0,2,0)\to1`$. Odd $`x\le2i-3`$: $`(1,3,1)\to0`$. Even $`2\le x\le2i-2`$: $`(0,2,0)\to1`$. $`x=2i-1`$: $`(1,0,1)\to2`$. $`x\ge2i`$: as in row 2.

In coordinates moved by 1, row 1 becomes $`T_0`$, row 2 becomes $`2(32)^{i-1}(01)^{m-i+1}`$, and the later rows become $`T_{2i-2}`$. This is $`\mathbf O_{i-1}`$, one row and one place later.

### 4.2 Class O, $`\varepsilon=-1`$

The row before is $`T_k=(01)^m2`$.

- **Row 1 is $`T_k`$.** $`x=0`$: $`(2,1,2)\to0`$. Odd $`x`$: $`(0,\lbrace0,2\rbrace,\lbrace0,3\rbrace)\to1`$. Even $`2\le x<k`$: $`(1,1,\lbrace1,2\rbrace)\to0`$. $`x=k`$: $`(1,0,1)\to2`$.
- **Row 2 is $`(32)^i(01)^{m-i}0`$.** $`x=0`$: $`(2,1,0)\to3`$. Odd $`x\le2i-1`$: $`(3,0,1)\to2`$. Even $`2\le x\le2i-2`$: $`(2,1,0)\to3`$. $`x=2i`$: $`(2,1,2)\to0`$. Odd $`x>2i`$: $`(0,\lbrace0,2\rbrace,0)\to1`$. Even $`2i<x<k`$: $`(1,1,1)\to0`$. $`x=k`$: $`(1,3,1)\to0`$.
- **Row 3 is $`T_{2i-1}`$.** $`x=0`$: $`(0,2,0)\to1`$. Odd $`x\le2i-3`$: $`(1,3,1)\to0`$. Even $`2\le x\le2i-2`$: $`(0,2,0)\to1`$. $`x=2i-1`$: $`(1,0,1)\to2`$. $`x=2i`$: $`(2,1,2)\to0`$. Odd $`x>2i`$: $`(0,0,0)\to1`$. Even $`x>2i`$: $`(1,1,1)\to0`$.

In coordinates moved by $`-1`$, the row that starts with the last letter of row 1 is $`2(32)^i(01)^{m-i}`$, and the next rows are $`T_{2i}`$. This is $`\mathbf O_i`$, moved by $`K-1=k`$.

### 4.3 Class S, row 1

In every state of class S, row 1 of the input has 2 at $`x=0`$, has 0 or 3 at $`x=1`$, has no 0 at even $`2\le x<k`$, no 1 at odd $`x`$, and has 0 at $`x=k`$.

- $`\varepsilon=1`$: **row 1 is $`12(01)^{m-1}2`$.** $`x=0`$: $`(0,2,2)\to1`$. $`x=1`$: $`(1,0,\lbrace0,3\rbrace)\to2`$. $`x=2`$: $`(2,1,\bar0)\to0`$. Odd $`x\ge3`$: $`(0,0,\bar1)\to1`$. Even $`4\le x<k`$: $`(1,1,\bar0)\to0`$. $`x=k`$: $`(1,1,0)\to2`$.
- $`\varepsilon=-1`$: **row 1 is $`T_k`$.** $`x=0`$: $`(2,1,2)\to0`$. Odd $`x`$: $`(0,\lbrace0,2\rbrace,\bar1)\to1`$. Even $`2\le x<k`$: $`(1,1,\bar0)\to0`$. $`x=k`$: $`(1,0,0)\to2`$.

In both cases row 1 has 0 at even and 1 at odd places $`2\le x\le k-1`$, has 2 at $`x=k`$, no 2 at $`x=0`$ and no 0 at $`x=1`$. Only this is used below, except in (d).

### 4.4 Class S, the later rows

**(a) Row $`r`$ is $`T_h`$ with $`h=2(m-r+1)`$, for $`2\le r\le u+1`$.** The row before is row 1 (then $`h+2=k`$) or $`T_{h+2}`$. The input row is $`T_{h-1}`$ or, for $`r=u+1`$, the row $`(10)^{i-1}1(23)^{m-u-i}2(01)^u0`$. Both have no 0 at even $`x<h`$, no 1 at odd $`x<h`$, 0 at even $`x\ge h`$, and 1 at odd $`x>h`$.
Even $`x<h`$: $`(\lbrace1,2\rbrace,\bar0,\bar0)\to0`$. Odd $`x<h`$: $`(0,0,\bar1)\to1`$. $`x=h`$: $`(1,1,0)\to2`$. Odd $`x>h`$: $`(\lbrace1,2\rbrace,\lbrace1,2\rbrace,1)\to0`$. Even $`x>h`$: $`(0,0,0)\to1`$.

**(b) For $`u<m-i`$, row $`u+2`$ is $`V=(01)^i(23)^{m-u-i-1}2(01)^{u+1}`$.** Let $`h=2(m-u)`$ and $`h'=h-2\ge2i`$. The row before is row 1 or $`T_h`$. The input row is $`T_{2i-1}`$, or $`13(01)^{m-1}0`$ for $`(i,u)=(1,0)`$.
Even $`x<2i`$: $`(\lbrace1,2\rbrace,\bar0,1)\to0`$. Odd $`x<2i`$: $`(0,0,\bar1)\to1`$. Even $`2i\le x\le h'`$: $`(\lbrace1,3\rbrace,1,0)\to2`$. Odd $`2i<x<h'`$: $`(2,0,1)\to3`$. Odd $`x>h'`$: $`(\lbrace1,2\rbrace,\lbrace1,2\rbrace,1)\to0`$. Even $`x>h'`$: $`(0,0,0)\to1`$.

**(c) Then row $`u+3`$ is $`T_{2i}`$.** The row before is $`V`$ and the input row is $`T_{2i-1}`$.
Even $`x<2i`$: $`(1,1,1)\to0`$. Odd $`x<2i`$: $`(0,\lbrace0,2\rbrace,\lbrace0,2\rbrace)\to1`$. $`x=2i`$: $`(1,\lbrace0,3\rbrace,0)\to2`$. Odd $`x>2i`$: $`(\lbrace1,2\rbrace,\lbrace1,2\rbrace,1)\to0`$. Even $`x>2i`$: $`(0,\lbrace0,3\rbrace,0)\to1`$.

For $`u=m-i\ge1`$, row $`u+1`$ is already $`T_{2i}`$ by (a), and Lemma 5 applies from row $`u+2`$ on.

**(d) For $`i=m`$, $`u=0`$, the rows from row 2 on are $`T_k`$.** For $`\varepsilon=-1`$ this is Lemma 5. For $`\varepsilon=1`$, row 2 is: $`x=0`$: $`(2,2,1)\to0`$; odd $`x`$: $`(0,\lbrace0,2\rbrace,\lbrace0,2\rbrace)\to1`$; even $`2\le x<k`$: $`(1,1,1)\to0`$; $`x=k`$: $`(1,0,0)\to2`$.

**New coordinates.** For $`\varepsilon=1`$ we move by 1. Row 0 becomes $`T_0`$, row 1 becomes $`2(01)^{m-1}20`$, a row $`T_{2t}`$ becomes $`T_{2t-1}`$, and $`V`$ becomes $`(10)^{i-1}1(23)^{m-(u+1)-i}2(01)^{u+1}0`$. This is $`\mathbf S_{i,u+1}`$, or $`\mathbf S_{i,m-i}`$ again if $`u=m-i`$. For $`\varepsilon=-1`$ we move by $`-1`$: the new row $`r`$ is the last letter of row $`r`$ followed by the first $`k`$ letters of row $`r+1`$. Then $`T_{2t}`$ becomes $`T_{2t+1}`$ and $`V`$ becomes $`(10)^i1(23)^{m-u-i-1}2(01)^u0`$ for $`u\ge1`$. The new row 1 is $`2(01)^{m-1}20`$ for $`u\ge1`$ and $`2(01)^i(23)^{m-i-1}20`$ for $`u=0<m-i`$. This is $`\mathbf S_{i+1,\min(u,m-i-1)}`$, moved by $`k`$. For $`i=m`$ the whole column has type $`k`$, so it is the state **0**.

The final types of the column are $`2i-1`$ (class O) and $`2i`$ (class S), and those of the input are $`2i`$ and $`2i-1`$. This proves Lemma 6. ∎

### 4.5 Proof of Lemma 7

For $`P=0`$ and $`P=k-1`$ we have $`P\equiv k\pm1`$, and Lemma 5 applies. All input rows are $`T_k`$: 0 at even $`x<k`$, 1 at odd $`x`$, 2 at $`x=k`$. The row before row 0 is $`T_P`$.

- **$`P=2t+1`$.** Row 0 is $`(10)^t1(23)^{m-t-1}20`$, the later rows are $`T_{k-1}`$.
  - Row 0. Even $`x\le2t`$: $`(0,\lbrace0,2\rbrace,0)\to1`$. Odd $`x<P`$: $`(1,1,1)\to0`$. Odd $`x\ge P`$: $`(\lbrace1,3\rbrace,0,1)\to2`$. Even $`P<x<k`$: $`(2,1,0)\to3`$. $`x=k`$: $`(2,1,2)\to0`$.
  - Row 1. Even $`x<k`$: $`(0,\lbrace0,2\rbrace,0)\to1`$. Odd $`x\le k-3`$: $`(1,\lbrace1,3\rbrace,1)\to0`$. $`x=k-1`$: $`(1,0,1)\to2`$. $`x=k`$: $`(2,1,2)\to0`$.
  - The rows that start at $`P`$ are $`2(32)^{m-1-t}(01)^{t+1}`$ and then $`T_{2(m-1-t)}`$.
- **$`P=2t`$, $`1\le t<m`$.** Row 0 is $`(23)^{t-1}2(01)^{m-t+1}`$, the later rows are $`T_0`$.
  - Row 0. Even $`x\le2t-2`$: $`(\lbrace1,3\rbrace,1,0)\to2`$. Odd $`x\le2t-3`$: $`(2,0,1)\to3`$. Odd $`x\ge2t-1`$: $`(\lbrace1,2\rbrace,\lbrace1,2\rbrace,1)\to0`$. Even $`2t\le x<k`$: $`(0,0,0)\to1`$. $`x=k`$: $`(0,2,2)\to1`$.
  - Row 1. $`x=0`$: $`(1,\lbrace0,3\rbrace,0)\to2`$. Odd $`x`$: $`(\lbrace1,2\rbrace,\lbrace1,2\rbrace,1)\to0`$. Even $`2\le x<k`$: $`(0,\lbrace0,3\rbrace,0)\to1`$. $`x=k`$: $`(0,2,2)\to1`$.
  - The rows that start at $`P-K`$ are $`2(01)^{m-t}(23)^{t-1}20`$ and then $`T_{2(m-t)+1}`$.
- **$`P=k`$.** Row 0 is $`(32)^{m-1}301`$, row 1 is $`3(01)^m`$, the later rows are $`T_0`$.
  - Row 0. Even $`x<k`$: $`(2,1,0)\to3`$. Odd $`x\le k-3`$: $`(3,0,1)\to2`$. $`x=k-1`$: $`(3,2,1)\to0`$. $`x=k`$: $`(0,3,2)\to1`$.
  - Row 1. $`x=0`$: $`(1,2,0)\to3`$. Odd $`x`$: $`(\lbrace1,3\rbrace,\lbrace1,3\rbrace,1)\to0`$. Even $`2\le x<k`$: $`(0,\lbrace0,2\rbrace,0)\to1`$. $`x=k`$: $`(0,3,2)\to1`$.
  - Row 2. $`x=0`$: $`(1,0,0)\to2`$. Odd $`x`$: $`(\lbrace1,2\rbrace,1,1)\to0`$. Even $`2\le x<k`$: $`(0,0,0)\to1`$. $`x=k`$: $`(0,2,2)\to1`$.
  - The rows that start at $`P-K`$ are $`2(32)^{m-1}30`$, $`13(01)^{m-1}0`$, and then $`T_1`$. ∎

## 5 Particles

**Particles and turns.** For each $`x_0\in\mathbb Z/a`$ we take one particle. In turn $`t=0,1,2,\dots`$ it visits the column $`x_0+(t+1)s`$. In each turn, each column has exactly one visitor. If $`w`$ visits a column in turn $`t`$, the visitor in turn $`t-1`$ was $`w+s`$. The particles split into *orbits*, the cosets of the subgroup generated by $`s`$. Each orbit has $`N`$ particles, and the visitors of a column are the particles of one orbit, repeated in a fixed cyclic order.

In turn 0 the input of column $`x`$ starts at $`y=e_x`$ with type $`k`$. Lemma 7 applies with $`P\equiv k-e_x`$. In turn $`t\ge1`$ the input of column $`x`$ is the state that was left in column $`x-s`$ in turn $`t-1`$, and Lemma 6 applies. The state of a particle is the state that it leaves in the column it visits. A particle with the state **0** is *dead*; it stays dead, and does not change the type of a column. The class of a particle does not change while it is alive.

**The sign of a column** is its type minus the type of its input, after a visit. By Lemmas 6 and 7 the sign is always $`1`$ or $`-1`$. After the visit of a particle that arrives alive, it is $`-1`$ for class O and $`1`$ for class S. The visit of a dead particle does not change it. The number $`\varepsilon`$ in Lemma 6 is the sign before the visit.

**The visits do not overlap.** Let $`E_t`$ be the sum of the delays $`e`$ of a particle in the turns $`0,\dots,t`$. For a particle $`x_0`$ that is in column $`x`$ in turn $`t`$ we have $`aE_t=(t+1)c+x_0-x`$. By Lemma 7 the first anchor is at distance at most $`K`$ from $`e_x`$. The later anchors move by $`e`$ plus $`\delta`$, with $`1\le\delta\le K+1`$. The rows of the output are constant from row $`m+2`$ on. So the visit in turn $`t`$ changes the column only inside

```math
[\,E_t-K,\ E_t+t(K+1)+(m+3)K\,].
```

It is convenient to treat all columns together. In terms of $`n=ya+x`$, all changes in turn $`t`$ lie in the band

```math
J_t=\bigl[(t+1)c-aK,\ (t+1)c+a\bigl(t(K+1)+(m+3)K+1\bigr)\bigr].
```

For $`t\le T+1`$ its length is at most $`aW`$ with

```math
W=(T+1)(K+1)+(m+4)K+1.
```

The bands $`J_t`$ and $`J_{t+1}`$ start at a distance $`c`$. By (1) there are more than $`Ka`$ places between them, which is more than $`K`$ places in each column. So before each visit the column and its input have constant types for more than $`K`$ letters, and the assumptions of Lemmas 6 and 7 are satisfied, by induction on $`t\le T+1`$. Turns after $`T+1`$ are treated below.

**The orbits behave in the same way.** Let $`d=\gcd(a,s)`$ and $`s\ne0`$. The delay $`e_x`$ depends only on whether $`x<s`$, hence only on $`\lfloor x/d\rfloor`$. So the orbits, which are the classes modulo $`d`$, have the same delays, states and signs under the shift $`x\mapsto x+1`$ inside a block of length $`d`$. For $`s=0`$ all columns are equal.

**Lemma 8.** *Suppose that an orbit has alive particles of both classes after some turn. Then a particle of this orbit dies within the next $`N+m`$ turns.*

*Proof.* Suppose that no particle dies. There is an alive particle $`w`$ of class O such that the nearest alive particle before it in the cyclic order of visits has class S. After $`N`$ turns, the sign of each column that $`w`$ visits is given by this particle, so it is $`1`$. Then the index $`i\le m-1`$ of $`w`$ decreases in each turn, and $`w`$ dies within $`m`$ turns. This is a contradiction. ∎

At most $`N-1`$ particles die before only one class is left. So after $`(N-1)(N+m)`$ turns, each orbit has alive particles of at most one class. After $`N`$ more turns, all signs in an orbit with alive particles are those of this class. In class S the index $`u`$ then reaches $`m-i`$ within $`m`$ turns, and in class O nothing changes any more. So after turn $`T=N(N+m)`$ the states are constant, and every alive particle has $`\delta=1`$ in each turn (class S), or $`\delta=k`$ in each turn (class O). From then on, in terms of $`n`$, all anchors move by the same amount $`c+\delta a`$ in each turn. So for $`t\ge T+1`$ all changes in turn $`t`$ lie in the translated band $`B_t=J_{T+1}+(t-T-1)(c+\delta a)`$. These bands have the same length, at most $`aW`$, and the visits never overlap.

## 6 Proof of Theorem 1

**The period up to divisors, and the preperiod.** Consider the places after the start of turn $`T+1`$ in each column.

- *Only class S is alive.* The column repeats its input with a shift by 1, $`G_x(y)=u(y-1)`$: inside the visits because the state is the same, and between them because the sign is 1. So $`g(n)=g(n-c-a)`$.
- *Only class O is alive.* In the same way $`G_x(y)=u(y-k)`$, because the sign is $`-1`$ and $`k\equiv-1`$. So $`g(n)=g(n-c-ka)`$.
- *No particle is alive.* Each column has a constant type, and $`g(n)=g(n-Ka)`$.

These relations hold for $`n\ge(T+2)c+a(1+(T+1)(K+1)+K)`$, and by (1) this is at most $`(T+3)c`$. So $`\ell\le(T+3)c`$, and $`p`$ divides $`c+a`$, $`c+ka`$ or $`Ka`$, respectively.

**The period is not a proper divisor of $`c+\delta a`$.** Let $`\delta=1`$ or $`\delta=k`$ according to the class that is alive, and suppose that $`p=(c+\delta a)/r`$ with $`r\ge2`$. For $`t>T`$, all changes by the visits of turn $`t`$, in all columns, lie in the band $`B_t`$ of length at most $`aW`$. Between two such bands there is a window of length at least $`c+\delta a-aW`$ in which all columns have constant types, so that $`g`$ has the period $`Ka`$ in the window. By (1), $`c+\delta a\ge2a(W+K)`$, so the window has at least $`\frac{c+\delta a}2+Ka\ge p+Ka`$ letters. By the theorem of Fine and Wilf, the window has the period $`d=\gcd(p,Ka)`$. We choose the window after the place where the period $`p`$ has started. It contains a full period of length $`p`$, which is a repetition of a word of length $`d`$, because $`d`$ divides $`p`$. So the sequence has the eventual period $`d`$, and hence $`Ka`$, and every column has the eventual period $`K`$. But the visit of an alive particle changes the type of a column by $`2i`$ or $`2i-1`$, which is not $`0`$ modulo $`K`$. This is a contradiction. So $`p=c+\delta a`$.

**Which class survives.** Let $`d_x=j+[x<s]`$. Then $`e_x\equiv d_x`$, and Lemma 7 with $`P\equiv k-d_x`$ gives the state after turn 0:

- $`d_x=2i+1`$: class O with index $`i`$, for $`0\le i\le m-1`$. For $`i=0`$ the particle is dead from the start; the column has the sign $`-1`$.
- $`d_x=2i`$ with $`0\le i\le m`$: class S with index $`i+1`$. For $`i=m`$ it is dead from the start; the column has the sign $`1`$. The value $`d_x=K`$ counts as $`d_x=0`$.

We also give a class to the particles that are dead from the start, as in this list. The *life* of a particle is the number of steps to its death: $`i`$ for class O with index $`i`$, and $`m+1-i`$ for class S with index $`i`$. By Lemma 6, in turn $`t\ge1`$ an alive particle of class O loses one unit of life if the sign is $`1`$, and none otherwise; an alive particle of class S loses one unit if the sign is $`-1`$, and none otherwise.

Let $`n_O`$, $`n_S`$ be the numbers of particles of the two classes, so $`n_O+n_S=a`$, and let $`\Lambda_O`$, $`\Lambda_S`$ be the sums of their lives after turn 0. For each column we write down a word: first the class of the visitor in turn 0, and then the classes of the visitors that arrive alive in the turns $`t\ge1`$, including a visitor that dies in this visit. The sign before a visit is given by the preceding letter of the word. So the total loss of class O is the number of factors SO in all these words, and the total loss of class S is the number of factors OS. In one word, the number of factors SO minus the number of factors OS is $`[\text{last letter O}]-[\text{first letter O}]`$. We stop after a large number of turns and sum over the columns. The number of words with first letter O is $`n_O`$. Let $`z`$ be the number of words with last letter O. Then

```math
\text{loss}_O-\text{loss}_S=z-n_O .\tag{3}
```

- If class S survives, then $`\text{loss}_O=\Lambda_O`$, $`\text{loss}_S<\Lambda_S`$, and $`z=0`$. So $`\Lambda_S>\Lambda_O+n_O`$.
- If class O survives, then $`\text{loss}_S=\Lambda_S`$, $`\text{loss}_O<\Lambda_O`$, and $`z=a`$. So $`\Lambda_O>\Lambda_S+n_S`$.
- If no particle survives, then $`\Lambda_O-\Lambda_S=z-n_O`$ lies in $`[-n_O,n_S]`$, so neither inequality holds.

One of the three cases occurs, and the conditions exclude each other. So S survives if and only if $`\Lambda_S>\Lambda_O+n_O`$, and O survives if and only if $`\Lambda_O>\Lambda_S+n_S`$. It remains to insert the numbers.

- $`j=2i<k`$: $`n_O=s`$ with life $`i`$; $`n_S=a-s`$ with life $`m-i`$. S survives iff $`(m-i)(a-s)>(i+1)s`$, that is $`(m+1)s<(m-i)a`$. O survives iff $`is>(m-i+1)(a-s)`$, that is $`(m+1)s>(m+1-i)a`$.
- $`j=k`$: all particles have class S; $`a-s`$ have life 0 and $`s`$ have life $`m`$. S survives iff $`s>0`$. O never survives.
- $`j=2i+1`$: $`n_O=a-s`$ with life $`i`$; $`n_S=s`$ with life $`m-1-i`$. S survives iff $`(m-1-i)s>(i+1)(a-s)`$, that is $`ms>(i+1)a`$. O survives iff $`i(a-s)>(m-i)s`$, that is $`ms<ia`$. ∎

## 7 The residues with j = k: proof of Theorem 3

Here blocks of letters have lengths that depend on $`a`$ and $`s`$; $`x^e`$ is a run of $`e`$ letters $`x`$. Let $`h=Ka`$ and

- $`E=0^a1^a`$, $`\Theta=2^a`$, $`B=E^m\Theta`$;
- $`X=0^{a-s}2^s1^{a-s}3^s`$, $`Y=0^{a-s}3^s1^{a-s}2^s`$;
- $`D_i=E^{m-i}2^sE^i2^{a-s}`$ for $`0\le i\le m`$, so $`D_0=B`$;
- $`\Theta_1=2^{a-s}3^s`$ and $`\Theta_t=\Theta`$ for $`t\ge2`$;
- $`S_0=B^{q+1}3^sX^{m-1}`$, and $`S_t=E^t\Theta_tB^{q+1-t}D_1\cdots D_t 2^sY^{m-1-t}`$ for $`1\le t\le m-1`$;
- $`C=B^{q+2-m}D_1\cdots D_{m-1}2^s`$.

The lengths are $`|S_0|=c+b-a`$, $`|S_t|=c+b`$ for $`t\ge1`$, and $`|C|=c+a`$. All exponents of $`B`$ are at least 1, because $`q\ge m-1`$.

**Claim.** $`g=S_0S_1\cdots S_{m-2} E^{m-1}\Theta_{m-1} C C C\cdots`$. Since $`S_{m-1}=E^{m-1}\Theta_{m-1}C`$, this is also $`S_0\cdots S_{m-1}CC\cdots`$.

We check the recurrence. "The letter at difference $`d`$" is the letter at $`n-d`$, and blocks are intervals of length $`a`$, counted from 0.

**7.1 The word $`S_0`$.** For $`n<c`$ the sequence is $`B^\infty`$, and $`[0,c)`$ ends with $`2^s`$. On $`[c,c+a-s)`$ the letters at the differences $`a,b,c`$ are $`1,0,0`$, which gives 2. On $`[c+a-s,c+a)`$ they are $`2,1,0`$, which gives 3. In the following copies of $`X`$, the four parts of a copy have the letters $`\lbrace1\text{ or }2,1,1\rbrace\to0`$, $`\lbrace3,0,1\rbrace\to2`$, $`\lbrace0,0,0\rbrace\to1`$ and $`\lbrace2,1,0\rbrace\to3`$.

**Lemma 9.** *Let $`r\ge1`$ and $`w=D_0^rD_1\cdots D_m`$. For $`b\le v<|w|-a`$, $`w(v)=\mathop{\mathrm{mex}}\nolimits\lbrace w(v-a),w(v-b),w(v+a)\rbrace`$.*

*Proof.* Let $`v`$ be the place $`x`$ of a block $`D_i`$. Since $`b=h-a`$, the place $`v-b`$ is the place $`x+a`$ of the preceding $`D`$-block, or, if $`x+a\ge h`$, the place $`x-2ma`$ of the same block; and $`v+a`$ is the place $`x+a`$ of the same block or the place $`x-2ma`$ of the next one. Here "preceding" and "next" mean the actual neighbours in $`w`$. The letters at $`v-a`$, $`v-b`$, $`v+a`$ are:

| Part of $`D_i`$ | letters | mex |
|---|---|---|
| $`E^{m-i}`$, a block $`0^a`$ | 1 or 2; 1; 1 | 0 |
| $`E^{m-i}`$, a block $`1^a`$ | 0; 0 or 2; 0 or 2 | 1 |
| $`2^s`$ ($`i\ge1`$) | 1; 1; 0 | 2 |
| $`E^i`$, a block $`0^a`$ | 1 or 2; 1 or 2; 1 | 0 |
| $`E^i`$, a block $`1^a`$ | 0; 0 or 2; 0 or 2 | 1 |
| the last $`2^{a-s}`$ ($`2^a`$ for $`i=0`$) | 1; 0; 0 | 2 |

∎

**Lemma 10.** *Let $`r\ge1`$, and read $`C_r=D_0^rD_1\cdots D_{m-1}2^s`$ as a cyclic word. Then $`C_r(v)=\mathop{\mathrm{mex}}\nolimits\lbrace C_r(v-a),C_r(v-b),C_r(v+a)\rbrace`$ for all $`v`$, and $`C_r`$ is primitive.*

*Proof.* Since $`2^sD_0=D_m2^s`$, the word $`C_r^\infty`$ contains $`D_0^rD_1\cdots D_m2^s`$, and Lemma 9 covers all cyclic places but $`s`$. These are the places $`[b,b+s)`$ of $`D_m`$, with the letter 1 and the letters $`0,2,2`$ at $`v-a,v-b,v+a`$. For the second claim, the words between the runs of 2 are $`E^e`$ with $`1\le e\le m`$; those with $`e=m`$ are $`r`$ consecutive ones, and there is at least one with $`e<m`$. A rotation that preserves the word fixes this group, so it is the identity. ∎

**7.2 The words $`S_t`$, $`1\le t\le m-1`$.** Suppose that the claim holds up to the end of $`S_{t-1}`$, and let $`u`$ be the place in $`S_t`$. Let $`M_t=E^t\Theta B^{q+1-t}D_1\cdots D_{t-1}`$, so $`|M_t|=hq+(2t+1)a`$, and let $`Z_1=3^sX^{m-1}`$, $`Z_t=2^sY^{m-t}`$ for $`t\ge2`$. Then:

- ($`\alpha`$) the last $`c`$ letters of $`S_{t-1}`$ are $`M_t`$ without its first $`a`$ letters, followed by $`Z_t`$;
- ($`\beta`$) the last $`b`$ letters of $`S_{t-1}`$ are $`1^{a-s}2^sE^{t-1}\Theta Y^{m-t}`$ for $`t\ge2`$, and $`1^{a-s}2^a3^sX^{m-1}`$ for $`t=1`$.

*(I) $`u<b`$, $`t\ge2`$.* Let $`i=\lfloor u/a\rfloor`$. The letters at the differences $`a,b,c`$ are as follows. $`i=0`$: 1 or 2; 1 or 2; 1, which gives 0. For $`1\le i<2t`$: the opposite letter $`1-(i\bmod2)`$ at difference $`a`$; the opposite letter, or 2 for $`i=2t-1`$, at the differences $`b`$ and $`c`$. This gives $`i\bmod2`$. $`i=2t`$: 1; 0 or 3; 0, which gives 2. For $`2t<i<2m`$ and odd $`i`$: 1 or 2; 1 or 2; 1, which gives 0. For even $`i`$: 0; 0 or 3; 0, which gives 1.

*(I′) $`u<b`$, $`t=1`$.* $`i=0`$: 1 or 3; 1 or 2; 1, which gives 0. $`i=1`$: 0; 2 or 3; 2, which gives 1. $`i=2`$: 1; $`0^{a-s}2^s`$; 0, which gives $`2^{a-s}3^s`$. For odd $`i\ge3`$: 1, 2 or 3; 1 or 3; 1, which gives 0. For even $`i\ge4`$: 0; 0 or 2; 0, which gives 1.

*(II) $`b\le u<|M_t|`$.* The word $`M_tD_t`$ is a suffix of $`D_0^{q+2-t}D_1\cdots D_t`$, so Lemma 9 applies, with two changes. In the last $`a`$ places the letter at difference $`c`$ comes from the beginning of $`Z_t`$. For $`t\ge2`$ this changes only $`s`$ places with the letter 1, where the other two letters are 0, and the new letter is 2. For $`t=1`$ the current letter is 2, the other letters are 1 and 0, and the new letter is 3 or 0. Second, for $`t=1`$ the letters $`3^s`$ of $`\Theta_1`$ are read at difference $`b`$ at places with the letter 1 and with 0 at difference $`a`$. So nothing changes.

*(III) The block $`D_t`$ after $`M_t`$.* The letters at the differences $`a`$ and $`b`$ are as in Lemma 9. At difference $`c`$: in $`E^{m-t}`$, a block $`0^a`$ reads 1, 2 or 3, and a block $`1^a`$ reads 0, 2 or 3; in $`2^s`$ we read 0; in $`E^t`$ we read the opposite letter, or 2 or 3 in the last block; in $`2^{a-s}`$ we read 0. The mex is the same as in Lemma 9.

*(IV) The last part $`2^sY^{m-1-t}`$.* In $`2^s`$ the letters are $`1,1,0`$, which gives 2. In a copy of $`Y`$ the four parts have the letters $`\lbrace1\text{ or }2,1,1\rbrace\to0`$, $`\lbrace2,0,1\rbrace\to3`$, $`\lbrace0,0,0\rbrace\to1`$, $`\lbrace3,1,0\rbrace\to2`$.

**7.3 The end.** After $`S_{m-1}`$ all letters that are read lie in $`C^\infty`$, and the letter at difference $`c`$ is $`C(v+a)`$ because $`|C|=c+a`$. Lemma 10 proves the claim, and $`p=|C|=c+a`$. The part before the first $`C`$ is $`U=S_0\cdots S_{m-2}E^{m-1}\Theta_{m-1}`$ with $`|U|=(m-1)(c+b)+(k-2)a`$. For $`m=2`$ it ends with 3 and $`C`$ ends with 2, so $`\ell=|U|=c+6a`$. For $`m\ge3`$ the word $`U`$ ends with $`3^s1^{a-s}2^sE^{m-1}\Theta`$, and $`C`$ ends with $`1^a2^sE^{m-1}\Theta`$. The common suffix has $`b`$ letters, and before it stand 3 and 1. So $`\ell=|U|-b=(m-1)(c+b)-2a`$. ∎

## 8 Tables for k ≤ 10

Theorem 4 is proved by certificates. For each range of $`s/a`$, a program proposes words $`U`$ and $`V`$ with $`g=UV^\infty`$, built from blocks whose run lengths are linear forms in $`a`$ and $`s`$ and whose exponents are linear in $`q`$. It then checks the recurrence symbolically for all $`(a,s)`$ in the range, for finitely many $`q`$ up to a uniform bound $`Q_0`$; an insertion argument extends the result to all larger $`q`$. A block window that occurs only once in $`V`$ proves that the period is least. Finitely many small $`a`$ have separate certificates (for $`k=8`$, $`6\le a\le9`$: 270 classes; for $`k=10`$, $`5\le a\le11`$: 616 classes), and the remaining ones have $`(k+1)a\le52`$ and are contained in the certificates of [R, Theorem 3]. The method, and the argument that the ranges cover all $`a`$, are described in `METHOD.md`.

| $`k`$ | ranges | symbolic checks | ranges cover $`a\ge`$ | largest $`q_0`$ of the ranges |
|---:|---:|---:|---:|---:|
| 2 | 8 | 371 | 3 | 1 |
| 4 | 24 | 6,474 | 5 | 2 |
| 6 | 50 | 26,884 | 8 | 3 |
| 8 | 84 | 82,546 | 10 | 9 |
| 10 | 126 | 162,502 | 12 | 14 |

For $`k=4`$ the table is as follows ($`c=5aq+ja+s`$). A row for a line such as $`s=a/2`$ has a meaning only for the integer points on it.

| $`j`$ | $`s`$ | $`\ell`$ | $`p`$ |
|---|---|---|---|
| 0 | $`0\le s<a/2`$ | $`c+6a-s`$ | $`c+a`$ |
| 0 | $`s=a/2`$ | $`c+11a/2`$ | $`c+a`$ |
| 0 | $`a/2<s<2a/3`$ | $`2c+4a-s`$ | $`c+a`$ |
| 0 | $`s=2a/3`$ | $`2c+10a/3`$ | $`5a/3`$ |
| 0 | $`2a/3<s`$ | $`2c+4a-s`$ | $`5a`$ |
| 1 | $`s=0`$ | $`0`$ | $`5a`$ |
| 1 | $`0<s<a/2`$; $`s=a/2`$ | $`c-2a`$ | $`5a`$; $`5a/2`$ |
| 1 | $`a/2<s`$ | $`c-a-2s`$ | $`c+a`$ |
| 2 | $`s=0`$ | $`0`$ | $`c+a`$ |
| 2 | $`0<s<a/3`$ | $`3c-2s`$ | $`c+a`$ |
| 2 | $`s=a/3`$ | $`3c-2a/3`$ | $`5a/3`$ |
| 2 | $`a/3<s<a/2`$ | $`3c-2s`$ | $`5a`$ |
| 2 | $`s=a/2`$ | $`c+3a`$ | $`5a`$ |
| 2 | $`a/2<s<2a/3`$; $`s=2a/3`$ | $`3c+11a`$ | $`5a`$; $`5a/3`$ |
| 2 | $`2a/3<s`$ | $`3c+13a-3s`$ | $`c+4a`$ |
| 3 | $`s=0`$ | $`0`$ | $`c+4a`$ |
| 3 | $`0<s<a/2`$ | $`c+3a-s`$ | $`c+4a`$ |
| 3 | $`s=a/2`$ | $`c+5a/2`$ | $`5a/2`$ |
| 3 | $`a/2<s`$ | $`c+3a-s`$ | $`5a`$ |
| 4 | $`s=0`$ | $`0`$ | $`5a`$ |
| 4 | $`0<s`$ | $`c+6a`$ | $`c+a`$ |

The boundaries $`a/3`$, $`a/2`$ and $`2a/3`$ of the period types are those of Theorem 1 with $`m=2`$.

## 9 Numerical checks

The proofs of Theorems 1 and 3 do not use the following computations.

- *Lemmas 6 and 7.* The closed forms of all rows, the recurrence and the change of coordinates were checked for $`2\le m\le24`$ (6,417 cases, no failure). The case lists of Section 4 were checked place by place for $`2\le m\le16`$: 309,558 places, each in exactly one case, no failure. A changed letter was detected in 28 of 28 control cases.
- *Section 5.* The whole sequence was built from states, anchors and signs only, and compared with the direct computation for all 532 residues with $`k=4`$ ($`a\le7`$), $`6`$ ($`a\le6`$), $`8`$ ($`a\le5`$), $`10`$ ($`a\le4`$), one $`c`$ each, over at most 14 turns: all letters agree. Two changed rules were detected in 16 and 47 of 75 control cases.
- *Theorem 1, surviving class.* The table agrees with the state machine for 29,565 quadruples $`(k,a,j,s)`$, $`4\le k\le20`$, and the least period agrees with the direct computation for 1,381 quadruples, $`2\le k\le12`$, one $`c`$ each. These $`c`$ are smaller than the bound (1).
- *Theorem 1 under condition (1).* For all 152 residues with $`k=4`$ ($`a\le4`$), $`6`$ ($`a\le3`$), $`8`$ and $`10`$ ($`a\le2`$), at the least $`c`$ in the class that satisfies (1), the relation holds from $`(T+3)c`$ on and the least period is that of the table.
- *The table for $`k=4`$ in Section 8.* $`\ell`$ and $`p`$ agree with the direct computation for all 600 triples $`(a,j,s)`$ with $`a\le15`$ and $`q=6`$.
- *Theorem 3.* 498 cases with $`m\le12`$: words, $`\ell`$ and $`p`$ agree. For ANS-494 the reviewer checked 1,452 cases with a separate program.
- *Theorem 4.* Each range was compared with the direct computation: 7,124, 11,860, 16,556 and 21,256 cases for $`k=2,4,6,8`$, and 25,940 cases for $`k=10`$ (23,276 of them with $`12\le a\le34`$, the others with smaller $`a`$). No difference.

- *Checks by the reviewer (ANS-503), with separate programs.* Lemmas 6 and 7 for $`2\le m\le24`$ and $`m=32,48,64`$: 13,652 transitions and 912 starts, no failure. Theorem 1 at the least $`c`$ that satisfies (1): 776 residues with $`4\le k\le24`$. The table of Theorem 1 for all even $`k\le30`$, $`a\le12`$, all $`j,s`$, and $`q=m+5`$: 19,890 cases. No difference.

## 10 Literature

Read: [Z], [M], [P], [ZZS] and [L]. Zhang proved the conjecture for $`\lbrace1,b\rbrace`$, $`\lbrace a,2a\rbrace`$, $`\lbrace a,a+1,\dots,b\rbrace`$ and sets of odd numbers that contain 1. The conjecture is false for some sets of three fixed moves [ZZS, P]. The companion report [R] proves it for all two-move sets with $`a+b\le52`$ by computer.

On 2026-12-24 we searched DataCite ("subtraction game Grundy period", 28 records, and other combinations) and the web for the family $`\lbrace a,ka,c\rbrace`$. We did not find Theorem 1 or Corollary 2 for general even $`k`$, or the uniform family of Theorem 3. Several deposits on three-move games were seen only as titles and abstracts. This was a limited search, and we do not claim novelty.

Added in version 2, from the statements of the results; we have not checked the proofs. Brink [B] proves the conjecture for the bases $`\lbrace a,3a-1\rbrace`$, $`a\ge3`$, with explicit $`\ell`$ and $`p`$. These bases are not of the form $`\lbrace a,ka\rbrace`$. Eriksson [E] gives $`\ell`$ and $`p`$ for $`\lbrace1,k,M(k-1)-1\rbrace`$ with even $`k\ge6`$ and $`M\ge2`$, where the slopes of $`\ell`$ go up to $`k/2-1`$. For large $`c`$ these games belong to the case $`a=1`$ of Theorem 1.

## 11 Open points

- Explicit formulas for $`\ell`$ for all even $`k`$. The state machine of Section 5 determines them, but we have closed forms only in the cases of Theorems 3 and 4. (Added in version 3: the supplement [AMR-2026-041](../subtraction-games-a-ka-c-preperiod/paper.md) gives $`\ell`$ for all even $`k\ge4`$ by a short recursion, if $`c/a`$ is at least a constant that depends only on $`k`$.)
- Bases $`\lbrace a,b\rbrace`$ in which $`b`$ is not a multiple of $`a`$. If $`a`$ and $`b`$ are coprime, the heaps do not split into columns, and the method does not apply directly.

## 12 Provenance

All theorems, proofs and programs: Claude. Taken over from the reviews by Codex: from ANS-474, the exact test for integer points, the choice of the windows at large $`q`$, and the arguments for the uniform bound $`Q_0`$ and for the covering; from ANS-494, the meaning of "preceding" and "next" in Lemma 9, the ranges of the comparison for $`k=10`$ in Section 9, and the reference to [Z, Proposition 2.5(5)]; from ANS-503, the reduction of the case of odd $`k`$ in Corollary 2 to primitive sets, and the bands $`J_t`$ in Section 5.

## 13 Programs and data

`programs/` contains the programs, `data/` the certificates for Theorem 4 and the saved outputs, `codex_checks/` two programs written by the reviewer, and `lean/` the Lean files, written by Claude. `METHOD.md` describes the certificates. `README.md` lists the evidence for each claim, the review status and the commands.

## References

- [B] A. Brink, Exact preperiods and periods for subtraction games with moves {a, 3a − 1, c}, Zenodo, 2026-11-23, doi:10.5281/zenodo.24485895.
- [E] L. Eriksson, Exact four-phase soliton dynamics, cubic preperiod explosion, and shadow-invariance laws for three-element subtraction games, Zenodo, 2026-11-28, doi:10.5281/zenodo.24641740.
- [L] R. M. Low, Equality of outcome and Grundy periods in three-move subtraction games, arXiv:2612.36820v1 (2026).
- [M] H. Manabe, Purely periodic three-move subtraction games, arXiv:2609.05358v3 (2026).
- [P] Y. Pan, Quadratic periods after adjoining one move to a fixed subtraction game, arXiv:2611.31336v2 (2026).
- [R] Report AMR-2026-028: Subtraction games with two fixed moves and one varying move (2026).
- [Z] S. Zhang, On the linearity of the periods of subtraction games, *Theoretical Computer Science* 985 (2024), 114350; author's version of 2025-07-30.
- [ZZS] R. Zhao, Q. Zhang and Z. Shi, Quadratic periods and preperiods in subtraction games with one varying move, arXiv:2611.28065v2 (2026).
