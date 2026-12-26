# Review of a third working note for AMR-2026-079: the exact range for ERR:LD

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a working note in Japanese for [AMR-2026-079](../papers/exact-range-fault-tolerant-locating-dominating/paper.md) that is not published; the numbers of lines, sections and statements refer to that note. The correction was made. The programs and result files of the reviewer are not included. In this copy the title is replaced, and local paths and the name of an internal folder are removed. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `bd1a07c1d702dab537142309086026a10b0e938181f318ee71ad140415c0ca2b`.

**Verdict: PROVED, with the stated computer-assisted components.** I found no counterexample to the theorem. Lemmas 1 and 3 are correct. The \(d=9,n=52\) example passes an independent check on an actual completed graph. One description of the computational coverage **NEEDS FIX**: only 79 of the 105 composition examples satisfy \(nd\) even.

| Requested item | Verdict |
|---|---|
| 1. Lemma 3 and all GDD applications | **PROVED** |
| 2. Lemma 1 and \(7d-3\) | **PROVED**, with the candidate-counting convention clarified below |
| 3. \(d=9,n=52\) | **PROVED by a verified finite witness** |
| 4. Colbourn–Hoffman–Rees attribution and hypotheses | **ADEQUATE**; the original theorem statement was checked |
| 5. Exact thresholds, including \(d=4,\ldots,12\) | **PROVED**, computer-assisted as stated |
| 6. Programs and coverage | Checks **ADEQUATE**; coverage wording **NEEDS FIX** |

Line references below are to `NOTE.md` unless another file is named.

**Independence limitation.** I read the submitted note before completing my derivations, so this is an informed referee audit rather than a blind derive-before-reading review. The principal independent checker imports no submitted Python module. For additional composition and small-degree checks, I reused the submitted witness generators and independently checked their outputs.

## 1. Lemma 3 and the GDD hypotheses — PROVED

**Lines 42–44.** The gluing construction preserves every required condition.

A point in a group \(G\) belongs to exactly
\[
\frac{s-|G|}{2}
\]
GDD blocks: its \(s-|G|\) pairs with points outside \(G\) occur once each, two per incident block. Thus its final trace degree is the asserted \(k\).

Two GDD blocks share at most one point. A GDD block meets any group in at most one point, so it also meets any internal trace in at most one point. Furthermore, it cannot contain either the neighbourhood pair \(B_u\) or the closed detector neighbourhood \(B_u\cup\{u\}\), since these lie within one group. Internal conditions remain valid, and the detector graph remains a union of cycles of length at least five. Adding GDD triples does not change the slack.

**Lines 55–64.** The GDD hypotheses hold for every parameter used, not merely for the numerically tested range.

Write
\[
L=2c+2-\operatorname{par},\qquad
a=\frac{g-L}{2},\quad b=\frac{w-L}{2}.
\]
Then
\[
a+\frac{s-g}{2}
=b+\frac{s-w}{2}
=\frac{s-L}{2}=d-2.
\]
The selected congruence class of \(w\) makes \(t=(s-w)/g\) integral.

The verified maximum group sizes give the following uniform bounds:

| Case | Minimum possible \(s\) | \(g\) | Maximum \(w\) | Sufficient lower bound for \(t\) |
|---|---:|---:|---:|---:|
| Even \(s\), \(c=1,\ldots,5\) | 82 | 12 | 22 | 5 |
| Even \(s\), \(c=6\) | 92 | 18 | 30 | 4 |
| Odd \(s\), \(c=1,\ldots,4\) | 81 | 9 | 25 | 8 |
| Odd \(s\), \(c=5,6\) | 89 | 15 | 41 | 4 |

For odd \(s\), the period \(2g\) makes \(t\) even. The table therefore implies both \(t\ge3\) and \(w\le g(t-1)\). The two parity conditions follow from the same congruences. Finally,
\[
g^2\binom t2+gtw\equiv0\pmod3
\]
because \(3\mid g\).

All 117 stored systems passed my independent definition checker, including the systems with \(k=0\). Their four-trace counts equal their slacks and are at most two.

**Numerical cross-check:** my independent parameter checker verified all **119,508** pairs
\[
41\le d<10000,\qquad 2d-1\le s\le2d+10.
\]
This supplements the uniform argument above.

## 2. Lemma 1 and \(7d-3\) — PROVED

**Lines 36–38.** The count is correct when candidates are counted using their fixed, original supports.

Let
\[
r=\frac{\delta-\delta_0}{3}.
\]
After deleting \(r\) triples, keep the surviving original traces as a fixed candidate pool. Its size is
\[
N=\frac{s(d-2)-\delta}{3}.
\]
When a triple is enlarged, retain its original three-element support for counting purposes. That support is subsequently excluded because it lies inside an existing four-trace.

At an enlargement step, let \(v\) be the point to add and let \(q\) be the current number of four-traces. Since the final number is \(\delta\), we have \(q\le\delta-1\le d-1\).

The exclusions are:

| Reason | Bound |
|---|---:|
| Original triples containing \(v\) | \(d-2\) |
| Original triples sharing a pair with a current four-trace | \(6q\) |
| Enlargement containing some \(B_u\cup\{u\}\) | 3 |
| Traces that were initially four-traces | 2 |

Each pair occurs in at most one original triple, giving the factor six. A newly contained \(B_u\cup\{u\}\) must contain the added point \(v\); only three such closed neighbourhoods contain \(v\), and each excludes at most one original triple.

Consequently,
\[
(d-2)+6(d-1)+3+2=7d-3
\]
is valid.

The stated availability inequality also holds:
\[
\begin{aligned}
&\frac{(2d-1)(d-2)-d}{3}-1-(7d-3)\\
&\hspace{2em}=\frac{2d^2-27d+8}{3}>0
\qquad(d\ge14).
\end{aligned}
\]
Thus a valid enlargement is always available.

**Recommended clarification:** explicitly say that the counting uses a fixed pool of original supports. Otherwise a reader may unnecessarily subtract the already enlarged triples from the availability bound.

## 3. The example \(d=9,n=52\) — PROVED

**Line 69; `src/d9.py:5–14`.** I checked the submitted witness using an independently written program that imports none of the submitted modules.

The witness has:

- 16 detectors inducing \(C_{16}\);
- 32 three-traces, with every detector in six of them;
- four four-traces forming the partition
  \[
  \{4,9,12,13\},\quad
  \{1,7,11,15\},\quad
  \{3,5,6,8\},\quad
  \{0,2,10,14\}.
  \]

Hence every detector has degree \(2+6+1=9\), and there are \(16+36=52\) vertices.

I constructed the outside edges by Havel–Hakimi for the degree sequence
\[
6^{32}5^4.
\]
The completed graph is simple, connected, and 9-regular. It has **234 edges**, including **106 outside edges**.

For all **1,326** unordered vertex pairs, the checker evaluated the exact condition
\[
|(B_u\triangle B_v)\setminus\{u,v\}|
\ge3-|\{u,v\}\cap S|.
\]

| Pair type | Minimum observed left side | Required |
|---|---:|---:|
| Detector–detector | 2 | 1 |
| Detector–outside | 2 | 2 |
| Outside–outside | 3 | 3 |

The closed-neighbourhood domination minimum is three, and
\[
F(9,52)=\left\lceil\frac{156}{10}\right\rceil=16.
\]

The completed graph is saved in `d9_full_graph.json`, with SHA-256
```text
1e4b41a8b31d35b8ae4c6b52fab209c8652ca49f4fb3251026cfd45c8775d18d
```

This verifies the author's witness; it is not an independently discovered construction.

## 4. Colbourn–Hoffman–Rees — ADEQUATE

**Line 46.** I checked the original paper’s **Main Theorem, page 74**, through the publisher’s accessible text. Its restriction to \(g,w>0\) and \(t\ge3\) is exactly the statement used here: the size bound, two parity conditions, and divisibility of the cross-group pair count by three are sufficient. No omitted exceptional case affects this application. [Colbourn, Hoffman and Rees, *A new class of group divisible designs with block size three*](https://doi.org/10.1016/0097-3165(92)90099-G)

The secondary source is Yeow Meng Chee’s *Steiner Triple Systems Intersecting in Pairwise Disjoint Blocks*, EJC **11** (2004), R27, Theorem 3.2, pages 4–5. Its statement agrees with this restriction. [Chee, EJC R27](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v11i1r27/pdf/)

I checked the original theorem statement, not its complete proof. The application is within its hypotheses by Section 1 above.

## 5. The exact threshold theorem — PROVED

**Lines 7–16 and 50–69.** The resulting formula is
\[
\boxed{
n_0(d)=
\begin{cases}
52,&d=9,\\
K+1,&d\text{ even, or }d\equiv3\pmod6,\ d\ne9,\\
K+2,&d\equiv1,5\pmod6,
\end{cases}
\qquad
K=\left\lfloor\frac{2(d^2-1)}3\right\rfloor .
}
\]

In particular:

| \(d\) | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| \(n_0(d)\) | 11 | 18 | 24 | 34 | 43 | 52 | 67 | 82 | 96 |

### Nonattainment below the threshold

The inherited clean-point argument is valid. At the maximum admissible \(M\) with \(F(d,M)=2d-2\), the slack is
\[
\delta=
\begin{cases}
0,&3\nmid d,\\
1,&d\equiv0\pmod6,\\
4,&d\equiv3\pmod6.
\end{cases}
\]
For \(d\ge4,\ d\ne9\), this gives \(4\delta<2d-2\), forcing a clean detector and hence \(s\ge2d-1\), a contradiction.

For \(d=9,n=50\), we have \(s=15,\delta=0\), so the same argument excludes attainment. Attainment at \(n=52\), together with attainment at all larger admissible orders, therefore gives \(n_0(9)=52\).

### Attainment above \(M\)

The cases cover the entire required range:

- For \(d\ge41,\ s\ge2d+11\), the earlier Theorem B applies, as reviewed in ANS-696.
- For \(d\ge41,\ 2d-1\le s\le2d+10\), Sections 1–2 establish the GDD construction and all required slacks.
- For \(14\le d\le40\), the finite systems provide the least slack, and Lemma 1 supplies the others.
- For \(9\le d\le13\), the finite computation supplies every required slack directly.

The extension from the finite interval is also correct. Choose a multiple of three
\[
s_1\in\{2d-1,2d,2d+1\}.
\]
Its stored system has slack zero. For \(s\ge4d\),
\[
s-s_1\ge2d-1.
\]
Repeated disjoint unions reduce to the verified finite interval and preserve the required slack. For \(d\ge14\), the least-slack system still has at most two four-traces before applying Lemma 1.

Outside-edge completion causes no additional obstruction. In these \(d\ge9\) constructions, the outside degrees are \(d-4\) and \(d-3\), their sum is even when \(nd\) is even, and the number of outside vertices is at least \(d\). Erdős–Gallai therefore applies.

### Additional verification for \(d=4,\ldots,8\)

I regenerated witnesses using the earlier constructors and checked them with my own definition checker, including actual outside degree realizations:

| \(d\) | Admissible \(n\) checked | Regenerated witnesses |
|---|---|---:|
| 4 | \(11\le n\le216\), excluding \(n=13\) | 205 |
| 5 | \(18\le n\le294\) | 139 |
| 6 | \(24\le n\le384\) | 361 |
| 7 | \(34\le n\le486\) | 227 |
| 8 | \(43\le n\le600\) | 558 |

All **1,490** passed. I separately checked the saved exhaustive-search witness for \(d=4,n=13\); it also passed.

These intervals reach \(6(d+2)^2\), where the inherited large-order theorem applies. Thus there is no coverage gap in the five small-degree thresholds.

## 6. Programs, reproduced results, and coverage

### Integrity and submitted suite — ADEQUATE

All **10** entries of `SHA256SUMS` matched. The manifest hash is
```text
63d55c7e1914bd0cab0643dd8358518aece8e4ee21e1db7ae63043231f5d7f40
```

I ran the unmodified `run_checks.sh` from a scratch copy. It printed **`ALL CHECKS PASSED`**, and its complete output was byte-identical to `output/run_checks.out`.

The reproduced coverage was:

| Component | Reproduced scope |
|---|---|
| `cover.py` | 117 stored systems; 11,508 parameter pairs with \(41\le d<1000\) |
| `d9.py` | The \(d=9,n=52\) witness |
| `controls.py` | All five damaged inputs rejected |
| `compose.py` | 105 successful incidence constructions |
| `finite.py` | 1,951 systems, with no missing cases |

The finite count consists of:

- **466** systems for \(9\le d\le13\), covering every \(\delta\le d\) in the required residue class;
- **1,485** systems for \(14\le d\le40\), covering the least slack only.

Thus lines 77 and 79 accurately describe the ranges. The current runner does not itself reproduce \(d=4,\ldots,8\); line 67 correctly refers to the earlier work. My additional checks above cover that dependency.

### Composition coverage wording — NEEDS FIX

**Lines 78 and 83; `src/compose.py:33–35`.**

All 105 examples pass the detector/trace definition checks. However, **79** satisfy \(nd\) even and **26** have \(nd\) odd. The program deliberately runs Erdős–Gallai only in the former case.

For example, one generated instance is
\[
(d,n,s,\delta)=(21,321,44,5).
\]
Its incidence conditions pass, but no 21-regular graph on 321 vertices exists.

Accordingly, the unqualified statement in line 83 that outside-edge existence was checked in `compose.py` should be replaced by:

> All 105 composition examples passed the detector/trace checks. Of these, 79 satisfied \(nd\) even and passed Erdős–Gallai; the remaining 26 were incidence examples only. The \(d=9,n=52\) example also passed Erdős–Gallai.

My independent composition audit reproduced these counts and constructed outside degree realizations for all 79 admissible examples. This is a coverage-description correction, not a gap in the theorem.

### Execution limitation and review artifacts

The timing output reported **486.25 seconds**. The `/usr/bin/time -l` wrapper then encountered
```text
sysctl kern.clockrate: Operation not permitted
```
and returned status 1. The submitted runner had already printed its complete passing output; the wrapper’s status must not be reported as a clean overall command exit. Peak-memory measurement was blocked, and I stopped that measurement line. I therefore do **not** independently confirm the historical “maximum 0.02 GB” claim. Computations were sequential and used no `nice`.

The independent verification programs are:

- `independent_check.py`: stored systems, GDD parameters, threshold arithmetic, and the completed \(d=9\) graph.
- `audit_compositions.py`: independent checks of all 105 composition witnesses.
- `audit_small_degrees.py`: the small-degree verification above.

The literature searches in this review were targeted searches for the GDD theorem and its cited secondary source, performed on **2026-12-26 JST**. No claim of novelty or comprehensive priority clearance is made.
