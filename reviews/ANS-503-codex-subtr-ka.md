**REQ-503 — Referee report**

**Verdict: Theorem 1 is PROVED by the hand argument. Corollary 2 follows from the cited results, with the normalization for odd \(k\) made explicit below. Theorem 3 remains PROVED, and Theorem 4 retains its previously established computer-assisted PROVED status.** I found no mathematical counterexample or unresolved proof gap in the requested claims.

The non-overlap argument, the loss identity (3), and the Fine–Wilf argument are valid. Several implicit details are expanded below. The corrected comparison counts **23,276 / 2,664** are correct.

Line references refer to the frozen `paper_ka/PAPER.md`, unless another file is named.

| Claim or step | Verdict |
|---|---|
| Column decomposition and equation (2), lines 47–53 | **CORRECT** |
| Lemma 5, lines 55–57 | **CORRECT** |
| State definitions, lines 61–74 | **CORRECT** |
| Lemma 6 and its row-wise proof, lines 76–84, 94–142 | **CORRECT** |
| Lemma 7 and its proof, lines 86–90, 146–160 | **CORRECT** |
| Particle interpretation and signs, lines 164–168 | **CORRECT** |
| Non-overlap through stabilization, lines 170–176 | **CORRECT**; a global interval formulation is given below |
| Lemma 8 and stabilization by \(T=N(N+m)\), lines 178–182 | **CORRECT** |
| Eventual period relations and preperiod bound, lines 186–192 | **CORRECT** |
| Exclusion of proper divisors, line 194 | **CORRECT** |
| Initial lives and equation (3), lines 196–205 | **CORRECT** |
| Survival inequalities and Theorem 1’s table, lines 207–215 | **CORRECT** |
| Corollary 2, lines 33–35 | **PROVED**; the citation application is detailed below |
| Theorem 3 and Section 7, lines 39, 219–270 | **PROVED** |
| Theorem 4 and Section 8, lines 43, 274–310 | **PROVED through the previously reviewed certificates** |
| Corrected \(k=10\) comparison count, line 322 | **CORRECT** |
| Literature statement, line 328 | **Acceptable as bounded non-detection only**; priority remains unresolved |

**Column recurrence and the local state machine.**

Writing \(n=ay+x\), the third move satisfies
\[
n-c=a(y-e_x)+x',
\qquad
x'=(x-s)\bmod a,
\qquad
e_x=\left\lfloor\frac ca\right\rfloor+[x<s].
\]
This proves equation (2), including the convention about unavailable moves. Before the input starts, the column is the ordinary \(\{1,k\}\) sequence, of type \(k\).

For Lemma 5, put \(i=(y-P)\bmod K\). The two internal options have the values at offsets \(i-1\) and \(i+1\) in the type-\(P\) word, since \(-k\equiv1\pmod K\). If \(P-Q=\pm1\), the input cannot supply the current letter and does not remove any smaller required option. The three cases \(i=0\), odd \(i\), and positive even \(i\) therefore give exactly \(2,0,1\).

The row recurrence in Section 4 is correctly indexed:
\[
G(r,x)=\operatorname{mex}\{L,R,u\},
\]
where at \(x=k\), \(R=G(r,0)\). This value has already been computed in the current row; there is no circular dependency.

The exceptional states and boundary cases are included correctly:

- \(\mathbf S_{1,0}\) needs its exceptional second row.
- For \(u=m-i\ge1\), the rows in 4.4(a) already reach the terminal type, so 4.4(b)–(c) are unnecessary.
- The remaining saturated case \(i=m,u=0\) is handled separately in 4.4(d).
- The initial case \(P=k\) in Lemma 7 needs the three rows displayed in lines 156–160.

The coordinate changes also give the stated anchors. For class O with \(\varepsilon=1\), the first normalized row is unchanged, and the disturbance starts one row and one position later: \(\delta=K+1\). For \(\varepsilon=-1\), normalization starts at the last position of the old first row: \(\delta=k\). The corresponding class-S shifts are \(1\) and \(k\). The new indices and saturated values of \(u\) are those in Lemma 6’s table.

Thus the row calculations establish the transition lemma for arbitrary \(m\); finite computation is not needed for that conclusion.

**Non-overlap and Lemma 8.**

The telescoping delay identity at line 170 is correct:
\[
aE_t=(t+1)c+x_0-x.
\]
In particular, when comparing successive turns in one column, the two visitors can be different particles. Their labels both lie in \([0,a)\), so the difference of their accumulated delays is greater than \(c/a-1\). The weaker bound \(c/a-2\) used in the draft is valid.

There is also a convenient formulation that handles all columns simultaneously. Multiplying the interval in line 172 by \(a\) and adding the column coordinate shows that every disturbance of turn \(t\) lies inside
\[
J_t=
\left[
(t+1)c-aK,\;
(t+1)c+a\bigl(t(K+1)+(m+3)K+1\bigr)
\right].
\]
For \(t\le T+1\), its length is at most \(aW\), where
\[
W=(T+1)(K+1)+(m+4)K+1.
\]
Condition (1) leaves more than \(Ka\) between consecutive such bands. It therefore supplies, in every column, the unchanged history required by the local lemmas. This makes the induction applying Lemmas 6 and 7 precise.

For Lemma 8, suppose no death occurs during the proposed \(N+m\) turns. Choose an O-particle whose nearest alive predecessor in the cyclic visiting order is S. During a full circuit of \(N\) turns, every relevant column encounters that predecessor, and intervening dead visitors preserve its positive sign. Every subsequent visit of the chosen O-particle consequently decreases its index. Since its index is at most \(m-1\), it dies within the additional \(m\) turns, a contradiction.

Applying this argument repeatedly gives at most one surviving class by turn
\[
(N-1)(N+m).
\]
Another \(N\) turns make all relevant signs agree with that class. Another \(m\) turns suffice to saturate every surviving S-state’s \(u\)-index. The total is exactly
\[
(N-1)(N+m)+N+m=N(N+m)=T.
\]

The orbit equivalence at line 176 is important and correct. With \(d=\gcd(a,s)\), both the subtraction permutation and the delay function are preserved by the correspondence
\[
x=dv+r\longmapsto dv+r'
\qquad(0\le r,r'<d).
\]
Consequently different orbits cannot settle into different surviving classes. For \(s=0\), all columns are identical.

After stabilization, every surviving anchor moves in heap coordinates by the same amount
\[
L=c+\delta a,\qquad \delta=1\ \text{or}\ k.
\]
Thus the global disturbance bands translate by \(L\) and retain their separation. This justifies the assertion that visits never overlap after \(T+1\).

**The period relations and preperiod bound.**

For a stabilized S-state, output equals input shifted by one column position. For a stabilized O-state, the shift is \(k\). Lemma 5 supplies the same equality in the constant-type intervals between disturbances. Hence respectively
\[
g(n)=g(n-c-a),\qquad
g(n)=g(n-c-ka).
\]
If no particle survives, each column has a fixed type and the whole sequence has eventual period \(Ka\).

The starting-position estimate in line 192 follows from the upper bound on the anchors in turn \(T+1\). A more conservative bound, also sufficient for the theorem, is the end of the entire band \(J_{T+1}\):
\[
B=(T+2)c+
a\bigl((T+1)(K+1)+(m+3)K+1\bigr).
\]
Condition (1) gives \(B\le(T+3)c\). Therefore
\[
\ell\le(T+3)c.
\]

**Fine–Wilf and least-period minimality.**

The argument at line 194 is sound, including its passage from a finite window to an eventual period.

Let \(L=c+\delta a\), and suppose its least eventual period \(p\) is a proper divisor of \(L\). Then \(p\le L/2\). Arbitrarily late disturbance-free windows have length at least \(L-aW\), and condition (1) gives
\[
L\ge2a(W+K).
\]
Their length is therefore at least
\[
L/2+Ka\ge p+Ka.
\]

Choose such a window after the onset of \(p\)-periodicity. It has both periods \(p\) and \(Ka\), so Fine–Wilf gives period
\[
d=\gcd(p,Ka).
\]
A length-\(p\) subword of this window is a repetition of a length-\(d\) word, since \(d\mid p\). Repeating that full \(p\)-block describes the eventual sequence. Thus \(d\), and hence \(Ka\), is an eventual period.

But eventual \(Ka\)-periodicity would make every column eventually \(K\)-periodic. A surviving disturbance changes its column’s type by the nonzero residue \(2i\) or \(2i-1\). The separated constant-type intervals before and after that disturbance cannot then belong to one \(K\)-periodic column. Contradiction.

Accordingly the surviving cases have least period exactly \(c+a\) or \(c+ka\).

**Equation (3) and the survival table.**

The words in lines 203–205 must include an arriving alive particle even when that visit kills it. This is already what “arrive alive” says, and it is the correct convention: the killing visit loses the last life unit and sets the sign according to the arriving class.

For any finite word \(w\),
\[
\#SO(w)-\#OS(w)
=
[\text{last letter is O}]-[\text{first letter is O}].
\]
Dead visitors contribute neither a life loss nor a sign change, so omitting them preserves the identity. Summing over columns proves
\[
\operatorname{loss}_O-\operatorname{loss}_S=z-n_O.
\]

When S survives, every column is eventually visited by a surviving S-particle, so \(z=0\). When O survives, \(z=a\). If everything dies, \(0\le z\le a\). Consequently
\[
\begin{aligned}
\text{S survives}&\iff\Lambda_S>\Lambda_O+n_O,\\
\text{O survives}&\iff\Lambda_O>\Lambda_S+n_S.
\end{aligned}
\]
The converse implications follow because the three eventual outcomes are exhaustive and the extinction outcome satisfies neither strict inequality.

The initial quantities are:

| Residue case | \(n_O,\Lambda_O\) | \(n_S,\Lambda_S\) |
|---|---|---|
| \(j=2i<k\) | \(s,is\) | \(a-s,(m-i)(a-s)\) |
| \(j=k\) | \(0,0\) | \(a,ms\) |
| \(j=2i+1\) | \(a-s,i(a-s)\) | \(s,(m-1-i)s\) |

Substitution yields exactly Theorem 1’s inequalities. In particular, equality belongs to the extinction region; the strict inequalities in the table are correct. Since the explicit lower bound makes \(c+a\) and \(c+ka\) larger than \(Ka\), the table’s “if and only if” wording causes no ambiguity.

**Corollary 2: applicability of the references.**

For even \(k\ge4\), set
\[
A=a(a+m),\qquad \kappa=A+3.
\]
The bound \(T\le A\) makes the lower bound on \(c\) uniform over its finitely many residues. Theorem 1 then gives \(\ell\le\kappa c\), while \(p\le c+ka<2c\). Pan’s Theorem 9 applies to a fixed nonempty base and an integer linear bound on both invariants; its conclusion supplies affine functions with integer coefficients on eventual residue classes. Its alternative exceeding the bound is excluded here. [Pan, Theorem 9](https://arxiv.org/html/2611.31336v2#S7)

For \(k=2\), Zhang’s Proposition 3.1 applies directly for every \(a\ge1\) and \(c>2a\), with formulas determined by \(c\bmod3a\). [Zhang, Proposition 3.1](https://zhangshenxing.github.io/publications/Zhang2024tcs%20On%20the%20linearity%20of%20the%20periods%20of%20subtraction%20games.pdf)

For odd \(k\ge3\), explicitly put
\[
d=\gcd(a,c),\qquad A=a/d,\qquad C=c/d.
\]
If \(A\ge2\), the reduced triple \(\{A,kA,C\}\) satisfies Manabe’s primitive hypotheses. It is non-additive, and the odd-multiple row applies to every permitted angle. It gives pure periodicity and period \(C+kA\); dilation restores period \(c+ka\). [Manabe, Table 1, Lemma 4 and Theorem 54](https://arxiv.org/html/2609.05358v3)

If \(A=1\), Zhang’s Example 2.4(1) gives preperiod zero, and period \(2\) for odd \(C\), or \(C+k\) for even \(C\). Dilation completes this remaining case. The dependence on \(d\) and this parity is determined by a fixed modulus. [Zhang, Example 2.4](https://zhangshenxing.github.io/publications/Zhang2024tcs%20On%20the%20linearity%20of%20the%20periods%20of%20subtraction%20games.pdf)

Thus the references establish Corollary 2 as used. I recommend inserting the normalization paragraph into its proof. These are applicability checks, not new referee reviews of the external proofs.

**Theorems 3 and 4 against NOTE3-v2 and ANS-494.**

The Section 7 word definitions, lengths, and recurrence argument agree with the accepted Theorem C.

The clarification at line 238 correctly fixes the previously ambiguous block indexing: “preceding” and “next” are actual neighbouring occurrences, including inside \(D_0^r\). Lemma 10’s primitivity argument remains valid: the maximal gaps \(E^m\) form one nonempty proper cyclic cluster, whose boundary must be fixed by any preserving rotation.

The final preperiod calculation is also correct. For \(m=2\), the preceding word ends in \(3\), while the repeating block ends in \(2\). For \(m\ge3\), their common suffix has length
\[
(a-s)+s+2(m-1)a+a=2ma=b,
\]
and the preceding letters differ. This gives the stated least preperiods.

Section 8 accurately summarizes the previously accepted certificate argument:

- The uniform \(Q_0\), insertion argument, lattice feasibility test, coverage argument, and final-\(q\) uniqueness markers are the repaired versions accepted in ANS-474 and ANS-494.
- The five rows of certificate statistics match the earlier replay.
- The 270 auxiliary \(k=8\) classes and 616 auxiliary \(k=10\) classes have the stated ranges.
- The remaining small cases lie within \((k+1)a\le52\).
- Every displayed \(k=4\) formula agrees with the accepted table, including the special boundary periods.
- The heading correctly restricts the maximum \(q_0\) values to the family ranges.

The corrected count in `NOTE3-v2.md:151` is
\[
4\sum_{a=12}^{34}11a=23,276,
\qquad
25,940-23,276=2,664.
\]
Thus `PAPER.md:322` now describes the comparison range correctly.

This round checks the manuscript’s transfer of those results. It does **not** constitute a fresh replay of all previously accepted Theorem 4 certificates.

The attribution of the unbounded-slope consequence at line 41 is also correct: Zhang’s Proposition 2.5(5) already implies that consequence; it does not establish Theorem 3’s nonzero-\(s\) family. [Zhang, Proposition 2.5](https://zhangshenxing.github.io/publications/Zhang2024tcs%20On%20the%20linearity%20of%20the%20periods%20of%20subtraction%20games.pdf)

**Fresh numerical verification.**

These finite checks are separate from the hand proof.

The independent local program constructs the displayed states and computes their responses using ordinary mex. It does not import the author’s implementation.

| Check | Range | Results |
|---|---|---:|
| Local transitions and initializations | \(2\le m\le24\), and \(m=32,48,64\); every state, both signs, every initial \(P\) | 13,652 transitions and 912 initializations; no failure |
| Complete local words compared | Same range | 63,224,929 letters; no failure |
| Theorem 1 at its explicit threshold | Every residue; \((k,a_{\max})=(4,8),(6,6),(8,5),(10,4),(12,3),(16,2),(24,2)\); least \(c\) satisfying (1) | 776 cases; no failure |
| Additional period classification | Every even \(2\le k\le30\), \(1\le a\le12\), every \(j,s\), \(q=k/2+5\) | 19,890 cases; no failure |

For each direct-mex case, the program tests the candidate periods independently of the predicted surviving class. Agreement over a full \(c\)-window certifies periodic continuation by the recurrence. A prefix-function calculation finds the primitive repeating block, and backward comparison determines its onset.

The threshold checks reached \(c=8,615\) and heap \(732,378\). The additional checks reached \(c=7,811\) and heap \(290,098\).

I also freshly replayed the author’s local row and case-list checkers:

- **6,417** transition/initialization cases, no failure;
- **309,558** listed positions, each covered correctly;
- all **28** local mutation controls rejected.

The other historical comparison totals are treated as saved-run records, not fresh executions in this review.

Artifacts: [independent_local.py](../papers/subtraction-games-a-ka-c/codex_checks/independent_local.py), [direct_check.cpp](../papers/subtraction-games-a-ka-c/codex_checks/direct_check.cpp), [direct_results.log](../papers/subtraction-games-a-ka-c/codex_checks/direct_results.log), and `verify_results.py`.

All **19** entries in the two supplied manifests matched. The reviewed draft’s SHA256 is
`e87fc72132fe49224bb70f1fd8b030cd3db8be30f49e2aa5faa0082c7a48500b`.

The final evidence checker exited successfully. Priority adjustment through `nice` was denied, although the launched computation continued and finished; it was not restarted. A subsequent process-list query was also denied. No permission workaround was used.

**Literature and remaining limitations.**

On **2026-12-24 JST**, I inspected the cited versions of Zhang, Pan and Manabe, and the scope statements of Zhao–Zhang–Shi and Low. Low’s period-equality theorem addresses a different question and is not needed for this proof. [Low, Theorem 1.1](https://arxiv.org/html/2612.36820v1)

Bounded web searches included:

- subtraction games with `ka`, even \(k\), period, and Zhang’s linearity conjecture;
- site-restricted arXiv and OEIS searches;
- site-restricted searches of `the-omega-institute/trureturing`;
- subtraction-game pull-request searches in `lefttosolve2/open-math-agents`;
- the supplied Zenodo identifier.

No matching general exact theorem was located in those searches. Some searches returned irrelevant results, so their non-detection has limited evidentiary value. The Zenodo DOI was inaccessible through the browsing tool; its full theorem and DOI association were not independently authenticated. I did not reproduce the author’s historical DataCite query counts.

Accordingly, line 328’s limited-search wording is appropriate. **Novelty and priority remain unresolved.** This limitation does not affect the mathematical verdicts above.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a draft of [AMR-2026-035](../papers/subtraction-games-a-ka-c/paper.md); its line numbers refer to that draft. Theorems 1, 3 and 4 and Corollary 2 have the same numbers in the paper. The changes made after the report, two of which it proposes, are listed in the README of the paper and were reviewed in ANS-519. `NOTE3-v2.md` is a later version of the note reviewed in ANS-494 and is not included. The linked programs and results are included unchanged; `verify_results.py` is not. Names of internal folders and files and links to files on the reviewer's machine were removed or replaced; nothing else was changed. SHA-256 of the original report: `163173287b8a84ad4d38e653e8fad9c2a74fd99d7e58cb42ad9973482849444c`.
