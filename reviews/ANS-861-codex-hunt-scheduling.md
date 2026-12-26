# ANS-861 (excerpt): bin packing with a per-bin maximum delay

> *Editorial note (2026-12-26; added on publication, not part of the report).* This is an excerpt from a research report by OpenAI Codex, not a review. Only its Section 4 is reproduced, without changes; it is the source of [AMR-2026-133](../papers/bin-packing-per-bin-delay/paper.md). The method of Section 4.2 is an abandoned attempt, as the end of that section says; Section 4.2a replaces it. The omitted sections contain other candidate questions, the search for earlier work and a description of tests. SHA-256 of the complete report: `c23d6542502e8dc42ac71bf795c1567f4197326c65352fc46c7d679d46e5ab9f`.

## 4. PROVED — an absolute approximation arbitrarily close to \(3/2\)

### Theorem

For every fixed integer \(t\ge2\), there is a deterministic polynomial-time algorithm for the full offline problem with absolute approximation ratio at most

\[
\boxed{\displaystyle
R_t=\left(1+\frac1t\right)^2
     \left(\frac32+\frac1t\right).}
\]

In particular \(R_{10}=1.936<2\), and for every fixed \(\varepsilon>0\) one may choose \(t\) so that \(R_t\le3/2+\varepsilon\).

### Model

For any nonempty item set \(U\), write

\[
d(U)=\max_{i\in U}a_i-\min_{i\in U}a_i.
\]

A feasible bin has total size at most 1. Its cheapest service time is its last arrival, giving cost \(1+d(U)\). Thus any proposed partition can be evaluated exactly and realized by serving each bin at its last arrival. We return cost zero on the empty input. [Lu–Ren–Liu, §§2–3](https://arxiv.org/pdf/2609.29589v2#page=4)

Sort by arrival time, breaking ties by item identity. We will compute a cost for every consecutive nonempty block of span at most \(t\), then use a shortest-path dynamic program to choose the cuts.

### 4.1. Two ways to pack a block with few bins

Let \(U\) be a block of span \(D\). Consider a feasible reference packing into \(b\) bins with sum of spans \(s\). Its cost is \(b+s\). For now suppose \(D\le s\). Section 4.3 explains how to obtain this condition without knowing the reference packing.

**First method.** Run Next-Fit in chronological order, closing the current bin whenever the next item will not fit. If it produces \(m\) bins, each consecutive pair has combined load greater than 1. Pairing bins \(1,2\), then \(3,4\), and so on gives \(m\le2b-1\), since the total volume is at most \(b\). The bins are consecutive in time, so their spans sum to at most \(D\). This gives

\[
C_{\rm NF}\le 2b-1+D.
\tag{1}
\]

**Second method.** For any fixed upper limit \(K\) on \(b\), we can in polynomial time obtain

\[
C_{\rm round}\le b+s+1+D \qquad (2\le b\le K).
\tag{2}
\]

For \(b=1\), test whether all of \(U\) fits in one bin and use it if possible.

To prove (2), try each \(b=2,\ldots,K\). Guess \(b\) closed intervals by enumerating endpoints from arrival times in \(U\). The correct guess includes the earliest and latest arrivals of each reference bin. Label the bins and allow repeated intervals.

Call an item large if its size exceeds \(1/b\). There are fewer than \(b^2\) large items in any feasible \(b\)-bin packing. Skip this guess of \(b\) if there are too many. Enumerate all assignments of the large items to eligible bins, where eligibility means containment of the arrival time in the guessed interval. Discard assignments that exceed capacity. One choice agrees with the reference packing.

For that choice, allow the other items to be divided temporarily. Process them in chronological order, sending their volume to eligible bins with free capacity in order of earliest right endpoint. Use a fixed tie order. Exhaust each chosen bin or finish the item before continuing.

This procedure succeeds whenever a feasible fractional allocation exists. To see this, maintain a feasible completion agreeing with all volume allocated so far. Suppose the greedy choice is bin \(j\), while some volume of the present item at time \(a\) goes to another eligible bin \(k\) in the completion. If \(j\) has slack, move that volume into the slack up to the desired amount. Otherwise exchange it with volume in \(j\) assigned to a still unprocessed item at time \(a'\ge a\). Writing the endpoints as \(\ell_i,r_i\), we have

\[
\ell_k\le a\le a'\le r_j\le r_k.
\]

The exchanged volume is eligible for \(k\). Repeating the exchange realizes the greedy choice. The reference packing provides the initial feasible completion.

Remove every item whose volume went to multiple bins. Each such item exhausted at least one bin before its final piece. Different split items exhaust different bins, and the last split leaves at least one further bin receiving positive volume after that exhaustion. Thus at most \(b-1\) items were split. Their total size is at most \((b-1)/b<1\). Put them together in one extra bin.

The other bins remain feasible and have spans bounded by their guessed interval lengths. Empty bins can be discarded. The extra bin costs at most \(1+D\), proving (2).

**Combining the methods.** With \(2\le b\le K\) and \(D\le s\), take the cheaper result. The minimum of two upper bounds is at most their average, so

\[
\begin{aligned}
C(U)
&\le\frac{(2b-1+D)+(b+s+1+D)}2\\
&=\frac32b+\frac12s+D\\
&\le\frac32(b+s).
\end{aligned}
\tag{3}
\]

The exact one-bin test gives the same guarantee for \(b=1\). The cancellation of the two constants in (3) is what makes the guarantee absolute.

### 4.2. A method for blocks with many bins

For any block of span at most \(t\), divide time into half-open cells of width \(1/t\), starting at the earliest arrival of the block. There are at most \(t^2+1\) occupied cells, including a possible right-endpoint cell.

Within each cell use ordinary MM, taking largest items while they fit and then smallest items until the bin closes. We use the bound

\[
\mathrm{MM}(J)\le \frac32\mathrm{BP}(J)+1,
\tag{4}
\]

where \(\mathrm{BP}\) minimizes the ordinary number of bins. This is Theorem 1 of Fujiwara, Atsumi and Yamamoto. [Proof in the source](https://arxiv.org/pdf/2508.18718v3#page=7)

For completeness, if the last bin contains an item of size at most \(1/3\), every preceding bin has load greater than \(2/3\), since such an item was available when that bin closed. Otherwise a head item larger than \(1/3\) remains throughout all earlier bins. Each earlier bin therefore starts with an item larger than \(1/2\) or takes two items in \((1/3,1/2]\), allowing at most one exceptional transition at the end. More precisely, if only one head item in \((1/3,1/2]\) remained and the next head were at most \(1/3\), the last bin could contain only items of size at most \(1/3\), contrary to this case. Give weight 1 to items larger than \(1/2\), \(1/2\) to those in \((1/3,1/2]\), and zero to the rest. Each bin except possibly the last has weight at least 1 and every feasible bin has weight at most \(3/2\). This proves (4).

Restrict each reference bin to the cells it meets. A reference bin of span \(d\) meets at most \(2+td\) cells, which alone would be too expensive. Instead, for this method compare the cell optima with the **whole block’s volume and large-item counts** by applying (4) to the packing induced by the reference bins only when they stay inside a cell.

There is a simpler way to avoid the fragmentation loss altogether. **Use a shifted fine grid** and charge the expected number of fragments. A uniform offset modulo \(1/t\) gives at most \(b+ts\) fragments in expectation. This estimate also becomes too large for \(s\) comparable to \(b\). We therefore need a different large-block method, given next.

### 4.2a. Large blocks by grouping sizes within time cells

Use the same \(t^2+1\) cells. This time allow bins to use several cells. Round only the description of the time interval of a bin. Keep the actual sizes for feasibility.

Set \(M=t^2+1\), let \(\delta=1/(4tM)\), and let \(h=\lceil1/\delta\rceil\). Call items of size greater than \(\delta\) large. In each cell with \(N_c>0\) large items, sort them by nonincreasing size and form successive groups of \(g_c=\lceil\delta^2 N_c\rceil\) items, with a possibly shorter final group. Set the first group aside. Round each item in every later group up to the largest size in its group.

There are at most \(\lceil1/\delta^2\rceil\) groups per cell. Each rounded group can replace distinct items of the preceding group in the reference packing, because the preceding group has enough items and each of them is at least as large as the rounded size. These replacements are within the same cell. Delete unused original large items while retaining the original small items. Enlarge the endpoints of each reference interval to the outer boundaries of its first and last cells. The total enlarged cost is at most \(b+s+2b/t\).

We can find a packing of the retained rounded items and fractional small items with enlarged cost at most this amount in polynomial time. A bin type specifies its first and last cell, together with counts of rounded large items of each cell and group. The counts sum to at most \(h\) and the total rounded size is at most 1. Include types having no large items. There are constantly many types for fixed \(t\). Enumerate their multiplicities from 0 to \(n\), retaining vectors using at most \(n\) bins and exactly covering the rounded large items. For each vector route the small items fractionally as in §4.1, now using cell eligibility and the specified residual capacities. The replacement argument supplies a feasible vector. Choose a feasible one of minimum enlarged cost.

If its bin count is \(b'\), then \(b'\le b+s+2b/t\). Remove its split small items. Their total volume is at most \(\delta b'\). Pack them by Next-Fit separately within each cell. Every closed bin except the last in each cell has load greater than \(1-\delta\), so this costs at most

\[
(1+1/t)\left(\frac{\delta b'}{1-\delta}+M\right).
\]

Pack the set-aside large items singly. There are at most \(\delta^2\sum_c N_c+M\le\delta b+M\) of them. Replacing rounded items with the actual ones can only reduce loads. We obtain

\[
 C_{\rm group}\le
 (1+2/t)(b+s)\left(1+\frac{(1+1/t)\delta}{1-\delta}\right)
 +\delta b+(2+1/t)M .
\tag{5}
\]

For \(t\ge10\), \(\delta\le1/(40\cdot101)\), and

\[
 (1+2/t)\left(1+\frac{(1+1/t)\delta}{1-\delta}\right)+\delta
 \le 1.2(1+1.1/4039)+1/4040 <1.201 .
\]

Choose \(K=10M\). When \(b>K\), the additive term in (5) is at most \(0.21b\), giving \(C_{\rm group}<1.411(b+s)\). In particular this is at most \(3(b+s)/2\). This method works for any span at most \(t\), regardless of connectivity.

### 4.3. Consecutive blocks and the global approximation

Use \(t\ge10\). For every consecutive block of span at most \(t\), compute the cheapest feasible result from §4.1 and §4.2a, accepting any successful guesses. For the empty prefix put \(F(0)=0\). For \(j\ge1\) put

\[
 F(j)=\min_{\substack{1\le i\le j\\a_j-a_i\le t}}
 \bigl(F(i-1)+C(\{i,\ldots,j\})\bigr).
\]

Store minimizing cuts to recover the packing.

Consider an optimum and a grid of width \(t\) with a uniformly random offset modulo \(t\). Split its bins at grid boundaries. For a bin of span \(d\), the expected number of boundaries in its hull is \(d/t\). The number of additional nonempty bins is at most the number of such boundaries, and the fragment spans sum to at most \(d\). Consequently some offset produces total cost at most

\[
 \mathrm{OPT}+\frac1t\sum_{B\in\mathrm{OPT}}d(B)
 \le (1+1/t)\mathrm{OPT}.
\tag{6}
\]

Within each grid cell take the connected components of the union of the closed time intervals of its nonempty fragments. Every component contains a consecutive block of arrivals. Ties stay together because intersecting closed intervals belong to the same component. Every fragment belongs to a single component. The component span \(D\) is the length of the union of its intervals, hence \(D\le s\), where \(s\) is the sum of their lengths.

Each component is a block available to the dynamic program. If it has at most \(K\) reference bins, (3) or the one-bin test gives a factor at most \(3/2\). For more than \(K\) bins, (5) gives the same guarantee. Sum over the components and apply (6). This proves the stronger bound

\[
 \boxed{\displaystyle F(n)\le\frac32(1+1/t)\,\mathrm{OPT}
 \qquad(t\ge10).}
\]

In particular \(t=10\) gives **1.65**. For any fixed \(\varepsilon>0\), take \(t\ge\max\{10,\lceil3/(2\varepsilon)\rceil\}\).

The proof uses the grid only to exhibit a partition for comparison. The algorithm searches all consecutive cuts, eliminating random offsets from its implementation.

### 4.4. Running time and scope of verification

For fixed \(t\), \(K\), \(M\), \(h\) and the number of bin types are constants. The small-block procedure enumerates at most \(n^{2K}\) endpoint choices for each \(b\) and at most \(K^{K^2}\) large-item placements per choice. The grouped procedure enumerates at most \((n+1)^P\) vectors for a constant number \(P\) of types. Each feasibility test uses rational sums, comparisons and subtractions with polynomial bit lengths. There are \(O(n^2)\) candidate blocks. This proves polynomial running time for each fixed accuracy, with a large exponent.

**Verification limitation.** I identified a fragmentation error in the fine-cell MM argument while writing up the proof. The grouped construction in §4.2a repairs that error analytically. The completed programs test the small-block method, the cuts, fractional rounding and ordinary MM. I did not run an exhaustive implementation of the replacement grouping and bin-type enumeration. The numerical results above therefore apply to the stated small cases and subroutines. The uniform guarantee rests on the argument in §§4.1, 4.2a and 4.3. The displayed \(R_t\) bound follows for \(t\ge10\). For \(2\le t<10\), the paper’s factor-2 algorithm suffices whenever \(R_t\ge2\), which holds throughout that range.
