# ANS-729: Confirmation Review

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about an earlier version of the text of [AMR-2026-090](../papers/nash-welfare-efx-bounded-values/paper.md), which is not published; the line numbers and the SHA-256 in the report refer to it. Afterwards Remark 4, the sentence on Theorem 2 in Remark 2 and the section on the literature (with one new reference) were changed as the report asks, and the proof of the bound in Theorem 2 was replaced by the one of this report. For that reason one step of the proof of Theorem 1 (the case x ≤ q) is now written out in Section 4 instead of referring to Section 3; the argument is the same. The status box and the section on provenance were updated. These changes were not reviewed again. The programs of the reviewer are not included. In this copy the request number in the title is replaced, and the name of an internal folder in Section 6 is left out. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `912d001c7120e27b0b1fd519bc7efe83c13cd5748b10ead1bbf557f04fe0ee1e`.

**Verdict: Theorem 2 is PROVED. Remarks 2–3 are PROVED, and Remark 4 is ADEQUATE with a wording clarification. The literature section NEEDS FIX in its attribution and discussion of the search-engine result. No mathematical counterexample was found.**

Review completed on **2026-12-26 at 10:14 JST**. All line references below refer to the frozen `paper.md`. Its SHA-256 is `4f81b1617680b4152ac3b278c43c6c73ee46e5df11e37e7407e9773f43c1f3bc`. Both supplied manifests matched: 9/9 outer entries and 6/6 inner entries.

| Item | Location | Assessment |
|---|---|---|
| Theorem 2: lower guarantee | Lines 29, 69–75 | **PROVED** |
| Theorem 2: sharpness | Lines 77–84 | **PROVED**; the construction is already present in [LZ] |
| Remark 2: integer tie-breaking obstruction | Line 129 | **PROVED** |
| Remark 2: real tie-breaking obstruction | Line 129 | **PROVED**, with the limiting quantifier made explicit below |
| Remark 3: fewer goods than agents | Line 130 | **PROVED** under the standing positivity assumption and the stated lexicographic convention |
| Remark 4: zero values | Line 131 | **ADEQUATE**; clarify that the impossibility concerns a uniform guarantee over a class of instances |
| Literature: [ABFHV] and [LZ] | Line 145 | **ADEQUATE in substance**; add the shared-pair qualification and acknowledge the older \(K=3\) example |
| Literature: unidentified coefficient | Line 147 | **NEEDS FIX**; a traceable source was found |
| Novelty | Lines 145–147 | **Unsettled**; no prior matching lower guarantee was identified in this review |

**1. Theorem 2 — PROVED**

Here is a complete verification that also gives a slightly stronger, bundle-specific bound.

Fix distinct agents \(i,j\). Bundles containing at most one good impose no nontrivial EFX condition. Otherwise write
\[
x=v_i(A_i),\qquad y=v_j(A_j),\qquad
a_g=v_i(g),\qquad b_g=v_j(g),
\]
and put
\[
s=\min_{g\in A_j}a_g,\qquad
D=\max_{g\in A_j}a_g,\qquad
t=\sum_{g\in A_j}a_g-s.
\]
The quantity \(t\) is the largest value remaining after one deletion.

All utilities are positive at an MNW allocation under the paper’s assumptions. Transferring \(g\) from \(j\) to \(i\) therefore gives
\[
xy\ge (x+a_g)(y-b_g),
\qquad
\frac{a_g}{x+a_g}\le \frac{b_g}{y}.
\]
Summing yields
\[
\sum_{g\in A_j}\frac{a_g}{x+a_g}\le1.
\]
Taking two distinct goods attaining \(s,D\), choosing any two if all values coincide, gives
\[
sD\le x^2.
\]
Keeping one minimum-value term and replacing the other denominators by \(x+D\) gives
\[
\frac{s}{x+s}+\frac{t}{x+D}\le1,
\qquad
\frac tx\le\frac{x+D}{x+s}.
\]
Because \(D\ge s>0\), the last expression is nonincreasing in \(x\). Consequently,
\[
\frac tx
\le
\frac{\sqrt{sD}+D}{\sqrt{sD}+s}
=\sqrt{\frac Ds}
\le\sqrt K.
\]
Thus \(x\ge t/\sqrt K\), proving every required deletion inequality. This also verifies the paper’s case-split proof at lines 69–75, including \(K=1\).

For sharpness, independently enumerating the eight allocations of the displayed three-good instance gives the products
\[
0,\quad F=b(b+d),\quad G=d(b+1),\quad H=d+1,
\]
where each nonzero expression occurs twice. Under \(1\le b\le d\) and \(b^2\ge d\),
\[
F-G=b^2-d\ge0,\qquad
F-H=(b^2-1)+d(b-1)\ge0.
\]
Hence the specified allocation is MNW and has EFX ratio \(b/d\). Taking \(b=\sqrt K,d=K\) proves exact sharpness for every real \(K\ge1\).

**2. Remark 2 — PROVED**

The line

> “If \(b^2>d\) and \(b>1\) … only the two allocations with product \(F\) are MNW”

is correct: both differences above are then strictly positive. Those two allocations are
\[
(\{g_1\},\{g_2,g_3\}),\qquad
(\{g_1,g_2\},\{g_3\}),
\]
and each has EFX ratio exactly \(b/d\).

For integer \(K>q(q+1)\), the choice \(b=q+1,d=K\) satisfies the strict hypotheses because \(K<(q+1)^2\). Thus every MNW allocation of that instance attains only \(\beta_K\).

For real \(K>1\), the precise assertion is: **for every \(\alpha>1/\sqrt K\), there is an admissible instance in which every MNW allocation fails \(\alpha\)-EFX.** Choose
\[
\sqrt K<b<\min\{K,\alpha K\},\qquad d=K.
\]
This interval is nonempty. Both MNW allocations then have ratio \(b/K<\alpha\). The perturbation need not attain \(1/\sqrt K\) exactly to prove optimality against tie-breaking.

In the remaining integer regime, the displayed sharpness instance also has EFX maximizers among its \(G\)-allocations. It therefore does not establish a tie-breaking obstruction there. The remark correctly leaves that question unresolved.

**3. Remark 3 — PROVED**

With strictly positive item values and \(m<n\), the maximum possible number of agents receiving positive utility is \(m\), attained by giving the goods to distinct agents. Any allocation attaining that number must give at most one good to each agent. Every deletion from another agent’s nonempty bundle therefore leaves the empty set.

The stated convention is essential: maximizing the ordinary product alone would make every allocation optimal when \(m<n\).

**4. Remark 4 — ADEQUATE; clarify the quantifiers**

The cited impossibility family is correctly described. [ABFHV, Section 5] contains a two-agent, three-good instance with a unique MNW allocation whose EFX ratio tends to zero. The violated deletion removes a positively valued good, so the distinction between EFX and EFX\(_0\) does not invalidate the citation. [ABFHV, Section 5](https://arxiv.org/pdf/2001.09838#page=18)

Suggested replacement for line 131:

> Allowing zero alongside positive item values removes the finite max/min-ratio hypothesis. Over unrestricted nonnegative additive valuations, MNW admits no uniform positive EFX guarantee, as shown by the family in [ABFHV, Section 5].

This avoids suggesting that every instance containing a zero has poor fairness. Unbounded ratios can also occur with strictly positive values.

**5. Literature — attribution confirmed, with two additions**

For [ABFHV], specify **two common values shared by all agents**, rather than merely “at most two values.” Its Theorem 3.2 uses a common pair \(\{a,b\}\). The interval result cited in the next sentence is Theorem 4.4 and concerns an algorithm that produces EFX allocations; it does not assert that MNW is EFX throughout those intervals. [ABFHV, Theorems 3.2 and 4.4](https://arxiv.org/pdf/2001.09838)

There is also an older nonsquare sharpness example worth acknowledging. The three-value example following [ABFHV, Theorem 3.2], with \(\varepsilon=1/2\) and all values multiplied by \(2\), becomes
\[
\begin{pmatrix}1&2&3\\2&1&3\end{pmatrix}.
\]
Permuting its columns gives the draft’s \((b,d)=(2,3)\) example. Its two MNW allocations both have ratio \(2/3\). Thus the **\(K=3\) upper example** is already present there, although this does not supply the general integer lower guarantee. [ABFHV, Section 3.1](https://arxiv.org/pdf/2001.09838#page=10)

The [LZ] attribution is correct. Theorem 3.5 states the tight \(2/3\)-EFX guarantee for personalized bi-valued instances. In Example 5.2, multiply Table 7 by \(k\), exchange the agents, and order the old goods as \((g_3,g_1,g_2)\). This gives exactly the draft’s matrix with \(b=k,d=k^2\), and maps the exhibited allocation to the draft’s sharp allocation. The construction underlying real sharpness and square-integer sharpness is therefore already known. [LZ, Theorem 3.5 and Example 5.2](https://arxiv.org/html/2610.00122)

**Line 147 NEEDS FIX.** The coefficient \(1/(k(k-1))\) is traceable to budget-constrained fair division. An institutional talk abstract explicitly states that coefficient for values in \([1,k]\) in the budget-feasible setting. [City University talk abstract](https://www.cs.cityu.edu.hk/~gtsc/key-and-t.html) A corresponding publication is Dai et al., *Maximum Nash Social Welfare Under Budget-Feasible EFX*, IEEE Transactions on Network Science and Engineering 11(2), 1810–1820 (2024), DOI 10.1109/TNSE.2023.3332104. [Bibliographic record](https://dblp.uni-trier.de/rec/journals/tnse/DaiGLLNXZ24.html)

Replace the unidentified-search-summary discussion with this attribution, while distinguishing the budget-feasible model. The journal’s full text was unavailable through the browsing tool, so I have not verified that theorem’s complete parameter range or proof. This finding establishes the source of the expression, not a prior proof of Theorem 2.

**6. Numerical counterexample search**

A fresh program, `check_new.py`, enumerates allocations directly from the valuation tables and tests every MNW maximizer and every deletion. Neither supplied verification program was used. The manuscript was visible during this confirmation review; this was not a blind proof review.

The program checks the stronger agent-specific inequality
\[
v_i(A_i)^2\max_gv_i(g)
\;\ge\;
v_i(A_j\setminus\{h\})^2\min_gv_i(g).
\]

| Exhaustive search | Profiles | MNW allocations tested | Violations |
|---|---:|---:|---:|
| Two agents, three goods; values \(\{4,5,6,8,12,16\}\) | 46,656 | 54,432 | 0 |
| Two agents, four goods; values \(\{2,3,5,8\}\) | 65,536 | 79,656 | 0 |
| Three agents, four goods; values \(\{2,5\}\) | 4,096 | 20,556 | 0 |

The first grid, divided by \(4\), is the rational grid \(\{1,5/4,3/2,2,3,4\}\); this scaling preserves both MNW and EFX.

Additional exact checks found no discrepancy:

- 151 rational sharpness parameter cases;
- 450 strict perturbations for real tie-breaking;
- every integer \(K=3,\ldots,2000\) for the tie discussion;
- 1,000 pseudorandom profiles, seed 729, with \(n=2,\ldots,4\), \(m=n,\ldots,n+2\), and values \(1,\ldots,1000\);
- all 4,160 binary-grid profiles for \((n,m)=(3,2),(4,3)\) under the lexicographic convention;
- the cited zero-value family and positive perturbations for \(w=2,\ldots,40\).

The program exited successfully and reported peak resident memory of **13,385,728 bytes**. Computation used one process at a time and no `nice`.

**7. Novelty assessment and search limits**

The literature search concluded on **2026-12-26 at 10:14 JST**. Queries included `"maximum Nash welfare" "EFX" "bounded" ratio`, `"Nash welfare" "EFX" "value ratio"`, square-root variants, the budget-feasible paper title, and targeted indexed searches of arXiv, OEIS, `the-omega-institute/trureturing`, and Left to Solve repository/pull-request pages.

An AFTD hit contained the same floor/ceiling expression, but concerned an **online single-high competitive-ratio problem**, not a guarantee for MNW allocations. It does not establish priority for this result. [AFTD declaration](https://rainwangphy.github.io/aftd-platform/d/op826_online_single_high_efx_upper_bound_two/)

No matching prior proof of the general \(1/\sqrt K\) lower guarantee or the general integer lower guarantee was identified. This was a targeted search, not an exhaustive repository or publication audit. **Retain “Novelty is not claimed.”**

Some direct AFTD pages, the budget-paper publisher page, and one PDF screenshot request were unavailable. Indexed material and the accessible arXiv PDF text, including [LZ] Table 7, supported the comparisons above. These access limits did not block verification of the mathematical claims under review.
