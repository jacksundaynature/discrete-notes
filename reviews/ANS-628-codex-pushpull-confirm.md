**Confirmation review of fastest push&pull graphs, version 2**

**Verdict: CORRECT on all six requested items.** The rewritten proof closes the non-hub-start gap. Both new computational outputs were reproduced exactly.

References below use line numbers in `NOTE.md`, unless another file is named. This is a confirmation review against ANS-615, not a new blind review.

| Item | Verdict |
|---|---|
| 1. Theorem 3: non-hub starts, including \(k=N\) | **CORRECT** |
| 2. Theorem 2(ii): restriction to positive quantiles | **CORRECT** |
| 3. Lemma 4(c): conditional-expectation justification | **CORRECT** |
| 4. ACMW attribution and scope | **CORRECT** |
| 5. Fixed-graph simulation, set check, and reproduced outputs | **CORRECT** |
| 6. Literature section and qualified novelty wording | **CORRECT** |

**1. Theorem 3, non-hub starts — CORRECT; PROVED.**

Lines 85–91 now cover the entire interval before the hub becomes informed.

While the hub is uninformed and \(k\) core vertices are informed, property (a) gives core degrees between \(D\) and \(D+1\) in \(G\). Consequently,
\[
q_v\le 1+D/D+1/N\le3,
\qquad A\le3k.
\]
The infection rate into the hub is at least \(k/(D+1)\). Thus, conditional on every previously reached state, the next infection is the hub with probability at least
\[
p=\frac1{3(D+1)}.
\]
Reaching \(k\) informed core vertices before informing the hub therefore has probability at most \((1-p)^{k-1}\). Independence between successive infection choices is unnecessary.

The two waiting-time bounds in lines 86–87 are valid:
\[
\frac1A\le\frac{D+1}{2(D-5)k}\quad(k\le u_0),
\qquad
\frac1A\le\frac{D+1}{k}\quad(1\le k\le N).
\]
The second bound explicitly includes \(k=N\), where the internal boundary is zero. This closes the previous gap.

Summing expected holding times over the visited states gives line 89. Its first term equals
\[
\left(\frac12+O(D^{-1})\right)\frac{-\log p}{1-p}
=\frac12\log D+O(1).
\]
The second term is at most
\[
\frac{3(D+1)^2}{u_0}(1-p)^{\lfloor u_0\rfloor}=o(1),
\]
because \(u_0=N/(20D^2)\) and \(D=\lceil\log N\rceil\).

After \(\tau_h\), the strong Markov property and monotonicity in the informed set justify comparison with a hub-only start. A pendant start reaches the hub in mean time at most one. Hence the claimed worst-start bound follows:
\[
a^*(G)\le\frac12\log n+\log\log n+O(1).
\]

**2. Theorem 2(ii), positive quantiles — CORRECT; PROVED.**

Lines 53–56 now state the necessary restriction explicitly.

When \(\delta_{j+1}>0\), the largest
\(\lceil2^{-j-1}n\rceil\) positive deficits establish the cardinality condition for Lemma 3 with
\[
\kappa=2^{-j-2},\qquad \delta=\delta_{j+1}.
\]
A zero quantile of \((1-\ell_v)^+\) does not establish that condition for the original deficits \(1-\ell_v\); the revised proof correctly avoids that inference.

If no positive quantile satisfies the success condition, then
\[
\delta_{j+1}\le
\frac8L\left(\frac12\log y+(j+2)\log2-11\right)^+
\]
holds for positive quantiles by the failed success condition, and for zero quantiles because the right side is nonnegative. Thus the subsequent dyadic mass estimate applies to every index. The contradiction in lines 57–61 remains valid.

**3. Lemma 4(c), matching exchange — CORRECT; PROVED.**

The added sentence at line 71 supplies the required martingale justification.

Fix the previously exposed pairs and the next unpaired \(x\in U\). Completions with partner \(y\) correspond bijectively to completions with partner \(y'\) through
\[
\{x,y\},\{y',z\}
\longleftrightarrow
\{x,y'\},\{y,z\}.
\]
The switch preserves the exposed pairs and maps uniform conditional completions to uniform conditional completions. The internal-edge statistic changes by at most one, so its conditional expectations differ by at most one; the manuscript’s bound of two is conservative.

The preceding conditional expectation is an average over possible partners. Therefore each Doob martingale increment is bounded by two. With at most \(Du\) exposures, Azuma–Hoeffding gives exactly the stated bound
\[
\Pr\!\left(\sum_M e_M-\mathbb E\sum_M e_M\ge\lambda\right)
\le \exp\!\left(-\frac{\lambda^2}{8Du}\right).
\]
The substitution \(\lambda=\varepsilon Du/4\) and the ensuing union bound are valid.

**NUMERICAL supplementary check.** A separately written program enumerated perfect matchings on \(2,4,6,8\) vertices and every nonempty \(U\). It verified 82,260 switch comparisons and 6,030 conditional-mean comparisons. Both maximum changes were exactly one.

**4. Attribution and scope — CORRECT.**

Lines 22 and 30 correctly attribute the two-clock construction, independent first-ring variables, total-rate identity, product estimate, and arithmetic–geometric mean argument to ACMW. The revised description correctly identifies the sharper average-rate bound and integration of the time-dependent distributional bound. These ingredients appear in Proposition 16 and §3.3 of [Acan–Collevecchio–Mehrabian–Wormald](https://arxiv.org/pdf/1411.0948).

Lines 15 and 149 correctly limit the conclusion to the left-hand constant in their Theorem 1(2). Their Open problem 3 requests constants across both Theorems 1 and 2. The note does not claim to settle that whole problem. [ACMW, Theorem 1 and Open problem 3](https://arxiv.org/pdf/1411.0948).

The worst-start construction is essential here: together with the universal lower bound, it establishes
\[
\lim_{n\to\infty}
\frac{\min_G a^*(G)}{\log n}=\frac12.
\]
Line 148 also correctly avoids asserting existence of a limiting second-order coefficient.

**5. Programs and reproduced outputs — CORRECT; NUMERICAL.**

In `upper.py:7–11`, graph generation occurs outside the repetition loop beginning at line 12. Each reported mean therefore estimates \(a(G,h)\) for one fixed graph.

The spreading simulation is valid: initial hub-to-core delays have rates \(1/N+1/d(v)\); newly activated core edges have rates \(1/d(u)+1/d(v)\). The priority queue implements these exponential transmission delays correctly.

I reran the unmodified program. It exited with status zero, and its standard output was **byte-identical** to `upper.out`:

| \(n\) | Runs | Mean ± standard error | Difference from \(\frac12\log n+\frac12\log\log n\) |
|---:|---:|---:|---:|
| 101 | 4,000 | \(4.448\pm0.012\) | 1.376 |
| 1,001 | 600 | \(5.792\pm0.030\) | 1.371 |
| 10,001 | 60 | \(7.027\pm0.095\) | 1.311 |
| 100,001 | 8 | \(8.188\pm0.325\) | 1.210 |

The reported degree-loss counts also match: respectively \(10,24,38,62\) vertices lost one edge, and none lost two or more.

In `sets.py:16–21`, the boundary update is correct:
\[
b(U\cup\{v\})=b(U)+d_H(v)-2|N_H(v)\cap U|.
\]
Maximizing the number of neighbors already in \(U\) implements the stated greedy selection rule.

The unmodified set check also exited with status zero, with output **byte-identical** to `sets.out`:

- 63 graphs and 16,920 sampled sets;
- zero failures of \(b\ge(D-5)x\);
- 9,443 failures of the strengthened control \(b\ge(D-1)x\);
- minimum \(b/x-D=-2.400\);
- maximum degree loss at a vertex equal to two.

The tested sizes are \(1\)–\(2\), \(1\)–\(5\), and \(1\)–\(34\) for \(N=1000,10000,100000\), respectively. These agree with the explicitly stated \(\max(\lfloor u_0\rfloor,2)\) range. The tested lower bounds are positive.

A separate program generated six further graphs at \(N=1000,10000\) and counted boundaries directly from the edge sets. Across 1,260 sampled cuts, it found zero failures of the target bound and 549 failures of the strengthened control.

These are finite numerical checks, not proofs of uniform expansion. Line 134 correctly acknowledges degree-loss-two examples and that Lemma 4(c) was not computationally tested.

**Execution limitation.** Both `nice -n 15` invocations reported `setpriority: Operation not permitted`. The same invocations nevertheless ran the programs to completion. No workaround or retry of the priority change was attempted.

**6. Literature and novelty wording — CORRECT, with the stated search limitations.**

The citation at line 143 has the correct authors, title, venue, year, and DOI. Its abstract explicitly studies complete networks with independently sampled, potentially unequal vertex clock rates. The distinction from the present unit-rate model is accurate. [Pourmiri–Ramezani, SPAA 2019](https://alipourmiri.github.io/files/SPAA19.pdf).

Lines 3 and 140–143 appropriately report a bounded search and make no novelty claim. I did not independently reconstruct the historical OpenAlex snapshot or certify its counts of 24 citing works and 19 available abstracts. Those remain the author’s search record.

For this confirmation round, I read the relevant ACMW PDF sections and the Pourmiri–Ramezani announcement, and ran these additional web queries:

```text
"asynchronous" "rumour spreading" "1/2" minimum
"push&pull" "fastest" graph
"1411.0948" "best possible constants"
```

These queries did not locate an earlier statement of the claimed extremal asymptotics. This supports only “not found in the searched literature”; it does not establish novelty or comprehensive absence from the literature.

**Unchanged material and retained conclusions.**

Comparison with the first version confirms that the mathematical statements of Theorems 1–3 and Lemmas 1–4 are unchanged. The files `small.py`, `small.out`, `data/connected_3_8.g6`, `steps.py`, and `steps.out` are byte-identical. The previous exhaustive certification for \(3\le n\le8\) therefore carries forward; I did not repeat that exhaustive enumeration in this round.

With the revised proof, the conclusions remain **PROVED**:
\[
\min_{G,s}a(G,s)
=\frac12\log n+\frac12\log\log n+O(1),
\]
and
\[
\frac12\log n+\frac12\log\log n-14
\le \min_G a^*(G)
\le \frac12\log n+\log\log n+C.
\]

No required manuscript correction was found in the six requested items.

Verification artifacts are `upper_rerun.log`, `upper_rerun.err`, `sets_rerun.log`, `sets_rerun.err`, `independent_checks.py`, and `independent_checks.log` in the designated working folder. Last recorded verification time: **2026-12-25 00:33:55 JST**.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about the changes in the second version of the working note in Japanese for [AMR-2026-065](../papers/push-pull-fastest-graph/paper.md). `NOTE.md` is that note, and `upper.py` is `simulate.py` here. The programs written for the review are not included. It is not about the English text. The numbers of the statements are those of the note, see the editorial note in [ANS-615](ANS-615-codex-pushpull-fastest.md). The request number was removed and two internal names of versions were replaced; nothing else was changed. SHA-256 of the original report: `68c96ceb6fd904653fde45c340803846422dd39bb581084fba26b770aa8bf540`.
