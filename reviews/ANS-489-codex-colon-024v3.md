# REQ-489 — Confirmation review of AMR-2026-024, version 3

**Verdict: CORRECT on all four requested mathematical checks.**

The repairs from ANS-464 are correctly incorporated. Proposition 8.1, Theorem 8.2, Corollaries 8.3–8.4, and Theorem 1.3 are **PROVED**, with a certified finite computation for the small-core cases. The new second program has valid rounding-error control. No mathematical repair is required; one program comment needs a wording clarification.

References below are to the frozen version’s `paper.md` and named programs.

## 1. Sections 8.1–8.3

| Claim or step | Reference | Verdict |
|---|---|---|
| Proposition 8.1 and individual rate bounds | `paper.md`, lines 578–600 | **CORRECT** |
| Slot assignment and clipped values \(w_s\) | Lines 604–616 | **CORRECT** |
| Smallest-product comparison and location of losses | Lines 618–624 | **CORRECT** |
| Factorial estimate and implication of (8.1) | Lines 626–638 | **CORRECT** |
| Hand proof for \(m\ge11\), including rational endpoint bounds | Lines 642–667 | **CORRECT** |
| Definition of “bounds” and Lemma 8.5 | Lines 679–691 | **CORRECT** |

For Proposition 8.1, if \(a\) selected stages occur after core completion, their remaining-leaf counts are distinct positive integers. The other selected scaled rates are at least \(M\). Consequently
\[
\prod_{k\in J}DA_k\ge a!M^{j-a}\ge j!
\qquad(j\le M).
\]
The initial-leaf reduction preserves all rates: exchanging the first leaf with its core neighbour preserves the first rate \(1\) and every subsequent occupied set.

The repaired definition
\[
w_s=\min\{s,\kappa p(m-p)\}
\]
at line 613 is essential and correctly used. Every genuine reduction satisfies
\[
s>w_s=\kappa p(m-p)\ge\kappa M>\theta,
\qquad \theta=\kappa(M-1).
\]
Thus both endpoints of every reduction lie above \(\theta\). The smallest products through the entire \(\theta\)-block remain unchanged; the factor \(\lambda\) is needed only afterwards.

The factorial estimate and the reduction to
\[
F(x)=\ln\lambda+
x\left(1+\ln\frac{M-1}{d_2}\right)
-\frac12\ln(1+x/d_2)
\]
are correct. Condition (8.1) gives \(F(c_2)\ge0\) and \(F'(x)\ge0\) for \(x\ge c_2\), so \(F(C')\ge0\).

For Section 8.3, the estimate for \(\lambda\), the displayed second derivative, concavity, and endpoint monotonicity are correct. At \(M=10\), the stated bounds are indeed
\[
G(1)>\frac{19}{66},
\qquad G(10)>\frac1{12}.
\]
The bound \(\ln2<25/36\) follows, for example, by bounding the tail of
\[
\ln2=2\sum_{r\ge0}\frac{3^{-(2r+1)}}{2r+1}.
\]
This part is a hand proof, independent of numerical logarithm evaluations.

Lemma 8.5 correctly compares products of the \(j\) smallest entries after union with any other list. Its application uses the lower bounds \(L,K\), with \(u\le L\le K\); it makes no unsupported ordering assertion about the actual paired stages.

## 2. Section 8.4 and the consequences

### Case table

**CORRECT.** The table at lines 695–708 matches `certify.py`, lines 77–104, and `pendant_product_second.py`, lines 17–29.

In particular:

- For \(p_0=1\), the \(p=1\) core stage remains in its reserved slot, and the paired indices satisfy \(R\le M-1\).
- For \(2\le p_0\le M\), exactly \(k=\min(t,p_0-1)\) pre-\(h\) core stages are displaced, choosing the smallest \(pb\). The remaining paired stages have the required indices \(1\le R\le t-k\).
- The remaining pre-\(h\) stages admit the slot bound \(s\le r_0+\min(M,b+t)\), which gives (8.3).
- For \(p_0=m\), there are only \(c_1=D-M\) base slots; the \(M\) core stages are extras.
- For \(p_0=m,R_0=0\), every non-\(h\) leaf is born while \(h\) is unoccupied, so \((M+r)/d_2\) is valid.

The certified sign computation confirms exactly the 18 exceptional pairs printed at line 675.

### The “all \(D\)” argument

**CORRECT**, at lines 716–730.

The normalized paired bound \(X_R/D\) is nondecreasing in \(D\). On the interior branch this follows from the increase of \(\alpha\); on the boundary branch, \(\ell+\alpha=x_0+R/d_2\) is constant and \(\ell\) decreases. The branches meet continuously. The other extras and the loss factors are also nondecreasing.

Here are explicit bounds explaining the uniform tail calculation. Freeze the extras and loss factors at \(D_0\), and write
\[
N_0=D_0+C',\qquad z_0=D_0/N_0,
\qquad \delta\in\{0,M\}
\]
for the missing-slot count. For \(e>0\), every later selection containing \(e\) frozen extras satisfies
\[
w\ge
\max\left(
0,\,
\min(y_e,1-\delta/D_0)z_0-\frac1{N_0}
\right).
\]
Its upper bound is \(\min(y_{e+1},1)\), or \(1\) when every extra is selected. The loss threshold supplies the additional interval restrictions used by both programs.

Also, \(\eta\le\eta_0=(e+1)/(2N_0)\). Thus (8.4) reduces the required inequality to a fixed concave optimization over an interval covering every later degree.

The implementations’ clipping at \(w+\eta_0=1\) is conservative. Since \(i+e\le N\), the actual AM–GM argument is at most \(1\); one may use the upper envelope
\[
e\ln\!\bigl(\min(w+\eta_0,1)\bigr)-C'w.
\]
Above the clipping point this decreases. If the interval starts beyond that point, evaluating the untruncated expression at its lower endpoint is still conservative. This justifies the clipping in `certify.py`, lines 154–163, and the second program, lines 54–63.

The extension therefore covers **every \(D\ge D_0\)**, rather than extrapolating from finitely many degrees.

### Corollary 8.4 and Theorem 1.3

**CORRECT**, at lines 37–39 and 570–574.

The bridge induction applies to the stated pieces, including their pendant representatives of bridges. Both augmented sides are smaller and have pieces that are original pieces or single edges. Proposition 3.2 transfers (II); Lemma 2.2 then supplies (I), the continuous-time stochastic bound, and the discrete-time expectation bound.

No equality assertion is made or needed.

## 3. The second program and rounding control

**CORRECT under its stated binary64 arithmetic assumption.** I also verified that the execution environment uses binary floating point with 53 significant bits.

The relevant components are:

| Component | Reference in `pendant_product_second.py` | Verdict |
|---|---|---|
| Rational model construction and square-root lower bound | Lines 13–31 | **CORRECT** |
| Direct product checks | Lines 32–42 | **CORRECT** |
| Positive-series exponential lower bound and tail checks | Lines 43–64 | **CORRECT** |
| Degree enumeration and exact exceptional-graph checks | Lines 65–95 | **CORRECT** |

The construction, sorting comparisons, square-root branch selection, loss activation, and optimization endpoints use exact rational arithmetic. `root` rounds downward, so its approximation preserves the lower-bound direction. There are no calls to library `log`, `exp`, or `sqrt`.

For floating-point products, put
\[
u=2^{-53},\qquad r=1+2u=1+2^{-52}.
\]
For positive normal arithmetic, each rounding contributes a factor between \(r^{-1}\) and \(r\). Multiplication and division add error weights; positive addition takes the maximum input weight and adds one. This accounting includes rational-to-float conversions and repeated uses of the same rounded value.

For `explow`, the ideal truncated series is a lower bound for the exponential. With at most 400 iterations, including reuse of the rounded argument, its error weight is at most \(1201\). A conservative bound for a tail result is
\[
1203+4E+2L,
\]
where \(E\) is the number of extras and \(L\) the number of loss factors. The program’s counters dominate this bound. The relevant finite ranges also avoid overflow and underflow of nonzero quantities.

The final reported operation bound was
\[
17{,}679<\mathrm{OPS}=10^6.
\]
Even using the larger allowance,
\[
r^{10^6}-1
\le \frac1{1-10^6\,2^{-52}}-1
<2.221\cdot10^{-10}<10^{-9}.
\]
Thus an accepted computed ratio at least `1+TOL` has true ratio greater than \(1\). Rejected cases are conservatively sent to exact rational verification.

**Wording correction only:** line 2, “All values and all comparisons are exact rationals,” is too broad. A precise replacement is:

> All model values and combinatorial comparisons are exact rational quantities; acceptance uses floating-point products with the error bound below.

This does not affect the proof.

## 4. Verification actually performed

**Certified finite computation.**

I verified byte identity with the REQ-464 versions of all four certificate files: `certify.py`, `conditions.py`, `independent_exact.py`, and `certified_witnesses.json`.

Fresh executions established:

- `conditions.py`: all 44 parameter-pair signs certified, with exactly the printed 18 failures; the four reported larger-\(M\) initial ranges also reproduced.
- `independent_exact.py`: all 14 exceptional graphs passed, with smallest exact ratio \(5/4\).
- `pendant_product_second.py`: completed with exit code **0**. Its complete standard output was byte-identical to the frozen output: **545,480 cases**, the same **14 exceptional graphs**, maximum tail threshold **\(D=53\)**, and operation bound **17,679**. Both reported controls reproduced.
- `certify.py`: recomputed all 18 per-pair records, exactly matching the reference. Their smallest integer margin was
  \[
  \frac{49\,848\,990\,957\,673}{10^{18}}>4.98\cdot10^{-5}.
  \]

There was one execution limitation: after emitting every matching record, `certify.py` failed when rewriting the copied, read-only JSON file. That command therefore exited nonzero at the final save, after completing the case computations. I did not change permissions or retry the blocked write. Scheduling-priority changes requested through `nice` were also denied; no permission bypass was attempted.

**Independent finite audit, with its scope stated.**

I wrote a checker computing rates directly from adjacency sets and enumerating every admissible order for the nine leaf vectors
\[
\begin{gathered}
(1,1,0),(2,2,0),(3,1,0),(3,2,0),(1,1,1),(2,1,1),\\
(1,1,0,0),(2,1,0,0),(1,1,1,0).
\end{gathered}
\]
All **8,588 orders** and **55,584 smallest-product comparisons** respected the refined lower model. This is an additional finite audit, not a substitute for the general argument.

## 5. The remaining open cases

**CORRECT as stated**, at lines 297 and 740–742.

The text says \(c_2\ge m\) is **open in general**, while explicitly retaining cases settled by (6.1), (8.1), and finite computations. It does not incorrectly declare every such attachment unresolved.

The distinction between (I) and the expectation bound is also preserved: the large-\(n\) theorem proves the expectation bound and does not by itself prove the order-by-order statement (I).

I independently confirmed the enumeration counts of **304** graph shapes in the printed ranges, including **80** with \(c_2\ge m\). No new literature search or novelty assessment was undertaken in this confirmation review.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about the text of version 3 of [AMR-2026-024](../papers/colonization-times/paper.md) before its last changes. The comment in `pendant_product_second.py` was replaced by the wording that the report gives. Besides this, only the statements about the review status in the paper and its README were changed in version 3 after the report. Version 4 adds references to AMR-2026-038 and changes no theorem, proof or program. The programs written for the review are not included. The report above is unchanged. SHA-256 of the original report: `7fd1a35976b8140283997b9aa7ef34b5fdc1fdb82029dd908c2a211173968b5b`.
