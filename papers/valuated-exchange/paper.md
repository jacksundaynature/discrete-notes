# Prescribing both sides of a multiple exchange in a valuated matroid

2026-12-27 (version 1)

> **Status.** AMR-2026-413, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proofs use minimal exchanges and supporting prices. Finite examples test the bounds. Nothing in Lean. A separate OpenAI Codex session ([ANS-3370](../../reviews/ANS-3370-codex-review-AMR-2026-413.md)), the same kind of system as the author, reviewed a draft of version 1 and gave a final verdict of GAP. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer verified both repairs, including the replacement for the withdrawn rank test, and independently counted the minimal exchanges. The publication edits received no further referee review. Oki and Schwarcz give the rank bound for feasibility. Murota’s Theorem 2.3 gives one-sided exchange. Here both sides are prescribed. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed.

## 1. Question and results

Oki and Schwarcz [1, §6.5.2, p. 41] ask after Proposition 6.20 whether its conclusion extends to arbitrary valuated matroids. We prove the requested size bound when the two initial sets differ by at most five elements on each side, when one side has at most one mark, and in several further cases. In general we bound every inclusion-minimal good exchange and prove a fractional version with the rank budget of the ordinary matroid theorem [1, Theorem 1.6]. The same random exchange has expected total at least the initial total and expected size at most the rank budget. We leave the general integral question open.

Use the maximization convention of [1]. A valuated matroid is a function $`f`$ on the $`r`$-element subsets of a finite set $`E`$ with values in $`\mathbb R\cup\{-\infty\}`$ satisfying the following axiom. For every two such sets $`P,Q`$ and each $`i\in P\setminus Q`$, some $`j\in Q\setminus P`$ satisfies

```math
f(P)+f(Q)\le f(P-i+j)+f(Q-j+i).
```

Here and below a single element stands for its singleton in set operations. Given $`r`$-sets $`A,B`$ and marks $`X\subseteq A\setminus B`$, $`Y\subseteq B\setminus A`$, put $`d=|A\setminus B|`$, $`x=|X|`$, $`y=|Y|`$, $`H=X\cup Y`$, $`s=x+y`$. A prescribed exchange moves

```math
X\subseteq U\subseteq A\setminus B,\qquad
Y\subseteq V\subseteq B\setminus A,\qquad |U|=|V|=k.
```

Write $`C=B-V+U`$, $`D=A-U+V`$, $`g=f(C)+f(D)`$, $`g_0=f(A)+f(B)`$. Call the exchange good if $`g\ge g_0`$. The question asks for a good exchange with $`k\le s`$. Proposition 6.20 proves this for the negatives of the field valuations of maximal minors over a non-Archimedean valuated field.

If $`g_0=-\infty`$, extend the prescriptions arbitrarily to size $`\max(x,y)`$. Otherwise adjoin $`A\cap B`$ in every evaluation on the symmetric difference and ignore outside elements. This preserves the axiom since only differences enter the swaps. Reuse the letters for this reduction, so $`E=A\sqcup B`$ and each basis has size $`d`$. The $`d`$-sets on which $`f`$ is real are the bases of a matroid $`M`$ by the axiom. A set is independent if contained in a basis and coindependent if disjoint from a basis. Put

```math
F=E\setminus H,\quad A_0=A-X,\quad B_0=B-Y,\quad W=(U-X)\cup(V-Y),
\qquad m=\min\{r_M(H),r_{M^*}(H)\}.
```

Here $`M^*`$ has the complementary bases and rank means maximum intersection size with a basis. The bases $`A,B`$ and their complements witness $`\max(x,y)\le m\le s`$. The full swap is good, so a minimal good exchange exists by finiteness. All results below use this finite reduction.

**Theorem 1 (integral).** Order exchanges by inclusion of both moved sets. For every inclusion-minimal good prescribed exchange, $`W`$ is independent and coindependent. Thus, writing $`b`$ for the largest size of a subset of $`F`$ with both properties,

```math
2k-s\le b\le d-s+m,\qquad k\le\left\lfloor(d+m)/2\right\rfloor\le\left\lfloor(d+s)/2\right\rfloor.
```

Since $`m\le s`$ implies $`b\le d`$, the desired $`k\le s`$ follows when $`b\le s+1`$, in particular when $`d\le s+1`$.

**Theorem 2 (fractional).** There is a distribution supported on finite-total prescribed exchanges satisfying $`\mathbb E g\ge g_0`$ and $`\mathbb E k\le m`$. More precisely, the vector of probabilities of membership in $`W`$ is dominated coordinatewise by a convex combination of incidence vectors of sets $`J\cup K`$ satisfying

```math
J\subseteq A_0,\quad K\subseteq B_0,\quad
|J|\le m-x,\quad |K|\le m-y,
```
where each of $`J\cup K`$, $`X\cup J`$ and $`Y\cup K`$ is independent and coindependent. Call these pairs admissible. The two bases $`A,B`$ witness admissibility of the empty pair.

**Corollary 3 (exact cases).** A good exchange with $`k\le m`$ exists if any of the following holds.

- $`g_0`$ is the largest prescribed total.
- $`m=\max(x,y)`$.
- $`\min(x,y)\le1`$.

For a further sufficient condition, suppose $`x\ge y`$. It also suffices that for some $`N\in\{M,M^*\}`$ at most one $`i\in Y`$ satisfy $`r_N(X+i)=x+1`$. The symmetric condition applies when $`y\ge x`$. Together with Theorem 1 this gives $`k\le s`$ for $`d\le5`$. Indeed, with at least two marks per side we have $`s\ge4`$ and $`d\le s+1`$.

## 2. Supporting prices

We give the separation argument to include the strict case. Write $`p(S)=\sum_{i\in S}p_i`$. Adding a modular function preserves exchange. For any valuation, a finite basis locally maximizing the value under single swaps is globally optimal. Applying exchange to it and a different finite competitor moves the competitor closer without loss. Strict local optimality gives a strict gain on the first such step and hence uniqueness.

**Price lemma.** Let $`P,Q`$ partition $`Z`$ and maximize $`u(P)+v(Q)`$ with finite total among partitions of those sizes, for valuations of the respective ranks on $`Z`$. There are prices $`p`$ such that $`P,Q`$ separately maximize $`u-p,v-p`$. For a unique optimal partition both maxima can be made unique.

For each finite swap from $`P`$ draw $`i\to j`$ with weight $`w_{ij}=u(P-i+j)-u(P)`$, and likewise from $`Q`$ using $`v`$. If acyclic, longest path weights from a new source with an arc of weight zero to every vertex, after adding one to every original weight, give $`p_j-p_i>w_{ij}`$. These prices give strict local maxima on both sides, proving the acyclic case. Otherwise let $`\mu`$ be the maximum cycle mean. Subtract it from each weight and take the same longest path distances. They are finite since cycles have nonpositive adjusted weight. Thus $`w_{ij}-(p_j-p_i)\le\mu`$. A shortest cycle of mean $`\mu`$ has equality on every arc, with no other equality arc among its vertices, since such an arc closes a shorter tight cycle.

On the first side use $`u(S)-p(S)-\mu|S\setminus P|`$ and analogously on the second side relative to $`Q`$. The old bases maximize these functions by local optimality. The cycle gives on each side a unique perfect matching of removed to added elements by maximizing single swaps, by the absence of tight chords.

To justify the simultaneous swaps, the maximizing bases satisfy symmetric exchange by the axiom. In a unique perfect matching some added vertex $`j`$ has only its matched neighbor $`i`$ among the removed vertices, since otherwise following alternate edges back through matched edges yields an alternating cycle. By induction on the matching size perform the other swaps from $`P`$, obtaining a maximizing $`P_1`$ (the empty case is immediate). Exchange $`i`$ from $`P_1`$ against $`P-i+j`$. A partner other than $`j`$ would be another removed element $`a`$ and would make $`P-a+j`$ maximizing. This contradicts the choice of $`j`$. The same argument works on the second side.

Flipping the cycle therefore gains its length times $`\mu`$ in the original sum, because the price terms cancel. Hence $`\mu\le0`$, strictly for a unique optimum. The local inequalities give the lemma.

**Price monotonicity.** If prices decrease weakly from $`p`$ to $`q`$, every unchanged-price element of a unique old optimum $`S`$ belongs to every new optimum $`T`$. Otherwise exchange that element $`i`$ with $`j`$ by the axiom. The sum of the two priced objectives changes by at least $`(p_i-q_i)-(p_j-q_j)\ge0`$, impossible by uniqueness at $`p`$ and optimality at $`q`$. Reversing the comparison handles increases.

We use large positive prices to exclude and large negative prices to require elements whenever the pattern is feasible. A sufficiently large common magnitude works since the finite values and other prices are bounded, and each violation costs at least that magnitude. Small generic offsets break ties between different sets, by avoiding finitely many affine hyperplanes.

## 3. Minimal good exchanges

Fix an inclusion-minimal good exchange. Freeze everything outside $`W`$. On $`W`$ use the valuations $`R\mapsto f((C-W)\cup R)`$ and $`S\mapsto f((D-W)\cup S)`$ on sets of sizes $`|C\cap W|`$ and $`|D\cap W|`$, respectively. Fixing elements preserves the axiom. Every other partition of these sizes returns equally many elements in each direction and undoes some extra moves, keeping all marks moved. Its total is strictly below $`g_0`$. The price lemma gives strict common supporting prices on $`W`$.

Force the two outside patterns separately by assigning large negative prices to the required elements and large positive prices to the excluded ones. Choose generic prices on $`W`$ within the strict region. Now force all outside elements cheap at once, retaining the prices of all previously required elements and lowering the others. The common optimum is unique and contains both old parts on $`W`$ by monotonicity. Making all outside elements expensive instead gives a unique optimum whose part on $`W`$ lies in both old parts, hence is empty. To realize these choices simultaneously, fix a sufficiently large magnitude and choose small generic offsets for both signs on each outside element and for the prices on $`W`$. The four comparisons impose only finitely many tie exclusions. The first basis contains $`W`$ and the second avoids it, so $`2k-s=|W|\le b`$. For any such set of size $`b`$, a basis avoiding it can use at most $`2d-s-b`$ free elements, hence contains at least $`s+b-d`$ marks. The complement of a basis containing it gives the same bound in the dual. Thus $`s+b-d\le m`$, proving Theorem 1.

## 4. The fractional bound

For nonnegative costs $`c`$ on $`F`$, put $`L(c)=\max_{J,K\ \mathrm{admissible}} c(J\cup K)`$. We first prove

```math
\max_{\mathrm{prescribed}}\{g-c(W)\}\ge g_0-L(c).
```

For $`I=X,Y`$ put $`H_I(q)=\max_R(f(I\cup R)-q(R))`$ over $`R\subseteq F`$ with $`|R|=d-|I|`$. Let $`a,b'`$ be $`c`$ restricted to $`A_0,B_0`$ respectively, extended by zero on the other side. The free parts $`C-X,D-Y`$ partition $`F`$ in sizes $`d-x,d-y`$. Conversely every such partition gives a prescribed exchange by taking $`U=C\cap A`$ and $`V=D\cap B`$. Its surcharge is $`a(C-X)+b'(D-Y)=c(W)`$. Apply the price lemma on $`F`$ to a maximizing partition, subtracting $`a`$ from the first restricted valuation and $`b'`$ from the second. The full swap ensures finite feasibility. For some common $`p`$ the maximum is

```math
p(F)+H_X(p+a)+H_Y(p+b').
```

With the two surcharges reversed, $`A,B`$ are competitors without surcharge, so $`p(F)+H_X(p+b')+H_Y(p+a)\ge g_0`$.

Along $`q_t=p+b'+t(a-b')`$ for $`0\le t\le1`$, let $`R_X,R_Y`$ be the two maximizing free sets. First perturb $`p`$ generically for this comparison only. The maxima are unique except at finitely many points, since distinct free sets have different intercepts for generic $`p`$. At each regular point force $`X`$ in and $`Y`$ out, or vice versa, using the same two price levels for the marks. Decreasing all expensive marks to the cheap level gives a common optimum whose free part lies in $`R_X\cap R_Y`$. It contains $`h=r_M(H)`$ marks, since each extra mark saves more than the range of the remaining objectives. Raising all cheap marks to the expensive level gives a common optimum whose free part contains $`R_X\cup R_Y`$. It uses the minimum number of marks, $`s-r_{M^*}(H)`$. Choose the magnitude uniformly on the bounded segment, then use a small offset for each mark and sign, shared across all four patterns. Different bases have different free parts or different marks, so equality of intercepts excludes only finitely many proper hyperplanes in the joint perturbation parameters. This gives simultaneous uniqueness outside a finite exceptional set.

Consequently the intersection has size at least $`d-h`$, and the union has size at most $`d-s+r_{M^*}(H)`$. For each difference, use the size of its first set minus the intersection size, or the union size minus the size of its second set. Since the sizes are $`d-x,d-y`$, this gives

```math
|R_X\setminus R_Y|\le m-x,\qquad |R_Y\setminus R_X|\le m-y.
```

Set $`J=A_0\cap(R_X\setminus R_Y)`$ and $`K=B_0\cap(R_Y\setminus R_X)`$. The expensive and cheap optima respectively contain and avoid $`J\cup K`$. The two forced bases, each avoiding the other’s marked elements and exclusive free elements, certify independence and coindependence of $`X\cup J`$ and $`Y\cup K`$. Thus $`(J,K)`$ is admissible.

The slope of $`H_I(q_t)`$ is $`-(a-b')(R_I)`$ on every open linear piece. Therefore

```math
\begin{aligned}
&H_X(p+b')+H_Y(p+a)-H_X(p+a)-H_Y(p+b')\\
&=\int_0^1 ((a-b')(R_X)-(a-b')(R_Y))\,dt\le L(c),
\end{aligned}
```

since the positive contributions come only from $`J,K`$. Continuity removes the perturbation. This proves the cost inequality. In particular, let $`L_j(S)`$ sum the largest $`j`$ costs in $`S`$, taking all if fewer and zero for $`j=0`$. The two size limits give

```math
\max_{\mathrm{prescribed}}\{g-c(W)\}\ge g_0-L_{m-x}(A_0)-L_{m-y}(B_0).
```

For the distribution, take the convex hull of $`(1_W-1_{J\cup K},g_0-g)`$ over all prescribed exchanges with finite total and all admissible pairs. It meets the nonpositive orthant. Indeed, if disjoint, choose a closest pair of points in the hull and orthant, possible by compactness of the hull and coordinatewise projection. Their difference (hull minus projection) is a nonzero nonnegative vector $`(c,t)`$ with strictly positive minimum scalar product on the hull, by differentiating squared distance along segments in the hull with the projection fixed. For $`t>0`$ this contradicts the cost inequality at $`c/t`$ with a maximum-cost admissible pair, since multiplying the inequality by the positive scalar gives a hull point with scalar product at most zero. For $`t=0`$ take the limit from positive $`t`$ using finiteness. Taking marginals proves the asserted domination. Counting elements on $`A_0`$ gives $`\mathbb E(k-x)\le m-x`$, proving Theorem 2.

## 5. Exact cases and limits

**Proof of Corollary 3.** If $`g_0`$ is maximal among prescribed totals, Theorem 2 puts all its mass on exchanges with $`g=g_0`$, and some have $`k\le m`$. In the remaining cases interchange the two sides if necessary so that $`x\ge y`$. To use a condition on the dual we may replace $`f(S)`$ by $`f(E-S)`$. Indeed $`|E|=2d`$, the axiom follows by exchanging in the reversed pair of complements, and each complementary total stays the same.

First prescribe only $`X`$. Its two ranks equal $`x`$ since $`A`$ contains it and $`B`$ avoids it. Theorem 2 gives $`\mathbb E k\le x`$ and every outcome has $`k\ge x`$. Thus some exchange with $`U=X`$ and $`|V|=x`$ has $`g\ge g_0`$, recovering the one-sided result [2, Theorem 2.3]. Write $`C=B-V+X`$ and $`D=A-X+V`$ at this stage.

If $`m=x`$, take the orientation with $`r_M(H)=x`$. The basis $`C`$ contains $`X`$ and therefore avoids $`Y`$, as required. Otherwise $`m\ge x+1`$. Use the orientation in the single-element rank condition of the corollary, which holds automatically for $`y\le1`$. Any $`i\in C\cap Y`$ satisfies $`r_M(X+i)=x+1`$. If the intersection is empty we are done. Otherwise its sole element $`i`$ is the only member of $`Y`$ that can belong to **any** basis containing $`X`$.

Exchange $`i`$ from $`C`$ against $`D`$ by the axiom. The partner $`j`$ lies outside $`X`$ since $`X\subseteq C`$. The new basis $`C-i+j`$ still contains $`X`$, so $`j\notin Y`$ by the preceding rank test. For $`j\in A-X`$ the new moved sets are $`X+j,V+i`$. For $`j\in V`$ they are $`X,V-j+i`$. Both meet all prescriptions with total at least $`g_0`$ and size at most $`x+1\le m`$. This proves the corollary.

**Direct sums.** For a direct sum with additive values and fixed component ranks, the size bound $`s`$ also holds whenever it holds in every component. Take the unions of the component exchanges. The sizes and the gains add.

**Why counting missing marks alone fails (computed).** If $`r_M(H)=x+1`$, at most one mark of $`Y`$ can lie in a basis containing $`X`$ at a time. Several marks may qualify individually. For a concrete example use binary columns indexed from zero, with integer bits giving the coordinates, and give five-element bases score zero and other five-sets $`-\infty`$. Take

```math
(1,2,4,8,18,17,16,6,10,5),\quad A=01234,\quad B=56789,\quad X=01,\quad Y=56.
```

Digit strings denote sets. Binary elimination gives $`r_M(H)=3=m`$. Indeed $`F`$ spans the full space, so $`r_{M^*}(H)=s-d+r_M(F)=4`$ by taking complements. Both initial sets are bases, and moving $`01`$ against $`69`$ gives bases $`C=01578`$ and $`D=23469`$. For $`i=5`$ and partners $`2,3,4,6,9`$ in that order, the ranks of $`(C-i+j,D-j+i)`$ are

```math
(4,5),\ (4,4),\ (5,4),\ (5,5),\ (4,5).
```

The only good partner is $`6`$, which returns a mark to $`C`$. Moving $`014`$ against $`567`$ gives $`C=01489`$ and $`D=23567`$, both bases, with $`k=3`$. Thus a single swap from an arbitrary one-sided solution can fail to finish the exchange. For $`x\ge y`$ and $`m=x+1`$ with several eligible marks, the general bound $`k\le m`$ remains undecided here.

**Sharpness of the requested budget.** On pairs $`a_i,b_i`$ for $`1\le i\le d`$ give each $`d`$-set score minus the sum of the indices of its complete pairs. For a designated element swap with its mate if available in the opposite difference. Otherwise its pair has larger occupancy on its side. Swap with an element of a pair of opposite imbalance. Each affected pair interchanges its counts or balances them, so the total never decreases. Starting with all $`a_i`$ against all $`b_i`$, goodness forces each moved pair to move together. Mark $`x`$ first-side and $`y`$ second-side elements on distinct pairs. The minimum is $`s`$ for every $`s\le d`$.

**Minimality control.** Over the binary field take columns encoded by integers in increasing bit order, indexed from zero, with column list $`(1,2,4,8,7,10,9,11)`$. Give nonsingular four-sets zero and others $`-\infty`$. For both binary support examples the exchange axiom follows by expanding a designated basis vector in the other basis and then expanding back. Some product contributing to its unit coefficient is nonzero. A column with an index common to the two bases has zero coefficient on the designated vector in the expansion back, so the partner is in the opposite difference. Each replacement is a basis since its incoming vector has nonzero coefficient on the removed vector. Take $`A=0127`$, $`B=3456`$, $`X=0`$, $`Y=4`$, with digit strings denoting sets. For $`U=012,V=456`$ both sides are bases. For the five proper prescribed subexchanges, ordered as $`(0,4),(01,45),(01,46),(02,45),(02,46)`$, the ranks of $`(D,C)`$ are $`(4,3)`$ four times then $`(3,4)`$ once by binary elimination. Yet $`(02,34)`$ gives two bases. This distinguishes the sizes of minimal and minimum exchanges.

**Penalty control (computed).** For columns $`(1,2,4,8,14,11,6,1)`$ take the binary rank on four-sets. With $`A=0123,B=4567,X=01,Y=45`$ the best totals at sizes $`2,3,4`$ are $`7,7,8`$. No linear penalty selects size three since its total is strictly below the chord. Here $`s=4`$ already permits the full swap. In general the cost inequality gives $`\max(g-\lambda k)\ge g_0-\lambda m`$ for $`\lambda\ge0`$ by charging only $`A_0`$. An optimizer with $`m\le k\le s`$ suffices. The example shows the difficulty of selecting an intermediate size.

## 6. Finite verification and scope

**Computed.** For each $`d=4,5,6`$ use $`a_i=2i-2,b_i=2i-1`$ and the initial pair of transversals above. P is the sharpness example. Q scores each set by minus the square of the difference between its count in the first two pairs and two. V assigns zero to sets using four elements from the first four pairs and one from each subsequent pair, forbidding unions of two complete pairs among the first four except pairs 3 and 4 together. Other sets in V have value $`-\infty`$.

For every family and rank, `programs/check.py` checks the axiom for every ordered finite pair and designated element. For all $`4^d`$ prescriptions it checks Theorem 1's independence and coindependence conclusion on every minimal good exchange, the bound $`s`$, and the cost inequality with $`c_i=1+((7i+3)\bmod 11)`$. It also tests $`k\le m`$ for a smallest good exchange whenever $`m\le\max(x,y)+1`$, including cases beyond Corollary 3. The last column counts failures at $`s-1`$ with both sides marked.

| Rank | Family | Bases | Good before marks | Minimal summed over marks | Tightened failures |
|---:|:---:|---:|---:|---:|---:|
| 4 | P | 70 | 16 | 256 | 50 |
| 4 | Q | 70 | 36 | 400 | 18 |
| 4 | V | 65 | 64 | 554 | 0 |
| 5 | P | 252 | 32 | 1024 | 180 |
| 5 | Q | 252 | 120 | 2120 | 42 |
| 5 | V | 130 | 128 | 2216 | 30 |
| 6 | P | 924 | 64 | 4096 | 602 |
| 6 | Q | 924 | 420 | 11440 | 90 |
| 6 | V | 260 | 256 | 8864 | 152 |

All 16,128 prescriptions and 30,970 minimal exchanges passed the stated checks. The tightened bound failed 1,164 times. The axiom checker rejected support consisting of the two initial bases alone at each rank. `programs/examples.py` checks the three binary examples by elimination and tests the axiom for the finite rank profile on all 70 four-sets.

**Proved restrictions on a counterexample.** By Theorem 1 and Corollary 3, failure of $`k\le s`$ requires $`x,y\ge2`$, $`m\ge\max(x,y)+1`$, $`b\ge s+2`$ and $`d\ge 2s+2-m\ge s+2`$. At $`d=6`$ these force $`x=y=2`$, $`m=4`$ and $`k=5`$ for a smallest good exchange. Then $`|W|=6`$, so $`W`$ and its complement are bases by Theorem 1.

**Open.** We have no general proof or counterexample for the integral bound $`s`$. The smallest base difference left by these criteria is six. The computations at that size cover only the three specified families with their indicated initial pairs.

## 7. Sources and limits

1. T. Oki and T. Schwarcz, [Generalizing the Multiple Exchange Property for Matroid Bases](https://arxiv.org/pdf/2511.16021v3#page=41), Theorem 1.6 and §6.5.2, Proposition 6.20 and the following question.
2. K. Murota, [Multiple Exchange Property for M-natural-concave Functions and Valuated Matroids](https://arxiv.org/pdf/1608.07021v2#page=2), Theorem 2.3.

The cited statements and the question were read in the indicated arXiv versions. Theorem 1.6 of [1] gives the support rank bound for feasibility. Applying it also to the dual gives the smaller rank $`m`$. Theorem 2.3 of [2] fixes the moved set on one side and leaves the partner set free. This revision did not repeat the earlier literature search, verify its search log, read the two papers in full or check subsequent work. The finite programs test specified instances and one cost vector per prescription. They do not enumerate arbitrary valuations or verify the proofs.

## Changes

- 2026-12-27 (version 1). Corrected the draft of Corollary 3. A second swap can undo an earlier mark. Replaced the claim for $`m=\max(x,y)+1`$ in general with a test on individual marks and added a binary example showing the obstruction. Retained the singleton case and the bound through difference five.
- Derived $`b\le d-s+m`$ directly from the two basis witnesses. This gives the difference-six restriction independently of the withdrawn rank criterion. Updated the opening, finite-test description and open cases accordingly.
