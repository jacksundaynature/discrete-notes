**REQ-500 — Independent verification**

**Verdict: PROVED, by an independently checked finite integer certificate.** For maximal packings on the square grid by horizontal and vertical \(1\times5\) bars, the minimum density is
\[
\boxed{\frac5{13}}.
\]
The lower bound holds uniformly for arbitrary plane packings, including nonperiodic ones. A periodic packing attains it. The smaller \(m=4\) certificate is also valid and proves the lower bound \(8/17\).

The transpose cancellation is **CORRECT**. No symmetry assumption on the packing is needed. Historical priority remains **unresolved by the literature search**.

All source line references below refer to the supplied `NOTE_m5.md`.

| Claim | Verdict |
|---|---|
| Labelled-window definition, line 3 | **CORRECT** |
| Periodic upper construction, line 8 | **CORRECT — PROVED** |
| Certificate interpretation and inequality, lines 11–18 | **CORRECT — exhaustive exact verification** |
| Telescoping of \(H,V\), line 21 | **CORRECT — PROVED** |
| Cancellation of \(T\) using the transpose, line 22 | **CORRECT — PROVED**, with explicit boundary estimates below |
| Uniform plane lower bound, lines 23–24 | **CORRECT — PROVED** |
| Periodic averaging identity, line 28 | **CORRECT — PROVED and independently tested** |
| Perturbation controls, line 29 | **CORRECT — reproduced** |
| Smaller \(m=4\) certificate, line 33 | **CORRECT — exhaustive exact verification** |
| Whether \(m=5\) was already settled elsewhere | **GAP in bibliographic knowledge; no earlier settlement located** |

**Independent finite verification.** I wrote the independent checker before reading `check_strip.py` or `count.py`. It uses the labelled-bar definition directly; it does not use the certificate-generation programs or a floating-point optimizer.

The alphabet is
\[
\{.,a,\ldots,a_{m-1},A,\ldots,A_{m-1}\},
\]
with lowercase labels marking successive cells of horizontal bars and uppercase labels marking successive cells of vertical bars.

The checker:

1. Generates every length-\(m\) row satisfying horizontal continuation requirements and containing no \(m\) consecutive empty cells.
2. Determines every vertically compatible ordered pair of rows.
3. Enumerates every compatible triple of rows.

Because the windows have height \(3<m\), they cannot contain a vertical empty run of length \(m\). Thus this enumerates exactly the locally legal windows in the note. Boundary labels remain unrestricted. Every window occurring in a maximal plane packing is included; global extendability of every enumerated window is unnecessary.

For each window, the checker evaluates all four reflections, including the required label reversals, and the label-swapping transpose. Unlisted table entries receive value zero.

**NUMERICAL — exhaustive computation with exact integer arithmetic:**

| Quantity | \(m=5\), \(3\times5\) | \(m=4\), \(3\times4\) |
|---|---:|---:|
| Legal rows | 11,194 | 973 |
| Compatible ordered row pairs | 118,264 | 10,207 |
| Legal windows | **2,137,010** | **154,039** |
| Minimum slack | **0** | **0** |
| Zero-slack windows | **16,436** | **2,021** |
| Negative-slack windows | **0** | **0** |
| \(H\) records | 46,577 | 2,293 |
| \(V\) records | 27,374 | 0 |
| \(T\) records | 3,769 | 4,048 |
| \(\max|H|\) | 19,583,102 | 516,292 |
| \(\max|V|\) | 18,872,247 | 0 |
| \(\max|T|\) | 13,773,767 | 656,193 |

The checked certificates have SHA-256 hashes:

```text
F35_m5.txt
af3013526b8993976cd1cfd0ed3d5d10fa2e2e1ce512720bc47a7e1e5e9cc4ba

F34_m4.txt
d0a9a47aedf2d465551706c68228eca7292fa61288dc35c88ebbaa71c7cdbc6b
```

After completing the independent checks, I inspected and ran the supplied `check_strip.py` on both certificates. Its window counts, minima, and equality counts agreed exactly.

These are exhaustive **NUMERICAL** results. Together with the enumeration-completeness argument and the averaging proof below, they establish a **computer-assisted proof**.

**The transpose cancellation is PROVED.** This supplies a precise version of lines 20–24.

Write \(a=3\), \(b=m\), and let
\[
K=\{1,LR,UD,LR\,UD\}.
\]
Let \(\tau\) denote transpose, including the interchange of horizontal and vertical labels.

For a labelled \(3\times3\) square \(Q\), define
\[
A(Q)=\sum_{g\in K}\bigl(T(gQ)-T(\tau gQ)\bigr).
\]
Conjugation by \(\tau\) permutes \(K\). Consequently
\[
\begin{aligned}
A(\tau Q)
&=\sum_{g\in K}\bigl(T(g\tau Q)-T(\tau g\tau Q)\bigr)\\
&=\sum_{k\in K}\bigl(T(\tau kQ)-T(kQ)\bigr)\\
&=-A(Q).
\end{aligned}
\]
This identity holds for every \(Q\), without requiring any symmetry of \(Q\) or of the packing.

There is a position shift to account for: taking the left \(3\times3\) square after reflecting a \(3\times b\) rectangle selects either its left or its right square. Put
\[
\delta=b-3,\qquad
o_g=
\begin{cases}
(0,\delta),&g\text{ includes }LR,\\
(0,0),&\text{otherwise}.
\end{cases}
\]
Here coordinates are ordered as row, column.

If \(Q_P(z)\) is the \(3\times3\) square of a packing \(P\) starting at \(z\), its actual \(T\)-charge at the rectangular-window origin \(z\) is
\[
t_P(z)=
\sum_{g\in K}
\left[
T\bigl(gQ_P(z+o_g)\bigr)
-
T\bigl(\tau gQ_P(z+o_g)\bigr)
\right].
\]

Let \(B\) be any \(N\times N\) set of window origins and put \(M_T=\max|T|\). Each summand has absolute value at most \(2M_T\). Only two \(g\)'s have nonzero \(o_g\), and
\[
|(B+(0,\delta))\mathbin{\triangle}B|\le2\delta N.
\]
Therefore
\[
\left|
\sum_{z\in B}t_P(z)
-
\sum_{z\in B}A(Q_P(z))
\right|
\le8\delta M_TN.
\]

For the transposed packing \(P^\tau\),
\[
Q_{P^\tau}(\tau z)=\tau Q_P(z).
\]
Summing its inequalities over \(\tau B\), the two unshifted \(A\)-sums cancel exactly. Hence the combined actual \(T\)-charge satisfies
\[
\boxed{
\left|
\sum_Bt_P+\sum_{\tau B}t_{P^\tau}
\right|
\le16\delta M_TN.
}
\]

Thus the “finite position shifts” in line 22 produce a uniform \(O(N)\) error. The cancellation does not require equal numbers of horizontal and vertical bars, periodicity, or \(P=P^\tau\).

For \(H\), each reflected contribution is a difference of the same bounded local function at horizontally adjacent origins, possibly with its sign reversed. Its sum has absolute value at most \(2M_HN\). The corresponding statement holds vertically for \(V\). Across four reflections and both packings,
\[
\boxed{
|\text{combined potential charge}|
\le16(M_H+M_V+\delta M_T)N.
}
\]

**The uniform lower bound is PROVED.** Let \(X\) count covered cells in the \(N\times N\) box \(B\), and let \(C_P(z)\) count covered cells in its \(a\times b\) window starting at \(z\).

Translation of an indicator function gives
\[
\left|
\sum_{z\in B}C_P(z)-abX
\right|
\le ab(a+b-2)N.
\]
Indeed, for an offset \((i,j)\), the corresponding translated-box sums differ by at most \(2(i+j)N\); sum this over the \(ab\) offsets. The same estimate holds for \(P^\tau\) over \(\tau B\), with the same \(X\).

Adding the verified nonnegative inequalities over both sets of origins yields
\[
0\le
2Dab(qX-pN^2)+E,
\]
where
\[
|E|\le
\left[
2Dqab(a+b-2)
+16(M_H+M_V+\delta M_T)
\right]N.
\]
Consequently
\[
\boxed{
X\ge\frac pqN^2-
\left[
a+b-2+
\frac{8(M_H+M_V+\delta M_T)}{Dqab}
\right]N.
}
\]

For the supplied \(m=5\) certificate this gives, for example,
\[
\boxed{X\ge\frac5{13}N^2-2714N.}
\]
The constant is independent of the packing and the box position. This proves the claimed lower-density bound even for nonperiodic packings.

For the smaller \(m=4\) certificate, exactly the same argument gives
\[
\boxed{X\ge\frac8{17}N^2-235N.}
\]
In particular, the absence of a \(V\) table causes no problem.

On a periodic configuration, all translation boundary errors vanish when summing over a period. The combined \(T\)-sum vanishes exactly. Taking the arithmetic mean over the origins of both \(P\) and \(P^\tau\) therefore gives
\[
\boxed{\operatorname{mean}(s)=Dab(q\rho-p),}
\]
which verifies line 28 with its stated normalization.

**The upper construction is PROVED.** For \(m=5\), define
\[
t(r,c)=c+5r\pmod{26}.
\]
Start a horizontal bar at every cell with \(t=0\), and a vertical bar at every cell with \(t=5\).

Their respective covered residue sets are
\[
H=\{0,1,2,3,4\},\qquad
V=\{5,10,15,20,25\}.
\]
The sets are disjoint, and every residue in either set determines its unique bar start and position within that bar. Thus the prescribed bars do not overlap.

Horizontal traversal reads the following cyclic labelled word:
```text
abcdeA....B....C....D....E
```
It contains no five consecutive empty cells.

Vertical traversal adds five to \(t\). Since \(5^{-1}\equiv21\pmod{26}\), the occupied indices along this cyclic traversal are
\[
\{0,1,2,3,4,5,6,11,16,21\}.
\]
Again, every empty run has length at most four. Every possible additional bar is therefore blocked.

The period lattice
\[
L=\{(r,c)\in\mathbb Z^2:c+5r\equiv0\pmod{26}\}
\]
has index \(26\). There is one horizontal and one vertical bar modulo \(L\), so the density is
\[
\frac{2\cdot5}{26}=\frac5{13}.
\]
Combining both bounds proves the requested minimum.

**NUMERICAL — independent construction check:** On the \(26\times26\) torus, the direct-placement verifier found 52 disjoint bars covering 260 of 676 cells and checked every possible additional bar. Removing any one of the 52 bars caused maximality to fail.

The analogous \(m=4\) construction was also checked: 34 bars cover 136 of 289 cells on the \(17\times17\) torus, giving \(8/17\).

**Controls and comparison.** A separate Python evaluator, using direct bar placements and string-valued table lookups, checked the periodic identity for the extremal construction and six independently generated greedy maximal torus packings for each \(m\).

The \(T\)-charge need not vanish on one packing alone. For example, for an independently generated \(10\times17\), \(m=5\) packing, the total \(T\)-charges were
\[
5\,427\,001\quad\text{and}\quad-5\,427\,001
\]
for the packing and its transpose. The horizontal and vertical potential sums vanished separately. The paired slack sum equalled the density expression exactly.

The independent exhaustive checker also rejected the following one-unit coefficient changes:

| Certificate | Change | Negative windows |
|---|---|---:|
| \(m=5\) | \(H(\texttt{...a...A...B})\gets H-1\) | 4 |
| \(m=5\) | \(T(\texttt{...abcA..})\gets T+1\) | 6 |
| \(m=4\) | \(H(\texttt{..a..AcdB})\gets H-1\) | 8 |
| \(m=4\) | \(T(\texttt{d..A..B..})\gets T+1\) | 20 |

Increasing the target ratio by \(10^{-6}/q\), with the corresponding exact scaling, made all 50 tested equality windows negative for each certificate.

Running the supplied checker reproduced its own controls: four negative equality windows for its \(m=5\) coefficient perturbation, 88 for its \(m=4\) perturbation, and 50/50 negative windows for each increased-density control.

**Literature: no earlier \(m=5\) settlement was located; novelty is not established.** The searches were conducted on **2026-12-24 JST**.

- Goddard’s 1995 paper, §4, explicitly conjectures \(2m/(m^2+1)\). For \(m=5\), its stated improved general lower bound is \(5/14\), below the conjectured \(5/13\). Thus that paper does not prove the present equality. [Goddard, *Mistilings with Dominoes*](https://people.computing.clemson.edu/~goddard/papers/dominoMistiling.pdf).
- The authors’ preprint underlying Walzer–Axenovich–Ueckerdt’s 2014 paper explicitly defines copies by translation and excludes rotations. Its single-polyomino bounds therefore do not settle the problem with both bar orientations allowed. The inspected results do not establish the present equality. [Authors’ preprint](https://iag.math.kit.edu/downloads/discrete-math/MA-papers/a-walzer-ueckerdt-clumsy-domino.pdf).
- Miller–O’Connor–Shank’s published 2024 paper discusses Goddard’s formula in §3.1 but studies finite boards whose dimensions depend on the polyomino’s area. Its straight-bar theorem concerns that finite-board problem and does not establish the infinite-plane \(m=5\) equality. [*Clumsy Packing of Polyominoes in Finite Space*](https://journals.calstate.edu/pump/article/download/3638/3429/).
- Web searches included `"mistiling" "5/13"`, `"Goddard" "5/13"`, `"clumsy packing" "5/13"`, maximal bar-packing searches, and searches using “pentomino.” Searches restricted to arXiv and OEIS located no relevant earlier settlement.
- GitHub issue and all-state pull-request searches in both `the-omega-institute/trureturing` and `lefttosolve2/open-math-agents`, using `mistiling` and `"clumsy packing"`, returned no matches.
- Walzer’s 2012 bachelor’s thesis, *Clumsy packings in the grid*, was not located for direct inspection. Its contents remain an explicit bibliographic gap.

The supported historical statement is therefore **“no earlier settlement was found in the inspected sources and searches.”** A claim that this is the first proof would require further bibliographic evidence.

**Reproducibility and limitations.** The independent programs are `check_labelled.cpp` and `periodic_checks.py`; `tight5.txt` and `tight4.txt` contain the independently enumerated equality windows. They remain in the designated working folder.

The principal commands are:

```sh
c++ -O3 -std=c++17 -Wall -Wextra check_labelled.cpp -o check_labelled

./check_labelled <frozen>/cert/F35_m5.txt tight5.txt
./check_labelled <frozen>/cert/F34_m4.txt tight4.txt

python3 -B periodic_checks.py <frozen>/cert/F35_m5.txt tight5.txt
python3 -B periodic_checks.py <frozen>/cert/F34_m4.txt tight4.txt
```

The ancillary \(m=3\) floating-point value and \(m\ge6\) count in lines 36–37 were not independently reproduced and are not used in either proof.

The requested `nice -n 15` invocations reported `setpriority: Operation not permitted`, but continued executing their checkers. No permission workaround was attempted.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a note (`NOTE_m5.md`, not included), written before the text of [AMR-2026-037](../papers/goddard-bar-packings/paper.md). The two certificates are the subject of Section 7 of the paper; the table T is called W there. The files `F35_m5.txt` and `F34_m4.txt` are [`certificate_5_13.txt`](../papers/goddard-bar-packings/data/certificate_5_13.txt) and [`certificate_8_17.txt`](../papers/goddard-bar-packings/data/certificate_8_17.txt), with the hashes given in the report. The program `check_strip.py` in the folder of the paper was rewritten after the report. The programs written for the review are not included. The report above is unchanged. SHA-256 of the original report: `0b7ca6880520d2344a544433a0438f67df696da03ddfb833fdb5e0417f753a68`.
