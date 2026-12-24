**Confirmation review of the English paper**

**Verdict: Theorem 1.1 and Corollary 1.2 are PROVED, with the stated prerequisite AMR-2026-038 and the identified finite exact computations.** The rewritten arguments are valid, including the exclusion of unit factors in §6.3. All thirteen README commands completed successfully and reproduced the frozen outputs, excluding elapsed times. I found no unresolved mathematical GAP or WRONG claim.

References to `paper.md`, `README.md`, and `programs/` below refer to the submitted version.

| Requested item | Reference | Verdict |
|---|---|---|
| Theorem 1.1: full scope and agreement with ANS-521/525 | `paper.md:27,41,75–439` | **PROVED** |
| §3: removal of rates at least one and shortened stage assignment | `paper.md:47,77–90` | **PROVED** |
| Lemma 3.2: rewritten exceptional cases | `paper.md:93–105` | **PROVED** |
| Corollary 1.2 and reuse of bridge decomposition | `paper.md:29–33` | **PROVED** |
| §6.3: exclusion of factors equal to one | `paper.md:421–431` | **PROVED** |
| Renamed programs and frozen outputs | `README.md:35–52` | **PROVED by fresh execution** |
| Proof/evidence distinction, precision, and novelty wording | `README.md:13–28,32–33`; `paper.md:443–481` | **CORRECT**, with the arithmetic clarification below |

**1. Theorem 1.1 has exactly the intended scope.**

The theorem establishes, for every admissible order and every selected set \(\mathcal J\) of \(j\) stages,
\[
\prod_{k\in\mathcal J}A_k\ge\frac{j!}{N^j},
\]
for \(K_{a,b}\), \(a,b\ge2\), with arbitrary nonnegative leaf counts supported on at most two core vertices.

The proof covers every configuration:

- No centre or one centre: §3.
- Two centres on opposite sides: §4.
- Two centres on the same side \(\mathcal A\), with \(b\ge a\): §5.
- Two centres on the same side \(\mathcal A\), with \(a>b\): §6.

The positive leaf-count assumptions in §§4–6 cause no omission: a zero count reduces to §3. Arbitrarily large leaf counts remain allowed throughout.

The initial-leaf reduction at `paper.md:41` is correct. An admissible order starting with a leaf must next occupy its core. Exchanging these first two vertices preserves the first rate, which is one, and every subsequent occupied set.

The English proof retains the established dependencies and parameter restrictions. In particular:

- Lemma 4.2 retains the essential restriction \(t\le D_2-1\).
- §5 correctly invokes AMR-2026-038 for \(K_{b+1}\), where \(b+1\ge3\).
- §6 covers the entire remaining domain through the two-group argument, the three-group argument, and seven exceptional pairs.

The conditional sufficient criterion reviewed as Theorem 3 in ANS-521 is not being promoted without proof. The same-side result reviewed in ANS-525 supplies the unconditional coverage needed here.

**2. The rewritten arguments are valid.**

**§3 — PROVED.** The induction at `paper.md:47` permits removal of a selected stage of rate at least one because
\[
\frac{(j-1)!}{N^{j-1}}\ge\frac{j!}{N^j}
\qquad(j\le N).
\]

Under the resulting assumption that every selected rate is below one, the shortened assignment at `paper.md:87` is complete:

- A selected birth of a neighbour of \(c\) occurs with \(c\) occupied. Leaf births require this directly. A birth in \(\mathcal B\) before \(c\) is occupied has rate at least one by Lemma 2.1.
- These stages have distinct empty-neighbour counts \(i\), giving product at least \(m!/D^m\).
- Every other selected birth is in \(\mathcal A\). Such a birth has \(f\ge1\), and the corresponding \(g\)-values are distinct.
- The value \(g=a\) is excluded because its rate is \(f\ge1\). Thus \(g\le a-1=\alpha\).
- If \(c\) is empty, Lemma 3.1 gives
  \[
  \min(1,2g/a)\ge \min(\alpha,2g)/a=y_g.
  \]

Since \(y_g\) is nondecreasing, the displayed product bound at lines 89–90 follows. No starting-vertex case is missing.

**Lemma 3.2 — PROVED.** The ordinary factor estimates at lines 101–102 cover all cases except \(t=\alpha=1,2\). The new binomial-maximum proofs of those exceptions are sufficient:

For \(t=\alpha=2\),
\[
Q_2=\frac89.
\]
If \(m\ge1\), monotonicity gives
\[
\pi\le\beta(m,2)\le\beta(1,2)=\frac49.
\]
If \(m=0\), then \(N\ge4\) and
\[
\pi=(2/N)^2\le\frac14.
\]

For \(t=\alpha=1\),
\[
Q_1=\frac12.
\]
If \(m\ge1\), then
\[
\pi\le\beta(m,1)\le\frac12.
\]
If \(m=0\), then \(N\ge3\) and \(\pi=1/N\le1/3\).

These replace the earlier arguments without adding a hypothesis.

**Corollary 1.2 — PROVED.** The bridge argument of AMR-2026-038, Corollary 1.2, applies verbatim, with Theorem 1.1 added to the base cases.

For completeness, let the permitted pieces belong to any of the three stated families. Induct on the number of vertices.

If every bridge has a leaf endpoint, the graph equals one of its pieces by AMR-2026-024, Lemma 3.3(a). Then (II) follows from the diameter-two theorem, the complete-graph-with-leaves theorem, or the present Theorem 1.1.

Otherwise split at a bridge having no leaf endpoint. Both auxiliary graphs \(G_1^+,G_2^+\) have fewer vertices. Their pieces are original pieces or single edges, as explained in AMR-2026-024, Lemma 3.3(b). A single edge satisfies the diameter condition, so both auxiliary graphs satisfy the induction hypothesis.

AMR-2026-024, Proposition 3.2, then gives (II) for the original graph. Its bridge-specific comparison accounts for the shared endpoints:
\[
\frac{u!}{M^u}\frac{v!}{(c+1)^v}
\ge\frac{(u+v)!}{(M+c)^{u+v}},
\qquad u\le M,\quad v\le c.
\]
Thus no unsupported multiplication with additive normalization weights is being used.

The implications to (I) and the continuous-time stochastic bound follow from AMR-2026-024, Lemma 2.2. Taking expectations and using \(T(G,v)=n\,\mathbb E\tau(G,v)\) gives
\[
T(G,v)\le n(n-1)H_{n-1}.
\]
Different pieces may belong to different permitted families.

**3. The exclusion of unit factors in §6.3 is justified.**

At a stage (G), Lemma 6.1 gives
\[
A_k\ge\widehat y_g.
\]
Consequently,
\[
\widehat y_g=1\implies A_k\ge1,
\]
so that stage cannot belong to the selected set after the reduction of §2.1.

This establishes the explanation at `paper.md:421`. The computations correctly consider only indices satisfying \(\widehat y_g<1\); they are not deleting factors from an otherwise admissible selected set.

I independently recomputed the affine endpoint bounds and checked every subset of eligible indices. The eligible indices are:

| \((a,b)\) | Eligible \(g\) | Minimum (H2) ratio without \(g=1\) | Minimum ratio in the \(\Sigma\) comparison with \(g=1\) |
|---|---|---:|---:|
| \((4,2)\) | \(1,3\) | \(3/2\) | \(\delta=1\) passes; \(\delta=2\) needs the separate proof |
| \((5,2)\) | \(1,2,4\) | \(36/25\) | \(536870912/405961875>1\) |
| \((6,2)\) | \(1,2,5\) | \(5/4\) | \(9/4>1\) |
| \((6,3)\) | \(1,5\) | \(5/3\) | \(625/256>1\) |
| \((7,3)\) | \(1,2,6\) | \(81/49\) | \(1331/448>1\) |
| \((8,4)\) | \(1,7\) | \(7/4\) | \(28561/8000>1\) |
| \((10,5)\) | \(1,9\) | \(9/5\) | \(128/27>1\) |

Here the last ratio is
\[
\frac{M^\delta\prod_G\widehat y_g}{\delta!\,\Sigma(\delta)}.
\]

The finite computation of \(\Sigma\) is valid. For fixed integer \(n\), the unconstrained maximizing probability is
\[
\mu=\frac{\delta}{\delta+n}.
\]
Below the stated threshold the constrained maximum occurs at \(\mu_0\); beyond it the maxima \(\beta(\delta,n)\) decrease. A finite list therefore captures the supremum.

The separate \((4,2),\delta=2\) proof at lines 433–438 is correct. Its final bound is
\[
\frac{30}{83}<\frac38.
\]

The warning about adding unit factors is also accurate. For example, for \((a,b)=(5,2)\), adjoining the ineligible unit factor gives a \(\delta=4\) comparison ratio
\[
\frac{68719476736}{90677120625}<1.
\]
That enlarged set is excluded by the rate-below-one assumption.

**4. Reproduction, arithmetic, precision, and novelty.**

All **eleven renamed programs**, in **thirteen command invocations**, completed with exit status zero and no program stderr:

| Commands | Comparison with frozen output |
|---|---|
| `opposite_inequality.py`, `same_small.py` | Identical |
| `one_centre.py`, `opposite_rates.py`, `opposite_orders.py 13` | Identical |
| `same_conditions.py`, `same_steps.py 13` | Identical |
| `same_table.py`, `same_local.py`, `brute.py` | Identical |
| `scan.py 5 15` | Identical after removing elapsed times |
| `scan.py 5 10 deg`, `scan.py 5 10 leaf` | Combined output identical after removing elapsed times |

The main scan again covered **3,351 graphs** for \(5\le n\le15\), with zero violations. The controls reproduced their frozen failures. The opposite-side comparison covered 330 parameter cases; the same-side \(b\ge a\) comparison covered 120 cases.

Independently of the submitted modules, I also recomputed:

- All 72 pairs \(2b\le a\le19\), obtaining precisely the seven stated exceptions.
- Every eligible exceptional subset described above.
- The finite rational comparisons for (4.2), including the tails beginning at \(t_0=83,15,11\).
- Rational exponential bounds supporting the constants used there.

These results support the README’s separation between finite computations used in the proof and bounded diagnostic checks. They do not extend the diagnostic ranges.

The arithmetic description at `README.md:32–33` correctly discloses the floating-point plausibility calculation in the last line of `same_steps.py`. Substantive inequality decisions elsewhere use exact arithmetic; floating-point conversions also occur for output formatting. For clarity, `paper.md:456` could repeat the README’s exception instead of leaving “All of them use exact rational arithmetic” unqualified.

**`truth.cpp` precision — CORRECT in the revised source.** This program is absent from the English bundle and its results are not used in the proof. The contextual revised source, `kab2-v2/truth.cpp`, has:

- `vector<float>` state arrays at line 12;
- double-precision intermediate expressions, rounded on storage, at lines 14–15 and 20–24;
- no rigorous accumulated-error bound.

“Single-precision state arrays with double-precision intermediate expressions; numerical evidence only” is accurate. I did not rerun its large floating-point cases or the prerequisite interval computations of AMR-2026-038.

**Novelty wording — CORRECT.** `paper.md:473` restricts its statement to two searches and the titles and excerpts inspected, explicitly says the searches were not exhaustive, and disclaims novelty. `README.md:15` likewise claims no novelty. I did not repeat those searches or independently verify their historical execution.

Reproduction scripts, fresh outputs, and the independent finite audit are retained in the designated working folder. The sandbox denied the `nice` priority adjustment; the same invocation nevertheless launched and completed all computations. No workaround was attempted.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about the text of [AMR-2026-042](../papers/colonization-complete-bipartite-leaves/paper.md) before its last changes; its line numbers refer to that version. After the report the number of the report, the version line, the statements about the review, one sentence in Section 7.2, which the report suggests, and the corresponding lines of the README were changed. These changes were not reviewed. The file `truth.cpp` belongs to a note and is not included. The programs written for the review are not included. The request number and names of internal folders were removed or replaced; nothing else was changed. SHA-256 of the original report: `32c7cabb669dce56a92c868670f2ed21c865ef4d56e398192422ec7a721aff76`.
