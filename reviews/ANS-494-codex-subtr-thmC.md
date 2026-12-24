**REQ-494 — Referee report**

**Verdict: Theorem C is PROVED by a hand argument. Theorem \(B_{10}\) is PROVED as a computer-assisted theorem, using the previously accepted Theorem A for \(a\le4\).** The repaired window certificates and integer-point test are correct.

One numerical range statement remains **WRONG as written**: `NOTE3.md:150` assigns all 25,940 comparisons to \(12\le a\le34\). The actual computation includes smaller \(a\), starting at each part’s own lower bound. There are **23,276 comparisons with \(12\le a\le34\)** and **2,664 with \(a<12\)**. This does not affect either theorem.

For literature, I found no result establishing Theorem C’s exact residue family uniformly in \(m,a,s\). Priority remains **unresolved** because the search was bounded and some sources were inaccessible. The unbounded-slope corollary itself already follows from Zhang’s Proposition 2.5.

Unless stated otherwise, line references below concern the submitted files.

| Claim or step | Verdict |
|---|---|
| Word definitions and lengths, `NOTE3.md:26–36` | **CORRECT** |
| Initial portion \(S_0\), lines 43–48 | **CORRECT** |
| Lemma 1, lines 52–67 | **CORRECT**, with the repeated-\(D_0\) indexing clarification below |
| Lemma 2, including primitivity, lines 69–74 | **CORRECT** |
| Alignment identities \((\alpha),(\beta)\), lines 78–82 | **CORRECT** |
| Cases (I) and (I′), lines 84–94 | **CORRECT** |
| Case (II), including both exceptions, lines 96–100 | **CORRECT** |
| Cases (III) and (IV), lines 102–112 | **CORRECT** |
| Periodic continuation and minimality, lines 116–121 | **CORRECT** |
| Theorem \(B_{10}\), lines 133–135 | **PROVED**, with the stated reliance on Theorem A |
| Window and lattice repairs, lines 127–130 | **CORRECT** on all supplied family certificates |
| Five corrections to NOTE2, lines 158–162 | **CORRECT** |
| Numerical range attached to 25,940 comparisons, line 150 | **WRONG as written; repaired above** |
| Absence of an exact prior theorem | **GAP in any definitive priority conclusion**; bounded non-detection only |

**Hand verification of Theorem C.**

Put
\[
k=2m,\qquad b=2ma,\qquad h=(2m+1)a,\qquad c=hq+b+s,
\]
where \(m\ge2\), \(a\ge2\), \(0<s<a\), and \(q\ge m-1\). Define
\[
\begin{aligned}
E&=0^a1^a,&T&=2^a,&B&=E^mT,\\
X&=0^{a-s}2^s1^{a-s}3^s,&
Y&=0^{a-s}3^s1^{a-s}2^s,\\
D_i&=E^{m-i}2^sE^i2^{a-s}\quad(0\le i\le m).
\end{aligned}
\]
Thus \(D_0=B\). Set \(T'_1=2^{a-s}3^s\) and \(T'_t=T\) for \(t\ge2\), and use the proposed words
\[
\begin{aligned}
S_0&=B^{q+1}3^sX^{m-1},\\
S_t&=E^tT'_tB^{q+1-t}D_1\cdots D_t\,2^sY^{m-1-t}
       &&(1\le t\le m-1),\\
C&=B^{q+2-m}D_1\cdots D_{m-1}2^s,\\
U&=S_0\cdots S_{m-2}E^{m-1}T'_{m-1}.
\end{aligned}
\]
All displayed powers of \(B\) are positive. Direct length calculation gives
\[
|S_0|=c+b-a,\qquad |S_t|=c+b\ (t\ge1),\qquad |C|=c+a.
\]
I verify \(g=UC^\infty\) below without using the numerical checks.

**The auxiliary local recurrence is correct.** For
\[
W=D_0^rD_1\cdots D_m,\qquad r\ge1,
\]
Lemma 1 asserts
\[
W(v)=\operatorname{mex}\{W(v-a),W(v-b),W(v+a)\},
\qquad b\le v<|W|-a.
\]
Since \(b=h-a\), the two longer addresses are obtained by advancing one \(a\)-block in the current or preceding \(D\)-block, with the stated wraparound. The complete mex classification is:

| Current location and letter | Predecessor values in the order \((-a,-b,+a)\) | Mex |
|---|---|---:|
| Even block of the initial \(E^{m-i}\): \(0\) | \((1\text{ or }2,1,1)\) | 0 |
| Odd block of the initial \(E^{m-i}\): \(1\) | \((0,0\text{ or }2,0\text{ or }2)\) | 1 |
| Inserted \(2^s\), \(i\ge1\) | \((1,1,0)\) | 2 |
| Even block of the later \(E^i\): \(0\) | \((1\text{ or }2,1\text{ or }2,1)\) | 0 |
| Odd block of the later \(E^i\): \(1\) | \((0,0\text{ or }2,0\text{ or }2)\) | 1 |
| Final \(2^{a-s}\), or the whole \(T\) in \(D_0\) | \((1,0,0)\) | 2 |

The boundary cases \(i=m\), the first block of either \(E\)-portion, and the final odd block are included in these alternatives.

At line 54, within \(D_0^r\), the actual successor of a nonfinal copy of \(D_0\) is another \(D_0\), rather than \(D_1\). This is harmless: in the relevant wrapping case, both successors supply \(0\). Reading “next block” as the actual next occurrence makes the indexing precise.

For the circle
\[
C_r=D_0^rD_1\cdots D_{m-1}2^s,
\]
the identity
\[
2^sD_0=D_m2^s
\]
allows Lemma 1 to cover all but \(s\) cyclic positions. The remaining positions are the \(s\) letters \(1\) at positions \([b,b+s)\) of \(D_m\); their three values are \((0,2,2)\), whose mex is \(1\). This proves Lemma 2’s cyclic recurrence.

Its primitivity argument is also valid. Between consecutive maximal \(2\)-runs, the intervening word is \(E^e\). The gaps with \(e=m\) form one nonempty proper cyclic cluster of exactly \(r\) consecutive gaps; every other gap has \(1\le e\le m-1\). A rotation preserving the word must fix the unique transition into that cluster, hence fix a run boundary and be the identity. Thus \(C_r\) is primitive.

**The initial portion \(S_0\) is correct.** Below \(c\), the sequence is the two-move word \(B^\infty\), ending at \(c\) with the first \(s\) letters of a \(2^a\)-run. On
\[
[c,c+a-s)
\]
the three option values are \((1,0,0)\), giving \(2\); on
\[
[c+a-s,c+a)
\]
they are \((2,1,0)\), giving \(3\).

For the subsequent \(X\)-copies, and later for the \(Y\)-copies in case (IV), the four intervals within a \(2a\)-block give:

| Offset | Option set for \(X\) | Output | Option set for \(Y\) | Output |
|---|---|---:|---|---:|
| \(0\le u<a-s\) | \(\{1,\delta\}\), \(\delta\in\{1,2\}\) | 0 | \(\{1,\delta\}\), \(\delta\in\{1,2\}\) | 0 |
| \(a-s\le u<a\) | \(\{0,1,3\}\) | 2 | \(\{0,1,2\}\) | 3 |
| \(a\le u<2a-s\) | \(\{0\}\) | 1 | \(\{0\}\) | 1 |
| \(2a-s\le u<2a\) | \(\{0,1,2\}\) | 3 | \(\{0,1,3\}\) | 2 |

This proves the asserted \(S_0\).

**The induction through \(S_t\) covers all positions.** Define the unmodified word
\[
M_t=E^tTB^{q+1-t}D_1\cdots D_{t-1},
\qquad |M_t|=hq+(2t+1)a,
\]
and
\[
Z_1=3^sX^{m-1},\qquad Z_t=2^sY^{m-t}\quad(t\ge2).
\]
Cancellation in the displayed concatenations gives
\[
\operatorname{suffix}_c(S_{t-1})=M_t[a:]\,Z_t.
\]
Likewise, the last \(b\) letters of \(S_{t-1}\) are
\[
F_1=1^{a-s}2^a3^sX^{m-1},
\]
or, for \(t\ge2\),
\[
F_t=1^{a-s}2^sE^{t-1}TY^{m-t}.
\]
These establish \((\alpha)\) and \((\beta)\), including the exceptional \(t=1\) alignment.

For \(u<b\), let \(i=\lfloor u/a\rfloor\). The front cases give exactly:

| Case | Block indices | Resulting letters |
|---|---|---|
| \(t\ge2\) | \(i=0\) | \(0^a\) |
| \(t\ge2\) | \(1\le i<2t\) | Letter \(i\bmod2\) |
| \(t\ge2\) | \(i=2t\) | \(2^a\) |
| \(t\ge2\) | \(2t<i<2m\) | \(0\) for odd \(i\), \(1\) for even \(i\) |
| \(t=1\) | \(i=0,1\) | \(0^a,1^a\) |
| \(t=1\) | \(i=2\) | \(2^{a-s}3^s\) |
| \(t=1\) | \(3\le i<2m\) | \(0\) for odd \(i\), \(1\) for even \(i\) |

For example, when \(t\ge2\), block \(2t\) has option values \(1,0\), and \(0\) or \(3\), giving \(2\). In the later odd blocks, none of the three options is \(0\); in the later even blocks, an option is \(0\) and none is \(1\). For \(t=1\), block \(2\) has the additional option pattern \(0^{a-s}2^s\), which produces the required split \(2^{a-s}3^s\). Thus neither front case suppresses a boundary exception.

For \(b\le u<|M_t|\), the word \(M_tD_t\) is a suffix of
\[
D_0^{q+2-t}D_1\cdots D_t.
\]
Lemma 1 therefore applies except for the two listed modifications:

* In the last \(a\) positions of \(M_t\), the forward reference is replaced by the beginning of \(Z_t\). For \(t\ge2\), only the first \(s\) positions change: their current letter is \(1\), and both short-move options are \(0\), so replacing the third option by \(2\) preserves mex \(1\). For \(t=1\), the current letter is \(2\), the short options are \(1,0\), and the third option is \(3\) or \(0\).
* The \(3^s\) in \(T'_1\) affects the difference-\(a\) reference only in case (I′), block \(3\). Its difference-\(b\) influence lies in a current \(1\)-block with a difference-\(a\) option \(0\); changing the other option from \(2\) to \(3\) preserves mex \(1\).

Both exceptions are therefore correctly handled.

In the following \(D_t\), put \(x=u-|M_t|\). The switch from the preceding \(S_{t-1}\) to the current \(S_t\) occurs at
\[
x=c-|M_t|=(2(m-t)-1)a+s.
\]
This lies in the last odd block of the initial \(E^{m-t}\), exactly at offset \(s\), as stated in line 103. Before the switch, the difference-\(c\) values avoid the current binary letter; after it, that odd block reads \(0\). The short-move option \(0\) supplies the mex needed for a current \(1\).

The inserted \(2^s\) reads \(0\) at difference \(c\), with both short options \(1\). In the later \(E^t\), the difference-\(c\) reference is \(S_t(a+z)\): it is the opposite binary letter, except in the last odd block, where it is \(2\) or \(3\), still preserving mex \(1\). The final \(2^{a-s}\) again reads \(0\). This verifies case (III).

Finally, the extra \(2^s\) has option values \((1,1,0)\). Each remaining \(Y\)-copy has precisely the four option sets in the preceding \(X/Y\) table. This verifies case (IV). Empty index ranges, particularly when \(t=m-1\), require no additional case.

Since \(S_{m-1}=E^{m-1}T'_{m-1}C\), the induction reaches the first complete \(C\). Thereafter all predecessors lie in the periodic portion, and
\[
w(n-c)=C(v+a)
\]
because \(|C|=c+a\). Lemma 2 proves every remaining mex equation. Uniqueness of the recurrence gives \(g=UC^\infty\).

**Both minimality conclusions follow.** Primitivity of \(C\) gives
\[
p=c+a.
\]
Also,
\[
|U|=(m-1)(c+b)+(2m-2)a.
\]

For \(m=2\), \(U\) ends in \(3\), whereas \(C\) ends in \(2\). Hence
\[
\ell=|U|=c+6a.
\]

For \(m\ge3\), the relevant suffixes are
\[
U:\quad 3^s1^{a-s}2^sE^{m-1}T,
\qquad
C:\quad \cdots1^a2^sE^{m-1}T.
\]
Their common suffix has exactly
\[
(a-s)+s+2(m-1)a+a=b
\]
letters; immediately before it the letters are \(3\) and \(1\). Thus periodicity extends backwards by exactly \(b\) positions.

There is also a direct minimality argument: that mismatching \(3\) is the last \(3\) in the entire sequence, and \(C\) contains no \(3\). Any period starting at or before that position would force infinitely many occurrences of \(3\). Consequently
\[
\ell=|U|-b=(m-1)(c+b)-2a.
\]
No gcd assumption enters the proof.

This establishes Theorem C and its stated limit
\[
\frac{\ell}{c}\longrightarrow m-1=\frac{k}{2}-1.
\]

**Theorem \(B_{10}\) and the repaired certificate mechanism.**

I audited the supplied kernels and replayed every family part. The finite-to-infinite reduction is sound:

* Coarse endpoints and their move-translates have form \(Ahq+K(a,s)\). `Qbound` separates distinct rates by at least \(h\).
* After \(t=1/a,\ v=s/a\), the quotient being bounded is affine in \((t,v)\). The finite endpoint and recession-direction calculations therefore give a uniform bound.
* Beyond that bound, each cut interval carries fixed segment labels and fixed phases modulo \(h\). Growing intervals already contain all phases at the threshold.
* Checking \(UVV\), together with \(|V|\ge c\), proves the recurrence throughout \(UV^\infty\).
* All repeated-block slopes are nonnegative, and the constituent runs are positive on their regions. I checked these structural conditions explicitly.

The corrected `_has_int`, `param.py:91–103`, is exact. If
\[
D=\operatorname{lcm}(\operatorname{den}\lambda_1,
                     \operatorname{den}\lambda_2),
\]
then
\[
\lfloor\lambda_2(a+D)+\mu_2\rfloor
-\lceil\lambda_1(a+D)+\mu_1\rceil
=
\lfloor\lambda_2a+\mu_2\rfloor
-\lceil\lambda_1a+\mu_1\rceil+D(\lambda_2-\lambda_1).
\]
Thus each residue class of \(a\bmod D\) has affine integer width. Testing its initial and final widths, or its direction of growth for an unbounded class, decides existence exactly. A separate implementation agreed on all **346 feasibility calls** in this replay. The old counterexample \(1\le s\le a/100\) is now correctly accepted with unbounded \(a\), rejected for \(a\le99\), and accepted for \(a\le100\).

The repaired `unique_window`, `provefam.py:124–144`, now retains the window at \(q_*=Q_0+10\). Every repeated segment there contains at least \(w+2\) copies. A unique width-\(w\) maximal-run window must meet a segment boundary; its neighborhood remains unchanged under further insertions. New interior windows already have multiple occurrences. Hence the final window remains unique for all larger \(q\), proving primitivity.

All **173** saved linear-period markers were unique at both \(Q_0+10\) and \(Q_0+31\), symbolically over their entire regions. Comparisons with the files reviewed in ANS-474 showed that the \(k=2,4,6,8\) records differ only in their markers: respectively 2, 4, 6, and 12 markers changed.

The coverage extension is valid with the strengthened conditions in `NOTE3.md:130`. Integer endpoints advance affinely along each residue class modulo the common denominator. Raw adjacency identities are periodic, and interval cardinalities are nondecreasing because lower-bound slopes do not exceed upper-bound slopes. The checks also establish \(H_i\ge L_i-1\), so empty intervals consume no integers and introduce no gap.

The complete replay gave:

| \(k\) | Parts | Symbolic mex checks | Maximum \(q_{\min}\) | Linear-period markers | Coverage \((A_0,D)\) |
|---:|---:|---:|---:|---:|---:|
| 2 | 8 | 371 | 1 | 3 | \((3,2)\) |
| 4 | 24 | 6,474 | 2 | 11 | \((5,6)\) |
| 6 | 50 | 26,884 | 3 | 29 | \((8,12)\) |
| 8 | 84 | 82,546 | 9 | 51 | \((10,60)\) |
| 10 | 126 | 162,502 | 14 | 79 | \((12,60)\) |
| **Total** | **292** | **278,777** | | **173** | |

Every \(Q_0\), check count, preperiod formula, and period formula matched the saved record. The normalized \(k=10\) table regenerated byte-for-byte.

For \(k=10\), the 126 parts have period types
\[
47(c+a),\quad32(c+b),\quad30h,\quad
2(h/2),\quad4(h/3),\quad8(h/5),\quad3(h/6).
\]
Comparisons on special-line regions were made as affine-function identities on those regions.

For \(5\le a\le11\), the individual certificate keys are exactly
\[
\{(a,r):5\le a\le11,\ 0\le r<11a\},
\]
with no duplicates: **616 classes**. I replayed the affine-endpoint checks, reproduced **1,105,127 symbolic tests**, verified the finite prefix ranges, and checked the marker or primitive-block conditions and the onset mismatches. The period types are **296 \(c+a\)**, **197 \(c+b\)**, and **123 constant**. Their constant-period divisors are precisely among \(1,2,3,5,6\). The largest recorded \(q_1\) is **16**.

For \(a\le4\), \(a+b=11a\le44\), so the previously accepted Theorem A applies. I inspected its **110 relevant records**, including their period types; I did not rerun the entire Theorem A archive.

Therefore all parameter classes required for Theorem \(B_{10}\) are covered.

**Numerical checks, distinguished from the proofs.**

A separately written direct-mex implementation used a prefix-function calculation for primitive periods and checked the preceding mismatch for the preperiod.

| Check | Explicit range | Instances | Failures |
|---|---|---:|---:|
| Theorem C | \(2\le m\le18\), \(2\le a\le8\), all \(s\), \(q\in\{m-1,m,m+7\}\) | 1,428 | 0 |
| Additional Theorem C cases | \((m,a)=(24,11),(31,9),(40,7)\), all \(s\), \(q=m+3\) | 24 | 0 |
| Family certificates | Two lattice points per part, at \(q_{\min}\) and \(Q_0+31\), all five \(k\) | 1,168 | 0 |
| Individual \(k=10\) certificates | Every class at \(q_1,q_1+7,Q+19\) | 1,848 | 0 |

The family samples reached \(a=79\) and \(q=45\). All sampled words, primitive periods, and preperiods matched.

I also reproduced the author’s 498 Theorem C comparisons; the 504 checks of each auxiliary lemma; the 1,512 alignment checks; and the 336 common-suffix checks. The controls rejected all 400 single-letter changes, all 126 changed-\(c\) instances, and all 120 altered-\(D_1\) instances.

The \(k=10\) family mutation controls reproduced **1,510 rejections out of 1,512**. Both accepted mutations merely add a block to a constant-period \(V\), preserving the sequence and the claimed invariants.

The C solver comparison reproduced **25,940 matches and zero coverage defects**. Its correct range description is:

> Each family part was tested from its own lower bound on \(a\) through \(a=34\), at four consecutive \(q\)-values starting at \(q_{\min}\). Coverage was complete and unique for \(12\le a\le34\).

The count restricted to that latter range is
\[
4\sum_{a=12}^{34}11a=23,276.
\]
This repairs `NOTE3.md:150`.

**The five NOTE2 corrections are correct.**

| Correction in `NOTE3.md` | Verdict and qualification |
|---|---|
| Line 158: \(k=2\) period summary | **CORRECT.** For \(j=0\), split at \(s=a/2\); for \(j=1\), \(p=3a\); for \(j=2\), \(p=3a\) at \(s=0\), otherwise \(c+a\). |
| Line 159: maxima of \(q_0\) | **CORRECT.** These are family-certificate thresholds, not maxima over every auxiliary archive or least possible thresholds. |
| Line 160: range of `famcheck.py` | **CORRECT.** The same qualification must also be applied to NOTE3 line 150. |
| Line 161: \(q_G=q_P+1\) | **CORRECT as a scope correction.** The indexed external statement gives this relation in Phase I, while the pure phases have both preperiods zero. |
| Line 162: replace saved windows by `v2/` | **CORRECT.** All replacement markers passed the replay and uniqueness checks. |

**Literature assessment.**

The unbounded-slope conclusion should explicitly credit **Zhang, Proposition 2.5(5)**. Take \(b=2m\), \(c=(2m+1)t\), and \(t\ge m\). That proposition gives
\[
\ell=(m-1)(c+2m+2)-2m,\qquad p=c+1.
\]
Hence \(\ell/c\to m-1\), already establishing slopes unbounded in \(m\). Dilation supplies the same conclusion for any fixed smallest move \(a\). This does not establish Theorem C’s nonzero-\(s\) residue family. [Zhang, author’s revised manuscript, Proposition 2.5](https://zhangshenxing.github.io/publications/Zhang2024tcs%20On%20the%20linearity%20of%20the%20periods%20of%20subtraction%20games.pdf)

Manabe’s classification determines pure periodicity and its least periods, and explicitly leaves general least eventual periods with positive preperiod undetermined. It therefore does not subsume Theorem C. [Manabe, *Purely Periodic Three-move Subtraction Games*, scope](https://arxiv.org/html/2609.05358v3)

The indexed four-phase soliton abstract already states an unbounded-slope conclusion for a family with smallest move \(1\). Its exact family differs from Theorem C’s. I could read the indexed abstract, but not the full AIRR page or the supplied Zenodo record; I therefore do not certify the full theorem or its DOI association here. [Indexed soliton abstract](https://airr.science/papers/ARR-2026-3BW0CKW16W9KNB78/versions/v1/)

Jo’s repository describes the family \(\{a,a+p,2p-a\}\). Imposing \(a+p=ka\) forces the third move to be \((2k-3)a\), a multiple of \(a\), whereas Theorem C has \(c\equiv s\not\equiv0\pmod a\). Thus the described family does not contain Theorem C. I inspected the repository README, not its Lean proofs. [Jo’s repository](https://github.com/insammael/ward-subtraction-lean/blob/main/README.md)

The other family described in NOTE3, \(2a<b<c<3a\), cannot contain a Theorem C instance because \(b=ka\ge4a\). Its primary Zenodo document was unavailable, so this comparison is conditional on the family description being accurate.

Searches on **2026-12-24 JST** included exact forms `{a, ka, c}`, `{a,4a,c}`, subtraction-game/preperiod/unbounded-slope terms, the three supplied Zenodo identifiers, site-restricted OEIS searches, and bounded GitHub file/issue searches in `the-omega-institute/trureturing` and pull-request searches in `lefttosolve2/open-math-agents`. I also inspected Zhang’s manuscript and Manabe’s current HTML. **No matching uniform exact theorem was located. This is not an exhaustive priority determination.**

**Reproducibility and limits.**

The principal artifacts are `audit_replay.py`, `independent_checks.py`, `metadata_audit.py`, and `verify_artifacts.py`, with corresponding logs in the same directory. Final artifact verification exited successfully.

I read NOTE3 before completing the hand reconstruction, so this is **not a blind proof review**. The direct-mex/primitive-period implementation was written separately and does not call the author’s solver or candidate builder. The symbolic replay uses the supplied audited kernels.

The inaccessible literature sources are the remaining limitation on the priority assessment. No mathematical or certificate-verification task remains blocked.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a note (`NOTE3.md`, not included), written before the text of [AMR-2026-035](../papers/subtraction-games-a-ka-c/paper.md). Theorem C of the note is Theorem 3 of the paper, proved in Section 7, and Lemmas 1 and 2 are Lemmas 9 and 10 there. Theorem B_10 is the case k = 10 of Theorem 4. Theorem A is Theorem 3 of [AMR-2026-028](../papers/subtraction-games-three-moves/paper.md). The range of the 25,940 comparisons is stated in Section 9 as the report says. “NOTE2” is the note reviewed in ANS-474. The programs written for the review are not included. Names of internal folders and files and links to files on the reviewer's machine were removed or replaced; nothing else was changed. SHA-256 of the original report: `efccd6df88a016351157e442ae263f1249e0347d3c009a088c0ef172092a0170`.
