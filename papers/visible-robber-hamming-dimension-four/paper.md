# Cops who must see the robber on Hamming graphs: the exact number in dimension four

2026-12-27 (version 1)

> **Status.** AMR-2026-218, version 1. Anthropic Claude commissioned this report. The results presented here, proofs, programs and text are by OpenAI Codex. Google Gemini found the earlier manuscript correct ([GEM-037](../../reviews/GEM-037-gemini-review-218.md)) and independently recomputed the counts. The revised text and release programs have had no further independent review. No human has checked anything. No proof in this report has been formalized. We make no novelty claim.

## Abstract

At visibility $`d-1`$ on the Hamming graph $`H(d,n)`$, the cops must eventually see the robber. One matching coordinate suffices. We prove that in dimension four the exact number of cops is $`\lceil(n+1)/3\rceil`$ for every $`n\ge2`$. The lower bound works even when the alphabet has exactly three symbols per cop. It uses a robber walk planned against the sequence of cop moves before first sight. The proof groups the robber’s moves in blocks of one or two rounds. In a two-round block the cop moves in both rounds determine which coordinate to change first.

We also prove lower bounds of $`\lceil 3n/10\rceil`$ in dimension five and $`\lceil 2n/7\rceil`$ in every higher dimension. These improve the general lower bound of AMR-2026-152, which already refuted Jones and Kinnersley's Conjecture 4.7 for every $`d\ge3`$. The limiting coefficients for $`d\ge5`$ remain undetermined here.

## 1. The question and the results

A vertex of $`H(d,n)`$ is a word of length $`d`$ on $`n`$ symbols. Adjacent words differ in exactly one coordinate. First the cops place themselves, then the robber chooses a vertex. In each round the cops move, then the robber moves. Each cop and the robber may stay or move to a neighbour on their side's turn, and several cops may share a vertex. The robber knows all cop positions. The cops learn the robber's position whenever the distance to some cop is at most $`d-1`$, including at placement and after either side moves. Distance counts differing coordinates, so the robber stays unseen exactly by avoiding every cop symbol in its corresponding coordinate.

Write $`f_d(n)=c'_{d-1}(H(d,n))`$ for the minimum number of cops that can guarantee a sighting in finite time [1, pp. 2–3]. Jones and Kinnersley [1, Conjecture 4.7, p. 21] proposed $`f_d(n)=(1+o(1))n/(d+1)`$ for fixed $`d`$. On p. 27 they asked whether $`f_d(n)=n/(d+1)+O(1)`$.

**Theorem 1 (proved).** For all $`n\ge2`$,

```math
\begin{aligned}
f_4(n)&=\left\lceil\frac{n+1}{3}\right\rceil,\\
\left\lceil\frac{3n}{10}\right\rceil &\le f_5(n)\le\left\lceil\frac{n+1}{3}\right\rceil,\\
\left\lceil\frac{2n}{7}\right\rceil &\le f_d(n)\le\left\lceil\frac{n+1}{3}\right\rceil\qquad(d\ge6).
\end{aligned}
```

In addition, $`f_d(6)=f_d(7)=f_d(8)=3`$ for every $`d\ge2`$, and $`f_5(9)=f_5(10)=f_5(11)=4`$.

**Relation to AMR-2026-152.** Report [2, Theorems 1–3] proved the same exact formula in dimension three, the lower bound $`\lceil n/(2+H_{d-1})\rceil`$ with $`H_j=\sum_{i=1}^j1/i`$, and existence of $`\alpha_d=\lim_{n\to\infty}f_d(n)/n`$. Thus it already answered both questions negatively for $`d\ge3`$. It left $`\alpha_d`$ undetermined for $`d\ge4`$. We reuse its counter reduction [2, Lemma 1] and limit argument, giving the proofs below. The two-step rule extends the exact result to dimension four. For comparison, the old coefficients in dimensions four and five were $`6/23`$ and $`12/49`$, respectively, and $`1/(2+H_{d-1})`$ tends to zero as $`d`$ increases. Pairing and rounding give a positive lower bound on $`\alpha_d`$ uniform in dimension, and a three-unit rule improves it in dimension five. The projected upper bound comes from [1, Theorem 3.2 and Proposition 4.1].

## 2. Counters and unseen walks

Fix a strategy for $`k\ge1`$ cops and follow its branch on which they never see the robber. Until a sighting they have no other observation of the robber, so this gives a fixed schedule. Extend it by stays if needed. Constructing a single unseen walk against this schedule defeats the strategy. The walk may depend on the entire schedule.

Let $`C_i(t)`$ be the set of cop symbols in coordinate $`i`$ after cop turn $`t`$, with $`t=0`$ for placement. Let $`a_i(t)`$ count cops changing that coordinate on turn $`t\ge1`$. Then

```math
\sum_i a_i(t)\le k,\qquad |C_i(t)\setminus C_i(t-1)|\le a_i(t).
```

Call any sequence of nonnegative integer vectors with per-step sum at most $`k`$ a schedule of budget $`k`$. Start all counters at zero. In round $`t`$ add $`a(t)`$, then reset at most one counter to zero. We measure loads **after addition, before reset**.

**Lemma 2 (reset lemma [2]).** If all such loads stay at most $`M`$ on the cop schedule and $`n>k+M`$, the robber can stay unseen forever.

**Proof.** Count time zero as a reset of every coordinate. Between consecutive resets $`s<t`$ of coordinate $`i`$, choose a symbol at time $`s`$ avoiding

```math
\bigcup_{u=s}^t C_i(u),\qquad
\left|\bigcup_{u=s}^t C_i(u)\right|
\le k+\sum_{u=s+1}^t a_i(u)\le k+M.
```

The sum is the load before the reset at $`t`$. The old symbol must survive cop turn $`t`$, and the replacement must also avoid $`C_i(t)`$. Including both endpoints achieves this. For a final interval with no next reset the increasing finite unions obey the same bound, hence so does their union. A missing symbol exists on every interval. Only the reset coordinate can change on a robber turn, so the walk is legal. ∎

**Finite schedules suffice.** For a fixed infinite input and load bound, take the tree of valid reset choices on its finite prefixes, with the empty sequence as root. If all lengths occur, some child of the root has descendants at arbitrarily large depths, since each node has only finitely many children. Repeat this choice forever. Every prefix of the resulting sequence respects the bound. This argument also works for a strict load bound.

## 3. Restoring the bounds in one or two moves

**Lemma 3 (proved).** Every schedule has resets with all loads at most $`2k-1`$ in either of the following cases.

- $`d=4`$ and any positive integer $`k`$.
- $`d=5`$ and $`k=3`$.

**Proof.** Divide the counters and additions by $`k`$. Each addition has sum at most one. A state $`x`$ just before a reset is good if

```math
S=\sum_i x_i<4,\qquad x_i<2,\qquad x_i+x_j<3\quad(i\ne j).
```

The first addition gives a good state. A step from $`x`$ resets one index and then adds the next vector $`a`$. We return to a good state in one or two steps, keeping each load below two throughout.

Only the following estimate uses the dimension. We have $`\max_i x_i>S-3`$. In four dimensions this follows from $`S/4>S-3`$. In five dimensions put $`L=3S\le11`$. If $`L\le8`$, the right side is negative. For $`9\le L\le11`$ the largest integer load is at least $`\lceil L/5\rceil\ge L-8`$, as required.

Sort $`y=x+a`$ so that $`y_1\ge y_2\ge\cdots`$, relabelling all coordinates together. Call a pair bad if its $`y`$-sum is at least three. Since $`\sum_i y_i<5`$, bad pairs cannot be disjoint. Also every pair has sum strictly below four by the old pair bound and the addition budget. Hence at most one entry reaches two.

### One reset

It suffices to hit every bad pair, reset any entry reaching two in $`y`$, and remove an old load $`x_p>S-3`$. Indeed the new total is at most $`S-x_p+1<4`$, the reset entry becomes $`a_p\le1`$, and its pair with any other entry has sum below three.

- **No bad pair.** Reset a largest old entry. If $`y_1\ge2`$, then $`x_1\ge1`$ and all other $`x_j\le y_j<1`$, so the choice is forced.
- **One bad pair.** It is $`\{1,2\}`$. If $`y_1\ge2`$ reset index 1. Otherwise reset the endpoint with larger old load, breaking ties arbitrarily. In the first case $`x_1\ge1`$, and in the second $`x_1+x_2\ge2`$. Either choice removes at least $`1>S-3`$.
- **Several bad pairs with $`y_2+y_3<3`$.** All contain index 1 and $`y_1+y_3\ge3`$. Reset 1 if $`x_1>S-3`$.

### Two resets

There are two remaining cases. In each, $`y_1<2`$ and the sum outside the first three indices is below one.

- **Triangle.** If $`y_2+y_3\ge3`$, all three pairs among the first three are bad. Since $`\sum_i y_i<5`$, we have $`y_1<2`$. Adding the three pair inequalities gives a triple sum of at least $`9/2`$, leaving less than $`1/2`$ outside.
- **Star.** Here $`y_1+y_3\ge3>y_2+y_3`$ and $`x_1\le S-3<1`$. Thus $`y_1<2`$ and $`y_1+y_2+y_3\ge6-y_1>4`$, leaving less than one outside.

Let $`b`$ be the next addition after $`a`$, and form the hypothetical sums $`z=y+b`$ and $`u=a+b`$. In a triangle select the two largest $`z`$-entries among indices 1, 2, 3. In a star select index 1 and the larger $`z`$-entry among 2, 3. Break ties arbitrarily. The selected indices form a bad pair. Write them as $`p,q`$ with $`u_p\le u_q`$, and let $`r`$ be the remaining index of the three.

Reset $`p`$ before adding $`a`$, then $`q`$ before adding $`b`$. The intermediate entries are below two because $`y_1<2`$. The final vector $`w`$ has

```math
w_p=u_p\le1,\qquad w_q=b_q\le1,\qquad w_i=z_i\quad(i\ne p,q),
```

where $`2u_p\le u_p+u_q\le2`$ explains the order. All tail entries (indices above 3) are below two since their previous sum was below one. In a triangle $`3z_r\le\sum_i z_i<6`$. In a star $`2z_r\le z_2+z_3\le y_2+y_3+1<4`$. This bounds every entry strictly below two.

Every pair touching a reset entry now has sum below three. All untouched entries together satisfy

```math
\sum_{i\ne p,q}w_i\le\sum_i y_i-(y_p+y_q)+1<5-3+1=3.
```

The two resets remove $`x_p+y_q=y_p+y_q-a_p\ge2`$, so $`\sum_i w_i\le S+2-2<4`$. This restores all bounds. Iterate on the infinite schedule and multiply by $`k`$. Integrality turns the strict individual bound into $`2k-1`$. ∎

**Example.** In integer units take $`k=5`$, $`x=(4,6,6,3)`$ and $`a=b=(5,0,0,0)`$. Then $`y=(9,6,6,3)`$ is a star. The first three entries of $`y`$ sum to $`21<9k/2`$ and the tail is $`3>k/2`$, illustrating why the triangle estimate is restricted to that case. Resetting the centre immediately gives total $`20`$, too large. Resetting 2 then 1 gives $`(9,0,6,3)`$ and $`(5,0,6,3)`$. Reversing the order would leave the first load at $`10`$. The intermediate state may have a pair of sum $`15`$, so we require only the individual bound there.

## 4. Two units in every dimension

**Lemma 4 (proved).** Every schedule of budget two admits resets keeping all loads at most three, in any dimension.

**Proof.** Work on a finite prefix. For each coordinate list its positive additions in time order. Reserve a reset at every double (addition of two units). Each double uses the entire budget at that time.

In each run of singles between doubles, including the runs at either end, pair consecutive singles starting from the end. An odd run has its first single left over. For each pair choose one of its two times for a reset of that coordinate. We can choose globally distinct times. Indeed, form a multigraph on times with one edge per pair. Each time has degree at most two, and double times are isolated. Orient each path from one end to the other and each cycle cyclically, including cycles of two parallel edges. Reset at the head of each edge. Indegree is at most one.

Through the first selected time there are at most three singles, counting a possible initial unpaired one. From just after one selection through the next in that run there are at most three, one left in the earlier pair and at most two in the next. After the last selection at most one single remains, so even a following double gives at most three before its reset. Runs with no pair have at most one single. These bounds also cover the initial and final runs. The tree argument of Section 2 gives the infinite schedule. ∎

## 5. Rounding a schedule

**Lemma 5 (proved).** Fix $`d`$. Suppose all schedules of integer budget $`m\ge1`$ admit loads at most $`2m-1`$ with resets. Then for any positive integer $`k`$ all schedules of budget $`k`$ admit loads strictly below $`(2+1/m)k`$. In particular

```math
f_d(n)\ge\left\lceil\frac{mn}{3m+1}\right\rceil .
```

**Proof.** On a prefix of length $`T`$ let $`P_i(t)=(m/k)\sum_{u=1}^t a_i(u)`$. We first find integer additions of budget $`m`$ whose prefixes $`Q_i(t)`$ satisfy

```math
\lfloor P_i(t)\rfloor\le Q_i(t)\le\lceil P_i(t)\rceil
\qquad(0\le t\le T).
```

For each $`i`$ and each integer $`1\le j\le P_i(T)`$ create a job for the unit interval $`(j-1,j]`$. Connect it to the times $`t`$ where this interval overlaps $`(P_i(t-1),P_i(t)]`$ in positive length. The lengths sum to one per job and at most $`m`$ per time, by disjointness within each coordinate. For any set of jobs $`J`$ its neighbouring times $`U`$ therefore satisfy $`|J|\le m|U|`$.

Give each time $`m`$ identical slots. A matching covering the jobs exists by the following argument. If a maximum matching misses a job, start from that job and follow unmatched edges to slots and matched edges back to jobs. A reachable free slot would let us increase the matching by reversing a shortest such path. Otherwise every reachable slot is matched to a different reachable job, and the reachable jobs include the starting job as well. All their neighbouring slots are reachable (a matched job was reached via its own matched slot). There are then more reachable jobs than neighbouring slots, contradicting the inequality just proved. Thus every job gets a slot.

Use the number of jobs assigned to coordinate $`i`$ at time $`t`$ as the integer addition there. By time $`t`$ every job with $`j\le P_i(t)`$ must have been assigned, and any job assigned by then has $`j-1<P_i(t)`$. This proves both prefix bounds, even when a step crosses several integers.

Use the assumed resets for that rounded schedule, extending it by zeros if necessary. If the last reset of $`i`$ strictly before $`t`$ was at $`s`$ (possibly zero), both prefix errors have absolute value less than one. Thus

```math
P_i(t)-P_i(s)<Q_i(t)-Q_i(s)+2\le2m+1.
```

Multiplying by $`k/m`$ gives the strict bound, which passes to infinite schedules by Section 2. The integer loads are at most $`\lceil(2+1/m)k\rceil-1`$. Lemma 2 therefore defeats $`k`$ cops whenever $`n\ge(3+1/m)k`$. Every winning $`k`$ exceeds $`mn/(3m+1)`$, implying the stated ceiling bound. ∎

## 6. Completing the proof of Theorem 1

**Upper bound [1, pp. 5–6, 16, 21].** Use just two coordinates as row and column. A cop sees every word in its row or column. Any robber move changes at most one of these two coordinates. Put $`k=\lceil(n+1)/3\rceil`$ cops in distinct rows and distinct columns, holding all other coordinates fixed. If $`n\le2k`$, move $`n-k`$ cops within their columns to the previously unoccupied rows. An unseen robber had to start in one of these rows, so this wins.

Otherwise put $`h=n-2k`$, where $`0<h<k`$. Call a region clean if an unseen robber cannot be there at the time in question. Two observations drive the sweep.

1. If all rows of $`R`$ and all columns of $`C`$ are clean just after the cops move, $`R\times C`$ stays clean through the robber move. Entering from outside both sets would require changing two coordinates.
2. At the next cop turn, previously occupied rows and columns are still clean immediately after the cops move, since the robber had to avoid them after its own turn. Newly occupied rows and columns are clean too.

First move the cops within their columns to $`k`$ distinct fresh rows. The starting rows were clean at placement and the new rows are now occupied. This gives a clean rectangle of $`2k`$ rows and $`c=k`$ columns after the robber moves, containing all cops in distinct rows and columns.

From any such rectangle, send $`h`$ cops within their columns to the $`h`$ rows outside. The other $`k-h`$ cops move within their rows to distinct columns outside the rectangle, staying if these run out. All $`c`$ old columns are now clean, since their portion in the rectangle was clean and the cops just covered the outside rows. If all remaining columns were covered we win. Otherwise we have $`c+k-h`$ clean columns and $`k+h=n-k`$ clean rows (the previously occupied rows and the added rows). Their rectangle stays clean through the robber turn and contains all cops.

Now move all cops within their columns to the complementary $`k`$ rows, one per row. This cleans the entire $`c+k-h`$ columns again. The $`k`$ rows just vacated and the $`k`$ newly occupied rows are clean. After the robber moves we have restored the rectangle with $`2k`$ rows and $`c+3k-n`$ columns. Distinctness of occupied rows and columns holds at each step. The gain $`3k-n\ge1`$ ensures termination.

**Lower bounds.** Lemmas 2 and 3 give evasion for $`n\ge3k`$ in dimension four, and in dimension five for $`k=3`$. For $`d=4`$ and $`n\ge3`$, take $`k=\lfloor n/3\rfloor`$, giving $`f_4(n)\ge\lfloor n/3\rfloor+1=\lceil(n+1)/3\rceil`$. At $`n=2`$ the upper bound is one and at least one cop is necessary. Appending a zero counter to any three-coordinate schedule transfers the dimension-four lower bound to dimension three, since a reset there amounts to staying. This recovers [2, Theorem 1].

Lemma 4 defeats two cops for $`n\ge6`$ by Lemma 2. The upper bound is three for $`6\le n\le8`$ and four for $`9\le n\le11`$, giving both claimed families. Finally apply Lemma 5 with $`m=3`$ in dimension five and $`m=2`$ in dimensions at least six. This proves Theorem 1. ∎

**Limits (proved, following [2, Section 5]).** For fixed $`d`$, mapping a larger alphabet onto a smaller one while fixing its symbols takes a winning cop schedule to a winning one on the smaller alphabet. Cop moves stay legal, and any agreement with a robber using the smaller alphabet persists under the map. Thus $`f_d`$ is nondecreasing. With symbols in $`[m]\times[r]`$, where $`[m]=\{1,\ldots,m\}`$, make $`r`$ copies of each cop in a winning schedule on $`[m]`$. Copy $`s`$ keeps second component $`s`$ in every coordinate and follows the original first components. The robber's first components form a legal walk. At a projected agreement the copy matching the second component there sees the robber. Hence $`f_d(rm)\le r f_d(m)`$. For every fixed $`m\ge2`$,

```math
f_d(n)\le\lceil n/m\rceil f_d(m),\qquad
\limsup_{n\to\infty}\frac{f_d(n)}n\le\frac{f_d(m)}m.
```

The infimum over $`m\ge2`$ also bounds the liminf from below, proving existence and the infimum formula. We obtain

```math
\alpha_3=\alpha_4=\frac13,\qquad
\frac3{10}\le\alpha_5\le\frac13,\qquad
\frac27\le\alpha_d\le\frac13\quad(d\ge6).
```

For each $`d\ge3`$ the coefficient exceeds $`1/(d+1)`$, so the difference from $`n/(d+1)`$ grows linearly. This recovers both negative answers of [2].

## 7. Numerical checks and scope

**Computed.** Both programs use integer units, all nondecreasing good states $`x`$ up to coordinate permutation, and all labelled additions of total at most $`k`$, including zero. [rule.py](programs/rule.py) follows Lemma 3. [search.py](programs/search.py) tries every first reset until it finds a good successor or exhausts them. If none works immediately, for each $`b`$ it searches ordered resets, allowing repetition, with the intermediate individual bound and all final bounds. Staying adds no necessary option since an extra reset only decreases loads.

The singles columns count pairs $`(x,a)`$ completed in one step. The doubles columns count triples $`(x,a,b)`$ when the program uses a second step. The rule sometimes uses two steps where the search finds a single. Both checks succeeded throughout the ranges shown.

| Dimension | Budget | Rule singles | Rule doubles | Search singles | Search doubles |
|---:|---:|---:|---:|---:|---:|
| 4 | 1 | 20 | 0 | 20 | 0 |
| 4 | 2 | 329 | 15 | 329 | 15 |
| 4 | 3 | 2,584 | 210 | 2,584 | 210 |
| 4 | 4 | 12,714 | 1,820 | 12,714 | 1,820 |
| 4 | 5 | 48,305 | 9,954 | 48,306 | 9,828 |
| 4 | 6 | 149,315 | 43,050 | 149,317 | 42,630 |
| 4 | 7 | 403,404 | 170,280 | 403,412 | 167,640 |
| 4 | 8 | 969,101 | 544,005 | 969,117 | 536,085 |
| 5 | 3 | 5,594 | 336 | 5,594 | 336 |

Run `sh run_checks.sh` with Python 3 and `shasum`. It verifies [SHA256SUMS](SHA256SUMS), runs both programs sequentially and compares their output with [rule.txt](output/rule.txt) and [search.txt](output/search.txt). All reported computations are included. The proofs use no numerical checks.

**Review and limits of verification.** Google Gemini’s review GEM-037 marked all eight items correct. Its two comments concerned the different tail estimates in Section 3 and the passage to infinite schedules in Section 2. We have separated the estimates and supplied the tree argument before its first use. The revision was not reviewed again. The reviewer reported independent checks of the counts without reading the earlier programs, and did not read the full source PDF or [2]. For this version we consulted the game definitions, sweep, conjecture and closing question in [1] and the related results in [2]. We did not audit the remaining sections of [1], rerun the searches or Lean development of [2], reproduce the reviewer's game simulations, or make an exhaustive literature search. The release programs check only the counter rule and the existence of short reset sequences on the stated finite ranges. We have determined $`\alpha_4=1/3`$. For $`d\ge5`$ the intervals in Section 6 still have positive length.

## References

1. John Jones and William B. Kinnersley, *Limited-visibility Cops and Robbers on Hamming graphs*, [arXiv:2509.05196v1](https://arxiv.org/abs/2509.05196v1), 5 September 2025. [Game](https://arxiv.org/pdf/2509.05196#page=2), [Theorem 3.2](https://arxiv.org/pdf/2509.05196#page=5), [Conjecture 4.7](https://arxiv.org/pdf/2509.05196#page=21), [concluding question](https://arxiv.org/pdf/2509.05196#page=27).
2. AMR-2026-152, *Seeing the robber on three-dimensional Hamming graphs takes exactly ⌈(n+1)/3⌉ cops*, [version 1](../seeing-the-robber-hamming-graphs/paper.md), 26 December 2026.

## Changes

- 2026-12-27 (version 1). First version.
