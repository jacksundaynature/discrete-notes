# ANS-975 — Confirmation review of report 148, frozen v2

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-148](../papers/mostar-equality-cores-exponential/paper.md) and its programs; the line numbers refer to it. The first review, ANS-947, is not included. In this copy the request number in the title is replaced and every `\operatorname` is replaced by `\mathrm`. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `6b5659073a839165cf34ba5ef6d9151baf43efda6be4d9d41bbb1ee5a84db724`.

**CORRECT — PROVED.** The Remark on lines 72–93 proves
\[
\boxed{m>\frac{4^{c-3}}{c^4}\qquad(c\ge32).}
\]
Line 86 accounts for charges to tree edges while the child containing them still has cycles. The constants and the strict inequality are correct. **The withdrawal in ANS-947 stands.** Its opening claims \(m>4^{c-3}\) and minimum order \(\Theta(4^c)\) remain unproved by that argument.

**CORRECT — COMPUTED.** I reproduced both output files. The fewest-cycles control violates \(2^{h_e}b_e\le c\) on 2,997 of 3,000 cores. The same count persists when ties favor the larger branch, as in the normal run.

The SHA-256 of `SHA256SUMS` was `3f6cbbbdb39d2b2bc545494556e1d723517aa8ddb36adbed5d0fceb9839e3314`. All six listed files passed verification. Line references below use this version.

## 1. Remark, lines 72–93 — PROVED

### Lines 72–80 — CORRECT

At a vertex split with branch sizes \(x,y\), the contribution to \(\Pi\) is \(\min(x,y)\), at most the size \(U\) of whichever branch is nonpreferred. This uses coefficient **one**. At a cycle split, the argument on line 45 uses only that at least one of the two open arcs misses the preferred attachment. This remains true if the preferred attachment is at the antipode. For an empty family of children take \(U=0\).

Thus the sharpened form of Lemma 1 is
\[
P\le \sum_{C\ne C^*}k_C+2k^*+F+
\sum_{\rm vertex}U+2\sum_{\rm cycle}U.
\]
Inserting this into (1) and using lines 51–53 gives (3). In particular, subtracting \(F\) costs \(I_B\) per edge, subtracting \(k_C\) costs \(1/2\) per ordinary cycle edge, and subtracting \(2k^*\) costs one per special cycle edge. The resulting coefficients are exactly those on lines 59 and 80.

### Lines 82–84 — CORRECT

For a fixed edge with \(b_e>0\), list the nonpreferred children containing it in order from the root. Write \(d_j\) for their cycle counts and \(d_0=c\). At the \(j\)-th such split, its children together contain at most \(d_{j-1}\) cycles. The preferred sibling contains at least \(d_j\), so \(2d_j\le d_{j-1}\). Since \(b_e\le d_{h_e}\), this gives \(2^{h_e}b_e\le c\), including \(h_e=0\).

For \(h_e\ge1\), \(q_e\ge c/2\). At \(c=32\), \(2\log_2 c+1/2=10.5\le12=3c/8\). For \(c\ge32\), the derivative \(2/(c\ln2)\) is less than \(3/8\). Consequently
\[
2h_e+\tfrac12\le\tfrac34q_e.
\]
A cycle edge retains at least \(q_e/4\), and a bridge retains at least \(q_e/4-1/2\ge0\).

For \(h_e=0\), \(I_B=1\) implies \(q_e\ge1\), so every bridge has nonnegative coefficient. An ordinary cycle with \(q_e=0\) has \(I_B=0\). For \(q_e\ge1\), \(q_e-1/2\ge q_e/4\), and the special cycle has coefficient \(q_e\). Each cycle therefore retains at least \(2k_Cq_C/4\ge q_C\). In ancestor-first order, the preceding \(i-1\) cycles lie outside the \(i\)-th cycle’s part. The total retained is at least \(c(c-1)/2\).

### Line 86 — CORRECT

The maximal cycle-free branches partition \(Z\) by edges. On the route to \(e\in T_i\), the child containing \(e\) can pass from positive cycle count to zero only once. This gives the three charges in the text.

1. **Above \(T_i\).** Count only nonpreferred choices for which the containing child still has positive cycle count. If there are \(s\) of them, their nested counts satisfy \(1\le d_s\le c/2^s\) when \(s>0\). Hence \(s\le\log_2 c\). Each costs at most two, even for an edge deep inside a tree hanging from that child. The terminal value used here is \(d_s\ge1\), since \(b_e=0\) would give no bound on \(s\).
2. **At the start of \(T_i\).** Its initial bridge belongs to the first cycle-free child on this route. The split costs at most two per edge. A cycle split with only one child costs zero. Maximality rules out a preceding unary bridge with a cycle-free continuation, since that bridge would itself be part of \(T_i\).
3. **Inside \(T_i\).** All splits are binary vertex splits. The rule prefers a larger branch by edge count, so the cost is \(\min(a,b)\) once. For \(0<a\le b\), put \(p=a/(a+b)\). Concavity of binary entropy on \([0,1/2]\) gives \(H_2(p)\ge2p\) by the chord between its endpoints. Thus, with \(f(x)=x\log_2(x)/2\) and \(f(0)=0\),
   \[
   a+f(a)+f(b)\le f(a+b).
   \]
   The incoming bridge increases the branch size to \(1+a+b\), and \(f\) is increasing on integers \(\ge1\). Unary extensions add no charge, and a single bridge costs zero. This proves the induction including the initial bridge.

Summing gives
\[
\mathrm{charge}(Z)
\le (2\log_2 c+2)z+\tfrac12\sum_i z_i\log_2 z_i
\le (2\log_2 c+2+\tfrac12\log_2 m)z.
\]
The sum is empty for \(z=0\). In particular, (i) pays for the repeated charges missed by the withdrawn argument in ANS-947.

### Lines 88–93 — CORRECT

Each edge in \(Z\) starts with at least \(c-1\). Deducting the preceding charges and adding the contribution from positive-cycle blocks gives
\[
\frac{\beta_\epsilon}{2}\ge
\frac{c(c-2)}4+
\left(c-3-2\log_2c-\tfrac12\log_2m\right)z.
\]
The first term is strictly positive. If \(\beta_\epsilon=0\), then \(z>0\) and the coefficient of \(z\) is strictly negative. Hence
\[
\log_2m>2c-6-4\log_2c,
\qquad m>\frac{4^{c-3}}{c^4}.
\]
Since \(n\ge3m/4\), the lower bound on order is \(3\cdot4^c/(256c^4)\) with strict inequality. Theorem 4.4 supplies the \(O(4^c)\) upper bound. This proves the polynomial-factor statement on line 92.

## 2. Changed text

| `paper.md` | Verdict | Check |
|---|---|---|
| 5 | **CORRECT — documentary**, with a status update due after this review | ANS-868 lines 284–286 and 356 retain \(m>2^{c/16-9/8}\) for \(c\ge6\) and mark the opening exponent unverified. ANS-947 lines 280–294 and 343 withdraw the constant-factor claim and retain the bound printed here. “The corrected text has not been reviewed again” described the freeze. After this round, replace it with “A further AI review confirmed the revised remark and checked the changed text and programs.” |
| 9 | **CORRECT — PROVED** | Theorem 4.4 and Question 5.2 have the stated scope. The unrestricted examples of Theorem 4.2 exist for odd \(c\ge3\), enough for the degree comparison. Their root degree also exceeds two. The new lower bound follows from lines 72–90. |
| 19 | **CORRECT — PROVED** | Under the equality hypothesis the cycles are even, so \(m\ge4c\) covers \(c=1,2\). The ratio \(2^{7c/32-3/2}/(4c)\) increases from \(c=7\) onward since \(2^{7/32}>8/7\). At \(40,41\) the bounds are about \(152.22,177.14\), against \(160,164\). For \(1\le c\le6\) the exponential bound is below one. The polynomial gap follows from line 92. |
| 100 | **CORRECT — PROVED and COMPUTED** | Theorem 4.2 using Lemma 4.1 is the correct citation. For odd \(c\ge3\), the bouquet has \(a=(9c-23)/2\) leaves and path length \(\ell=(7c-19)/2\), hence \(m=4c+a+\ell=12c-21\). The control values agree with the rerun below. |
| 101 | **CORRECT — COMPUTED** | Both reported counts and the stated range reproduce. The control violates the positive-cycle halving bound for the stated reason. Details follow below. |
| 107 | **CORRECT — documentary** | ANS-947 lines 332–336 report zero citations on the OpenAlex source record, a rate limit on the separate citing-works query, and eight identifier hits comprising two feed mirrors and six unrelated numerical matches. The attribution and partial-coverage qualification are accurate. I checked the search record against the earlier review. I did not repeat the searches. |

I checked the source statements against the supplied copy of Kat, [*Reversing the Mostar line-graph inequality with long pendant paths*, pp. 10–13](https://arxiv.org/pdf/2610.00829v1#page=10).

## 3. Programs and controls

### `code/strong.py` — CORRECT by inspection

- **Lines 6–36.** The normal rule maximizes the pair (cycles, edges). The control minimizes it. Lines 20 and 32 increment the counter only on passage into a nonpreferred child of positive cycle count. Lines 26–34 record cycle edges before choosing among the hanging branches and include each initial bridge exactly once. For \(b_e>0\) this is the full \(h_e\). For \(b_e=0\) it counts exactly line 86(i). The halving tests restrict to \(b_e>0\).
- **Lines 38–74.** A cycle occupies an empty vertex, ordinary slots exclude the entry and antipode, and each remaining branching vertex has at most two successor bridges. The single added antipodal bridge makes exactly one special cycle, including when its further tail has length zero.
- **Lines 76–94.** Line 88 implements line 89 of the paper. Line 89 uses the lesser of the two intercepts, testing both parities with tolerance \(10^{-9}\). Lines 90–91 count cores with at least one violating edge. The control tests the halving inequality alone.

### `code/out_strong.txt` lines 1–2 and `paper.md` line 101 — CORRECT, COMPUTED

The seeded rerun matched the output byte for byte. I also reused `grow` with seed 5 and independently flattened each core into blocks, accumulated descendant counts from the leaves, and propagated the nonpreferred choices from the root. The full edge multiplicities of \((b_e,h_e)\) agreed with `walk` under both rules.

| Check | Result |
|---|---:|
| Cores, \(32\le c\le80,\ m\le865\) | 3,000 |
| Edges examined across the sample | 1,628,055 |
| Edges with \(b_e=0\) | 463,981 |
| Cores with a tree edge charged under line 86(i) | 3,000 |
| Cores with an internal tree split | 2,347 |
| Failures of line 89 using the supplied intercept evaluator | 0 |
| Halving failures with maximum cycles | 0 |
| Halving failures with minimum cycles, smaller edge count on ties | 2,997 |
| Halving failures with minimum cycles, larger edge count on ties | 2,997 |

The first generated core has \(c=71,\ m=671\). Under the control an edge has \(b_e=3,\ h_e=9\), giving \(2^9\cdot3=1536>71\). More generally, if every charged child had at most half the available cycles, nesting would force the bound. A violation therefore requires a charged child containing strictly more than half. Choosing a minimum-cycle sibling permits precisely that event. The tie check isolates the change in cycle preference.

### `code/run.py` lines 20–49 and `paper.md` line 100 — CORRECT, COMPUTED

The rerun reproduced `code/out_run.txt`. Among 60,000 cores with \(c\le80,\ m\le1290\), the smallest-child control broke Lemma 2 on 28,848. The depth control gave direct difference \(2\), full formula \(2\), and depth-deleted formula \(12\). For \(c=3,5,7\), the bouquets had \(m=15,39,63\) and direct differences \((0,0)\) at \(t=m,m+1\). The preliminary 1,500 distance comparisons at both lengths also passed for \(c\le6,\ m\le90\).

**Final verdict — CORRECT.** The revised proof accounts for all three kinds of tree-edge charges. The confirmed lower bound is \(m>4^{c-3}/c^4\) for \(c\ge32\), with a polynomial factor left between the lower and upper bounds.
