# Review of a working note for AMR-2026-094: a lower bound for the range of the formula for fault-tolerant identifying codes

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a working note in English with the theorems and programs of [AMR-2026-094](../papers/identifying-codes-range-lower-bound/paper.md), which is not published; the line numbers refer to it. The correction it asks for was made; the published text was written afterwards and not reviewed. The programs of the reviewer are not included. In this copy the title is added. Apart from this, this note and a newline at the end of the file, nothing was changed. SHA-256 of the original report: `f11d3c1b4b64f26e2c3b0ceb7f74fef30f16aca8dd87cdbf3b9aed15b2d5b86e`.

**Verdict: ADEQUATE for the claimed exact ranges.** The counting inequalities and asymptotic lower bounds are **PROVED**. The computer-assisted argument for the exact values is coherent, and substantial independent reproduction found no counterexample. There is one minor definition issue concerning ERR:IC at \(d=5\).

References below are to the frozen files and their line numbers. The algebraic review was performed after reading the supplied proof; the verification programs were written independently from the definitions and do not invoke the supplied checker.

| Claim or step | Location | Verdict |
|---|---|---|
| ERR:IC counting inequality and special case | `NOTE.md:10,15,19` | **PROVED** |
| DET:IC counting inequality, including the odd-\(s\) improvement | `NOTE.md:11,17,19` | **PROVED** |
| Exceptional-degree lists and asymptotic lower bounds | `NOTE.md:24–29` | **PROVED**, with the finite arithmetic independently reproduced |
| Definition of \(L(d)\) without a nonemptiness qualification | `NOTE.md:23` | **NEEDS FIX** for ERR:IC, \(d=5\) |
| Completion of a system to a regular graph | `NOTE.md:36` | **PROVED** |
| Finite-window extension to every larger admissible order | `NOTE.md:37` | **PROVED** |
| Exact values in the stated ranges | `NOTE.md:32–38` | **ADEQUATE**, computer-assisted |
| No reliance on unsuccessful searches | `NOTE.md:48`; search drivers | **ADEQUATE** |

Theorem 1 is **PROVED** as follows.

For ERR:IC, fix a detector \(v\). Any two size-three traces containing \(v\) intersect only in \(v\): an intersection of size two would give symmetric difference two. Their remaining two-element sets are therefore disjoint. Consequently, at most
\[
\left\lfloor\frac{s-1}{2}\right\rfloor
\]
size-three traces contain \(v\). Since exactly \(d+1\) traces contain \(v\), at least
\[
r=d+1-\left\lfloor\frac{s-1}{2}\right\rfloor
\]
of them have size at least four. Summing over detectors gives
\[
\sum_{x_u\ge4}x_u\ge rs.
\]
Because \(x\le4(x-3)\) for \(x\ge4\),
\[
\sum_u(x_u-3)\ge\frac{rs}{4}.
\]
Using \(\sum_u x_u=(d+1)s\),
\[
\delta=(5d+3)s-15n
      =5\sum_u(x_u-3)-2s,
\]
and hence
\[
4\delta\ge(5r-8)s.
\]
For \(r\le1\), the asserted inequality follows from the existing bound \(\delta\ge0\). If \(s\le2d\), then \(r\ge2\), giving \(\delta\ge s/2\). This validates `NOTE.md:15`, including its constants.

For DET:IC, distinct size-two traces are disjoint. Two size-three traces intersect in at most one detector, and the same holds for a size-two and a size-three trace. If \(a_2,a_3\) count the size-two and size-three traces through a fixed detector, then
\[
a_2\le1,\qquad a_2+2a_3\le s-1.
\]
These imply \(a_2+a_3\le\lfloor s/2\rfloor\). Thus, with
\[
r=d+1-\lfloor s/2\rfloor,
\]
the same incidence argument yields
\[
\sum_{x_u\ge4}(x_u-3)\ge\frac{rs}{4}.
\]
Writing \(P\) for the number of size-two traces, disjointness gives \(P\le\lfloor s/2\rfloor\), and
\[
\delta
=6\sum_{x_u\ge4}(x_u-3)-6P+s.
\]
Therefore
\[
4\bigl(\delta-s+6\lfloor s/2\rfloor\bigr)\ge6rs.
\]
When \(s\le2d-1\), we have \(r\ge2\), so
\[
\delta\ge4s-6\lfloor s/2\rfloor
=
\begin{cases}
s,&s\text{ even},\\
s+3,&s\text{ odd}.
\end{cases}
\]
The additional three for odd \(s\) is correct.

Corollary 2 is **PROVED**, subject to the definition qualification below. The argument in `NOTE.md:27` correctly obtains slack at most \(33\) for ERR:IC and at most \(39\) for DET:IC at \(N(d)\), once \(d\ge7\). Its sufficient thresholds are also correct:
\[
(2d-1)/2>33\quad(d\ge35),\qquad
2d-2>39\quad(d\ge21).
\]
Independent integer arithmetic for every \(3\le d<5000\) reproduced exactly the two lists in `NOTE.md:25`.

There is also a direct justification that scanning downward from \(N(d)\) finds the *largest* excluded order, rather than merely a nearby excluded order. The function \(F(d,n)\) is nondecreasing on admissible orders: following an exceptional order, the increase in \(pn\) exceeds the exceptional slack \(1\) or \(3\). Above \(N(d)\):

- For ERR:IC, \(s\ge2d+1\), so \(r\le1\), and the inequality cannot exclude a nonnegative slack.
- For DET:IC, \(s=2d\) gives the necessary bound \(\delta\ge-s/2\). For \(s\ge2d+1\), \(r\le0\), and the necessary bound is again nonpositive.

Thus no exclusion from Theorem 1 occurs above \(N(d)\).

Finally,
\[
N(d)=\frac{q\,c}{p}+O(1),
\]
where \(c=2d\) for ERR:IC and \(c=2d-1\) for DET:IC. Expanding these expressions gives exactly
\[
n_0(d)\ge\frac23d^2+\frac25d-O(1)
\]
and
\[
n_0(d)\ge\frac23d^2+\frac49d-O(1),
\]
respectively.

The definition issue is in `NOTE.md:23`:

> “Let \(L(d)\) be the least \(n\) … above the largest such \(n\) for which Theorem 1 excludes \(s=F(d,n)\).”

For ERR:IC at \(d=5\), there is no excluded admissible order in the relevant domain; correspondingly, `src/n0.py` reports `None`. Define \(L(d)\) only when this excluded set is nonempty, and explicitly record that Theorem 1 supplies no such bound for ERR:IC at \(d=5\). This does not affect either exact range in Theorem 3.

The construction argument is **PROVED**. Given a valid system, add the indicated edges within \(S\) and between \(S\) and its complement. Detector degrees are already \(d\), and a non-detector with trace size \(x\) needs residual degree \(d-x\). The residual degree sum is even because
\[
\sum_{u\notin S}(d-x_u)
=dn-2ds+2|E(H)|.
\]
The hypotheses checked in `src/window.py:29–31` are precisely those of AMR-2026-058, Lemma 11. Adding edges solely between non-detectors changes no trace, so all identifying-code conditions are preserved.

The window argument in `NOTE.md:37` is also complete. If \(pn_1=qs_1\), then the rounded bound and its exceptional correction satisfy
\[
F(d,n+n_1)=F(d,n)+s_1.
\]
The order \(n_1\) itself belongs to the checked window because \(n_1>N(d)\). Every admissible order above \(N(d)\) reduces into that window by subtracting copies of \(n_1\). Disjoint union preserves regularity and the code conditions, including separation between different components.

The computational findings below are **NUMERICAL**, with their ranges stated explicitly.

All 16 entries of `SHA256SUMS` matched. Independent arithmetic reproduced all 104 listed \(L(d)\) values: 53 ERR:IC values and 51 DET:IC values.

I compiled the frozen search programs and checked their output with my own program, `audit.py`. It verifies label ranges, simple detector edges, detector degrees, trace sizes, **every unordered trace pair**, the target size, and the residual-degree hypotheses.

| Independently regenerated systems | ERR:IC | DET:IC |
|---|---:|---:|
| Every window order for \(6\le d\le25\) | 3,232 | 3,845 |
| Four sampled window orders at every remaining claimed degree | 132 | 124 |
| Every successful exceptional-order construction | 43 | 9 |
| **Total** | **3,407** | **3,978** |

All **7,385 systems passed**. For each larger degree, the four sampled orders were the first window order, a midpoint, the slack-zero order \(n_1\), and the last window order.

For 64 systems, including all 52 exceptional-order constructions and the largest-degree samples, I additionally constructed the residual graph using Havel–Hakimi and checked the resulting whole graph from the definitions. All passed. These include attainment at
\[
(\mathrm{ERR},d,n,s)=(58,2266,117),
\qquad
(\mathrm{DET},d,n,s)=(56,2116,112).
\]

The exceptional exact values in `NOTE.md:34` were all reproduced:

| \(d\) | ERR:IC \(n_0(d)\) | DET:IC exceptional \(n_0(d)\) |
|---:|---:|---:|
| 6 | 23 | — |
| 7 | 32 | 28 |
| 8 | 44 | — |
| 9 | 56 | 56 |
| 10 | 68 | — |
| 11 | 78 | — |
| 12 | 97 | — |
| 13 | 110 | 110 |
| 16 | 172 | — |
| 17 | 188 | — |
| 18 | 218 | — |
| 23 | 356 | — |

For each row, every required order from \(L(d)\) through \(N(d)\) was reconstructed successfully, and the immediately preceding admissible order was excluded by Theorem 1.

The separate program `metadata.py` checked the complete frozen window summaries: all degrees, boundaries, period choices, system counts, empty missing lists, and translation identities. They cover **36,659 ERR:IC** and **35,742 DET:IC** window systems. I did **not** independently regenerate every high-degree window system; the full-range verdict uses these frozen records and the inspected drivers alongside the independent reproduction above.

I also independently checked the 231 older whole-graph examples: **140 DET:IC and 91 ERR:IC**. Their regularity, code conditions, and full Theorem 1 inequalities all passed.

No nonexistence claim depends on a search returning “none.” In particular:

- `src/window.py:44–50` records unsuccessful searches as missing cases; `src/n0.py:25–32` requires every window’s missing list to be empty.
- `src/exc.py:14–17` distinguishes mathematical exclusion from an unsuccessful search. An unsuccessful search produces `open`.
- `src/n0.py:29–31` requires the final exceptional-case entry to be `EXCLUDED` and every preceding entry to be `attained`.
- Both current drivers use `check=True`, so abnormal search termination raises an error.

Thus the historical search bug described in `NOTE.md:48` does not supply a negative-search premise in the proof.

The main independent audit took **175.3 seconds**. Recorded peak memory was approximately **132 MB for a child process** and **31 MB for the parent**, comfortably below 3 GB. No `nice` command or concurrent computation jobs were used. Programs, regenerated witnesses, and results remain in the designated working folder as `audit.py`, `metadata.py`, `witnesses.jsonl`, `audit_results.json`, and `audit.log`.

The all-\(d\) statement in `NOTE.md:42` remains a **CONJECTURE**. I make no novelty claim and did not independently repeat the literature searches or re-review the previously established large-\(d\) theorem cited there.
