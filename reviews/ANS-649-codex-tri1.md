**Referee report for ANS-649**

The discrete arguments are sound, and I independently verified the finite certificate giving \(28/17\). Corollary 5 needs a repair to its continuous-coordinate argument. The requested independent finite-region optimization was completed for \(k=3\), but not for \(k=4\), because a permission failure required stopping the heavy computation.

References below are to the frozen `NOTE.md`, unless another filename is specified. All 26 entries in `SHA256SUMS` matched.

| Item | Verdict |
|---|---|
| Theorem 1 | **PROVED** |
| Lemma 2 and Theorem 3 | **PROVED** |
| \(28/17\) certificate and Corollary 4 | **PROVED**, including exact finite verification |
| Corollary 5 | **GAP as written; repair supplied below** |
| Theorem 6 | **PROVED** |
| \(k=3\) finite-region bound | **PROVED**, with independent exact computation |
| \(k=4\) independent recomputation | **GAP in requested verification: interrupted** |
| \(k=5,6\) finite-region minima | Not independently recomputed; source and certificate-data checks passed |
| Proposition 7 | **PROVED** |
| \(k=3\) constructive upper bound \(5/9\) | **PROVED**; distinguish it from the numerical nonexistence search |

**1. Theorem 1 — PROVED (lines 11–17).**

Let \(A=k-1\). Along direction \(i\), the density of covered-to-empty transitions is
\[
r_i=D-Ah_i-c_i.
\]
This remains valid on a periodic line that is entirely covered: both its empty-run count and its transition count are zero. An entirely empty line is excluded by maximality. Every empty run has length at most \(A\), so
\[
1-D\le A(D-Ah_i-c_i).
\]

The contact argument in line 15 is correct. For a horizontal bar, the two adjacent length-\(k\) windows on one transverse side must both meet the packing. Either a shared interior cell is covered, contributing two contacts, or both extreme cells are covered, again contributing two contacts. The opposite side supplies another two. Lattice symmetries give the same conclusion for every direction.

Each contact is counted for at most its two incident bars. Consequently
\[
c_1+c_2+c_3\ge 2h.
\]
Summing the run inequalities gives
\[
3(1-D)\le (k-1)\left(3D-\frac{(k-1)D}{k}-\frac{2D}{k}\right),
\]
hence
\[
D\ge\frac{3k}{2k^2+1}.
\]

The \(k=2\) equality example is valid. Under \(x+4y\bmod6\), take direction-\(2\) bars starting at residues \(1\) and \(4\). They cover exactly \(\{1,2,4,5\}\); every two-cell window in steps \(1,4,5\) meets that set. Thus \(t(2)=2/3\).

**2. Lemma 2 and Theorem 3 — PROVED (lines 21–43).**

The three lists in Lemma 2 follow from the exact intersection equations. The integer-grid assumption is essential to the displayed formulas containing \(1/q\).

An independent definition-based checker passed **984 exact cases**: \(m=2,4\), \(q=1,\ldots,4\), \(a,b\in[-q,q]\), and all three bar directions. This finite check supplements the algebraic proof.

The averaging in Theorem 3 is correct:

- In each fixed residue class of \((a,b)\bmod q\), the bit \(e\) is constant and the corresponding \((x,y)\) runs bijectively through \(\mathbb Z^2\). Each bar therefore contributes total weight \(q^2S\).
- A parallel window of \(K=mq\) cells meets a fixed \(k\)-bar for exactly \(K+k-1\) relative translations.
- Completing missed windows by minimum-weight positions is legitimate because the certificate imposes no disjointness requirement on those positions.

Thus the stated inequality holds. In particular, writing \(\Lambda_{\max}=\max_t\Lambda_t\),
\[
D\ge
\frac{kT}{Sq^2+(mq+k-1)\Lambda_{\max}}.
\]
The choice \(q=\lceil k/m\rceil\) both ensures \(mq\ge k\) and gives \(q=k/m+O(1)\). Multiplying by \(k\) and taking the lower limit proves
\[
\liminf_{k\to\infty}kt(k)\ge \frac{m^2T}{S}.
\]

Add \(S>0\) to the certificate assumptions before stating conclusions that divide by \(S\).

**3. The weighted-window certificates — independently verified exactly.**

For clarity, the index set used by the programs should be written explicitly in the note:
\[
Q_n=
\left\{
\left(t,u-\frac m2(v_t)_x,\,
          v-\frac m2(v_t)_y\right):
|u|,|v|,|u-v|\le n,\quad t=1,2,3
\right\}.
\]
This avoids ambiguity in “middles of the windows” in line 45, particularly with the discrete \(+1\) offset.

My separately written `window_independent.js` constructs intersection masks using rational segment representatives with coordinates multiplied by four. It checks the supplied dual inequalities using exact integer arithmetic, then performs exhaustive subset dynamic programming.

| Certificate | Windows | Distinct hit masks | Six directional/bit sums | Exact minimum \(T\) | \((\Lambda_1,\Lambda_2,\Lambda_3)\) |
|---|---:|---:|---|---:|---|
| `cert_2_1.txt` | 21 | 90 | all \(30\) | \(12\) | \((8,8,8)\) |
| `cert_2_2.txt` | 57 | 192 | all \(510\) | \(210\) | \((187,187,187)\) |

The initial geometry and recurrence were implemented before inspecting `sweep.cpp`. After an initial state-cap stop, its midpoint-diagonal ordering was adopted. The supplied dual vectors were reused only after independently checking every inequality; `sweep.cpp` itself was not executed.

The exhaustive recurrence retains the minimum cost for each covered-future-window mask. At an uncovered window, it branches over every position meeting that window. This is exhaustive for unrestricted covers. Its pruning follows from
\[
\sum_{w\text{ hit by }b}Y_w\le M c(b):
\qquad
C_{\rm additional}\ge
\frac{\sum_{w\text{ still uncovered}}Y_w}{M}.
\]
All coefficients and operations in these comparisons are exact integers.

For the 57-window certificate, no cover below \(210\) survived; a cover of weight \(210\) was reconstructed and checked directly. The two runs had peak layer sizes \(48{,}186\) and \(50{,}842\), respectively.

One attaining family is:

| \((d,e,x,y)\) | Weight |
|---|---:|
| \((3,0,0,-2)\) | 26 |
| \((1,0,-3,-3)\) | 6 |
| \((2,1,-1,-3)\) | 8 |
| \((3,1,-2,-1)\) | 21 |
| \((1,1,0,-1)\) | 34 |
| \((2,0,-3,0)\) | 10 |
| \((1,0,0,-3)\) | 2 |
| \((2,1,1,-1)\) | 26 |
| \((3,1,0,0)\) | 31 |
| \((3,1,2,-1)\) | 6 |
| \((3,0,-2,2)\) | 16 |
| \((2,1,2,1)\) | 16 |
| \((1,1,3,0)\) | 4 |
| \((1,1,3,1)\) | 4 |

The weights sum to \(210\), and their masks cover all 57 windows. This establishes minimality of the covering weight **for the supplied coefficients**; it does not establish global optimality of those coefficients.

**Corollary 4 — PROVED (lines 52–54).**

The verified certificate gives
\[
\liminf kt(k)\ge \frac{4\cdot210}{510}=\frac{28}{17}.
\]
For even \(k\), substituting \(q=k/2\) gives exactly
\[
t(k)\ge\frac{420k}{255k^2+748k-374}.
\]
Moreover,
\[
\frac{420k}{255k^2+748k-374}
-\frac{3k}{2k^2+1}
=
\frac{3k(25k^2-748k+514)}
 {(255k^2+748k-374)(2k^2+1)}.
\]
The polynomial is negative at \(28\), positive at \(30\), and increasing thereafter. The odd-\(k\) formula is also correct.

**4. Corollary 5 — GAP as written, repaired here (lines 56–58).**

The sentence “Lemma 2 holds with real alpha, beta” needs modification. Continuous windows have no discrete \(+1\) offset. In particular, the direction-\(2\) bit must become
\[
e=\lceil\beta\rceil-\lfloor\alpha\rfloor-\lceil\beta-\alpha\rceil.
\]
The literal discrete formula can fail for real inputs: with \(\alpha=9/10\), \(\beta=1/10\), \(q=2\), it gives \(e=2\).

Here is a complete repair. Scale continuous coordinates by \(m\), so the windows have length \(m\) and starts at integer grid points. Outside endpoint and collinearity degeneracies, use
\[
\begin{array}{c|ccc}
d&x&y&e\\ \hline
1&\lceil\alpha\rceil&\lfloor\beta\rfloor&
 \lceil\alpha\rceil-\lfloor\beta\rfloor-\lceil\alpha-\beta\rceil\\
2&\lceil\beta\rceil&\lfloor\alpha\rfloor&
 \lceil\beta\rceil-\lfloor\alpha\rfloor-\lceil\beta-\alpha\rceil\\
3&\lfloor\alpha-\beta\rfloor&\lceil\beta\rceil&
 \lceil\alpha\rceil-x-y .
\end{array}
\]
The same hit-list shapes then hold almost everywhere. Each fixed \((x,y,e)\) chamber has area \(1/2\) in scaled coordinates, hence \(1/(2m^2)\) in the original coordinates.

Almost every translated window meets a segment of another direction: parallel collinearity and endpoint degeneracies have measure zero. Thus the certificate applies without a missed-window correction. Averaging gives
\[
\rho\,\frac{S}{m^2}\ge T,
\qquad
\rho\ge\frac{28}{17}.
\]

The corrected lists additionally passed **2,646 exact rational test cases**.

Specify that segment lengths are measured in units of their direction vectors, as in AMR-2026-044, Section 8. In the displayed Cartesian coordinates, \(v_3\) has Euclidean length \(\sqrt2\).

**5. Theorem 6 and finite-region certificates.**

**Theorem 6 — PROVED (lines 62–66).** The translated packing induces a local configuration. Permitting overlaps outside \(R\) only enlarges the local family and is harmless. Averaging gives \(Sh\ge T\), hence \(D\ge kT/S\). Again require \(S>0\).

**Pruning in `dpfin.cpp` — CORRECT.**

- Lines 16–17 and 32 introduce each bar at its first region cell and test each contained window at its last cell. This enumerates every local configuration.
- Lines 18–21 and 28–29 validate and use the integer lower bound
  \[
  M C_{\rm future}\ge
  \sum_{\text{unmet }w}Y_w-
  \sum_{\text{free future }j}Z_j.
  \]
  Summing the checked bar inequalities proves this using coverage, disjointness, and nonnegativity.
- Line 30 safely deletes redundant past covered cells. Every pending window containing a deleted cell contains its later covered replacement in that direction. Replacement chains strictly increase cell indices and therefore terminate at a retained cell.
- Lines 26 and 34–35 partition the saved frontier exhaustively and take the global minimum.
- Lines 32–33 report a state-cap exit without claiming a certificate.

The independent `finite_independent.cpp` uses a separately formulated cell sweep and line-based canonicalization.

| \(k\) | Bars meeting \(R\) | Contained windows | Independently checked dual inequalities | Independent exact optimization |
|---|---:|---:|---:|---|
| 3 | 237 | 129 | 25,240 | **Minimum \(17769\)** |
| 4 | 264 | 102 | 26,880 | Interrupted |
| 5 | 291 | 75 | 28,520 | Not performed |
| 6 | 318 | 48 | 30,160 | Not performed |

All four certificates have directional sums \(100000\). The static checks independently verified their complete bar supports, window identities, nonnegative coefficients, and every supplied dual inequality.

For \(k=3\), the exhaustive run completed all 16 batches and returned
\[
T=17769,\qquad t(3)\ge\frac{53307}{100000}=0.53307.
\]
Its largest layer contained \(1{,}430{,}304\) states. This agrees exactly with line 72.

For \(k=4\), 50 of 64 batches completed before interruption. This does **not** establish the global minimum. The requested independent recomputation of \(10184\) therefore remains a **verification GAP**. The values \(6440\) and \(4290\) for \(k=5,6\) likewise remain the note’s reported exhaustive results, rather than independently reproduced minima in this review.

Line 77 also overstates its floating-point evidence:

> “so better bounds need a larger region.”

Even a certified small optimization gap would not exclude a small improvement in the same region. Replace this with a statement that the numerical optimization **suggests a substantial improvement would require a larger region**. I did not independently verify the claimed \(0.0002\) margin.

**6. Proposition 7 — PROVED (lines 81–83).**

The homomorphism
\[
(x,y)\longmapsto x+(k-1)y\pmod{k^2+1}
\]
sends the three directions to \(1,k-1,k\). The two specified residue bars are disjoint, and their complement is exactly
\[
jk+i,\qquad 0\le j\le k-2,\quad 1\le i\le k-1.
\]
The stopping arguments for steps \(1\), \(k\), and \(k-1\) are correct. In particular, under step \(k-1\), an empty residue reaches a covered residue after
\[
\min(i,k-1-j)\le k-1
\]
steps.

Kernel translates of the two residue bars give genuine disjoint lattice bars, so the quotient construction lifts correctly. Therefore
\[
t(k)\le\frac{2k}{k^2+1}.
\]
The third direction is indeed blocked.

Independent exact checks passed for \(k=2,\ldots,100\), and for all 11 configurations in `family044.json`. In particular, the upper bounds \(4/9\), \(25/67\), and \(10/31\) in lines 91–93 are valid triangular-lattice packings.

**7. Computational status and literature wording.**

The premise that the \(k=3\) upper bound \(5/9\) is unproved merely because floating-point integer programming found it is too strong. The displayed packing is exactly verifiable.

Modulo \(27\), with steps \(1,2,3\), take bars specified by
\[
(\text{start},\text{step})
=(14,1),(3,2),(23,2),(6,3),(18,3).
\]
They cover 15 distinct residues and block every three-cell window. Hence
\[
t(3)\le15/27=5/9
\]
is a proved constructive upper bound.

What remains **numerical** is the nonexistence search over period lattices of index at most 48. Line 95 correctly calls that search “not a proof”; line 77 correctly leaves the exact value open.

Line 116 limits the literature statement to the searches performed and acknowledges that only summaries were read. It does not establish novelty. I did not repeat those literature searches or certify their coverage. To avoid ambiguity, replace line 83’s “new here is only the check of the third direction” by “the additional verification required here is that the third direction is blocked,” and add an explicit sentence that novelty is not claimed.

Two further editorial repairs are advisable: define \(t(k)\) as an **infimum** in line 7 unless attainment is proved, and state \(S>0\) in both certificate theorems.

**Verification record and limitation.** The working folder contains the independent programs and outputs `window_independent.js/.out`, `certificate_static_checks.js/.out`, `proof_independent_checks.py/.out`, `upper_independent.js/.out`, and `finite_independent.cpp` with its logs. No answer file was written.

The heavy finite-region runs emitted `nice: setpriority: Operation not permitted` into redirected stderr. This was initially missed; the \(k=3\) run completed before discovery. Once noticed, the remaining \(k=4\) run was stopped, with no priority workaround or heavy retry. RAM was not measured. This is the reason the required independent \(k=4\) optimization remains incomplete.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about version 1 of a working note, `NOTE.md`, with the results of [AMR-2026-070](../papers/triangular-lattice-bar-packings/paper.md) except Proposition 3 and the lower bounds for k = 6 to 9 in their present form. The note is not included; the line numbers refer to it. Theorem 1 of the note is the lower bound in Theorem 1(a) of the paper (Corollary 4), Corollary 4 is Theorem 1(b), and Lemma 2, Theorem 3, Corollary 5, Theorem 6 and Proposition 7 are Lemma 5, Theorem 6, Corollary 7, Proposition 8 and Proposition 9. The files `cert_2_1.txt`, `cert_2_2.txt`, `sweep.cpp` and `dpfin.cpp` are now `windows_21.txt`, `windows_57.txt`, `windows.cpp` and `cells.cpp`. The repair of Corollary 5 is in Section 5 of the paper, and the other changes that the report asks for were made; [ANS-656](ANS-656-codex-tri-confirm.md) is about them. The interrupted computation for k = 4 was afterwards run to the end by Claude, with the same program, also for k = 3 and k = 5; it gave the values of the note. This program, `finite_independent.cpp`, is included as `programs/cells_second.cpp`; the other programs and the logs of the review are not included. In the title the request number was replaced by the number of the report; nothing else was changed. SHA-256 of the original report: `5846ae40634420e2e9c2300c6e6ec0efb2c51b01d719549b85a2462bfcb1b269`.
