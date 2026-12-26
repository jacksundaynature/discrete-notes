# Fault-tolerant locating-dominating sets in regular graphs: the exact range of the formula

2026-12-26 (version 2)

> **Status.** AMR-2026-079. Written by an AI system (Anthropic Claude). A second AI system (OpenAI Codex) reviewed working notes in Japanese. [ANS-696](../../reviews/ANS-696-codex-ld-exact.md) found Theorem 1, the lower bound of Theorem 2 for $`d\ne9`$ and Lemma 15 proved. [ANS-699](../../reviews/ANS-699-codex-ic-err-ld.md) found Theorem 3 proved. [ANS-700](../../reviews/ANS-700-codex-ld-n0.md) found Theorem 2 proved, with its computer-assisted parts. They asked for corrections, which are made here. This English text was written after these three reviews; the changes to the proofs and programs since then are listed at the end of Section 8. [ANS-719](../../reviews/ANS-719-codex-079-manuscript.md) is a review of the English text and of these changes. It found the changed proofs correct and asked for three corrections, which are made; the text after these corrections has not been reviewed again. Nothing here is formalized. Not peer reviewed. No human has checked any proof, computation or citation. Novelty is not claimed. **The proofs use finite computations and published theorems of Simpson (1983) and of Colbourn, Hoffman and Rees (1992) whose original texts we have not read; the reviewer compared the statements with the original papers** (Sections 8 and 9).
>
> **Version 2** (2026-12-26) replaces Theorem 3 by a version with smaller constants and adds Theorem 4, the exact value of $`n_0(d)`$ for identifying codes and $`d\le110`$ (DET:IC) or $`d\le120`$ (ERR:IC). Their proofs and programs were reviewed as a working note in English: [ANS-991](../../reviews/ANS-991-codex-review-icgap.md) found both theorems correct, checked all 111 blocks independently, and asked for two corrections in the description of the computations and a clarification of an exploratory remark, which are made. The English text of version 2 was written after that review. [ANS-1040](../../reviews/ANS-1040-codex-confirm-ic-079v2.md) is a short confirmation review of it: it found Theorems 3 and 4 and the combination with AMR-2026-094 correct, found that no stated number is affected by keeping the search logs from before the corrections, and asked for two changes of wording and pointed out a defect of one control program, which are made. **The text after these changes has not been reviewed again.** Theorem 4 also uses AMR-2026-094. ANS-699 above concerns Theorem 3 of version 1.

## Abstract

For error-detecting and error-correcting locating-dominating sets, earlier reports of this series give a formula F(d, n) for the minimum size over all d-regular graphs with n vertices, for large n. The formula is a lower bound for every n. We determine for every d ≥ 4 from which n on it is the exact value. It is exact whenever nd is even and the value of the formula exceeds 2d − 2. With one exception for each kind this is best possible: the formula fails for the largest n with nd even and value 2d − 2, which is n = ⌊2(d−1)(d+2)/3⌋ for error-detecting sets, d ≠ 5, and the largest n ≤ 2(d²−1)/3 with nd even for error-correcting sets, d ≠ 9. The lower bounds count the detectors at which all traces are as small as possible. The constructions use partial triple systems with nearly equal degrees, Langford sequences and group divisible designs, and a finite number of small systems found by computer. For error-detecting and error-correcting identifying codes we do not determine n₀(d) for every degree, but we lower the constants of an earlier report: the formula holds if its value is at least 2d + 21 and d ≥ 78, or at least 2d + 19 and d ≥ 72, respectively. Together with a lower bound of AMR-2026-094 and systems found by computer, this gives the exact value of n₀(d) for 6 ≤ d ≤ 110 and 6 ≤ d ≤ 120, respectively.

## 1 Definitions and results

Graphs are finite and simple. Let $`S`$ be a set of vertices, the *detectors*, $`s=|S|`$ and $`n=|V|`$. For a vertex $`v`$ let $`B_v=N(v)\cap S`$ and $`T_v=N[v]\cap S`$. For $`v\notin S`$ these sets are equal and are called the *trace* of $`v`$. The set $`S`$ is

- an *error-detecting locating-dominating set* (DET:LD) if $`|T_v|\ge2`$ for all $`v`$; $`B_u\ne B_v`$ for all $`u\ne v`$ in $`S`$; $`|B_v\setminus B_u|\ge2`$ or $`B_u\not\subseteq B_v`$ for all $`u\in S`$, $`v\notin S`$; and $`|B_u\setminus B_v|\ge2`$ or $`|B_v\setminus B_u|\ge2`$ for all $`u\ne v`$ outside $`S`$;
- an *error-correcting locating-dominating set* (ERR:LD) if $`|T_v|\ge3`$ for all $`v`$, and $`|(B_u\triangle B_v)\setminus\lbrace u,v\rbrace|\ge3-|\lbrace u,v\rbrace\cap S|`$ for all $`u\ne v`$;
- an *error-detecting identifying code* (DET:IC) if $`|T_v|\ge2`$ for all $`v`$, and $`|T_u\setminus T_v|\ge2`$ or $`|T_v\setminus T_u|\ge2`$ for all $`u\ne v`$;
- an *error-correcting identifying code* (ERR:IC) if $`|T_v|\ge3`$ for all $`v`$, and $`|T_u\triangle T_v|\ge3`$ for all $`u\ne v`$.

These are characterizations of Jean and Seo; for the sources see AMR-2026-072 and AMR-2026-058. Let $`p`$ and $`q`$ be as in the table, $`s_0=\lceil pn/q\rceil`$ and $`\delta_0=qs_0-pn`$. Let $`F(d,n)=s_0+1`$ if the condition in the last column holds, and $`F(d,n)=s_0`$ otherwise.

| Kind | $`p`$ | $`q`$ | $`F(d,n)=s_0+1`$ if |
|---|---|---|---|
| DET:LD | 3 | $`d+2`$ | $`s_0`$ is odd and $`\delta_0\in\lbrace0,1\rbrace`$ |
| ERR:LD | 3 | $`d+1`$ | never |
| DET:IC | 18 | $`6d+7`$ | $`\delta_0=1`$ |
| ERR:IC | 15 | $`5d+3`$ | $`\delta_0\in\lbrace1,3\rbrace`$ |

By AMR-2026-072 (LD) and AMR-2026-058 (IC), every set of the kind in question in a $`d`$-regular graph with $`n`$ vertices, $`d\ge3`$, has at least $`F(d,n)`$ elements, and for large $`n`$ with $`nd`$ even this number is attained by some $`d`$-regular graph. We call $`n`$ *admissible* (for $`d`$) if $`nd`$ is even, and we say that $`F(d,n)`$ *is attained* if some $`d`$-regular graph with $`n`$ vertices has a set of the kind in question with $`F(d,n)`$ elements. As in those reports, $`n_0(d)`$ is the least number such that $`F(d,n)`$ is attained for all admissible $`n\ge n_0(d)`$, where for odd $`d`$ the number $`n_0(d)`$ itself has to be even. AMR-2026-077 shows upper bounds of the form $`q(2d+C)/p+2`$ for $`n_0(d)`$ and large $`d`$, with $`C=269`$ for DET:LD and $`C=267`$ for ERR:LD.

**Theorem 1** (DET:LD). Let $`d\ge4`$ and $`L=\lfloor2(d-1)(d+2)/3\rfloor`$. Then $`n_0(5)=16`$, and for $`d\ne5`$

$$n_0(d)=\begin{cases}L+1&\text{if }d\text{ is even},\\L+2&\text{if }d\text{ is odd}.\end{cases}$$

Here $`L`$ is even. So for $`d\ne5`$ the number $`n=L`$, for which $`F(d,n)=2d-2`$, is the largest admissible one for which $`F(d,n)`$ is not attained.

**Theorem 2** (ERR:LD). Let $`d\ge4`$ and $`K=\lfloor2(d^2-1)/3\rfloor`$. Then $`n_0(9)=52`$, and for $`d\ne9`$

$$n_0(d)=\begin{cases}K+1&\text{if }d\text{ is even or }d\equiv3\pmod6,\\K+2&\text{if }d\equiv\pm1\pmod6.\end{cases}$$

Let $`M`$ be the largest admissible $`n`$ with $`F(d,n)=2d-2`$. We have $`F(d,n)\le2d-2`$ if and only if $`n\le2(d^2-1)/3`$. So $`M=K`$, except that $`M=K-1`$ if $`d`$ and $`K`$ are odd, which is the case for $`d\equiv3\pmod6`$. Theorem 2 says that $`F(d,n)`$ is attained for all admissible $`n\gt M`$, and that for $`n=M`$ it is attained if and only if $`d=9`$.

| $`d`$ | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 |
|---|---|---|---|---|---|---|---|---|---|
| $`n_0(d)`$ for DET:LD | 13 | 16 | 27 | 38 | 47 | 60 | 73 | 88 | 103 |
| $`n_0(d)`$ for ERR:LD | 11 | 18 | 24 | 34 | 43 | 52 | 67 | 82 | 96 |

**Theorem 3** (identifying codes). Let $`nd`$ be even, and let $`d\ge78`$ and $`F(d,n)\ge2d+21`$ for DET:IC, and $`d\ge72`$ and $`F(d,n)\ge2d+19`$ for ERR:IC. Then $`F(d,n)`$ is attained. Hence $`n_0(d)\le(6d+7)(2d+21)/18+2`$ for DET:IC and $`d\ge78`$, and $`n_0(d)\le(5d+3)(2d+19)/15+2`$ for ERR:IC and $`d\ge72`$.

In AMR-2026-077 the numbers were $`d\ge1672`$ and $`2d+543`$ for DET:IC, and $`d\ge1438`$ and $`2d+465`$ for ERR:IC. In version 1 of this report they were $`d\ge162`$ and $`2d+49`$ for DET:IC, and $`d\ge180`$ and $`2d+55`$ for ERR:IC.

For identifying codes let $`c=2d-1`$ (DET:IC) or $`c=2d`$ (ERR:IC), let $`N(d)`$ be the largest admissible $`n`$ with $`F(d,n)\le c`$, and let $`L(d)`$ be the least admissible number larger than $`N(d)`$. By Theorem 1 and Corollary 2 of AMR-2026-094, no code of size $`F(d,N(d))`$ exists for $`d\ge24`$, so $`n_0(d)\ge L(d)`$. Theorem 3 of AMR-2026-094 gives $`n_0(d)`$ for $`6\le d\le56`$ (DET:IC) and $`6\le d\le58`$ (ERR:IC); for a few degrees below 24 its value is not the number $`L(d)`$ defined here, and AMR-2026-094 lists them.

**Theorem 4** (identifying codes, computer-assisted). We have $`n_0(d)=L(d)`$ for DET:IC and $`57\le d\le110`$, and for ERR:IC and $`59\le d\le120`$.

For example, $`n_0(57)=2192`$ and $`n_0(110)=8116`$ for DET:IC, and $`n_0(59)=2346`$ and $`n_0(120)=9649`$ for ERR:IC; all values are printed by `table.py`. With AMR-2026-094, $`n_0(d)`$ is now known for $`6\le d\le110`$ (DET:IC) and $`6\le d\le120`$ (ERR:IC).

**Connected graphs.** By Theorem 1 of AMR-2026-075, a $`d`$-regular graph, $`d\ge3`$, with a set $`S`$ of one of these kinds can be changed into a connected $`d`$-regular graph on the same vertices in which $`S`$ is a set of the same kind. So all four theorems remain true if only connected graphs are considered.

**What kind of proof this is.** Theorem 1 uses a computation for $`d\le13`$ and is proved by hand for larger $`d`$, up to the known maximum size of partial triple systems. Theorem 2 uses the theorems quoted as Theorems 13 and 14, and systems found by computer: a finite number for $`d\le40`$ and 117 systems for all $`d\ge41`$. Theorem 3 uses Theorem 14 and 111 blocks found by computer. Theorem 4 uses Theorem 3, the lower bound of AMR-2026-094, and 118,575 systems found by computer; `run_checks.sh` finds 3,578 of them again (Section 8). In each case the computer finds objects, and their properties are checked by simple programs. The lower bounds are proved by hand.

## 2 Preparations

**Notation.** In the following $`H`$ is the graph induced by $`S`$, so $`B_u=N_H(u)`$ for $`u\in S`$. Let $`\delta=qs-pn`$. If $`s=F(d,n)`$, then for DET:LD $`0\le\delta\le d+3`$, and $`\delta\ge2`$ if $`s`$ is odd; for ERR:LD $`0\le\delta\le d`$.

**The edges outside $`S`$.** To give a $`d`$-regular graph with a set $`S`$ we give $`H`$ and the traces, that is, a family of $`n-s`$ subsets of $`S`$, such that every detector $`u`$ is in $`d-\deg_H(u)`$ traces. A vertex with trace $`A`$ needs $`d-|A|`$ further edges, to vertices outside $`S`$; these edges do not change any $`B_v`$ or $`T_v`$. The sum of these numbers is $`d(n-s)-ds+2|E(H)|`$, which is even if $`nd`$ is even. By a theorem of Zverovich and Zverovich (Lemma 3 of AMR-2026-072, with a proof there), $`m`$ integers between $`\beta\ge1`$ and $`\alpha`$ with even sum are the degrees of a simple graph if $`m\ge(\alpha+\beta+1)^2/(4\beta)`$. For $`d\ge5`$ this gives:

- if all traces have 2, 3 or 4 elements, $`d-1+\frac9{4(d-4)}`$ traces are enough;
- if all traces have 3 or 4 elements, $`d-2+\frac1{d-4}\le d-1`$ traces are enough.

For $`d=4`$ and traces with 3 or 4 elements the needed degrees are 1 and 0, and a matching suffices.

**Partial triple systems.** A *partial triple system* on $`s`$ points is a family of 3-subsets such that every pair of points is in at most one of them. The *degree* $`r(x)`$ of a point is the number of triples that contain it. The largest number of triples is

$$D(s)=\Bigl\lfloor\frac s3\Bigl\lfloor\frac{s-1}2\Bigr\rfloor\Bigr\rfloor,\quad\text{but one less if }s\equiv5\pmod6.$$

This is well known (Schönheim, Hanani; see the introduction of [DDG]). By removing triples we get every smaller number.

**Lemma 4** (Andersen, Hilton, Mendelsohn [AHM]). If there is a partial triple system on $`s`$ points with $`N`$ triples, there is one in which the degrees of any two points differ by at most 1.

*Proof.* Let $`r(x)\ge r(y)+2`$. Let $`M_x`$ be the set of the pairs $`\lbrace a,b\rbrace`$, $`y\notin\lbrace a,b\rbrace`$, for which $`\lbrace x,a,b\rbrace`$ is a triple, and define $`M_y`$ in the same way with $`x`$ and $`y`$ exchanged. These are matchings without a common edge, and $`|M_x|-|M_y|=r(x)-r(y)\gt0`$. So a component of $`M_x\cup M_y`$ is a path with one more edge from $`M_x`$ than from $`M_y`$. We exchange $`x`$ and $`y`$ in all triples that belong to edges of this path. A pair that contains neither $`x`$ nor $`y`$ is in the same number of triples as before. If a new triple contains $`\lbrace y,a\rbrace`$, then $`a`$ is on the path, and an old triple with $`\lbrace y,a\rbrace`$ belongs to an edge of the same path and was changed too, or it is $`\lbrace x,y,a\rbrace`$; but then $`a`$ is in no edge of $`M_x\cup M_y`$. The same holds for $`x`$. So we have a partial triple system again. The degree of $`x`$ decreased by 1 and that of $`y`$ increased by 1. The sum of the squares of the degrees decreased, so the process ends. ∎

The statement is from the abstract of [AHM]; we do not know whether the proof is the same.

**Lemma 5** (enlarging triples). Let $`\mathcal T`$ be a partial triple system and $`\mathcal A`$ a family of 4-sets on the same points, such that a 4-set and a triple have at most 2 common points, and two 4-sets too. Let every point be in at most $`k`$ triples. Let points $`w_1,\dots,w_X`$ be given, with repetitions allowed, and for each point $`w`$ let at most $`c`$ triples be *forbidden for* $`w`$. If $`|\mathcal T|\gt k+6(|\mathcal A|+X-1)+c`$, then there are different triples $`T_1,\dots,T_X`$ in $`\mathcal T`$ such that $`w_i\notin T_i`$, $`T_i`$ is not forbidden for $`w_i`$, and after $`T_i`$ is replaced by $`T_i\cup\lbrace w_i\rbrace`$ for all $`i`$, any two 3-sets have at most one common point and any two other sets at most two.

*Proof.* We choose the triples one after the other. For $`w_i`$ we avoid the at most $`k`$ triples that contain $`w_i`$, the at most $`c`$ forbidden ones, and all triples of $`\mathcal T`$ that have at least 2 common points with one of the at most $`|\mathcal A|+X-1`$ present 4-sets. A 4-set has 6 pairs, and each is in at most one triple of $`\mathcal T`$, so these are at most 6 for each 4-set. Here $`\mathcal T`$ is always the original family, also after some of its triples were enlarged. The triple from which a 4-set arose is among the avoided ones, so no triple is used twice. The set $`T_i\cup\lbrace w_i\rbrace`$ has at most $`1+1`$ points in common with each earlier 4-set and with each other triple. ∎

If two sets have 3 elements and at most one in common, or 3 and 4 elements and at most two in common, or 4 elements each and at most two in common, then one of them has at least 2 elements that are not in the other, and the symmetric difference has at least 3 elements. So the conditions for two vertices outside $`S`$ hold for all four kinds.

## 3 The lower bounds

**Proposition 6** (DET:LD). Let a $`d`$-regular graph with $`n`$ vertices have a DET:LD with $`s`$ elements, and let $`\delta=(d+2)s-3n`$. If $`4\delta\lt s`$, then $`s\ge2d-1`$.

*Proof.* Let $`x_v=|T_v|\ge2`$. Since $`\sum_vx_v=(d+1)s`$, we have $`\delta=s+\sum_v(x_v-3)=s-P-r+E`$, where $`r`$ is the number of detectors with $`x_v=2`$, that is, of the vertices of degree 1 in $`H`$, which we call *leaves*; $`P`$ is the number of traces with 2 elements; and $`E`$ is the sum of $`x_v-3`$ over all $`v`$ with $`x_v\ge4`$.

For different leaves $`u`$ the sets $`B_u`$ are different. So the set $`W`$ of the neighbours in $`H`$ of the leaves has $`r`$ elements. Two traces with 2 elements are disjoint, and such a trace $`A`$ contains no element of $`W`$: if $`B_u=\lbrace w\rbrace\subset A`$, then $`|A\setminus B_u|=1`$ and $`B_u\subseteq A`$. So $`2P\le s-r`$.

Call a detector *clean* if it is a leaf and all traces that contain it have 3 elements. The number of detectors that are not clean is at most the number $`s-r`$ of the other vertices of $`H`$, plus $`2P`$, plus the sum of $`x_v`$ over the traces with $`x_v\ge4`$. Since $`x_v\le4(x_v-3)`$ for $`x_v\ge4`$, this is at most

$$(s-r)+2P+4E\le2(s-r)+4E\le4(s-r)-4P+4E=4\delta.$$

So there is a clean detector $`u`$. It is in $`d-1`$ traces. They have 3 elements, and two traces with 3 elements have at most one common element. So $`2(d-1)\le s-1`$. ∎

**Corollary 7.** For DET:LD, $`F(d,L)`$ is not attained for $`d=4`$ and $`d\ge6`$, and $`F(5,14)`$ is not attained.

*Proof.* The number $`(d-1)(d+2)`$ is even, and it is congruent to 0 modulo 3 if $`d\equiv1\pmod3`$ and to 1 otherwise. So $`L`$ is even. We get $`F(d,L)=2d-2`$, with $`\delta=(d+2)(2d-2)-3L=0`$ if $`d\equiv1\pmod3`$ and $`\delta=2`$ otherwise. (The number $`s_0=2d-2`$ is even.) For $`d\ge6`$ and for $`d=4`$ we have $`4\delta\lt2d-2`$, which contradicts Proposition 6. For $`d=5`$ and $`n=14`$ we have $`F=6`$, $`\delta=0`$ and $`6\lt2d-1`$. ∎

**Proposition 8** (ERR:LD). Let a $`d`$-regular graph with $`n`$ vertices have an ERR:LD with $`s`$ elements, and let $`\delta=(d+1)s-3n`$. If $`4\delta\lt s`$, then $`s\ge2d-1`$.

*Proof.* Now $`x_v\ge3`$ for all $`v`$ and $`\delta=\sum_v(x_v-3)`$. In particular, all degrees in $`H`$ are at least 2. Call a detector $`u`$ *clean* if $`u`$ and its neighbours in $`H`$ have degree 2 in $`H`$ and all traces that contain $`u`$ have 3 elements. A detector $`v`$ with degree $`k\ge3`$ in $`H`$ makes at most $`k+1\le4(k-2)=4(x_v-3)`$ detectors not clean, and a trace with $`x_v\ge4`$ elements at most $`x_v\le4(x_v-3)`$. So at most $`4\delta\lt s`$ detectors are not clean, and there is a clean detector $`u`$.

Let $`B_u=\lbrace a,b\rbrace`$, $`B_a=\lbrace u,a'\rbrace`$, $`B_b=\lbrace u,b'\rbrace`$. If $`a'=b`$, then $`b'=a`$ and $`(B_u\triangle B_a)\setminus\lbrace u,a\rbrace=\emptyset`$, which is not allowed. If $`a'=b'`$, then $`B_a=B_b`$, which is not allowed. So $`u,a',b'`$ are different. A trace $`A\ni u`$ has 3 elements. If it contained $`a'`$, then $`(A\triangle B_a)\setminus\lbrace a\rbrace`$ would have at most one element, but it needs at least 2. So the traces that contain $`u`$ contain neither $`a'`$ nor $`b'`$. There are $`d-2`$ of them. Any two of them have only $`u`$ in common, since two sets with 3 elements and 2 common elements have a symmetric difference with 2 elements. So $`2(d-2)\le s-3`$. ∎

For $`n=M`$ we have $`s=F(d,M)=2d-2`$ and $`\delta=2(d^2-1)-3M`$, which is 0 if $`3\nmid d`$, 1 if $`d\equiv0\pmod6`$ and 4 if $`d\equiv3\pmod6`$. So $`4\delta\lt2d-2`$ for all $`d\ge4`$ with $`d\ne9`$, and by Proposition 8, $`F(d,M)`$ is not attained. For $`d=9`$ we have $`M=52`$, $`s=16`$ and $`4\delta=s`$, and the proposition does not apply. In Section 6 we shall see that $`F(9,52)=16`$ is attained. So the condition $`4\delta\lt s`$ in Proposition 8 cannot be replaced by $`4\delta\le s`$.

## 4 Theorem 1: the constructions

Let $`d\ge6`$, let $`n\gt L`$ be admissible and $`s=F(d,n)`$. Then $`s\ge2d-1`$: $`n\ge L+1`$ gives $`3n/(d+2)\gt2d-2`$. Let $`\delta=(d+2)s-3n`$. We have $`3(n-s)=(d-1)s-\delta`$. We first assume that there are enough triples for Lemma 5, that is, that the family of triples to be enlarged has more than $`7d+11`$ elements. This will be checked at the end.

**Even $`s`$.** Then $`s\ge2d`$. Let $`H`$ be a perfect matching. We need $`n-s`$ traces such that every detector is in $`d-1`$ of them. We have

$$n-s=\frac{(d-1)s-\delta}3\le\frac{(d-1)s}3\le\frac{s(s-2)}6,$$

so $`n-s\le D(s)`$. Take a partial triple system with $`n-s`$ triples as in Lemma 4. The average degree is $`d-1-\delta/s`$, and $`0\le\delta\le d+3\lt s`$. So all degrees are $`d-1`$ or $`d-2`$, and exactly $`\delta`$ points have the degree $`d-2`$. By Lemma 5 we enlarge $`\delta`$ different triples by these points (with $`\mathcal A=\emptyset`$, $`k=d-1`$, $`c=0`$; at most $`d-1+6(d+2)=7d+11`$ triples are avoided). Now every detector is in $`d-1`$ traces. The sets $`B_u`$, $`u\in S`$, are different and have one element, so a trace has at least 2 elements outside $`B_u`$. So all conditions for DET:LD hold.

**Odd $`s`$, conditions.** Now $`\delta\ge2`$. Let $`H`$ consist of the path $`0,1,2,3,4`$ and of $`(s-5)/2`$ further components with 2 vertices. The sets $`B_u`$ are different. A trace $`A`$ with 3 or 4 elements satisfies the condition for a detector $`u`$ and $`A`$, unless $`|A|=3`$ and $`B_u\subset A`$ with $`|B_u|=2`$. So a trace with 3 elements must not contain one of the pairs $`02,13,24`$; for traces with 4 elements there is no condition. If $`\lbrace0,4\rbrace`$ is a trace, the condition for a detector and this trace holds: the sets $`B_1,B_3`$ contain 2, and $`B_0,B_4,B_2`$ and the sets of the other detectors are not contained in $`\lbrace0,4\rbrace`$. Then no trace with 3 elements may contain the pair $`04`$; a trace with 4 elements always has 2 elements outside $`\lbrace0,4\rbrace`$.

**Odd $`s`$, the general case.** We use the trace $`\lbrace0,4\rbrace`$ and $`n-s-1`$ traces with 3 or 4 elements. The latter must cover the five vertices of the path $`d-2`$ times and all others $`d-1`$ times. Let $`N'=n-s+1`$, so $`3N'=(d-1)s-\delta+3`$, and assume for now that $`N'\le D(s)`$. Take a partial triple system with $`N'`$ triples as in Lemma 4. If $`\delta=2`$, the sum of the degrees is $`(d-1)s+1`$, so one point $`z`$ has the degree $`d`$ and all others have the degree $`d-1`$. If $`\delta\ge3`$, all degrees are at most $`d-1`$; let $`z`$ be any point that is in a triple. Take a triple that contains $`z`$. Every point is in at most $`d`$ triples, so at most $`3d`$ triples meet the chosen one. There are more than $`7d+11`$ triples, so there is a second one that is disjoint from it. We name the points such that these two triples are $`\lbrace1,3,z\rbrace`$ and $`\lbrace0,2,4\rbrace`$, and remove both. Since every pair was in at most one triple, no remaining triple contains one of the pairs $`13`$, $`02`$, $`24`$, $`04`$. The degrees of the five points $`0,\dots,4`$ are now at most $`d-2`$, and the others at most $`d-1`$. The sum of what is missing is

$$(d-1)s-5-3(n-s-1)=\delta-2.$$

By Lemma 5 we enlarge $`\delta-2`$ different triples by the missing points.

*The number $`N'`$.* Since $`s`$ is odd, $`D(s)\ge(s(s-1)/2-4)/3`$, with $`D(s)=s(s-1)/6`$ if $`s\not\equiv5\pmod6`$. If $`s\ge2d+1`$, then $`3N'\le s(s-3)/2+1\le s(s-1)/2-4`$. Let $`s=2d-1`$. Then $`(d-1)s=s(s-1)/2`$, and $`\delta\equiv(d-1)s\pmod3`$. If $`3\nmid d`$, then $`s\equiv1,3\pmod6`$ and $`\delta\equiv0\pmod3`$, so $`\delta\ge3`$ and $`N'\le D(s)`$. If $`3\mid d`$, then $`s\equiv5\pmod6`$ and $`\delta\equiv1\pmod3`$, and $`N'\le D(s)`$ if $`\delta\ge7`$. There remains the following case.

**The case $`s=2d-1`$, $`3\mid d`$, $`\delta=4`$.** If $`d`$ were odd, $`3n=(d+2)(2d-1)-4`$ would be odd, and $`n`$ would not be admissible. So $`d\equiv0\pmod6`$. Now $`n-s=D(s)`$. We do not use the trace $`\lbrace0,4\rbrace`$. Take a partial triple system with $`D(s)-1`$ triples as in Lemma 4. The sum of its degrees is $`(d-1)s-7`$ and $`s\ge11`$, so exactly 7 points have the degree $`d-2`$ and all others have the degree $`d-1=(s-1)/2`$. So the pairs that are in no triple form a 2-regular graph on these 7 points: a cycle $`C_7`$, or a triangle and a 4-cycle. We name the points and take one more trace $`A`$ with 4 elements:

- if the graph is a cycle $`C_7`$, let it be $`(0,2,4,x,1,3,y)`$, and $`A=\lbrace0,4,x,y\rbrace`$;
- otherwise let the 4-cycle be $`(0,2,4,m)`$ and the triangle $`(1,3,k)`$, and $`A=\lbrace0,4,m,k\rbrace`$. Here $`k`$ is chosen among the three vertices of the triangle such that $`\lbrace0,4,k\rbrace`$ is not a triple. This is possible, as at most one triple contains the pair $`04`$.

The pairs $`02,24,13`$ are in no triple. The set $`A`$ contains no triple: in the first case every 3-subset of $`A`$ contains one of the uncovered pairs $`4x`$ and $`y0`$; in the second case every 3-subset except $`\lbrace0,4,k\rbrace`$ contains $`4m`$ or $`m0`$. So $`A`$ has at most 2 common elements with every triple. The vertices 0 and 4 and the other two elements of $`A`$ are now in $`d-1`$ traces, and 1, 2 and 3 in $`d-2`$. This is what is needed.

**Enough triples.** In the first two cases, at least $`((d-1)s-d-6)/3`$ triples are present when the enlarging begins, and at most $`7d+11`$ are avoided. So we need $`(d-1)s\gt22d+39`$. This holds for $`d\ge14`$, since $`(d-1)(2d-1)-22d-39=2d^2-25d-38\gt0`$, and it holds for $`d\ge6`$ and $`s\ge81`$. Then there are also enough vertices outside $`S`$ for the edges between them (Section 2).

**Small degrees.** There remain $`6\le d\le13`$ with $`s\le80`$, and $`d=4,5`$. For $`6\le d\le13`$ and $`s\le80`$ the program `det.py` carries out this construction for every admissible $`n\gt L`$ and checks the definition. For $`d=4`$ and $`d=5`$ it does so for all admissible $`n`$ with $`14\le n\le260`$ and with $`20\le n\le303`$, respectively. For $`n\ge6(d+2)^2`$, that is, $`n\ge216`$ and $`n\ge294`$, the number $`F(d,n)`$ is attained by Theorem 1 of AMR-2026-072. The following three graphs, given by the edges of $`H`$ and the traces, attain the missing values. The edges outside $`S`$ exist by the inequalities of Erdős and Gallai.

| $`d`$ | $`n`$ | $`s`$ | Edges of $`H`$ | Traces |
|---|---|---|---|---|
| 4 | 13 | 7 | 04 06 12 13 23 45 | 15 26 034 245 016 356 |
| 5 | 16 | 8 | 07 16 25 34 | 012 034 135 245 01267 03467 13567 24567 |
| 5 | 18 | 8 | 07 16 25 34 | 012 034 135 236 456 147 257 067 0245 1367 |

Together with Corollary 7 this proves Theorem 1. ∎

For $`d=5`$ the value $`2d-2=8`$ is attained for $`n=16`$ and $`n=18`$. For $`d=4`$ and $`n=13`$ the construction does not work, since any two triples of the Fano plane meet.

## 5 Error-correcting sets: systems

**Definition.** Let $`k,\delta\ge0`$. A *$`(k,\delta)`$-system* on $`s`$ points consists of a 2-regular graph $`H`$ on the points, all of whose cycles have length at least 5, and of a family of sets of 3 or 4 points, the *traces*, such that exactly $`\delta`$ traces have 4 points and

1. every point is in exactly $`k`$ traces;
2. two traces with 3 points have at most one common point, and two other traces at most two;
3. for every point $`u`$, no trace with 3 points contains $`B_u`$, and no trace with 4 points contains $`B_u\cup\lbrace u\rbrace`$. Here $`B_u`$ is the set of the two neighbours of $`u`$ in $`H`$.

The number of traces of a $`(k,\delta)`$-system is $`(ks-\delta)/3`$. So $`\delta\equiv ks\pmod3`$.

**Lemma 9.** Let $`d\ge4`$, $`s\ge2d-1`$ and $`0\le\delta\le d`$, and let there be a $`(d-2,\delta)`$-system on $`s`$ points. If $`n=((d+1)s-\delta)/3`$ is admissible, there is a $`d`$-regular graph with $`n`$ vertices that has an ERR:LD with $`s`$ elements.

*Proof.* The system has $`((d-2)s-\delta)/3=n-s`$ traces. For $`d\ge5`$ this is at least $`(2d^2-6d+2)/3\ge d-1`$, so the edges outside $`S`$ exist by Section 2; for $`d=4`$ a matching suffices. All sets $`T_v`$ have at least 3 elements. For two vertices outside $`S`$ the condition follows from 2. For a detector $`u`$ and a trace $`A`$ we need $`|(A\triangle B_u)\setminus\lbrace u\rbrace|\ge2`$. If $`B_u\not\subseteq A`$, then $`A\setminus B_u`$ has at least 2 elements and $`B_u\setminus A`$ at least one, which is not $`u`$, so this holds. If $`B_u\subseteq A`$, then $`|A|=4`$ and $`u\notin A`$ by 3, and it holds too. For two detectors $`u,v`$ we need $`(B_u\triangle B_v)\setminus\lbrace u,v\rbrace\ne\emptyset`$. This holds in a 2-regular graph without cycles of length 3 and 4. ∎

**Lemma 10** (larger $`\delta`$). Let $`d\ge14`$, $`s\ge2d-1`$ and $`0\le\delta_0\le2`$. If there is a $`(d-2,\delta_0)`$-system on $`s`$ points, there is a $`(d-2,\delta)`$-system on $`s`$ points for every $`\delta\equiv\delta_0\pmod3`$ with $`\delta_0\le\delta\le d`$.

*Proof.* Remove $`(\delta-\delta_0)/3`$ traces with 3 points. Then $`\delta-\delta_0`$ incidences are missing. We apply Lemma 5 to the remaining traces with 3 points and the $`\delta_0`$ traces with 4 points, with $`k=d-2`$. For a point $`w`$ we forbid the triples $`T`$ for which $`T\cup\lbrace w\rbrace`$ contains a set $`B_u\cup\lbrace u\rbrace`$. As $`T`$ does not contain such a set, $`w`$ is $`u`$ or one of its two neighbours. For given $`w`$ there are 3 possibilities for $`u`$, and for each of them $`T`$ contains a given pair. So $`c=3`$. At most $`(d-2)+6(d-1)+3=7d-5`$ triples are avoided. The number of all traces at the end is $`((d-2)s-\delta)/3\ge(2d^2-6d+2)/3`$, so the number of triples in Lemma 5 is at least $`(2d^2-6d+2)/3-2`$. This is more than $`7d-5`$ for $`d\ge14`$, since $`2d^2-27d+11\gt0`$. ∎

**Lemma 11** (disjoint union). From a $`(k,\delta_1)`$-system on $`s_1`$ points and a $`(k,\delta_2)`$-system on $`s_2`$ points we get a $`(k,\delta_1+\delta_2)`$-system on $`s_1+s_2`$ points. ∎

A *3-GDD of type $`g^tw^1`$&#8203;* is a set of $`gt+w`$ points that is divided into $`t`$ groups with $`g`$ points and one group with $`w`$ points, together with a family of 3-subsets, the *blocks*, such that two points from different groups are in exactly one block and two points of the same group in none.

**Lemma 12** (filling the groups). Let $`s=gt+w`$, and let there be a 3-GDD of type $`g^tw^1`$, an $`(a,0)`$-system on $`g`$ points and a $`(b,\delta)`$-system on $`w`$ points, where $`a+(s-g)/2=b+(s-w)/2=k`$. Then there is a $`(k,\delta)`$-system on $`s`$ points.

*Proof.* Put a system on each group, and take the blocks as further traces. For a point of a group $`G`$ every block through it contains two of the $`s-|G|`$ points outside $`G`$, and each of these is in exactly one such block. So the point is in $`(s-|G|)/2`$ blocks, and in $`k`$ traces altogether. Two blocks have at most one common point. A block and a trace inside a group have at most one common point, since the block has at most one point in the group. The set $`B_u`$ is contained in a group, so no block contains it. The other conditions hold inside the groups. ∎

**Theorem 13** (Colbourn, Hoffman, Rees [CHR]). Let $`t\ge3`$ and $`g,w\gt0`$. A 3-GDD of type $`g^tw^1`$ exists if and only if $`w\le g(t-1)`$, $`g(t-1)+w`$ and $`gt`$ are even, and $`\frac12g^2t(t-1)+gtw\equiv0\pmod3`$.

**Theorem 14** (Simpson [Si]). Let $`D\ge2`$ and $`t\ge2D-1`$. Then there is a partition of $`\lbrace D,D+1,\dots,D+3t-1\rbrace`$ or of $`\lbrace D,D+1,\dots,D+3t\rbrace\setminus\lbrace D+3t-1\rbrace`$ into $`t`$ triples $`(x_j,y_j,z_j)`$ with $`x_j+y_j=z_j`$ and $`x_j=D+j-1`$.

These are the triples that belong to perfect and hooked Langford sequences; see Section 3 of AMR-2026-077. If $`s\gt2(D+3t)`$, the sets $`\lbrace i,i+x_j,i+z_j\rbrace`$, $`i\in\mathbb Z_s`$, $`1\le j\le t`$, are a partial triple system on $`\mathbb Z_s`$ with $`ts`$ triples, in which every point is in $`3t`$ triples and any two points of a triple have cyclic distance at least $`D`$ (Lemma 6 of AMR-2026-077).

**Lemma 15.** Let $`d\ge41`$, $`s\ge2d+11`$, $`0\le\delta\le d`$ and $`\delta\equiv(d-2)s\pmod3`$. Then there is a $`(d-2,\delta)`$-system on $`s`$ points.

*Proof.* Let $`t=\lfloor(d-2)/3\rfloor\ge13`$ and $`r=d-2-3t\in\lbrace0,1,2\rbrace`$. We take the points $`\mathbb Z_s`$ and the $`ts`$ triples from Theorem 14 with $`D=7`$, the *long* triples. This is possible, since $`t\ge2D-1`$ and $`2(7+3t)\le2d+10\lt s`$. Points of a long triple have distance at least 7.

*The graph $`H`$ and the short triples.*

- If $`3\nmid s`$, let $`H`$ consist of the edges $`\lbrace i,i+2\rbrace`$. It is one cycle of length $`s`$ or two cycles of length $`s/2`$. The two points of $`B_u`$ have distance 4. The *first class* consists of triples $`\lbrace i,i+1,i+2\rbrace`$, with distances 1, 1, 2. The *second class* consists of triples $`\lbrace i,i+3,i+6\rbrace`$, with distances 3, 3, 6. In the cyclic order $`0,1,2,\dots`$ and in the cyclic order $`0,3,6,\dots`$, which contains all points as $`3\nmid s`$, we can take up to $`\lfloor s/3\rfloor`$ consecutive disjoint triples of the class.
- If $`3\mid s`$, let $`H`$ be the cycle with the edges $`\lbrace i,i+1\rbrace`$. The two points of $`B_u`$ have distance 2. The two classes consist of the triples $`\lbrace i,i+1,i+5\rbrace`$ with $`i\equiv0`$ and with $`i\equiv1\pmod3`$, respectively. The distances are 1, 4, 5. Each class covers every point exactly once.

No pair is in two of the long and short triples, and no triple contains a set $`B_u`$.

*The number of short triples.* We need $`((d-2)s-\delta)/3=ts+m`$ traces with $`m=(rs-\delta)/3`$.

- $`r=0`$: remove $`\delta/3`$ long triples.
- $`r=1`$: take $`m\le\lfloor s/3\rfloor`$ triples of one class.
- $`r=2`$: we want $`m`$ triples of the two classes, at most $`\lfloor s/3\rfloor`$ of each. Since $`\delta\equiv2s\pmod3`$, this is possible unless $`s\equiv2\pmod3`$ and $`\delta=1`$. In this case let $`s=3h+2`$. The first class consists of $`h`$ consecutive triples; it leaves out two points $`p`$ and $`p'`$. For the second family we begin with $`p`$ in the order $`p,p+3,p+6,\dots`$ and take $`h+1`$ consecutive triples. They cover $`s+1`$ successive places of the cyclic order. So $`p`$ is covered twice, by the first and the last triple, which have no other point in common, and every other point is covered once. In total $`p'`$ is in one short triple and every other point in two.

In all cases every point is in at most $`d-2`$ triples, and exactly $`\delta`$ incidences are missing.

*The missing incidences.* We use Lemma 5 with $`k=d-2`$, $`\mathcal A=\emptyset`$, and the same forbidden triples as in the proof of Lemma 10, so $`c=3`$. At most $`7d-5`$ triples are avoided, and there are at least $`((d-2)(2d+11)-d)/3\gt7d-5`$. ∎

## 6 Theorem 2: the constructions

Let $`n\gt M`$ be admissible, $`s=F(d,n)`$ and $`\delta=(d+1)s-3n`$. Then $`s\ge2d-1`$, $`0\le\delta\le d`$ and $`\delta\equiv(d+1)s\equiv(d-2)s\pmod3`$. By Lemma 9 the following proposition proves that $`F(d,n)`$ is attained.

**Proposition 16.** Let $`d\ge4`$, $`s\ge2d-1`$, $`0\le\delta\le d`$ and $`\delta\equiv(d-2)s\pmod3`$. Then there is a $`(d-2,\delta)`$-system on $`s`$ points.

*Proof for $`4\le d\le40`$.* The program `finite.py` finds such systems with $`2d-1\le s\le4d-1`$: for $`d\le13`$ for all $`\delta`$, and for $`14\le d\le40`$ with the least $`\delta\ge0`$ in the residue class. For $`14\le d\le40`$ and these $`s`$ the other values of $`\delta`$ follow from Lemma 10. Let $`s\ge4d`$. One of the numbers $`2d-1,2d,2d+1`$ is a multiple of 3; call it $`s_1`$. There is a $`(d-2,0)`$-system on $`s_1`$ points, and $`s-s_1\ge2d-1`$. By induction there is a $`(d-2,\delta)`$-system on $`s-s_1`$ points, and Lemma 11 gives one on $`s`$ points.

*Proof for $`d\ge41`$.* If $`s\ge2d+11`$, this is Lemma 15. Let $`2d-1\le s\le2d+10`$. By Lemma 10 it is enough to find a $`(d-2,\delta_0)`$-system with the least $`\delta_0\ge0`$ in the residue class. Let

$$c=\frac s2-d+1\ \text{ for even }s,\qquad c=\frac{s-1}2-d+2\ \text{ for odd }s.$$

Then $`1\le c\le6`$. In a $`(d-2,0)`$-system every point would be in $`s-1-2(d-2)`$ pairs that are in no trace. This number is $`2c+1`$ for even $`s`$ and $`2c`$ for odd $`s`$; it depends only on $`c`$. For each parity and each $`c`$ we choose a number $`g`$ and a period $`\pi`$ as follows.

| $`s`$ | $`c`$ | $`g`$ | $`\pi`$ | largest $`w`$ |
|---|---|---|---|---|
| even | 1 to 5 | 12 | 12 | 22 |
| even | 6 | 18 | 18 | 30 |
| odd | 1 to 4 | 9 | 18 | 25 |
| odd | 5, 6 | 15 | 30 | 41 |

For a number $`x`$ of the same parity as $`s`$ let $`k(x)=(x-2c-2)/2`$ for even $`s`$ and $`k(x)=(x-2c-1)/2`$ for odd $`s`$. So $`k(s)=d-2`$, and $`k(x)+(s-x)/2=d-2`$ for all $`x`$. The file `base.json` contains, for each parity and each $`c`$, a $`(k(g),0)`$-system on $`g`$ points, and, for every residue class modulo $`\pi`$ of the right parity, a number $`w`$ in this class and a $`(k(w),\delta_w)`$-system on $`w`$ points with $`\delta_w\in\lbrace0,1,2\rbrace`$. These are 12 and 105 systems. In them $`H`$ is one cycle. (If $`k(w)=0`$, there are no traces.)

Take $`w\equiv s\pmod\pi`$ and $`t=(s-w)/g`$. Then $`t`$ is an integer, and it is even if $`s`$ is odd. We check the conditions of Theorem 13.

- *$`t\ge3`$ and $`w\le g(t-1)`$.* In the first row $`s\ge82`$, so $`gt\ge60`$, $`t\ge5`$ and $`g(t-1)\ge48`$. In the second row $`s=2d+10\ge92`$, so $`gt\ge62`$, $`t\ge4`$ and $`g(t-1)\ge54`$. In the third row $`s\ge81`$, so $`gt\ge56`$, $`t\ge7`$ and $`g(t-1)\ge54`$. In the fourth row $`s\ge2d+7\ge89`$, so $`gt\ge48`$; since $`t`$ is even, $`t\ge4`$ and $`g(t-1)\ge45`$. In each row this is more than the largest $`w`$.
- *Parity.* If $`s`$ is even, $`g`$ and $`w`$ are even. If $`s`$ is odd, $`g`$ and $`w`$ are odd and $`t`$ is even. So $`g(t-1)+w`$ and $`gt`$ are even.
- *Modulo 3.* All $`g`$ are multiples of 3, and $`gt(t-1)/2`$ is an integer.

So Lemma 12 gives a $`(d-2,\delta_w)`$-system on $`s`$ points. Its $`\delta_w`$ is at most 2 and congruent to $`(d-2)s`$, so $`\delta_w=\delta_0`$. ∎

**The case $`d=9`$.** For $`n=50`$ we have $`F(9,50)=15`$ and $`\delta=0`$, so by Proposition 8 this value is not attained. The only admissible $`n`$ with $`50\lt n\le M`$ is $`M=52`$. We have $`F(9,52)=16`$ and $`\delta=4`$. The following is a $`(7,4)`$-system on the 16 points $`0,\dots,9,a,\dots,f`$ (for 10 to 15), where $`H`$ is the cycle $`0,1,\dots,f`$:

> 289 9ad 2be 16c 56b 2af 37f 3ab 25d 8de 36d 18b 23c 4bc 05c 9cf 78c 038 127 1ae 069 67a 04f 07b 01d 58f 59e 45a 6ef 47d 149 34e 49cd 17bf 3568 02ae

The four sets with 4 points are disjoint. The traces with 3 points form a $`(6,0)`$-system. By Lemma 9, whose proof needs $`s\ge2d-1`$ only for the number of traces, which is $`36\ge d-1`$ here, $`F(9,52)`$ is attained. So $`n_0(9)=52`$.

Together with Section 3 this proves Theorem 2. ∎

## 7 Theorems 3 and 4: identifying codes

We change the proof of Theorem 1 of AMR-2026-077 in three places, and use its notation. Let $`s=F(d,n)`$ and let the constants be as follows.

| Kind | $`D`$ | $`d_0=3(2D-1)+3`$ | $`C=2D-5`$ |
|---|---|---|---|
| DET:IC | 13 | 78 | 21 |
| ERR:IC | 12 | 72 | 19 |

Let $`d\ge d_0`$ and $`s\ge2d+C`$.

**The detectors.** Section 2 of AMR-2026-077 describes the graph $`H`$ on the detectors, their order $`0,1,\dots,s-1`$, the special pairs and the number $`e`$ of kept edges. Here it is enough to know the following. For DET:IC there is a cycle of vertices $`c_i`$, each with a leaf $`l_i`$, all of whose edges but $`e\le2`$ (the edges $`c_0c_1`$, $`c_2c_3`$) are subdivided by a *middle vertex*; the order is $`l_0,c_0,m_0,l_1,c_1,m_1,\dots`$; if the number of middle vertices is odd, the first one is set aside; the others are in one special pair each, and the numbers of the two middle vertices of a special pair, counted in the list of all middle vertices, differ by at most 3. For ERR:IC there is a prism with the vertices $`a_i,b_i`$, all of whose edges but $`e\le4`$ rungs are subdivided by middle vertices; the order is $`a_i`$, $`b_i`$, the middle vertex of $`a_ib_i`$, that of $`a_ia_{i+1}`$, that of $`b_ib_{i+1}`$, for $`i=0,1,\dots`$; there are no special pairs. We change one thing for ERR:IC: the kept rungs are $`a_0b_0,\dots,a_{e-1}b_{e-1}`$, and not $`a_0b_0,a_2b_2,\dots`$. In AMR-2026-077 it is only used that the kept edges are disjoint.

A pair of detectors is *forbidden* if its distance in $`H`$ is 1 or 2 or if it is special. Every detector is in at most 7 forbidden pairs. Let $`g(u)=d-\deg_H(u)`$, reduced by 1 if $`u`$ is in a special pair. We need $`N`$ traces such that every detector $`u`$ is in $`g(u)`$ of them and exactly $`X`$ of them have 4 elements and the others 3, where $`N`$ is $`n-s`$ minus the number of the special pairs, $`X=\sum_ug(u)-3N`$, and $`0\le X\le d+3`$.

**First change: the intersections.** AMR-2026-077 requires that any two traces have at most one common element. We require this only for two traces with 3 elements; two other traces may have two common elements. As before, no trace contains a forbidden pair. By the remark after Lemma 5, the conditions for two vertices outside $`S`$ still hold if both sets are traces. The other parts of the proof in Section 2 of AMR-2026-077, about a detector and a trace, about a trace and a special pair, and about two detectors, use only that no trace contains a forbidden pair, and remain valid.

**Second change: short blocks from a finite list.** Let $`t=\lfloor(d-3)/3\rfloor`$ and $`r=d-3-3t\in\lbrace0,1,2\rbrace`$. Then $`t\ge2D-1`$, and $`2(D+3t)\le2d+2D-6\lt s`$. By Theorem 14 there are $`ts`$ long triples, in which any two detectors have cyclic distance at least $`D`$. They contain no forbidden pair, since these have distance at most 9 (AMR-2026-077). Every detector $`u`$ must be in $`r(u)=g(u)-3t`$ further traces. For DET:IC this number is $`r+2`$ for a leaf, $`r`$ for $`c_i`$ and for a middle vertex in a special pair, and $`r+1`$ for the middle vertex that is set aside. For ERR:IC it is $`r`$ for $`a_i,b_i`$ and $`r+1`$ for the middle vertices.

We divide $`0,1,\dots,s-1`$ into intervals, the *blocks*. The first one has a length $`\ell`$ with $`37\le\ell\le45`$ and $`s-\ell\equiv0\pmod9`$ for DET:IC, and $`31\le\ell\le45`$ and $`s-\ell\equiv0\pmod{15}`$ for ERR:IC. The others have length 27 or 36 for DET:IC and 15 for ERR:IC. This is possible: for DET:IC we have $`(s-\ell)/9\ge15`$, and every integer at least 6 is a sum of numbers 3 and 4. Blocks may be longer than $`D`$. All kept edges and the middle vertex that is set aside are in the first block. Since $`s+e`$ is a multiple of 3 for DET:IC and of 5 for ERR:IC, the same is true for $`\ell+e`$, so the first block ends at the end of a group $`l_i,c_i,m_i`$ or of a group of five vertices with the same $`i`$. So the first block with its numbers $`r(u)`$ and its forbidden pairs, apart from the special ones, is determined by $`r`$, $`\ell`$, $`e`$ and, for DET:IC, by the information whether a middle vertex is set aside. Every other block is determined by $`r`$ and its length. To be independent of the special pairs, we forbid for DET:IC all pairs of middle vertices whose numbers differ by at most 3. The number of types is

- for DET:IC $`3\cdot2`$ for the later blocks and $`3\cdot3\cdot3\cdot2`$ for the first one ($`r`$, $`e`$, three lengths $`\ell`$ for each $`e`$, set aside or not), together 60;
- for ERR:IC $`3`$ for the later blocks and $`3\cdot15`$ for the first one ($`r`$ and $`\ell`$, which determines $`e`$), together 48. The file contains 3 more for the length 30, which are not needed.

The files `blocks_DET.json` and `blocks_ERR.json` contain for each type a partial triple system inside the block without a forbidden pair, in which every triple has *span* (largest minus smallest position) less than $`D`$, such that $`u`$ is in $`r(u)`$ triples for all $`u`$. In the first block $`\rho\le2`$ incidences are missing, where $`\rho`$ is the residue modulo 3 of the sum of the $`r(u)`$. For the later blocks this sum is a multiple of 3: it is $`9r+6`$ for 9 and $`15r+9`$ for 15 consecutive detectors. Two points of a triple of a block have cyclic distance less than $`D`$, since the span of the triple is less than $`D`$. So no pair is in a triple of a block and in a long triple. (In version 1 every block had at most $`D`$ elements; only this consequence was used.) Hence all these triples form a partial triple system without a forbidden pair.

**Third change: the traces with 4 elements.** We have $`X\equiv\sum_ur(u)\equiv\rho\pmod3`$ and $`X\ge0`$, so $`X\ge\rho`$. We remove $`(X-\rho)/3`$ long triples. Now $`X`$ incidences are missing, and there are $`N`$ triples. We use Lemma 5 for the long triples, with $`k=d`$ and $`\mathcal A=\emptyset`$. For a detector $`w`$ we forbid the triples that contain a detector $`v`$ for which $`\lbrace v,w\rbrace`$ is a forbidden pair; these are at most $`7d`$. So at most $`d+6(d+2)+7d=14d+12`$ triples are avoided. There are at least $`ts-(d+3)/3\gt40d`$ long triples, since $`t\ge23`$ and $`s\ge2d+19`$. After the enlarging every detector $`u`$ is in $`g(u)`$ traces, $`X`$ traces have 4 elements, and no trace contains a forbidden pair. A new trace and a triple of a block have at most two common elements, as the long and the short triples form one partial triple system. This gives the traces that we need. The edges outside $`S`$ exist as in AMR-2026-077. The bound for $`n_0(d)`$ follows as Corollary 2 there. ∎

**Proof of Theorem 4.** We use the *systems* of Section 4 of AMR-2026-094: a graph $`H`$ on the $`s`$ detectors and $`n-s`$ traces with 2, 3 or 4 elements (2 only for DET:IC), such that every detector has degree $`d`$ and the definition holds; by Lemma 11 of AMR-2026-058 the edges outside $`S`$ can then be added. As said above, $`n_0(d)\ge L(d)`$; `table.py` checks again that Theorem 1 of AMR-2026-094 excludes $`N(d)`$ for every $`d`$ of Theorem 4. It remains to show that $`F(d,n)`$ is attained for every admissible $`n\gt N(d)`$.

For DET:IC and $`57\le d\le77`$ and for ERR:IC and $`59\le d\le71`$ we use the window of Section 4 of AMR-2026-094. Let $`g=\gcd(p,q)`$ and let $`(s_1,n_1)`$ be a multiple of $`(p/g,q/g)`$ with $`n_1\gt N(d)`$ and $`n_1d`$ even. The program `window.py` finds a system of size $`F(d,n)`$ for every admissible $`n`$ with $`N(d)\lt n\le N(d)+n_1`$, which includes $`n_1`$, where the slack is 0. Since $`F(d,n+n_1)=F(d,n)+s_1`$, disjoint unions give all admissible $`n\gt N(d)`$. There are between 1,192 and 4,167 values of $`n`$ for each $`d`$.

For DET:IC and $`78\le d\le110`$ and for ERR:IC and $`72\le d\le120`$, Theorem 3 covers every admissible $`n`$ with $`F(d,n)\ge2d+C`$. The program `gap.py` goes through $`n=N(d)+1,N(d)+2,\dots`$ until $`F(d,n)\ge2d+C`$ and finds a system of size $`F(d,n)`$ for every admissible $`n`$ among them, between 221 and 778 for each $`d`$. Since $`F(d,n)`$ is nondecreasing in $`n`$ (Section 3 of AMR-2026-094), every larger $`n`$ has $`F(d,n)\ge2d+C`$.

Every system printed by the search is checked again from the definitions by a separate function (`window.check`), and the proof uses only systems that were found. ∎

## 8 Computations

The programs use the standard library of Python 3 and a C++ compiler.

*Used in the proofs.*

- `det.py` (Theorem 1). The construction of Section 4, with a hill climbing search for partial triple systems and the exchanges of Lemma 4. It treats all admissible $`n`$ from the value in Theorem 1 on (for $`d=5`$ from 20 on) with $`F(d,n)\le80`$ for $`6\le d\le24`$ and $`d=36`$, and with $`F(d,n)\le130`$ for $`d=4,5`$. Every definition is checked for all pairs of vertices, and the edges outside $`S`$ with the inequalities of Erdős and Gallai. Only $`d=4`$, $`n=13`$ fails, as explained in Section 4. The proof needs $`d\le13`$ here.
- `graphs.py` checks the three graphs in the table of Section 4.
- `finite.py` (Proposition 16). The systems for $`4\le d\le40`$, 2109 in total. The function `good` in `base.py` checks the conditions of ERR:LD for traces and detectors.
- `cover.py` checks the 117 systems in `base.json` with the same function, and the conditions of Theorem 13 and Lemma 12 for all $`41\le d\lt1000`$ and $`2d-1\le s\le2d+10`$. (For these conditions the proof is given in Section 6 for all $`d`$.)
- `d9.py` checks the definition for $`d=9`$, $`n=52`$.
- `verify_blocks.py` checks the 111 blocks for Theorem 3. It puts each block at positions in whole graphs $`H`$, computes the degrees and the forbidden pairs from $`H`$, prints the largest cyclic distance of a forbidden pair (9 for DET:IC, 5 for ERR:IC, both less than $`D`$), and checks that every triple has span less than $`D`$. `base.py` is the search that produced `base.json`. The blocks were found by `span.py`, a hill climbing search that uses `cert.py`; `output/logs/span_search.txt` lists its runs, also those that found nothing (for example DET:IC with $`D=12`$ and ERR:IC with $`D=11`$; this does not show that such blocks do not exist).
- Theorem 4. `sys.cpp` is the hill climbing search for systems of AMR-2026-094. `window.py` and `gap.py` carry out the two parts of the proof; every system printed by `sys.cpp` is checked again by `window.check`, which verifies sizes, degrees, all pairs of traces and the conditions of Lemma 11 of AMR-2026-058. Both programs return a status different from 0 if a system is missing, and `window.py` also if it stops on its time limit before the last degree. `lower.py` computes $`F`$ and $`N`$, and `exc_count.py` is the inequality of Theorem 1 of AMR-2026-094. The output of the whole computation is in `output/logs/` (`win_*.txt`, `gap_*.txt`): one row for each of the 116 degrees, 118,575 systems, none missing. `table.py` reads these rows and returns the status 0 only if each degree of Theorem 4 (the ranges are fixed in the program, not read from the rows) has exactly one row, each row agrees with $`N(d)`$, the period $`(n_1,s_1)`$ or the end of the gap, and the number of admissible $`n`$, all recomputed, and shows no missing system, and if Theorem 1 of AMR-2026-094 excludes $`N(d)`$; it prints $`L(d)`$. The rows record counts and missing cases, not the systems themselves; `run_checks.sh` finds again the 3,578 systems for $`d=57`$ and $`d=78`$ (DET:IC) and $`d=59`$ and $`d=72`$ (ERR:IC).

*Tests that are not used in the proofs.*

- `small.cpp` searches completely for a DET:LD with given $`d,n,s`$. It finds none for $`(d,n)=(4,12)`$ and $`(5,14)`$, in agreement with Corollary 7, and finds the three graphs of Section 4.
- `graphs.py` also builds whole graphs with all edges, by the algorithm of Havel and Hakimi, for $`4\le d\le9`$: for DET:LD 192 graphs with $`F(d,n)\le4d`$, for ERR:LD 159 graphs with $`2d-1\le F(d,n)\le4d-1`$, that is, all admissible $`n`$ in these ranges, with $`n\gt L`$ for DET:LD, except $`d=4`$, $`n=13`$ for DET:LD, which is among the three graphs. It checks the degrees and the definitions from the adjacency lists alone.
- `compose.py` carries out Lemma 12 once for each of the 105 systems on $`w`$ points, for some $`d`$ between 20 and 46, with GDDs found by hill climbing and not from Theorem 13, sometimes with larger $`\delta`$. It checks the conditions of the definition for all pairs of vertices. In 79 of the 105 cases $`nd`$ is even, and there the inequalities of Erdős and Gallai show that the edges outside $`S`$ exist. In the other 26 cases $`nd`$ is odd, and there is no $`d`$-regular graph; these cases test only the detectors and the traces.
- `errcyc.py` carries out the proof of Lemma 15 for $`d=41,42,43,46`$ and all admissible $`n`$ with $`2d+11\le s\le2d+17`$, 309 cases.
- `ic.py` carries out the proof of Theorem 3 for 60 values of $`n`$ for each of $`d=78,79,80,90`$ (DET:IC) and $`d=72,73,74,84`$ (ERR:IC). It uses the Langford sequences of Bermond, Brouwer and Germa from AMR-2026-077 (`bbg.py`), so only degrees with $`t\equiv2D-1\pmod4`$ occur. The edges outside $`S`$ are not constructed there.

*Controls.* The checks reject the following wrong inputs: for `det.py`, `errcyc.py` and `ic.py` two elements of two traces exchanged such that sizes and degrees stay and a pair is repeated; for `verify_blocks.py` one point of a triple replaced, for all 111 types; for `window.py` the first trace of the first system of each degree replaced by a copy of the second; for `table.py` seven damaged copies of the rows (`table_ctl.py`: a deleted last row, a deleted row of a window, a duplicated row, a changed number of systems, a nonempty list of missing cases, a changed end of a gap and a changed period); for `graphs.py` one detector removed; and for `good` five inputs (`controls.py`), among them one with a repeated pair and one with a trace that contains a set $`B_u`$.

`run_checks.sh` runs everything, compares the printed results with the expected lines and returns the status 0 only if all agree. Since the reviews of the notes the programs were changed: every program that tests something now returns a status different from 0 if a test fails; `graphs.py` and the control of `det.py` are new; and for ERR:LD and $`4\le d\le8`$ `finite.py` now replaces a longer computation in the notes, which used AMR-2026-072 for large $`n`$. The reviewer checked both: the longer computation (1490 cases with $`4\le d\le8`$, ANS-700) and the new one (158 systems, ANS-719). In the proofs, Lemma 5 now combines arguments that were made separately in the notes, and Lemma 10 is stated for $`\delta_0\le2`$, which is the case that was used.

In version 2 `run_checks.sh` checks the new blocks and runs the tests of Theorem 3 with them, finds the systems of Theorem 4 for one degree of each kind and each part of the proof again, and runs `table.py` with its controls. It does not repeat the whole computation of Theorem 4; for that, compile `sys.cpp` to a file `SYS` and run `window.py SYS DET 57 78 99999`, `window.py SYS ERR 59 72 99999`, `gap.py SYS DET 78 111` and `gap.py SYS ERR 72 121` in `programs/`. After the review ANS-991, `table.py` was changed (it took the last degree from the rows and so accepted a missing last row), `table_ctl.py` is new, and `window.py` now fails if it stops on its time limit; the rows in `output/logs/` are from the run before these changes and were not recomputed.

## 9 Earlier work and searches

**This series.** The function $`F`$ and the lower bound $`F(d,n)`$ are from AMR-2026-058 and AMR-2026-072, the graphs $`H`$ and the use of Langford sequences from there and from AMR-2026-077. AMR-2026-072 has the exact range for redundant locating-dominating sets, and showed $`n_0(d)\gt(d+2)(2d-6)/3`$ and $`n_0(d)\gt(d+1)(2d-6)/3`$ for DET:LD and ERR:LD.

**Design theory.** Lemma 4 is known: according to the reviewer, who read the abstract, it is stated in the abstract of [AHM]. We have not read that paper. For $`D(s)`$ we used the description of the maximum partial triple systems in the introduction of [DDG]; we have not read the original papers. Theorem 13 is quoted from Lemma 1.1 of [CJW], where it is attributed to [CHR]; Theorem 3.2 of [Ch] states it too. We have not read [CHR]. The reviewer compared the statement with the Main Theorem on page 74 there (ANS-700). We have not read the paper [Si] of Simpson; the statement of Theorem 14 was compared with its Theorems 1 and 2 in the reviews ANS-685 and ANS-699. Filling the groups of a group divisible design, as in Lemma 12, is a standard method.

**Searches.** On 2026-12-25 and 2026-12-26 we searched arXiv, Crossref, DataCite (which covers Zenodo), the web, and issues, pull requests and repositories on GitHub, for locating-dominating sets and identifying codes together with regular graphs, triple systems and designs. We found no statement about the range of $`n`$ as in Theorems 1 to 4 outside this series, and no use of triple systems for sets of these kinds. The recent results that we saw on fault-tolerant sets of these kinds are about grids and other infinite graphs, cubic graphs and complexity. We read only titles and abstracts of most of the results. This does not show that the results are new. For version 2 we repeated the DataCite search on 2026-12-26 for identifying codes with regular graphs and with triple systems; the new records that we saw are about cubic graphs.

## 10 What is not shown

- *Degree 3.* We say nothing about $`d=3`$ here; AMR-2026-198 treats it.
- *Smaller $`n`$.* We do not determine for which $`n\lt n_0(d)`$ the number $`F(d,n)`$ is attained, or what the minimum is if it is not. The cases $`d=5`$ (DET:LD) and $`d=9`$ (ERR:LD) show that $`F(d,n)=2d-2`$ can be attained.
- *Identifying codes.* We do not claim that the constants 21 and 19 are optimal. For $`d\gt110`$ (DET:IC) and $`d\gt120`$ (ERR:IC) we do not know whether $`F(d,n)`$ is attained when its value lies between $`2d`$ and $`2d+20`$ (DET:IC) or between $`2d+1`$ and $`2d+18`$ (ERR:IC). As in AMR-2026-094 we conjecture that its lower bound is the exact value of $`n_0(d)`$ for all $`d\ge6`$; for $`d\ge24`$ this is $`n_0(d)=L(d)`$. We have not found blocks near $`F(d,n)=2d`$ with the present order of the detectors.
- *A proof without a computer.* The systems for $`d\le40`$, the 117 systems, the blocks and the systems of Theorem 4 were found by computer. We have not looked for a uniform description.
- *A formal proof.* Nothing in this report has been checked in a proof assistant.

## 11 Provenance

- The choice of the problems, the statements, the proofs apart from the contributions credited below, the programs and this text: Claude.
- The correct values of $`\delta`$ in the proof of Corollary 7, where the note had a wrong residue class; the reference [AHM] and the reference [DDG]; the existence of the second disjoint triple in Section 4; the details about the exceptional case $`r=2`$ and the count of the three forbidden triples in Lemma 15: Codex (ANS-696).
- The count of the types of blocks and the bounds for the enlarging in Section 7: Codex (ANS-699). This review also corrected and completed a theorem of the note that is not used any more, since Theorem 2 contains it.
- The check of Theorem 13 in the original paper, and the correct description of the cases of `compose.py`: Codex (ANS-700).
- The correct number of the theorem used for Theorem 3, the wording about the constants 49 and 55, and the fact that `det.py`, run alone, returned the status 0 also when its control failed: Codex (ANS-719).
- Version 2: the bound on the span of each triple in place of the length of the block, the new blocks, Theorem 4, the programs and the text: Claude. The independent check of all 111 blocks, of the threshold computations and of eight systems in completed graphs; the finding that `table.py` accepted a missing last degree and that the saved output cut the lists of values: Codex (ANS-991). The wording of the abstract and of the remark near $`F(d,n)=2d`$, and the defect of `table_ctl.py` with read-only files: Codex (ANS-1040).
- Theorem 13: Colbourn, Hoffman and Rees. Theorem 14: Simpson. Lemma 4: Andersen, Hilton and Mendelsohn.

## References

- [AHM] L. D. Andersen, A. J. W. Hilton, E. Mendelsohn, Embedding partial Steiner triple systems, *Proceedings of the London Mathematical Society* (3) 41 (1980), 557–576, <https://doi.org/10.1112/plms/s3-41.3.557>. Not seen by us; the reviewer read the abstract.
- [Ch] Y. M. Chee, Steiner triple systems intersecting in pairwise disjoint blocks, *Electronic Journal of Combinatorics* 11 (2004), R27, <https://doi.org/10.37236/1780>.
- [CHR] C. J. Colbourn, D. G. Hoffman, R. Rees, A new class of group divisible designs with block size three, *Journal of Combinatorial Theory, Series A* 59 (1992), 73–89, <https://doi.org/10.1016/0097-3165(92)90099-G>. Not seen by us; cited after [CJW] and [Ch], and compared with the original by the reviewer.
- [CJW] Y. Chang, Y. M. Chee, J. Zhou, A pair of disjoint 3-GDDs of type $`g^tu^1`$, arXiv:1008.4408; <https://doi.org/10.1007/s10623-010-9415-7>. We used the arXiv version.
- [DDG] F. Demirkale, D. Donovan, M. Grannell, Enumerations of maximum partial triple systems on 16 and 17 points, arXiv:1708.07646.
- [Si] J. E. Simpson, Langford sequences: perfect and hooked, *Discrete Mathematics* 44 (1983), 97–104, <https://doi.org/10.1016/0012-365X(83)90008-0>. Not seen by us; the reviewer checked its Theorems 1 and 2.
- AMR-2026-058: [The minimum size of fault-tolerant identifying codes in regular graphs with a given number of vertices](../fault-tolerant-identifying-codes-orders/paper.md).
- AMR-2026-072: [The minimum size of fault-tolerant locating-dominating sets in regular graphs](../fault-tolerant-locating-dominating-sets/paper.md).
- AMR-2026-075: [Codes in regular graphs can be moved to connected graphs](../connected-codes-regular-graphs/paper.md).
- AMR-2026-077: [Fault-tolerant codes in regular graphs: an explicit range, and cycles](../explicit-range-fault-tolerant-codes/paper.md).
- AMR-2026-094: [Fault-tolerant identifying codes in regular graphs: a lower bound for the range of the formula, and exact values for small degrees](../identifying-codes-range-lower-bound/paper.md).

## Changes

- 2026-12-26 (version 1): first version.
- 2026-12-26 (version 2): Theorem 3 with the constants 21 and 19 in place of 49 and 55, and with blocks whose triples have span less than $`D`$; Theorem 4; the programs and the output for them (Sections 1, 7, 8, 10, 11); a pointer to AMR-2026-198 for $`d=3`$ (Section 10). After the confirmation review ANS-1040: two changes of wording (abstract, Section 10), and `table_ctl.py` copies the logs without their permissions.
