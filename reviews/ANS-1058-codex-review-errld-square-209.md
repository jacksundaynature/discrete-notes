# Referee report on AMR-2026-209, version 2

> *Editorial note (2026-12-26, added for publication, outside the report).* OpenAI Codex reviewed the draft of [AMR-2026-209](../papers/error-correcting-locating-dominating-square-grid/paper.md) identified below. Line references are to that draft. The review covered the paper, certificate, computations, Lean definitions and statements, and earlier work. The reviewer did not rebuild Lean. Section E is the reviewer's own contribution. The scratch programs cited in the review are omitted. This copy adds this note, converts the math delimiters, spells out absolute-value bars in a table for Markdown and ends with a newline. SHA-256 of the original report is `ad64e20157660e229168adb7bd500e15c0cf9260b79fb1ef18b7b265fc21a808`.
>
> **Corrections to the report.** In B, for the $`3\times8`$ torus use the displayed decoding of `0x143143`. The shorter verbal list before it is erroneous. In E, case $`AE`$, the claims $`bc=0`$ and $`b+c\le1`$ are false. The window with holes exactly $`A,E,b,c`$ is admissible. The displayed formula already retains $`-bc`$, and $`r+u+b\le2`$ suffices when $`x+z=0`$. In case $`AF`$ only $`ay=ru=0`$ is needed from the crosses at $`D,C`$. Section 3A of the revised paper gives the corrected proof and an explicit rectangle estimate. The new text and the new boundary argument postdate this review. In the enumeration below, a case label lists all central holes, so every unlisted capital is zero by definition.

**Overall verdict — CORRECT.** The square-grid minimum is $`2/3`$ under Jean and Seo’s definition of density. The rectangle estimate, the torus lower bound for every $`m,n\ge3`$, and attainment when $`3\mid m,n`$ all hold. I found no mathematical gap in either theorem. I independently checked the printed certificate and all 20 small-torus minima. **Section E gives a hand-checkable discharging proof of the lower bound** using 12 cases up to reflection.

The Lean statements match the scope described in Section 6. I found no definition that weakens the claimed results. This was a source review without a Lean build. **Prior settlement remains unresolved** because I could read the journal abstract but could not obtain the full journal article. I make no novelty claim.

I reviewed the bundle whose `SHA256SUMS` begins `3931cd2a` and verified the paper files against the manifests. All paper line numbers below refer to `paper.md` in that bundle.

## A. Definitions and source

### CORRECT — Reports and characterization, lines 13–29

**PROVED.** I read the [Jean–Seo PDF, arXiv:2212.08193v1](https://arxiv.org/pdf/2212.08193), including the characterization on p. 4, the density definition on p. 7, the square-grid discussion on pp. 10–11, and the report model in Section 6 beginning on p. 12. The PDF identifies itself as v1.

Line 13 gives the source’s three readings, includes absence of an intruder, and allows one incorrect detector reading. Lines 15–17 reproduce the mathematical content of Corollary 2.2. In Theorem 2.4 the three thresholds for the distinguishing detectors outside the candidate pair are respectively $`1,2,3`$ when the pair contains two, one, or zero detectors. These are exactly $`3-|\{u,v\}\cap S|`$. In the mixed case, removing the non-detector endpoint as well has no effect.

### CORRECT — Conjecture and earlier bounds, lines 9 and 172–176

**Source comparison.** Conjecture 1 on p. 11 gives $`2/3`$. Its displayed statement drops the percentage symbol used in the preceding discussion. The context and the definition on p. 7 determine the intended density. The quotation on line 174 agrees with the PDF, including that change of notation.

Theorem 4.6 really prints $`24/37`$ and $`3/4`$. I also checked the vertical positions of the fraction numerators and denominators in the local PDF. The preceding paragraph gives the stronger upper bound $`2/3`$, and the source omits the proof of $`24/37`$. The distinction on line 176 is accurate. The later king-grid paper gives $`[24/37,2/3]`$ for square-grid ERR:LD and cites the 2023 *Progress* paper as reference [9]. [Jean–Seo, pp. 10–11](https://arxiv.org/pdf/2212.08193#page=10) · [King-grid paper, Section 2](https://arxiv.org/pdf/2201.09399#page=4)

### CORRECT — Density, lines 37–39 and 93–94

**PROVED.** The source minimizes the **limsup** of $`|S\cap B_r(v)|/|B_r(v)|`$ for graph-distance balls about a fixed vertex. The draft proves the stronger lower estimate for the liminf as well. I would state the source convention explicitly at line 39. [Jean–Seo, p. 7](https://arxiv.org/pdf/2212.08193#page=7)

For a direct justification, tile the plane by $`k\times k`$ squares and retain those wholly in $`B_r(v)`$. Each uncovered point of the ball lies within $`2(k-1)`$ steps of its exterior. Since $`|B_r|=1+2r(r+1)`$, the loss is $`O(kr)`$ for $`1\le k\le r`$, uniformly in $`v`$. The rectangle estimate costs $`O(1/k)`$ in density on the retained squares. Taking $`k=\lfloor\sqrt r\rfloor`$ proves the ball assertion. Both periodic constructions have density $`2/3`$ on balls by the same argument with complete period tiles.

## B. Mathematical and computational review

### CORRECT — Lemma 1, lines 19–29

**PROVED.** Two distinct true words at distance at most two admit a common received word within one error of each. At distance two, take the first word and replace one of its two differing coordinates by the second word’s entry. At distance zero or one, take the first word. Conversely, two words consistent with one received word can disagree only at the union of the two exceptional coordinates. This also works with infinitely many detectors.

Against absence, the difference support is $`N[v]\cap S`$. For distinct vertices $`u,v`$, the support before filtering by $`S`$ is
```math
P(u,v)=\{u,v\}\cup\bigl((N(u)\triangle N(v))\setminus\{u,v\}\bigr).
```
The union is disjoint. Each detector at an endpoint distinguishes the two positions even when the endpoints are adjacent. This proves lines 21–27 and explains the endpoint subtraction in condition ii. The argument works on arbitrary simple graphs, including those of infinite degree.

### CORRECT — Both upper-bound constructions, lines 43–54

**PROVED.** Write $`d(v)=|N[v]\cap S|`$. For adjacent grid vertices the distance between the words is $`d(u)+d(v)-|\{u,v\}\cap S|`$. For nonadjacent vertices it is $`d(u)+d(v)-2|N(u)\cap N(v)\cap S|`$. Under condition i the only possible difficulty is a diagonal pair with both common neighbours in $`S`$.

For the diagonal construction, $`d=4`$ on residue 2 and $`d=3`$ elsewhere. For displacement $`(1,1)`$, two detecting common neighbours force both endpoints to have residue 2, giving distance 4. For $`(1,-1)`$, the common neighbours have the same residue. If they are detectors, exactly one endpoint is a non-detector, giving distance $`4+3-4=3`$. Symmetry covers the reverse displacements. Every three consecutive positions in a row contain two detectors.

For the second construction there is also a short hand proof. Every even-row non-detector sees three detectors in its closed neighbourhood. An even-row detector sees itself and both vertical neighbours. An odd-row vertex sees at least its three horizontal closed-neighbourhood detectors. For a diagonal pair, call the even-row endpoint $`u`$ and the odd-row endpoint $`v`$. If both common neighbours are detectors, the even-row common neighbour is in column $`2\bmod3`$. Thus $`v`$ is in that column and $`d(v)=5`$, giving distance at least $`3+5-4=4`$. The count is four detectors per $`3\times2`$ tile.

**COMPUTED — own program.** For each set I tested all 18 representatives in a common $`3\times6`$ period against all 24 nonzero offsets in $`[-2,2]^2`$. The minimum pair distances were 3 and 4 respectively. Larger offsets in either coordinate give disjoint closed neighbourhoods. The two constructions are inequivalent even under grid symmetries, since only the second has adjacent non-detectors.

### CORRECT — Window and Lemma 2, lines 58–78 and 132–168

**COMPUTED — own program, `audit.py`.** I parsed the four brace-delimited lists directly from Section 7, with zero as the default. I constructed $`W`$ from the six closed neighbourhoods. For each of the $`65,536`$ non-detector sets $`X`$, I required at least three detectors in each closed neighbourhood and in each of the 15 pair supports $`P(u,v)`$. The calculation used the sets
```math
\{w\in L_i:w\in X\},\qquad \{w\in L_i:w+e_i\in X\}
```
as the two lookup arguments, in that order. This check uses neither the search program nor the supplied checker’s four-way pair test.

| Quantity | Independent result |
|---|---:|
| $`\lvert W\rvert,\lvert L_1\rvert,\lvert L_2\rvert`$ | $`16,12,11`$ |
| Positive and negative entries of $`f`$ | $`13,14`$ |
| Positive and negative entries of $`g`$ | $`17,18`$ |
| Admissible patterns | 5,188 |
| Left side $`0,1,2`$, respectively | 1,029, 2,452, 1,707 |
| Maximum with reversed differences | 6 |
| Maximum with only condition i imposed | 4 |
| Maximum with $`f=g=0`$ | 4 |

The uncorrected central counts $`0,1,2,3,4`$ occur $`1024,2916,1187,60,1`$ times respectively. All 62 printed keys are distinct within their functions and lie in the required domains. The four Lean bit tables agree exactly with the printed lists.

**COMPUTED — controls and rerun, lines 96 and 108–113.** I obtained 122 failing single-entry changes out of 124. A change can first violate the bound only on a tight pattern, since its effect is at most one. The two safe changes set $`g`$ to zero on `10 11 22 30 32` and on `10 12 20 31 32`, respectively. I also reran `check.py` and `same.py` read-only. They reported zero failures and agreement between the printed table and the data file. Line 113 would be clearer if it said “all pairs modulo periodicity and the far-pair argument” for the infinite second set. The finite reduction is sound.

### CORRECT — Summation and explicit bound, lines 31–39 and 82–96

**PROVED, using the independently checked Lemma 2.** The translated overlap uses $`t+e_i`$, because $`w\in X_t-e_i`$ means $`t+w+e_i\in D`$ for $`w\in L_i`$. Each row leaves $`h_1(0,j)-h_1(p,j)`$, and each column leaves $`h_2(i,0)-h_2(i,q)`$. Each difference is at least $`-2`$. Hence
```math
\sum_{t\in T}|X_t\cap C|
\le 2(m+2)(n+1)+2(n+1)+2(m+2)
=2mn+4m+6n+10.
```
The intersection of the six translated rectangles is exactly $`[3,m+2]\times[2,n+1]`$ in integer coordinates. Every hole there contributes six times. Dividing by six and taking complements gives exactly
```math
|D\cap R|\le\frac{mn+2m+3n+5}{3},\qquad
3|S\cap R|\ge2mn-2m-3n-5.
```
The looser bound follows from $`4m+3n\ge5`$ for $`m,n\ge1`$. The argument is uniform in the corner of the rectangle. Section E supplies a second proof of the density lower bound.

### CORRECT — Torus lower bound, lines 41 and 100

**PROVED.** Projection is injective on each closed cross and on $`C`$ for all periods at least three. The whole window need not inject. A torus detector distinguishing projected centres at an endpoint lifts to that endpoint. Every other distinguishing detector lifts at the unique corresponding neighbour of the centre it sees. That lift cannot equal the other centre or be adjacent to it, since projection would then contradict the detector’s distinguishing property. Different torus detectors give different lifts.

This covers the triangle at period 3 and the two common neighbours of opposite vertices of a 4-cycle. Extra identifications can remove distinctions in the quotient, which is the direction needed for the pull-back. When summing over all translations, each shift permutes the torus, and each of the six centre offsets counts every hole once. Thus $`6|D|\le2mn`$.

### CORRECT — Torus attainment, line 102

**PROVED.** When both periods are multiples of three the colouring is well defined and each row contains exactly $`2m/3`$ detectors. For periods at least six a pair with intersecting closed neighbourhoods has the same local overlap as in the plane. A period of three creates a triangle on each line in that direction. An edge of the triangle has one extra common neighbour. If that neighbour is absent the report distance is $`3+3-2=4`$. If an endpoint is absent it is $`4+3-1-2=4`$. Diagonal pairs still have precisely the two intermediate corners, including on $`C_3\square C_3`$. These cases exhaust the additional overlaps.

An alternative check is reduction to $`C_3\square C_3`$. The five offsets $`0,\pm e_1,\pm e_2`$ are distinct modulo three. Consequently distinct vertices in one fibre have disjoint closed neighbourhoods, and pairs with different images inherit at least the distinctions downstairs.

**COMPUTED — own program.** I checked the diagonal construction by ternary words including absence on all 16 ordered tori with $`m,n\in\{3,6,9,12\}`$. Every minimum word distance was at least three.

### CORRECT — All small tori, line 104

**COMPUTED — own program, `torus_independent.cpp`, with a separate witness check in `audit.py`.** I formed the full ternary words before choosing detectors. For each pair of words, including absence, let $`U`$ be the set of coordinates where they differ. The holes must avoid every $`(|U|-2)`$-subset of $`U`$. For these tori all supports have size at least five. Only sizes five and six require explicit forbidden triples and quadruples, since disjoint closed neighbourhoods are already handled by domination. I used increasing-index branching, fixed a hole at the origin by translation, and pruned by the number of remaining candidates. The all-detector case is dominated by a one-hole solution. I separately checked the returned witnesses by all pairwise report distances.

| $`m`$ | $`n`$, in order | Minimum detector counts, in order |
|---:|---|---|
| 3 | 3 through 12 | 6, 9, 11, 12, 15, 16, 18, 20, 23, 24 |
| 4 | 4 through 9 | 12, 14, 16, 19, 22, 25 |
| 5 | 5 through 7 | 17, 20, 24 |
| 6 | 6 | 24 |

All 20 minima and all 20 counts of maximum hole sets containing the origin agree with the supplied output. The six exceptions are exactly those on line 104. For $`3\times8`$, a witness has holes in columns $`\{0,1\},\varnothing,\{0\},\{1\}`$ on successive rows, repeated twice with the indexing specified below by the mask. More precisely, the verified mask is `0x143143` with bit $`x+3y`$ indicating a hole. Decoding it gives the successive column sets
```math
\{0,1\},\ \varnothing,\ \{0,2\},\ \varnothing,\ 
\{0,1\},\ \varnothing,\ \{0,2\},\ \varnothing.
```
The mask and the displayed decoding give the witness.

## C. Lean statement audit

**CORRECT — read-only review of definitions and statements, paper lines 5, 9 and 117–130.** I read all six `.lean` files and the generator. No build was requested or performed. I found no weakening affecting the stated theorems.

| File and lines | Verdict and scope |
|---|---|
| `Lemma1.lean` 14–37, 51–62, 109–153 | **CORRECT.** `Graph.Correcting` uses an optional intruder, three report values, and an optional exceptional vertex. It includes zero errors even on the empty graph. `CondI` uses the closed neighbourhood, and `CondII` removes the two endpoints from the symmetric difference. The graph is simple and locally finite, exactly as specified on paper line 119. The paper’s line 19 has greater generality, justified by the hand proof. |
| `Main.lean` 29–61, 140–171 | **CORRECT.** The grid is the integer plane with the four unit neighbours. `Correcting` quantifies over every report word and both possible situations. The exceptional vertex in `Near` may be any grid vertex, which permits zero errors. Reports at non-detectors impose no restrictions. Natural subtraction in `CondII` is safe because at most two endpoints are detectors. |
| `Certificate.lean` 7–39, 42–77 and `Main.lean` 200–216, 308–339, 368–400 | **CORRECT.** A one bit means a hole. `admissible` checks six closed crosses and four diagonal supports. The other 11 pairs follow from the closed-cross conditions by the adjacent, unique-common-neighbour or disjoint cases. The masks are `0x6f7b` and `0xeff`. The vertical shift uses offsets 4, 5, 4 for the three source rows. The signs in `ineq` agree with line 73. The 16 chunks cover $`0`$ through $`65535`$. `gen.py` uses the same row order. |
| `Main.lean` 405–452, 487–489, 541, 628–650, 673–677 | **CORRECT.** `rect` is the image of the product of the two ranges at an arbitrary integer corner. `lower_bound` uses integer subtraction. `diag` and `diag_count` give the stated witness and count. `min_density` quantifies uniformly over positions and both sufficiently large dimensions. Its existential half counts all widths $`3k`$ exactly. |
| `Torus.lean` 14–30, 46–55, 134–193 | **CORRECT.** The modular neighbourhood, detector filter and conditions are the intended ones. The lift separates far pairs and nearby pairs with distinct projections. The period sum uses $`k=m+n+1`$, as line 128 says. Dividing the summed bound by $`k^2`$ leaves an error $`2(m+n)/k<2`$ in $`6|D|\le2mn+\text{error}`$. Both integer sides are even. |
| `Theorem2.lean` 18–37, 68–85, 90–101, 139–153, 199–228, 262–278 | **CORRECT.** `torusGraph` uses a single coordinate step and excludes loops. `torusGraph_eq` covers exactly all lengths at least three by writing them as $`a+3,b+3`$. `torus_correcting_iff` connects the report definition to both modular conditions. The lower bound in `torus_theorem` is unconditional on divisibility. Only attainment requires both divisibilities. `torus_minimum` uses `IsLeast` with an actual witness, and division by three is exact. |
| `Second.lean` 10–12, 29–41, 48–84 | **CORRECT.** The negation in `second` gives exactly the holes of line 54. The residue representatives and offsets cover all nearby pairs. `second_count` gives $`4kl`$ in every translated $`3k\times2l`$ rectangle. |

**Scope of `min_density`, lines 123 and 130.** The statement gives exact counts on widths divisible by three. For general width $`m=3k+j`$, $`0\le j<3`$, the leftover strip changes the detector count relative to $`2mn/3`$ by at most $`2n`$. This proves convergence on all the rectangles in line 39. The ball argument is in A. The exclusions on line 130 are accurate. Line 128 should say “two **distinct** vertices with the same image” for the disjointness claim.

**Verification limits, lines 117 and 130.** I found no `sorry`, `admit`, added axiom, `native_decide` or `bv_decide` in the Lean sources. I read the kernel-decision statements and axiom-printing commands. I did not independently reproduce the build, the reported axiom output, or the one-bit mutation experiment.

## D. Earlier public work

**CORRECT — the cautious source discussion at lines 172–180. GAP — whether the journal text or another public work already settles the conjecture remains unresolved.** The missing evidence is the actual square-grid theorem and discussion in the journal version. The public abstract reports bounds for infinite grids without giving the square-grid value. It cannot establish whether the two bounds coincide.

- I read the source PDF and the square-grid bounds and bibliography in the December 2024 king-grid revision. Those texts respectively pose the conjecture and give the interval $`[24/37,2/3]`$. [Source PDF](https://arxiv.org/pdf/2212.08193) · [King-grid revision](https://arxiv.org/pdf/2201.09399)
- I could read the journal abstract and bibliographic records. A 2025 date appears in the public listing, while the assigned issue is **18(3), 2026, article 2550049**. Line 178 would be more precise with both dates. The publisher full text and PDF were inaccessible to me. I could not independently inspect the Crossref deposit itself. [Journal DOI](https://doi.org/10.1142/S1793830925500491) · [Public abstract and 2025 listing](https://www.researchgate.net/publication/389440294_Fault-tolerant_locating-dominating_sets_with_error-correction) · [Issue record](https://dblp.org/rec/journals/dmaa/JeanS26)
- I could read the abstract of the earlier *Progress* article and its citation in the king-grid paper. I could not read the full *Progress* article or the cited Zenodo record 25166040. The paper on open-locating-dominating sets uses a different detector model. [Progress abstract](https://www.researchgate.net/publication/359911997_Progress_on_fault-tolerant_locating-dominating_sets) · [Open-neighbourhood variant](https://arxiv.org/abs/2307.16312)
- On 26 December 2026 JST I searched the web and scholarly index by the paper title, DOI, arXiv identifier, `ERR:LD`, `24/37`, `2/3`, square grid, minimum density, proof, conjecture, discharging, and the authors’ names. I also searched indexed arXiv, Zenodo and public GitHub pages by title, identifier and topic. I found no independently readable settlement in those results. I did not use GitHub code search. I did not independently reproduce the database-result counts in line 180.

## E. A hand proof of the lower bound

**PROVED.** The following alternative to lines 70–76 and 132–168 uses two polynomial functions on the same overlaps. I used optimization to find the coefficients. The proof below needs only binary arithmetic and the 12 rows of the table. It establishes the asymptotic lower bound and the torus bound. Section B verifies the paper’s particular finite-rectangle constants.

Write a 1 for a hole and a 0 for a detector. Label the window as follows, with the same orientation as lines 58–65.

```text
          a  b  c
       y  D  E  F  s
       x  A  B  C  r
          z  t  u
```

Here the six capitals are bits. Let $`k=A+B+C+D+E+F`$. By condition i each closed cross contains at most two holes. A diagonal pair has six distinguishing positions, at most three of which are holes. In particular,
```math
 A+E+x+z+F+b\le3,\qquad B+F+A+t+c+s\le3.
```
Their reflections hold as well.

### The transfers

Let $`R`$ reflect the whole diagram left to right and $`U`$ reflect it bottom to top. Superscripts on expressions mean substitution of the reflected labels. Define
```math
\begin{aligned}
P&=xDb+yAt-AD+AE(x+z)+DB(y+a),\\
H&=P-P^{\sigma},
\end{aligned}
```
where $`\sigma`$ reflects the **left overlap** about its own vertical midline, swapping
```math
(x,C),(y,F),(A,B),(D,E),(z,t),(a,b).
```
Thus, for direct substitution,
```math
H=xDb+yAt-AD+AE(x+z-F-b)+DB(y+a-C-t)-CEa-FBz+BE.
```

On the bottom overlap put
```math
\begin{aligned}
J(z,t,u;D,E,F)={}&B\big[t+(z+u)(1-t-E)-zu-zC-uA\big]\\
 &+xzC(1-t-u-r-F)+ruA(1-t-z-x-D),\\
V={}&J(z,t,u;D,E,F)-J(D,E,F;z,t,u).
\end{aligned}
```
The middle row $`x,A,B,C,r`$ is held fixed in this last difference. Let
```math
Q=H+H^R+V+V^U.
```

The horizontal reflection of the left overlap inside the full diagram is its translate one step right with the overlap order reversed. Since $`H^\sigma=-H`$, the term $`H^R`$ is the negative of $`H`$ evaluated one step right. The same argument applies vertically to $`V^U`$. Also $`H`$ is invariant under $`U`$, and $`V`$ is invariant under $`R`$. Thus $`Q`$ is invariant under both reflections, and its sum telescopes in both directions.

### The local inequality

I claim $`k+Q\le2`$. The capitals equal to 1 are listed in the first column. All other capitals are zero. The two expression columns are obtained by substituting in the displayed formulas, using the fact that two holes in a closed cross force every other bit in that cross to zero.

| Holes in the centre | $`H+H^R`$ | $`V+V^U`$ |
|---|---:|---:|
| $`\varnothing`$ | $`0`$ | $`0`$ |
| $`A`$ | $`yt`$ | $`ru(1-x-z-t)`$ |
| $`B`$ | $`0`$ | $`z+t+u-zt-zu-tu`$ |
| $`AD`$ | $`-1`$ | $`-tur-bcs`$ |
| $`AB`$ | $`0`$ | $`0`$ |
| $`AC`$ | $`0`$ | $`0`$ |
| $`AE`$ | $`x+z-b-c`$ | $`-1+2b+c-bc+ur(1-x-z)`$ |
| $`BE`$ | $`2`$ | $`-2-zu-ac`$ |
| $`AF`$ | $`yt+br`$ | $`y(c+s-1)+r(x+z-1)`$ |
| $`ACD`$ | $`-1`$ | $`0`$ |
| $`ABF`$ | $`-1`$ | $`0`$ |
| $`ACDF`$ | $`-2`$ | $`0`$ |

Here is a derivation and check of the cases.

1. No hole can have two adjacent holes. With three holes and no adjacent pair, a full row is impossible by its middle cross. The two holes in the same row must therefore be separated by a column, and the third must be opposite the middle. With an adjacent pair, a middle vertical pair excludes all other centres. An end vertical pair leaves only the opposite column available. A horizontal pair leaves only the diagonally opposite corner available. This gives $`ACD,ABF`$ up to reflection. Four holes require the four corners, and five are impossible. The six two-hole types follow by listing same-row, same-column and different-row different-column pairs. This accounts for all rows of the table.
2. For $`A`$, the terms reduce to $`yt+ru(1-x-z-t)`$, which is at most one whether $`t=0`$ or $`1`$. For $`B`$, the vertical term is $`j-\binom j2`$ with $`j=z+t+u`$, at most one.
3. For $`AD`$, the two saturated crosses give $`x=z=y=a=0`$. Only $`-1`$ and the two nonpositive products survive. For $`AB`$, they give $`x=z=D=C=t=E=0`$. For $`AC`$, the cross at $`B`$ forces $`t=0`$, and those at $`A,C`$ give $`xz=ru=0`$. Both sums vanish in the last two cases.
4. For $`AE`$, the crosses at $`D,B`$ force $`y=a=t=C=0`$, and the crosses at $`A,E`$ give $`xz=bc=0`$. For example, the left and right horizontal terms reduce to $`x+z-b`$ and $`-c`$. The bottom and top terms are $`ur(1-x-z)`$ and $`-1+2b+c-bc`$. The diagonal test gives $`x+z+b\le1`$. Consequently
   ```math
   Q=-1+x+z+b(1-c)+ur(1-x-z)\le0.
   ```
   If $`x+z=1`$ then $`b=0`$. If $`x+z=0`$, the cross at $`E`$ gives $`b+c\le1`$, and the diagonal test for $`C,E`$ gives $`r+u+b\le2`$ since $`E=1`$. Hence $`b=1`$ excludes $`ru=1`$.
5. For $`BE`$, the two crosses force $`t=b=0`$. Each horizontal contribution is 1, and the two vertical contributions are $`-1-zu`$ and $`-1-ac`$. For $`AF`$, the crosses at $`D,C`$ give $`a=y=0`$ only if a second hole is present there, so retain the exterior variables. Directly, the four contributions are $`yt,br,r(x+z-1),y(c+s-1)`$ in left, right, bottom, top order. The diagonal tests at $`A,E`$ and $`B,F`$ give $`x+z+b\le1`$ and $`t+c+s\le1`$. Thus
   ```math
   Q=y(t+c+s-1)+r(x+z+b-1)\le0.
   ```
6. For $`ACD`$, $`x=z=y=a=t=0`$ by the crosses at $`A,D,B`$. For $`ABF`$, the crosses at $`A,B,E`$ force $`x=z=t=b=0`$, and the diagonal test at $`B,F`$ forces $`s=c=0`$. Substitution gives $`-1`$ in each case. For $`ACDF`$ the two end pairs force all four side bits and $`z,u,a,c`$ to zero, and the crosses at $`B,E`$ force $`t=b=0`$. The charge is $`-2`$.

This proves the local inequality in all cases. The transfers have fixed finite bounds because they are fixed polynomials in bits. On a $`p\times q`$ rectangle of translates only $`O(p+q)`$ boundary terms survive. Summing gives
```math
6|D\cap R|\le 2(m+2)(n+1)+O(m+n)
```
with the same interior rectangle as in Section 4. On a torus the transfers cancel exactly by periodicity, using line 100 for admissibility. This proves both lower bounds by hand at the density level.

**COMPUTED — independent cross-check of the hand proof.** I checked the two columns separately and the reflected inequalities with `hand_verify.py` and `hand_table.py`. Over all 5,188 admissible patterns, $`k+Q`$ took values $`0,1,2`$ respectively $`1,135,2,070,1,983`$ times. The hand proof uses the displayed polynomials and case reductions alone.
