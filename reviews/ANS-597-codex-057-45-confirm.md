# Confirmation review: AMR-2026-057, threshold 45

**Overall verdict: CORRECT. Theorem 1.4 is PROVED by a computer-assisted proof.** The English version faithfully incorporates the threshold-\(45\) argument previously reviewed in ANS-593. I found no new **GAP** or **WRONG** item.

References below use line numbers in the submitted files, unless another snapshot is named.

| Requested item | Verdict | Main references |
|---|---|---|
| Section 5, particularly the translation of Theorem C and its proof | **CORRECT** | `paper.md`, lines 169–345 |
| Checking \(\delta=45\) alone covers every larger minimum degree | **CORRECT** | `paper.md`, lines 213, 408 |
| `min_degree.py`, \(s_0=6207\), and the specified controls | **CORRECT** for the documented invocations | `min_degree.py`, lines 24–128 |
| Other differences from the earlier form, including editorial notes | **CORRECT** | Details below |

**1. Section 5 and the threshold-\(45\) proof — CORRECT**

Section 5.1 is unchanged from the earlier form. Section 5.2 replaces the threshold-\(86\) proof completely; the new proof does not depend on that earlier certificate.

The correspondence with `NOTE.md` is accurate:

| Original statement | English version |
|---|---|
| Theorem C | Theorem 1.4 |
| Inequality (2) | (5.6) |
| Inequality (3) | (5.7) |
| Proposition 1, including its refined allocation | Lemma 5.2 and (5.9) |
| Lemma 4 | Lemma 5.3 |
| Direct long-interval condition | (5.13) |

The theorem retains the necessary conventions: graphs are finite, simple and connected, and orders are admissible (`paper.md`, lines 15–25, 65).

**Extra boundary edges and the payment inequality.** Lines 227–262 correctly establish (5.5)–(5.9).

At cut \(t_j\), the selected edges for child \(j\) and its later siblings supply the half-edge contributions defining \(r_m\). The incoming edges at \(x_j\), together with \(u_jw_j\), supply at least \(\bar p_j\) outside half-edges in \(I_j\). If \(x_j=w_j\), their union counts the selected edge once; otherwise its outside half-edge is distinct. No counted half-edge is duplicated. Thus
\[
A_{t_j}\ge r_m+\frac{\bar p_j-1}{D_j}.
\]

For (5.7), put \(\pi=\bar p_j-1\). The bound
\[
\frac1{r_m+\pi/D_j}+\theta\pi+\frac{\alpha}{r_m}
\]
is convex in \(\pi\), so checking its two endpoints suffices. The endpoint \(\pi=0\) follows from (4.1). At the other endpoint, \(D_jr_m\ge1\) and (5.4) give the required bound. The special convention \(\alpha/r_0=\alpha D_a\) handles the first child correctly.

Summing over children telescopes, and summing over parents gives (5.8). Substitution of
\[
(1-\varepsilon)D_i=s_i-1+\bar p_i-h_i
\]
then gives exactly the refined allocation (5.9).

**Lemma 5.3.** Lines 265–287 correctly preserve both neighbourhood bounds, including the case \(p=0\). In particular,
\[
\bar p<\varepsilon D,\qquad
s-1-h=(1-\varepsilon)D-\bar p>(1-2\varepsilon)D>0.
\]
Both denominators are therefore positive. The monotonicity arguments in \(\bar p\) yield \(L_1\) and \(L_2\); when \(m\ge s-h\), the observation \(L_2\le\varepsilon\) covers the remaining case.

**Window costs.** The definition and maximization argument at lines 289–295 are correct. For a partial window, its distance multiset embeds into the full multiset. Selecting the \(\ell-1\) smallest \(c_m\) gives an upper bound for its cost. Convexity between breakpoints \(c_m/2\), followed by decrease beyond the last breakpoint, reduces the maximum to finitely many candidates.

**Long intervals and the infinite tail.** Lines 315–338 correctly count the windows. Writing \(d=\delta+1\),
\[
N=\left\lceil\frac{s-1-2\delta}{d}\right\rceil
=\left\lfloor\frac{s}{d}\right\rfloor-1.
\]
Using \(L_1\) at the first position and \(L_2\) at the last position is conservative. Both are nonincreasing in \(h\), which justifies the unit-bin checks.

For the tail count, the first positions are positive multiples of \(d\). On the other side, the residual distances \(s-m_2\) are at least \(d\); excluding the last window, they are spaced by \(d\). This proves the two counting bounds at line 323, including the additional \(+1\). Their union bound gives the displayed affine estimate
\[
R\le C_0+C_ss+C_hh.
\]
Conditions (5.14) and (5.15) then cover every \(s\ge s_0\). The short intervals and the separate \(T=0\) argument cover all remaining sizes.

The strictness remark at line 343 is also **CORRECT**. For \(T\ge1\), the stronger conclusion is
\[
F\le n-\frac53(T+1)<n-\frac53.
\]
For \(T=0\), the stated strict finite margins suffice.

**2. A single degree certificate — CORRECT**

The statement at line 213 is valid. Throughout this argument, \(\delta\) can be any guaranteed lower bound for vertex degrees.

In particular:

- The two-cut estimate uses \(d(v)\ge\delta\).
- Small-cut separation gives interval sizes at least \(\delta+1\).
- The payment argument uses \(D_i\ge\delta\).
- Window lengths and endpoint pieces can be chosen using this same lower bound.

Consequently, a graph whose actual minimum degree exceeds \(45\) satisfies every premise of the proof with the parameter fixed at \(45\). No monotonicity assertion about certificates at successive degrees is needed.

The attribution is accurate: this simplification appears explicitly in ANS-593, line 431 of the included copy.

**3. `min_degree.py` and the controls — CORRECT**

All pass/fail decisions in the documented runs use integers or `Fraction`. Floating-point conversion is confined to printed diagnostics.

The substitutions are conservative:

- The condition-(5.4) slack is bounded below using \(\beta_-=4472/10000\) and \(\theta_+=(6181/10000)/(1-\varepsilon)\), because \(\varepsilon\delta>1\).
- Replacing the final allocation by \(\theta_+(s-h)\) is allowed because \(s-h>0\).
- Costs are rounded upward; rate bounds and available budgets are rounded downward.
- The rounded window envelope remains nonincreasing. The tail-count argument can be applied directly to that envelope.
- Above rate \(1/2\), retaining extra candidates only enlarges the window bound.
- Once the uniform \(G_\ell(\varepsilon)\) costs are affordable, stopping the \(h\)-loop is sound.

I reran the complete `run_all.sh`, directing its outputs into the designated working folder. It exited with status **0** and reported:

```text
all checks passed, all controls failed as they should
all outputs are the same as the saved ones
```

The reproduced positive certificate includes:

| Check | Result |
|---|---:|
| Short interval sizes | \(46\le s\le91\) |
| Tail starting point | \(s_0=6207\) |
| Direct long interval sizes | \(92\le s\le6207\) |
| Real-\(h\) bins | 6,327,890 |
| Window-cost evaluations | 564,341,851 |
| Minimum short-interval slack | approximately \(5.3411482\) |
| Minimum direct long-interval slack | approximately \(6.1929041\), at \(s=98,h_0=0\) |

These decimals are diagnostic displays of exact comparisons.

**Independent exact verification.** I also wrote `independent_certificate.py` and `independent_long.cpp`, importing no submitted program. This verifier sums rational candidate costs before rounding once at scale \(10^9\), instead of rounding each term at scale \(10^{12}\). It uses exact rational budgets for the direct checks.

It independently obtained \(s_0=6207\) and passed all 6,327,890 bins and 564,341,851 window evaluations. Its minimum long-interval slack was approximately \(6.1929040844\), again at \(s=98,h_0=0\).

All three specified controls failed at the second condition in (5.14):

| Control | Approximate \(1-\theta_+-C_s\) |
|---|---:|
| \(\delta=45,\ \varepsilon=29/500,\ \varphi_+=63/100\) | \(-0.0096760183\) |
| \(\delta=44,\ \varepsilon=29/500\) | \(-0.0035773883\) |
| \(\delta=44,\ \varepsilon=3/50\) | \(-0.0036918107\) |

My independent calculations confirmed these failures using unrounded rational window costs. They show failure of the specified sufficient conditions, not failure of the conjecture. The qualification at line 345 is appropriate.

The reported **89.5 seconds and 13 MB** were not independently benchmarked. The priority adjustment requested through `nice` was denied by the environment; the launched computations continued automatically and completed. No alternative priority mechanism was attempted.

**4. Remaining differences and editorial copies — CORRECT**

The recursive comparison found **nine modified files, seven added files and five unchanged files**, with no removals.

- **Theorem statements and documentation:** the threshold changes, updated program descriptions, revised open range “minimum degree at most \(44\),” and provenance additions agree with the new proof.
- **`bounds.py`:** the obsolete threshold-\(86\) certificate is removed. The exact computation of the table and \(w_d\) is preserved. Its new \(21/20\) control detects the stated failure at degree \(2\).
- **`check_min_degree.py`:** its rerun reproduces the stated counts, zero failures of the tested statements, and detection of every listed control. These graph trials are **numerical corroboration**, not part of the proof; (5.7)’s random trials are explicitly floating point.
- **`run_all.sh`:** the new checks and controls are included, and controls must exit with status \(3\); an unrelated crash does not count as successful detection.
- **Unchanged material:** `check_steps.py`, `explore.py`, the graph data, and their saved outputs are unchanged. The previously confirmed chain-order repair is retained.
- **Checksums:** all **17** entries in `SHA256SUMS` passed.

The editorial notes in the two review copies are accurate:

- `reviews/ANS-590-codex-pp6.md`, line 574, correctly distinguishes the superseded threshold-\(86\) proof from the new proof.
- `reviews/ANS-593-codex-pp7.md`, line 437, correctly maps the original theorem, proposition, lemma and equation numbers to the English paper.
- Comparing both copies with the original reports confirmed only the documented body substitutions and appended editorial notes. Both recorded original SHA-256 hashes match.
- `REPO-ROWS.md`, lines 6–10, accurately describes the results and the scope of the earlier reviews.

This is a confirmation of the changed mathematics, programs and accompanying text. No fresh literature search or novelty assessment was undertaken. The floating-point observations near \(0.533\) and \(0.594\) remain **numerical/heuristic** and were not rerun.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about the text of [AMR-2026-057](../papers/push-pull-minimum-degree/paper.md) and its programs in the present form. “The earlier form” is the text with 86 in place of 45 in Theorem 1.4, see [ANS-596](ANS-596-codex-057-confirm.md), and `NOTE.md` is the note in Japanese of [ANS-593](ANS-593-codex-pp7.md), which is not included. After the report only the statements about the reviews were changed, in the status paragraph and in Sections 7 and 9 of the paper, in its README and in the editorial notes of the reports, and the copies of ANS-596 and ANS-597 were added. So line numbers after Section 7 can differ. The programs and logs written for the review are not included. The names of three folders were removed or replaced; nothing else was changed. The names of theorems, sections and programs of the paper in this note refer to version 1 of the paper. SHA-256 of the original report: `155dd3c89044bc0adf880d737421cc9baa759c3ed87a154aae3c37fc3d98b58b`.
