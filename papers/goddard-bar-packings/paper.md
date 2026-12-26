# Goddard's conjecture on maximal packings of the square grid by bars is false only for bars of three cells

2026-12-26 (version 4). Version 4 adds a Lean proof of Theorem A (b) for all $`m\ge5`$ (`lean/TheoremA5/`), with Propositions 5 and 6, Lemma 7 and the constant $`2864`$. Version 3 added a Lean proof of Proposition 8 and Theorem B for $`m=4`$ (`lean/TheoremB4/`), and so of Theorem A (b) for $`m=4`$. Version 2 added Lean files for Theorem A (a) and Section 3 (`lean/`). The theorems, proofs, programs and data are those of version 1.

> **Status.** AMR-2026-037. Written by an AI system (Anthropic Claude). The mathematical content was checked by a second AI system (OpenAI Codex) first in the form of three working notes and then in this text. For all $`m\ge5`$ ([ANS-508](../../reviews/ANS-508-codex-tromino-allm.md)) and for the separate certificates for $`m=4`$ and $`m=5`$ ([ANS-500](../../reviews/ANS-500-codex-tromino-m5.md)) it wrote its own programs from the definitions before it looked at ours. Its verdict was "proved" in the sense of a computer-assisted proof. The results of Section 3 were checked in [ANS-501](../../reviews/ANS-501-codex-tromino-T.md). A confirmation review of this text, [ANS-510](../../reviews/ANS-510-codex-tromino-037.md), checked the following parts and found them correct: Lemma 7 and the error term $`2864N`$, which are not in the notes; the shrinking argument and Proposition 6; and the agreement of the theorems and of this status with the earlier reports. It also ran all programs. It was not a full audit of the text or of the programs, which had been rewritten. After it only the statements about the review status were changed, and three programs, so that they now signal every failed test in their exit status, as the review had asked. The value $`24/41`$ for $`m=3`$ is the subject of [AMR-2026-020](../maximal-bar-packings/paper.md). A part is also checked in Lean ([`lean/README.md`](lean/README.md)): Theorem A (a); Propositions 1 and 3 and Lemma 2, for the lattices $`L\mathbb Z\times L\mathbb Z`$; that the conjectured bound holds for a periodic maximal packing exactly if $`T\ge0`$; and Corollary 4, by another proof and also for packings that are not periodic. Since version 3, Proposition 8 and Theorem B for $`m=4`$ are also checked in Lean ([`lean/TheoremB4/README.md`](lean/TheoremB4/README.md)), and with them the lower bound of Theorem A (b) for $`m=4`$: every maximal packing by bars of four cells has lower density at least $`8/17`$ along the squares with any fixed corner (`Bars037m4.lowerDensity_ge`). Theorem A (a) gives for $`m=4`$ a periodic maximal packing of density $`2\cdot4/(4^2+1)=8/17`$ (`Bars037.theoremA_a`). So the minimum density $`8/17`$ for $`m=4`$ is in Lean through `theoremA_a` and `lowerDensity_ge` together; the two are in different files and are not combined into one Lean theorem. (A periodic maximal packing of density $`8/17`$ for $`m=4`$ is also in the Lean files of AMR-2026-020: `Bars020.theorem1_four` in [`../maximal-bar-packings/lean/MaximalBarPackings.lean`](../maximal-bar-packings/lean/MaximalBarPackings.lean).) Since version 4, Theorem A (b) for $`m\ge5`$ is also checked in Lean, with the constant $`2864`$ ([`lean/TheoremA5/README.md`](lean/TheoremA5/README.md), `Bars037ge5.theoremA_b` and `Bars037ge5.lowerDensity_ge`), and with it Propositions 5 and 6 and Lemma 7. Theorem B for $`m=5`$ is not checked in Lean. For the Lean proof for $`m\ge5`$, Codex reviewed the faithfulness of the statements to this paper, the agreement of the definitions with those of the Lean files for $`m=4`$, and the description in `lean/TheoremA5/README.md` ([ANS-689](../../reviews/ANS-689-codex-037-lean.md)), and ran its own checks of the sources and of the tables. It found the statements faithful and not vacuous and the definitions in agreement. It did not compile the files or check every proof. Claude compiled them twice: the instance that wrote them, and separately the coordinating instance, which compiled all 24 files from scratch on 2026-12-25 JST, with the same axioms. The review found that the program `check_tables.py` compared only the entries of the tables, not the structure of the search trees, and asked for corrections of that README; after the review the program was extended and the README corrected, and the Lean files were not changed. The Lean proof for $`m=4`$ has not been reviewed; Claude compiled it. Codex compared the Lean statements with this paper and found them correct with this restriction on the lattice ([ANS-552](../../reviews/ANS-552-codex-lean-037.md)). The definition of the lower density and the theorem that uses it were added after that report; a second report ([ANS-555](../../reviews/ANS-555-codex-037-lowerdensity.md)) found them correct, and also the statements about Lean in version 2. Codex did not compile the files, and Claude compiled them. After ANS-555 only statements about the reviews and the builds were changed, and in version 3 the statements about the Lean proof for $`m=4`$ were added. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed; Section 10 says what was searched.

## Abstract

Place bars of $`m`$ cells, horizontal or vertical, on the square grid without overlap, so that no further bar can be added. W. Goddard conjectured in 1995 that for every $`m\ge3`$ the minimum proportion of covered cells is $`2m/(m^2+1)`$. We show that this is true for every $`m\ge4`$. For $`m=3`$ it is false, as shown in an earlier report: the minimum is $`24/41`$ and not $`3/5`$. So $`m=3`$ is the only exception. The proof for $`m\ge5`$ is computer-assisted. A packing is cut into strips of three rows, and each strip is read from left to right. The possible steps are described by seven types of cells and by clocks that count the remaining length of a bar or gap. One table of integers, the same for all $`m`$, reduces the bound to an inequality for each step. For $`m\le10`$ all steps are enumerated. For larger $`m`$ an induction shrinks a gap between the clocks, and 258,437 comparisons between $`m=11`$ and $`m=10`$ are enough. Smaller separate certificates cover $`m=4`$ and, once more, $`m=5`$. We also express the conjectured bound by the contacts between the bars, which shows where it can fail.

## 1 The problem and the result

A *bar* is a set of $`m`$ consecutive cells of the square grid $`\mathbb Z^2`$, in a row or in a column. A *packing* is a set of pairwise disjoint bars. It is *maximal* if no bar can be added. Equivalently, there are no $`m`$ consecutive empty cells in any row or column. A packing is *periodic* if it is invariant under two linearly independent translations.

Goddard [G, Conjecture 1] conjectures, for $`m\ge3`$, that the minimum proportion of covered cells in a maximal packing is $`2m/(m^2+1)`$. He states the lower bounds $`2/(m+1)`$ and $`4m/(2m^2+m+1)`$.

**Theorem A.** Let $`m\ge4`$.

(a) (proof) There is a periodic maximal packing by bars of $`m`$ cells with density $`2m/(m^2+1)`$.

(b) (computer-assisted proof) In every maximal packing by bars of $`m`$ cells, every square of $`N\times N`$ cells contains at least

```math
\frac{2m}{m^2+1}\,N^2-2864\,N
```

covered cells.

**Corollary.** For $`m\ge4`$ the minimum density of a maximal packing is $`2m/(m^2+1)`$. For $`m=3`$ it is $`24/41<3/5`$ by [AMR-2026-020](../maximal-bar-packings/paper.md). *So Goddard's Conjecture 1 is true for every $`m\ge4`$ and false for $`m=3`$.*

In (b) the packing need not be periodic, and the constant depends neither on the packing, nor on the square, nor on $`m`$. The bound says something only if $`N`$ is large compared with $`m`$. For $`m=4`$, (b) is also proved in Lean, in the form of Theorem B with the constant $`235`$ in place of $`2864`$ (Section 7, `lean/TheoremB4/`). For $`m\ge5`$, (b) is proved in Lean with the constant $`2864`$ (Section 6, `lean/TheoremA5/`).

Section 2 proves (a). Section 3 rewrites the density as a count of contacts between bars. Sections 4 to 6 prove (b) for $`m\ge5`$, and Section 7 proves it for $`m=4`$, with a second proof for $`m=5`$. Throughout, $`M=m-1`$.

## 2 The packings of density 2m/(m²+1)

Let $`q=m^2+1`$. Give the cell in row $`r`$ (counted downwards) and column $`c`$ the residue $`c+mr`$ modulo $`q`$. Take all horizontal bars whose first cell has residue $`0`$ and all vertical bars whose top cell has residue $`m`$. They cover the residues

```math
0,1,\dots,m-1\qquad\text{and}\qquad m,2m,\dots,m^2 .
```

These $`2m`$ residues are different. So the residue of a covered cell determines the direction of its bar and its position in it, and two different bars are disjoint. In a row the residue grows by 1 at each step. After $`0,\dots,m`$ the next covered residues are $`2m,3m,\dots,m^2`$, and then comes $`0`$ again. So there are at most $`m-1`$ consecutive empty cells. In a column the residue grows by $`m`$ at each step. Multiplication by $`-m`$ turns this step into $`1`$, because $`-m^2\equiv1`$, and it maps the set of covered residues to the same set shifted by 1. So a column looks like a row, and no bar can be added. The density is $`2m/q`$. This holds for every $`m\ge2`$ and proves Theorem A (a). $`\square`$

## 3 The conjecture in terms of contacts between bars

This section contains no computer-assisted proof and is not used in the later proofs. It explains the cost function of Section 4 and shows where the conjecture can fail. Let $`m\ge3`$.

**Definitions.** Take a periodic maximal packing and a lattice $`\Lambda`$ of translations that preserve it. We count modulo $`\Lambda`$, that is, we count orbits. If two bars touch at several places that are not equivalent under $`\Lambda`$, all these places count.

- $`C`$ is the number of cells and $`n`$ the number of bars, so the density is $`d=mn/C`$.
- A *contact* is a pair of cells with a common side that belong to different bars. Their number is $`c`$.
- An *empty run* is a maximal set of consecutive empty cells in a row, or in a column. So each empty cell lies in two runs. The lengths are between 1 and $`M`$. Let $`\delta\ge0`$ be the sum of $`M-\text{length}`$ over all empty runs.
- $`T=Mc+\delta-2Mn`$.

**Proposition 1 (proof).** $`T=(m^2+1) n-2C`$.

*Proof.* Let $`\varrho`$ be the number of empty runs. Counting the $`C-mn`$ empty cells twice gives $`2(C-mn)=M\varrho-\delta`$. The empty runs in rows correspond to the covered cells whose right neighbour is empty, and those in columns to the covered cells whose lower neighbour is empty. The $`mn`$ covered cells have $`2mn`$ right and lower neighbours in total. Of these, $`Mn`$ belong to the same bar and $`c`$ to another bar. Hence $`\varrho=2mn-Mn-c=(m+1)n-c`$. Insert this into the first equation and use $`M(m+1)=m^2-1`$. $`\square`$

So for a periodic maximal packing

```math
d\ge\frac{2m}{m^2+1}\iff T\ge0,
```

with equality on one side exactly if there is equality on the other. The conjectured bound says that on average each bar has at least two contacts, where each unit of $`\delta`$ counts as $`1/M`$ of a contact.

**Long sides.** A *long side* of a bar consists of the bar and one of the two rows of $`m`$ cells along it. Every long side has a contact, since otherwise a bar could be placed there. There are three kinds of contacts. Two parallel bars can face each other; this contact lies on two long sides. The end of a bar can touch a long side of a perpendicular bar; this contact lies on one long side. Two bars in the same row or column can touch with their ends; this contact lies on no long side. Let $`\varepsilon`$ be the number of contacts of the third kind.

Let $`\Gamma`$ be the graph whose vertices are the long sides (modulo $`\Lambda`$). Its edges join long sides that face each other with at least one contact, and the weight of an edge is the number of these contacts. For a component $`K`$ of $`\Gamma`$ let $`v(K)`$ be the number of its vertices. Let $`c(K)`$ be the sum of the weights of its edges plus the number of ends that touch its long sides.

**Lemma 2 (proof).** $`c(K)\ge v(K)-1`$. Equality holds exactly if $`K`$ is a tree with at least two vertices, all its edges have weight 1, and no end touches its long sides.

*Proof.* A connected graph has at least $`v(K)-1`$ edges, with equality exactly for trees, and all weights are at least 1. If $`v(K)=1`$, there is no edge. Then the contact on the long side comes from an end, and $`c(K)\ge1=v(K)`$. $`\square`$

We call the components with $`c(K)=v(K)-1`$ *bad chains*, and $`\beta`$ is their number. A long side can face at most two bars. So a bad chain is a finite row of parallel bars in two adjacent rows (or columns), alternately in the one and in the other, where consecutive bars overlap in exactly one cell.

**Proposition 3 (proof).**

```math
T=M\sum_K\bigl(c(K)-v(K)\bigr)+M\varepsilon+\delta.
```

*The only negative terms are those of the bad chains, and each of them is $`-M`$.*

*Proof.* We have $`\sum_Kv(K)=2n`$ and $`c=\sum_Kc(K)+\varepsilon`$. For all other components $`c(K)\ge v(K)`$ by Lemma 2. $`\square`$

**Corollary 4 (proof; the bound is Theorem 4 of [G]).** Every maximal packing has lower density at least $`2/(m+1)`$.

*Proof.* A bad chain contains at least two of the $`2n`$ long sides, so $`\beta\le n`$ and $`T\ge-Mn`$. By Proposition 1 this means $`m(m+1)n\ge2C`$, that is, $`d\ge2/(m+1)`$. If the packing is not periodic, count in a square of $`N\times N`$ cells. For fixed $`m`$ the bars, contacts and runs that meet the border change the identity of Proposition 1 only by $`O(N)`$. The $`n`$ bars inside have $`2n`$ long sides, each with a contact, and a contact lies on at most two of them. Hence $`c\ge n-O(N)`$ and $`m(m+1)n\ge2N^2-O(N)`$. $`\square`$

If the terms that are not negative always add up to at least $`\frac M2\beta`$, the same computation gives $`d\ge4m/(2m^2+m+1)`$, the better bound that Goddard states. The conjectured bound for periodic packings says that these terms always add up to at least $`M\beta`$: the loss from the bad chains is recovered completely. By Theorem A this is so for every $`m\ge4`$. We know no direct proof.

**The exception $`m=3`$.** The packing of density $`24/41`$ in [AMR-2026-020](../maximal-bar-packings/paper.md) has, for every 82 cells, 16 bars, 6 bad chains and $`\delta=8`$. There are no contacts of the third kind, and $`c(K)=v(K)`$ for all other components. So $`T=-2\cdot6+8=-4`$. Of the loss 12 only 8 is recovered. In the packings of Section 2, for $`m=4`$ and $`m=5`$, there are no bad chains, and $`\delta=\varepsilon=0`$: each bar has exactly two contacts on average.

## 4 Strips of three rows

From here to the end of Section 6 let $`m\ge5`$, so $`M\ge4`$.

**Types.** Mark every cell of a maximal packing with one of seven types: `.` for an empty cell; `<`, `=`, `>` for the first, an inner and the last cell of a horizontal bar; `^`, `|`, `v` for the top, an inner and the bottom cell of a vertical bar. The number of types does not depend on $`m`$.

**Clocks.** Some cells also get a number $`x`$, their *clock*.

- An empty cell at which $`k`$ consecutive empty cells of its row end (counted from the left, the cell included) has $`x=M-k`$. As the packing is maximal, $`0\le x\le M-1`$.
- The $`j`$-th cell of a horizontal bar has $`x=m-j`$.
- The cells of vertical bars have no clock.

**States and steps.** Take three consecutive rows and read them from left to right. The *state* at a column consists, for each of the three rows, of the type $`p`$ of the previous cell, the type $`c`$ of the present cell and the clock $`x`$ of the present cell. A *step* goes from the state at one column to the state at the next. In each row it obeys the following rules.

- After `<` or `=` comes `=` if $`x\ge2`$ and `>` if $`x=1`$. The clock goes down by 1.
- After an empty cell comes an empty cell with the clock $`x-1`$, but only if $`x\ge1`$; or `<` with the clock $`M`$; or `^`, `|`, `v`.
- After `>`, `^`, `|`, `v` comes an empty cell with the clock $`M-1`$; or `<` with the clock $`M`$; or `^`, `|`, `v`.

In each column of three cells the vertical bars must fit: a cell is `^` or `|` exactly if the cell below it is `|` or `v`. The column `^`, `|`, `v` is not allowed, as it would be a bar of three cells. Every strip of a maximal packing obeys these rules. The converse is not needed.

A clock is *free* if $`p`$ and $`c`$ are both `.` or both `=`. All other clocks have one of the three *fixed* values $`0`$ (for `>`), $`M-1`$ (for the first cell of an empty run and the second cell of a bar) and $`M`$ (for `<`). A free clock lies between $`0`$ and $`M-2`$.

**The cost.** The cost of a step is the sum over its three rows of

- $`2M`$, if the present and the next cell are covered and belong to different bars;
- $`2x`$, if the present cell is empty and the next one is covered;
- $`-2M`$, if the next cell is `<`, and $`-M`$, if the next cell is `^` or `v`.

If an empty run ends at the present cell, its length is $`M-x`$. So the cost collects twice the terms of $`T`$ that belong to the rows, where the $`-2M`$ of a bar is split between its two ends if the bar is vertical.

## 5 The certificate and the inequality for all steps

The file [`data/certificate_all_m.txt`](data/certificate_all_m.txt) contains two tables of integers. Neither depends on $`m`$. Let $`D=20000`$.

*The table $`\varphi`$.* It gives two integers $`(\alpha,\beta)`$ for each of 5,324 patterns of 3 × 3 types, and $`\varphi=\alpha M+\beta`$. It is extended to 41,216 patterns: $`\varphi`$ does not change under the reflections left–right and up–down, and it changes its sign under the transposition TR. The types are changed accordingly; for example, TR exchanges `<` and `^`. The program checks that this extension is consistent. All other patterns get the value 0.

*The table $`\Phi`$.* It has 3,267 entries, one for each *state type*. A state type consists of the types $`p`$ and $`c`$ of the three rows and, for each pair of rows that both have a clock, the class of the difference of the two clocks: $`\le-2`$, $`-1`$, $`0`$, $`1`$ or $`\ge2`$. The entry consists of five integers $`c_0,c_M,c_1,c_2,c_3`$, and

```math
\Phi=c_0+c_MM+\sum_{r}c_r\,x_r,
```

where the sum is over the rows with a free clock.

For a step $`e`$ from a state $`s`$ to a state $`s'`$ let

```math
f(e)=D\cdot\mathrm{cost}(e)+\varphi(\text{the three columns of types})+\Phi(s)-\Phi(s').
```

The three columns are the previous and the present column of $`s`$ and the present column of $`s'`$.

**Proposition 5 (computation, exact and exhaustive).** (a) For $`5\le m\le10`$ we have $`f(e)\ge0`$ for every step that obeys the rules. (b) Let $`m=11`$. If a step $`e`$ is shrunk to a step $`e'`$ for $`m=10`$ as described below, then $`f(e)-f(e')\ge0`$. There are 258,437 such pairs.

| $`m`$ | 5 | 6 | 7 | 8 | 9 | 10 |
|---|---:|---:|---:|---:|---:|---:|
| steps | 42,591 | 55,544 | 71,725 | 91,536 | 115,379 | 143,656 |
| steps with $`f=0`$ | 485 | 598 | 772 | 985 | 1,241 | 1,544 |

The minimum is 0 in each case, and also in (b).

**Shrinking.** Let $`m\ge11`$, so $`M\ge10`$, and let $`e`$ be a step from the state $`s`$. Consider the set of points that consists of $`0`$, $`M-1`$ and the free clocks of $`s`$. It has at most five points, so there are at most four gaps between neighbouring points. Their sum is $`M-1\ge9>4\cdot2`$. So there are neighbouring points $`a<b`$ with $`b-a\ge3`$. Choose such a gap. Replace $`M`$ by $`M-1`$ and lower every clock of $`s`$ that is at least $`b`$ by 1. We claim that this gives a step $`e'`$ for $`m-1`$ with the same types and the same state types.

- *The clocks stay in their ranges.* The fixed values $`0,M-1,M`$ become the fixed values for $`M-1`$. A free clock that is lowered was at least 3 and at most $`M-2`$. A free clock that is not lowered is at most $`a\le M-4`$.
- *The classes of $`s`$ stay.* The difference of two clocks does not change if both or neither are lowered. If one is lowered, the difference was at least 3 and is now at least 2 in absolute value, with the same sign.
- *The same next types are possible.* The rules distinguish only the cases $`x=0`$, $`x=1`$ and $`x\ge2`$. A lowered clock was at least 3 and is now at least 2.
- *The classes of $`s'`$ stay.* A clock of $`s'`$ either continues a clock of $`s`$ and equals $`x-1`$, or it is new and equals $`M-1`$ or $`M`$. For two continuing clocks the difference is the same as in $`s`$. For two new clocks it does not change. Compare now a new clock with a continuing one. If the continuing clock was fixed in $`s`$, it equals $`M-1`$ or $`M-2`$ in $`s'`$ and is lowered together with the new one, so the difference stays. If it was free in $`s`$ and was lowered, the difference stays too. If it was free and was not lowered, it is at most $`M-5`$ in $`s'`$. Then the difference is at least 4, and afterwards it is at least 3.

**Proposition 6 (computer-assisted proof).** For every $`m\ge5`$ and every step $`e`$ that obeys the rules, $`f(e)\ge0`$.

*Proof.* For $`m\le10`$ this is Proposition 5 (a). Let $`m\ge11`$. Choose a gap and shrink $`e`$ to $`e'`$. By induction $`f(e')\ge0`$, so it is enough to show $`f(e)\ge f(e')`$.

For fixed types and state types, $`f`$ is a function of degree one in $`M`$ and the free clocks of $`s`$, with fixed coefficients: the clocks of $`s'`$ are $`x-1`$, $`M-1`$ or $`M`$. So the difference $`f(e)-f(e')`$ depends only on the types, the state types and the set of clocks that are lowered. It does not depend on the sizes of the gaps.

Every such combination already occurs for $`m=11`$. To see this, change the sizes of the gaps. Shorten every gap that was not chosen and is larger than 2 to 2. There are at most three gaps that were not chosen, so their sum is now at most 6. Give the chosen gap the size that makes the total 9; it is at least 3. (If it has to grow, let it grow first, so that $`M`$ never falls below 10.) These changes consist of shrinking steps as above and of their inverses, always at gaps that are at least 3 before shrinking. So the types, the state types and the set of clocks above the chosen gap stay the same, and we have a step for $`M=10`$. For it the difference is not negative by Proposition 5 (b). $`\square`$

## 6 From the steps to the plane

Let $`P`$ be a maximal packing of the plane and $`P'`$ its transpose. Let $`Q`$ be a square of $`N\times N`$ positions and $`Q'`$ the transposed square. For a function $`g`$ on the plane with $`|g|\le G`$ and $`t=(t_1,t_2)`$ we use

```math
\Bigl|\sum_{z\in Q}g(z+t)-\sum_{z\in Q}g(z)\Bigr|\le2\,(|t_1|+|t_2|)\,NG,
\qquad\text{(1)}
```

because one step exchanges $`N`$ positions for $`N`$ others.

For a position $`z=(r,c)`$ let $`f(z)`$ be the value of $`f`$ for the step from column $`c`$ to column $`c+1`$ in the strip of the rows $`r,r+1,r+2`$. Let $`\gamma(z)`$ be the part of the cost of the step from $`c`$ to $`c+1`$ that comes from row $`r`$ alone. Let $`f'`$ and $`\gamma'`$ be the same functions for $`P'`$. By Proposition 6

```math
0\le\sum_{z\in Q}f(z)+\sum_{z\in Q'}f'(z).
\qquad\text{(2)}
```

Let $`X`$ be the number of covered cells of $`P`$ in $`Q`$.

**Lemma 7 (proof).**

```math
\Bigl|\sum_{z\in Q}\gamma(z)+\sum_{z\in Q'}\gamma'(z)-\frac2m\bigl((m^2+1)X-2mN^2\bigr)\Bigr|\le14MN.
```

*Proof.* Let $`X_h`$ and $`X_v`$ be the numbers of cells in $`Q`$ that are covered by horizontal and by vertical bars of $`P`$, and $`E=N^2-X`$. Consider the pairs of a cell $`z\in Q`$ and its right neighbour $`z^+`$. Let $`h`$ be the number of pairs in which $`z^+`$ is `<`, and $`i`$ the number of those in which $`z^+`$ is `=` or `>`. Then $`h+i=X_h+e_h`$, where $`|e_h|\le N`$, since in each row the cells $`z^+`$ are the cells $`z`$ shifted by one. Similarly $`z^+`$ is covered by a vertical bar in $`X_v+e_v`$ pairs with $`|e_v|\le N`$. Let $`k`$ be the number of pairs in which both cells are covered, by different bars, and $`\varrho`$ the number of pairs in which $`z`$ is empty and $`z^+`$ is covered. Then $`k+\varrho+i=X_h+X_v+e_h+e_v`$.

If $`z`$ is empty and $`z^+`$ is covered, then an empty run of length $`M-x`$ ends at $`z`$. The sum of these lengths is $`E+e_1`$. In one row, the runs that begin outside $`Q`$ can add at most $`M`$ cells, and the empty cells of a run that does not end in $`Q`$ are at most $`M`$. So $`|e_1|\le MN`$. Let $`u`$ be the number of pairs in which $`z^+`$ is `^` or `v`. Then

```math
\begin{aligned}
\sum_{z\in Q}\gamma(z)&=2Mk+2(M\varrho-E-e_1)-2Mh-Mu\\
&=2M(X_v+e_v)-2E-2e_1-Mu .
\end{aligned}
```

In the second step we used $`k+\varrho-h=X_h+X_v+e_h+e_v-(h+i)=X_v+e_v`$.

Now count the ends of vertical bars in $`Q`$ by columns. A vertical bar inside $`Q`$ has $`m`$ cells and two ends in $`Q`$. A bar that is cut by the border and has one end in $`Q`$ has $`t`$ cells there with $`1\le t\le m-1`$, and $`|2t-m|\le m-2`$. If no end of a bar lies in $`Q`$, all $`N\le m-2`$ cells of $`Q`$ in this column belong to it. So in each column the number of ends in $`Q`$, multiplied by $`m`$, differs from twice the number of cells of vertical bars by at most $`2(m-2)`$. With one more shift, $`|u-\frac2mX_v|\le3N`$.

For $`P'`$ and $`Q'`$ the roles of $`X_h`$ and $`X_v`$ are exchanged. Adding both equations gives

```math
2MX-4(N^2-X)-\frac{2M}mX+\text{error},\qquad|\text{error}|\le4MN+4MN+6MN,
```

and $`2M+4-\frac{2M}m=\frac{2(m^2+1)}m`$. $`\square`$

**Proof of Theorem A (b) for $`m\ge5`$.** We estimate the three parts of (2).

*The cost.* The cost of a step is $`\gamma(z)+\gamma(z+(1,0))+\gamma(z+(2,0))`$, and $`|\gamma|\le2M`$. By (1) its sum over $`Q`$ differs from $`3\sum_Q\gamma`$ by at most $`12MN`$. The same holds for $`P'`$. With Lemma 7 the costs in (2) add up to $`\frac6m((m^2+1)X-2mN^2)`$ with an error of at most $`(42+24)MN`$.

*The table $`\varphi`$.* The pattern of the step at $`z=(r,c)`$ has its centre at the cell $`(r+1,c)`$. The pattern of $`P'`$ with centre $`(i,j)`$ is the transpose of the pattern of $`P`$ with centre $`(j,i)`$, and $`\varphi`$ changes its sign under TR. So the sum of $`\varphi`$ in (2) is the difference between the sum over the patterns of $`P`$ with centres in $`Q+(1,0)`$ and the sum over those with centres in $`Q+(0,1)`$. By (1) it is at most $`4N\max|\varphi|`$.

*The table $`\Phi`$.* In each strip the terms $`\Phi(s)-\Phi(s')`$ cancel except at the two ends. There are $`N`$ strips for $`P`$ and $`N`$ for $`P'`$. So the sum is at most $`4N\max|\Phi|`$.

*The constant.* Since $`M\ge4`$ and all clocks lie between $`0`$ and $`M`$, we have $`|\varphi|\le aM`$ and $`|\Phi|\le bM`$, where $`a`$ is the maximum of $`|\alpha|+|\beta|/4`$ and $`b`$ the maximum of $`|c_M|+|c_0|/4+|c_1|+|c_2|+|c_3|`$. The program finds $`a=99487401/4`$ and $`b=60688684`$. Together,

```math
0\le\frac{6D}m\bigl((m^2+1)X-2mN^2\bigr)+\bigl(66D+4(a+b)\bigr)MN .
```

Hence

```math
X\ge\frac{2m}{m^2+1}N^2-\frac{mM}{m^2+1}\Bigl(11+\frac{2(a+b)}{3D}\Bigr)N .
```

The first factor in front of $`N`$ is less than 1, and the second is less than $`2864`$. $`\square`$

*Lean (version 4).* Theorem A (b) for $`m\ge5`$ is also proved in Lean 4 with Mathlib (`lean/TheoremA5/`, theorems `prop6_cert`, `theoremA_b` and `lowerDensity_ge`), with the same constant $`2864`$. The tables of `certificate_all_m.txt` are written into the files, and the program `lean/TheoremA5/check_tables.py` checks that the search trees in the files give exactly these tables. The checks of Proposition 5 run in the Lean kernel (`decide +kernel`, no `native_decide`); the steps are enumerated through an index, and the Lean proof shows that every step that obeys the rules is reached. Lemma 7 is proved through two identities between functions on the cells instead of the counting above, and a shift is bounded by $`N`$ times the range of the function instead of (1). Together this gives the error $`60MN`$, up to terms of lower order, in place of $`66MN`$ for the costs. That $`\varphi`$ changes its sign under TR is checked in the kernel for the listed patterns and their images. `lean/TheoremA5/README.md` lists these differences.

For a periodic packing the error terms vanish if one sums over a period. Then the sum of $`f`$ over the packing and its transpose is exactly $`6DT`$, with $`T`$ from Section 3.

## 7 Four cells, and five cells once more

The proof of Section 5 uses $`M\ge4`$. For $`m=4`$ a certificate on small windows is enough. The same method works for $`m=5`$ and gives a second proof in that case. AMR-2026-020 contains another proof for $`m=4`$, with $`4\times4`$ windows and a larger certificate.

**Labels.** Use the labels `a`, `b`, … for the cells of a horizontal bar from left to right, and `A`, `B`, … for those of a vertical bar from top to bottom. A rectangular pattern of labels and dots is *legal* if two adjacent cells always agree on whether a bar continues from one to the other, and if no $`m`$ consecutive cells in a row or column are empty. Every window cut out of a maximal packing is legal. LR, UD and TR denote the reflections and the transposition of a pattern, with the labels changed accordingly, and $`K=\lbrace \mathrm{id},\mathrm{LR},\mathrm{UD},\mathrm{LR} \mathrm{UD}\rbrace`$.

**The certificates.** Let $`p/q`$ be $`8/17`$ for $`m=4`$ and $`5/13`$ for $`m=5`$. A certificate consists of three tables of integers, which are 0 for all patterns that are not listed: $`H`$ for $`3\times(m-1)`$ patterns, $`V`$ for $`2\times m`$ patterns and $`W`$ for $`3\times3`$ patterns. (In the files $`W`$ is called `T`.) For a legal $`3\times m`$ window $`w`$ with $`\mathrm{cov}(w)`$ covered cells let

```math
\begin{aligned}
s(w)=D\,(q\,\mathrm{cov}(w)-3mp)-\sum_{g\in K}\bigl[&H((gw)^{\mathrm{left}})-H((gw)^{\mathrm{right}})+V((gw)^{\mathrm{top}})-V((gw)^{\mathrm{bot}})\\
&+W(gw|_3)-W(\mathrm{TR}(gw|_3))\bigr].
\end{aligned}
```

Here left and right mean the first and the last $`m-1`$ columns, top and bottom mean the first two and the last two rows, and $`u|_3`$ consists of the first three columns of $`u`$.

| | $`m=4`$ | $`m=5`$ |
|---|---:|---:|
| file | [`data/certificate_8_17.txt`](data/certificate_8_17.txt) | [`data/certificate_5_13.txt`](data/certificate_5_13.txt) |
| $`D`$ | 200 | 1000 |
| entries of $`H`$ / $`V`$ / $`W`$ | 2,293 / 0 / 4,048 | 46,577 / 27,374 / 3,769 |
| largest absolute value $`M_H`$ | 516,292 | 19,583,102 |
| largest absolute value $`M_V`$ | 0 | 18,872,247 |
| largest absolute value $`M_W`$ | 656,193 | 13,773,767 |
| legal $`3\times m`$ windows | 154,039 | 2,137,010 |
| minimum of $`s`$ | 0 | 0 |
| windows with $`s=0`$ | 2,021 | 16,436 |

**Proposition 8 (computation, exact and exhaustive).** For $`m=4`$ and for $`m=5`$, $`s(w)\ge0`$ for every legal $`3\times m`$ window $`w`$.

**Theorem B (computer-assisted proof).** In every maximal packing, every square of $`N\times N`$ cells contains at least $`\frac8{17}N^2-235N`$ covered cells if $`m=4`$, and at least $`\frac5{13}N^2-2714N`$ if $`m=5`$.

*Proof.* For a $`3\times3`$ pattern $`u`$ let

```math
A(u)=\sum_{g\in K}\bigl(W(gu)-W(\mathrm{TR}\,g\,u)\bigr).
```

As $`g\mapsto\mathrm{TR} g \mathrm{TR}`$ permutes $`K`$, we have

```math
A(\mathrm{TR}\,u)=\sum_{g\in K}\bigl(W(\mathrm{TR}\,g\,u)-W(g\,u)\bigr)=-A(u).
\qquad\text{(3)}
```

Let $`P`$, $`P'`$, $`Q`$, $`Q'`$ and $`X`$ be as in Section 6. Add the numbers $`s`$ of all windows of $`P`$ with upper left cell in $`Q`$ and of all windows of $`P'`$ with upper left cell in $`Q'`$. The sum is not negative.

- *The terms with $`H`$ and $`V`$.* For each $`g`$ the difference of the two values of $`H`$ is, up to the sign, the difference of one bounded function at two horizontally adjacent positions. So by (1) its sum over $`Q`$ is at most $`2M_HN`$ in absolute value. For four elements $`g`$ and two packings this gives at most $`16M_HN`$. In the same way the terms with $`V`$ give at most $`16M_VN`$.
- *The terms with $`W`$.* The pattern $`gw|_3`$ is the image under $`g`$ of the first three columns of $`w`$, or of its last three columns if $`g`$ contains LR. These lie $`m-3`$ steps to the right of the first three. Without this shift the sum of the terms at one position would be $`A(u)`$ for the $`3\times3`$ pattern $`u`$ at this position. The two elements $`g`$ that contain LR contribute at most $`4M_W`$ to $`A`$, so by (1) the shift changes the sum by at most $`8(m-3)M_WN`$. By (3) the two sums of $`A`$, over $`Q`$ for $`P`$ and over $`Q'`$ for $`P'`$, cancel exactly. What remains is at most $`16(m-3)M_WN`$.
- *The covered cells.* By (1) the sum of $`\mathrm{cov}`$ over $`Q`$ differs from $`3mX`$ by at most $`3m(m+1)N`$. The same holds for $`P'`$ and $`Q'`$, with the same $`X`$.

Together,

```math
0\le6Dm\,(qX-pN^2)+\bigl[6Dqm(m+1)+16(M_H+M_V+(m-3)M_W)\bigr]N,
```

and division by $`6Dqm`$ gives the theorem. $`\square`$

Theorem B completes the proof of Theorem A (b).

*Lean (version 3).* For $`m=4`$, Proposition 8 and Theorem B are also proved in Lean 4 with Mathlib (`lean/TheoremB4/TheoremB4.lean`, theorems `check_sound`, `theoremB_four` and `lowerDensity_ge`), with the same constant $`235`$. The tables $`H`$ and $`W`$ of `certificate_8_17.txt` are written into the file, and the program `lean/TheoremB4/check_tables.py` compares them with the certificate. The finite check runs in the Lean kernel (`decide +kernel`, no `native_decide`). It uses precomputed values for the 14,842 patterns of $`3\times3`$ cells that occur in legal windows; these values are themselves checked against $`H`$ and $`W`$ in the kernel. The proof of Theorem B is formulated for labellings of the grid that obey the local rules, and $`P'`$ enters only through its labels. The theorem `windows_count` states the length of the enumeration that the check runs through, 154,039, and not the cardinality of the set of legal windows. `lean/TheoremB4/README.md` lists these differences.

For $`m=3`$ this method with $`3\times4`$ windows gave, in floating-point arithmetic, only the bound 0.58209, a little less than $`24/41=0.58536\ldots`$. AMR-2026-020 uses $`6\times6`$ windows.

## 8 The programs and their results

All programs use the Python standard library. All checks on which a proof depends use integers or exact fractions; the generation of examples and the diagnostic output also use floating-point arithmetic. The times were measured on an Apple M4 Max.

| Check | Program | Result | Time |
|---|---|---|---|
| Proposition 5, the constant of Section 6 | `check_all_m.py` | accepted; $`K<2864`$ | 7 s |
| Tests and controls for Sections 4 to 6 | `test_all_m.py` | passed | 18 s |
| Proposition 8, $`m=5`$ | `check_strip.py` | accepted | 21 s |
| Proposition 8, $`m=4`$ | `check_strip.py` | accepted | 1.4 s |
| Section 3 on examples | `check_contacts.py` | passed | 2 s |

The Lean proof of Proposition 8 and Theorem B for $`m=4`$ (`lean/TheoremB4/`) took 363 s and at most 5.7 GB of memory on one core of the same machine. The Lean proof of Theorem A (b) for $`m\ge5`$ (`lean/TheoremA5/`, 24 files) took 6,087 s and at most 4.6 GB; a second build took 6,059 s, with the same maximum.

The reviewer's programs, written before it opened ours, found the same numbers of steps and of equalities for $`m=5`$ to 14 and 16, the same 258,437 comparisons, and the same numbers of windows and equalities in Section 7. The programs that produced the certificates are not included. They need not be trusted.

*Tests without the induction.* For $`m=11,12,13,14,16`$ all steps were enumerated directly. The largest case has 428,944 steps. There is no step with $`f<0`$, and the minimum is 0 in each case.

*Tests on packings.* `test_all_m.py` builds 32 periodic maximal packings for $`m=5`$ to 12: the packings of Section 2, random ones, and random ones in which the number of bars was then lowered. All their steps obey the rules of Section 4, all have $`f\ge0`$, and the sum of $`f`$ over the packing and its transpose is exactly $`6DT`$. For 800 squares cut out of these packings, Lemma 7 and the last estimate of Section 6 hold. The largest error in Lemma 7 was $`2.83MN`$. For the certificates of Section 7 the mean of $`s`$ over all positions of a periodic packing and of its transpose is exactly $`3mD(qd-p)`$, where $`d`$ is the density; `check_strip.py` confirms this for the packing of Section 2 and for six random packings for each $`m`$. `check_contacts.py` asserts Propositions 1 and 3, the inequality of Lemma 2 and $`\beta\le n`$ on 240 random maximal packings ($`m=3`$ to 8) and on 1,125 packings with few bars ($`m=3`$ to 7), which contain 705 bad chains in total.

*Controls.* Each of the following changes is rejected.

| Change | Result |
|---|---|
| $`\varphi`$ changed by 1 on one pattern and its images | 8 steps with $`f<0`$ for $`m=6`$ |
| one constant $`c_0`$ lowered by 1 | 9 steps with $`f<0`$ for $`m=6`$ |
| one $`c_M`$ lowered by 1 and its $`c_0`$ raised by 5 | no step with $`f<0`$ for $`m=6`$, but 61 negative comparisons in the induction |
| $`D\cdot\mathrm{cost}`$ lowered by 1 in every step (a slightly stronger bound) | 598 steps with $`f<0`$ for $`m=6`$ |
| Section 7: one value of $`H`$ raised by 1 | at least 4 windows with $`s<0`$ for $`m=5`$, at least 88 for $`m=4`$ |
| Section 7: $`p/q`$ raised by $`10^{-6}/q`$ | $`s<0`$ for all of the 50 windows with $`s=0`$ that were tried |

The third line shows that the enumeration for one $`m`$ does not replace the comparisons.

## 9 How the results were found

This section reports the search. Nothing in it is used in the proofs.

After the exception $`m=3`$ and the case $`m=4`$ were settled in AMR-2026-020, we looked for small windows for $`m=5`$ and found that three rows are enough if one also uses the difference between a $`3\times3`$ pattern and its transpose. The identity of Proposition 1 then suggested a cost that does not mention $`m`$ except through $`M`$. With it, windows could be replaced by strips of three rows, read with clocks. For each fixed $`m`$ this gives a linear program. In floating-point arithmetic its value agreed with $`2m/(m^2+1)`$ for all values of $`m`$ that we solved, between 4 and 25. A run for $`m=30`$ did not finish.

To treat all $`m`$ at once we required that $`\varphi`$ and $`\Phi`$ have degree one in $`M`$ and the clocks, with separate coefficients for each class of clock differences. The conditions for large $`m`$ were written as conditions at the vertices of the polyhedra of clock values and along the direction of growing $`M`$. The solution was turned into integers by solving the equations of the tight steps exactly in rational numbers.

The first two certificates obtained in this way were wrong. The checker, which uses enumeration and the shrinking argument and not the vertices, found steps with $`f<0`$ for small $`m`$. In both cases the program that set up the linear program had omitted some conditions. The present certificate was computed after these omissions were repaired.

## 10 Earlier work and searches

The conjecture is Conjecture 1 in [G]. We read the author's manuscript in full. It proves $`2/(m+1)`$ (Theorem 4), states $`4m/(2m^2+m+1)`$ with an indication of the method, and refers to a picture of a packing for the conjectured value. We did not compare this picture with the packings of Section 2. Maximal packings of small density are also called *clumsy packings*; the case $`m=2`$ was treated by Gyárfás, Lehel and Tuza [GLT], whom we cite only through later papers. Walzer, Axenovich and Ueckerdt [WAU] prove general theorems for finite sets of polyominoes. According to ANS-500 and ANS-508, their bounds for single polyominoes are for translated copies only. Miller, O'Connor and Shank [MOS] study finite boards. According to ANS-508, the published version describes the conjecture as open, also for $`m=3`$ (page 54). The value for $`m=3`$, with its earlier history, is in AMR-2026-020.

On 2026-12-24 we made six web searches for a proof for some $`m\ge5`$ or for general $`m`$, with combinations of "Goddard", "mistilings", "clumsy packing", "straight polyomino", "k-mers", "maximal packing", "5/13" and the formula. We looked up in the index OpenAlex which works cite [G] (four), [GLT] (six) and [WAU] (two), and read their titles. We also read the description of a formalization of [MOS] in Lean, published in 2026; it is about finite boards and does not concern this conjecture. Two requests to the search interface of arXiv failed. ANS-500 and ANS-508 list the searches of the reviewer. None of these searches found a proof for any $`m\ge4`$ or a value for $`m=3`$. They were not exhaustive. In particular, the bachelor's thesis of S. Walzer, *Clumsy packings in the grid* (Karlsruhe, 2012), is close to the subject, and neither we nor the reviewer could obtain it. We therefore do not claim that the result is new.

## 11 What remains open

- *A proof that can be read.* The certificate for all $`m\ge5`$ has 5,324 + 3,267 entries, and we give no meaning to them. Section 3 suggests what a direct proof would have to show for $`m\ge4`$: the loss from the bad chains is always recovered. It should also explain why this fails for $`m=3`$.
- *Equality.* We have not studied which maximal packings have density $`2m/(m^2+1)`$ for $`m\ge4`$. For $`m=3`$ the covered set of a periodic packing of density $`24/41`$ is unique up to symmetries (AMR-2026-020).
- *The error term.* The constant 2864 comes from the size of the entries and is certainly far too large.
- *A review of the formal proof.* Theorem A (a), results of Section 3, Proposition 8 and Theorem B for $`m=4`$, and since version 4 Theorem A (b) for $`m\ge5`$ have been checked in a proof assistant (see the status note). The Lean proof of version 3 has not been reviewed. For the Lean proof of version 4 the statements, the definitions and the documentation were reviewed (ANS-689), but not every proof; its files were compiled twice, both times by Claude. Theorem B for $`m=5`$ (Proposition 8 for $`m=5`$ has 2,137,010 windows) is not in Lean.
- *Other dimensions and shapes.* We have not looked at bars in three dimensions or at packings with bars of several lengths.

## 12 Provenance

- The certificates, the proofs and the programs: Claude.
- Separate check of the certificate for all $`m\ge5`$ with its own programs, a written-out form of the shrinking argument (the case of continuing fixed clocks in Section 5 follows it), and the remark that an earlier form of the checker did not signal a failure in its exit status: Codex (ANS-508).
- Separate check of the certificates of Section 7, the precise form of the cancellation (3) with its error terms, and the constants 235 and 2714: Codex (ANS-500).
- Review of the note behind Section 3, the convention for counting orbits, the argument for packings that are not periodic in Corollary 4, the correction of a number, and an example of a small torus that our first program miscounted: Codex (ANS-501).
- The explicit constant 2864 and Lemma 7: Claude, after these three reports. Check of both, with its own computation of the two maxima, and the remark that `test_all_m.py` did not signal every failure: Codex (ANS-510).
- This text: Claude. Confirmation review of parts of it: Codex (ANS-510).
- The Lean files (version 2): Claude. Comparison of the statements with this text: Codex (ANS-552, ANS-555).
- The Lean proof for $`m=4`$ (version 3): Claude. Not reviewed.
- The Lean proof for $`m\ge5`$ (version 4): Claude, compiled twice by Claude, by the instance that wrote it and by another one. Review of the statements, the definitions and the documentation: Codex (ANS-689).

## References

- [G] W. Goddard, Mistilings with dominoes, *Discrete Mathematics* 137 (1995), 361–365. Author's manuscript: <https://people.computing.clemson.edu/~goddard/papers/dominoMistiling.pdf>.
- [GLT] A. Gyárfás, J. Lehel, Zs. Tuza, Clumsy packing of dominoes, *Discrete Mathematics* 71 (1988), 33–46. Not read by us.
- [MOS] E. Miller, M. O'Connor, N. Shank, Clumsy packing of polyominoes in finite space, 2024. <https://journals.calstate.edu/pump/article/download/3638/3429/>.
- [WAU] S. Walzer, M. Axenovich, T. Ueckerdt, Packing polyominoes clumsily, *Computational Geometry* 47 (2014), 52–60. <https://doi.org/10.1016/j.comgeo.2013.08.011>.

## Changes

- 2026-12-24 (version 1): first version.
- 2026-12-24 (version 2): Lean files for Theorem A (a) and Section 3; the statements about them in the status note, in Sections 11 and 12, and in `README.md`.
- 2026-12-25 (version 3): Lean proof of Proposition 8 and Theorem B for $`m=4`$ (`lean/TheoremB4/`); the statements about it in the status note, in Sections 7, 8, 11 and 12, and in `README.md`.
- 2026-12-26 (version 4): Lean proof of Theorem A (b) for $`m\ge5`$ (`lean/TheoremA5/`); the statements about it in the status note, in Sections 1, 6, 8, 11 and 12, in `README.md` and in `lean/README.md`. After the review ANS-689 the statements about that review were added, and `lean/TheoremA5/check_tables.py` and `lean/TheoremA5/README.md` were corrected as the review asked, and the statements about the second build were added; these changes were not reviewed. The Lean files were not changed.
- 2026-12-26 (correction, no new version): the sentence on the arithmetic of the programs in Section 8, after an audit by OpenAI Codex ([ANS-787](../../reviews/ANS-787-codex-audit-037.md)). It said that all programs use integers or exact fractions only. No program changed.
