# ANS-741 — Confirmation review

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about an earlier version of the text of [AMR-2026-091](../papers/loss-servers-stale-snapshots/paper.md), which is not published; the line numbers in the report refer to it. Afterwards the sentence on He, Yang and Yu in Section 7 was corrected as the report asks, the sentence after it was replaced, a sentence on the computations of this report was added in Section 6, one word in Remark 1 was weakened ("can" to "may"), and the statements about the reviews were updated. These changes were not reviewed again. The programs of the reviewer are not included. In this copy the request number in the title is replaced, and the name of an internal folder in Section 1 is left out. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `f05202b5089061cf41c2b400d4783f14db7296ea33989d8b81d1cce488e04e22`.

**Theorem 2: PROVED. Corollary 3: PROVED. Literature account: NEEDS FIX in one sentence about He–Yang–Yu.** No mathematical counterexample was found. The exact formulas were not located in the literature searched; their novelty remains undetermined.

Line references below refer to the frozen `papers/loss-servers-stale-snapshots/paper.md`.

| Item | Location | Verdict |
|---|---|---|
| Fair-coin optimality after an equal snapshot | Line 83 | **PROVED** |
| Reduction from arbitrary snapshot rules to a θ-rule | Lines 85–91 | **PROVED** |
| Formulas supporting the optimization | Lines 95–118 | **PROVED** |
| Theorem 2, including the clipping threshold and minimum loss | Lines 29–39, 132 | **PROVED** |
| Corollary 3, including both strict inequalities | Lines 41–45, 122 | **PROVED** |
| Literature descriptions of [M], [D], [AMY], [BBL] | Line 151 | **ADEQUATE** |
| Description of the optimization established in [HYY] | Line 151 | **NEEDS FIX** |
| Cautious statement about novelty | Line 153 | **ADEQUATE** |

## 1. Exact counterexample search

**NUMERICAL — exact rational arithmetic.** I wrote a separate 16-state generator and stationary solver directly from the model, before inspecting the supplied `verify.py`. The generator includes accepted arrivals, service completions, and snapshot replacements. Loss is calculated directly from the probability that the selected server is occupied. Every computed stationary distribution was checked against all 16 balance equations, normalization, and nonnegativity.

The independent program is `check_exact.py`; its output is `exact_results.json`.

The tested parameters were

\[
w\in\left\{\frac54,\frac32,2,3,4\right\},\qquad
r=w^2-1,
\]

and, for each \(w\),

\[
a\in\left\{\frac12,1,2,10\right\}w^2(w-1).
\]

Thus the 20 pairs cover both sides of the clipping threshold and the threshold itself. For these pairs I checked:

- **1,620 comparisons:** every snapshot rule whose four routing probabilities belong to \(\{0,\tfrac12,1\}\), including asymmetric rules, against the claimed optimum.
- **140 comparisons:** feasible changes of \(1/100\) in individual routing probabilities around the optimum.
- **125 θ-rule evaluations:** the loss formula and Corollary 3, including \(\theta<1/2\), equality points, and points on either side of the improvement boundary.
- The formula for the interior minimum, the clipping criterion, and strict improvement over random routing in all 20 pairs.

All checks passed. The process exited with status 0; measured peak resident memory was **11,567,104 bytes**.

One exact example illustrating the distinction between full bias and optimal bias is

\[
a=8,\qquad r=3,\qquad \theta^*=\frac56,
\]

for which the independently computed losses are

\[
B_{\theta^*}=\frac{43}{54}
<
B_1=\frac{63}{79}
<
B_{1/2}=\frac45.
\]

I subsequently ran the supplied `verify.py`; it also exited with status 0 and reproduced the reported zero-error counts, including 19 interior optima among its 100 parameter pairs. Its output is saved locally as `supplied_results.txt`.

These finite computations support the results; the universal conclusions follow from the proofs below.

**Independence limitation.** The initial manuscript extraction exposed the author’s proof before my derivation. The generator and stationary solver were independently written, but this was not a blind proof review.

## 2. Theorem 2 — PROVED

### Optimality over all snapshot rules

The central issue is whether asymmetric choices after different snapshots can outperform every θ-rule. The argument in lines 83–91 correctly excludes this possibility.

First, the stationary flow identities give

\[
p_1=ap_0,\qquad
B(u)=1-\frac{a+2u}{a(1+a+u)},\qquad u=\frac{p_2}{p_0}.
\]

Consequently,

\[
B'(u)=-\frac{a+2}{a(1+a+u)^2}<0.
\]

Minimizing loss is therefore equivalent to maximizing \(u\).

For an equal snapshot, fix the time \(t>0\) until the next observation. The function \(f_t(\alpha)\) in (3) is log-concave for \(\alpha>0\): both factors in its displayed product are positive and log-concave. Its value at \(\alpha=0\) follows by continuity. Also,

\[
g_t(\alpha)=1-\int_0^t e^{-(1+\alpha)\tau}\,d\tau>0,
\]

and

\[
g_t''(\alpha)
=-\int_0^t\tau^2e^{-(1+\alpha)\tau}\,d\tau<0.
\]

Thus \(g_t\) is positive and concave, hence log-concave. With \(\alpha_1+\alpha_2=a\), log-concavity gives

\[
f_t(\alpha_1)f_t(\alpha_2)\le f_t(a/2)^2,
\qquad
g_t(\alpha_1)g_t(\alpha_2)\le g_t(a/2)^2.
\]

Integration over the observation interval proves the claimed fair-coin bounds on \(n_{00}\) and \(n_{11}\).

For an arbitrary snapshot rule, write its transition probabilities as \(\widetilde n_y\), and let

\[
m=\max_{0\le\theta\le1}n_1(\theta).
\]

Stationarity at observation epochs gives

\[
p_2(1-\widetilde n_{11})
=p_0\widetilde n_{00}
+p_{10}\widetilde n_{10}
+p_{01}\widetilde n_{01}.
\]

Here

\[
\widetilde n_{00}\le n_{00}^{\rm fair},\quad
\widetilde n_{11}\le n_{11}^{\rm fair},\quad
\widetilde n_{10},\widetilde n_{01}\le m.
\]

Since \(p_{10}+p_{01}=ap_0\), it follows that

\[
u\le
\frac{n_{00}^{\rm fair}+am}{1-n_{11}^{\rm fair}}.
\]

The denominator is positive. A θ-rule attaining \(m\) realizes equality throughout.

This also addresses the possible dependence of the weights \(p_{10}\) and \(p_{01}\) on the rule: their sum is fixed relative to \(p_0\), which suffices for the bound. No symmetry assumption on an arbitrary competing rule is needed.

### Evaluation and optimization

I checked the integrations underlying (5). For example, if the server seen busy receives rate \(b=a(1-\theta)\) and the server seen idle receives rate \(c=a\theta\), direct integration yields

\[
n_1(\theta)=
\frac{c}{(1+b)(1+c)}
\left[
b\left(1-\frac r{r+1+c}\right)
+\frac r{r+1+b}
-\frac r{r+2+a}
\right].
\]

Together with the equal-snapshot probabilities, this gives precisely (5):

\[
u=\frac{a^2}{4}
+\frac a2\,F(z),\qquad
F(z)=\frac{z(r-(r+2)z)}{1-z^2},
\]

where

\[
M=a+2r+2,\qquad z=\frac{2a(\theta-1/2)}M,\qquad |z|\le\frac aM<1.
\]

A direct derivative provides a short verification of the optimization. Put

\[
z_*=\frac{w-1}{w+1},\qquad w=\sqrt{r+1}>1.
\]

Then

\[
F'(z)=
\frac{r-2(r+2)z+rz^2}{(1-z^2)^2}
=
\frac{r(z-z_*)(z-z_*^{-1})}{(1-z^2)^2}.
\]

Because \(0<z_*<1<z_*^{-1}\), \(F\) increases up to \(z_*\) and decreases thereafter within \((-1,1)\). Its feasible maximizer is therefore

\[
z_{\rm opt}=\min\left\{z_*,\frac aM\right\}.
\]

Converting back to \(\theta\) proves the stated formula for \(\theta^*\). Moreover,

\[
\frac aM\le z_*
\quad\Longleftrightarrow\quad
a\le w^2(w-1),
\]

which proves the clipping criterion, including equality.

When \(a\ge w^2(w-1)\), substitution of \(z=z_*\) into (6) gives

\[
u^*=\frac{a(a+(w-1)^2)}4.
\]

Applying the stationary loss identity proves the minimum-loss formula in Theorem 2. The two regimes agree at their common boundary.

## 3. Corollary 3 — PROVED

Since loss strictly decreases with \(u\), improvement over random routing is equivalent to

\[
u-\frac{a^2}{4}>0.
\]

In (5), \(1-z^2>0\), so this occurs exactly when

\[
z(r-(r+2)z)>0
\quad\Longleftrightarrow\quad
0<z<\frac r{r+2}.
\]

Substituting \(z=2a(\theta-1/2)/M\) gives exactly

\[
0<\theta-\frac12<
\frac{r(a+2r+2)}{2a(r+2)}.
\]

Both inequalities must be strict. At either feasible endpoint the loss equals that of random routing. The proof also covers \(\theta<1/2\).

## 4. Literature account

**SOURCE-BASED — one required correction.** Line 151 says of [HYY]:

> “They give the best order of magnitude of this fraction in heavy traffic.”

This needs qualification. He–Yang–Yu’s introduction explicitly says that they cannot identify the optimal balancing fraction. Their Theorem 2 and Corollary 1 optimize the order of an **upper bound on load imbalance**, leading to heuristic tuning formulas. See the introduction, printed page 4, and §6, printed pages 14–15, of [Randomized Routing to Remote Queues](https://arxiv.org/pdf/2505.04942).

Replace that sentence with:

> They identify the order of the balancing fraction that minimizes their heavy-traffic upper bound on load imbalance, and use it to propose heuristic tuning formulas.

The connection to the present theorem is qualitative. HYY studies travel delays and queues with waiting space; this manuscript studies instantaneous dispatch to loss servers using a held snapshot.

The remaining source descriptions are **ADEQUATE**:

| Source | Assessment |
|---|---|
| [M] | The periodic bulletin-board model and the benefit of randomized choices are correctly described. See §§3 and 3.3 of [Mitzenmacher’s manuscript](https://www.eecs.harvard.edu/~michaelm/NEWWORK/postscripts/oldinfo-jver-submit.pdf). |
| [D] | The description of interpreting load information according to its age is supported by the abstract and introduction of [Dahlin’s manuscript](https://www.cs.utexas.edu/~dahlin/papers/tpds-loadBalance00.pdf). |
| [AMY] | The comparison between round-robin and waiting for information, the controller buffer, and the numerical delay threshold are correctly described. Its information consists of delayed service-completion reports. See §§1, 3 and 5 of [the paper](https://www-sop.inria.fr/members/Eitan.Altman/PAPERS/uri-delayed.pdf). |
| [BBL] | The distinction involving assignment counts is correct: Algorithm 1 increments a server’s estimated queue length whenever a job is assigned. See printed page 2 of [the paper](https://arxiv.org/pdf/1903.02337). |

### Is the exact result known?

**SEARCH FINDING — not a proof of novelty.** I did not identify a prior source containing this model’s exact \(\theta^*\), clipping threshold, or Corollary 3. The general phenomenon motivating them is established in the sources above.

The review’s searches took place on **2026-12-26**, between recorded clock readings of **10:21:59 and 10:24:23 JST**. They included:

- Web and arXiv searches combining `loss servers`, `loss system`, `two servers`, `routing`, `stale`, `snapshot`, `Poisson observations`, and `delayed information`, plus searches for the named references.
- Exact searches including `"M/M/1/1" "stale"`, `"M/M/1/1" "delayed information"`, and `"snapshot" "loss servers"`.
- GitHub issue searches in `the-omega-institute/trureturing` for `"stale" "queue"` and `"loss servers"`.
- GitHub PR searches in `lefttosolve2/open-math-agents` for `"stale" "queue"` and `"load balancing"`.
- The OEIS web query `site:oeis.org "queueing" "loss"`.

The collection searches produced no identified matching result. The load-balancing PR inspected concerned a different hydrodynamic-limit paper, [arXiv:2008.08510](https://arxiv.org/abs/2008.08510). These searches were limited keyword searches, not exhaustive repository audits. I did not independently reproduce the author’s Crossref or DataCite searches.

Some PDF-mirror and arXiv HTML requests were unavailable; the relevant author-hosted and arXiv PDFs were accessible. No mathematical verification remained blocked.

The manuscript’s existing statement that the formulas were not found in its searches, that novelty is not claimed, and that the results may already be known is appropriately cautious. **Only the HYY sentence requires correction for this confirmation review.**
