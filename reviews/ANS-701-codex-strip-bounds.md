# ANS-701 — Confirmation review of strip lower bounds and certificate ceilings

> Editorial note (not part of the review): in this copy the number in the title and the name of an internal folder are replaced; the rest is unchanged. `checkk.cpp` is the program `strip_check.cpp` of AMR-2026-070, `NOTE.md` and `SHA256SUMS` belong to the working folder that the reviewer got, and the line numbers **P** belong to a draft of version 4 of `paper.md`. The three certificates are not in this repository; the README of the paper says how to make them.

**Verdict: PROVED, with the three full certificate checks completed successfully.** No mathematical correction is required for the reviewed statements.

| Requested item | Verdict |
|---|---|
| 1. Section 6: accepted potentials imply the infinite-lattice lower bounds | **PROVED** |
| 2. Transition coverage and exact arithmetic in `checkk.cpp` | **ADEQUATE** |
| 3. Unpack and check all three certificates | **Completed: all three exited 0** |
| 4. Proposition 15 | **PROVED**, including independent finite verification |
| 5. Agreement between manuscript and accepted numbers | **ADEQUATE: exact agreement** |

References below use **P** for the supplied version-4 `paper.md` and **C** for the supplied `checkk.cpp`. This is a confirmation review, not a blind reconstruction. The full strip computations use the supplied checker; the separate ceiling computation uses explicit lattice cells.

## 1. Section 6 — PROVED

### Restriction, averaging and density

A maximal plane packing restricts to a strip configuration as defined in **P:207**: bars remain disjoint inside the strip, and every window contained in the strip meets a bar.

For a periodic packing, choose rectangular periods \((L,0)\) and \((0,M)\). Let \(h_d\) denote the number of direction-\(d\) bars per cell. Because both row-weight sums equal \(S\), averaging the strip weight per column over the \(M\) vertical translates gives
\[
S(h_1+h_2+h_3).
\]
Counting diagonal boundary-crossing bars at their first visible column merely changes their horizontal counting position. It does not change this average.

Thus, if every horizontally periodic strip configuration has average weight at least \(\mu\), then
\[
S(h_1+h_2+h_3)\ge\mu.
\]
The covered-cell density is \(k(h_1+h_2+h_3)\), proving
\[
t(k)\ge \frac{k\mu}{S}.
\]
There is no additional factor of the strip height.

### Reachability and potentials

The boundary repair in **P:228** is valid.

Removing bars whose first strip column is negative affects only columns at most \(k-2\). Any subsequently unblocked window contained in the right half-strip must intersect that affected region, so it lies entirely in columns at most \(2k-3\).

Adding such an unblocked window as a bar preserves disjointness. This procedure terminates because all additions occupy previously uncovered cells in a finite region. The resulting half-strip configuration starts at state zero and eventually agrees with the original configuration, including its stored histories.

Consequently, the eventual states of every periodic strip configuration belong to the reachable state set.

Summing the accepted inequalities along \(N\) transitions gives
\[
\sum_{i=0}^{N-1}c_i
\ge N\mu+p(s_0)-p(s_N).
\]
The certificate has finitely many states, so the potential difference is bounded. Dividing by \(N\) proves the required average-weight bound. This establishes Proposition 8, **P:220–230**.

### Smaller states and finite-region comparison

The compression described in **P:250** preserves every genuine transition and its weight. Bar direction and remaining length determine future reservations. A discarded diagonal history cannot constrain a later window contained in the strip.

For the comparison in **P:252**, summing horizontal translates produces strip weights \(a,b_2,b_3\). The map
\[
(x,y)\mapsto(y-x,y)
\]
preserves the strip and exchanges directions 2 and 3. Adding the two resulting inequalities gives weights \(2a,b_2+b_3\), normalization \(2S\), and bound \(2T\). The density ratio is preserved.

## 2. `checkk.cpp` — ADEQUATE

### Every required transition is tested

The relevant checks are:

| Requirement | Source |
|---|---|
| Decode permitted row states | **C:23** |
| Enumerate column fillings | **C:30–35** |
| Include vertical and diagonal bars entering from below | **C:34** |
| Update reservations and uncovered histories | **C:24–27** |
| Require every successor to be listed | **C:28** |
| Test every potential inequality | **C:28** |
| Validate weights and normalization | **C:41–43** |
| Validate certificate length, keys and encodings | **C:44–45** |
| Require state zero | **C:46** |

At an available cell, the recursion includes a horizontal, diagonal or vertical bar, and the uncovered alternative when permitted. At the bottom boundary it also includes every possible negative starting row of a vertical or diagonal bar.

Every genuine strip transition therefore appears in the enumeration. Some reservations for bars that would intersect farther to the right can survive temporarily before their branch dies. This does not omit genuine configurations or invalidate the lower-bound argument.

The certificate need not list exactly the reachable states. Inclusion of state zero and closure under all successors suffice; additional states impose additional inequalities.

The two worker threads have separate recursion storage. Atomic block allocation assigns each listed state to one worker. On a successful run, every listed state is processed.

### Arithmetic is exact and safely bounded

The checker uses integer arithmetic throughout. In particular:

- \(3\le k\le5\), \(k\le H\le12\);
- \(1\le S\le10^8\);
- \(1\le\mu\le HS\);
- potentials are signed 32-bit integers;
- costs and slack calculations use `long long`;
- transition counts use `unsigned long long`.

At most \(H\) bars are charged in a column, each with weight at most \(S\), so
\[
0\le c\le HS\le1.2\times10^9.
\]
Hence
\[
|c+p(t)-p(s)-\mu|
\le HS+(2^{32}-1)
\le5{,}494{,}967{,}295,
\]
far below the signed 64-bit limit.

The row encoding uses at most 60 bits; its largest digit is 31. Hash multiplication uses unsigned arithmetic, where wraparound is defined. Table indices fit their declared types.

The earlier unrestricted-\(\mu\) defect is repaired. I also tested \(\mu=0\), \(9{,}000{,}001\), and \(9223372036854775807\) with \(H=9,S=10^6\); all were rejected with exit code 3 and `bad input: mu`.

## 3. Full certificate checks — completed

All **10 entries** of `SHA256SUMS` matched. All three decompressed file sizes and SHA-256 hashes matched `NOTE.md`.

I compiled the supplied source successfully with:
```sh
c++ -O3 -std=c++17 -pthread -Wall -Wextra -o checkk checkk.cpp
```

The three checks ran sequentially, using the specified arguments:

```sh
./checkk 3 9 180987 1000000 k3h9.pot < w39.txt
./checkk 4 8 102564 1000000 k4h8.pot < w48.txt
./checkk 5 7 66264 1000000 k5h7.pot < w57.txt
```

**Numerical execution results:**

| \(k\) | \(H\) | States | Transitions | Least slack | Exit |
|---:|---:|---:|---:|---:|---:|
| 3 | 9 | 5,714,007 | 1,820,168,772 | 0 | 0 |
| 4 | 8 | 16,491,494 | 3,786,594,256 | 0 | 0 |
| 5 | 7 | 10,917,116 | 1,888,568,976 | 0 | 0 |

Every run reported `OK, t(k) >= k*mu/S`. These counts exactly match **P:246–248**.

The manuscript’s `strip_check.cpp` differs from the checked source only in the executable name in a comment and usage message.

The principal state arrays occupy respectively **135,676,948**, **332,115,656**, and **265,223,120 bytes**, excluding thread stacks and runtime overhead.

**Measurement limitation:** an initial `time -l` wrapper failed because `sysctl kern.clockrate` was denied. I stopped that measurement line. The \(k=3\) checker was subsequently rerun directly and exited 0. No measured peak-RSS claim is made. Neither `nice` nor `ps` was used.

## 4. Proposition 15 — PROVED

The translation maps in **P:424–426** are correct. For each fixed \((d,e)\), their coordinate maps are unimodular, so translations act freely and transitively on its integer position coordinates.

Let \(F\) be the periodic covering family in the proposition. Every translate \(\tau_rF\) covers \(Q\), hence has certificate weight at least \(T\).

Sum over representatives of the \(D\) cosets of \(\Gamma\). For each template \(p_j\), the translations run through its entire \((d,e)\) class exactly once, whose weights sum to \(S\). Therefore
\[
DT\le nS,
\qquad
\frac{m^2T}{S}\le\frac{m^2n}{D}.
\]
If templates duplicate positions, counting with multiplicity only increases the sum because weights are nonnegative. Finite weight support also makes the sums over infinite families well-defined. This verifies **P:428–434**.

### Independent finite verification

My `audit.py` realizes each listed position by an actual bar of length \(mq\), enumerates perpendicular windows sharing its lattice cells, and reduces their indices modulo
\[
\Gamma=\langle(C,0),(A,B)\rangle.
\]
It does not import the supplied ceiling-checking functions.

For **each \(q=2,3,4\)**, the results were:

| \(m\) | \((C,A,B)\) | \(D\) | \(n\) | Covered residues by type | Exact ceiling |
|---:|---|---:|---:|---|---|
| 2 | \((6,2,6)\) | 36 | 16 | \(36,36,36\) | \(16/9\) |
| 4 | \((98,80,1)\) | 98 | 12 | \(98,98,98\) | \(96/49\) |
| 6 | \((289,81,1)\) | 289 | 16 | \(289,289,289\) | \(576/289\) |

Thus every window residue is covered. At each tested \(q\), deleting any one listed position destroyed coverage.

These finite verifications, together with the averaging argument, prove all three ceilings. Their stated scope as limits on Section 4 certificates is correct.

## 5. Manuscript numbers — exact agreement

I checked the complete weight arrays against the symmetric half-arrays in **P:238–240**. Every entry agrees, and both normalization sums equal \(1{,}000{,}000\).

The accepted parameters give exactly
\[
\boxed{
t(3)\ge0.542961,\qquad
t(4)\ge0.410256,\qquad
t(5)\ge0.331320.
}
\]
Indeed,
\[
3(180987)=542961,\quad
4(102564)=410256,\quad
5(66264)=331320.
\]
These are exact terminating decimals, not rounded approximations.

The full executions close the earlier outstanding certificate-verification gap. The checker’s input-range repair is adequate, and no mathematical gap remains in the five requested items.

Reproducibility artifacts retained in the assigned working folder include `audit.py`, `audit.log`, the unpacked certificates, compiled checker, and the three successful run logs.
