**ANS-640 — Confirmation review of AMR-2026-050, version 4**

The mathematical results in Section 14 are **CORRECT**. Both previously identified test defects are repaired. One arithmetic-description correction is needed; it does not affect any proof or asserted inequality.

References below are to the frozen `paper.md` and `programs/test_contacts.py`.

| Requested item | Verdict |
|---|---|
| 1. Section 14 and comparison with AMR-2026-037 | **CORRECT** |
| 2. Contact test program and saved log | **CORRECT** for the checks and failure detection |
| 3. Section 7: evidence versus proof | **CORRECT** |
| 4. Abstract, status and surrounding updates | **NEEDS FIX** — arithmetic wording only |

**1. Section 14 — CORRECT; mathematical claims proved**

**Proposition 12, lines 518–536.** The contact decomposition counts each horizontal contact once. Writing \(c_1\) for these contacts and \(r_1\) for horizontal empty runs gives
\[
r_1=n_h+bn_v-c_1+O(N),\qquad
P_1=A(c_1-2n_v)+\delta_1+O(N).
\]
Together with \(E=Ar_1-\delta_1+O(N)\), these imply the first displayed identity. Transposition gives the second expression for \(E\); subtraction gives
\[
P_1-P_2=\kappa(n_v-n_h)+O(N).
\]
Substitution into \(T=ABX-(a+b)E\) gives the stated formula for \(T\). The elimination coefficients, their positivity, and the separate treatment of \((3,3)\) are correct.

**Boundary argument, lines 503–510 and 530–536.** For fixed \(a,b\), only \(O(N)\) bars and local incidences can be affected by the boundary. Every deficient component that is not a bad chain contains an affected side. Distinct components contain distinct such sides, and each component has deficit at most one. Thus their combined negative contribution is \(O(N)\), even when an infinite component is cut into several pieces. The added explanation supplies the boundary justification requested in ANS-624.

**Theorem 13, lines 538–544.** In the absence of bad chains, the preceding argument gives \(P_1,P_2\ge-O(N)\). Proposition 12 then yields \(T\ge-O(N)\), including at \((3,3)\). Dividing by \(N^2\) proves the lower-density bound. The special case without parallel long-side contacts is also correct.

**Lemma 14, lines 546–562.** The counting inequality
\[
2\beta_1\le n_v+g
\]
is valid. For a bar with both sides in bad chains, every parallel contact has weight one and therefore occurs at an endpoint. The gap construction correctly chooses the cell below whenever there is a bottom contact, and otherwise the cell above.

The chosen cell is empty and has two covered horizontal neighbours, for the reasons given in lines 552–553. If two bars received the same gap, the contact bar \(Y\) would meet the lower bar at an interior row when \(B\ge3\), contradicting its unit-weight contact. This proves injectivity for \(b\ge4\). Consequently,
\[
P_1\ge-A\beta_1+(a-2)g-O(N)
\ge-\frac A2n_v+\frac{a-3}{2}g-O(N).
\]
The stated conclusion and its transpose follow.

**Theorem 15, statement at lines 44–48 and proof at lines 565–579.** The two upper bounds for \(E\) follow directly from Proposition 12 and Lemma 14. After normalization by \(X\), one affine function increases and the other decreases. Their intersection lies inside the interval because \(p,q>0\), and occurs at \(n_v:n_h=p:q\). The displayed value of \(\theta\), and hence the stated density bound, are correct.

**Comparison with AMR-2026-037, line 593.** The specialization is indeed
\[
\frac{4a}{2a^2+a+1}.
\]
The distinction is stated accurately: Section 3 of AMR-2026-037 obtains this number from a conditional recovery estimate, whereas the present argument proves the numerical bound unconditionally for \(a\ge4\). This does not establish that particular recovery condition. AMR-2026-037 already proves the stronger bound using computation.

**2. `test_contacts.py` and its log — CORRECT**

Both defects identified in ANS-624 are gone:

- **Failure detection:** the identities and inequalities are assertions, particularly lines 57–63. The expected-failure controls at lines 97–101 require all 42 deletions to be detected. The documented prohibition on `-O` is appropriate.
- **Gap assignment:** line 51 uses exactly the deterministic assignment in the proof. Line 52 checks the gap and its neighbours; lines 61–62 assert uniqueness in the applicable parameter ranges.

The component traversal counts weighted parallel contacts and perpendicular end contacts correctly. The row scans and their transposed counterparts check maximality. The packing-generation and modification routines preserve disjointness and produce maximal packings.

**Numerical verification:** I ran the program with `python3 -I`. It exited with status **0**, and its output matched `logs/test_contacts_output.txt` byte for byte. This reproduced:

- 1,960 random maximal packings for \(2\le a,b\le8\);
- 45,000 search-generated packings;
- three repeated-gap occurrences in the inapplicable transposed \(b=3\) case for \((3,4)\);
- the five displayed numerical bounds;
- detection of all 42 one-bar-deletion controls.

I also wrote a separate checker importing none of the submitted programs. It checked 1,470 additional random maximal packings for \(2\le a,b\le8\), including the contact identities, applicable inequalities, and deterministic gap construction. All assertions passed. Only three eligible gap assignments occurred in that additional sample. This was not a blind implementation: I had already read the submitted source.

These are finite numerical checks, not substitutes for the hand proofs.

**3. Section 7 — CORRECT as presentation of evidence**

Lines 342–344 describe the local endpoint search and the two- and three-chain searches as computational evidence. They explicitly identify overlapping boxes and repeated counting as the unresolved obstruction, and state:

> “This does not prove the conjecture for new pairs.”

They also disclose that the programs are omitted and the search has not been reviewed. Thus the local condition corresponding to (U), and the finite multi-chain results, are not presented as a proof of any new density statement.

I did not reproduce or certify these omitted searches.

**4. Surrounding updates — NEEDS FIX, limited to arithmetic wording**

The abstract, theorem summaries, status attribution, open-problem discussion and provenance are consistent with the proofs and with ANS-624. The Section 14 tests are correctly distinguished from computations needed for the computer-assisted proofs.

However, Section 8, line 348, says:

> “All programs compute with integers and fractions only.”

This is false after adding `test_contacts.py`: its score at line 86 uses floating-point division, and its annealing decision at line 89 uses floating-point arithmetic and `math.exp`. The same inaccurate description appears in the program’s opening docstring.

Replace the Section 8 sentence with, for example:

> “All certificate checks and all assertions of mathematical identities and inequalities use integer or rational arithmetic. The search in `test_contacts.py` uses floating-point scores and exponential probabilities to select packings.”

Make the corresponding correction to the program’s docstring. No algorithmic change is needed: the assertions checking the mathematical claims use exact arithmetic.

**Unchanged-material check.** Sections 2–6 and 13 are textually identical to version 3. Section 12 differs only in its introductory disclosure listing the additional results that are not formalized. All 11 certificate files, nine older programs, three older logs and three files under `lean/` are byte-identical. I did not rerun the older certificate computations or Lean.

No external literature search was undertaken, and this review makes no novelty claim.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about version 4 of [AMR-2026-050](../papers/two-length-bar-packings/paper.md) before the correction that it asks for. After the report the sentence on the arithmetic in Section 8 and the first comment in `test_contacts.py` were changed as proposed, and the statements about the reviews in `paper.md` and `README.md` were brought up to date. The passage in Section 7 that item 3 is about (lines 342–344) was removed before publication, so the line numbers after it are larger by 4 than those of version 4 as published. The comment in `test_contacts.py` is one line longer than before, so the line numbers of the program are smaller by 1. These changes were not reviewed. The separate checker written for the review is not included. The request number in the title was replaced; nothing else was changed. SHA-256 of the original report: `5a9c5fa981a51c0740db30cb4d9083f4b51f83d0f484a62aaf095b504ed04b71`.
