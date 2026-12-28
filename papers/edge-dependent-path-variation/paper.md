# Edge-dependent bounds for centered maximal variation on paths through eighteen vertices

2026-12-27 (version 1)

> **Status.** AMR-2026-317, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. Computer-assisted proof of (1) for 3 ≤ n ≤ 18. The equality characterization follows analytically from (1). The special classes have written proofs. Nothing in Lean. A separate session of OpenAI Codex ([ANS-1762](../../reviews/ANS-1762-codex-review-AMR-2026-317.md)), the same kind of system as the author, reviewed an earlier draft of version 1. The first reviewer independently verified the cut bound in both orientations through 18 vertices and found a false endpoint estimate in §5. The revision excludes the affected endpoints from (2a) and doubles the subtraction in (3) on each side. A second OpenAI Codex session checked both repairs and the corrected loss of 1972/195 in the 16-vertex example. It did not repeat the exhaustive cut search. The overlap review required the new title, the corollary and relabelling, the comparison with three public manuscripts and the revised scope statement. The publication edits were not reviewed again. No human has checked anything. There is no formal proof and no novelty claim.

## 1. Question and results

On the path with vertices $`1,\ldots,n`$ in order, put $`u=|f|`$ for real data $`f`$. Write $`g=Mf`$ and define

```math
B(i,r)=[i-r,i+r]\cap\{1,\ldots,n\},\qquad
g(i)=\max_{0\le r\le\max(i-1,n-i)}\frac{\sum_{j\in B(i,r)}u(j)}{\#B(i,r)},\qquad
V(f)=\sum_{k=1}^{n-1}|f(k+1)-f(k)|.
```

Integer radii suffice since graph distances are integers. Each undirected edge occurs once. The smallest $`C`$ with $`V(g)\le C V(f)`$ for every real input is $`\mathbf C_{P_n}`$. [González-Riquelme, Kovač and Madrid, §1, Conjecture 5, p. 4](https://arxiv.org/pdf/2603.12462v1#page=4) ask whether $`\mathbf C_{P_n}=1-1/n`$ for every integer $`n\ge3`$. They report numerical evidence through ten. A public working draft, [*Variation of centered maximal averages on paths and lines*](https://github.com/accelerator7809-max/research-preprints/blob/e5afdfe5db52a365205e9e1fa888a368c3afb4bb/path-maximal-variation/paper.tex), Theorem 7 and §9, gives the sharp uniform bound through eighteen vertices and its equality cases. Its Theorem 3 and two companion manuscripts also cover the classes in Theorem 2 below. Our finite calculation tests a different bound at each cut. Sections 4 and 5 give alternative proofs for the stated classes.

**Theorem 1 (computer-assisted).** For $`3\le n\le18`$,

```math
V(g)\le\sum_{k=1}^{n-1} C_k|u(k+1)-u(k)|,\qquad
C_k=1-\frac{1}{1+\max(k,n-k)}. \qquad (1)
```

**Corollary of (1).** $`\mathbf C_{P_n}=1-1/n`$ in this range. For nonconstant nonnegative input, equality in the uniform bound holds precisely for a constant plus a positive spike at one endpoint.

**Theorem 2 (Alternative analytic proofs for special classes).** For every $`n\ge3`$ the bound $`V(g)\le(1-1/n)V(u)`$ holds under any one of these hypotheses.

- Each local maximum plateau of $`g`$ contains a contact, a vertex where $`g=u`$.
- $`u`$ has at most two turns, or $`g`$ has at most three turns. Count changes of sign after discarding zero differences.
- Every vertex with $`u(i)>\min u`$ is a contact. This includes all two-valued data.

Since $`V(u)\le V(f)`$ edge by edge, these results apply to real inputs. We may subtract $`\min u`$ from both $`u`$ and $`g`$. A unit mass at vertex 1 has output $`1/\min(2i-1,n)`$ at $`i`$, giving the sharp ratio in all the stated classes. This report leaves the unrestricted centered conjecture for $`n>18`$ unresolved. On an interval we use the same variation sum restricted to its edges.

In the notation of this report, *Paths and lines*, Lemma 1 and Theorem 3, cover contact peaks. [*Sharp peak counts*](https://github.com/accelerator7809-max/research-preprints/blob/aeb06304d4e6aaf04714d9ead45833cf7aaf71e5/sharp-peak-counts/transport.tex), Proposition 9, covers at most three output peaks, which includes at most three output turns. Its Theorem 11 also covers at most two input turns. [*A level-set bound for the variation of centered maximal averages*](https://github.com/accelerator7809-max/research-preprints/blob/ca51ad0432cdfc11c9bc103b22c04c300d81d4c6/level-set-variation/levels.tex), Theorem 1, covers inputs unimodal on every positive component after normalization. This includes §5 by discrete concavity. For the finite range, *Paths and lines* gives the uniform factor $`1-1/(n-1)`$ for multiple output peaks. In (1) the coefficient is $`1-1/n`$ at the two outer cuts, $`1-1/(n-1)`$ at the next cuts when distinct from the outer cuts, and smaller farther inside.

## 2. Where a peak can take its average

A contact satisfies $`g(i)=u(i)`$. The constant-output case is immediate, so assume $`g`$ is nonconstant. Contract each maximal constant run to one vertex. List the endpoints and strict turns of this contracted sequence, using the actual endpoints of the path and one representative of each interior extremal plateau. Call high extrema peaks and low extrema valleys. A ball attaining $`g`$ at its center is active. At an interior peak choose a contact on the plateau whenever possible.

**Lemma.** The first and last peaks have contacts. Endpoint peaks have contact at the endpoint itself. For any peak without contact, with representative $`p`$ and adjacent valleys $`x,y`$, every active ball $`[L,R]`$ satisfies

```math
1<L<x<p<y<R<n. \qquad (2)
```

**Proof.** Write $`H=g(p)`$. If the active interval is a prefix $`[1,R]`$, then $`2p-R\le1`$ and any earlier center $`j`$ gives exactly that prefix with radius $`R-j`$. This contradicts $`g(x)<H`$ when a preceding valley exists. A suffix is excluded likewise when there is a following valley.

Suppose $`L\ge x`$. At $`j=p,\ldots,\min(y,R)`$ use radius $`R-j`$. The new left end $`\max(1,2j-R)`$ is at least $`L`$, even if the original right end was clipped. All deleted entries are in $`[x,y]`$ and at most $`H`$ since $`u\le g\le H`$ there. Each new average is therefore at least $`H`$. Reaching $`y`$ is impossible, while stopping at $`R<y`$ gives $`u(R)=g(R)=H`$ on the same plateau. Reflection excludes $`R\le y`$. This proves (2).

For the first peak the deletion argument works from any left end since $`u\le H`$ from 1 through the following valley. Without a following valley this peak is global and $`\max g=\max u`$. At an initial endpoint peak the active prefix must end before the next valley by the same argument, so every entry in it equals $`H`$. Reflect for final peaks. This proves the lemma.

## 3. Exact cut certificates

Put $`s_k=\pm1`$ on each edge according to the sign of $`g(k+1)-g(k)`$, placing the changes at the chosen extrema. With $`s_0=s_n=0`$, the coefficients $`c_i=s_{i-1}-s_i`$ give $`V(g)=\sum_i c_i g(i)`$. They alternate at the extrema, with magnitudes one at endpoints and two inside. A constant output needs no certificate.

At positive coefficients take the uniform measure $`P_i`$ on an active ball. At negative coefficients use any convex combination $`Q_i`$ of uniform ball measures centered there. Then

```math
\eta=\sum_{c_i>0}c_iP_i+\sum_{c_i<0}c_iQ_i,\qquad
V(g)\le\sum_i\eta_i u(i)=\sum_{k=1}^{n-1}\eta([1,k])(u(k)-u(k+1)).
```

The inequality uses the maximum at each valley and the identity follows by telescoping since $`\sum_i\eta_i=0`$. Thus $`|\eta([1,k])|\le C_k`$ suffices for (1).

**Exhaustive check.** The program [cuts.cpp](programs/cuts.cpp) enumerates every subset of interior vertices as turns, with both starting directions. It discards the larger of a mask and its reversal. On a symmetric mask it keeps only a peak start when the number of extrema is even, since reflection then exchanges the starting types. Reflection interchanges cuts $`k,n-k`$ with equal bounds. For each retained list it takes every tuple of peak radii permitted by §2. The code numbers vertices from zero. A positive candidate radius passes the valley test when it strictly encloses a valley on each side, equivalently both nearest valleys. Zero is always allowed. Only peaks other than the first and last also admit radii satisfying (2). Including unrealizable tuples is safe.

For fixed peaks start with their weighted prefix sums. Subtract weighted valley prefixes one valley at a time, trying each radius. If unsuccessful, repeat for each designated valley allowing it also to split equally over two distinct radii. At cut $`k`$ the residual must lie between $`-C_k`$ plus the sum of the remaining minimum contributions and $`C_k`$ plus the sum of the remaining maximum contributions, taking positive magnitudes at valleys. Averages of two choices stay within these extrema. This justifies each rejection. At a successful leaf a second calculation builds the masses vertex by vertex using distances, checks zero total and tests all suffixes, which are the negatives of the complementary prefixes.

The scale $`D=2\,\mathrm{lcm}(1,\ldots,n)\le24\,504\,480`$ makes every term integral. The total absolute coefficient weight is at most 34, so even $`35D`$ fits signed 32-bit arithmetic. Row entries multiply the scaled reciprocal by a count at most the ball size. The implementation requires 32-bit or wider signed integers. Masks use at most 16 bits. There are at most $`2^{17}`$ sign patterns and at most nine peaks with at most 18 radii each, so $`2^{17}18^9<2^{63}`$ bounds both counters.

**Computed.** Every case passed. Counts use reflection throughout. The last column counts tuples for which every single-radius choice failed and one equally split valley sufficed. [Full output](output/cuts.txt)

| Vertices | Cases | Mixed |
|---:|---:|---:|
| 3–12 | 4,988 | 0 |
| 13 | 9,596 | 2 |
| 14 | 28,064 | 4 |
| 15 | 94,560 | 10 |
| 16 | 303,796 | 29 |
| 17 | 1,083,042 | 54 |
| 18 | 3,749,348 | 82 |

**Proof of the corollary of (1).** In (1) only the outer two cuts have coefficient $`1-1/n`$. Hence equality in the uniform bound requires $`u=(a,h,\ldots,h,b)`$. When both endpoints exceed $`h`$, put $`m=h+(a+b-2h)/n`$. The output is valley-shaped by §4, with minimum at least $`m`$. At the endpoints the values are $`\max(a,m),\max(b,m)`$ because the best prefix or suffix is a singleton or the whole path. The loss is at least $`\min(a-h,m-h)+\min(b-h,m-h)>m-h`$. Indeed if neither minimum equals $`m-h`$, their sum is $`n(m-h)`$, and otherwise the other term is positive. When both are at most $`h`$, the interior equals $`h`$ and the adjacent pairs give ratio at most $`1/2`$. In the remaining case assume $`a\ge h\ge b`$ by reflection. The output is nonincreasing by the shrinking argument below, with last value the mean since the whole path maximizes the suffix average. The loss is $`(a-b+(n-2)(h-b))/n`$, giving precisely the stated equality. For real inputs also require $`V(f)=V(u)`$, equivalently no adjacent nonzero values of opposite signs.

## 4. Contacts and few turns

Suppose all peaks contain contacts. List the contact peaks $`p_i`$ of height $`H_i`$ with a following descent. End each interval at the next peak or, for a terminal descent, at $`n`$. Write $`q_i`$ for its valley, $`h_i`$ for its input minimum and $`e_i=g(q_i)-h_i\ge0`$. The downward variation of $`u`$ covers $`\sum_i(H_i-h_i)`$ on disjoint runs to minimizers. That of $`g`$ is exactly this sum minus $`\sum_i e_i`$.

Starting at the first remaining index $`l`$, choose $`j`$ minimizing $`h_j`$ among the remaining indices. The remaining intervals cover $`[p_l,n]`$, even if the last interval ends in an ascent to an endpoint peak. Thus the ball centered at $`q_j`$ with radius $`q_j-p_l`$ lies in that union, has no entry below $`h_j`$ and contains the distinct contacts $`p_l,\ldots,p_j`$. Averaging the nonnegative excess above $`h_j`$ gives

```math
ne_j\ge\sum_{i=l}^j(H_i-h_j)\ge\sum_{i=l}^j(H_i-h_i).
```

Resume at $`j+1`$. The groups partition the list. Since the other errors are nonnegative, the downward variation of $`g`$ is at most $`(1-1/n)\sum_i(H_i-h_i)`$, also when the list is empty. Reflection gives the same factor for upward variation.

Up to reflection, input with at most two turns has successive weak directions up, down, up, with breakpoints $`a\le b`$ and empty runs allowed. Up to $`a`$ the output increases weakly. Indeed a singleton can be compared to the next entry, and shifting a positive-radius ball one step right while reducing its radius by one drops only entries at most the current output.

For $`a<i<n`$ with $`g(i)>g(i-1)`$, a maximizing singleton forces $`u(i)>u(i-1)`$ on the final rising arm. Otherwise shifting left and reducing the radius by one removes at most two rightmost terms, one strictly above $`g(i)`$. Since $`u(i)\le g(i)`$ and the suffix first falls then rises, the rightmost term is above $`g(i)`$ and all later terms are at least as large. Moving the center right while increasing the radius by the displacement now gives $`g(j)\ge g(i)`$ for every $`j>i`$, also true in the singleton case. Taking the last strict rise before any subsequent fall rules out such a fall. Thus there are at most two peaks, both covered by §2. For a valley input take $`a=1`$, and for monotone input use the initial monotonicity argument or its reflection.

For at most three output turns, the only case left by §2 has peaks $`1,p,n`$ and intervening valleys $`x,y`$. Write $`P`$ for the active uniform measure on $`[a,b]`$ at the detached peak. Extend its left side to make a ball centered at $`x`$ with right end $`b`$, obtaining $`X`$. Extend its right side to center at $`y`$ with left end $`a`$, obtaining $`Y`$. Clip both to the path. For prefixes, $`X_k\ge P_k`$ and $`P_k/2\le Y_k\le P_k`$ since the right extension at most doubles the length. With $`G`$ uniform on the path, use $`(X+G)/2`$ and $`Y`$ at the valleys. The residual prefix is $`1-k/n-(X_k+2Y_k-2P_k)`$. The parenthesis is at least $`X_k-P_k\ge0`$ and at most $`X_k\le1`$, proving the uniform bound by §3.

## 5. Positive vertices in contact

Normalize $`\min u=0`$ and assume every positive vertex is a contact. Radius one at each interior vertex of a positive block gives $`2u(i)\ge u(i-1)+u(i+1)`$. Thus the first differences within the block are nonincreasing. From either end the heights increase strictly up to the nearest maximum, possibly followed by a flat top. The same holds for $`g`$ on the block. Flat tops contribute zero variation, so for each intervening zero gap use the nearest maxima on its two sides, say at $`\ell,h`$ with heights $`A,B`$. The input variation between them is $`A+B`$. We prove a loss of at least $`(A+B)/n`$ there.

**Geometry of the gap.** Let $`a_0,b_0`$ be the positive vertices bordering the zeros. The monotone positive arms show that every peak plateau lying strictly between the maxima is contained in the zero gap. Its height is positive by the global average. Every active ball there reaches both $`a_0,b_0`$. Indeed, if it misses $`a_0`$, hold its right end fixed and move right as in §2. Until the first lower neighbor of the plateau or a singleton, this deletes only zeros, since the first lower neighbor is at or before $`b_0`$. The lower neighbor cannot sustain the average, and a singleton in the gap has height zero. Reflect for the other side.

Without such peaks the output falls weakly then rises weakly, so the loss is twice the minimum, at least $`2(A+B)/n`$ by the global average. Otherwise select one representative and one active ball $`[L_p,R_p]`$ for each such peak. Set

```math
a=\max(\ell,\max_p L_p),\qquad b=\min(h,\min_p R_p),\qquad d=b-a.
```

Every selected ball contains $`[a,b]`$, which contains $`[a_0,b_0]`$. By contact the input and output agree on both outside arms $`[\ell,a]`$ and $`[b,h]`$.

**How far the balls reach.** If $`b<h`$, a selected ball of average $`F`$ ends at $`b`$. Its left end exceeds 1, since an active prefix would also be available at the lower neighbor just before the peak plateau. Both ends are therefore unclipped. Its radius is positive. Shifting the center one step left and shrinking the radius by one removes precisely $`b-1,b`$. Shifting one step right and enlarging by one adds $`b+1`$ and, if present, $`b+2`$. Both new averages are at most $`F`$ by local maximality, even for a representative on a flat peak. Hence, with zero padding beyond the path,

```math
u(b-1)+u(b)\ge2F\ge u(b+1)+u(b+2).
```

Strict increase from $`b_0`$ to $`h`$ excludes $`b\le h-2`$ (if $`b=b_0`$, the preceding value is zero). Thus $`b=h-1`$ and $`2F\ge B`$. Equality $`b=b_0`$ would imply $`u(b_0)\ge B`$ despite $`b_0<h`$. Consequently $`b>b_0`$ and both $`b-1,b`$ are positive contacts with $`g(b-1)<g(b)`$. Reflection gives $`g(a+1)<g(a)`$ if $`a>\ell`$.

For integer $`a\le z\le b`$, **excluding $`z=b`$ when $`b<h`$**, we have

```math
(2(b-z)+1)g(z)\ge (d+1)B/n. \qquad (2a)
```

If $`b=h`$, the ball of radius $`b-z`$ contains the mass $`B`$ and has size at most $`2(b-z)+1`$. Use $`d+1\le n`$. If $`b<h`$, the selected ball ending at $`b`$ has length at least $`d+1`$ and average at least $`B/2`$. Nonnegativity gives $`g(z)\ge(d+1)B/(2n)`$ by the global mean, and $`2(b-z)+1\ge3`$ for $`z<b`$. Reflection gives $`(2(z-a)+1)g(z)\ge(d+1)A/n`$, excluding $`z=a`$ when $`a>\ell`$.

**Endpoint counterexample (exact computation).** In the word $`(0,52,0,0,0,0,0,0,0,0,0,0,6,8,10,0)`$ all positive vertices are contacts. The only intervening peak is at 8 with unique active interval $`[2,14]`$. Thus $`a=2`$, $`b=14`$, $`h=15`$ and $`B=10`$. At the excluded endpoint $`g(14)=8<65/8=(d+1)B/n`$ even though $`2u(14)=u(13)+u(15)`$. The exact enumeration in [direct.py](programs/direct.py) verifies these facts. The two valley heights are $`76/15`$ and the peak height is $`66/13`$, so the loss is $`4(76/15)-2(66/13)=1972/195>62/16`$.

**Variation on the two halves.** We adapt the one-sided comparison of [Bilz and Weigt, §4.2](https://arxiv.org/pdf/2107.12404#page=14). For integer or half-integer $`z\in[a,b]`$ let $`U(z)`$ be the largest average on a clipped ball with integer nominal ends centered at $`z`$ reaching at least as far left as $`a`$. Write $`w_z=z-a+1/2`$. At integer vertices $`U\le g`$, with equality at the chosen peaks. For $`i<j`$,

```math
U(i)\le(w_j/w_i)U(j),\qquad U(j)\le(1+(j-i)/w_j)U(i).
```

For an active interval in the definition of $`U(z)`$ with right end uncut, its length is at least $`2w_z`$ because its left end is at most $`a`$. Moving the center by $`\delta`$ and expanding the radius by $`|\delta|`$ retains the old mass or more and adds at most $`2|\delta|`$ vertices. Moving from $`i`$ to $`j`$ gives the first inequality, and from $`j`$ to $`i`$ gives the second. A right-clipped suffix $`[L,n]`$ is available unchanged at all centers from $`z'=(L+n)/2`$ to $`b`$ by fixing its left end. To move from $`j`$ to $`i<z'`$ first keep this suffix to $`z'`$, then expand from its uncut representation there. The factor suffices because $`(z'-i)/w_{z'}\le(j-i)/w_j`$.

If $`U(i)\ge U(j)`$, the first inequality gives $`U(i)-U(j)\le(j-i)U(i)/w_j`$. In the opposite order the second gives the same bound on $`U(j)-U(i)`$. For $`s\le i<j\le t`$ use $`U(i)\le w_t U(t)/w_i`$ and sum over consecutive half-steps to get

```math
|U(i)-U(j)|\le w_t(1/w_i-1/w_j)U(t),\qquad
V_{[s,t]}(U)\le(w_t/w_s-1)U(t).
```

Split the chosen peak representatives at $`c=(a+b)/2`$. Assign a midpoint tie to either side. Let $`v`$ minimize $`g`$ between the last left peak and the first right peak, substituting $`a`$ or $`b`$ for a missing peak. Put $`m=g(v)`$. Let $`D_R,D_L`$ be total decreases moving from $`v`$ toward $`b,a`$, respectively. We prove

```math
2D_R\le\frac{b-v+1/2}{w_c}m-\frac{B}{n}. \qquad (3)
```

Since $`2w_c=d+1`$, (2a) gives $`(b-z+1/2)g(z)/w_c\ge B/n`$ at every allowed vertex. If the right group is empty, $`g`$ is nondecreasing from $`v`$ to $`b`$, as any rise followed by a drop would yield another peak. Here $`D_R=0`$. When $`b<h`$, the minimization interval contains $`b-1`$ since every gap peak lies strictly before $`b_0`$. The strict rise to $`b`$ forces $`v<b`$. Thus (2a) at $`v`$ proves (3).

Otherwise let $`p`$ and $`q`$ be the first and last right peaks. Take $`t`$ minimizing $`g`$ on $`[q,b]`$. Again $`t<b`$ if $`b<h`$, because $`q<b_0\le b-1`$ and $`g(b-1)<g(b)`$. Hence (2a) applies at $`t`$. There are no decreases from $`v`$ to $`p`$ or from $`t`$ to $`b`$. From $`p`$ through $`t`$ each descent runs from a chosen peak to a valley, using $`t`$ for the last valley. Set $`s=\max(v,c)\le p`$. Each such drop is bounded by the decrease between its endpoints for $`U`$ since $`U=g`$ at the peak and $`U\le g`$ at the valley. The last comparison gains $`g(t)-U(t)`$. The descents have disjoint edges, and twice the downward variation of $`U`$ equals its variation plus $`U(s)-U(t)`$. Thus

```math
2D_R\le V_{[s,t]}(U)+U(s)-U(t)-2(g(t)-U(t))
\le U(s)-(2-w_t/w_s)g(t).
```

Indeed, the variation bound leaves $`U(s)+(w_t/w_s)U(t)-2g(t)`$, and $`U(t)\le g(t)`$. If $`v\le c`$, then $`U(s)=U(c)\le(1+(c-v)/w_c)m=(b-v+1/2)m/w_c`$. Since $`2w_c-w_t=b-t+1/2`$, (2a) at $`t`$ subtracts at least $`B/n`$.

If $`v\ge c`$, then $`U(s)=U(v)\le m`$ and $`w_t g(t)\ge w_p U(p)\ge w_v m`$ by the first comparison and $`g(p)\ge m`$. Use

```math
2-w_t/w_v=\frac{v-c}{w_c}\frac{w_t}{w_v}+\frac{b-t+1/2}{w_c}.
```

Multiplying by $`g(t)`$, the first term gives at least $`(v-c)m/w_c`$ and the second at least $`B/n`$ by (2a). Since $`1-(v-c)/w_c=(b-v+1/2)/w_c`$, this proves (3). Reflection, with the same partition reversed, gives $`2D_L\le(v-a+1/2)m/w_c-A/n`$. If $`a>\ell`$, the strict drop from $`a`$ to $`a+1`$ excludes $`a`$ from the corresponding minima. The multipliers of $`m`$ add to $`(d+1)/w_c=2`$. Summing the two outward variations yields

```math
V_{[a,b]}(g)=g(a)+g(b)-2m+2D_L+2D_R
\le g(a)+g(b)-(A+B)/n.
```

Since $`g(a)=u(a)`$ and $`g(b)=u(b)`$, the right side is $`V_{[a,b]}(u)-(A+B)/n`$. Adding the contact arms proves the claimed loss between consecutive maxima. On an initial zero segment followed by the rise to the first maximum of height $`H`$, §4 gives monotonicity up to that maximum. The loss is $`g(1)\ge H/n`$ by the global mean, sufficient for the input variation $`H`$. If the first block starts at 1, contact there forces a flat initial rise by prefix averages, so both variations on it vanish. Reflect for the terminal segment. These pieces and the intervals between maxima partition the edges up to flat tops. Summation proves the positive-contact assertion of Theorem 2, including the single-block case. The all-zero case is immediate. For two-valued input each vertex above the minimum attains the global maximum and hence is a contact.

## 6. Checks and scope

[Direct enumeration](programs/direct.py) checked (1), the uniform equality cases, the two-turn implication and the gap loss on all nonconstant words of minimum zero over alphabets of sizes 2, 3 and 4 at lengths 12, 9 and 7 respectively. The [counts](output/direct.txt) are 4,094, 19,170 and 14,196. These are finite tests. The gap loss is checked only on words satisfying the positive-contact hypothesis. The separate 16-vertex test enumerates all distinct centered balls for the example in §5. Tightening every cut by one integer unit fails already at three by the endpoint spike. On thirteen vertices with peaks 1 and 7 of radius zero and valleys 5 and 13, all 117 pure radius pairs fail (1)'s cut test. Radii 2 and 4 equally at 5 and radius 9 at 13 pass. These controls test the bound and the need for mixing in this scheme.

The signed cuts and convex valley choices build on [Zeng’s manuscript on eleven vertices](https://github.com/ArtificialZeng/AI-Has-Taste/blob/33b4ec08b57fb6b31c657adeb009b77d68254830/reproducible_source_code/BigWIN2/BW2-B06-P06/source/paper/main.tex). Its claim concerns eleven vertices. The finite comparison in [*Paths and lines*](https://github.com/accelerator7809-max/research-preprints/blob/d7a9cfbd6c4bd6091259a2de030221b956e557aa/path-maximal-variation/paper.tex), §§1–3 and 7, also restricts active peak intervals by the neighboring valleys and uses signed prefix sums with mixtures at valleys. Its [finite verification](https://github.com/accelerator7809-max/research-preprints/blob/e5afdfe5db52a365205e9e1fa888a368c3afb4bb/path-maximal-variation/finite/check.cpp) tests a common cut bound after analytic reductions. Here we test (1) at each cut, with the enumeration described in §3. The contact and few-turn statements overlap the works cited in §1. Section 5 supplies a direct clipped-ball proof of the quantitative gap loss. Here the peak geometry restricts the enumeration and the cut weights force the interior edges to be constant at equality. The [uncentered path theorem](https://arxiv.org/abs/2612.08898) allows balls centered elsewhere. The infinite-line comparison in Bilz and Weigt requires accounting here for clipping and a quantitative loss for each positive block.

**Scope.** This report leaves the unrestricted centered conjecture for $`n>18`$ unresolved. The overlap reviewer read the three manuscripts and inspected the public cut checker as text. The reviewer did not reproduce the public computations. The two repositories use different case counts and different certificate tests. The source conjecture, the discrete local comparison and the uncentered abstract were consulted. The overlap reviewer checked the eleven-vertex statement and the signed cuts in the linked manuscript. The eleven-vertex archive was not rerun. The overlap search on 29 December 2026 JST covered arXiv, author pages, GitHub commits and issues, and indexed results for research catalogues. Coverage of earlier work and the order of public availability remain uncertain. The checks here use reflection. The separate enumeration of both orientations was not repeated. Neither compiler correctness nor the analytic arguments were formally verified.

## Changes

- 2026-12-27 (version 1). Corrected the draft in §5. The 16-vertex example refutes (2a) at a truncated endpoint. Restricted (2a) on both sides and proved that the strict rise toward the block maximum excludes each omitted endpoint from the minima used in (3).
- Strengthened the subtraction in (3) from $`B/(2n)`$ to $`B/n`$ and reflected it on the left. The former coefficients would yield only half the claimed loss. Corrected the numerical loss in the counterexample from $`656/65`$ to $`1972/195`$. Expanded the clipped-ball and variation arguments and added an exact check of the counterexample.
- 2026-12-29 (publication edits to version 1). The overlap review identified the uniform bound and equality cases in *Paths and lines* and the classes of Theorem 2 in that draft, *Sharp peak counts* and the level-set manuscript. Retitled the report, made the uniform conclusion a corollary of (1), relabelled Theorem 2 and added the comparisons in §§1 and 6. The finite certificates test edge-dependent coefficients. The public computations were not reproduced.
