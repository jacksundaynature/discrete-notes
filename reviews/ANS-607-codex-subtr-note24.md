**ANS-607 — Referee report on frozen NOTE24**

**Overall verdict: Theorems 9 and 10 and Corollary 11 are PROVED**, using the cited results of NOTE22, Low’s period-equality theorem, and dilation. The omitted transport argument identified in ANS-602 is now supplied, including overlaps. I found no remaining mathematical gap in the main argument.

The delicate points—induction in Lemmas 4–5, the comparison (*), target transport, the Fine–Wilf interval, and the outcome-preperiod claim—are justified below. Two qualifications are needed in the literature discussion: the Zenodo result assumes \(a\ge3\), and the assertion that all three moves are odd requires normalization by their common gcd.

All NOTE24 line references refer to the version supplied with the request.

| Item | Verdict |
|---|---|
| Lemma 0, lines 17–20 | **CORRECT / PROVED** |
| Lemma 1, lines 24–27 | **CORRECT / PROVED** |
| Lemma 2, lines 29–37 | **CORRECT / PROVED** |
| Lemma 3: no new overlaps, lines 39–42 | **CORRECT / PROVED** |
| Lemmas 4–5 and their induction order, lines 44–64 | **CORRECT / PROVED** |
| Time comparison (*), lines 60–63 | **CORRECT / PROVED**, with the explicit timing justification below |
| Exact transport corollary, lines 66–67 | **CORRECT / PROVED** |
| Stabilization, lines 71–76 | **CORRECT / PROVED** |
| Lemma 6, lines 78–80 | **CORRECT / PROVED** |
| Lemma 7, lines 82–89 | **CORRECT / PROVED** under the stated stabilized-regime hypotheses |
| Theorem 8, lines 91–102 | **CORRECT / PROVED** |
| Theorem 9, lines 106–107 | **CORRECT / PROVED** |
| Theorem 10, lines 109–117 | **CORRECT / PROVED** |
| Corollary 11(a), lines 119–123 | **CORRECT / PROVED** |
| Corollary 11(b), lines 121–123 | **CORRECT / PROVED**, with the expanded argument below |
| The \(r=0\) consequence, line 129 | **CORRECT / PROVED** |
| Numerical claims, lines 133–139 | **Reproduced in part; independently supported over the ranges reported below** |
| Historical attribution, line 151 | **CORRECT**; the unnormalized parity parenthesis needs correction |
| Zenodo comparison, line 155 | **CORRECT for \(a\ge3\)**; that restriction should be stated |

**1. Lemma 0 and the infinite sequence of rows.**

The finite-horizon construction is sound. For fixed \(t\), the initial segment of lap \(t\), expressed in the coordinate \(n=tc+\theta\), depends only on \(a,b,r,\theta\). Short predecessors remain within the already determined portion of that lap or its initial row. The long predecessor belongs to lap \(t-1\); beyond its initial portion, NOTE22’s eventual-within-lap \(h\)-periodicity supplies its value.

The same argument determines activation and deactivation times. By NOTE22 Theorem 1(ii), every change has already occurred within a bounded initial portion of the lap, so these times are included in the finite comparison.

Consequently, the rows and times obtained for different sufficiently large representatives of \(c\equiv r\pmod h\) agree on every common finite horizon. This defines a coherent infinite sequence. It does **not** assume that NOTE22’s finite-horizon estimates apply indefinitely to one fixed \(c\).

**2. Lemmas 1–3: local structure, unique ancestors, and overlap ancestry.**

Lemma 1(c) follows from independence of \(F_{t-1}\) and maximality of \(Y_t\) in its complement. A run of three vertices outside \(Y_t\) must have its middle vertex in \(F_{t-1}\), with its two endpoints outside \(F_{t-1}\). Otherwise maximality forces a vertex of that run into \(Y_t\). This also proves the exterior-neighbor assertions. Applying this description to two overlapping triples excludes three consecutive kink origins.

Thus every free component containing a kink of \(F_t\) has two or three vertices. Its maximal independent sets choose exactly one endpoint of each free edge, proving Lemma 2(a). For a nonoverlap, the endpoint already belonging to \(Y_t\) survives by NOTE22 Theorem 1(iv), proving part (b).

For part (c), a new kink cannot have both endpoints forbidden, by independence of \(F_t\). It cannot have both endpoints free either: maximality would force the two exterior neighbors to be free and selected, producing three consecutive kink origins in \(V_t\).

Exactly one endpoint is therefore forbidden. This determines the unique ancestor:

\[
\begin{array}{c|c|c}
\text{Forbidden endpoint}&\text{Ancestor}&\text{Sign}\\ \hline
w\oplus1& w\ominus1-r&+1\\
w&w\oplus1-r&-1
\end{array}
\]

This proves uniqueness and the forbidden-endpoint descriptions used subsequently.

Lemma 3 is also correct. Equal signs immediately give \(y=x+r\). In either opposite-sign case, the proposed configuration creates a free vertex that Lemma 2(c) requires to be forbidden. Both contradictions in lines 41–42 are valid, including cyclic wraparound.

Hence every new overlap has a unique old overlap as its ancestor, and its two constituent kinks had equal signs. In particular, overlap count cannot increase.

**3. Lemmas 4–5: the induction is not circular.**

The dependency order is

\[
5(0),\quad
\Delta_0\text{ bound},\quad
(*)_0,\quad
4(0),
\]
followed, at each positive \(t\), by
\[
5(t),\quad
\Delta_t\text{ bound},\quad
(*)_t,\quad
4(t).
\]

Here \(5(t)\) uses only \(5(t-1)\) and \(4(t-1)\). The bound for \(\Delta_t\) uses \((*)_{t-1}\), not \((*)_t\). The current comparison \((*)_t\) then uses that already established bound.

For \(5(t)\), selecting the two endpoints of the three-vertex free component gives signs \((+,-)\), and neither candidate survives.

If its middle vertex is selected, the two cases in the note exhaust the possibilities:

- In case (N), persistence backwards forces an adjacent pair of old kinks whose translated free component selected its middle vertex. This contradicts \(5(t-1)\).
- In case (T), both current kinks are overlaps. The current kink lying in \(F_{t-1}\) has a negative-sign ancestor. Lemma 3 makes that ancestor part of a surviving equal-sign overlap. Both ancestors have no adjacent kink by \(5(t-1)\), so \(4(t-1)\) makes their signs positive—a contradiction.

For \(4(t)\), the four exterior neighbors of the two isolated overlapping kinks belong to \(Y_t\). Since the translated neighbors lie outside \(F_{t-1}\), the two relevant source neighbors were absent from \(Y_{t-1}\). They therefore activate during lap \(t\).

At \(t=0\), the representatives used in line 56 give

\[
\Delta_0(x)
=(x-a)-(x+a-b)
=b-2a.
\]

For the induction step, write
\[
x=k+r\oplus1.
\]
The previous comparison (*) gives
\[
\alpha_t(x\ominus1)
=\alpha_{t-1}(k\ominus1)+a.
\]
The vertex \(x\oplus1\) deactivates at
\[
\alpha_{t-1}(k\oplus2).
\]
Activation of \(x\oplus2\) must wait at least another \(a\), so
\[
\alpha_t(x\oplus2)
\ge \alpha_{t-1}(k\oplus2)+a.
\]
Subtracting proves
\[
\Delta_t(x)\le\Delta_{t-1}(k)\le b-2a.
\]

The weak inequality is essential; equality occurs frequently.

**4. The time comparison (*) is valid.**

One timing fact deserves explicit citation. If a residue is selected in the initial row of a lap and is eventually forbidden by the long move, it remains selected until the first occurrence at which its long predecessor becomes selected. Before that occurrence, NOTE22’s persistence lemma propagates its selected value by \(h\); at that occurrence the long option forces its value to zero.

Thus the exact deactivation assertions in lines 57 and 61 follow from the recurrence and persistence, as in NOTE22’s proof—not from “at most one change” alone.

Put
\[
v=x+r,\qquad
A=\alpha_t(x\ominus1),\qquad
B=\alpha_t(x\oplus2).
\]
The exterior blockers of the free pair \(\{v,v\oplus1\}\) deactivate at offsets \(A\) and \(B\). The long-move conditions have cleared before the corresponding activation opportunities, by the inequalities in line 62.

The two competing first opportunities are therefore
\[
e=A+a,\qquad e'=B+b.
\]
They cannot coincide because they belong to distinct residues modulo \(h\). Moreover,
\[
\Delta_t(x)<b-a
\quad\Longleftrightarrow\quad
e<e'.
\]

The potentially delicate last step is correct:
\[
e'-a\equiv e\pmod h,
\]
and
\[
e'-a>e-a>e-h.
\]
Hence \(e'-a\ge e\). Once \(v\) activates at \(e\), every possible activation of \(v\oplus1\) from \(e'\) onward sees a selected \(a\)-predecessor. It cannot activate.

This proves
\[
s_t(x)=+1,\qquad
\alpha_{t+1}(v)=\alpha_t(x\ominus1)+a.
\]
Since \(b-2a<b-a\), the established bound for \(\Delta_t\) supplies the hypothesis.

The conclusion concerns isolated overlapping kinks. “Every overlap always has positive sign” would be false when adjacent kinks are present.

**5. The transport corollary fully supplies the ANS-602 repair.**

For an isolated source kink, the free component is the two-vertex path
\[
\{v,v\oplus1\}.
\]

| Selected vertex | Sign | New kink |
|---|---:|---|
| \(v\) | \(+1\) | \(v\oplus1\) |
| \(v\oplus1\) | \(-1\) | \(v\ominus1\) |

The exterior forbidden vertices ensure that the indicated candidate really is a kink. Lemma 5 removes every adjacent pair, and Lemma 2(c) supplies all new kinks and their unique ancestors.

Therefore the equality of sets, the precise survivor criterion, and injectivity are all proved. These were the missing ingredients in NOTE23’s earlier inclusion-only justification.

Cyclic order preservation also follows. Consecutive surviving source kinks have distance \(D\ge2\); their candidate distance is
\[
D+s(y)-s(x)\ge0.
\]
Equality would make two distinct ancestors share an image, which injectivity excludes.

**6. Stabilization, Lemmas 6–7, and Theorem 8.**

Both kink count and overlap count are nonincreasing nonnegative integers. Each therefore changes only finitely often. After their last changes, every kink survives, no adjacent kinks remain, and every overlap survives as an overlap. Lemma 0 makes this argument independent of the chosen sufficiently large \(c\).

Lemma 6(a) follows by alternating the row between consecutive kink origins. Their distance is odd, and these arcs reconstruct the row on every class containing a kink.

For Lemma 6(b), a proper nonempty set of occupied classes has a boundary \(C,C+r\), because \(\gcd(g,r)=1\). The kink-free target class is alternating, so source-kink signs alternate. The computation in line 80 correctly shows that these signs persist as the boundary is transported. A consecutive \((+,-)\) pair would then have its positive odd separation decrease by two every lap. This is impossible without a collision and loss, contradicting stabilization.

For Lemma 7, translate the next configuration by \(-r\). If
\[
v=x+r,\quad s=s(x),\quad z=\tau(x)=v\oplus sd,
\]
the point seeking a target becomes \(v\oplus s\), while the old target’s image becomes \(z\oplus s(z)\). Their displacement in direction \(s\) is
\[
d+s\,s(z)-1.
\]
This gives exactly the three cases stated in lines 85–87.

The exclusion of an intervening image is valid. There were no old kinks inside the old target arc. Since images move only one step, a possible entrant must originate at \(v\ominus s\) or \(z\oplus s\). The first is excluded by the selected endpoint determining \(s(x)\); the second is excluded by absence of adjacent kinks. When the signed displacement is \(-1\), the new open arc is empty. Preservation of nonoverlap ensures that the point seeking a target is not itself a new kink.

These arguments also work by lifting an arc to integer coordinates when its two ends represent the same sole kink of a class.

Theorem 8 now follows. Each transported target distance eventually becomes constant. An eventually constant sign propagates to its target, then to every kink in the same class; coprimality propagates it through all classes. Persistent overlaps provide such a positive sign. A stabilized distance at least three also provides an eventually constant sign. In the remaining case every distance is one, so every image is an old target:
\[
K_{t+1}=K_t.
\]
Reconstruction gives \(Y_{t+1}=Y_t\).

The displayed alternatives need not be mutually exclusive. In applying Theorem 10, a stationary row belongs to case (H), even if a translation identity is also satisfied.

**7. Theorem 9: the finite-horizon application is sufficient.**

For each residue \(r\), Theorem 8 supplies a fixed row or a translation regime after an index depending only on \(a,b,r\). NOTE22 Theorem 4 needs only a further finite number of laps to establish an actual periodic outcome tail. Choosing \(c\) sufficiently large validates the whole required horizon.

The positive-sign case has the class-occupation hypothesis required by NOTE22 Theorem 4(A). The negative-sign and kink-free cases use part (B); the fixed case uses part (H). No overlap-free hypothesis is needed in those timing arguments.

For
\[
e=\gcd(a,b,r)=\gcd(a,b,c),
\]
dilation reduces to primitive moves. Each symbol of the reduced sequence is repeated \(e\) times, and the least period is multiplied by \(e\). This statement applies to eventual periods with positive preperiod, as explicitly stated and proved in Manabe’s Lemma 4. [Manabe, Lemma 4](https://arxiv.org/html/2609.05358v3)

Low’s Theorem 1.1 identifies the least eventual outcome and Grundy periods for ordinary games with at most three moves, including positive preperiods. Its scope is exactly what is required here. [Low, Theorem 1.1](https://arxiv.org/html/2612.36820v1)

Finally, taking a maximum over the finitely many residues gives \(N(a,b)\).

**8. Theorem 10: the interval is long enough.**

In case (H), the eventual outcome word is the row \(Y\) repeated modulo \(h\). Its least period is
\[
q=\min\{k\ge1:Y+k=Y\},
\]
and \(q\mid h\). Lemma 0 makes \(Y\), hence \(q\), independent of \(c\) within the fixed residue class.

In a nonstationary case, let \(P=c+a\) or \(P=c+b\), and enlarge \(t_3\), if necessary, so that the outcome tail from \(t_3c\) is \(P\)-periodic. Its least eventual period \(p\) divides \(P\). Its \(p\)-periodicity extends throughout that tail: translate any proposed equality far enough forward by multiples of \(P\), then translate back using \(P\)-periodicity.

If \(p<P\), then
\[
p\le\frac P2\le\frac{c+b}{2}.
\]
The interval
\[
I=[t_3c+t_3h,(t_3+1)c)
\]
has length \(c-t_3h\) and periods \(h\) and \(p\). A concrete sufficient condition for the length assertion in line 114 is
\[
c\ge 2(t_3+1)h+b,
\]
because it gives
\[
|I|=c-t_3h\ge p+h.
\]

Fine–Wilf therefore gives period
\[
d=\gcd(p,h)
\]
on \(I\). The interval contains a complete \(p\)-block, and \(d\mid p\), so its infinite \(p\)-periodic continuation is \(d\)-periodic. In particular, it is \(h\)-periodic.

The consecutive terminal rows are then equal. By the one-change property, equality of consecutive rows forces permanent stationarity, contradicting the non-(H) hypothesis.

Thus \(p=P\). The uniqueness-of-divisible-pair-sum assertion at line 117 follows as stated.

**9. Corollary 11(b): a complete version of the outcome-preperiod argument.**

Fix \(a,b,r\), first with \(\gcd(a,b,r)=1\). The least eventual outcome period has the form
\[
p(c)=\varepsilon c+\kappa,
\qquad \varepsilon\in\{0,1\},
\]
with fixed integer \(\kappa\). There is also a fixed integer \(J\) such that every mismatch
\[
z(n)\ne z(n+p(c))
\]
occurs before \(Jc\), for all sufficiently large \(c\equiv r\pmod h\).

Choose a constant \(B\), independent of \(c\), large enough to cover the initial nonperiodic portions of all relevant laps and all boundary crossings caused by \(\kappa\). In each lap write \(n=tc+\theta\).

For \(0\le\theta<B\), both compared values are determined independently of \(c\) by Lemma 0 and the settled row where necessary. Thus each possible mismatch contributes a candidate
\[
n=tc+d
\]
with fixed \(d\).

For \(c-B\le\theta<c\), the same reasoning from the right boundary gives candidates
\[
n=(t+1)c-d
\]
with fixed positive \(d\).

In the central interval \(B\le\theta<c-B\), both compared values are settled row values. Their mismatch status depends only on \(\theta\bmod h\). Since \(c\bmod h=r\) is fixed, the last occurrence of any mismatching residue before the right end also has the form
\[
n=(t+1)c-d
\]
with fixed \(d\).

There are finitely many laps, boundary offsets, and residues. The last mismatch is consequently the maximum of finitely many affine functions
\[
A_ic+B_i
\]
with integer coefficients, whose availability is independent of \(c\). Such a maximum is eventually one affine function: first maximize its slope, then its intercept. If no mismatch exists, the preperiod is zero.

Adding one proves the claimed eventual integer-affine outcome preperiod.

For \(e>1\), dilation multiplies the reduced preperiod by \(e\). If the reduced expression is \(A(c/e)+B\), the original expression is \(Ac+eB\), retaining integer coefficients.

This proves precisely the outcome-preperiod assertion. It does not prove affine Grundy preperiods.

**10. Numerical verification.**

I wrote `check.cpp` independently from the outcome recurrence and mex definition, before inspecting the supplied checking programs. It does not import author code.

| Independent check | Range or count | Result |
|---|---:|---|
| All base triples \((a,b,r)\) | \(1\le a<b,\ a+b\le40,\ 0\le r<h,\ c=70h+r\): **10,450 games** | All pass |
| Additional representatives | \(h\le24,\ c=71h+r,72h+r\): **4,444 games** | All pass |
| Exact kink-set transport | **595,512 transitions** | All pass |
| Isolated-overlap sign, new neighbors, \(\Delta\)-bound, and exact timing (*) | **248,921 instances each** | All pass |
| Adjacent-pair signs | **2,852 instances** | All pass |
| Target transport and distance/sign rule, with applicable local hypotheses enforced | **1,464,024 instances** | All pass |
| Certified infinite outcome and Grundy tails; least-period equality and predicted exact period | **14,894 games** | All pass |
| Independence of rows and activation/deactivation times across three \(c\)-values | **2,222 triples** | All pass |
| Outcome-preperiod second differences across those values | **2,222 triples** | Zero throughout |

Rows and times were examined through lap \(T+2\), where \(T=h+12\). Each infinite-tail certificate checked the proposed shift over a full maximum-lag window of length \(c\); the recurrence then forces continuation. Least periods were computed from the certified repeating words.

The deliberately false controls failed:

- Strict inequality \(\Delta<b-2a\): **193,785 failures**.
- Every overlap has positive sign: **480 failures**.
- The period always divides \(a+c\): **7,328 failures**.
- The outcome preperiod is constant across the sampled \(c\)-values: **691 failures**.

The independent results are recorded in `independent.log`.

Afterwards, I ran the supplied programs:

- `edge.py`, \(3\le h\le24\): **2,222 triples**, no exceptions. The output is byte-for-byte identical to frozen `logs/edge24.txt`.
- `affine.py`, \(h\le18\), including outcome-preperiod checks: **924 residue triples**, **2,772 period samples**, no exceptions.

The rerun logs are `author-edge24.log` and `author-affine18.log`. All **18** entries in the frozen SHA-256 manifest match.

I did not rerun the full author `affine34` or random `far` experiment. The computations above are finite evidence, not substitutes for the proofs.

**11. Literature verification and corrections.**

Source checks were conducted on **2026-12-24**, with the final recorded check at **22:50:28 JST**.

**Flammenkamp attribution: CORRECT.** I downloaded the thesis from the author’s site and inspected the original PostScript text for printed page 6. “Vermutung 6” explicitly contains the nonadditive pair-sum divisibility assertion, the stronger gcd alternatives, and the preperiod bound \(q(L)<s_2s_3\). The preceding paragraph reports testing every \(s_3<256\) and many larger examples. The author’s homepage identifies the dissertation as January 1997. Its \(p(L)\) is defined using the outcome sequence. [Flammenkamp, thesis source](https://wwwhomes.uni-bielefeld.de/achim/diss.ps.gz), [author’s homepage](https://wwwhomes.uni-bielefeld.de/cgi-bin/cgiwrap/achim/index.cgi)

**Line 151’s unnormalized parity parenthesis is WRONG if read literally.** The translated assertion “in this case all three moves are odd” must concern the moves **after division by their common gcd**. For example,
\[
S=\{2,6,10\}
\]
has Grundy word
\[
(0011)^\infty
\]
and least period \(4=2\gcd(S)\). It divides all three sums \(8,12,16\), equals none of them, and all three moves are even. Dividing by \(2\) gives the all-odd set \(\{1,3,5\}\).

The original page contains the oddness wording too; the correction is necessary when restating it for unrestricted, unnormalized move sets. It does not affect NOTE24’s main theorems.

Ward’s Conjecture 1, Case II, explicitly states divisibility by at least one pair sum and equality with the gcd of all divisible pair sums. It reports checking all \(1\le s_1<s_2<s_3\le4096\). [Ward, Conjecture 1](https://arxiv.org/pdf/1606.04029)

**Zenodo comparison: verified beyond the abstract, with an \(a\ge3\) qualification.** Concept DOI `24485894` resolves to version `24485895`, *Exact preperiods and periods for subtraction games with moves \(\{a,3a-1,c\}\)*. I obtained its two-page PDF and proof archive. The theorem explicitly assumes
\[
a\ge3,\qquad c>(a-1)(4a-1),
\]
and gives exact affine formulas, by residue modulo \(4a-1\), for both the full Grundy preperiod and least eventual period. Thus its stated result includes the corresponding specialization of Corollary 11 for \(a\ge3\), with the additional Grundy-preperiod conclusion. Line 155 should state this restriction. [Zenodo version record](https://zenodo.org/records/24485895), [research note](https://zenodo.org/records/24485895/files/subtraction-linearity.pdf)

The downloaded files match the record’s checksums. The archive contains 37 Lean source files and pins Lean 4.36.0. I inspected the actual game and minimality definitions and the statements `exact_family` and `piecewise_linearity`; they express the advertised claims. I did **not** rebuild the archive or independently referee its entire proof.

Zhang’s Conjecture 1.3 asks for eventual affine Grundy period and preperiod on residue classes; Remark 2 asks the corresponding outcome question. NOTE24 correctly distinguishes its proved conclusions from the remaining Grundy-preperiod assertion. [Zhang, Conjecture 1.3 and Remark 2](https://zhangshenxing.github.io/publications/Zhang2024tcs%20On%20the%20linearity%20of%20the%20periods%20of%20subtraction%20games.pdf)

Manabe’s v3 explicitly classifies pure periodicity and states that general positive-preperiod eventual periods are not determined by that classification. [Manabe, scope](https://arxiv.org/html/2609.05358v3)

The bounded search included web queries combining Flammenkamp’s thesis title, “Conjecture 6,” subtraction-game periods, the Zenodo identifier, and the family \(3a-1\); OEIS searches; and GitHub issue/PR searches in trureturing and Left to Solve, including title-restricted “subtraction” searches. The inspected trureturing discussions concern pure-period restrictions and admissible angles. These searches do not establish exhaustive coverage or priority. **No priority conclusion is drawn.**

**Review limitations and execution notes.** This was not a blind review: I read NOTE24’s proofs before completing all independent derivations. The numerical checker was independently implemented. The external Low theorem was checked for statement and applicability, not fully refereed. No Lean process was run. The requested `nice -n 15` priority adjustment was denied with “Operation not permitted”; the commands nevertheless executed and completed, and no alternative priority mechanism was attempted. No answer file or external publication was written.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about a working note in Japanese, NOTE24, written before [AMR-2026-061](../papers/subtraction-games-large-third-move/paper.md). The note is not included, and the line numbers refer to it. NOTE22 and NOTE23 are the notes of [ANS-601](ANS-601-codex-evenband-note22.md) and [ANS-602](ANS-602-codex-evenband-note23.md). Theorem 8 of NOTE24 is Theorem 4.4 of the paper, Theorems 9 and 10 are the two parts of Theorem A, and Corollary 11 is Corollary B. The two qualifications on the literature are in Section 9 of the paper. The programs and logs of the review are not included. The number in the title was replaced, the name of an internal folder was replaced by a description, and links to local files were replaced by the names of the files; nothing else was changed. SHA-256 of the original report: `f70f56ab9855aaaed3ee2221b0612fe168fd3a3a0dcdbe24db772aad39746aa1`.
