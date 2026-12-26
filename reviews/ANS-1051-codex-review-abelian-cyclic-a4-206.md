# ANS-1051: Referee report on AMR-2026-206, quaternary words avoiding abelian squares cyclically

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft from which [AMR-2026-206](../papers/cyclic-abelian-squares-four-letters/paper.md) was made; its line numbers and the digest of the manifest refer to that draft. Section 7 of the paper lists the later changes, which were not reviewed. The separate programs of the reviewer are not included. In this copy the title is replaced, and the words "in the designated working folder" are removed. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `9de58bb13cb36794758efb46a6f688cf6700ec9c49a4eec4e3161d7251006b1e`.

**Verdict: CORRECT as a computer-assisted argument, with two small, repairable GAPs in the written proof.** I withdraw no claim. The first omission concerns a square ending exactly at the end of the word in Proposition 2. The second concerns the final cut of a finite morphic image in the supplementary proof of (F4). Both repairs are given below. I found no counterexample to the theorem or to the finite facts.

**Verification scope.** I independently recomputed (F1)–(F5), (B1), and the length coverage in (B4). I also reran the supplied closure, morphism, and coverage checkers, all 2,672 membership checks for (B2), and the first 1,061 membership checks for (B3). The time limit prevented a full rerun of (B3). I audited the membership algorithm and matched all 8,663 archived result lines to the generated lengths. My verdict on the rest of (B3) relies on that code audit and the supplied computation.

Line numbers below refer to `paper.md` unless a different file is named. I verified all 25 entries of `SHA256SUMS`. Its SHA-256 begins `7ee6b490`.

## 1. Statement, period reduction, and construction

**CORRECT — PROVED. Lines 9, 13–19, Lemma 0.** The cyclic definition uses every start in the periodic word and forbids periods strictly below \(n\). It agrees with Definition 2.3 of Peltomäki and Whiteland. Their Theorem 4.2 and final question give the stated context. [Peltomäki and Whiteland, *Avoiding abelian powers cyclically*](https://arxiv.org/pdf/2006.06307)

Let \(P(i)\) be the Parikh vector of the prefix ending at cut \(i\) in \(W^\omega\), and put \(T=\psi(W)\). Then \(P(i+n)=P(i)+T\) for every \(i\), regardless of the position within a copy of \(W\). If the two blocks starting at \(p,p+m\) have vector \(v\), then
\[
\begin{aligned}
P(p+m+n)-P(p+2m)&=T-v,\\
P(p+2n)-P(p+m+n)&=T-v.
\end{aligned}
\]
These intervals meet at \(p+m+n\), and both have length \(n-m>0\). This works even when \(2m>n\) and the original square crosses a copy boundary. At \(2m=n\) the original period already qualifies. For \(n=1\) the hypothesis is empty. Thus testing all starts and \(1\le m\le\lfloor n/2\rfloor\) is sufficient.

**CORRECT — COMPUTED and PROVED. Lines 23–29, 50–54.** Counting the letters of the stored image and taking the cyclic translates as columns gives
\[
M=\begin{pmatrix}
19&18&27&21\\
21&19&18&27\\
27&21&19&18\\
18&27&21&19
\end{pmatrix},
\qquad \det M=43\,435=85\cdot7\cdot73.
\]
I computed the determinant by the permutation expansion and checked the inverse numerator against all four columns. The determinant gives a unique rational candidate for each right-hand side of (1). An integral solution requires divisibility of all four adjugate products by \(43\,435\). The supplied checker uses one row as a necessary filter and checks all four rows exactly in `closure.cpp:14–16,25,40–49`. This use of the determinant is valid.

**CORRECT — PROVED. Lines 31–54, marker, types, lifting, and (1).** Put \(J=K+1\) and \(J'=|\Phi_r(w)|+1\). If \(B(c)\) denotes the start of block \(c\), then \(B(c+J)=B(c)+J'\). Consequently \(C_2\le C_0+J'\) implies \((c_2,t_2)\le(c_0+J,t_0)\) in lexicographic order. This proves both the span bound and the offset restriction at equality. Assigning each cut to the block containing its following letter handles exact block boundaries consistently.

With no cut at a marker, the half-open span meets at most one marker. With a cut at a marker, the only way to touch two distinct markers is to have the endpoints at consecutive markers. The middle cut is then strictly interior or coincides with an endpoint. These possibilities give type 7 or types 5 and 6, respectively. Three coincident marker cuts give type 9. The strict inequalities in lines 37–46 account for these distinctions.

For each block of the instance, subtract the prefix at its left cut and add the prefix at its right cut to the image of the lifted interval. The difference of the two resulting vectors is
\[
M\delta+\varepsilon x_r+2\pi_1-\pi_0-\pi_2.
\]
The marker contributes zero to the source vector and \(x_r\) to the image vector. This also handles coincident cuts and prefixes ending immediately before or after the marker.

## 2. Finite facts and the morphism

### (F1) and (F5)

**CORRECT — COMPUTED. Lines 58–73, `closure.cpp:27–33`.** I read the defect sets and records directly. The distinct set sizes for types \(0,1,2,3,4,7,8\) are \(333,322,1489,2539,1387,4633,1\). The respective ranges of coordinate sums are
\[
[-28,0],\ [0,28],\ [-28,0],\ [-26,28],\
[-1,27],\ [-28,26],\ [0,0].
\]
Both \(D_0,D_1\) contain zero. The 65 records comprise 30 of type 2 and 35 of type 4. I checked their inequalities, reference-word defects, membership in the corresponding sets, and the bound of 76 on the cut distances. The unique zero record is \((2,0,1,1,\mathbf0)\). Its first block is the marker and its second block is empty.

The test at `closure.cpp:31` by itself only bounds the span of a zero record. The frozen list and the propagation enumeration establish the more precise assertion about its identity. I also checked directly that \(\mathbf0\in D_4\), a fact needed for the endpoint clarification below.

### (F2)

**CORRECT — PROVED enumeration, COMPUTED containment. Lines 50–54, 70, 89–95, `closure.cpp:34–51`.** Write \(p_i\) for ordinary proper-prefix vectors, \(P_i\) for marker-block proper-prefix vectors, and \(x=\psi(Y_rX_2)\). The following are all possible contributions \(q=\delta'-M\delta\). A sign refers to the position of a cut relative to the actual marker inside its block.

| Lift type | \(q\) | Possible child types relevant to (F2) |
|---|---|---|
| 0 | \(x+2p_1-p_0-p_2\) | 0 |
| 1 | \(-x+2p_1-p_0-p_2\) | 1 |
| 2 | \(x-P_0+2p_1-p_2\) | \(0,2,8\) as the first sign is \(-,0,+\) |
| 3 | \(-x+2P_1-p_0-p_2\) | \(1,3,0\) as the middle sign is \(-,0,+\) |
| 4 | \(-P_2+2p_1-p_0\) | \(8,4,1\) as the last sign is \(-,0,+\) |
| 7 | \(x-P_0-P_2+2p_1\) | \(0,2,7,8,4,1\) as detailed below |

For type 7 let \(a,b\) be the signs of the first and last offsets relative to their respective markers. Since \(t_2\le t_0\), one has \(b\le a\). The six pairs
\[
(-,-),\ (0,-),\ (0,0),\ (+,-),\ (+,0),\ (+,+)
\]
give types \(0,2,7,8,4,1\), respectively. In particular \((+,-)\) lies wholly between the two markers, and \((0,0)\) requires the full \(D_7\) test. The code at lines 47–49 gets both right. The marker prefix immediately before `#` and the prefix immediately after it have the same vector. The program retains their different positions for classification.

Ordinary prefix vectors may be chosen independently for the closure implication. This enlarges the search when cuts share a letter or a block. Every actual choice is included. The residue filter is additive, so the bucket lookup cannot discard an integral solution. The program tests an out-of-box preimage as a failure. The bound on stored coordinates never truncates the search for preimages.

**COMPUTED.** The supplied checker finished with 403,009,477 cumulative lifts and zero outside the required sets. My separate checker used the congruence given by the adjugate row \((-531,4059,-2316,-701)\) and compared each candidate right-hand side directly with the set \(M D_s\). It formed the ordinary-prefix pairs independently and retained repeated contributions across marker words. The counts below therefore use different multiplicities from the supplied checker.

| Lift type | Candidate matches tested | Outside \(M D_s\) |
|---|---:|---:|
| 0 | 16,512,507 | 0 |
| 1 | 16,235,907 | 0 |
| 2 | 97,474,599 | 0 |
| 3 | 164,649,478 | 0 |
| 4 | 67,911,945 | 0 |
| 7 | 179,228,315 | 0 |

For the direct comparison I encoded four coordinates by powers of \(2^{16}\) in an unsigned 64-bit integer. Equality is exact here. The coordinate differences between candidate vectors and \(Md\) are strictly below \(2^{16}\) in absolute value, so successive reduction modulo \(2^{16}\) forces each difference to vanish. The membership test compared full encoded values after hashing.

### (F3)

**CORRECT — PROVED enumeration, COMPUTED propagation. Lines 58, 64, 71, 93–95, `closure.cpp:52–67`.** For child cuts \(A\le B\le C\), the difference of the two physical lengths is \(2B-A-C\). Removing a marker changes this difference by at most one. Consequently every relevant hit satisfies
\[
|2B-A-C|\le29.
\]
The supplied range \([-30,30]\) covers both endpoints. For types 6 and 9 the first two cuts are in the marker image. For type 5 the last two are there and the first is strictly to its left. These are precisely the two loops on line 59, with the all-inside case counted once. The window check prevents silent truncation.

For each record of type 2 or 4, the middle and one outer cut are ordinary. Line 64 enumerates their \(85^2\) offsets and recovers every possible marker offset from the same inequality. Coincident ordinary cuts are allowed, with order checked by `look`. The code verifies the reference defect for every record at lines 62–63. Using the reference word between the cuts gives the correct image defect for any actual lift because (1) depends only on the recorded defect, cut letters, marker word and offsets. This point matters for source words shorter than twice the reference window.

**COMPUTED.** My separate search fixed the two endpoints and enumerated the possible middle cuts using the marker-adjusted length difference. I used the 76-letter ends of the reference word and, for the two-marker-block-cut cases, at most 28 adjacent ordinary images. Over all 85 markers I obtained **5,525 hits, 65 distinct records, zero unlisted hits and zero nonempty type-8 squares**. I separately checked the 76-letter end agreements. The supplied `closure` rerun gave the same result.

### (F4) and the citation

**CORRECT — theorem needed and finite result. Lines 23, 72, 89, 112, 134.** The required statement is preservation of *linear* abelian-square-freeness for **every finite input**. The lift of type 8 can use an arbitrary factor of a word in G. Existence of an abelian-square-free fixed point alone would be insufficient.

The stored 85-letter word and cyclic alphabet permutation agree with the explicit morphism in Carpi, Section 3, p. 65, where he states that it is abelian square-free and cites Keränen. Peltomäki and Whiteland, Definition 3.1 and the discussion immediately before Proposition 3.3, distinguish the fixed-point result from the morphism-preservation result and explicitly give the latter via Carpi. I verified the statement against these sources. I did not independently inspect the full original ICALP proof. Adding Carpi as a precise citation would remove ambiguity. [Carpi, *Theoretical Computer Science* 218 (1999), Section 3](https://www.sciencedirect.com/science/article/pii/S0304397598002503/pdf#page=5) · [Peltomäki and Whiteland, Section 3](https://arxiv.org/pdf/2006.06307#page=5)

**GAP — repairable endpoint omission in the self-contained check. Line 119, `keranen.py:4–9,45–68`.** The instruction “lift its cuts to \(c_0\le c_1\le c_2\)” uses a following letter at every cut. A square ending exactly at \(|\varphi(w)|\) has no following letter there. Moreover, allowing a shift past the end of \(w\) would require justification.

A short repair is to take the **shortest prefix** \(u\) of \(w\) whose image contains the square and work in \(ua\), choosing \(a\) different from the last letter of \(u\). The appended letter supplies the terminal cut at offset zero. If the shifted cuts give a positive-period square extending into the appended letter, one still needs to exclude that possibility. The following direct repair avoids that issue entirely and is the one I recommend.

Represent an end cut by \(c_2=|w|\), \(p_2=0\), and require its shift to be zero. For this boundary case enumerate the first two cut letters and offsets and solve
\[
M\delta=p_0-2p_1.
\]
I checked all \(340^2\) ordered choices. **COMPUTED:** 16 integral solutions with letters and offsets, all admitting \(x,y\in\{0,1\}\) with \(\delta=x e_{a_0}-2y e_{a_1}\). Thus the last cut can always stay fixed. Equivalently, the existing all-letter test already implies this by choosing the dummy final letter outside \(\{a_0,a_1\}\) at a coordinate where \(\delta\) is zero, provided such a coordinate is established. The explicit 16-case check suffices without that extra argument.

**CORRECT — PROVED after this boundary convention.** The shifted defect is \(\delta-xe_{a_0}+2ye_{a_1}-ze_{a_2}\). If it vanishes, the two signed lengths are equal. Positive length gives a source square. Length zero implies \(c_2-c_0\le1\). Length \(-1\) would force both original gaps to be zero, which is already covered by the one-block test. The remaining image square lies in one block or two consecutive blocks with distinct letters.

**COMPUTED.** I reproduced 1,420 solutions with cut letters, 57 distinct defects and zero failed shifts. I independently tested all four single images and all 12 ordered distinct-letter pairs. The supplied `keranen.py` output also matched the archive. Invertibility ensures that each prefix triple gives at most one defect. The exact rational inverse and the four modular tests in `keranen.py:12–31` enumerate all integral defects. The triple-image test on line 44 is extra.

## 3. Propositions and induction step

**Proposition 1 — CORRECT, PROVED. Lines 75–77.** Realize a boundary cut *after* the inserted marker, including when the cut is the middle or terminal cut. A length-\(2m\) interval in the original periodic word then gains one position for each copy boundary in the half-open convention \((p,p+2m]\). For \(2m\le K\) there is at most one, including when \(2m=K\) and both endpoints represent the same circular position. The marked span is at most \(K+1\), each cut is before an ordinary letter, and ignoring the marker preserves both Parikh vectors. A type-8 square is internal to one copy. A type-0 or type-1 square would require a record of that type by (F1) and (G3). There is none.

**Proposition 2 — GAP in the opening reduction, repairable from the frozen data. Lines 81–87, 69, 58, 64.** The first bullet says “\(s'=8\), \(\delta'=0\) and the blocks are not empty (an abelian square in \(W\))”. A linear square ending exactly at the end of \(W\) has its final cut immediately **before** the next marker. It has type **4**. Type 8 alone misses this endpoint.

The second bullet already covers it because \(\mathbf0\in D_4\) (`data/dump.txt:6052`). The only zero record is of type 2 (`data/dump.txt:10741`). Thus a suffix square would have to be a type-4 zero record, which is impossible. Add \(\mathbf0\in D_4\) to (F1) and this one sentence to lines 81–87. The existing data suffice. This also explains why the local propagation checker may treat squares ending just before the marker through its record test.

**Proposition 2, size and (G2) — CORRECT, PROVED. Lines 25–28, 60–65, 71, 81.** The image length is at least \(85\cdot105+2177>105\). Its first and last 30 letters have the required values by the stronger 76-letter agreement. All positions used by a propagated record belong to the indicated ends.

**Lift type 8 — CORRECT, PROVED. Line 89.** The three cut letters lie in ordinary images with no intervening marker block. Including the letter at the last cut still gives a factor of a single copy of \(w\). The only relevant child type is 8, excluded for a nonempty square by (G1) and (F4).

**Lift type 7 — CORRECT, PROVED. Line 91.** The middle cut is ordinary. Both outer cuts lie in consecutive marker images with \(t_2\le t_0\). All six child possibilities in the table above are covered by (F2), including a linear square strictly between markers and a full-circle child. The resulting parent defect violates (G4).

**Lift types 0–4 — CORRECT, PROVED. Line 93.** Closure and (G3) reduce the lift to an actual record with the right cut letters. Types 0, 1 and 3 therefore cannot survive. A child of type 7 starts and ends at actual markers one image period apart. Their containing parent blocks must be consecutive marker blocks, impossible for these lifts. Equation (1) and the given block starts determine all data needed by (F3). Since the output records have cut distances at most 76, the end agreement supplies every required nonmarker letter, including those at distance exactly 76.

**Lift types 5, 6 and 9 — CORRECT, PROVED. Line 95.** In type 6 the first physical block has length at most \(\ell_r\), since both offsets are in a block of length \(\ell_r+1\). In type 5 the corresponding bound holds for the second block. The other block contains \(j-1\) complete ordinary images. The marker changes the physical length difference by at most one, so
\[
85(j-1)\le2266+28+1=2295=85\cdot27.
\]
Thus \(j\le28\), including equality. The endpoint letter at distance \(j\) is available under the 30-letter condition. If the other endpoint were the neighboring marker, \(j=K+1\ge106\), which contradicts the bound even when the middle cut coincides with an endpoint. Type 9 lies in one marker image. No type-7 child survives these cases. For the other targeted child types (F3) supplies exactly the required conclusion.

**Propagation of G — CORRECT after the endpoint clarification, PROVED from the finite facts. Lines 79–95.** The cases exhaust all ten lift types, including coincident cuts. Child types 5, 6 and 9 impose no membership condition. The explicit type-4 endpoint observation completes (G1), and the other cases prove (G2)–(G4).

## 4. Base checks and coverage

**(B1) — CORRECT, COMPUTED. Lines 99–101, 115, `naive.c:6–11`.** I checked every length \(1,\ldots,149\) directly by comparing sorted adjacent blocks in the doubled word at every circular start and every period through \(\lfloor n/2\rfloor\). No square occurred. The supplied direct checker also passed these 149 words. Its sliding difference changes by \(-e_s+2e_{s+m}-e_{s+2m}\), as required. Its slow control agreed on 22,084 inputs.

**(B2) — CORRECT, COMPUTED. Lines 99, 102, 114, `member.cpp:13–31`.** I reran the membership checker on all 2,672 base words. The results matched the archived output. The lengths are exactly \(105,\ldots,2780\) except \(113,116,126,137\), each present length occurring once.

**(B3) — CORRECT checker and supplied certificate, COMPUTED with partial rerun. Lines 99, 103, 114, `words.py:4–11`, `member.cpp:13–31`.** I regenerated all 8,663 images and checked their alphabet, lengths and required ends. They have 8,663 distinct lengths from 2,781 through 13,911, with gaps permitted. All archived membership and direct-test lines match the generated lengths in order and report success. My bounded rerun completed the first 1,061 membership rows, all matching. I also reran the direct test on the first 149 base words and first 149 short lifts. The full short membership and circular scans exceeded the available review budget.

The membership algorithm covers the stated conditions as follows.

- **(G1), lines 18–21.** The prefix arrays count the four letters and ignore markers. Starts \(i\ge1\) and ends \(i+2m\le K+1\) include squares ending at the last letter.
- **(G2), lines 16–17.** Both 30-letter ends are compared. The general length rejection in this program is only \(K<60\), so the separate input-length check is important. Every supplied base and lifted word has \(K\ge105\).
- **(G3), lines 22–29.** With physical lengths \(m_1,m_2\) and \(k=m_1-m_2\), the defect sums are \(k-1,k+1\) for types 0 and 1. The start ranges are precisely \([\max(1-m_1,-K),-1]\) and \([\max(1-m_1-m_2,-K),-m_1-1]\). The single marker-cut types use the three placements on line 29. Empty blocks allowed by the type conditions are included. The range \(|k|\le30\) suffices by (F5). The coarse coordinate test only skips runs where membership is impossible. I checked that the stored defect coordinates lie in \([-21,21]\), within the table bounds. Exact record and cut-letter tests follow.
- **(G4), line 30.** The middle cut runs from 1 through \(K\) with endpoints \(0,K+1\), exactly type 7.

**(B4) — CORRECT, COMPUTED data and PROVED coverage. Lines 25–28, 99–106, `words.py:12–27`.** The 85 lengths have minimum 2,177 and maximum 2,266, with every residue modulo 85 exactly once. The index is determined by \(\ell_r\bmod85\). For a fixed \(r\), the first relevant predecessor length is
\[
m_r=\left\lceil\frac{2781-\ell_r}{85}\right\rceil.
\]
It is 7 for 78 indices and 8 for seven indices. For each index the required short lengths are exactly
\[
[m_r,104]\ \cup\ \{113,116,126,137\}.
\]
I compared this set of pairs directly with the file. There are no missing, repeated or extra pairs. The count is
\[
78(98+4)+7(97+4)=8663.
\]
This accounts for every exception even when the predecessor is too short to belong to G. The coverage program also passed through \(85\cdot2781+2266=238651\). Beyond that bound \(m>2781\). In the entire range \(n\ge2781\), \(m\ge7\) and \(m<n\).

**Theorem — CORRECT, PROVED from the finite checks with the repairs above. Lines 15, 99–106.** Strong induction constructs a member of G at every length \(n\ge2781\). A short pair supplies the image directly by (B3). A base length supplies the parent by (B2). A larger predecessor supplies it by induction. Proposition 2 applies in the latter two cases. Proposition 1 then gives cyclic avoidance. Below 2,781 the small and base files cover all lengths, since all four missing base lengths are below 150. An abelian 1-power of period 1 occurs in every nonempty periodic word, excluding \(A(4)=1\).

## 5. Reproducibility and editorial findings

**CORRECT — lines 108–119 for the proof-critical results, subject to the rerun scope above.** The supplied closure, morphism and length computations agreed with the independent calculations. The independent checks used exact integer arithmetic, direct reference-word counts, and the actual marker images. The full `run_checks.sh` takes longer than the review allowance according to `README.md:5`. I compiled and read the frozen input files in place. I did not rerun the five optional long examples on line 116.

**GAP — reproducibility of ancillary controls only, line 121 and `run_checks.sh:10–19`.** The script exercises one deletion from \(D_4\). The other reported deletions, the record-removal experiment, and the comparison with the search program on 579 words are not all reproduced by that script. Identify the particular deleted entries and provide the control inputs or label those results as separate development experiments. No implication in the proof depends on them.

**GAP — exposition of the computational certificate, lines 69–73, 112–119.** I recommend adding the zero membership of \(D_4\), the terminal-cut convention for (F4), and the six type-7 offset pairs directly to the paper. The first two close the written boundary omissions. The third makes the most delicate enumeration auditable without inferring it from the C++ conditional.

**Final assessment.** The supplied certificate and the corrected argument support \(A(4)=2\). The principal remaining limitation of this review is the partial independent rerun of the 8,663 lifted membership checks. No novelty assessment is made.
