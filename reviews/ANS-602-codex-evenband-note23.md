**ANS-602 — Referee report on frozen NOTE23**

**Overall verdict: Theorem 9 is PROVED after supplying an omitted local transition lemma.** The target argument, exclusion of kink-free classes, and recurrent-orbit classification are sound with that addition. NOTE22’s Theorem 4 is applicable in its proved finite-horizon form. Manabe’s dilation lemma applies to eventual periods, including games with positive preperiod.

There is one numerical error: NOTE23, line 91, should say **22,701**, not **23,701**, inner-residue games. Corollary 10 also needs the reflected game’s parameter \(c'\) in its final divisibility.

All line references below refer to the supplied frozen files.

| Item | Verdict |
|---|---|
| Lemma 1 and Theorem 2, lines 13–19 | **PROVED** |
| Lemma 3, lines 25–26 | **PROVED** |
| Exact kink transport invoked at lines 30, 37, and 48 | **GAP in the cited justification; repaired below** |
| Lemma 4, especially part (ii), lines 32–40 | **PROVED with that repair** |
| Lemma 5(a)–(b), lines 46–51 | **PROVED with that repair** |
| Lemmas 6–7, lines 53–59 | **PROVED with that repair** |
| Theorem 8, lines 61–69 | **PROVED with that repair** |
| Theorem 9, primitive case and finite-horizon application, lines 73–74 | **PROVED with that repair** |
| Theorem 9, dilation reduction, line 75 | **PROVED; Manabe’s lemma is applicable** |
| Corollary 10, lines 79–82 | **PROVED for the intended divisibilities**, with notation and overlapping-type qualifications below |
| Inner-game count, line 91 | **WRONG: replace 23,701 by 22,701** |
| Literature | Substantial special cases are verified prior work; no earlier result covering the full stated range was verified. **No priority conclusion.** |

The parameter reviewed here is
\[
\delta=\left|(b\bmod 2a)-a\right|,
\]
as displayed in NOTE23. This is the distance from \(b\) to the nearest odd multiple of **\(a\)**.

**Lemma 1 and Theorem 2 are PROVED.** The initial losing residues are
\[
Y_0=\{x\in[0,b):x\bmod 2a<a\}.
\]
This description can be checked directly from the two-move outcome recurrence. Below \(b\), only the move \(a\) matters. Every \(x\in[b,h)\) has \(x-b\in[0,a)\), so it is winning. Repeating this block modulo \(h=a+b\) satisfies the recurrence: the two short predecessors correspond to the two neighbors \(x\pm a\).

For \(x\in[b,h)\), the neighbor \(x+a-h=x-b\) belongs to \(Y_0\), so \(x\) is not a kink. For \(x<b\) outside \(Y_0\), the neighbor \(x+a\) also lies outside \(Y_0\) precisely when \(x+a\ge b\). Therefore
\[
K_0=[b-a,b)\cap\{x:x\bmod 2a\ge a\}.
\]
Writing \(m=b\bmod 2a\), this gives
\[
K_0=
\begin{cases}
[b-m+a,b),&m\ge a,\\
[b-a,b-m),&m<a.
\end{cases}
\]
It is an interval of length \(\delta\). Since \(g=\gcd(a,b)\) divides \(a\) and \(m\), it divides \(\delta\).

For \(0<\delta\le a<h/2\), this interval is disjoint from its \(r\)-translate exactly when
\[
\delta\le r\le h-\delta.
\]
When \(\delta=0\), it is empty and disjointness holds for every residue \(r\).

NOTE22’s Theorem 1 and Lemmas 3–4 require only \(a<b\), not the special near-odd-multiple representation. Their induction therefore proves the generalized rule. Neither \(a<b<2a\) nor the boundary case \(\delta=a\) causes a problem.

There is also no infinite-horizon assumption hidden here. For any prescribed finite number of autonomous iterations, choose \(c\equiv r\pmod h\) sufficiently large to apply Theorem 2 over that horizon. Thus the autonomous orbit has the stated invariants at every finite step.

**The exact kink transition needs an explicit addition.** At line 37, NOTE23 identifies the next kink set with the images of all kinks except the disappearing pairs, citing NOTE22’s Lemma 4. At line 48 it uses the resulting one-to-one transport.

The cited lemma states only
\[
K_{t+1}\subseteq
\{x+r+s_xa:x\in K_t\}.
\]
That inclusion does not, by itself, establish which candidates survive or their injectivity. The following local argument supplies what is missing.

Write \(Y=Y_t\), \(F=Y+r\), \(V=K(F)\), and \(Y'=\Psi_r(Y)\). Assume \(K(Y)\cap V=\varnothing\). Along every free component of \(\Gamma-F\) having at least two vertices, \(Y\) alternates and \(Y'\) retains that alternating pattern. Singleton free components enter \(Y'\).

Let \(x\in K(Y)\), \(v=x+r\in V\).

If \(s_x=+1\), then \(Y(v)=1\), \(Y(v+a)=0\), and both vertices are free. The candidate next kink is \(v+a\). It is a kink exactly when
\[
v+2a\in F.
\]
Indeed, if \(v+2a\) is free, alternation retains it in \(Y'\); if it belongs to \(F\), both candidate endpoints are outside \(Y'\).

Failure occurs exactly when \(v+a\in V\), whose sign is then \(-1\). In source coordinates, this is the adjacent pair
\[
x,\quad x+a
\]
with signs \((+,-)\).

If \(s_x=-1\), the candidate is \(v-a\). It survives exactly when \(v-a\in F\). Failure occurs exactly when \(v-a\in V\) has sign \(+1\), giving the same adjacent \((+,-)\) pair.

Finally, distinct candidates cannot coincide. A coincidence with opposite signs would require two points of \(V\), separated by \(2a\), to have opposite signs. The intervening free vertices alternate in \(Y\), forcing those signs to agree.

Consequently, if \(A_t\) is the set of kink endpoints belonging to adjacent \((+,-)\) pairs, then
\[
K_{t+1}
=
\{x+r+s_xa:x\in K_t\setminus A_t\},
\]
and this map is injective. In particular,
\[
|K_{t+1}|=|K_t|-|A_t|.
\]

This repairs the uses at lines 30, 37, 47–48, and 58.

It also proves cyclic order preservation among surviving kinks. If consecutive kinks have forward distance \(D\), their candidate distance is
\[
D+s_y-s_x.
\]
The distance \(D\) is odd. The only nonpositive possibility is \(D=1\) with signs \((+,-)\), precisely the removed pair.

**Lemma 3 and the target definition are correct with the stated domain qualification.** After a kink \(k\), the values begin with \(Y(k+a)=0\) and alternate until the next kink. Therefore consecutive kinks have odd distance, and the claimed reconstruction of \(Y\) from \(K\) on a kink-containing class follows.

The qualification at the end of line 28 is essential: targets are defined only when the class containing \(x+r\) contains a kink. Membership in \(V_t\) alone does not ensure this during the transient.

For example, independent autonomous iteration gives
\[
(a,b,r)=(6,14,9),\qquad t=2,
\]
with
\[
Y_t=\{0,3,7,8,10,11,15,18,19\},\qquad K_t=\{6,16\}.
\]
Here \(x=6\) has \(x+r=15\) in the odd class, which contains no kink. This is a **numerical example**, not a counterexample to any subsequently qualified lemma. The opening sentence of line 28 should explicitly retain the qualification.

**Lemma 4, including part (ii), is PROVED after the exact-transition addition.** Put
\[
u=x+r,\qquad s=s_x,\qquad z=\tau(x)=u\oplus sd,
\]
where \(d=d(x)\) is odd.

Translate the next target class back by \(-r\). The point whose target is sought becomes \(u\oplus s\), while the surviving target becomes \(z\oplus s_z\). Their signed displacement in direction \(s\) is
\[
d+s\,s_z-1.
\]
Thus the possible distances and directions are exactly:

| Condition | New distance | New sign |
|---|---:|---:|
| \(s_z=s_x\) | \(d\) | \(s_x\) |
| \(s_z=-s_x,\ d\ge3\) | \(d-2\) | \(s_x\) |
| \(s_z=-s_x,\ d=1\) | \(1\) | \(-s_x\) |

The remaining issue is whether another surviving kink can enter the intervening arc.

There were no old kinks strictly between \(u\) and \(z\), and every candidate moves only one step. A candidate entering from behind \(u\) would have to originate at \(u\ominus s\). This point is not a kink: for \(s=+1\), its second endpoint is \(u\in Y\); for \(s=-1\), the point \(u\oplus1\) belongs to \(Y\).

At the other endpoint, a possible entrant must originate at \(z\oplus s\). It can enter the new open arc only in the same-sign, nontrivial-distance case. It would then have sign \(-s\), making it an adjacent disappearing pair with \(z\), contrary to the hypothesis that \(z\) survives.

In the distance-one cases, including the direction reversal, the new open arc is empty. Finally, \(K_{t+1}\cap V_{t+1}=\varnothing\) ensures that the point seeking a target is not itself a kink. The indicated endpoint is therefore its actual target.

This verifies the delicate exclusion argument at line 39, including cyclic wraparound.

**Lemma 5(b) is PROVED.** The exact transition first proves part (a): on a recurrent orbit, the nonincreasing quantity \(|K_t|\) is constant, so no disappearing pair occurs. Kinks are transported bijectively, and their occupied classes satisfy
\[
S_{t+1}=S_t+r.
\]

Suppose \(\gcd(g,r)=1\), and \(S_t\) is nonempty but proper. Translation by \(r\) cycles through all classes, so some class \(C\) belongs to \(S_t\) while \(C+r\) does not. For every \(j\ge0\), the corresponding boundary persists:
\[
C+jr\in S_{t+j},\qquad C+(j+1)r\notin S_{t+j}.
\]

A kink-free class has an alternating \(Y\)-pattern; hence \(L\) is even. Consecutive kinks in \(C+jr\) have odd separation, so their signs, read in the alternating next class, alternate cyclically.

Each transported kink retains its sign. To see this explicitly, let \(v=x+r\). On the next target class, the kink-free incoming pattern gives
\[
Y_{t+1}=Y_t+r+a.
\]
For \(x'=v+s_xa\),
\[
s_{x'}=+1
\iff
v+(s_x-1)a\in Y_t.
\]
For \(s_x=+1\), this tests \(v\in Y_t\), which is true. For \(s_x=-1\), it tests \(v-2a\in Y_t\), equivalent by alternation to \(v\in Y_t\), which is false.

There is therefore a consecutive \((+,-)\) pair whose signs remain fixed. Its positive odd separation drops by two each round until it reaches one, producing a disappearing pair. This contradicts recurrent constancy of \(|K_t|\).

Thus a recurrent nonempty kink set meets every class.

**Lemmas 6–7 are PROVED.** By Lemma 5(b), all targets exist throughout a primitive recurrent orbit. Lemma 4 makes every transported target distance nonincreasing. The sum
\[
\sum_{x\in K_t}d_t(x)
\]
is periodic because it is a function of the recurrent state \(Y_t\). It can therefore never decrease. Every individual transported distance is constant, proving Lemma 6(a). Lemma 4 then proves Lemma 6(b).

For Lemma 7(i), a permanently signed kink \(x\) cannot ever have an oppositely signed target. At distance at least three that would decrease its distance; at distance one it would reverse its sign. Target transport identifies the same target label at every subsequent time, so that target also has permanent sign \(s_x\).

For the crucial part (ii), label consecutive kinks \(x,y\) in a class and follow them. The exact transition preserves their cyclic order. Their forward separation satisfies
\[
D_{t+1}=D_t+s_y(t)-s_x(t).
\]
If \(s_x\equiv+1\), this separation is nonincreasing and drops by two whenever \(s_y=-1\). If \(s_x\equiv-1\), it is nondecreasing and rises by two whenever \(s_y=+1\). Since the separation remains bounded, opposite signs can occur only finitely often.

The required periodicity of a **labelled** sign sequence also holds. Over one period of the unlabelled orbit, transport induces a permutation of the finite kink set. After a multiple of that period, every label returns. Thus every labelled sign sequence is periodic, and a sign occurring only finitely often occurs never.

All kinks in the class consequently have permanent sign \(s_x\). Part (i) supplies such a kink in the next class; \(\gcd(g,r)=1\) propagates the conclusion through all classes. This completes Lemma 7 without assuming that an unlabelled period immediately fixes every label.

**Theorem 8 is PROVED.** If \(K=\varnothing\), alternative (0) holds. Otherwise every class contains a kink.

If some target distance is at least three, Lemma 6 gives a permanently signed kink, and Lemma 7 makes all kink signs equal permanently. This gives (+) or (−).

If all target distances are one, then
\[
x'=x+r+s_xa=\tau(x)\in K_t.
\]
Exact transport and recurrent cardinality give
\[
K_{t+1}=K_t.
\]
Every class contains a kink, so Lemma 3 reconstructs its entire \(Y\)-pattern from that kink set. Hence \(Y_{t+1}=Y_t\), giving (H).

The reconstruction condition matters: a kink-free even class would otherwise retain an undetermined alternating phase. Lemma 5(b) excludes that ambiguity here.

The alternatives need not be disjoint, as NOTE23 already observes at line 69.

**Theorem 9 uses NOTE22 only in its proved form.** In the primitive case, choose an autonomous recurrent state, taking its index \(s\ge1\) if necessary.

Theorem 8 supplies exactly the hypotheses needed by NOTE22:

- In (+), NOTE22’s Lemma 6 gives permanent translation by \(a+r\), and Lemma 5(b) supplies the component condition required by Theorem 4(A).
- In (−), translation by \(b+r\) gives Theorem 4(B).
- In (0), use the negative translation formula and Theorem 4(B). The positive formula alone would not justify invoking part (A).
- In (H), use Theorem 4(H).

The autonomous entry time and the additional timing-convergence horizon depend only on \((a,b,r)\). Choose that finite horizon first, then choose \(c\equiv r\pmod h\) large enough for NOTE22’s Theorem 1 over the entire horizon. Theorem 4 produces a period certificate covering the maximum lag \(c\); recurrence propagation extends it indefinitely.

Thus line 74 does **not** require one fixed \(c\) to satisfy the row description for infinitely many rounds. It uses precisely the finite-horizon clarification accepted in ANS-601.

The transfer from outcome period to Grundy period remains the external dependency used in NOTE22: Low’s Theorem 1.1 applies to ordinary normal-play games with at most three moves, including positive preperiod. I verified its statement and applicability, not its entire proof. [Low, Theorem 1.1](https://arxiv.org/html/2612.36820v1)

**The gcd reduction is PROVED and Manabe’s Lemma 4 applies.** That lemma is stated for an arbitrary three-move ruleset and its dilation; it is not restricted to purely periodic games. [Manabe, Lemma 4](https://arxiv.org/html/2609.05358v3#S3)

For completeness, put
\[
d=\gcd(a,b,r)=\gcd(a,b,c),\qquad
(A,B,C)=(a/d,b/d,c/d).
\]
Induction in the mex recurrence gives
\[
\mathcal G_{\{a,b,c\}}(n)
=
\mathcal G_{\{A,B,C\}}(\lfloor n/d\rfloor).
\]
The reduced Grundy tail is nonconstant. In its stretched word, transitions between unequal consecutive symbols occur arbitrarily far out and only at multiples of \(d\). Any eventual period preserves those transitions, so it is divisible by \(d\). Dividing it by \(d\) gives an eventual period of the reduced word; conversely, every reduced period stretches by \(d\). Hence the least period satisfies \(p=dp_{\rm red}\).

Moreover,
\[
h=d(A+B),\quad r=dR,\quad
\delta=d\left|(B\bmod2A)-A\right|.
\]
Inner residues therefore remain inner, and reduced pair-sum divisibility scales to the required original divisibility.

The orbit-based assignment also survives this reduction. The expansion
\[
E(U)=\{du+j:u\in U,\ 0\le j<d\}
\]
commutes with the relevant translations, complements, intersections, and \(\Psi\). It maps reduced initial rows and kink sets to the original ones and preserves their signs. Thus the reduced classification supplies the asserted classification of the original orbit too.

**The claims about determining “which sum” require the same interpretation as ANS-601.** The displayed orbit alternatives directly determine certified divisibilities. They are not mutually exclusive type labels.

For complete type determination, the repair of NOTE22’s Corollary 6 remains valid:

If the orbit is nonfixed, the least eventual period exceeds \(h\). Otherwise, a sufficiently long settled interval would force \(h\)-periodicity and hence a fixed autonomous row. Such a nonfixed period cannot divide both \(a+c\) and \(b+c\), since their difference is \(b-a<h\). Thus the nonfixed outer cases have their asserted unique type.

If the orbit reaches a fixed row \(Y\), compute
\[
q=\min\{k\ge1:Y+k=Y\}.
\]
Then \(q\mid h\), and the full applicable type set is
\[
\{H\}
\cup\{A:q\mid a+r\}
\cup\{B:q\mid b+r\}.
\]
This provides finite complete type determination without Ward’s stronger gcd formula.

**Corollary 10 is PROVED for the intended type correspondence.** Its restricted near-odd-multiple hypotheses are within the proved scope of NOTE22’s Corollary 3. Reflection conjugates the two autonomous maps, preserves fixed rows and empty kink sets, reverses kink signs, and permutes graph classes.

Writing \(p,p'\) for the two least periods, the precise conclusions are:

| Autonomous alternative | Game with \(c\equiv r\) | Reflected game with \(c'\equiv h-r\) |
|---|---|---|
| (H) | \(p\mid a+b\) | \(p'\mid a+b\) |
| (+) | \(p\mid a+c\) | \(p'\mid b+c'\) |
| (−) | \(p\mid b+c\) | \(p'\mid a+c'\) |
| (0) | \(p\mid b+c\) | \(p'\mid b+c'\) |

At line 79, “both \(b+c\)” must therefore be written with \(b+c'\) for the second game. **Read literally as the same numerical divisor for both games, it is WRONG.** For example, independent mex certificates give
\[
\begin{array}{c|c}
\text{Moves}&\text{Least period}\\ \hline
\{6,22,2533\}&2555\\
\{6,22,2535\}&2557
\end{array}
\]
at reflected inner residues \(13,15\pmod{28}\). Both orbits reach (0), and both games are type B, using their respective third moves.

Fixed cases can carry additional outer labels. Independent computation also gives
\[
\{3,11,1264\}:\quad p=7,\ \text{types }HA,
\]
\[
\{3,11,1270\}:\quad p'=7,\ \text{types }HB.
\]
Thus “(H) gives both \(a+b\)” is a sufficient divisibility statement, not an assertion that H is the only applicable letter. Reflection preserves the fixed-row stabilizer and exchanges its additional A/B tests.

**Independent numerical verification supports the repaired statements.** I wrote `check.py`, `direct.cpp`, and `witnesses.py` in the designated working folder before inspecting the supplied checking programs. They import no author code.

| Check | Range | Result |
|---|---|---|
| Exact kink transport, annihilation, invariant, and target rule | Every independent \(Y\), \(3\le h\le16\), \(1\le a<h/2\), every \(r\), subject to kink disjointness | **69,652 states; 157,288 applicable target transitions; all pass** |
| Initial kink formula and autonomous orbits | Every \(1\le a<b\), \(a+b\le60\), every inner residue | **870 base pairs; 27,940 orbits; all pass** |
| Exact transport and target rule on those orbits | Entire transient and one complete recurrent cycle | **727,685 states; 2,755,834 applicable target transitions; all pass** |
| Primitive recurrent classification | Same orbit range, \(\gcd(a,b,r)=1\) | **658,216 recurrent states; all pass** |
| Constant transported target distances | Same primitive recurrent range | **2,450,378 transitions; all pass** |
| Actual Grundy rows and predicted periods | Every \(1\le a<b\), \(a+b\le36\), every inner residue; parameters below | **6,023 games; 411,892 row comparisons; all pass** |
| Infinite Grundy-tail certificates | Same direct range | **6,023 certificates**, including **995 games with gcd \(>1\)** |
| Deliberately false control: always type A | Same direct range | Fails in **3,484 games** |

For the direct computation, if \(s\) is the autonomous cycle-entry index, I used
\[
T=s+2h+12,\qquad c=(T+4)h+r.
\]
Rows \(0,\ldots,T\) were compared with autonomous iteration. Each predicted Grundy period was checked over a full maximum-lag block of length \(c\), which certifies an infinite periodic continuation. The least circular period of that certified word was then computed.

These are finite computations, not substitutes for the proofs above.

The frozen manifest’s **nine files all match their recorded SHA-256 hashes**. After completing the independent checks, I inspected the supplied programs and logs.

The count at line 91 is demonstrably wrong. Direct enumeration of
\[
1\le a<b,\qquad a+b\le56,\qquad
0\le r<a+b,\qquad \delta\le r\le a+b-\delta
\]
gives **22,701** triples \((a,b,r)\). The supplied `ward56.txt` agrees: its inner prediction counts sum to 22,701, as do its control counts \(9,553+13,148\). The total of **28,854 games** is correct. I did not independently reproduce every other original log count.

**Literature verification establishes overlap, not priority.** Searches and source inspection were conducted on **2026-12-24**, with the final recorded check at **22:23:34 JST**.

Ward’s Conjecture 1, Case II, explicitly contains pair-sum divisibility and the stronger characterization by the gcd of all divisible pair sums. His paper reports verification for \(1\le a<b<c\le4096\). NOTE23 proves only the divisibility clause in its large-\(c\), inner-residue domain. [Ward, Conjecture 1](https://arxiv.org/pdf/1606.04029)

Manabe’s v3 classifies **pure** periodicity and determines the least period in those cases; it explicitly leaves general positive-preperiod eventual periods undetermined. Its theorem therefore overlaps NOTE23 substantially but does not supply the full result under review. For instance, its \((a,b)=(3,8)\) example includes inner angles with positive preperiod. [Manabe, scope and Theorem 54](https://arxiv.org/html/2609.05358v3)

Zhang gives established formulas for several relevant special families: \(a=1\), \(b=2a\), and consecutive bases \(b=a+1\). These should be recognized as prior special cases. [Zhang, Example 2.4 and Propositions 2.5, 3.1, 4.1](https://zhangshenxing.github.io/publications/Zhang2024tcs%20On%20the%20linearity%20of%20the%20periods%20of%20subtraction%20games.pdf)

I successfully inspected the Ward-group repository through the GitHub connector, including `AIMJuly2024summary.tex` and `SouthwestProofs.tex`. They contain explicit nim-word constructions and verification tables for Southwest/Northeast parameter regions. These are substantive prior results, not merely numerical conjectures. I verified their stated domains and inspected the constructions; I did not referee every table or establish that their combined regions cover NOTE23’s entire domain. The summary also contains unfinished recursive-region discussions. [AIM summary](https://github.com/ZacharyHenderson111/AIM2024/blob/main/AIMsummarypaper/AIMJuly2024summary.tex), [Southwest proofs](https://github.com/ZacharyHenderson111/AIM2024/blob/main/students/Jon/SouthwestProofs.tex)

Low’s period-equality theorem supplies the outcome-to-Grundy bridge, rather than a classification of the numerical period. The Larsson–Saha survey records the broader pair-sum conjectural picture. [Low](https://arxiv.org/html/2612.36820v1), [Larsson–Saha, §3](https://arxiv.org/html/2405.20054v2)

Repository searches also located Left to Solve PR 156164, concerning the necessity direction for Manabe’s pure-periodicity classification, and trureturing issue 8384, a closed allocation discussion for a pure-period restriction. Neither inspected item supplies NOTE23’s general positive-preperiod result. [PR 156164](https://github.com/lefttosolve2/open-math-agents/pull/156164), [Issue 8384](https://github.com/the-omega-institute/trureturing/issues/8384)

Web searches combined “subtraction games” with “Ward,” “proof,” “large,” “inner residues,” “last row,” “kink/kinks,” “domain wall,” and “soliton.” I also inspected the abstracts of the cited recent quadratic-period papers; their varying-fourth-move results do not establish Theorem 9. [Pan](https://arxiv.org/abs/2611.31336), [Zhao–Zhang–Shi](https://arxiv.org/abs/2611.28065)

I did not verify an earlier theorem covering **every** inner residue for arbitrary \(a<b\) and all sufficiently large \(c\). This bounded search does not establish novelty or priority.

**Review limitation.** This was not a blind review: I read NOTE23’s proofs before completing the independent derivations. The computational implementations were written independently from the definitions. No Lean process was run. The external period-equality theorem was checked for statement and applicability rather than fully refereed.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about a working note in Japanese, NOTE23, written before [AMR-2026-061](../papers/subtraction-games-large-third-move/paper.md). The note is not included, and the line numbers refer to it. NOTE22 is the note of [ANS-601](ANS-601-codex-evenband-note22.md). Theorem 9 of NOTE23 is the first part of Theorem A of the paper, for the residues between δ and a + b − δ only. The step that the report supplies is contained in Proposition 3.5, there for all residues. Corollary 10 and the count that the report corrects are not in the paper. The programs of the review are not included. The number in the title was replaced; nothing else was changed. SHA-256 of the original report: `3912cfae7889f091dcb79c1760d3c61674ae73f122b618308c2a7b4a99e2b8b2`.
