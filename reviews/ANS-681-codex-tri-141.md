**ANS-681 — Review of the certificate with m = 4 and 141 windows**

| Requested item | Verdict | Finding |
|---|---|---|
| 1. C1, attainment and control | **PROVED** | Independent exhaustive integer verification gives \(T=108682\), six sums \(1000000\), and \(\Lambda_t=190426\). |
| 2. C2 and C3 | **PROVED** | Both bounds and both comparison thresholds are correct. Neither theorem requires hexagonal or symmetric \(Q\). |
| 3. C4 and `pdb.cpp` | **PROVED for the frozen inputs; GAP for unrestricted inputs** | The pruning, tables, packing and layers are sound. Unchecked narrowing of large costs can produce an incorrect answer. |
| 4. `second.py` and `second192.cpp` | **PROVED for the frozen inputs** | Both previous repairs are present and tested. The three-word masks are handled correctly. |

Here **PROVED** includes exhaustive integer computation. Finite computational controls are identified below; no heuristic or floating-point optimization result is used as proof.

**1. Independent verification of C1**

I wrote `independent.cpp`, extending the independent method of ANS-668, before opening `pdb.cpp`, `second.py` or `second192.cpp`.

The program constructs \(Q\) directly from the stated conditions on \(N,s\). Enumeration over \(|a|,|b|\le5\) is exhaustive because
\[
N=a^2-ab+b^2\ge (a^2+b^2)/2.
\]
It obtains exactly **141 windows**. The dual file contains precisely these windows, without duplicates.

Inverting the six incidence conditions of Lemma 5 generates every relevant position, without assuming a coordinate cutoff. The results are:

- **708 relevant positions**, 118 in each \((d,e)\) class;
- all 708 are listed with positive weights: **there are no omitted zero-weight positions meeting \(Q\)**;
- 642 distinct incidence masks;
- every class sum is exactly \(1000000\);
- \(\Lambda_1=\Lambda_2=\Lambda_3=190426\).

Positions outside this generated union meet no window of \(Q\) and cannot improve a cover.

The dual data satisfy, using exact integers,
\[
M=1000,\qquad Y_w\ge0,\qquad
\sum_{w\in H(p)}Y_w\le Mc_p
\]
for all 708 positions. Their total is \(89805164\). Consequently, any completion of an uncovered set \(U\) costs at least
\[
\left\lceil\frac{\sum_{w\in U}Y_w}{1000}\right\rceil.
\]

The independent search branches on the first uncovered window, merges equal masks at their least cost, and frees processed layers. It finds **no cover below 108682**, processing **76,244,639 states**. Its peak live-state count was 14,720,625; internally tracked peak state-allocation bytes, including reallocation allowance, were 703,839,232.

The following attaining cover was extracted from an instrumented checker and then verified independently against all 141 windows:

| \(d\) | \(e\) | \(x\) | \(y\) | Weight |
|---:|---:|---:|---:|---:|
| 3 | 1 | -1 | 0 | 19906 |
| 1 | 0 | -4 | -1 | 17929 |
| 2 | 1 | -4 | -1 | 15092 |
| 3 | 0 | 3 | -3 | 11062 |
| 2 | 1 | 1 | 3 | 11061 |
| 1 | 0 | -1 | 3 | 9757 |
| 1 | 1 | 4 | -1 | 2414 |
| 1 | 0 | 4 | 3 | 2372 |
| 2 | 0 | -2 | -5 | 3732 |
| 1 | 1 | -4 | -5 | 6014 |
| 3 | 1 | -5 | 1 | 6014 |
| 2 | 1 | -6 | -5 | 3329 |

Its exact total is **108682**.

**Sum-preserving control.** Transfer 1000 units from \((3,1,-1,0)\) to \((3,1,-6,-1)\). Their weights become 18906 and 2057. All weights remain nonnegative and all six sums remain unchanged.

The displayed cover contains the donor but not the receiver, so it now costs **107682**. After removing duplicate positions, any cover loses at most 1000 under this change. Thus the control minimum is **exactly 107682**.

**2. C2 and C3**

References: `paper.md:127–144,169–187`; `NOTE.md:15–16`.

Theorem 6 explicitly permits an arbitrary finite \(Q\). Its averaging argument uses the six class sums and the individual window minima, without any shape or symmetry assumption. Likewise, Corollary 7 uses only finitely many windows when taking the union of exceptional null sets. The \(m=4\) argument established in ANS-668 therefore applies unchanged.

Substitution gives, for every \(k\ge2\), with \(q=\lceil k/4\rceil\),
\[
t(k)\ge
\frac{108682k}{1000000q^2+190426(4q+k-1)}.
\]
For \(4\mid k\),
\[
t(k)\ge
\frac{108682k}{62500k^2+380852k-190426}.
\]
Hence
\[
\liminf_{k\to\infty}k\,t(k)\ge
\frac{16\cdot108682}{1000000}
=\frac{54341}{31250}=1.738912,
\qquad
\varrho\ge\frac{54341}{31250}.
\]

For multiples of four, comparison with \(3k/(2k^2+1)\) has the sign of
\[
P(k)=29864k^2-1142556k+679960.
\]
Here \(P(4)<0\), \(P(36)=-1748312\), and \(P(40)=2760120\). Convexity makes it negative throughout \([4,36]\), and it increases thereafter. The improvement occurs **exactly for \(k\ge40\)**.

Comparison with the 57-window bound has the sign of
\[
R(k)=1463910k^2-78663704k+39331852.
\]
Here \(R(4)<0\), \(R(52)=-92768116\), and \(R(56)=224986188\). The same argument gives improvement **exactly for \(k\ge56\)**.

As a separate finite control, exact fractions confirmed both comparisons for every multiple of four from 4 through 10000.

**3. C4 and the implementation**

For any covering family \(F\),
\[
\sum_A f_A(U\cap A)
\le \sum_{p\in F}\sum_A c_p^A
\le M\sum_{p\in F}c_p.
\]
Thus the stated pruning condition is sound for a search seeking weight strictly below \(T\).

The implementation is correct for the supplied instance:

- **Rounded shares — `pdb.cpp:19–21`.** Shares are rounded down, clamped to nonnegative integers, and their total is checked against \(Mc_p\). This exact check makes feasibility independent of floating-point rounding.
- **Tables — lines 22–24.** For the highest set bit of \(U\), every covering position is considered, followed by \(U\setminus H(p)\), a smaller mask. This recurrence computes the required minimum. Equal local masks retain their cheapest share. The \(2^{30}\) clipping is inactive here.
- **Packing — lines 18,25–26.** The seven block sizes are \(21,20,20,20,20,20,20\). Every block-bit label and rank is valid and unique. The largest occupied bits of the three words are respectively **61,61,19**. All 708 packed masks were checked.
- **Layers — lines 25–26,37–39.** A state enters the layer of its least uncovered rank. Covering that window strictly increases the rank. Sorting by mask and cost retains the cheapest equivalent state; freeing earlier layers is valid.
- **Arithmetic.** The largest position weight is 22971. Rounded shares and table entries have maxima 9753263 and 13246784. Independently, table additions are bounded by \(22\cdot22971000=505362000<2^{31}\). Successor costs are at most 131653 for the tested thresholds. Rank values fit `uint8_t`, including sentinel 255; products and aggregate bounds fit signed 64-bit integers.
- **Required coefficient checks — lines 16–21.** \(M<1\) and negative dual coefficients are rejected. Negative position costs also fail the checked budget inequality for these arithmetic ranges. All three rejection controls were reproduced.

**GAP for unrestricted inputs.** Lines 13 and 38 use `int w` and `(int)w` without range validation. A two-window input with one compulsory singleton position per window, each costing \(2^{31}\), \(M=1\), zero dual coefficients, and \(T=2^{32}+1\), reports **“least weight 0”** although the true minimum is \(2^{32}\). This was reproduced.

Repair: validate arithmetic ranges before conversion, or use checked 64-bit state costs and table arithmetic. Block sizes, indices and rank permutations also need explicit validation for untrusted input. These deficiencies do not affect the frozen instance.

**4. The second checker and reproduced executions**

References: `second.py:23–42`; `second192.cpp:8–16`.

Both ANS-668 repairs are present:

- line 39 requires \(M>0\) and nonnegative dual coefficients;
- line 42 requires successful child termination.

Controls with \(M=0\), a negative dual coefficient, and a child exiting with status 7 were all rejected.

All **708 geometric position keys and masks** agree with the independent enumeration, establishing completeness of the finite geometric range.

The 192-bit implementation correctly uses word `i>>6` and bit `i&63`; its 24 byte tables cover all three words. First-set-bit selection tests words before calling `ctz`. Twenty singleton-cover controls passed at sizes \(1,63,64,65,127,128,129,141,191,192\), testing both strict rejection and attainment.

Local capped copies reproduced:

| Checker | Threshold | Result | Processed states |
|---|---:|---|---:|
| `pdb` | 108682 | No cheaper cover | 29876427 |
| `pdb` | 108683 | Minimum 108682 | 29893631 |
| `second192` | 108682 | No cheaper cover | 87575742 |
| `second192` | 108683 | Minimum 108682 | 87625833 |

All nine copied files match the frozen originals byte for byte. The 141-window cases were run individually, with at most two substantial computations concurrently and internal allocation limits. `runpdb.py` used a local Lemma 5 incidence adapter, checked against every independent pattern.

`runpdb.py:21` and `check.sh:4` do not propagate child failure as a failing top-level status; their printed child statuses must be inspected. Priority reduction was denied by the sandbox; the launched computations nevertheless ran. No peak-RSS claim or literature search is made.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about a working note in Japanese (`NOTE.md`, not included) with the second certificate for m = 4 of version 3 of [AMR-2026-070](../papers/triangular-lattice-bar-packings/paper.md); `paper.md` is version 2 of that report. The files `cert_141.txt`, `dual_141.txt`, `pdb.cpp`, `runpdb.py`, `second.py`, `second192.cpp` and `independent.cpp` are `windows_141.txt`, `windows_141_dual.txt`, `windows_blocks.cpp`, `windows_blocks.py`, `windows_second.py`, `windows_second.cpp` and `windows_fourth.cpp` in the folders `data` and `programs` of the report. After the report tests of the ranges were added to `windows_blocks.cpp` and `windows_second.cpp`, `windows_blocks.py` was rewritten and now passes on the exit status, and the failing input is a control in `run_checks.sh`. The line numbers refer to the files before these changes. The other files named in the report are not published. The English text of version 3 was written after this report and was not reviewed. The title was added; nothing else was changed. SHA-256 of the original report: `425226dbc86a6bea28aff7b627d06da0047e2d86d8cb23a5ba764e00a0d0fa9a`.
