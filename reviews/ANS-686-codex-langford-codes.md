**Referee report on a working note for AMR-2026-077 — Langford sequences**

**Verdict: the BBG construction and all four stated graph-existence results are PROVED.** I found no counterexample to the mathematics. The note needs corrections to its literature account and to some program documentation.

Here, **PROVED** means supported by a complete mathematical argument; **numerical** means checked only over the stated finite range. No novelty claim is made.

| Requested item | Verdict |
|---|---|
| 1. Recovered BBG construction | **PROVED** |
| 2. Transfer of the construction and all four constants | **PROVED** |
| 3. Parity argument and erroneous residue conditions in arXiv:1303.3421 | **PROVED**, with a qualification concerning the hooked inequality |
| 4. Programs and broken inputs | **ADEQUATE** for the reported checks; documentation **NEEDS FIX** |
| 5. Literature account | **NEEDS FIX**; one sentence is **FALSE** |

References to `NOTE` below mean the note under review, `NOTE.md`; references to the “original note” mean the note on explicit constants, `NOTE.md`. I reviewed the latter directly, without using ANS-685.

**1. Recovered construction — PROVED**

The claim at NOTE lines 35–42 is correct for every
\[
D\ge2,\qquad m\ge2D-1,\qquad m\equiv2D-1\pmod4.
\]
It constructs a **perfect** Langford sequence. Hooked sequences are unnecessary for this version.

To distinguish the parameters, write \(m=4z+3\) or \(m=4z+1\); reserve \(t\) for the order used in the graph construction.

For even \(D=2h\), put \(c=z-h+1\). The assumptions give \(h\ge1\) and \(c\ge0\). The numbers of pairs in the ten rows of `bbg.py` are
\[
(c,c,h-1,1,h-1,1,h,h-1,c,c),
\]
whose sum is \(4z+3=m\).

For odd \(D=2h-1\), the assumptions give \(h\ge2\) and \(c=z-h+1\ge0\). The row lengths are
\[
(c,c,h-1,1,h-2,1,h-1,h-1,c,c),
\]
whose sum is \(4z+1=m\).

In each case:

- Expanding \((a_0-j,b_0+j)\) gives precisely the position intervals listed at NOTE lines 39 and 41.
- In the displayed order, each nonempty interval starts immediately after the preceding interval ends.
- Their union is \([1,2m]\).
- The differences in a row increase by two. The even and odd lists at lines 40 and 42 partition \([D,D+m-1]\).

The boundary cases require the convention that a row of length zero contributes nothing. With that convention, the argument includes \(m=2D-1\), \(D=2\), and \(D=3\). There are no negative row lengths.

Consequently every position occurs exactly once, and every required difference occurs exactly once. This proves the lemma universally, rather than merely over the computed range.

The recovered formulas also agree with Tables 5 and 6 of Appendix C in [arXiv:1303.3421](https://arxiv.org/pdf/1303.3421). Moreover, an accessible primary BBG report states exactly this result as Theorem 2 and supplies the two ten-row constructions on its numbered pages 4–5: [*Triple systems and associated differences*](https://ir.cwi.nl/pub/6623/6623D.pdf).

**Small exposition fix.** At NOTE line 54, insert the conversion from pairs to additive triples explicitly. A pair \((a,b)\) gives
\[
(b-a,\ a+D+t-1,\ b+D+t-1).
\]
The first entries partition \([D,D+t-1]\), and the remaining entries partition \([D+t,D+3t-1]\). Thus these are \(t\) triples \(x+y=z\) partitioning
\[
[D,D+3t-1].
\]
The submitted `bbg.py`, line 16, implements this formula correctly.

**2. Transfer and constants — PROVED**

The theorem at NOTE lines 44–61 follows with the stated constants.

Let \(\ell\) be defined by \(g_0=d-\ell\). The parameters are:

| Kind | \(\ell\) | \(r_0\) | \(D_0\) | Base block length | Unit |
|---|---:|---:|---:|---:|---:|
| DET:LD | 1 | 3 | 191 | 177 | 3 |
| ERR:LD | 2 | 3 | 191 | 177 | 3 |
| DET:IC | 3 | 4 | 323 | 288 | 9 |
| ERR:IC | 3 | 4 | 269 | 240 | 15 |

Choose the largest odd integer
\[
t\le\frac{d-\ell-r_0}{3}.
\]
Then
\[
r:=d-\ell-3t\in\{r_0,\ldots,r_0+5\}.
\]
Here \(r\) is the standard residual degree; in odd-order DET:LD, the five exceptional detectors have residual degree \(r-1\).

There is a unique choice \(D\in\{D_0,D_0+1\}\) satisfying
\[
t\equiv2D-1\pmod4.
\]

**Thresholds.** In all four rows,
\[
d_0=3(2D_0+1)+\ell+r_0.
\]
Thus \(d\ge d_0\) implies
\[
t\ge2D_0+1\ge2D-1.
\]
These identities give exactly \(1153,1154,1948,1624\).

**Separation of differences.** Put \(L=D+3t-1\). Since \(D\le D_0+1\),
\[
2L\le2d+2D_0-2(\ell+r_0).
\]
The constants satisfy
\[
C=2D_0-2(\ell+r_0)+1,
\]
giving exactly \(375,373,633,525\). Hence \(s\ge2d+C\) implies \(2L<s\).

For each additive triple \(x+y=z\), develop
\[
\{i,i+x,i+z\},\qquad i\in\mathbb Z_s.
\]
Its three positive differences are \(x,y,z\). Every difference is below \(s/2\) and occurs once among the base triples. Therefore no unordered pair occurs twice in the developed family. In particular, all \(ts\) traces are distinct, and each detector belongs to exactly \(3t\) of them.

The forbidden pairs have cyclic distance below 20 under the specified numbering, whereas \(D\ge191\). Thus none occurs in a developed trace.

**Block lengths.** At the four starting values, \(s\) is at least \(2681,2681,4529,3773\), respectively. Consequently \(b=\lfloor s/m\rfloor\ge15\).

Distributing the remainder as in `four.py`, lines 68–69, gives the following uniform upper bounds:
\[
\begin{aligned}
177+3\left\lceil58/15\right\rceil+2&=191,\\
288+9\left\lceil31/15\right\rceil+8&=323,\\
240+15\left\lceil15/15\right\rceil+14&=269.
\end{aligned}
\]
These are at most \(D_0\le D\). Hence a pair within a block has difference below \(D\), and cannot occur in a developed triple.

The exceptional positions in the detector graphs lie in the first block. Every subsequent block has residual sum divisible by three: its length is a multiple of 3, 9, or 15, as appropriate.

**Allocation of four-element traces.** This part of original-note lines 37–38 still works. Write \(Y_B=\sum_{u\in B}r(u)\). The allowed values of \(X_B\) form an arithmetic progression of step three, with maximum at least \(Y_B/4-3\).

Only the first block can require a nonzero minimum, namely \(Y_{B_1}\bmod3\). This is at most \(X\), because \(X\ge0\) and
\[
X\equiv\sum_B Y_B\pmod3.
\]

For the upper capacity, the total residual sums satisfy
\[
\sum r(u)\ge
\begin{cases}
3s-5&\text{LD},\\
14s/3&\text{DET:IC},\\
23s/5-8/5&\text{ERR:IC}.
\end{cases}
\]
Thus the combined capacity is at least \(0.72s-2\) for LD and \(1.13s-1\) for IC. These exceed the required bounds \(X\le d+3\) and \(X\le2d+2\), respectively. Every intervening value of the correct residue is attainable by adding increments of three.

**Exchange inequality.** The forbidden-pair bounds are \(f\le4\) for LD and \(f\le7\) for IC. The maximum residual degrees are \(R=r,r+2,r+1\), respectively. The required margins are:

| Kind | Residues \(r\) | Lower bound for \(Y_B-6R(1+3R+f)\) |
|---|---|---|
| LD | \(3,\ldots,8\) | \(274,295,280,229,142,19\) |
| DET:IC | \(4,\ldots,9\) | \(408,414,384,318,216,78\) |
| ERR:IC | \(4,\ldots,9\) | \(411,405,363,285,171,21\) |

These come directly from
\[
\begin{aligned}
177r-5-6r(3r+5),\\
96(3r+2)-6(r+2)(3(r+2)+8),\\
48(5r+3)-3-6(r+1)(3(r+1)+8).
\end{aligned}
\]
All are strictly positive. Also \(N_B\ge Y_B/4\ge R\), so cyclic dealing starts with distinct entries in each trace. Lemma 2’s exchanges then produce the required block traces.

This verifies NOTE lines 55–61, including the smaller residual values omitted from its displayed calculations.

**Graph completion and code conditions.** The union of the developed and block traces has the required incidence degrees, sizes, pairwise intersections, and forbidden-pair avoidance. The code-condition arguments in AMR-072 §3.3 and AMR-058 §5 therefore apply.

All non-detector residual degrees lie between \(d-4\) and \(d-2\), and their sum is even because \(nd\) is even. The number \(n-s\) is more than sufficient for AMR-072 Lemma 3: its threshold here is
\[
d-1+\frac9{4(d-4)}\le d+2.
\]
Indeed \(F(d,n)<pn/q+2\), \(q/p\ge d/3\), and \(s\ge2d+C\) give \(n-s>d+2\) throughout the stated range.

Connectedness has a direct proof in this construction. The developed triples connect, through non-detectors, every detector pair with difference \(D\) and every pair with difference \(D+1\). Their generated subgroup contains \((D+1)-D=1\), so all detectors are in one component. Every other vertex has a nonempty trace and joins that component. Thus the appeal to AMR-075 is valid but unnecessary here.

The resulting bounds are therefore:

| Kind | \(d_0\) | \(C\) | Consequent upper bound for \(n_0(d)\) |
|---|---:|---:|---|
| DET:LD | 1153 | 375 | \((d+2)(2d+375)/3+2\) |
| ERR:LD | 1154 | 373 | \((d+1)(2d+373)/3+2\) |
| DET:IC | 1948 | 633 | \((6d+7)(2d+633)/18+2\) |
| ERR:IC | 1624 | 525 | \((5d+3)(2d+525)/15+2\) |

The \(+2\) allows integer rounding and the admissible parity of \(n\).

**3. Parity and the misprints — PROVED, with one qualification**

NOTE line 24 is correct. For a perfect sequence of order \(t\),
\[
\sum(a_i+b_i)=t(2t+1),\qquad
\sum(b_i-a_i)=tD+\frac{t(t-1)}2.
\]
Their sum equals \(2\sum b_i\), and is even. Modulo two this gives
\[
\begin{cases}
t(t+1)/2\equiv0& D\text{ even},\\
t(t-1)/2\equiv0& D\text{ odd}.
\end{cases}
\]
Therefore
\[
\begin{cases}
t\equiv0,3\pmod4& D\text{ even},\\
t\equiv0,1\pmod4& D\text{ odd}.
\end{cases}
\]
The phrase “a perfect sequence needs \(t\equiv0,3\)” must retain the qualification **for even defect**.

For a hooked sequence, replacing position \(2t\) by \(2t+1\) changes the position sum by one. The permissible residues consequently become \(1,2\) for even defect and \(2,3\) for odd defect.

The even-defect residue conditions printed in Theorems 2.5 and 2.6 of [arXiv:1303.3421](https://arxiv.org/pdf/1303.3421) are therefore erroneous. Concrete checks are:

- The perfect sequence
  \[
  (5,2,4,2,3,5,4,3)
  \]
  has \(D=2,t=4\), which Theorem 2.5’s printed residues exclude.
- For \(D=2,t=4\), Theorem 2.6’s printed conditions predict a hooked sequence, but the parity calculation forbids one.

The general hooked density condition is
\[
t(t+1-2D)+2\ge0.
\]
Necessity follows because the maximum possible sum of the \(t\) differences on the hooked position set is \(t^2+1\). The correct necessary and sufficient conditions are explicitly recorded in Theorem 2.4 of [Alkasasbeh–Dyer–Shalaby](https://arxiv.org/pdf/2006.16396).

**Qualification about “\(\ge2\)”.** The replacement of \(\ge0\) by \(\ge2\) in arXiv:1303.3421 differs only at \((D,t)=(2,1),(2,2)\). For example,
\[
(2,3,2,0,3)
\]
is hooked with \(D=2,t=2\), and makes the expression zero. However, that paper’s Definition 2.4 imposes \(t>D\), excluding both exceptional pairs. Thus its inequality is harmless within that restricted domain. The erroneous residue conditions remain genuine errors even within the domain.

**4. Programs — ADEQUATE; documentation NEEDS FIX**

**Frozen integrity.** I verified the manifest hash
`011a34ca1ecec5779cb3d859ea5a43e45bd442c8232ea728d41f9c961d32bc6d`
and all eight listed file hashes.

**Submitted runs, numerical.** I reran `bbg.py` and `four.py` from copies in the working directory. Their combined standard output reproduced the frozen output byte for byte:

- 6,069 small BBG constructions;
- 1,575 constructions at the six proof defects;
- all four numerical-condition scans;
- all 28 large trace constructions;
- all reported negative controls.

The four extended examples really use \(t>2D-1\):

| Kind | \(d\) | \(D\) | \(t\) | \(t-(2D-1)\) |
|---|---:|---:|---:|---:|
| DET:LD | 1159 | 191 | 385 | 4 |
| ERR:LD | 1160 | 191 | 385 | 4 |
| DET:IC | 1954 | 323 | 649 | 4 |
| ERR:IC | 1630 | 269 | 541 | 4 |

`four.py`, lines 9 and 81, actually imports and uses `bbg.triples(D,t)`. It does not silently substitute the older boundary-only construction in `expl.py`.

**Independent checks, numerical.** My separately written checker (`independent_checks.py`), with output (`independent_checks.out`), reconstructs pairs from the note’s position intervals and checks the defining position and difference conditions. It passed:

- \(2\le D\le200\), \(m=2D-1+4j\), \(0\le j\le60\);
- \(D\in\{191,192,269,270,323,324\}\), \(0\le j\le250\).

These are 13,645 parameter checks, including overlap between the ranges. The additive-triple partition was checked in every case.

A separate complete pairing search tested both perfect and hooked existence for \(2\le D\le5\), \(1\le t\le12\): 96 cases, with no cutoff, all agreeing with the corrected conditions.

**Broken inputs.** The controls are meaningful but limited:

- `bbg.py`, line 23, changes one position; the checker rejects it.
- `four.py`, line 112, inserts the first trace’s pair into the last trace. All 28 controls are rejected as `common pair`.

The latter preserves the number of traces, but can also change degrees or trace size. It tests detection of a repeated pair, rather than independently exercising every checker branch. NOTE line 66 makes only the justified claim that these 28 broken inputs were detected.

**Documentation fixes.**

- `four.py`, line 5, advertises `four.py full` as a small-degree whole-graph test. No such mode exists in this frozen file: lines 137–138 always run `cond()+run()` and ignore arguments. Remove that advertisement.
- The large tests verify trace properties. They do not construct the non-detector edges or check the complete large graphs from the code definitions. NOTE line 66 correctly describes them as trace tests; preserve that distinction.
- `expl.py` retains descriptions of older experiments although only its `block` function is used here. Clarify its supporting role.

**Execution limitations.** The `/usr/bin/time -l` wrapper was denied access to `sysctl kern.clockrate`; its wrapper exit status was therefore 1 despite the complete successful numerical output. Peak memory was not independently remeasured. An additional large independent verifier stopped before construction because `resource.setrlimit` raised `ValueError`; I did not bypass that failure or count this additional test as executed. No more than two computational runs were active concurrently.

The independent programs were written after reading the supplied proof. They are separate implementations, not a blind derivation.

**5. Literature — NEEDS FIX**

**FALSE: NOTE line 20.** It says arXiv:math/0506155 does not state the conditions. In fact, Nordh’s **Theorem 2** explicitly states the complete perfect-sequence characterization, including the correct even-defect residues. Its later historical paragraph also credits Simpson with completing all defects. Replace line 20 accordingly. [Nordh, *Perfect Skolem sets*](https://arxiv.org/pdf/math/0506155).

**NEEDS FIX: NOTE line 33’s bibliographic date.** Distinguish:

- the **1976 technical report**, *Triple systems and associated differences*, report ZN 67/76, available from [CWI](https://ir.cwi.nl/pub/6623);
- the French conference contribution, *Systèmes de triplets et différences associées*, pp. 35–38, published in **1978** in the proceedings of the **1976** Orsay meeting. The [INRIA bibliography](https://www-sop.inria.fr/teams/coati/Publications/Year/1978.complete.shtml) records this distinction.

The primary report’s Theorem 2 and construction tables confirm the attribution used here.

Simpson’s bibliographic information at NOTE line 8 agrees with the [publisher record](https://www.sciencedirect.com/science/article/pii/0012365X83900080). I did not read its full text. I directly verified the relevant statement in arXiv:2006.16396 and the perfect statement in Nordh. The full text of arXiv:2608.23881 was inaccessible through my retrieval tool, so I cannot independently certify NOTE line 16’s transcription of its Theorem 4.

Searches during this review, dated **2026-12-25**, covered the named arXiv papers, BBG and Simpson bibliographic searches, OEIS Langford entries, the phrases “Langford identifying codes” and “Langford locating-dominating”, and targeted web searches for the specified GitHub repository and Left to Solve pull requests. I found no additional relevant application to these four code constructions. These were limited searches, not evidence of novelty. No MathOverflow or Stack Exchange API was accessed.

The mathematical theorem can be retained with all four constants unchanged. The necessary edits concern the false description of Nordh, the BBG publication date, the qualification on the hooked inequality, and the stale program documentation.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* This report is about a working note in Japanese; the note is not published, so the line numbers do not refer to a published file. The corrections named at the end are made in the English text, which was written afterwards; `four.py` and `expl.py` are replaced by `conditions.py` and `traces.py`. The programs written for the review are not included. In this copy the title, the names of two internal folders and one request number were replaced, and two links to these unpublished programs were replaced by the names of the files; nothing else was changed. SHA-256 of the original report: `2bf03cb9e663535045ed4f07aabeb686fd396556c878adab891035ead7b82f73`.
