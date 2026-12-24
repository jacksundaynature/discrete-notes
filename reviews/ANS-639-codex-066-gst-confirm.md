# Confirmation review of AMR-2026-066

Reviewed: `paper.md`, its programs and saved outputs, against the working note `NOTE.md` and ANS-632. Unless stated otherwise, line references below are to the submitted English manuscript.

**Overall verdict: Theorems 1.1–1.3 are PROVED (CORRECT).** The strengthened synchronous bound in Theorem 1.1 needs no rounding. The English translations preserve the reviewed arguments. One minor clarification is needed in Remark 3.1: synchronous IFRA monotonicity must be restricted to positive integer times.

| Requested item | Verdict |
|---|---|
| Theorem 1.1 and its full proof, including the synchronous bound without rounding | **CORRECT — PROVED** |
| Remark 3.1 | **NEEDS FIX — specify integer times in the synchronous IFRA statement; the conditional deductions are correct** |
| Precise tail inequalities and the three-vertex path example | **CORRECT — PROVED** |
| Section 8 literature wording | **CORRECT** |
| Conjecture 1.4 and Section 6 | **CORRECT as conjecture and numerical evidence** |
| Translation of Theorems 1.2 and 1.3 | **CORRECT — PROVED** |
| Shortened estimates in Section 5 | **CORRECT — PROVED** |

## 1. Theorem 1.1: CORRECT

**Lines 84–112.** The restart coupling gives
\[
S(s+t)\le S(s)S(t)
\]
for nonnegative real times asynchronously and nonnegative integer times synchronously.

The important additional step for the synchronous model is valid. Because \(T\) is integer valued,
\[
S(k+u)=S(k+\lfloor u\rfloor)
\le S(k)S(\lfloor u\rfloor)=S(k)S(u)
\]
for integer \(k\ge0\) and real \(u\ge0\). Therefore, with
\[
H(t)=\int_t^\infty S(u)\,du,\qquad \mu=\mathbb ET,
\]
one has \(H(k)\le\mu S(k)\). For \(t=k+r\), \(0\le r<1\),
\[
H(t)=H(k)-rS(k)\le\mu S(k)=\mu S(t).
\]
Thus (3.3) holds at every real time in both models.

The function \(H\) is locally absolutely continuous. Consequently,
\[
\frac{d}{dt}\bigl(e^{t/\mu}H(t)\bigr)
=e^{t/\mu}\bigl(H(t)/\mu-S(t)\bigr)\le0
\]
almost everywhere, which rigorously justifies line 104 even at synchronous jumps. Hence
\[
H(t)\le\mu e^{-t/\mu}.
\]
For \(t\ge\mu\), monotonicity of \(S\) gives
\[
\mu S(t)\le\int_{t-\mu}^{t}S(u)\,du
\le H(t-\mu)\le\mu e^{1-t/\mu}.
\]
For \(t<\mu\), the desired bound follows from \(S(t)\le1\). This proves (3.2) for **all real \(t\ge0\)**.

Taking \(a=(\log n+1)\operatorname{ast}(G)\) therefore gives \(S_v(a)\le1/n\) for every start. Synchronously, \(S_v(a)=S_v(\lfloor a\rfloor)\), so an integer time no larger than \(a\) already qualifies. The stated inequality
\[
\operatorname{gst}_{\mathrm s}(G)
\le(\log n+1)\operatorname{ast}_{\mathrm s}(G)
\]
is correct without a ceiling.

The proof is self-contained. Line 114 also accurately distinguishes this proof from the manuscript’s indirect bibliographic attribution through ANS-632.

## 2. Remark 3.1: NEEDS FIX only in the time domain

**Line 118** says that
> “\(t\mapsto S(t)^{1/t}\) does not increase”

without explicitly distinguishing real from integer times. For the synchronous model this must mean **positive integer times**. Under the real-time convention used in the preceding proof, the assertion is false.

A counterexample is the four-vertex path started at an endpoint. Its synchronous completion time satisfies
\[
T\overset d=2+\operatorname{Geom}(3/4),
\]
where the geometric distribution has support \(1,2,\ldots\). The first and last edges each require one round; crossing the middle edge succeeds in each intervening round with probability \(3/4\). Thus
\[
S(3)=S(7/2)=\frac14,
\]
but
\[
S(3)^{1/3}=0.629960\ldots
<
S(7/2)^{2/7}=0.672950\ldots.
\]

**Suggested replacement at line 118:**

> The relevant IFRA property is that \(S(t)^{1/t}\) is nonincreasing for real \(t>0\) in continuous time, and that \(S(k)^{1/k}\) is nonincreasing for positive integers \(k\) in discrete time.

**Lines 121–124: CORRECT conditional deductions.** Assuming the respective IFRA properties, the asynchronous integral gives
\[
\mu\ge\frac{t(1-1/n)}{\log n}.
\]
Synchronously, \(t=\operatorname{gst}_{\mathrm s}-1\) is an integer. Integer-time IFRA gives the stated lower bound on the survival sum, and the decreasing exponential sum dominates its integral. The case \(t=0\) is immediate. Both displayed quantile bounds follow.

The explicit warning that only abstracts were read, the conditional phrase “If they apply here,” and the statement that the remark is unused appropriately preserve its unverified literature dependence.

For this confirmation I inspected the accessible [Brown–Chaganty repository abstract](https://digitalcommons.odu.edu/mathstat_fac_pubs/166/) and [Shaked–Shanthikumar publisher abstract](https://pubsonline.informs.org/doi/10.1287/moor.12.3.562). Their descriptions support the relevance of monotone Markov first-passage results. Attempts to open the full texts through the available web tool failed, so I do **not** certify their complete hypotheses from those abstracts.

This clarification has no effect on Theorems 1.1–1.3.

## 3. Tail wording and the three-vertex path: CORRECT

**Lines 87–116.** The manuscript now states the precise restart inequality and exponential envelope instead of claiming domination by a same-mean exponential distribution.

On the three-vertex path started at an endpoint, each successive boundary edge has rate \(3/2\). Thus
\[
T\overset d=\operatorname{Exp}(3/2)+\operatorname{Exp}(3/2),
\qquad \mu=\frac43,
\]
and
\[
S(1)=\frac52e^{-3/2}
=0.5578254003\ldots
>
e^{-3/4}
=0.4723665527\ldots.
\]
The example correctly shows that the factor \(e\) in this envelope cannot simply be omitted. It does not assert that \(e\) is the optimal universal prefactor.

## 4. Section 8 literature wording: CORRECT

**Lines 259–269.** The revised wording distinguishes failure to find a result in a limited search from evidence that the full papers lack it.

In particular, line 263 explicitly acknowledges that the searches mainly concerned titles, abstracts and summaries, applies that limitation to Giakkoupis–Nazari–Woelfel, and disclaims novelty. This resolves the wording issue identified in ANS-632.

This is a confirmation of the revised description and its appropriate limitations. I did not independently reconstruct the author’s historical six searches or repeat an exhaustive novelty audit.

## 5. Conjecture 1.4 and Section 6: CORRECT as stated evidence

**Lines 58–60 and 222–234.** The general inequality and uniqueness claim remain **CONJECTURE**, not proved statements. Section 6 clearly identifies its computations as double precision without certified rounding-error bounds and expressly says that they are not proofs even for the tested orders.

The implementation and saved outputs support the reported description:

- In `sync.cpp`, lines 23–27 compute cumulative next-set probabilities and recover individual probabilities by inclusion–exclusion.
- Lines 28–29 solve the correct expectation recurrence
  \[
  E(S)=
  \frac{1+\sum_{R\supsetneq S}p(S,R)E(R)}
       {1-p(S,S)}.
  \]
  Descending bitmask order processes every strict superset first.
- Lines 30–37 maximize over all starting vertices and check whether graphs attaining the numerical maximum are paths. The comparisons use tolerance \(10^{-9}\), consistently with the numerical qualification.

The graph counts also agree:

\[
2+6+21+112+853+11117=12111,
\]
\[
11117(2^8-1)=2834835,
\]
and
\[
106+235+551+1301+3159=5352.
\]

**Line 230: PROVED (CORRECT).** Choose a leaf of a spanning tree of a connected graph. Removing it leaves a connected graph. Consequently, extending representatives of every connected eight-vertex graph by all nonempty neighbourhoods covers every connected nine-vertex graph up to isomorphism.

The saved nine-vertex output records two maximizing entries, both paths. Because that enumeration permits repeated isomorphism classes, this agrees with “the path only.” The tabulated gaps and the control count of 11 agree with the saved outputs.

**Independent exact computation.** I wrote `independent_sync.py`, enumerating all complete tuples of vertex calls directly from the protocol, with rational transition probabilities and rational expectations. On the supplied representatives of all 29 connected graphs with \(3\le n\le5\), it found:

| \(n\) | Graphs | Exact largest synchronous mean | Maximizing graphs |
|---:|---:|---:|---|
| 3 | 2 | \(2\) | Path only |
| 4 | 6 | \(10/3\) | Path only |
| 5 | 21 | \(14/3\) | Path only |

This covered 726 nonempty proper states and 135 starts. It also checked 2,565 exact integer-time IFRA comparisons through time 20, with no failures. These finite computations do not establish Conjecture 1.4.

I did not rerun the eight-vertex, nine-vertex or fourteen-vertex tree searches in this confirmation.

## 6. Theorems 1.2 and 1.3 faithfully translate the reviewed note: CORRECT

**Theorem 1.2, lines 27–31 and 128–154**, preserves `NOTE.md`, lines 23–24 and 55–64:

- the same cut and reciprocal-rate bounds;
- the same exponential-moment estimate \(\delta^{-24}\);
- the same synchronous geometric holding-time estimate;
- the same admissible-order treatment of skipped states;
- the same additional factor at most \(e^4\), absorbed together with integer rounding into the final \(O(1)\).

The constant \(24\) and uniformity over graphs and starts are preserved.

**Theorem 1.3, lines 33 and 158–218**, preserves `NOTE.md`, lines 25 and 68–91:

- the universal lower-bound argument;
- the distinct odd- and even-order hub constructions;
- the core boundary estimates;
- the separate singleton factors;
- the hub-start moment bound \(O(nD^2)\);
- the stopping time at hub infection or \(D^3\) informed core vertices;
- the moment bound \(O(D^4)\) before that stopping time;
- the exceptional probability at most \(1/(2n)\);
- the resulting tail bound
  \[
  \Pr(T>t)\le\frac1{2n}+C_3nD^6e^{-\theta t}.
  \]

No mathematical condition needed by the reviewed argument was lost in translation.

## 7. Shortened Section 5 estimates: CORRECT

**Lines 161–164.** For \(n\ge3\),
\[
\log\frac n{n-1}\le\frac1{n-1}\le\frac12,
\]
and
\[
\frac{\log(n-1)}{2n-1}
\le\frac{n-2}{2n-1}<\frac12.
\]
Their sum is less than \(1\), proving the final lower-bound step.

**Lines 212–215.** Put \(L=\log n\). In either parity, \(D=L+O(1)\) and \(L\le D+1\). For any fixed constant \(C\),
\[
\frac{2L+6\log D+C}{2-4/(D+1)}
=
\left(L+3\log D+\frac C2\right)
\left(1+\frac2{D-1}\right)
=
L+3\log L+O(1).
\]
Thus the shortened final estimate is valid.

## Verification limits

All 22 entries in the submitted `SHA256SUMS` manifest passed verification. The independent small exact program completed successfully; its output is retained in `independent_sync.out`.

The attempted full reproduction command encountered `nice: setpriority: Operation not permitted`. I did not bypass that restriction, and no full-suite reproduction is claimed.

**Required manuscript change:** explicitly restrict the synchronous IFRA monotonicity in Remark 3.1 to positive integer times. All three main theorems remain **PROVED (CORRECT)**.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about [AMR-2026-066](../papers/push-pull-guaranteed-time/paper.md) as submitted. After it, Remark 3.1 was corrected as suggested, the results of the report were mentioned in Sections 6 and 9, and the status paragraph and the README were changed; theorems, proofs and programs were not changed. The programs written for the review are not included. The request number was removed and internal names of versions were replaced; nothing else was changed. SHA-256 of the original report: `b980a62551463b1f5a0366b9cfb0d425815112dbb0fa959960b5fb2ad7e3560c`.
