**ANS-668 — Review of the certificate with m = 4 and 111 windows**

| Requested item | Verdict | Finding |
|---|---|---|
| 1. C1: certificate and attained minimum | **PROVED** | Independent exact computation gives minimum **106975**, all six sums **1000000**, and all three \(\Lambda_t=\mathbf{150111}\). Zero-weight positions are included. |
| 2. Lemma 5, Theorem 6, C2 and C3 | **PROVED** | They apply to \(m=4\), including \(4\nmid k\) and \(2\le k\le4\). |
| 3. C4: segment problem | **PROVED** | The real-coordinate formulas, half-area regions and null-set argument apply to \(m=4\). |
| 4. C5: comparisons | **PROVED** | All stated comparisons are correct, interpreting 78 and 147 as the starts of uniform tails. |
| 5. Supplied checking programs | **PROVED for the frozen inputs; GAP in general input validation** | Enumeration, pruning and state merging are sound for these files. The second checker omits essential validation of \(M\); an explicit failing control is given below. |
| 6. Wording about method limits | **PROVED as a qualified numerical description** | Found covers give a relaxation whose optimum is an upper bound. The printed floating-point values are not certified bounds or proofs of optimality. |

Here **PROVED** includes computer-assisted proofs using exhaustive integer computation. Finite geometry checks are reported with their tested ranges. The exploratory LP values remain **numerical**, and the prediction in `NOTE.md`, line 37, remains **heuristic**.

**1. Independent verification of C1**

References: `NOTE.md`, line 7; `paper.md`, lines 127–132.

I wrote `independent.cpp` and `geometry_and_control.py` before opening `windows_any.cpp`, `second.py` or `second.cpp`. Before that first opening, the independent search proving that no cover has weight below 106975 had completed, and the independent geometry checks had run. Subsequent changes added complete witness output and audit exports.

The independent program constructs \(Q_3\) directly as
\[
Q_3=\{(t,u-2v_{t,x},w-2v_{t,y}):
 |u|,|w|,|u-w|\le3\}.
\]
It has exactly 111 distinct windows.

To avoid an assumed coordinate cutoff, I generated all positions meeting each window by inverting Lemma 5. For a window \((t,i,j)\), the complete possibilities are the following integer intervals, separately for both values of \(e\).

| \(d,t\) | Allowed coordinates |
|---|---|
| \(1,2\) | \(i-m+1\le x\le i,\quad j\le y\le j+m-1\) |
| \(1,3\) | \(j\le y\le j+m-1,\quad i-j+y+e-m+1\le x\le i-j+y+e\) |
| \(2,1\) | \(j-m+1\le x\le j,\quad i\le y\le i+m-1\) |
| \(2,3\) | \(i\le y\le i+m-1,\quad j-i+y+e-m+1\le x\le j-i+y+e\) |
| \(3,1\) | \(i-j\le x\le i-j+m-1,\quad j-m+1\le y\le j\) |
| \(3,2\) | \(i-j-m\le x\le i-j-1,\quad i-m+1-x-e\le y\le i-x-e\) |

Thus every position meeting \(Q_3\) is generated. Positions outside this finite union hit no relevant window and, having nonnegative weight, cannot improve a cover.

The exact enumeration gives:

- **606 positions**, comprising 101 for each \((d,e)\);
- **582 listed positive-weight positions**, all included;
- **24 omitted, zero-weight positions**, four in each class;
- **552 distinct hit masks**, after merging equal masks at their least weight.

The coordinate extrema are:

| \(d,e\) | \(x_{\min},x_{\max}\) | \(y_{\min},y_{\max}\) |
|---|---:|---:|
| \(1,0\) | \(-8,4\) | \(-5,4\) |
| \(1,1\) | \(-7,5\) | \(-5,4\) |
| \(2,0\) | \(-8,4\) | \(-5,4\) |
| \(2,1\) | \(-7,5\) | \(-5,4\) |
| \(3,0\) | \(-5,4\) | \(-7,5\) |
| \(3,1\) | \(-5,4\) | \(-8,4\) |

All six weight sums are exactly \(S=1000000\).

I independently calculated the minimum weight incident to each window, including zero-weight positions. Summing these minima by type gives
\[
\Lambda_1=\Lambda_2=\Lambda_3=150111.
\]

The supplied dual numbers satisfy, with exact integers,
\[
M=1000,\qquad Y_w\ge0,\qquad
\sum_{w\in H(p)}Y_w\le1000c(p)
\]
for **every one of the 606 positions**. The dual file contains exactly \(Q_3\), without duplicate windows, and
\[
\sum_wY_w=87316349.
\]

For any uncovered set \(R\), every completion therefore costs at least
\[
\left\lceil\frac{\sum_{w\in R}Y_w}{1000}\right\rceil.
\]
Indeed, a completion covers every member of \(R\); summing its position inequalities bounds the nonnegative dual sum over \(R\).

My search first includes all zero-weight masks. It then branches over every position covering the first uncovered window. For each covered mask it retains the least cost encountered. This is valid because future choices depend only on that mask, and there are no compatibility restrictions between positions in this certificate problem.

The exact results were:

| Strict threshold | Result | Memoized masks |
|---:|---|---:|
| 106975 | No cheaper cover | 6675346 |
| 106976 | Cover of weight 106975 | 248723 |

The following positive-weight positions form an attaining cover after adding the six zero-weight positions listed below.

| \(d\) | \(e\) | \(x\) | \(y\) | Weight |
|---:|---:|---:|---:|---:|
| 3 | 1 | 1 | 0 | 14339 |
| 1 | 1 | -2 | -1 | 28166 |
| 3 | 0 | -2 | -4 | 9820 |
| 2 | 0 | 0 | -2 | 14339 |
| 2 | 1 | -4 | 0 | 15254 |
| 3 | 1 | -3 | 2 | 9837 |
| 2 | 1 | 4 | 2 | 4080 |
| 1 | 1 | 4 | 3 | 2094 |
| 2 | 1 | -6 | -4 | 3193 |
| 3 | 1 | 2 | -8 | 1223 |
| 3 | 0 | 3 | -7 | 728 |
| 3 | 0 | -5 | 4 | 728 |
| 1 | 1 | 5 | 2 | 1223 |
| 2 | 1 | -1 | 4 | 1951 |

The additional zero-weight positions are
\[
\begin{split}
&(1,0,-8,-5),\ (1,0,-3,4),\ (1,0,0,-5),\\
&(1,0,4,4),\ (2,0,-3,4),\ (2,0,0,-5).
\end{split}
\]
I checked directly that these 20 distinct positions cover all 111 windows and have total weight 106975.

**Sum-preserving control.** Transfer 3000 units from
\[
(3,1,1,0)\quad\text{to}\quad(3,1,-5,-2).
\]
Their weights change from \(14339,1951\) to \(11339,4951\). All six sums remain \(1000000\), and all weights remain nonnegative.

The displayed witness contains the donor and omits the receiver, so its new cost is **103975**. Conversely, after duplicate positions are removed, any cover loses at most 3000 relative to its original cost. Its new cost is therefore at least \(106975-3000\). Thus this control has minimum **exactly 103975**. It does not reuse the original dual as though it were still valid.

**2. Lemma 5 and Theorem 6 at \(m=4\); C2 and C3**

References: `paper.md`, lines 105–125 and 134–144; `NOTE.md`, lines 8–9.

**Lemma 5 — PROVED.** Its derivation uses that \(K=mq\), and that distinct direction vectors have determinant \(\pm1\). There is no step specialized to \(m=2\). The interval endpoints in the table follow from testing the integer intersection point against the two length-\(K\) bars.

The assertions \(e\in\{0,1\}\) also remain valid. In particular, in direction 2 the expression in the proof is
\[
e=\left\lfloor r+s+\frac1q\right\rfloor,
\qquad r,s\in\left\{0,\frac1q,\ldots,1-\frac1q\right\},
\]
whose argument lies between \(1/q\) and \(2-1/q\).

As a separate exact computational check, I compared the table with actual lattice intersections for:

- \(m=4\);
- \(q=1,\ldots,8\);
- every integer \(-2q\le a,b\le2q\);
- all three bar directions and all 111 windows.

This checked **10680 bars and 1185480 bar–window pairs**, with no disagreement.

**Theorem 6 — PROVED.** For \(q=\lceil k/4\rceil\), the longer windows have \(K=4q\ge k\) cells and consequently meet an original bar. Lengthening bars preserves their intersections with windows.

For a fixed residue class of a bar’s starting coordinates modulo \(q\), \(e\) is constant and the map to \((x,y)\) is an affine bijection of \(\mathbb Z^2\). Its linear part is, respectively, the identity, a coordinate swap, or the map \((a,b)\mapsto(a-b,b)\). The contribution of a fixed bar, summed over translations, is therefore \(q^2S\).

A length-\(k\) bar meets a same-direction length-\(4q\) window at exactly \(4q+k-1\) starting positions. The missed-window argument thus gives
\[
q^2Sh+(4q+k-1)\sum_t\Lambda_t h_t\ge T.
\]
With the verified equal values of \(\Lambda_t\) and \(D=kh\),
\[
D\ge
\frac{106975k}{1000000q^2+150111(4q+k-1)}.
\]
Taking the infimum proves **C3**.

This reasoning includes \(q=1\), hence \(k=2,3,4\). At \(q=1\), only some \(e\)-classes occur geometrically; the separate sum condition for every class still gives the required contribution. No divisibility assumption is needed.

For \(4\mid k\), the expression simplifies to
\[
t(k)\ge
\frac{106975k}{62500k^2+300222k-150111}.
\]
Finally, \(q/k\to1/4\), so C3 gives **C2**:
\[
\boxed{\displaystyle
\liminf_{k\to\infty}k\,t(k)
\ge\frac{16\cdot106975}{1000000}
=\frac{4279}{2500}=1.7116.}
\]

**3. Corollary 7 and C4**

References: `paper.md`, lines 171–187; `NOTE.md`, line 10.

**PROVED.** The formulas for real starting points must be those in Section 5. With those formulas, the argument works for \(m=4\) and the new \(Q_3\). There is no identity requiring the integer width to equal 2.

For directions 1 and 2, the coordinates \(r,s\in(0,1)\) used in lines 181–182 have unit absolute Jacobian and
\[
e=\lfloor r+s\rfloor.
\]
The line \(r+s=1\) divides the unit square into two triangles of area \(1/2\).

For direction 3, write
\[
\alpha-\beta=x+r,\qquad \beta=y-s.
\]
This change of coordinates also has unit absolute Jacobian, and
\[
e=\lceil r-s\rceil.
\]
The two regions \(r<s\) and \(r>s\) again have area \(1/2\).

These areas are independent of \(m\). Consequently, the integral of one segment’s certificate weight over translations is exactly
\[
\frac12\sum_{x,y}c(d,0,x,y)
+\frac12\sum_{x,y}c(d,1,x,y)=S.
\]

The null sets require two observations:

1. For each segment start, the excluded conditions that \(\alpha,\beta\), or \(\alpha-\beta\) is an integer give countable unions of lines in translation space.
2. A length-\(m\) window without a transverse crossing must fill a maximal free chord of length \(m\). Its first point is then a chord endpoint. Such translations lie on translates of the existing transverse segments, a set of area zero. A finite-density periodic collection has only countably many relevant segments.

Taking the finite union over \(Q_3\) preserves measure zero. Thus almost every translation gives a cover to which C1 applies.

Scaling by \(m=4\) changes the segment density to \(\varrho/16\). Averaging yields
\[
\frac{\varrho S}{16}\ge T,
\]
and hence **C4**:
\[
\boxed{\displaystyle\varrho\ge\frac{4279}{2500}.}
\]

I also checked the real intersection formulas independently at denominator 7, with starting-point numerators in \([-14,14]\), excluding the three integer-boundary conditions. All **1440 segments and 159840 segment–window comparisons** agreed with the table.

**4. Exact comparisons in C5**

Reference: `NOTE.md`, line 11.

Let
\[
A(k)=\frac{3k}{2k^2+1},\qquad
B(k)=\frac{106975k}{1000000\lceil k/4\rceil^2+
150111(4\lceil k/4\rceil+k-1)}
\]
and let the old Theorem 6 bound, for either parity, be
\[
O(k)=\frac{210k}{510\lceil k/2\rceil^2+
187(2\lceil k/2\rceil+k-1)}.
\]

I compared these using exact fractions for every \(2\le k<3000\).

| Comparison | Exact result |
|---|---|
| \(B(k)>A(k)\), restricted to multiples of 4 | Exactly \(k\ge36\) |
| \(B(k)>A(k)\), uniform tail over all integers in the tested range | Starts at 78; last failure is 77 |
| \(B(k)>O(k)\), uniform tail over all integers in the tested range | Starts at 147; last failure is 146 |
| \(B(k)>O(k)\), restricted to multiples of 4 | Starts at 48; last failure is 44 |
| \(B(k)\) exceeds (a), (d), and the old Theorem 6 bound for \(2\le k\le60\) | Exactly \(52,56,60\) |

There are no equality cases against \(A\) or \(O\) in the tested range.

For multiples of 4, the sign of \(B(k)-A(k)\) is exactly the sign of
\[
P(k)=26450k^2-900666k+557308,
\]
as stated in the note. It is negative throughout \(4\le k\le32\), positive at 36, and increasing thereafter. In particular,
\[
P(32)=-1179204,\qquad P(36)=2412532.
\]

The numbers 78 and 147 denote starts of **uniform tails**, rather than first individual improvements. For example, \(B(36)>A(36)\), and \(B(43)>O(43)\). The wording should retain that distinction.

**5. Audit of the supplied programs**

References: `windows_any.cpp`, lines 17–32; `second.py`, lines 8–41; `second.cpp`, lines 8–15.

**Enumeration and boundary positions — PROVED for these files.**

For the first program, the input has \(n=5\), giving \(R=25\) and the inclusive search box \([-50,50]^2\). This contains every independently generated candidate.

For the second program, the real starting-point representatives from `second.py`, lines 23–28, realize both \(e\)-values for every required \((d,x,y)\). Its physical-coordinate range also contains all 606 candidates.

I exported its geometric patterns and compared them individually with the independently generated patterns. **The position keys and every hit set agree for all 606 positions.** Thus no boundary position or zero-weight position is lost.

**Pruning — PROVED for the actual dual.**

The first program’s test, line 29,
```cpp
co*M+r>(T-1)*M
```
correctly excludes any state whose integer completion cost must be at least \(T\).

The second program’s test, line 13,
```cpp
M*t.c+r>=M*T
```
is also sound. It is slightly weaker when integer rounding would already suffice to exclude a state.

Both checks rely on nonnegative dual coefficients and positive \(M\). I independently verified these hypotheses and every position inequality for the frozen dual.

**State merging — PROVED.**

In both searches, all windows preceding the current index are covered, and adding a position covering the current window strictly advances the first uncovered index.

- `windows_any.cpp` retains the least cost for each covered mask.
- `second.cpp` sorts by uncovered mask and then cost; its `unique` operation retains the least cost for each mask.

The destination layer is strictly later than the layer being traversed, so insertion and squeezing do not invalidate the current traversal. Equal-mask dominance loses no useful state.

**Arithmetic — PROVED safe for these inputs.**

There are 111 mask bits. All shifts are within the capacities of the respective 128-bit representations. The maximum position weight is 30385, \(M=1000\), and the total dual sum is 87316349. Even before rejecting an over-budget successor, the relevant cost-and-dual arithmetic is below \(225000000\), well within signed 64-bit range. Coordinate and index arithmetic is also safely bounded.

**Reproduced executions.**

I compiled local copies with immediate limits of 12000000 live states. The added limits do not alter transitions or pruning and were not reached.

| Program | Threshold | Reproduced result |
|---|---:|---|
| First | 106975 | No cheaper cover; 6356976 processed states |
| Second | 106975 | No cheaper cover; 8274053 processed states |
| First | 106976 | Cover of weight 106975 |
| Second | 106976 | Least weight 106975; 8277828 processed states |
| First, supplied moved-weight control | 106975 | Cover of weight 103976 |
| Second, supplied moved-weight control | 106975 | Least weight 103976; 9408932 processed states |

**GAP: validation of arbitrary pruning input.**

`second.py`, lines 38–39, checks the position inequalities but does not check \(M>0\). This omission can produce a false conclusion.

I replaced the dual header by \(M=0\) and every dual coefficient by zero, leaving the certificate unchanged. The position-inequality assertions pass. At threshold 106976, the second checker then prints:
```text
second program: no family of weight < 106976, states 1
```
This is false: the explicit cover above costs 106975. The first program correctly rejects this input with exit status 3.

The repair is to require
```python
assert M > 0 and all(z >= 0 for z in Y.values())
```
before constructing the solver input.

There is also an error-propagation gap: `second.py`, line 41, ignores the child’s return code. It should require successful completion before reporting the child’s output. Local `second_hardened.py` contains both repairs; it rejects the invalid control and reproduces the valid certificate result.

Finally, the original `second.cpp` has no internal state limit. The original first checker checks its limit only after a layer. The local capped copies address this operational limitation.

These gaps do **not** affect C1: the actual pruning data satisfy all hypotheses, both valid executions completed, and the independent checker proves the result.

**Shared error sources.**

Beyond their common author and dual numbers, both supplied checks:

- obtain the window set from the dual file;
- depend on the same meaning of position labels and certificate weights;
- truncate the geometric enumeration to a finite coordinate range.

Their internal checks alone do not establish that an omitted position outside the chosen range cannot matter. The independent construction of \(Q_3\), inverse enumeration, lattice geometry checks and complete pattern comparison address these shared dependencies.

**6. Limits of the method**

Reference: `NOTE.md`, lines 23–37.

The qualification **[L]**, together with the explanation in line 25, correctly identifies these as floating-point LP results.

For fixed \(m,Q\), normalize each class sum to one. Every actual cover \(F\) imposes the valid inequality
\[
T\le\sum_{p\in F}c(p).
\]
Using only covers already found removes constraints from the full certificate optimization. Therefore the exact optimum of that relaxed LP is an **upper bound** on what any certificate can achieve. Finding all covers, or proving that a found cover is optimal for particular weights, is unnecessary for this direction of inequality.

The numerical qualification remains essential:

- A floating-point solution does not certify the exact relaxed optimum.
- The four-decimal entries are rounded approximations.
- Agreement between a displayed upper estimate and the proved value 1.7116 does not establish optimality.

I did not rerun or certify the exploratory LP table. Its wording is acceptable when read with its stated numerical qualification. A clearer table label would be:

> Approximate upper bounds from floating-point LP relaxations using found covers.

The prediction in line 37 is explicitly marked **[G]** and makes no proved claim about reaching 1.73 or 2.

One minor reference correction: `NOTE.md`, line 35, points to Section 9 of version 2; the sentence about approximately 1.7065 is in **Section 10**, `paper.md`, line 355.

**Reproducibility and limitations**

The working folder contains the independent verifier, geometry and control checks, complete pattern audit, exact comparison program, attaining witness, logs, and capped or hardened local checker copies. The main files are `independent.cpp`, `geometry_and_control.py`, `audit_patterns.py`, `comparisons.py`, and `independent_witness.txt`.

The copied certificate and dual match the frozen originals byte for byte. Their SHA-256 values are:

```text
cert_111.txt
6196d0c8190bbfce64554c405d853e9bab57746c81cd149667c2c2cf12cbebb1

dual_111.txt
e19c5986b4972d966bc02a8f9a3798e7c8813405fb178d4c98583e49de25dff2
```

At most two computations ran concurrently, with internal state limits. The sandbox denied priority reduction and extended timing/resource queries; the computations themselves completed. Those blocked operations were not worked around, and no measured peak-RSS claim is made.

No literature search or novelty assessment was undertaken, as requested.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about a working note in Japanese (`NOTE.md`, not included) with the certificate with 111 windows of version 3 of [AMR-2026-070](../papers/triangular-lattice-bar-packings/paper.md); the larger certificate with 141 windows was found later; `paper.md` is version 2 of that report, and the line numbers refer to a draft of it. The files `cert_111.txt`, `dual_111.txt`, `second.py`, `second.cpp` and `independent.cpp` are `windows_111.txt`, `windows_111_dual.txt`, `windows_second.py`, `windows_second.cpp` and `windows_third.cpp` in the folders `data` and `programs` of the report; `windows_any.cpp` has the same name. `windows_second.cpp` is now a version for more windows. The gap in the validation was repaired in `windows_second.py`, and the failing input is a control in `run_checks.sh`. The other files named in the report are not published. The English text of version 3 was written after this report and was not reviewed. The title was added; nothing else was changed. SHA-256 of the original report: `632090314c8ccc67780741664a8654b77884aa959ba8146150936913b815c6a7`.
