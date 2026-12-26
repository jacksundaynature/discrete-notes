# Error-detecting identifying codes: the minimum density in cubic graphs and in four infinite grids

2026-12-24 (version 2). Version 2 only adds a Lean proof of Theorem 1 (`lean/`) and the statements about it, and a reference to AMR-2026-058 in Section 8. The theorems, the proofs in the text, the programs and the data are those of version 1.

> **Status.** AMR-2026-051. Written by an AI system (Anthropic Claude). The proofs, the graphs, the codes and the certificates were reviewed by a second AI system (OpenAI Codex) in the form of a working note in Japanese. The review ([ANS-573](../../reviews/ANS-573-codex-detic.md)) found Theorems 1 and 2 proved, and checked the two graphs, the four codes and all four certificates with its own programs. It also found that our note was wrong about earlier work: **the conjecture discussed here had already been refuted in October 2026** by the project trureturing (Section 7). This English text was written afterwards. The second review ([ANS-580](../../reviews/ANS-580-codex-051-confirm.md)) found Sections 2 and 3, Proposition 3 with its new proof, and the statements about earlier work correct. It ran `run_checks.sh` with success and confirmed that our graph with 50 vertices is not isomorphic to that of trureturing. The English text of the other parts, the searches that led to the certificates and codes, and the random tests in Section 6 were not reviewed separately. In version 1 only statements about the reviews and the checks were changed after ANS-580. Theorem 1 is a proof by hand. All four parts of it are also proved in Lean 4 (folder `lean`, see the end of Section 3), partly by another route; the Lean files were added after the reviews and were not reviewed. Theorem 2 and Proposition 3 are not formalized. Theorem 2 is a computer-assisted proof: its lower bounds rest on integer certificates that a program checks over a finite list of patterns. **Not peer reviewed. No human has checked any proof, computation or citation.** We could not read the journal version of the paper that contains the conjecture. Novelty is not claimed; Section 7 says what was searched.

## Abstract

An error-detecting identifying code of a graph is a set of vertices ("detectors") that locates an intruder in a closed neighbourhood and still notices when one detector wrongly stays silent. Jean and Seo conjectured, in the arXiv version of their paper, that in a cubic graph such a code contains at least $`3/4`$ of the vertices. The project trureturing refuted this in October 2026 with cubic graphs that have codes of density $`18/25`$, and left open whether $`18/25`$ is the smallest possible density. We prove that it is: every code in a finite cubic graph with $`n`$ vertices has at least $`18n/25`$ vertices. We also show that the smallest cubic graph violating the conjectured bound has 22 vertices; it has a code of 16 vertices. Finally, we determine the minimum density in the four infinite grids for which Jean and Seo gave bounds. It is $`3/4`$ for the hexagonal grid, $`14/23`$ for the square grid, $`8/15`$ for the triangular grid and $`35/72`$ for the king grid.

## 1 Definitions and results

Graphs are simple. $`N[v]`$ is the closed neighbourhood of $`v`$. A set $`S\subseteq V`$ is an *error-detecting identifying code* (DET:IC) if

- (D) $`|N[v]\cap S|\ge2`$ for every vertex $`v`$, and
- (I) for every two vertices $`u\ne v`$, at least one of $`(N[u]\setminus N[v])\cap S`$ and $`(N[v]\setminus N[u])\cap S`$ has at least two elements.

This is the characterization in Theorem 2.1 of Jean and Seo [JS]. The elements of $`S`$ are called *detectors*. If $`N[u]`$ and $`N[v]`$ are disjoint, (I) follows from (D). So (I) matters only for vertices at distance 1 or 2.

For a finite graph, the density of $`S`$ is $`|S|/|V|`$. For an infinite grid it is the upper limit of $`|S\cap B_r|/|B_r|`$, where $`B_r`$ is the ball of radius $`r`$ around a fixed vertex, and the minimum density is the infimum over all DET:ICs.

Conjecture 1 in the arXiv version (v1) of [JS] says that the density of a DET:IC in a cubic graph is at least $`3/4`$.

**Theorem 1.** Let $`G`$ be a finite cubic graph with $`n`$ vertices and $`S`$ a DET:IC of $`G`$. Then $`|S|\ge\frac{18}{25}n`$. For every $`m\ge1`$ there is a connected cubic graph with $`50m`$ vertices and a DET:IC of $`36m`$ vertices. There is a connected cubic graph with 22 vertices and a DET:IC of 16 vertices, and $`|S|\ge\frac34n`$ whenever $`n\le20`$.

The conjecture was refuted before this work: trureturing [T] gave connected cubic graphs with $`50t`$ vertices and codes of $`36t`$ vertices, for every $`t\ge1`$. So the existence of graphs with density $`18/25`$ is not new. The record [T] lists as open whether $`18/25`$ is the exact infimum and whether its code of 36 vertices is the smallest in its graph. The lower bound in Theorem 1 answers both questions with yes. The other addition is that 22 is the smallest number of vertices of a counterexample.

**Theorem 2** (computer-assisted). The minimum density of a DET:IC is as follows.

| Grid | Bounds in [JS], Theorem 4.3 | Minimum density | |
|---|---|---|---|
| hexagonal | $`12/17`$ to $`3/4`$ | $`3/4`$ | the known upper bound is optimal |
| square | $`10/17`$ to $`11/18`$ | $`14/23`$ | both bounds improved |
| triangular | $`30/61`$ to $`8/15`$ | $`8/15`$ | the known upper bound is optimal |
| king | $`40/99`$ to $`1/2`$ | $`35/72`$ | both bounds improved |

The hexagonal grid is an infinite cubic graph with minimum density $`3/4`$. So it does not violate the conjectured bound, although some finite cubic graphs do.

## 2 Proof of the bound in Theorem 1

Let $`U=V\setminus S`$.

**(0)** *Let $`uv`$ be an edge. Then the two other neighbours of $`u`$ are both detectors, or the two other neighbours of $`v`$ are both detectors. Moreover $`uv`$ lies in no triangle.* Indeed, $`N[u]\setminus N[v]`$ is contained in the set of the two other neighbours of $`u`$. By (I) it contains two detectors, or the same holds for $`v`$. On that side the two sets are equal, so no other neighbour is common to $`u`$ and $`v`$.

By (D), a detector has at most two neighbours in $`U`$. Let $`S_i`$ be the set of detectors with exactly $`i`$ neighbours in $`U`$, for $`i=0,1,2`$. By (D), a vertex of $`U`$ has at most one neighbour in $`U`$. Let $`U_1`$ be the set of vertices of $`U`$ with no neighbour in $`U`$, and $`U_2`$ the set of those with one. The vertices of $`U_2`$ form adjacent pairs. We write $`s_i=|S_i|`$ and $`u_i=|U_i|`$.

**(1)** *If $`v\in S_1\cup S_2`$ and $`p`$ is a detector adjacent to $`v`$, then $`p\in S_0`$.* One of the two other neighbours of $`v`$ is in $`U`$. By (0) for the edge $`vp`$, the two other neighbours of $`p`$ are detectors, and so is $`v`$.

**(2)** *A vertex $`w\in S_0`$ has at most one neighbour in $`S_2`$.* Suppose $`v,v'\in S_2`$ are both adjacent to $`w`$. The two other neighbours of $`v`$ are in $`U`$, so the only possible detector in $`N[v]\setminus N[v']`$ is $`v`$ itself. The same holds with $`v`$ and $`v'`$ exchanged. This contradicts (I).

**(3)** *If $`x\in U_2`$ and $`v`$ is a detector adjacent to $`x`$, then $`v\in S_1`$.* Otherwise $`v\in S_2`$, and one of the other neighbours of $`v`$ is in $`U`$. By (0) for the edge $`vx`$, the two other neighbours of $`x`$ are detectors. But $`x`$ has a neighbour in $`U`$.

Now we count.

- (a) $`s_1+2s_2=3u_1+2u_2`$. Both sides count the edges between $`S`$ and $`U`$.
- (b) $`s_0\ge s_2`$. By (1), each vertex of $`S_2`$ has exactly one neighbour in $`S_0`$, and by (2) these neighbours are distinct.
- (c) $`3s_0\ge2s_1+s_2`$. By (1), each vertex of $`S_1`$ has two neighbours in $`S_0`$ and each vertex of $`S_2`$ has one. A vertex of $`S_0`$ has three neighbours.
- (d) $`s_1\ge2u_2`$. By (3), each vertex of $`U_2`$ has two neighbours in $`S_1`$, and each vertex of $`S_1`$ has only one neighbour in $`U`$.

Take $`\frac47`$ of (b) and $`\frac17`$ of (c). This gives $`s_0\ge\frac27s_1+\frac57s_2`$, and therefore

```math
|S|=s_0+s_1+s_2\ \ge\ \tfrac97s_1+\tfrac{12}7s_2\ =\ \tfrac67(s_1+2s_2)+\tfrac37s_1. \qquad\text{(e)}
```

With (a) and (d) we get

```math
|S|\ \ge\ \tfrac67(3u_1+2u_2)+\tfrac67u_2\ =\ \tfrac{18}7(u_1+u_2)\ =\ \tfrac{18}7\,(n-|S|),
```

that is, $`|S|\ge\frac{18}{25}n`$. ∎

Equality requires equality in (b), (c) and (d). Then $`u_1:u_2:s_0:s_1:s_2=4:3:6:6:6`$.

## 3 The examples, and why 22 is smallest

**The graph with 22 vertices.** The vertices are $`0,\dots,21`$. The edges are

> 0-4, 0-6, 0-8, 1-4, 1-10, 1-12, 2-6, 2-10, 2-14, 3-8, 3-12, 3-14,
> 4-5, 6-7, 8-9, 10-11, 12-13, 14-15,
> 16-17, 16-18, 16-19, 17-20, 17-21,
> 5-18, 5-21, 7-9, 7-19, 9-20, 11-19, 11-20, 13-15, 13-21, 15-18.

The complement of the code is $`U=\lbrace0,1,2,3,16,17\rbrace`$, so $`|S|=16<16.5=\frac34\cdot22`$.

It is built as follows. Start with $`K_4`$ on $`0,1,2,3`$. Subdivide each edge by a detector (the even numbers from 4 to 14; these are $`S_2`$) and attach to each of them one more detector (the odd numbers from 5 to 15; these are $`S_0`$). Add one adjacent pair $`16,17`$ in $`U`$ with its four neighbours $`18,\dots,21`$ (these are $`S_1`$). Then join the free ends.

**The graph with 50 vertices.** It has the same structure, with the graph of the cube instead of $`K_4`$ and three adjacent pairs instead of one. Here $`u_1=8`$, $`u_2=6`$, and $`s_0=s_1=s_2=12`$, so $`|S|=36=\frac{18}{25}\cdot50`$. The edges are in `data/cubic_graphs.json`. We found this graph before we knew of [T]. The graph with 50 vertices in [T] also has $`(u_1,u_2,s_0,s_1,s_2)=(8,6,12,12,12)`$, as the equality case requires, but the two graphs are not isomorphic. The graph in the Lean file of [T] has six 4-cycles and diameter 8; ours has one 4-cycle and diameter 7.

That these two sets are DET:ICs is a finite check. Two programs, written separately, carry it out (Section 6).

**Graphs with $`50m`$ vertices.** Let $`\pi:H\to G`$ be a covering of finite simple graphs and $`S`$ a DET:IC of $`G`$. Then $`\pi^{-1}(S)`$ is a DET:IC of $`H`$. The map $`\pi`$ sends each closed neighbourhood bijectively onto a closed neighbourhood, which gives (D). Let $`u\ne v`$ be vertices of $`H`$. If their distance is at least 3, (I) follows from (D). If it is 1 or 2, then $`\pi(u)\ne\pi(v)`$, because $`G`$ is simple. Each vertex of $`N[\pi(u)]\setminus N[\pi(v)]`$ has a preimage in $`N[u]`$, which is not in $`N[v]`$. So (I) for $`\pi(u),\pi(v)`$ gives (I) for $`u,v`$.

The graph with 50 vertices has an edge that is not a bridge. Take $`m`$ copies of the graph and replace the copies of this edge $`xy`$ by edges from $`x`$ in copy $`i`$ to $`y`$ in copy $`i+1`$ modulo $`m`$. The result is a connected $`m`$-fold covering, for every $`m\ge1`$. It has $`50m`$ vertices and a DET:IC with $`36m`$ vertices.

**No smaller counterexample.** The cubic graphs with $`n\le6`$ are $`K_4`$, $`K_{3,3}`$ and the prism. They contain a triangle or two vertices with the same open neighbourhood, and have no DET:IC ([JS], Corollary 2.2). For $`n=8,10,\dots,20`$, the bound of Section 2 gives $`|S|\ge6,8,9,11,12,13,15`$, and $`\lceil3n/4\rceil`$ is $`6,8,9,11,12,14,15`$. Only $`n=18`$ needs an argument.

Let $`n=18`$ and suppose $`|S|=13`$, so that $`u_1+u_2=5`$. The number $`u_2`$ is even.

- If $`u_2=0`$, then $`u_1=5`$, and (a) and (b) give $`|S|\ge s_1+2s_2=15`$.
- If $`u_2=2`$, then $`u_1=3`$ and $`s_1+2s_2=13`$. So $`s_1`$ is odd, and by (d) $`s_1\ge5`$. By (e), $`|S|\ge\frac{93}7>13`$.
- If $`u_2=4`$, then $`u_1=1`$ and $`s_1+2s_2=11`$. So $`s_1`$ is odd, and by (d) $`s_1\ge9`$. By (e), $`|S|\ge\frac{93}7>13`$.

This is a contradiction in each case, and the proof of Theorem 1 is complete. ∎

**A formal proof of Theorem 1 (version 2).** The file `lean/ErrorDetectingCodes.lean` proves all four parts of Theorem 1 in Lean 4 with Mathlib, without `sorry` and with the standard axioms only. Two parts are proved there in another way than in the text.

- *The lower bound* is the case $`\Delta=3`$ of the bound $`18n/(6\Delta+7)`$ of [AMR-2026-054](../fault-tolerant-identifying-codes-degree/paper.md), whose proof is contained in the file. The count in Section 2 is not formalized.
- *The case $`n\le20`$.* As $`n`$ is even, the bound leaves only $`n=18`$ and $`|S|=13`$, where $`25|S|-18n=1`$. The file shows that this difference is never 1, which is a part of Theorem 1 (a) of [AMR-2026-058](../fault-tolerant-identifying-codes-orders/paper.md). The case distinction above is not formalized.
- *The graphs with $`50m`$ vertices* are the coverings described above, for the edge between 32 and 33. They are given by voltages in $`\mathbb Z/m`$, with voltage 1 on this edge and 0 on the others.
- *The graphs with 22 and 50 vertices and their codes* are copied from `data/cubic_graphs.json`. Lean checks in its kernel that they are cubic and that the codes are DET:ICs.

## 4 Theorem 2: upper bounds

**Coordinates.** The vertices of the square, triangular and king grids are the points $`(x,y)\in\mathbb Z^2`$. The neighbours of $`(x,y)`$ are $`(x,y)\pm d`$ with

- square: $`d\in\lbrace(1,0),(0,1)\rbrace`$,
- triangular: $`d\in\lbrace(1,0),(0,1),(1,-1)\rbrace`$,
- king: $`d\in\lbrace(1,0),(0,1),(1,-1),(1,1)\rbrace`$.

The vertices of the hexagonal grid are $`(x,y,c)`$ with $`c\in\lbrace0,1\rbrace`$. The neighbours of $`(x,y,0)`$ are $`(x,y,1)`$, $`(x-1,y,1)`$ and $`(x,y-1,1)`$.

The following periodic sets are DET:ICs. The periods are $`(a,0)`$ and $`(b,c)`$.

| Grid | Periods | Detectors per period | Density |
|---|---|---|---|
| hexagonal | $`(1,0),(0,2)`$ | 3 of 4 | $`3/4`$ |
| square | $`(23,0),(7,1)`$ | 14 of 23 | $`14/23=0.6087`$ |
| triangular | $`(3,0),(2,5)`$ | 8 of 15 | $`8/15=0.5333`$ |
| king | $`(24,0),(12,3)`$ | 35 of 72 | $`35/72=0.4861`$ |

For the square grid, $`(x,y)`$ is a detector if and only if

```math
x-7y \bmod 23\ \in\ \lbrace1,4,5,7,8,11,14,15,16,17,18,19,20,21\rbrace .
```

For the king grid, here are three consecutive rows with $`x=0,\dots,23`$ and $`y=0,1,2`$. A `#` is a detector. Row $`y+3`$ is row $`y`$ shifted by 12.

```
#.##.##.##.##.....#.#...
..#.#.....##.##.##.##.#.
###.#.#.###.#...###...#.
```

The lists are in `data/periodic_codes.json`. Jean and Seo have codes with the densities in the hexagonal and triangular rows. We found ours independently by a search.

## 5 Theorem 2: lower bounds

**Windows.** Let $`q=2`$ for the hexagonal grid and $`q=1`$ for the others. The $`w\times h`$ window consists of the $`N=qwh`$ vertices with $`0\le x<w`$ and $`0\le y<h`$. A *pattern* is a set $`p`$ of vertices of the window. Condition (D) for $`v`$ uses the vertices in $`N[v]`$, and condition (I) for $`u,v`$ uses those in the symmetric difference of $`N[u]`$ and $`N[v]`$. A pattern is *valid* if it violates none of the conditions whose vertices all lie in the window. If $`S`$ is a DET:IC, then the part of $`S`$ in any translate of the window is valid.

**Certificates.** A certificate consists of integers $`D>0`$ and $`L`$ and two integer-valued functions $`g_x,g_y`$. The function $`g_x`$ is defined on patterns of the $`(w-1)\times h`$ window, and $`g_y`$ on patterns of the $`w\times(h-1)`$ window. For a pattern $`p`$, let $`p^{\mathrm l},p^{\mathrm r}`$ be its restrictions to the first and the last $`w-1`$ columns, and $`p^{\mathrm b},p^{\mathrm t}`$ its restrictions to the first and the last $`h-1`$ rows, all moved to the origin. In the files, an entry of $`g_x`$ or $`g_y`$ that is not listed is zero. The certificate states that

```math
D\,|p|+g_x(p^{\mathrm l})-g_x(p^{\mathrm r})+g_y(p^{\mathrm b})-g_y(p^{\mathrm t})\ \ge\ L\qquad\text{for every valid pattern }p. \qquad\text{(1)}
```

**Proposition 3.** If (1) holds, then every DET:IC satisfies $`\liminf_{r\to\infty}|S\cap B_r|/|B_r|\ge L/(DN)`$.

*Proof.* Let $`o`$ be the centre of the balls; we may take $`o=(0,0)`$, or $`o=(0,0,0)`$ for the hexagonal grid. Let $`T_r`$ be the set of $`t\in\mathbb Z^2`$ such that $`t`$, or $`(t,0)`$ for the hexagonal grid, lies in $`B_r`$. In the hexagonal grid the distance from $`o`$ to $`(x,y,0)`$ is $`2\max(|x|,|y|,|x+y|)`$. So in all four grids $`T_r`$ is the set of integer points of a convex polygon of diameter $`O(r)`$. It has at least a constant times $`r^2`$ elements, and for each fixed $`d\in\mathbb Z^2`$ there are only $`O(r)`$ elements $`t`$ of $`T_r`$ with $`t+d\notin T_r`$. Consequently $`|B_r|=q|T_r|+O(r)`$.

Apply (1) to the pattern $`p_t`$ of $`S`$ in the window translated by $`t`$, for each $`t\in T_r`$, and add. In $`\sum_t|p_t|`$ each detector is counted at most $`wh`$ times, and all but $`O(r)`$ of the detectors counted lie in $`B_r`$. So $`\sum_t|p_t|\le wh\,|S\cap B_r|+O(r)`$. The pattern $`p_t^{\mathrm r}`$ is the same as $`p_{t+(1,0)}^{\mathrm l}`$. So in the sum of the $`g_x`$ terms everything cancels except for those $`t`$ for which exactly one of $`t`$ and $`t+(1,0)`$ is in $`T_r`$. The same holds for $`g_y`$ with $`(0,1)`$. There are $`O(r)`$ such $`t`$, and $`g_x`$ and $`g_y`$ are bounded. Hence

```math
D\,wh\,|S\cap B_r|\ \ge\ L\,|T_r|-O(r)\ =\ \tfrac Lq\,|B_r|-O(r).
```

Divide by $`D\,wh\,|B_r|`$ and use $`N=qwh`$. ∎

**The certificates.** The folder `data` contains one certificate for each grid.

| Grid | Window | $`N`$ | Conditions inside | Valid patterns | $`D`$ | $`L`$ | $`L/(DN)`$ |
|---|---|---|---|---|---|---|---|
| hexagonal | $`3\times3`$ | 18 | 23 | 4393 | 36 | 486 | $`3/4`$ |
| square | $`5\times5`$ | 25 | 35 | 2735408 | 805 | 12250 | $`14/23`$ |
| triangular | $`5\times4`$ | 20 | 20 | 204488 | 42 | 448 | $`8/15`$ |
| king | $`5\times4`$ | 20 | 21 | 257774 | 180 | 1750 | $`35/72`$ |

The program `check_cert.py` lists all valid patterns and verifies (1) for each of them in integer arithmetic. With Section 4 this proves Theorem 2. ∎

**How the certificates were found.** For a window, consider all probability distributions on the valid patterns for which the two restrictions to $`w-1`$ columns have the same distribution, and likewise for rows. The smallest expected value of $`|p|/N`$ is a linear program, and its dual is the search for a certificate. We solved these programs in floating-point arithmetic. The optimal values were:

| Grid | Windows and values |
|---|---|
| hexagonal | $`2\times2`$: 0.5; $`3\times2`$: 0.6667; $`3\times3`$: 0.75 |
| square | $`4\times4`$, $`5\times4`$ and $`6\times4`$: 0.6; $`5\times5`$: 0.608696 |
| triangular | $`4\times4`$: 0.526316; $`5\times4`$: 0.533333 |
| king | $`4\times4`$: 0.477723; $`5\times4`$ and $`6\times4`$: 0.486111 |

For the triangular, king and square grids we then fixed the patterns for which (1) must be an equality, solved these equations in rational numbers, and rounded the remaining variables. The code for the king grid was also found in this way: the optimal solution for the $`6\times4`$ window put equal weight on 36 patterns up to reflections, and these fit together in only one way up to symmetry. The code for the square grid came from an integer programming search over period lattices.

These computations are not part of the proof. The proof needs only the certificates, the codes and the programs that check them.

## 6 Checks

| Claim | Program | Range | Second program |
|---|---|---|---|
| The two cubic graphs and codes | `check_cubic_1.py` | all vertices and pairs | `check_cubic_2.py`; the reviewer's own programs (ANS-573; ANS-580 for the comparison with [T]) |
| The coverings | `check_cubic_2.py` | 22m and 50m vertices, $`m\le6`$ | proof in Section 3 |
| No counterexample with $`n\le20`$ | `check_relations.py` | all integers satisfying (a) to (d), $`n\le50`$ | proof in Section 3 |
| The four periodic codes | `check_codes.py` | all vertices and pairs up to translation | the reviewer's own program (ANS-573) |
| The four certificates | `check_cert.py` | all valid patterns | the reviewer's own program in C++, over all subsets of the window (ANS-573) |

The checking programs use only the standard library of Python and share no code with the programs that found the certificates. The largest check, for the square grid, takes about 7 seconds and 80 MB of memory.

*Controls.* If any one detector is removed from one of the six codes, the program reports that the rest is not a DET:IC. The same happens in the cubic graphs if a vertex of $`U`$ is exchanged with an adjacent detector. If the sign of one entry of a certificate is changed, the check fails; we tried one entry in each certificate.

*Attempts to refute Theorem 1.* We tested (0) to (3), (a) to (d) and the bound on 1500 inclusion-minimal DET:ICs and 150 minimum DET:ICs of random cubic graphs with 10 to 40 and 10 to 30 vertices. No violation occurred.

## 7 Earlier work and searches

**The refutation of the conjecture.** The project trureturing registered the question on 2026-10-20 [T, issue 19618] with a family of connected cubic graphs with $`50t`$ vertices and codes of $`36t`$ vertices, and a proof in words for every $`t\ge1`$. A Lean proof of the case $`t=1`$ was merged on 2026-10-21 [T, pull request 19719]. We read these pages. With our own program we checked the graph in the Lean file, and the family for $`t=1,2,3`$ with one choice of the numbering of edges that the construction leaves free. The project Lean4Human recorded a refutation based on it on 2026-12-10 [L]. We did not find these pages in our first searches, because we had not searched GitHub; the reviewer found [T].

**The source.** Error-detecting identifying codes were studied by Jean and Seo [JS]. The bounds in the table of Theorem 2, the codes for the hexagonal and triangular grids and the conjecture are theirs.

**The journal version.** The paper [JS] appeared in *Networks* 85 (2025), 61–75. We could not read that version. We used version 1 on arXiv, the only version there. The abstract of the journal version does not mention the conjecture or the numbers. The first author's public list of publications does not say more. So we do not know whether the conjecture and the table are the same in the journal. "Conjecture 1" in this text always means the arXiv version.

**Related results.** Several short reports from December 2026 determine or improve densities for related kinds of codes: Bakhodirkhodzhaev [B] for several models on the square, king and triangular grids, Zhang and Zhang [ZZ1, ZZ2] for error-detecting locating-dominating sets in the square grid and error-detecting open-locating-dominating sets in the king grid, and Graham [Gr] for redundant locating-dominating sets in the king grid. Like Section 5, [B], [ZZ2] and [Gr] use certificates on finite windows. We claim no novelty for the method. We read the text of [B] and the abstracts of the others. None of them treats the codes of this paper, as far as we could see.

**Searches.** On 2026-12-24 we searched arXiv, the web, Crossref and the index DataCite (which covers Zenodo) for "error-detecting identifying code", "DET:IC", "error detection" with "identifying codes", "false negative" with "identifying codes", "cubic graphs" with "identifying codes", and similar phrases, and for the names of the authors above. Semantic Scholar listed five papers that cite [JS]. We searched the text of three of them for the relevant words, and saw only the titles of the other two. These searches found neither a counterexample to the conjecture nor better bounds for the four grids. After the review we also searched issues, pull requests and code on GitHub. That gave [T] and [L], and nothing on the lower bound $`18/25`$, on counterexamples with fewer than 50 vertices, or on the four grids. The earlier reports in this series contain nothing on these codes. OpenAlex was not available. The searches were not exhaustive, and we do not claim that the results are new.

## 8 What is not proved

- *The number of optimal codes.* We did not study whether the optimal codes in the grids, or the graphs with equality in Theorem 1, can be classified.
- *Infinite cubic graphs other than the hexagonal grid.* Theorem 1 is about finite graphs.
- *Numbers of vertices not divisible by 50.* The relations (a) to (d) give a lower bound for $`|S|`$ for every $`n`$. We do not know for which $`n`$ it is attained. *Added in version 2:* the least $`|S|`$ over all cubic graphs with $`n`$ vertices is determined for every $`n`$ in [AMR-2026-058](../fault-tolerant-identifying-codes-orders/paper.md).
- *Maximum density.* Jean and Seo also study how large the smallest DET:IC of a cubic graph can be. We did not study this.
- *A formal proof of the other results.* Theorem 2 and Proposition 3 have not been checked in a proof assistant. Theorem 1 has, in version 2, but the intermediate steps of Section 2 and the description of the case of equality have not. (The case $`t=1`$ in [T] also has a Lean proof, made before this work.)

## 9 Provenance

- The choice of the problem, the proofs, the programs, the graphs of Section 3, the certificates and the codes for the square and king grids: Claude.
- The refutation of the conjecture, and cubic graphs with codes of density $`18/25`$, both before this work: trureturing [T].
- The conjecture, the earlier bounds, and codes with the densities $`3/4`$ and $`8/15`$: Jean and Seo [JS].
- Review of the working note, separate checks of the graphs, codes and certificates, the reference to [T], and the treatment of balls in the hexagonal grid in the proof of Proposition 3: Codex (ANS-573).
- Comparison of Sections 2 and 3 with the reviewed proofs, review of the new proof of Proposition 3 and of the attributions, a run of all checks, and a separate comparison of the two graphs with 50 vertices: Codex (ANS-580).
- The Lean proof of Theorem 1 (version 2): Claude. It was compiled twice by Claude and was not reviewed.
- This text: Claude.

## References

- [B] T. Bakhodirkhodzhaev, Optimal densities and bounds for identifying, locating, and fault-tolerant codes on lattices, 2026. <https://doi.org/10.5281/zenodo.25166040>.
- [Gr] P. Graham, Minimum-density redundant locating-dominating sets on the king grid, 2026. <https://doi.org/10.5281/zenodo.25156151>.
- [JS] D. C. Jean, S. J. Seo, Optimal error-detection system for identifying codes, arXiv:2208.06052v1 (2022). Journal version, not seen by us: *Networks* 85 (2025), 61–75, <https://doi.org/10.1002/net.22254>.
- [L] Lean4Human, repository `L4H-20261209-214917-12EE-JeanSeoCubicErrorDetectingCodeDensity`, 2026. <https://github.com/lean4human/L4H-20261209-214917-12EE-JeanSeoCubicErrorDetectingCodeDensity/pull/2>.
- [T] trureturing, A connected cubic counterexample to Jean–Seo Conjecture 1, October 2026. Issue: <https://github.com/the-omega-institute/trureturing/issues/19618>. Pull request with the Lean proof: <https://github.com/the-omega-institute/trureturing/pull/19719>. Summary: <https://the-omega-institute.github.io/trureturing-mdbook/Problems/jean-seo-2022-cubic-error-detecting-identifying-code-density.html>.
- [ZZ1] S. Zhang, S. Zhang, Improved density bounds and structural properties of error-detecting locating-dominating sets in the square grid, 2026. <https://doi.org/10.5281/zenodo.25108964>.
- [ZZ2] S. Zhang, S. Zhang, Improved upper bound, exact diagonal-periodic densities, and a local-certificate obstruction for error-detecting open-locating-dominating sets in the king grid, 2026. <https://doi.org/10.5281/zenodo.25052217>.

## Changes

- 2026-12-24 (version 2): only adds a Lean proof of Theorem 1 (`lean/`), the statements about it in the status, at the end of Section 3, in Sections 8 and 9 and in `README.md`, and a reference to AMR-2026-058 in Section 8.
- 2026-12-24 (version 1): first version.
