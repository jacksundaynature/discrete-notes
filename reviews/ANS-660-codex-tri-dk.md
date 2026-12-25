**ANS-660 — Review of the one-sided deficiency \(d_k\)**

Reviewed against the frozen note. Verification completed on **2026-12-25 at 06:47:50 JST**.

| Requested item | Verdict |
|---|---|
| (a) Construction and \(d_k\le D_k\le k\log_\varphi k+k\) | **PROVED.** |
| (b) Lower bounds, especially Lemma 4 | **GAP as written, repaired below.** The stated bounds and asymptotic are **PROVED after this repair**. |
| (c) Relaxed search and \(d_k=D_k\) for \(2\le k\le60\) | **PROVED by exact finite computation.** I reproduced all 59 relaxed-search results and independently recomputed \(d_k\) directly from bars for every \(2\le k\le20\). |
| Consequences for \(t(k)\) | **CORRECT**, including the table and comparison range. The asymptotic ceiling concerns the lower bound supplied by this method, not the actual value of \(k\,t(k)\). |

No false mathematical claim was found. The only proof repair needed is the justification that the constant estimates checked below 80 hold for all integer parameters.

**1. Construction and upper bound**

**PROVED — NOTE.md, lines 62–70.**

Write
\[
T_i=F_{i+2}-1.
\]
Then \(T_1=1,T_2=2\), and
\[
T_{i+1}=T_i+T_{i-1}+1.
\]

The proposed bars are disjoint even outside \(R_k\): upright bars occupy distinct columns \(x=T_i-1\le k-2\), while slanted bars occupy distinct diagonals and have \(x\ge k-1\). All start above row 0.

For a row \(2\le s\le k-1\), choose the largest \(i\) with \(T_i\le s\). Then
\[
s<T_{i+1}=T_i+T_{i-1}+1,
\]
so \(s\le T_i+T_{i-1}\). The last upright and slanted bars cover cells
\[
p=T-1,\qquad q=k-1+s-T',
\]
where \(\{T,T'\}=\{T_i,T_{i-1}\}\). Consequently
\[
q-p=k+s-T-T'\le k.
\]
The empty segments before \(p\), between \(p\) and \(q\), and after \(q\) all have fewer than \(k\) cells. Row 1 is blocked by the cell \((k-1,1)\). Hence every horizontal window is met. Every nonhorizontal window contained in \(R_k\) starts in \(B_0\), so those windows are met as well.

The exit accounting in line 68 is correct:

- An upright bar starting at \((T-1,T)\) first meets \(U=T\) at height \(T\), and meets no W exit.
- A slanted bar starting at \((k-1,T)\) first meets \(W=T+1\) at height \(T\). Its only U exit is \(U=k\), whose first contact already occurs at height 1.

Thus the deficiency is exactly
\[
(k-1)+\sum_{T_i\le k-1}(k-T_i)=D_k.
\]

If \(F_I\le k<F_{I+1}\), there are \(I-2\) summands. Since
\[
F_I\ge\varphi^{I-2},
\]
we have \(I-2\le\log_\varphi k\), giving
\[
D_k\le (I-1)k\le k\log_\varphi k+k.
\]
The closed form follows from
\[
\sum_{i=3}^{I}F_i=F_{I+2}-3.
\]

**Numerical verification:** my separate construction checker verified disjointness of the full bars, all horizontal windows, and the exact deficiency \(D_k\), for every \(2\le k\le60\).

**2. Row reduction and lower bounds**

**PROVED — Lemma 1 and the deficiency identity, lines 45–58.**

An exit first met at height \(s\) contributes once to each \(m_t\) for \(s\le t\le k-1\). Therefore
\[
d=\sum_{t=1}^{k-1}m_t
\]
for every admissible configuration.

For Lemma 1, a covered central cell \(t\le p\le k-1\) gives labels with
\[
u+w=k+t+1,
\]
which is condition (B). If there is no covered central cell, let \(p\le t-1\) be the rightmost covered cell on the left and \(q\ge k\) the leftmost covered cell on the right. Blocking all windows forces \(q-p\le k\), and their exit labels satisfy
\[
u,w\le t,\qquad u+w=k+t+1-(q-p)\ge t+1.
\]
This is condition (A).

Only necessity is used. No converse or geometric realizability of arbitrary label assignments is required.

**PROVED — Lemmas 2 and 3, lines 74–88.**

Between successive small labels, condition (A) cannot hold beyond the sum of the two largest available labels. This gives the recurrences in Lemma 2, including the cases \(j=0,1\). Iterating them yields
\[
e_i\le F_i(1+m'_0)+\sum_{1\le j<i}F_{i-j}m'_j.
\]

A fixed U–W pair satisfies (B) for at most one row. Hence
\[
\sum_jm'_j\le |U||W|\le\lfloor n^2/4\rfloor,
\]
and therefore
\[
t+1\le (1+\lfloor n^2/4\rfloor)F_{n+1}.
\]
Applying this to \(U_t,W_t\) proves
\[
d_k\ge\sum_{t=1}^{k-1}\nu(t).
\]

**PROVED except for the constant-maximization justification — Lemma 4, lines 90–106.**

The combinatorial argument in lines 92–104 is valid. In particular:

- For \(t\le k/2\), every pair satisfying (B) includes a large label.
- For a fixed large label \(a\), a small partner satisfies
  \[
  e=s+k+1-a\ge s+1.
  \]
- In the case \(c\ge2\), the selected \(c\) small partners lie in a short interval, giving
  \[
  e_J<2e_i,\qquad J\ge i+c-1.
  \]
  Restarting the Fibonacci recurrence at this cluster gives the asserted factor \(\varphi^{-c}\).

The resulting bounds are correctly reduced to
\[
A(g)=\varphi^{-g}\left(1+\varphi^2g+\frac{g^2}{4}\right)
\]
when \(c=1\), and
\[
B(g,c)=(2\varphi^2+1)\varphi^{-g-c}
 \left(1+\varphi^2gc+\frac{g^2}{4}\right)
\]
when \(c\ge2\).

**GAP — line 106:**

> “The two maxima are finite checks: the factors tend to 0 exponentially in \(g\) and \(c\); `check_dk.py` evaluates them for \(g,c<80\)…”

Convergence to zero does not by itself justify the cutoff 80. This is a small, repairable gap.

Here is an exact repair. For any quadratic polynomial \(P(g)\) with nonnegative coefficients and \(g\ge4\),
\[
\frac{P(g+1)}{P(g)}
\le\left(1+\frac1g\right)^2
\le\frac{25}{16}<\varphi.
\]
Thus \(A(g)\), and \(B(g,c)\) for fixed \(c\), decrease for integer \(g\ge4\).

For fixed \(g\), the polynomial factor in \(B(g,c)\) is linear in \(c\), with positive coefficients. For \(c\ge2\),
\[
\frac{B(g,c+1)}{B(g,c)}
\le\frac{c+1}{c\varphi}
\le\frac{3}{2\varphi}<1.
\]
Therefore the maximum over \(c\ge2\) occurs at \(c=2\).

It remains to compare only \(g=0,\ldots,4\) for \(A\), and \(g=1,\ldots,4\) for \(B(g,2)\). Exact comparison gives
\[
\max_{g\ge0}A(g)=A(2)=5-\sqrt5<2.77,
\]
and
\[
\max_{\substack{g\ge1\\c\ge2}}B(g,c)
=B(2,2)=27-7\sqrt5<12.
\]
This proves Lemma 4 for all parameters:
\[
t+1<12\varphi^n.
\]

**PROVED after that repair — conclusion of (b), lines 108–112.**

Put \(h=\lfloor k/2\rfloor\). Lemma 4 and monotonicity of \(m_t\) give
\[
\begin{aligned}
(\ln\varphi)d_k
&\ge \ln((h+1)!)+(k-1-h)\ln(h+1)-(k-1)\ln12\\
&\ge k\ln(h+1)-h-(k-1)\ln12\\
&\ge k\ln k-k\left(\ln2+\frac12+\ln12\right).
\end{aligned}
\]
The coefficient is
\[
\frac{\ln2+\frac12+\ln12}{\ln\varphi}
=7.6433155604\ldots<7.7.
\]
Consequently
\[
d_k\ge k\log_\varphi k-7.7k,
\qquad
d_k=k\log_\varphi k+O(k).
\]

**3. Relaxed search and finite values**

**PROVED — relaxation direction, lines 116–118.**

Every admissible bar configuration induces a feasible assignment of first-contact heights to labels, with the same deficiency. Therefore
\[
r_k\le d_k\le D_k.
\]
A relaxed optimum need not be realizable by bars. Equality \(r_k=D_k\), together with the construction, is sufficient to establish \(d_k=D_k\).

The first-unsatisfied-row search is exhaustive for finding the relaxed optimum. Given any optimal height assignment, at each first unsatisfied row \(t\), choose a witnessing pair among its labels activated by height \(t\), and add the missing members. Each added label is activated no earlier than in the original assignment, so its cost does not increase. No label is charged twice. The resulting search path is feasible and has cost at most \(r_k\); conversely every completed path is a feasible assignment.

**PROVED — pruning and state representation in `relax.cpp`, lines 13–20.**

For a state with \(m\) labels, every completion must have at least \(\nu(i)\) labels active by row \(i\). Hence its additional cost is at least
\[
\sum_{i\ge t}\max(0,\nu(i)-m).
\]
This makes the pruning bound admissible.

Remembering only \((U,W)\) and its least accumulated cost is valid: future row conditions and future available labels depend only on these sets. The code enumerates the cases of adding either missing member of a pair or both missing members.

**Numerical result:** I rebuilt the submitted source and reran it for all \(2\le k\le60\). All **59 output lines were byte-identical** to the frozen `relax.txt`, with
\[
r_k=D_k
\]
throughout. No state limit was reached.

The complete serial rerun took **58.411 seconds**. Peak child RSS was **496,500,736 bytes = 473.5 MiB**, below the requested memory ceiling.

**PROVED — direct-bar search design in `dk.cpp`, lines 12–21.**

The finite start-coordinate ranges cover every bar with a nonempty intersection with \(R_k\). Bars meeting \(B_0\) are excluded, and compatibility inside \(R_k\) is tested correctly. Branching on a presently empty window is exhaustive because every completion must add a bar meeting it.

Deficiency is monotone under adding bars, and the occupied-cell set determines both deficiency and future compatibility. Thus the pruning and occupied-set memoization are valid. The 704-bit representation is sufficient through \(k=20\), where \(|R_k|=590\).

I audited this code but did not rerun its original search. Instead, I checked its reported values with a separate direct-bar implementation.

**Independent numerical verification.**

My program, `independent_cells.py`, constructs all distinct nonempty clipped bars directly from cells and offsets, rejects bars meeting \(B_0\), and branches on the first empty horizontal window. It uses neither Lemma 1 nor the label relaxation, and has no Fibonacci lower-bound pruning. It exhaustively rules out deficiency below \(D_k\); the separately checked construction supplies the matching upper bound.

It completed for every \(2\le k\le20\). The requested additional range was:

| \(k\) | \(d_k=D_k\) | Occupied-set states | Elapsed seconds |
|---:|---:|---:|---:|
| 10 | 35 | 1,305 | 0.148 |
| 11 | 40 | 1,462 | 0.198 |
| 12 | 45 | 1,492 | 0.241 |
| 13 | 51 | 1,515 | 0.282 |
| 14 | 57 | 1,597 | 0.354 |
| 15 | 63 | 1,813 | 0.479 |
| 16 | 69 | 4,955 | 1.713 |
| 17 | 75 | 24,010 | 9.667 |
| 18 | 81 | 36,339 | 16.277 |
| 19 | 87 | 44,588 | 21.806 |
| 20 | 93 | 47,498 | 26.028 |

Total elapsed time for \(k=10,\ldots,20\), including candidate generation, was **77.193 seconds**. Peak RSS across the independent runs was **32,145,408 bytes = 30.65625 MiB**.

Programs and logs are retained in the designated working folder: `independent_cells.py`, `independent_cells*.jsonl`, `audit.py`, `audit.txt`, `rerun_relax.py`, `relax_rerun.txt`, and `relax_timing.jsonl`.

The environment denied the scheduling adjustment requested by `nice -n 15` with `setpriority: Operation not permitted`; `nice` nevertheless executed the child processes. No permission workaround was attempted.

**4. Consequences for \(t(k)\)**

**CORRECT — NOTE.md, lines 30–39.**

The denominator is decreasing in \(d_k\), so the verified equality gives
\[
t(k)\ge\frac{3k}{2k^2+2k-1-D_k},
\qquad 2\le k\le60.
\]

I recomputed the comparisons using exact rational arithmetic. Within \(10\le k\le60\), the new bound strictly exceeds both earlier general bounds exactly for
\[
10\le k\le55,\qquad k=57,59.
\]
The exceptions are \(56,58,60\), where Theorem 6 is stronger.

All entries of the displayed table are correct to four decimal places:

| \(k\) | Theorem 1(a) | Theorem 6 | New bound | Upper bound |
|---:|---:|---:|---:|---:|
| 10 | 1.4925 | 1.2881 | 1.6304 | 1.9802 |
| 20 | 1.4981 | 1.4410 | 1.6086 | 1.9950 |
| 30 | 1.4992 | 1.5026 | 1.5920 | 1.9978 |
| 40 | 1.4995 | 1.5358 | 1.5795 | 1.9988 |
| 50 | 1.4997 | 1.5566 | 1.5694 | 1.9992 |
| 60 | 1.4998 | 1.5709 | 1.5623 | 1.9994 |

These are bounds on \(k\,t(k)\).

**PROVED — asymptotic limitation, line 41.**

Define the scaled lower bound
\[
L_k=\frac{3k^2}{2k^2+2k-1-d_k}.
\]
Using the proved asymptotic for \(d_k\),
\[
\begin{aligned}
L_k
&=\frac32\left(1+\frac{2k-1-d_k}{2k^2}\right)^{-1}\\
&=\frac32+\frac34\frac{\log_\varphi k}{k}+O(1/k).
\end{aligned}
\]
Thus \(L_k\to3/2\). Even exact knowledge of every \(d_k\) cannot make this particular bound yield an asymptotic constant greater than \(3/2\).

This does **not** assert that \(k\,t(k)\) converges to \(3/2\). The separate result
\[
\liminf_{k\to\infty}k\,t(k)\ge\frac{28}{17}
\]
remains stronger asymptotically.

The equality \(d_k=D_k\) for all \(k\ge2\) remains a **conjecture**. The verified computational range is exactly \(2\le k\le60\).

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about the working note `NOTE.md` from which Section 8 of version 2 of [AMR-2026-070](../papers/triangular-lattice-bar-packings/paper.md) was written. Its Lemmas 1 to 4 are Lemmas 11 to 14 there, and the results (a), (b), (c) are Theorem 10. "Theorem 6" and "Theorem 1" are those of AMR-2026-070. The programs `relax.cpp`, `dk.cpp` and `independent_cells.py` are `labels.cpp`, `side_bars.cpp` and `side_third.py`; the other files named in the report are not published. The repair of the proof of Lemma 4 is used in the report. The note is not included; the line numbers refer to it. The English text of Section 8 was written after this report; it was reviewed in ANS-666. In the title the request number was replaced by the number of the report, and the name of an internal folder was replaced; nothing else was changed. SHA-256 of the original report: `66bc114ddf18ce086f3ffeb8514668c16e311dfb1748ace1e3fdc86878d2d2b9`.
