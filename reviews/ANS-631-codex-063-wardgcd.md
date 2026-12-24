# ANS-631 — Referee report on AMR-2026-063, version 1

**Overall verdict:** Theorems 1.1–1.3, Theorem 3.1, Lemmas 2.1, 5.1–5.2 and 6.1–6.5, and Proposition 7.1 are **PROVED**, using the stated results of AMR-2026-061 and its external period-equality dependency. I found no unresolved gap in these proofs.

The numerical claims are **CORRECT in the stated finite ranges**. All seven supplied output files were reproduced byte for byte. A separately written mex-based checker also reproduced the Section 8 classification.

There is one **NEEDS FIX** item: the explanatory sentence at paper line 329 needs the hypothesis (H). Read universally, its assertion that the rows eventually become constant is false. This does not affect Proposition 7.1.

All paper line references below refer to the reviewed `paper.md`. This was a nonblind review. I checked the arguments and the cited dependencies needed here; I did not re-referee all of AMR-2026-061 or Low’s proof.

| Item | Verdict |
|---|---|
| Opening scope: abstract and Section 1, lines 9 and 21–37 | **CORRECT** |
| Theorem 1.1 and its derivation, lines 28–53 | **PROVED**, including dilation |
| Lemma 2.1 and lifted rules, lines 63–102 | **PROVED** |
| Theorem 3.1, Steps 1–4, lines 120–177 | **PROVED under \((*)\)** |
| Theorem 1.2, lines 183–197 | **PROVED** |
| Lemmas 5.1–5.2, lines 203–235 | **PROVED** |
| Theorem 1.3 and Lemmas 6.1–6.5, lines 239–321 | **PROVED** |
| Proposition 7.1, including edge residues, lines 325–327 | **PROVED** |
| Finite-computation explanation, line 329 | **NEEDS FIX:** explicitly retain (H) |
| Section 8 counts and remaining list, lines 333–340 | **CORRECT — NUMERICAL** |
| Rewritten programs and Section 9 counts | **CORRECT in their documented ranges** |
| Literature attribution and absence of a novelty claim | **CORRECT**, with the verification limits below |

**Theorem 1.1 and the opening scope**

The four sufficient conditions in Theorem 1.1 are exactly those established by Lemma 5.1. Its proof correctly separates the following possibilities.

- Outside (H), [I, Theorem A] gives \(p=a+c\) or \(p=b+c\). For \(c>h\), this period divides neither of the other two sums: \(h<p\), and the difference between the two larger sums is \(b-a<p\).
- In (H), \(p=q\mid h\). Empty \(K\) is covered by [I, Theorem 6.3].
- For nonempty \(K\), a mixed row makes \(q\) divide neither larger sum, by [I, Lemma 6.2]. Thus it cannot satisfy the premise that \(p\) divides at least two sums.
- A uniform row satisfies the gcd statement by Theorem 1.2.

The reduction at line 53 is valid. Put \(e=\gcd(a,b,r)=\gcd(a,b,c)\). Division by \(e\) preserves the residue-class formulation, divides \(h\) and \(\delta\) by \(e\), and preserves each of the four sufficient conditions.

For completeness, multiplication of the **least** eventual period by \(e\) follows from more than the existence of a repeated-block period. The Grundy sequence is obtained by repeating each term of the reduced sequence \(e\) times. Its tail is nonconstant, because \(g(n)\ne g(n-a)\) whenever that move is legal. Its transitions therefore form a nonempty eventual set of block boundaries, all divisible by \(e\). Any eventual period preserves those transitions and must itself be divisible by \(e\). Dividing that period by \(e\) gives a period of the reduced sequence. Hence least periods, as well as the sums and their gcd, scale exactly by \(e\).

The opening statements at lines 9 and 21–24 correctly identify the two remaining families:

1. A possible proper divisor of \(h\) dividing neither larger sum.
2. A period dividing at least two sums in the edge-residue region where the sufficient conditions for \((*)\) do not apply.

There is no omitted third case. The abstract’s “remaining residues” and Section 1’s qualification “only for some \(r\) … or under … \((*)\)” correctly retain conditions (3) and (4) of Theorem 1.1.

These are families containing unresolved cases, not assertions that every member remains unresolved. Line 55 could make that distinction more explicit:

> After excluding the cases covered here and in [I], the remaining questions concern mixed rows and uniform rows for which \((*)\) has not been established.

The example at line 39 is also correct. Direct mex computation certified least eventual period \(11\) for \(\{7,26,1984\}\), using a recurrence window of length \(1984\).

**Theorem 3.1, including the exceptional configurations**

Lemma 2.1 is **PROVED** from the cited results of [I]. In particular, part (4) correctly excludes the second kink of an adjacent pair from either position in an overlap. Part (5) then identifies a negative overlap as an isolated source whose target begins an adjacent kink pair.

The lifted rules (W0)–(W5), the wall orientations, and the finite quotient graph at lines 83–118 are correct. The component count must allow odd lattice translations to exchange \(P\) and \(M\); the manuscript does so.

**Step 1, lines 139–143 — PROVED.** The singleton and two-point cases use precisely the permitted vertical and diagonal edges. For longer arcs, (I) supplies the connected interval above the interior, while (V′) attaches surviving endpoint contributions. The whole-line case is explicitly included at line 141, repairing the omission identified in the earlier review.

**Step 2, lines 145–160 — PROVED.** Vertical connections have a common contributed point. A diagonal with a \(P\)-corner reduces to horizontal and vertical connections. For a bare diagonal, the endpoint-wall argument correctly identifies an overlap.

The exceptional branch is valid without computational evidence. With
\[
u=(n+1,j+1)
\]
as in lines 153–158:

- The additional upper wall makes its old arc \(J=\{u\}\) a singleton.
- (W2) gives \(u\notin P'\).
- (W3) gives \(T_1(J)=\varnothing\).
- The lower field value gives \(T_2(J)=\varnothing\).
- An upper vertical \(P\)-neighbor would contradict (V), because the point directly above \(u\) is not in \(P'\).
- An upper diagonal neighbor would create an overlap beginning at the second kink of an adjacent pair, contrary to Lemma 2.1(4).

Thus \(J\) really is a leaf, and it contributes no required new points. Removing these leaves does not disconnect the remaining arc graph.

**Step 3, lines 162–175 — PROVED under \((*)\).** The cases are exhaustive. A lower \(M\)-point cannot produce a \(P'\)-point: the necessary walls impose incompatible parities. After duality, the lower equal-value case splits according to the neighboring \(R\)-value and then according to the four upper-wall possibilities.

The crucial “for both” argument at line 173 is correct. If the additional upper edge were a wall of both fields, the corresponding underlying kinks would be \(x\) and \(x+1\). Both would be of type X, while the ordinary and exceptional choices give different signs. This is precisely what \((*)\) forbids. Once that configuration is excluded, the attachments at lines 174–175 follow from (W3), (A), and (W0).

**Step 4, line 177 — PROVED.** When \(T(J)\) is empty, (I) restricts \(J\) to at most two points, so its contributed \(U(J)\)-points remain connected. Exceptional leaves contribute neither kind of point. The resulting correspondence is an equivariant surjection from the old components with nonempty contributions onto the new components. It therefore cannot increase the number of lattice orbits.

The absence of exceptional bare diagonals in the computed range remains a genuine testing limitation. It is not a gap in the written proof.

**Theorem 1.2 and the condition \((*)\)**

The identity
\[
E_t(x)+E_t(x+a)=1_{K_t}(x)-1_{K_t}(x+1)
\]
at lines 183–189 is correct. Independence prevents the two nonzero terms on the left from having the same sign.

The initial connectedness argument at line 191 correctly handles \(d=\gcd(a,b)>1\). The two boundary positions lie in the same \(a\)-class because \(d\mid\delta\). On every other class, the identity and a zero supplied inside \(K_0\) force \(E_0\) to vanish throughout that class. On the exceptional class, its support is one nonempty proper arc.

For the stationary uniform row, lines 193–197 correctly show:

1. There are no overlaps, so bare diagonals disappear.
2. With \(e=\gcd(h,r+sa)\), the kink permutation makes \(Y\) invariant under \(e\), hence \(q\mid e\).
3. \(\gcd(a,e)=1\), so projection modulo \(e\) produces a single circle.
4. The projected disagreement support is a nonempty proper arc. Empty or full support would respectively force \(Y\) or \(K\) to have an impossible invariance.
5. Preservation by \(q\) forces \(e\mid q\), giving \(q=e\).

Thus Theorem 1.2 is **PROVED**, including trajectories in which kinks vanish.

Lemma 5.1 is **PROVED** in all four stated cases. In particular, the translated all-positive trajectory used in part (3) excludes type X throughout; it is not merely a first-lap argument.

Lemma 5.2 is also **PROVED**. The ancestry argument establishes the isolated positive ancestors and the recurrence for \(A_u\). Part (a) correctly compares the two competing switch-on times. For part (b), the initial gap gives \(t\ge2\), and the estimates yield
\[
B_1\ge x_0+3a,\qquad
B_u\ge B_{u-1}+a,
\]
hence
\[
B_{t-1}\ge x_0+(t+1)a>x_0+ta.
\]
Part (a) then gives the positive sign.

The manuscript properly distinguishes the proved sufficient condition from the numerically observed converse. Line 333 also correctly explains that proving the converse alone would not establish \((*)\): one must still exclude neighboring type-X kinks on opposite sides of the threshold.

**Theorem 1.3 and Section 6**

The hypotheses at lines 239–250 are sufficient. Inner residues exclude initial overlaps and therefore all later overlaps. Equality \(|K|=\delta\), together with nonincrease of kink counts, excludes every cancellation. Thus isolation, order preservation, and target transport apply from lap \(0\).

| Step | Verdict and reason |
|---|---|
| Identity (3), lines 250–256 | **PROVED:** valid at the stationary lap and transported backwards by identical increments |
| Lemma 6.1, lines 258–266 | **PROVED:** a nonrotation would force \(g_2=g_1+g_3\), contradicting oddness |
| Lemma 6.2, lines 268–278 | **PROVED:** commuting past \(\rho^d\) forces the final possible class discrepancy to vanish |
| Lemma 6.3, lines 280–292 | **PROVED:** the \(G+V\) argument correctly relates the class constants |
| Lemma 6.4, lines 294–298 | **PROVED:** block adjacency and equal signed distances propagate together |
| Lemma 6.5, lines 300–319 | **PROVED:** all threshold sets remain arcs; shift invariance then forces a constant word |
| Final argument, line 321 | **PROVED:** primitivity forces a purported shorter period inside one consecutive block, which would make \(K\) everything |

The arguments crossing classes when \(d>1\) are valid. In particular, they do not assume that a permutation preserving cyclic order separately on several classes is automatically one global label rotation.

**Proposition 7.1 and the correction at line 329**

Proposition 7.1 is **PROVED for edge residues as well as inner residues**. Its proof needs \((*)\), stationary behavior, and bounded lifted components; it does not need the inner-residue hypothesis.

Indeed, \(\nu(Y)=1\) gives transitivity of \(\Lambda\) on components. Any \(\lambda'\in\Lambda'\) sends a component \(C\) to \(C+\lambda\) for some \(\lambda\in\Lambda\). Hence \(\lambda'-\lambda\) stabilizes \(C\). A nonempty bounded subset of \(\mathbb Z^2\) has no nonzero translational stabilizer, so \(\lambda'=\lambda\). Consequently \(\Lambda'=\Lambda\), and their indices give \(q=h\).

**NEEDS FIX — line 329.** The sentence says:

> “the sequence \(Y_t\) is constant from some lap on”

This is **WRONG if read without (H)**. For
\[
(a,b,r)=(2,3,0),
\]
Lemma 5.1(4) gives \(Y_{t+1}=Y_t+2\), starting from \(Y_0=\{0,1\}\) modulo \(5\). Thus
\[
\{0,1\},\ \{2,3\},\ \{0,4\},\ \{1,2\},\ \{3,4\},\ \{0,1\},\ldots
\]
never becomes constant. Direct outcome computation with \(c=500\) reproduced these rows.

A suitable replacement is:

> For a triple whose rows reach (H), these conditions can be certified by finite computation. Check \((*)\) through the first stationary row; thereafter it holds automatically, since the stationary row has no overlaps. The lifted components are bounded exactly when every closed walk in the finite quotient graph has zero plane displacement.

The boundedness criterion is correct. The omitted diagonals in `check_cover.py:23–27` are harmless because the tested row is stationary and has no overlaps. My separate implementation included all six edge directions and obtained the same classification.

**Numerical reproduction and Section 8**

I ran the complete supplied `run_all.sh` on a workspace copy. It completed with exit status \(0\). All seven outputs matched `data/logs/` byte for byte, and all frozen checksums matched. I inspected the outputs: the reported failures belong to the deliberately false controls.

| Check | Reproduced result |
|---|---|
| Plane checks, \(a+b\le30\) | 3,237 triples; 91,045 laps; 355 stationary uniform rows |
| Type-X checks, \(a+b\le110\), laps \(1\)–\(13\) | 48,332 triples; 32,582 type-X occurrences; 14,355 neighboring pairs; no exception to \((*)\) |
| Birth-time checks, \(a+b\le46\) | 822 type-X occurrences; no exception |
| Label checks, \(a+b\le100\) | 16,907 qualifying stationary trajectories: 12,785 mixed and 4,122 uniform |
| Word checks | 70,530 tested coprime word states, all constant or primitive |
| Coverage, \(a+b\le34\) | Exact agreement with Section 8 |

The separately written `independent.cpp` uses the full mex recurrence, with
\[
c=50h+r,
\]
for every \(\gcd(a,b,r)=1\) and \(a+b\le34\). It computed 303,656,454 Grundy values for 5,388 triples, checked \((*)\) over 215,520 laps, and certified the stationary-case Grundy periods with full recurrence windows. It independently implemented the arithmetic exclusions from [I] and the lifted boundedness test.

It obtained:

| Classification | Count |
|---|---:|
| Stationary rows | 1,280 |
| Empty final kink set | 277 |
| Nonempty final kink set | 1,003 |
| [I], Theorem C | 341 |
| Additional [I], Theorem 6.5 | 471 |
| Additional [I], Proposition 6.6 | 117 |
| Additional Theorem 1.2 | 5 |
| Additional Theorem 1.3 | 40 |
| Additional Proposition 7.1 | 14 |
| Remaining | 15 |

Thus
\[
929=341+471+117,\qquad
74=5+40+14+15.
\]

The five additional uniform cases are
\[
(7,13,3),\ (9,19,5),\ (11,17,3),\ (11,19,4),\ (11,21,5).
\]
None is covered by Lemma 5.1; their finite trajectories establish \((*)\). All 14 additional Proposition 7.1 cases are edge residues, so this count genuinely uses the extension under review.

The independently obtained remaining list is exactly:
\[
\begin{gathered}
(5,11,8),\ (5,19,12),\ (7,17,12),\ (9,19,14),\ (10,18,7),\\
(7,25,16),\ (9,23,16),\ (10,22,13),\ (10,22,19),\ (10,22,29),\\
(11,21,8),\ (12,21,4),\ (12,21,7),\ (11,23,15),\ (11,23,19).
\end{gathered}
\]

All 1,003 stationary rows with nonempty \(K\) satisfy the gcd statement in this computation. “Remaining” correctly means that the stated general criteria do not cover them, as line 340 explains.

**Literature, English, and verification limits**

The attribution to Ward’s Conjecture 1 is correct, including the restriction \(c\ne a+b\) and the gcd of exactly those pair sums divisible by \(p\). [Ward, Conjecture 1](https://arxiv.org/pdf/1606.04029)

The distinction between Flammenkamp’s outcome-sequence conjecture and Ward’s Grundy-sequence conjecture is preserved correctly. I inspected the cached original PostScript passage containing Flammenkamp’s Conjecture 6. The 1997 bibliography date is supported by the author’s description of his dissertation. [Flammenkamp’s homepage](https://wwwhomes.uni-bielefeld.de/cgi-bin/cgiwrap/achim/index.cgi)

Low’s Theorem 1.1 has the required scope: ordinary normal-play subtraction games with at most three moves, including positive preperiods. I checked its statement and applicability, not its complete proof. [Low, Theorem 1.1](https://arxiv.org/html/2612.36820v1)

On 2026-12-25 JST, I checked the cited Ward and Low records and made limited web searches combining subtraction games, Ward, large \(c\), periods, and gcd. I did not independently audit the manuscript’s historical DataCite search record or establish exhaustive literature coverage. The explicit statement that novelty is not claimed is appropriate.

The English is readable, and I found no further mistranslation changing a theorem’s scope. Besides qualifying line 329, useful small edits are “least eventual period” at the first definition and “word states” instead of “words in all steps” at line 350.

The requested `nice -n 15` priority adjustment was denied with “Operation not permitted”; the commands nevertheless executed and completed. No alternative priority mechanism was attempted. No Lean process, outward write, or answer-file write was performed.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about a form of [AMR-2026-063](../papers/subtraction-games-large-third-move-gcd/paper.md) before publication, which is not included; the line numbers refer to it. That form did not contain Theorem 1.4, Corollary 1.5 and the present Section 7. Its Proposition 7.1 is now remark (b) at the end of Section 7, and the correction that the report asks for is in that section. The 15 triples that remain in the report are settled by Theorem 1.4, see [ANS-634](ANS-634-codex-ward-note30.md). The programs `check_powers.py` and `check_bands.py` were added and `check_cover.py` was changed after the report. The changes made after it were not reviewed in their English form. The programs of the review are not included. The number in the title was replaced, and the name of an internal folder was replaced; nothing else was changed. SHA-256 of the original report: `02c8ceb6f760c6e3e2a5e016af646e01a126fe78d56b77018394c8e6c9182f8c`.
