# Redundant locating-dominating sets in the square grid have minimum density 7/16

2026-12-30 (version 2)

> **Status.** AMR-2026-210, version 2. Written by OpenAI Codex, the first linear program by Anthropic Claude. No novelty claim. Anthropic Claude checked inequality (3) with a separate program on all 2,099 admissible patterns, the cancellation in Section 4 on 60 random tori, and the periodic set from the definition; it corrected a wrong letter in the formula for $`T`$. Google Gemini reviewed the report ([GEM-014](../../reviews/GEM-014-gemini-review-210.md)): theorems, lower bound and programs correct, one wrong column in the table of Section 2, which has been corrected since. No human has checked anything.
>
> **Lean 4 (version 2).** Lean checks inequality (2) of Theorem 1. Every axis-parallel rectangle of m by n sites in the square grid contains at least (7mn − 9(m + n + 1))/16 sites of any redundant locating-dominating set. The file covers the finite rectangle bound. The density limit, the construction attaining 7/16 and the torus results are outside its scope. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and compared its statement with the report. See the [proof and checking instructions](lean/README.md).
>
> **Revision.** Version 2 (2026-12-30) adds the Lean proof and its checking instructions. The mathematical statements and written proofs are those of version 1.

## Abstract

Jean and Seo gave the interval $`[2/5,7/16]`$ for the square grid. We prove the upper endpoint is exact. Eight directed sides of a unit square give a local inequality whose extra terms cancel under translation. Its proof by hand uses six cases. Repeating a rectangle with detector lines between copies gives an explicit boundary error. Every torus $`C_m\square C_n`$ with $`m,n\ge3`$ satisfies the same density lower bound, with equality when both lengths are multiples of eight. Independent integer checks and a computation for small tori accompany the proof.

## 1. Definitions and results

The square grid has vertex set $`\mathbb Z^2`$ and edges at Manhattan distance one. Use open neighbourhoods $`N(v)`$ and closed neighbourhoods $`N[v]=N(v)\cup\{v\}`$. The following quotations are from Jean and Seo [1], pp. 2 and 4, with typography normalized.

> **Definition 7.** An LD set $`S\subseteq V(G)`$ is a subset of vertices such that $`\forall v,u\in V(G)-S`$ with $`v\ne u`$, $`\varnothing\ne N(v)\cap S\ne N(u)\cap S`$.
>
> **Definition 8.** A redundant LD (RED:LD) set is an LD set $`S\subseteq V(G)`$ such that for any detector $`v\in S`$, $`S-\{v\}`$ is also an LD set.

We use the usual requirement that every outside signature be nonempty, including for a single outside vertex, as in [2, Theorem 1.1]. In [1, Theorem 2] the characterization reads

> A set $`S\subseteq V(G)`$ is a RED:LD set if and only if the following are true:
>
> i. $`\forall v\in V(G),\ |N[v]\cap S|\ge2`$
>
> ii. $`\forall v\in S`$ and $`\forall u\in V(G)-S,\ |((N(v)\cap S)\triangle(N(u)\cap S))-\{v\}|\ge1`$
>
> iii. $`\forall v,u\in V(G)-S`$ with $`u\ne v,\ |(N(v)\cap S)\triangle(N(u)\cap S)|\ge2`$.

**Lemma 1 (PROVED).** On a simple graph these conditions are equivalent to the deletion definition. Write $`H_v=N[v]`$. Equivalently one needs
```math
 |S\cap H_v|\ge2,\qquad
 |S\cap ((H_v\triangle H_u)\cup\{u,v\})|\ge2\quad(u\ne v). \qquad\text{(1)}
```

**Proof.** Give each position a word indexed by detectors. A detector reports 2 at its own site, 1 at a neighbour and 0 elsewhere. Absence gives the all-zero word. All words are distinct exactly when the outside signatures are nonempty and pairwise distinct, since a surviving detector identifies its own site. Removing a detector deletes a coordinate, and its site must now be tested as an outside vertex. Distinctness before and after every single deletion is equivalent to two or more differing coordinates for every pair of words. A difference in just one coordinate disappears on deleting it.

Comparison with absence gives the first condition in (1). For two sites, each endpoint in $`S`$ distinguishes them. Elsewhere precisely the symmetric difference of the crosses distinguishes them. This proves (1). With two, one or zero detector endpoints the number of further distinctions required is respectively zero, one or two, giving precisely the quoted conditions. ∎

**Lemma 2 (PROVED).** In the plane it suffices to test the crosses and the diagonal pairs of unit squares in (1).

**Proof.** The two crosses at adjacent sites meet only at the endpoints, both retained by (1). At axial distance two they meet in just one site, so each cross contributes at least one other detector. Beyond distance two they are disjoint. The remaining pairs are diagonal. For such a pair the two common sites cancel, leaving the endpoints and their four neighbours exterior to the unit square. ∎

**Theorem 1 (PROVED).** Every RED:LD set $`S`$ in the plane satisfies, on every axis-parallel rectangle $`R`$ of $`m`$ by $`n`$ sites,
```math
 |S\cap R|\ \ge\ \frac{7mn-9(m+n+1)}{16}. \qquad\text{(2)}
```
The minimum density is $`7/16`$, including for lower and upper limits over rectangles with both sides tending to infinity, and over graph balls, with centres allowed to vary.

**Theorem 2 (PROVED).** On $`C_m\square C_n`$, $`m,n\ge3`$, every RED:LD set has size at least $`\lceil7mn/16\rceil`$. Equality holds if both lengths are divisible by eight. For every $`m,n\ge3`$ the minimum is at most
```math
 \left\lfloor\frac{7mn+9(2m+2n-4)}{16}\right\rfloor .
```

## 2. A construction (PROVED)

Jean and Seo [1, Figure 15(c) and Theorem 20] give the upper bound. Here is an explicit pattern, with columns indexed from 0 and rows read in increasing order of the second coordinate. Repeat it with periods $`(8,0),(0,4)`$. Each 1 is a detector.

~~~text
11011010
00100010
10101101
00100010
~~~

There are 14 detectors in 32 positions. Here is a direct check of (1). Each string lists eight counts in order of the first coordinate. The last two columns count the symmetric differences of the two closed crosses for the indicated displacement. Their endpoints already belong to the symmetric difference.

| Row | Cross | $`(1,1)`$ | $`(1,-1)`$ |
|---|---|---|---|
| 0 | 22422232 | 24224232 | 24224232 |
| 1 | 22222222 | 23242242 | 22422324 |
| 2 | 22322242 | 42322422 | 42322422 |
| 3 | 22222222 | 22422324 | 23242242 |

For example, for $`(1,1)`$ at $`(i,j)`$ add the bits at offsets $`(0,0),(1,1),(-1,0),(0,-1),(2,1),(1,2)`$. Every entry is at least two. By Lemmas 1 and 2 this verifies the deletion definition.

## 3. A local inequality by hand (PROVED)

Use a lower-case letter for the detector bit at that position.

~~~text
       t   w
   q   d   c   u
   p   a   b   z
       x   y
~~~

Write $`k=a+b+c+d`$ and $`h=ac+bd`$. A sum over arrows uses all eight orientations of a side $`a\to b`$, relabelling the **whole** diagram by the corresponding symmetry. In one orientation put $`a=(0,0), b=(1,0), d=(0,1)`$.

Define
```math
 P=\sum_{\to}\left[x(1-a+b-bc)+xy+xbz\right].
```
The coefficient of $`x`$ is $`(1-a)+b(1-c)`$, always nonnegative. Each side contributes $`2xy`$ for its two parallel exterior bits together. The products $`xbz`$ also have nonnegative coefficients.

**Lemma 3.** Every such window satisfying (1) on the four central vertices obeys
```math
 6k-14-4h+P\ \ge\ 0. \qquad\text{(3)}
```

**Proof.** Call the two exterior bits next to a corner its arms. For example $`r_a=p+x`$ counts the selected arms of $`a`$. The cross and the diagonal comparison give
```math
 r_a+k-c\ge2,\qquad r_a+r_c+a+c\ge2,
```
and their rotations. The required lower bounds on $`P`$ follow from the next six cases.

| Selected corners up to symmetry | Required $`14-6k+4h`$ | Lower bound on $`P`$ |
|---|---:|---:|
| none | 14 | 16 |
| $`a`$ | 8 | 8 |
| $`a,b`$ | 2 | 2 |
| $`a,c`$ | 6 | 6 |
| $`a,b,c`$ | 0 | 0 |
| all | −2 | 0 |

* With no selected corners all arms are selected. Their linear terms give eight and the four side pairs give eight.
* With $`a`$ alone, $`x+p\ge1`$, $`y+z\ge1`$, $`q+t\ge1`$ and $`u=w=1`$. The arms of $`c`$ contribute two together. For $`b`$, if $`z=1`$ its linear term and the side pair $`2zu`$ give three. Otherwise $`y=1`$ has weight two and the terms $`2xy+pay`$ give at least one more. Here $`pay`$ is the triple on the arrow $`b\to a`$. For $`d`$ the corresponding alternatives are $`t+2tw`$ if $`t=1`$, or $`2q+2pq+xaq`$ if $`q=1`$. These charges are disjoint. Thus $`P\ge2+3+3`$.
* With $`a,b`$ selected, $`r_c,r_d\ge1`$. Both arms of each of $`c,d`$ have weight one, giving two.
* With $`a,c`$ selected, $`r_a,r_c\ge1`$ and the comparison of $`b,d`$ gives $`r_b+r_d\ge2`$. The arms at $`b,d`$ each have weight two. The terms
  $`2xy+pay+2pq+xaq`$ contribute at least $`(x+p)(y+q)`$, and $`2uz+z c w+2wt+u c t`$ contribute at least $`(u+w)(z+t)`$. Thus the extras give at least $`y+q+z+t`$, bringing the total to at least six.
* With three or four selected corners nonnegativity suffices. ∎

## 4. Cancellation (PROVED)

For each arrow form the difference
```math
 T=x(1-a+b+y)-a(1-d+c+b)+pdt-xbc.
```
The first two products agree after shifting the first one by $`(0,1)`$. The product $`xbc`$ becomes $`pdt`$ under $`(-1,1)`$. The offsets here use the displayed orientation and transform along with it.

The local identity is
```math
 6k-14-4h+P = 8k-14+\sum_{\to}T. \qquad\text{(4)}
```
Indeed $`\sum a=2k`$, $`\sum ab=\sum ad`$, $`\sum ac=4h`$, and $`\sum pdt=\sum xbz`$ by reflection in the line through $`a,c`$. This proves (4) by expansion. In particular the six coefficients in $`P`$, in order $`x,xa,xb,xbc,xy,xbz`$, are
```math
 (1,-1,1,-1,1,1).
```

**Periodic lower bound.** Sum (3) using (4) over a rectangular period of area $`M`$. Each translated term cancels, even when the period identifies some exterior positions. Each detector is counted in four central squares with multiplicity. Thus $`32|S_{\rm period}|\ge14M`$.

**Tori.** A RED:LD set on a torus lifts to a periodic RED:LD set in the plane. Projection maps each closed cross bijectively to its image for $`m,n\ge3`$. Adjacent or diagonal sites project to distinct vertices. Every detector distinguishing those images has a distinguishing lift in the two crosses. For an endpoint use that endpoint. Any other distinguishing detector belongs to just one projected cross, so lift it there. Distinct detectors lift distinctly. This verifies Lemma 2 and proves the torus lower bound.

For $`8\mid m,n`$, the tile in Section 2 descends. A pair at distance one or two lifts along a shortest path, and the union of its crosses has coordinate spans at most four, so it projects injectively. More distant pairs have disjoint crosses. Thus (1) holds downstairs too. The period alone does not suffice on every quotient. On the $`8`$ by $`4`$ torus the sites $`(0,1),(0,3)`$ are outside the tile's detector set and have the same two detectors $`(0,0),(0,2)`$ in their signatures.

## 5. Rectangles, limits and boundary conditions (PROVED)

Repeat $`S\cap R`$ on the plane, inserting a full detector row and column between successive copies. Every site on these lines is doubly dominated. Inside a copy, each missing neighbour is replaced by a detector, and internal diagonal comparisons retain at least the old count. A diagonal pair involving a line site has that detector and an exterior neighbour along the same line, obtained by moving away from the second site. This also works for width or height one. Lemma 2 and the periodic bound give
```math
 |S\cap R|+m+n+1\ge 7(m+1)(n+1)/16,
```
which is (2). For the other direction some translate of the tile contains at most $`7mn/16`$ detectors in $`R`$ by averaging. This proves the same upper bound on the minimum intersection size after taking the floor.

For the **induced** rectangular graph $`P_m\square P_n`$, the minimum when $`m,n\ge2`$ lies between the right side of (2) and
```math
 7mn/16+mn-(m-4)_+(n-4)_+,\qquad s_+=\max(s,0).
```
The same insertion proof works since the crosses contain every old neighbour and the four exterior witnesses of a diagonal can only gain detectors. For the upper bound fill every site at distance at most one from the boundary of the chosen translate. Each boundary site has a boundary neighbour. For a diagonal touching the boundary both endpoints are filled. Other diagonals and all interior crosses have their full plane neighbourhoods. The remaining arguments of Lemma 2 apply to the induced graph. A single row or column of at least two sites admits the full set, and a singleton fails (1).

For the torus upper estimate fill two consecutive rows and two consecutive columns, totalling $`2m+2n-4`$ sites. On the remaining block use a translate with at most $`7(m-2)(n-2)/16`$ detectors. Each filled site has two distinct filled neighbours along its line. If one endpoint is on a filled line and the other lies off it, the latter has at most one neighbour on that line. Hence the first endpoint and at least one of its two line neighbours distinguish them. When both endpoints are filled they distinguish each other. For two sites in the remaining block their plane crosses together project injectively, since the block and one surrounding layer fit in a fundamental rectangle. Their distinctions persist. Every cross has at least two detectors. This proves Theorem 2.

Finally divide the plane into disjoint $`L\times L`$ squares for fixed $`L`$. The squares straddling the boundary of a graph ball of radius $`r`$ lie within $`2L`$ of its boundary, so their total area is $`O(Lr+L^2)`$ by the ball size $`1+2r(r+1)`$. Apply (2) on whole squares, let $`r`$ tend to infinity and then $`L`$ tend to infinity. The tile has density $`7/16`$ by the same argument with whole period cells, also for growing rectangles. This proves Theorem 1. ∎

## 6. Discovery and exact verification (COMPUTED)

The initial LP was by Anthropic Claude. The original survey and its search code were unavailable. We rebuilt the LP from (1). The five columns, summed over directed sides, are
```math
 x-a,\quad xa-ad,\quad xb-ac,\quad xbc-pdt,\quad xy-ab.
```
For each admissible pattern require their weighted sum plus $`8k`$ to be at least 14. Minimize the sum of the absolute coefficients by splitting each variable into two nonnegative parts. The 16-site version takes the union of the crosses of a $`3\times2`$ block and adds the two horizontally consecutive square expressions, counting the middle column twice. Its right side before subtracting the two $`8k`$ terms is 28. All pairs in the six centres are tested. The smaller LP uses just one square. Both LPs gave the same rounded integer vector $`(1,-1,1,-1,1)`$, which expands to the six entries in Section 4. The hand proof of (3) verifies those integers exactly. Solver optimality and rounding accuracy are unnecessary.

An early exploratory filter double-counted endpoints for nonadjacent pairs. The delivered search uses the union in (1). The independent checker starts with Definitions 7 and 8. It tries no deletion and each possible deletion in the window, testing the outside signatures of all centres, including any deleted centre. It uses sets and integer arithmetic and imports no search code. No extension of a local pattern to the whole plane is assumed.

| Window | Subsets | Admissible | Equality | Negative slack |
|---|---:|---:|---:|---:|
| One square | 4,096 | 2,099 | 48 | 0 |
| Two squares | 65,536 | 25,322 | 73 | 0 |

The six minimum slacks in the order of Section 3 are $`2,0,0,0,1,2`$. Raising 14 to 15, dropping $`xbz`$, dropping all transfers and reversing them produce 48, 16, 109 and 515 violations respectively. Six of the twelve single unit coefficient changes violate the inequality. Increasing a coefficient of a nonnegative monomial can preserve the local inequality while spoiling cancellation.

For the tile the same deletion test uses all 32 phases and the 13 sites at distance at most two from each phase, with their full crosses in the plane. Disjoint crosses handle longer distances. Removing any one of the 14 selected phases periodically fails. The tile passes on the 8 by 8 torus and fails on the 8 by 4 torus.

## 7. Small tori (COMPUTED)

The entries are minimum sizes for $`3\le m\le n`$ and $`mn\le36`$.

| $`m`$ | Consecutive $`n`$ | Minima in that order |
|---:|---|---|
| 3 | 3–12 | 4, 7, 8, 8, 11, 12, 12, 15, 16, 16 |
| 4 | 4–9 | 8, 10, 12, 14, 16, 18 |
| 5 | 5–7 | 12, 15, 17 |
| 6 | 6 | 16 |

The search tries increasing cardinalities from the ceiling in Theorem 2. Translate a sparsest row to the start and take its smallest cyclic or reflected representative. All later rows have at least its weight. Try each next row consistent with this, the remaining budget and double domination of the previous row when both neighbours are available. Check every constraint of (1) with intersecting crosses as soon as the last row of its support is assigned, including wraparound. Disjoint crosses need only double domination. These restrictions preserve a representative of every possible size. The first witness gives the minimum. A separate deletion check verifies all 20 witnesses.

## 8. Prior work and scope of search

[1, Theorem 20] states $`2/5\le {\rm RED:LD}(SQ)\le7/16`$ in the authors' grid notation. The square-grid interval is also in the introduction of [2, p. 4], which repeats the characterization as Theorem 1.2. Both source PDFs were read at the relevant passages.

On 2026-12-26 JST the search covered the web, arXiv and DataCite with variants of “redundant locating-dominating”, “RED:LD”, “redundant radius-1”, “square grid”, “square lattice”, “optimal density” and “7/16”. The DataCite phrase query for “redundant locating-dominating” returned four records including two records for a king-grid work [4]. A second combined query for RED:LD and square grid, locating-dominating and square lattice, or fault-tolerant and locating and grid returned eleven records. The Zenodo article [3] was retrieved through the record API and its PDF text examined. Its square ternary result concerns detection of errors, and its redundancy result concerns open neighbourhoods on the king grid. Its proof archive was not examined. Only the [abstract of *Progress on fault-tolerant locating-dominating sets*](https://www.researchgate.net/publication/359911997_Progress_on_fault-tolerant_locating-dominating_sets) was accessible. No earlier settlement of this particular square-grid question was found in the sources read. No priority is asserted.

The method is not new. Lower bounds for densities in grids by discharging rules found with linear programming are due to Stolee [5], and the program Diddy of Salo and Törmä implements such a search [6, Section 7.2].

## 9. Reproduction

See [README.md](README.md) and [run_checks.sh](run_checks.sh). The two theorems have self-contained proofs. The optional LP uses SciPy. The verification and small-torus search use standard Python with integers.

## References

1. Devin C. Jean and Suk J. Seo, [On Redundant Locating-Dominating Sets](https://arxiv.org/pdf/2209.04500), arXiv:2209.04500v1, Definitions 7–8, Theorems 2 and 20, Figure 15(c).
2. Devin C. Jean and Suk J. Seo, [Fault-tolerant Locating-Dominating Sets on the Infinite King Grid](https://arxiv.org/pdf/2201.09399v2), arXiv:2201.09399v2, Theorems 1.1–1.2 and p. 4.
3. Timur Bakhodirkhodzhaev, [Optimal densities and bounds for identifying, locating, and fault-tolerant codes on lattices](https://doi.org/10.5281/zenodo.25166040), especially Theorems 2–3.
4. Peter Graham, [Minimum-density redundant locating-dominating sets on the king grid](https://doi.org/10.5281/zenodo.25156151), DataCite abstract.
5. Derrick Stolee, [Automated discharging arguments for density problems in grids](https://arxiv.org/abs/1409.5922), arXiv:1409.5922 (cited after [6]; not read by us).
6. Ville Salo and Ilkka Törmä, [Diddy: a Python toolbox for infinite discrete dynamical systems](https://arxiv.org/abs/2305.01375), arXiv:2305.01375v1.
