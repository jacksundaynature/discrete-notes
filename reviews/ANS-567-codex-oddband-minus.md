**ANS-567 — Referee report on NOTE13**

**Verdict: GAP in the submitted presentation, repairable.** For each fixed \(a,N,D,I,y\) satisfying (0) and (0′), Theorem 2 is **PROVED after incorporating the NOTE12 repairs in ANS-564 and the preperiod argument below**. The threshold must allow dependence on \(a\). The period table requires no additional conjecture about exact periods.

All line references below refer to the submitted `NOTE13.md`, unless explicitly stated otherwise. The word lemma is **Lemma 6**, at line 39; Lemma 5 contains the three comparison inequalities.

| Requested item | Verdict |
|---|---|
| Theorem 2: eventual-period table, for fixed parameters | **PROVED**, conditional on the repaired NOTE12 arguments |
| Theorem 2: affine increment of the least preperiod | **GAP at lines 109–111; repaired below** |
| Sign reversal and index shift | **PROVED** |
| Lemma 5: inequalities (v1), (v5), (v6) | **PROVED** |
| Lemma 6: word formula | **PROVED** |
| Distinction between Grundy values \(2\) and \(3\) | **PROVED**, with the bounded-window justification explained below |
| Least-period and divisor conclusions | **PROVED** |
| Excluded region and counterexample \(\{3,7,189\}\) | **CORRECT** |
| Threshold independent of \(a\), if intended literally | **WRONG** |
| “Slope a multiple of \(h\)” at line 122 | **WRONG wording**; the slope in \(c\) is an integer |

All **20 entries** in `SHA256SUMS` matched. All six supplied verification programs reproduced their submitted logs exactly.

**The threshold needs the same correction as NOTE12.** Line 13 says:

> “There is C (depending on N, D, I, y)”

A safe replacement is:

> Fix \(a,N,D,I,y\) satisfying (0) and (0′). There exists \(C=C(a,N,D,I,y)\) such that the conclusions hold for every \(c=Mh+r\ge C\).

Alternatively, formulate the assertion for sufficiently large \(M\).

Uniformity in \(a\) is false. For every integer \(a\ge2\), take
\[
N=3,\quad D=1,\quad I=0,\quad y=1,\quad M=1.
\]
Then
\[
b=5a-1,\qquad h=6a-1,\qquad c=7a-2.
\]
The strict (A) inequality holds, and (0′) holds. Nevertheless,
\[
(\ell,p)=(8a-1,\,4a-1),
\]
whereas the table predicts \(p=a+c=8a-2\).

Here is a complete word certificate for this family. Put
\[
U=0^a1^a,\qquad V=0^{a-1}2\,1^{a-1},\qquad W=VU.
\]
The Grundy word is
\[
U^2V^2\,3\,W^\infty. \tag{F}
\]
The finite prefix follows directly from mex on its displayed runs. The circular word \(W\), of length \(q=4a-1\), satisfies
\[
W(t)=\operatorname{mex}\{W(t-a),W(t+a)\}.
\]
Also \(b\equiv a\) and \(c\equiv-a\pmod q\). During the first \(c\) positions of the tail, the actual option values differ from their circular counterparts only at offsets
\[
a-1,\quad4a-2,\quad5a-2,\quad6a-3,\quad7a-3.
\]
Their actual option sets are, respectively,
\[
\{0,1,3\},\quad\{0,2\},\quad\{0,1,3\},\quad\{0,2\},\quad\{1,3\},
\]
whose mex values are the required \(2,1,2,1,0\). Thereafter every option is in the tail, proving (F).

There is exactly one \(2\) per \(W\), so its least period is \(q\). The preceding \(3\) cannot belong to that periodic continuation, proving the stated least preperiod. Since \(c=7a-2\) is unbounded, no threshold uniform in \(a\) works.

**The recurrence reduction is PROVED (lines 31–37).** The argument correctly retains the **positive** \(D,Y\) recurrence for \(A,x\), then changes the physical endpoints. It does not assume that NOTE12’s positive-parameter comparisons automatically hold for negative parameters.

For the signed recurrence, substitution gives
\[
A^-_K=-x_K,\qquad x^-_K=-A_{K+1}.
\]
In the maximum defining \(A^-_K\), replacing each signed term by this expression produces the negative of the minimum defining \(x_K\). The two birth indices require attention:

- At \(K=N-1\), the additional positive minimum term is \(D\ge A_{N-1}=0\).
- At \(K=J\), it is \(Y\ge A_J=MD\).

Thus neither changes that minimum. The signed minimum then becomes exactly the negative of the maximum defining \(A_{K+1}\). The initialization also agrees:
\[
A^-_0=-x_0=0,\qquad x^-_{-1}=-A_0=0.
\]

Consequently, the index shift in line 37 is correct. The recurrence statements imported at line 35 remain available because they concern the unchanged positive recurrence. However, NOTE12 §5 must be used **with the finite-horizon and fixed-window repairs in ANS-564**, rather than as an unqualified import of the submitted proof.

**Lemma 5 and its consequences are PROVED (lines 48–75).** The three inequalities have valid inductions, including their boundary cases.

For **(v1)**, the only exceptional initial floor calculation is precisely the case
\[
I=N-1,\qquad i=(M+1)N.
\]
Its deficit is \(D-y\), explaining the definition of \(E\). In the later case \(i-N\ge J\), the induction at \(j=i-N-J\) gives the needed comparison with \(A_{j+2N-2}\). No omitted comparison vector from NOTE12 is needed.

For **(v5)** and **(v6)**, the simultaneous induction is correctly ordered: prove (v5) first at the current \(i\), then (v6). The long maximum term in (v5) uses (v6) at the smaller index \(i-J-1\). In (v6), the cases \(i<N\), \(i=N\), and \(N+1\le i\le2N-1\) use the stated explicit initial values. The later estimates use smaller induction indices. The condition \(M\ge2\) justifies the comparisons involving \(J\) and \((M-2)D\).

The deductions (4)–(8) are valid whenever their terms exist. In particular,
\[
P'_{K+2}\le x_K+D+E\le x_K+a
\]
uses exactly \(D+E\le a\), and
\[
Q'_{K+2}\le P_{K+1}+D\le P_{K+1}+a
\]
follows from (v6). These are the additional bounds needed for the negative-sign words.

**Lemma 6 is PROVED (lines 79–88).** The endpoints are ordered, and both \(Z_K\) and \(O_K\) have length at least \(a-D>0\).

The translated intervals at lines 81–83 are correct. The mex verification covers all four blocks:

- In \(Z_K\), no option has value \(0\).
- In \(O_K\), the \(a\)-option is \(0\), and no option is \(1\).
- In \(B_K\), the active minimum supplies a zero option, while the active maximum supplies a one option.
- In \(B^*_K\), the switch from the \(Q\)-translated zero interval to the \(P\)-translated one is justified by (7). The final subcase for the one option uses (5) and (6), with the required short term already present.

The birth of a long term is harmless: \(x_J=A_J=MD\), so it does not create a nonempty \(B_J\) requiring a nonexistent predecessor option.

**The separation of \(2\) and \(3\) is PROVED (lines 92–101).** This step is necessary: periodicity of the zero and one sets alone does not establish periodicity of the whole Grundy word.

In **(H)**, the comparisons at lines 95–96 exclude every high-valued option from \(B^*\). Thus every such position has value \(2\). The use of (0′) when \(I=N-1\) is correct.

In **(A)**, the \(b\)-option is low. At a high position, at most one of the \(a\)- and \(c\)-options can be high, because zero and one options must both be present. The low/high status of every position is invariant under \(a+c\). If neither option is high, both positions separated by \(a+c\) have value \(2\). Otherwise the two successive exchanges \(2\leftrightarrow3\), through the common predecessor \(n-a-c\), give
\[
g(n)=g(n-a-c).
\]
This proves the asserted period without an unbounded backward recursion.

In **(B)**, the stated \(b,c\)-option pairs are correct:
\[
(1,0)\quad\text{on }B,\qquad (0,1)\quad\text{on }B^*.
\]
The remaining dependence is therefore the alternating \(2/3\) chain along subtraction by \(a\).

The bounded-chain sentence should explicitly invoke the repaired NOTE12 §5: sufficiently late regions have bounded width between long clean stretches. A chain reaches a clean stretch after boundedly many short steps. It cannot continue through three successive clean \(B^*\)-blocks, since that would require
\[
A_{K+1}-x_{K-2}>2a,
\]
whereas (v5) and \(N\ge2\) give
\[
A_{K+1}-x_{K-2}\le2D<2a.
\]
Thus the letters are determined by a bounded portion of the invariant skeleton. This supplies the justification for the final sentence of line 101.

**The least-period argument is PROVED (lines 105–107).** The zero indicator is sufficient for the Fine–Wilf step. Once the local period \(\gcd(p',h)\) is obtained on a sufficiently long clean stretch, the global \(p'\)-periodicity extends it throughout the tail.

Because \(Z_K\) and \(O_K\) are nonempty, the \(Z_K\) are exactly the maximal zero runs. A shift by \(h\) therefore induces a fixed translation of their indices. On a clean stretch that translation is \(N\), giving
\[
x_{K+N}=x_K+D
\]
throughout the tail. The adjacent clean states must then agree, forcing the excluded boundary equality in strict (A) or strict (B).

In (H), a least period maps zero-run starts to zero-run starts. Writing
\[
p=2aj-s,\qquad u_{K+j}=u_K+s,
\]
and using \(h=np\), one obtains
\[
nj=N,\qquad ns=D.
\]
Hence
\[
p=h/n,\qquad n\mid\gcd(N,D).
\]

At the upper equality, \(Pu=u\) supplies the additional period \(a+c\). At the lower equality, \(Ru=u\) supplies \(c-a\); together with \(h\), this supplies \(b+c=h+(c-a)\). These prove exactly the two gcd divisibility assertions. They do **not** prove equality with those gcds.

**The preperiod argument has a repairable GAP (lines 109–111).** The sentence

> “So for large M the relative place of n does not depend on M”

needs a finite-profile argument. Local independence of a region alone does not immediately locate the last mismatch, especially when it lies at the end of a long clean stretch.

For each fixed finite number of turns, use
\[
K=tMN+\kappa,\qquad
x_K=tMD+X_t(\kappa),\qquad
A_K=tMD+\mathcal A_t(\kappa).
\]
The long recurrence inputs then have fixed local offsets. For example,
\[
x_{K-J-1}+Y
=tMD+X_{t-1}(\kappa-I-1)+y.
\]
The normalized recurrence is therefore independent of \(M\). Physical word endpoints have the form
\[
tMh+\text{a fixed local offset}.
\]

Enlarge each region by a fixed buffer. Its skeleton is independent of sufficiently large \(M\). Its letters have the same property by induction on the turn:

- In a region, the short options use a bounded preceding window and the long option uses the preceding turn at a fixed local offset.
- Inside a clean stretch, the skeleton is \(h\)-periodic.
- A high-valued \(a\)-chain there has bounded length, so the remaining letter dependence uses the preceding turn at \(n-c\) or \(n-a-c\).

Thus increasing \(M\) only inserts additional copies of an \(h\)-periodic word between fixed buffered profiles.

The repaired NOTE12 arguments and the bounded chains give a turn bound for exact periodicity independent of sufficiently large \(M\). Only finitely many profiles can therefore contain the last mismatch
\[
g_M(n)\ne g_M(n+p_M).
\]

In (A) and (B),
\[
p_M=Mh+(a+r)\quad\text{or}\quad Mh+(b+r),
\]
so this comparison uses fixed offsets in adjacent turns. In (H), including both equality cases, the entire late word is determined by the fixed state \(u\); hence its least period is independent of \(M\).

Within an intervening clean stretch, the mismatch pattern is \(h\)-periodic. Its rightmost mismatch, if present, consequently has a fixed offset from that stretch’s right boundary. The last mismatch among the finite collection is eventually
\[
n_{\mathrm{last}}(M)=sMh+\beta
\]
for fixed integers \(s,\beta\). If there is no mismatch, \(\ell=0\); otherwise \(\ell=n_{\mathrm{last}}+1\). Therefore
\[
\ell(c+h)-\ell(c)=sh.
\]
This completes the preperiod proof. It supplies neither an explicit stabilization threshold nor a closed formula for \(s\).

**The excluded scope is accurate (lines 27, 126, 133–135).** Within the last odd band,
\[
I=N-1,\qquad 2D-y>a
\]
is equivalent to \(r>h-D\). The exclusion is essential for the proposed words.

Indeed, for any excluded parameters and \(M\ge2\), put
\[
J=(M+1)N-1,\qquad K=(M+2)N-2,\qquad n=(M+2)h-2a.
\]
The recurrence gives
\[
A_K=A_{K+1}=(M+1)D,\qquad x_K=MD+y.
\]
The proposed intervals place
\[
n\in B^*_K,\quad n-a\in B_K,\quad
n-b\in B^*_J,\quad n-c\in O_{N-2}.
\]
If the word formula held at these positions, the options would be two high values and a \(1\), with no zero. Their mex would be \(0\), contradicting \(n\in B^*_K\). Thus the proposed word formula cannot hold throughout any excluded game.

This does not assert that every excluded game violates the period table.

For the stated counterexample,
\[
(a,b,c)=(3,7,189),\quad h=10,\quad M=18,\quad I=1,\quad y=0.
\]
It is outside (0′), since \(4>3\). Direct finite-memory certification gives
\[
(\ell,p)=(374,2),
\]
whereas the table would predict \(b+c=196\).

The distinction between exact and divisor conclusions is stated correctly. Equality in the last three rows remains unproved in general. The even band and the remaining negative-sign tail residues remain outside the theorem.

**Numerical verification.** These are finite computations, separate from the proofs above. All runs were sequential, used small working sets below 3 GB, and used no Lean process.

| Check | Coverage | Result |
|---|---|---|
| Independent signed recurrence and Lemma 5 checks | \(2\le N\le8\), \(1\le D\le10\), every \(I,y\), \(M=2,3,4\): **6,825 sets** | No failure |
| Independent word check | \(2\le a\le10\), \(2\le N\le5\), \(D<a\), every \(I,y\), \(M=2,3,4\), \(5(J+N+1)\) units | **7,980 covered games**, **10,343,310 positions**, no failure |
| Excluded word controls in that range | **840 games** | Every game failed the proposed words |
| Independent direct periods and preperiods | **5,277 games** in **1,759 three-\(M\) groups** | All table and affine-increment checks passed |
| Supplemental checks | Word family (F) for \(2\le a\le100\); **3,465** excluded-band witnesses | No failure |

The direct checks covered the complete grid \(a\le8,N\le5,D<a\), subject to (0′), plus 327 accepted seeded random parameter sets with \(a\le45,N\le7\). Each group used multipliers \(M,M+1,M+3\). Repeating a full recurrence-memory window certified indefinite periodicity; a prefix-function calculation determined the least period, and the last mismatch determined the least preperiod. The longest generated sequence contained **2,094,820 values**.

The six supplied programs `dual.py`, `lem5.py`, `word2.py`, `opt.py`, `lawall.py`, and `law2.py` all exited successfully and reproduced their submitted logs byte for byte. This includes the 14,727 covered games in `lawall.py` and 2,274 covered three-\(c\) sets in `law2.py`.

The stronger equalities observed in the last three rows remain **numerical evidence**, not additional proved conclusions.

Line 122 should say either “affine in \(M\), with slope a multiple of \(h\)” or “affine in \(c\), with integer slope.” For example, the independently certified games \(\{2,9,c\}\) at \(c=199,210,232\) have \(\ell=202,213,235\): the slope in \(c\) is \(1\), while \(h=11\).

The independent sources and results are retained as `independent_checks.py`, `direct_mex.c`, `direct_cases.py`, `supplemental_checks.py`, their JSON results, `direct_results.tsv`, and the replay outputs under `replay/`. No novelty claim or independent literature-verification claim is made.

Execution limitation: `nice` could not change process priority. The original checker nevertheless completed successfully; the denied priority operation was not retried.

Last verification: **2026-12-24 18:32:31 JST**.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a note in English (`NOTE13.md`, not included), written before the text of [AMR-2026-048](../papers/subtraction-games-near-odd-multiple-odd-band/paper.md); its line numbers refer to that note. NOTE12 is the note reviewed in ANS-564, also not included. The note treats the case σ = −1 of the paper; in the three rows of the case (H) it had only divisibility. The numbers of the statements changed: Theorem 2 of the note is part of Theorem 1 of the paper (not its Theorem 2), Lemmas 5 and 6 of the note are Lemmas 2 and 4 of the paper, the conditions (0) and (0′) are (1) and (2), and Sections 4 and 5 of the note are in Sections 7 and 8. The corrections asked for were made, and the repairs are used in the paper, with credit (Section 15). The family in the report has M = 1, and the paper assumes M ≥ 2, so the family does not show that the bound C of the paper has to depend on a; see Section 1 of the paper and ANS-576. The equality in the last three rows, which the report calls unproved, is the subject of ANS-570. The programs written for the review are not included. The name of an internal folder was removed in one place, and the word “frozen” was replaced by “submitted”; nothing else was changed. SHA-256 of the original report: `7d56f9dcb7c5bd83cda3532038668e5f9473ab46a614b44339a9f1820798d092`.
