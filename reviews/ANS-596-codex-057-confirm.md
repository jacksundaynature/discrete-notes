# Confirmation review: AMR-2026-057

**Overall verdict: CORRECT.** The English text preserves the conclusions established in ANS-590, implements all three requested repairs, and correctly incorporates the shorter regular-graph proof and both strictness remarks. No new **GAP** or **WRONG** item was found.

References below use line numbers in the submitted files. This is a confirmation review, not a new literature or priority assessment.

| Requested item | Verdict | References |
|---|---|---|
| English theorem statements match ANS-590; threshold remains 86 | **CORRECT** | `paper.md`, lines 33–73 |
| Corrected right-cap order, admissibility checks, and old-order control | **CORRECT** | `check_steps.py`, lines 13–15, 50–70 |
| Optimality restricted to orders and odd \(3\le d\le59\) | **CORRECT** | `paper.md`, lines 47–55, 257–261 |
| Numerical/heuristic qualifications; proved lower endpoint \(1/2\); exact example \(500/973\) | **CORRECT** | `paper.md`, lines 67–69, 167, 298–300 |
| Section 3, including the shorter \(w_d\) proof | **CORRECT** | `paper.md`, lines 107–129 |
| Section 5, including the finite certificate and infinite tail | **CORRECT** | `paper.md`, lines 171–253 |
| Rewritten `bounds.py`, for its documented invocations | **CORRECT** | `bounds.py`, lines 10–73 |
| Both statements excluding equality | **CORRECT** | `paper.md`, lines 129, 251 |

**1. Theorem statements and scope — CORRECT**

Theorems 1.1–1.5 agree with the results established in ANS-590. In particular:

- Theorem 1.4 states minimum degree at least **86**. The improvement to 45 is not included.
- Theorem 1.2’s explicit additive term \(+d\) is justified by line 127: the initial and terminal pieces each contribute at most \(d/2\).
- The asymptotic upper coefficient is \(\varphi=(\sqrt5-1)/2\), and the proved graph lower endpoint is \(1/2\).
- Optimality of the regular-graph coefficient is claimed only for bounds holding for every admissible order, for odd \(3\le d\le59\). Line 55 explicitly excludes a claim of optimality for expected time at fixed \(d\).

The README accurately reflects these distinctions.

**2. The three requested repairs — CORRECT**

**(a) Right-cap order.** `check_steps.py`, line 66, now uses
```python
[B[0], B[3], B[1], B[2]] + B[4:]
```
and retains the old order as a control.

The correction is valid. In the right cap, \(B[0]\) is informed through the incoming bridge; \(B[3]\) is adjacent to \(B[0]\); both \(B[1]\) and \(B[2]\) are adjacent to \(B[3]\); and every remaining vertex has an earlier neighbour. The old order fails at its second cap vertex because \(B[0]B[1]\) is absent.

Lines 13–15 check both that each tested order is a permutation and that every vertex after the first has an earlier neighbour. The rerun recorded **4,581 admissibility checks with zero failures**, and **four failures in four old-order controls**.

My independent edge-set construction additionally confirmed corrected admissibility and old-order failure for all **29 odd degrees \(3,\ldots,59\)**.

**(b) Optimality.** The statement at lines 53–55 has exactly the requested range and interpretation. The admissible chain construction in Section 6 gives
\[
\frac Fn\longrightarrow \frac{d f_d(1)}{2(d+1)}.
\]
The exact computation \(w_d=f_d(1)\) for \(2\le d\le60\) supplies the claimed sharpness for odd \(3\le d\le59\). The expected-time lower bound is stated separately.

**(c) Numerical and exact lower observations.** Line 300 explicitly labels \(0.533044\), the proposed transfer to graph orders, and the approximately \(0.594\) limitation as **numerical and heuristic**. Lines 69 and 299 retain \(1/2\) as the proved graph lower endpoint.

The weighted-tree example at line 167 is exact. Independently constructing its 41 unit-weight hubs and 40 leaves of weight \(13/100\) gives
\[
\sum_j s_j=\frac{231}{5},\qquad
\sum_i\frac1{B_i}=\frac{3300}{139},
\]
hence
\[
\frac{\sum_i1/B_i}{\sum_j s_j}
=\frac{500}{973}>\frac12.
\]
This proves the stated limitation for the weighted-tree inequality; the text does not present it as a proved graph lower bound.

**3. Section 3 and the shorter regular-graph proof — CORRECT**

The window and endpoint argument at lines 107–116 correctly proves Theorem 1.1.

For the replacement proof, put \(C_m=m(d+1-m)\ge d\). On \(1\le\beta\le d/2\),
\[
f_d(\beta)=\frac1\beta+\sum_{m=1}^d\frac1{C_m-\beta}
\]
is convex. For \(\beta\ge d/2\),
\[
f_d(\beta)\le\frac2d+\frac{4H_d}{d+1}.
\]
At the other endpoint,
\[
f_d(1)\le1+\frac{2dH_d}{d^2-1}.
\]
Using \(2H_d\le d+1\), valid from \(d=2\) onward, both bounds are at most \(2+2/d\). Therefore
\[
w_d\le\frac{2(d+1)}d
\]
for every \(d\ge2\), without a finite table.

Keeping the sharper endpoint expressions also gives
\[
1\le w_d\le1+O\!\left(\frac{\log d}{d}\right),
\]
so the coefficient in Theorem 1.2 tends to \(1/2\). The calculation \(w_3=7/3\), and therefore coefficient \(7/8\), is correct.

**4. Section 5 and `bounds.py` — CORRECT**

The English version correctly preserves the small-cut separation, degree control, selected-edge reduction, and ordinary-window estimates. Empty small-cut sets cause no problem: their contribution is zero.

In Section 5.2,
\[
\varepsilon=\frac2{25},\qquad
\varphi_+=\frac{6181}{10000},\qquad
\gamma=\frac{317}{1200}
\]
are consistent. Conditions (5.4)–(5.6) correctly cover every interval length. For the long intervals, the ceiling defining \(N\) indeed implies
\[
s\ge(N+1)(\delta+1).
\]

`bounds.py` implements these conditions conservatively. Its integer formula rounds reciprocals upward to multiples of \(10^{-20}\); all comparisons are exact. Floating-point conversions occur only in printed displays. The finite search defining \(w_\delta\) is sufficient because beyond the largest \(C_m\), the objective is \((\delta+1)/\beta\), which decreases.

For the infinite tail, the difference formula at line 249 is correct:
\[
\frac{K+8H_{\delta+1}}{\delta+2}
-\frac{K+8H_\delta}{\delta+1}
=
\frac{8-K-8H_\delta}{(\delta+1)(\delta+2)}<0,
\qquad K=\frac1\varepsilon+\frac53.
\]

My separate verifier, importing no submitted program, confirmed:

| Exact check | Range or count |
|---|---:|
| Short-interval conditions | 76,860 |
| Long-interval conditions | 630 |
| Degrees covered by the finite certificate | \(86\le\delta\le400\) |
| Tail condition | \(\delta=401\) |
| Lower-degree parameter pairs failing (5.5), without rounding | 1,452 |

The independent positive certificate used upward rounding on a different grid, \(10^{-12}\). The tail value is approximately \(0.166034961<317/1200\); this decimal is diagnostic, while the comparison was exact.

**5. Both strictness remarks — CORRECT**

For regular graphs, the initial piece costs at most \(d/2\), and
\[
\frac d2<d-\frac23\qquad(d\ge2).
\]
Thus the proof has a strict margin, establishing the remark at line 129.

For Theorem 1.4, if \(T\ge1\), replacing \(\varphi\) by the strictly larger \(\varphi_+\) leaves a strict margin. If \(T=0\), there is no small-cut contribution, and
\[
F\le\gamma n-\frac53<n-\frac53.
\]
The remark at line 251 is therefore valid.

**6. Reproduction and limitations**

I ran `run_all.sh` with outputs directed into the designated working folder. It completed with **exit status 0**, reporting:

```text
all checks passed, all controls failed as they should
all outputs are the same as the saved ones
```

The larger-\(\varphi_+\) control produced exactly the stated five failures at degrees \(86,\ldots,90\). All eleven checksum entries also passed.

The independent verifier completed with **exit status 0**, including the checks above, the exact weighted-tree example, and **1,856 internal-block cut identities** across the 29 regular-chain examples.

The graph trials are **numerical corroboration**; the finite inequalities form the **computer-assisted proof**. I did not rerun `explore.py`, so the \(0.533\) and \(0.594\) searches remain unreproduced heuristics in this confirmation.

The requested `nice` priority adjustment was denied. The launched command continued automatically and completed; no alternative priority mechanism was attempted. No fresh literature search or novelty assessment was undertaken.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about an earlier form of the English text of [AMR-2026-057](../papers/push-pull-minimum-degree/paper.md), with 86 in place of 45 in Theorem 1.4; the line numbers and the equation numbers (5.4) to (5.7) refer to that form. Sections 2, 3, 4, 5.1 and 6 of the paper are the same in both forms. After that form Section 5.2 was replaced by the proof for minimum degree 45, and the finite check for 86 was taken out of `bounds.py`; these changes were reviewed in [ANS-597](ANS-597-codex-057-45-confirm.md). The programs and logs written for the review are not included. The name of a folder was removed; nothing else was changed. The names of theorems, sections and programs of the paper in this note refer to version 1 of the paper. SHA-256 of the original report: `e0df358e9cdf825484c2e11fb51c84de459f41119af505f25b1822cdb426a2fe`.
