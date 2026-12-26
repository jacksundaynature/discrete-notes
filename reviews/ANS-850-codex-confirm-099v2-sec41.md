# ANS-850 — Confirmation review of Section 4.1

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about Section 4.1 in a draft of version 2 of [AMR-2026-099](../papers/temporal-voting-core/paper.md); its line numbers refer to that draft. The number of the section that it calls wrong was corrected afterwards. The programs of the reviewer are not included. In this copy the request number in the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `927b53d145e7fccabeae04c4eae364a9b8925a10e80d27375aaac6859025ec92`.

**Verdict: CORRECT for the construction, Lemma, Propositions 7–9 and the computational caveats. WRONG for the section reference in line 108.** Teh gives the rule in Section 5. The description of the starting outcome also merits a small clarification.

**Version checked.** The `paper.md` in the requested draft directory has SHA-256 prefix `3bb2067b`, matching the accompanying `SHA256SUMS`. The request gives `f232ff18`. I could not confirm that version. All line numbers below refer to the file in the requested directory.

## 1. Construction and Lemma — CORRECT, lines 110–122

Write \(L=\ell/2\), so \(L\ge12\), \(D=0\), \(P=L-1\), \(Q=L\). Before a move, the union of the two approval intervals is \([j,j+2u]\) modulo \(\ell\). The following bounds check the destinations against **both** intervals.

- **Line 113.** For \(u=4\), the four starts can be represented by \(-3,-2,-1,0\). Their unions lie in \([-3,8]\) modulo \(\ell\), missing both \(L-1\) and \(L\). Any split of two moves to each destination works.
- **Line 114, positive coefficient.** For \(X=P,Q\), the interval is \([X-u+1,X+u+1]\). Its lower endpoint is at least \(2\) and its upper endpoint at most \(2L-1\). The source \(X\) ends the \(a\)-interval, and \(D\) is free.
- **Line 114, negative coefficient.** Here \(u\le L-3\). The two unions are \([1-u,1+u]\) and \([2-u,2+u]\). Both \(a\)-intervals contain \(0\). The first union ends at most at \(L-2\), the second at most at \(L-1\), and their negative portions wrap to residues above \(L\). Thus \(P\) and \(Q\), respectively, are free. The sign restriction at \(u=L-2\) matters. At that endpoint the first union would contain \(P\) and the second would contain \(Q\).

The two starts in each signed class are distinct. Each move preserves \(|A|=u\), disjointness and \(|B|=u+1\). Counting all copies gives \(n=1+\ell(1+\sum_u|\kappa_u|)\) as in line 116.

For the all-\(a\) outcome, the all-\(b\) deviation improves everyone by one, and the grand coalition is entitled to all rounds. In a full cyclic class each round has \(u\) losses of \(1/u\) and \(u+1\) gains of \(1/(u+1)\). Moving an \(a\)-approval removes a loss at the source and adds it at the destination. In coordinates \((D,P,Q)\), the four moves for \(u=4\) contribute \((1,-1/2,-1/2)\), cancelling the first voter. The remaining contributions sum to \((-2z,z,z)\). The first voter alone determines the minimum before and after each change, since every other voter retains satisfaction at least \(3\). This proves lines 118–122, including the weak endpoints \(z\le\delta\le2z\).

## 2. Propositions 7 and 8 — CORRECT

**Proposition 7, lines 124–128.** The last coefficient at \(u=38=L-2\) is positive, and the sum of absolute coefficients is \(16\). Thus \(n=1+80(1+16)=1361\). Directly,
\[
z=\frac{24}{34\cdot35\cdot36\cdot37\cdot38}
  =\frac1{2509710}
  <\frac1{2048000}<2z.
\]
The three affected rounds strictly decrease the perturbed score and the other 77 tie. Naming \(a\) first realizes the prescribed start.

**Proposition 8(a), lines 130 and 134–140.** Expanding the integrand gives the sum in line 137. Integration by parts gives \(I(m,h)=(h/m)I(m+1,h-1)\) for \(h>0\), with \(I(m,0)=1/m\), proving the product formula and strict positivity. For sufficiently large even \(\ell\), \(m\ge5\) and \(m+\lceil\log_2\ell\rceil\le\ell/2-3\), so either sign is allowed throughout. Since \(\ell\le2^h<2\ell\), the voter count is \(\Theta(\ell^2)\). Also \(h/m\le\ell^{-1/2}\) eventually, so
\[
0<z\le m^{-1}(h/m)^h\le\ell^{-h/2}.
\]
Only \(D\) lowers the minimum, and it strictly lowers PAV. This proves both assertions.

**Proposition 8(b), lines 132 and 142.** The quantifiers are correct. For each fixed \(C>0\) and fixed integer \(p\ge1\), the indices lie strictly below the restricted endpoint for all sufficiently large even \(\ell\). Since \(z_0=\Theta_p(\ell^{-p-1})\), we have \(z_0/\delta=O_{C,p}(1/\ell)\). The chosen integer \(c\) satisfies
\[
\delta/2<cz_0\le\delta/2+z_0<\delta,\qquad c=O_{C,p}(\ell).
\]
The factor \(2^p\) is constant in this quantification. The construction gives the claimed voter bound and excludes every strictly improving single-round move for that score.

**Threshold conclusion, lines 93–94 and 144.** For any fixed polynomial \(q(n,\ell)\) positive on the family, \(q(n,\ell)=O(\ell^d)\) for some fixed \(d\) because \(n=\Theta(\ell^2)\). Eventually \(z<1/q(n,\ell)\). Neither the restricted step (A) nor the unchanged step (B) applies at the all-\(a\) start. The conclusion holds for either a strict or a weak positive threshold. The violating pair has integral entitlement, consistent with Proposition 3.

The formal statement of Proposition 8 claims exactly what the proof delivers. To make line 108 equally precise, replace “other inverse powers of \(\ell\) do not help” with “for each fixed \(C>0\) and integer \(p\ge1\), the perturbation \(C\ell^{-p}\) can also fail.” The example may depend on both constants.

## 3. Proposition 9 and the remark — CORRECT

**Proposition 9(a), lines 146–160.** In each row of the table, with class size \(B\) and column counts \(s,o\), one has \(4s+27o=uB\). Each column count is at most \(B\), so a continuous cyclic allocation gives distinct voters within each column and exactly \(u\) approvals per voter. The two PAV changes computed directly from the columns are
\[
\begin{aligned}
-26+78/2-\left(51/24+17/25+214/26+55/28\right)&=-1/18200,\\
104/2-\left(92/24+516/25+184/26+448/27+108/28\right)&=1/122850.
\end{aligned}
\]
These equal \(-27z\) and \(4z\). The minimum changes by \(-1\) and \(+1\), respectively. The strict inequalities in line 158 follow. For \(U\), the agreement sum is \(4\cdot78+27\cdot104=3120=2n\), while every member has satisfaction \(1\).

**Core argument, line 160.** Every voter outside \(U\) already receives every approval available to that voter, even when compared with choices on a subset of rounds. Thus a blocking group lies in \(U\). Its quota is at most two and must be at least two to improve on satisfaction one. Consequently
\[
|S||T|\ge3120,\quad |S|\ge\lceil3120/31\rceil=101,\quad
|T|\ge\lceil3120/104\rceil=30.
\]
Only 27 rounds are ordinary. Choose one special round in \(T\) and any other round in \(T\) to form \(R\). Whichever candidate is selected in the special round, at most 78 members of \(S\) approve it. A member who misses it can obtain at most one approval on \(R\). This single \(R\) defeats every deviation on it, exactly as required by lines 19–21. The quantifier order is correct.

**Proposition 9(b), lines 146 and 162.** Voter 3 needs all six \(a\)'s to retain satisfaction 6, proving Pareto efficiency. For the two singletons and their pair the agreement sums are \(6,6,11\), giving thresholds \(1,1,2\). Any group containing voter 3 or 4 has a member at the maximum possible satisfaction. Every triple of rounds contains at least two rounds after round 1, and \(b\) on the triple gives voter 2 three approvals. Thus the claimed Core violation holds for all triples.

**Remark, line 164.** A zero satisfaction removes at least one unit from the total in (1). Using \(k\ge1\) for a violation and \(k\le\ell s/n\), the averaged upper bound is strictly below \(s\) when \(0\le\eta<1/\ell\). One can take \(\eta\) to be the maximum of zero and all gains. The conclusion holds.

## 4. Exact computational checks — numerical

I ran `python3 -B programs/check_perturbed.py` on the draft program. It exited successfully with `ALL OK`, and its stdout matched `output/check_perturbed.txt` byte for byte. The run covered the examples in Propositions 7 and 9, both Proposition 8 instances at \(\ell=64\), the 468 identities for \(1\le m\le39,\ 0\le h\le11\), and 48 seeded elections at \(\ell=24,26,30,36\) (`check_perturbed.py`, lines 47–109). At `paper.md` line 213, “All arithmetic is exact” is slightly too broad. The program uses floating-point `log2` for the displayed exponent and to choose \(h\) at 64. “All score and fairness comparisons use exact arithmetic” is accurate.

I also wrote and ran `independent.py` in the task folder. It constructs explicit ballot strings, evaluates full outcomes with rational harmonic sums, and recomputes each replacement from scratch. For Proposition 7 it indexes cyclic ballots by the end of their \(a\)-interval and uses a different two-and-two allocation for the four moved approvals. The final run passed all assertions.

| Example | Rounds | Count | \(\Delta\mathrm{PAV}\) | \(\Delta\min u_i\) | \(\Delta\Psi_\delta\) |
|---|---|---:|---:|---:|---:|
| 7 | \(D\) | 1 | \(-1/1254855\) | \(-1\) | \(-158629/513988608000\) |
| 7 | \(P,Q\) | 2 | \(1/2509710\) | \(+1\) | \(-46171/513988608000\) |
| 7 | Other | 77 | \(0\) | \(0\) | \(0\) |
| 9(a) | \(0,\ldots,3\) | 4 | \(-1/18200\) | \(-1\) | \(-25241/542196200\) |
| 9(a) | \(4,\ldots,30\) | 27 | \(1/122850\) | \(+1\) | \(-1843/7319648700\) |

- **Proposition 7.** All 1,361 voters gained exactly one approval under all-\(b\).
- **Proposition 9(a).** I enumerated all \(27^4\) vectors of group counts in \(U\). Of these, 35 could attain quota two in 31 rounds. For each, I computed the rounds admitting a unanimous choice from the represented groups’ ballots. Even taking all such rounds gave quota below two. This test suffices because every round of a blocking \(T\) at quota two must admit a unanimous choice.
- **Proposition 9(b).** I checked all 64 full outcomes for Pareto domination, all 15 nonempty coalitions for condition (2), and all 20 triples for the stated all-\(b\) deviation. Only the original outcome weakly matched all four baseline satisfactions. All 15 inequalities and all 20 deviations passed.

## 5. Attribution and scope

**WRONG citation, line 108.** In Teh’s arXiv v1, Section 4 covers verification. Section 5, equation (4) and the rule on page 9 give the score and strict threshold used in the draft. The specified initialization selects the first candidate in every round. The subsequent paragraph extends the guarantee to arbitrary starts and eligible move choices. I suggest replacing the first two sentences with the following wording. [Nicholas Teh, Section 5, pp. 8–9](https://arxiv.org/pdf/2609.35826#page=9)

> Teh’s rule [T, Section 5] uses \(\Psi_\delta(o)=\mathrm{PAV}(o)-\delta\min_i u_i\) with \(\delta=1/(4\ell^3)\). It starts with the first candidate in every round and takes the first single-round change in the prescribed order with gain greater than \(1/(8\ell^4)\). Teh’s FJR+ guarantee holds for every initial outcome and every choice among eligible changes.

**CORRECT, lines 124–128, 144, 218, 226 and 238.** Choosing \(a\) first makes the counterexample apply to the published initialization. Proposition 9(a) works with the same order. The draft distinguishes the FJR+ guarantee from condition (2) and Core. The examples establish failure at particular starting outcomes and for the specified move rules. They give no hardness result for computing Core, and the draft correctly leaves a polynomial-time algorithm open.
