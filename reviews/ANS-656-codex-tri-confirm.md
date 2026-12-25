**Referee report for ANS-656**

The requested mathematical claims pass. Corollary 5 is **PROVED** with its rewritten continuous argument. Theorem 8 is **PROVED**, and its contact estimate recovers Theorem 1. An independently written exact program confirms every listed value of \(d_k\), including \(k=7,8,9\).

References below are to `NOTE.md` in the folder of the frozen note, unless another file is named. All **35** entries in `SHA256SUMS` matched.

| Requested item | Verdict |
|---|---|
| Corollary 5 and the segment bound \(28/17\) | **PROVED** |
| Theorem 8 | **PROVED** |
| Theorem 1 as its corollary | **PROVED** |
| `side.cpp` for the stated \(T_k\) computations | **CORRECT** |
| Independent exact recomputation | **Agreement for every \(k=2,\ldots,9\)** |
| Definitional fixes and weakened sentences | **ADEQUATE** |

**1. Corollary 5 — PROVED (lines 58–69).**

The continuous proof now uses unshifted windows and the correct continuous-coordinate formulas. It no longer relies on the discrete \(+1\) offset.

The intersection conditions in line 67 are **CORRECT**. Away from the excluded integer equalities, converting their strict inequalities to integer index ranges gives exactly the lists of Lemma 2.

The bit and area calculations are also **CORRECT**:

- For directions \(1\) and \(2\), the displayed coordinates give
  \[
  e=\lfloor r+s\rfloor,\qquad 0<r,s<1.
  \]
  The regions \(r+s<1\) and \(r+s>1\) each have area \(1/2\).
- For direction \(3\),
  \[
  e=\lceil r-s\rceil.
  \]
  The regions \(r<s\) and \(r>s\) likewise each have area \(1/2\). The coordinate change has determinant of absolute value \(1\), so these are also the areas in \((\alpha,\beta)\)-coordinates.

The almost-everywhere coverage assertion in line 69 is **CORRECT**. Exclude translated window lines collinear with parallel segments and windows whose endpoints lie on placed segments. These exceptional translations form a measure-zero set. A remaining length-\(m\) window with no transverse intersection could be extended slightly while remaining empty, contradicting the hypothesis that empty segments have length at most \(m\). Equivalently, an exceptional window equal to an entire length-\(m\) empty chord has endpoints on the placed segments.

Thus the certificate applies without a missed-window correction. Each placed segment contributes integrated weight
\[
\frac S2+\frac S2=S.
\]
After scaling by \(m\), the segment density is \(\rho/m^2\), giving
\[
\frac{\rho S}{m^2}\ge T.
\]
Consequently,
\[
\rho\ge \frac{m^2T}{S}
=\frac{4\cdot210}{510}
=\boxed{\frac{28}{17}}.
\]

The two certificate files are byte-for-byte unchanged from the version independently verified in ANS-649. I used that established finite verification rather than rerunning its optimization. The length and area conventions added in line 60 are adequate.

**2. Theorem 8 — PROVED (lines 110–118).**

Put \(A=k-1\). In direction \(i\), every covered cell starts a gap to the next covered cell, except for the \(A\) internal adjacencies of each direction-\(i\) bar. Hence the density of gaps, including zero-length contacts between different bars, is
\[
D-Ah_i.
\]
Their empty lengths sum to \(1-D\). Maximality bounds each length by \(A\), so its deficiency is nonnegative.

Let \(G\) be the total gap deficiency per cell, summed over the three directions. Then
\[
3(1-D)=A(3D-Ah)-G.
\]
This verifies the first identity in line 116.

Every such gap has exactly two incident exits. Therefore, if \(\Delta\) is the average total exit deficiency per bar,
\[
G=\frac{h\Delta}{2}.
\]
Substitution of \(D=kh\) gives exactly line 117:
\[
3=h\left(3k^2-(k-1)^2-\frac{\Delta}{2}\right).
\]

The local restriction argument in line 118 is **CORRECT**. Each of the \(2k\) upper exits remains inside \(T_k\) through height \(k-1\). If its first covered cell occurs at height \(t<k\), its deficiency is \(k-t\), and that cell is visible locally. If no such cell occurs, maximality forces the next covered cell at height \(k\), giving deficiency zero, as prescribed by line 112.

A global maximal packing induces an admissible local configuration. Lattice symmetries give the same conclusion for either side of a bar of any direction. Thus each side contributes at least \(d_k\); the two axial ends contribute nonnegative deficiencies. Therefore
\[
\Delta\ge 2d_k.
\]
It follows that
\[
3\le h\left(2k^2+2k-1-d_k\right),
\]
and hence
\[
\boxed{t(k)\ge
\frac{3k}{2k^2+2k-1-d_k}}.
\]
The denominator is positive: the defining objective always lies between \(0\) and \(2k(k-1)\).

**Theorem 1 as a corollary — PROVED (line 120).** The two horizontal windows in row \(1\) force either an inner covered cell, giving two contacts with the fixed bar, or both extreme covered cells, again giving two contacts. Each contact has deficiency \(k-1\). Thus
\[
d_k\ge 2(k-1),
\]
and Theorem 8 yields
\[
t(k)\ge\frac{3k}{2k^2+1}.
\]
The equality example for \(k=2\) was already verified in ANS-649.

**3. Exact computation of \(d_k\).**

**Source review of `side.cpp` — CORRECT for the requested runs.**

| Step | Assessment |
|---|---|
| Footprint and window enumeration, lines 12–16 | **CORRECT.** For \(l=r=0\), the region is exactly \(T_k\). Bars intersecting the fixed bar are excluded; contained windows are enumerated. |
| Introducing a bar at its first region cell, lines 14–15 and 23 | **CORRECT.** Every admissible local family has a corresponding sweep path, and overlaps inside the region are rejected. |
| Checking windows at their last cell, lines 15 and 21 | **CORRECT.** No future choice can change such a window. |
| Forgetting past cells, lines 17–18 and 22 | **CORRECT.** On a line, every pending window containing an earlier covered cell also contains the latest retained covered cell. Future bars cannot overlap forgotten cells because they are introduced at their first region cell. |
| Exit flags and costs, lines 19–22 | **CORRECT.** The first covered cell on an exit contributes \(k-t\), once only. |
| Merging states and imposing the cost cap, lines 21–23 | **CORRECT.** Future behavior depends on the retained mask and exit flags; retaining the smallest accumulated cost is valid. Future increments are nonnegative. |

The supported mask sizes are sufficient for \(k=2,\ldots,9\), where \(|T_k|\le117\).

**Independent exact computation.** I wrote and ran `independent_side.cpp` before opening `side.cpp`. It uses a different search:

1. Generate every bar footprint directly from cells of \(T_k\), allowing overlaps outside \(T_k\).
2. Choose an unblocked contained window.
3. Branch over every bar footprint that meets that window and is disjoint from the current covered set.
4. Compute deficiency directly from the earliest covered cell on each exit.

Adding covered cells cannot decrease this objective. Pruning at the incumbent is therefore valid. Every improving completion must contain an eligible bar meeting the selected window, which proves exhaustiveness of the branching. Memoization uses the complete local covered set. Each run also reconstructs and checks an attaining configuration.

| \(k\) | Independently computed \(d_k\) | Agreement with NOTE | Theorem 8 bound |
|---:|---:|:---:|---:|
| 2 | 2 | Yes | \(2/3\) |
| 3 | 5 | Yes | \(1/2\) |
| 4 | 8 | Yes | \(12/31\) |
| 5 | 12 | Yes | \(15/47\) |
| 6 | 16 | Yes | \(18/67\) |
| 7 | 20 | Yes | \(3/13\) |
| 8 | 25 | Yes | \(12/59\) |
| 9 | 30 | Yes | \(27/149\) |

These are **exact exhaustive computational results for \(2\le k\le9\)**. All runs completed without reaching a search limit.

For example, \(d_6\le16\) is witnessed by the fixed bottom bar and three further length-six bars starting at
\[
(5,1)\text{ in direction }v_3,\qquad
(1,2)\text{ in direction }v_2,\qquad
(3,4)\text{ in direction }v_2.
\]
Their footprints block every contained window. Their vertical-exit deficiencies sum to \(11\), and their diagonal-exit deficiencies sum to \(5\).

**Resources and execution limitation.** The eight independent searches recorded total in-program elapsed time **0.01336 seconds** and maximum process RSS **1,835,008 bytes (1.75 MiB)**, well below 1.3 GB. These measurements exclude compilation and shell startup.

The redirected standard-error logs contained `nice: setpriority: Operation not permitted`. I discovered this after the short searches had already finished; the requested priority adjustment therefore did not take effect. I stopped further optimization runs and made no priority workaround. I compiled and reviewed the author’s program but did not execute it. Agreement is between my completed independent searches and the author’s saved results.

**4. Definitional and wording corrections — ADEQUATE.**

| Location | Verdict and reason |
|---|---|
| Line 7: \(t(k)\) as an infimum | **ADEQUATE.** No attainment assertion is needed. |
| Lines 34 and 75: \(S>0\) | **ADEQUATE.** Both certificate settings now justify division by \(S\). |
| Lines 45–47: explicit \(Q_n\) | **ADEQUATE.** The formula specifies the actual window indices and handles the discrete offset explicitly. |
| Line 88: possible improvement on the same region | **ADEQUATE as heuristic wording.** “Suggests” and “probably” correctly qualify the floating-point evidence. I did not independently verify the \(0.0002\) estimate. |
| Line 94: third-direction verification | **ADEQUATE.** The replacement removes the unintended novelty assertion. |
| Line 106: constructive bounds versus nonexistence search | **ADEQUATE.** It distinguishes exactly checked packings from the floating-point search. |
| Lines 165–166: literature and novelty | **ADEQUATE.** The search limitations remain explicit, and novelty is not claimed. I did not repeat those searches. |

No mathematical repair is required for the requested claims. Line 150 can now be updated to record independent exact confirmation of \(d_k\) through \(k=9\). The new program and its eight result/error logs remain in the designated working folder; no answer file was written.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about version 2 of the working note, `NOTE.md`, from which [AMR-2026-070](../papers/triangular-lattice-bar-packings/paper.md) was made. The note is not included; the line numbers refer to it. Theorem 8 of the note is Proposition 3 of the paper, Theorem 1 is the bound of Corollary 4, Corollary 5 is Corollary 7, Lemma 2 is Lemma 5, and T_k is the region R_k. The English text of the paper was written after this report; only the parts added in version 2 were reviewed, in [ANS-666](ANS-666-codex-tri-v2-confirm.md). The program `independent_side.cpp` is included as `programs/side_second.cpp`; the logs of the review are not included. In the title the request number was replaced by the number of the report, and the name of an internal folder was replaced; nothing else was changed. SHA-256 of the original report: `2b6e73cb93712fe9682dbd02f1c230a5f0a6e17b34d07aecbbd6f96892afd910`.
