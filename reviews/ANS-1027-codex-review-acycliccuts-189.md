# Referee report on AMR-2026-189, version 1

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about version 1 of [AMR-2026-189](../papers/acyclic-cuts-fixed-bounds/paper.md) as frozen before publication; its line numbers and checksums refer to that version. Afterwards its proof for the second control was added to Section 7 of the paper, `check.py` now verifies that control on the full tournament instead of a prefix, the wording at its line 170 was changed as proposed, and the programs stop if assertions are disabled. The theorems and proofs were not changed. The programs of the reviewer are not included. The text is unchanged apart from a newline added at the end. SHA-256 of the original report: `66257bb6e1e4d8d77456a9be3c02e2f333f57125c175708977ff367a608645b3`.

**Verdict: CORRECT on both theorems and all four lemmas.** I retain the NP-completeness result and the counterexample to Algorithm A from ANS-1001. I withdraw the provisional inference in ANS-1001, lines 147–153, that one separator supplies both colour orders. ANS-1001 already superseded it in lines 159–163. Report 189 uses the valid two-triangle proof throughout. **No change to the construction or theorem statements is needed.**

The one **GAP** I found concerns the evidence supplied for the second control at `paper.md:165`. The program examines only a prefix there. I give a proof of the full claim below and independently counted the cuts of the full control tournament.

I verified the requested `ALL-SHA256SUMS` digest beginning `6e74747e` and all eight entries. Line numbers below refer to the frozen `paper.md` unless another file is named. **PROVED** denotes a deductive argument. **COMPUTED** denotes a finite verification with its range stated. The proofs of both theorems use the finite facts of Lemma 3.

## 1. Problem 3 and the scope of the result

**CORRECT — source checked and equivalence PROVED, lines 9, 13–19, 25, 182.** I checked the local v1 text of Bang-Jensen, Picasarri-Arrieta and Yeo, including the definition of a bipartite tournament, Problem 3 and Theorem 21. The quotation agrees with page 4. A spanning bipartite tournament must contain one arc for every pair across its two parts. The ambient tournament supplies exactly one possible arc per pair. Thus its arc set is precisely the crossing arc set of the cut. There is no freedom to discard troublesome crossing arcs. [BPY, Problem 3, p. 4](https://arxiv.org/pdf/2511.20246v1#page=4)

“For given numbers” naturally allows the numbers as input. The question does not explicitly quantify over *every fixed pair*. The paper fairly presents both readings. I would describe the fixed-pair result as a strengthening that answers either reading. The input version follows by setting both input bounds to 2 and checking membership in NP. AMR-2026-153, lines 9 and 17–19, explicitly left the fixed case open. If a bound is 1, the necessary and sufficient condition is \(n\ge k_1+k_2\), by taking a singleton on that side.

## 2. Preliminaries, constraints and construction

**CORRECT — PROVED, lines 22–25, 31–37.** In a shortest directed crossing cycle of length at least six, the chord joining vertices at distance three gives a shorter directed cycle in either orientation. Rule (R) follows by excluding an alternating directed square. For a two-vertex side, the two oppositely directed two-paths have distinct internal vertices and give exactly such a square. This proves the ordered-pair formulation of (H). In the port tournament, \(v_3\) can exit only to \(v_0\), and \(v_2\) only to \(v_3\), forcing the stated Hamilton cycle.

**CORRECT — PROVED, lines 39–44, 103–113, 151–153.** Once \(A=0,B=1\), the two variable constraints forbid respectively \(x=\bar x=1\) and \(x=\bar x=0\). The clause constraint fails exactly when \(l_1=l_3=0\) and \(\bar l_2=1\). This works with repeated literals because the four occurrences have distinct ports. The deleted group \(R(t,A,t,B)\) is automatic when \(A\ne B\). Lemma 5 handles the other frame case independently of the constraint list. The deletion is valid.

**CORRECT — PROVED, lines 76–98.** The within-slot rules take precedence under “The arcs not yet given” at line 88. This matters for repeated ports and for \(b\to c_0\). The slot count is \(d+q+12q+6d+d=8d+13q\). There are \(9d+16q\) ordinary vertices, \(2d\) individual anchors, six anchors per slot in separators, and 13 frame vertices. This gives \(13+59d+94q\). For clarity, line 80 could specify that occurrences within one constraint are numbered in argument order.

## 3. Lemma 3

**CORRECT — COMPUTED exhaustively, lines 48–74 and `check.py:128–148`.** I decoded the printed integers independently, checked the tournament axioms, enumerated directed squares in \(F\) and tested all \(8,192\) labelled colourings for alternation. For \(C\) I enumerated the subsets directly, independently of the program’s pair-closure method.

| Item | Independent result |
|---|---|
| 3.1, line 68 | All 42 opposite-parity pairs go forward. There are 315 directed squares up to rotation and 30 acyclic labelled colourings. The only proper masks are 2730 and 5461. |
| 3.2, line 69 | All 21 pairs of profiles are incomparable. All \(7\cdot13=91\) comparisons with a frame row after deleting its own index are incomparable. |
| 3.3, line 70 | All six masks agree with \(D\) on the opposite parity. Valid \((i,j)\) in table order are \((0,8),(6,10),(0,8),(1,9),(1,7),(3,7)\). |
| 3.4, line 71 | Every vertex has an in-neighbour. All 28 required out-neighbour tests pass. |
| 3.5, line 72 | Of the 120 subsets of size at least two, only the full set satisfies the closure condition. |

The program’s shorter certificate is also sufficient. Every closed set containing a starting pair contains every successive addition. Reaching \(0,1\) suffices. This reasoning does not require applying rule (1) to \(c_0,c_1\) in their common slot.

## 4. Lemma 4 and the separators

**CORRECT — PROVED, lines 103–113.** In line 107, \(i,j\) have the same parity and \(j-i\ge2\), so \(m=i+1\) works. The directed square forces the anchor’s prescribed colour.

For a backward arc \(y\to x\) with \(x\) earlier, the needed colours on \(x\to u\to v\to y\) are as follows.

| Colours of \(x,y\) | Colours of \(u,v\) | Separators needed |
|---|---|---|
| \(1,0\) | \(0,1\) | One, using its two triangles in order |
| \(0,1\) | \(1,0\) | Two, using the second triangle of the earlier separator and the first of the later one |

The only reversals involving an ordinary vertex and a separator anchor are the terminal pins. For the pins use separators strictly before the terminal separator. For ordinary endpoints every intervening separator is nonterminal.

Even with no variables or clauses, \(d\ge2\). The closest first and last vertices have at least the \(6d\) core slots between them, hence at least \(6d+1\) separators. There are at least \(6d+d\) nonterminal separators after \(f_B\) and before the terminal separator, and one more for \(f_A\). Thus the extremes agree and both pins work. If an intermediate vertex differs from the common extreme colour, one of its two backward arcs to the extremes has earlier colour 1 and later colour 0. One separator suffices for that arc, including adjacent slots. This resolves the issue in the provisional ANS-1001 argument.

## 5. Lemma 5

**CORRECT — PROVED, lines 117–128.** With one exceptional frame vertex \(i\), the two differences of the sets in Lemma 3.2 give opposite two-paths via normal frame vertices. With a normal frame, unequal profiles give the same contradiction. Thus exceptional anchors share both prescribed colour and type, or all exceptions are ordinary. For exceptional ordinary endpoints in distinct slots, an intervening separator supplies the normal forward witness. The terminal pins cannot interfere. Rule (1) applies to those exceptional endpoints.

### Anchors against anchors

**CORRECT — PROVED, line 123.** Equal-type, equal-colour anchors cannot be distinct members of one triangle. For \(y\to z\to x\), use the predecessor of \(x\) in its triangle, otherwise the successor of \(y\) in its triangle, otherwise a type-1 anchor of their colour in an intervening separator. Each has a different type and is normal. The same-colour arcs between the relevant positions go backward.

For \(x\to u\to y\), the following list covers the closest possible placements as well as more distant ones.

| Earlier and later anchors | Opposite-colour witness |
|---|---|
| Two triangles of colour 0 | Colour 1 of the earlier separator |
| Two triangles of colour 1 | Colour 0 of the later separator |
| Two \(a\)'s or two \(b\)'s | Opposite colour in an intervening separator |
| Earlier 0-triangle, then \(a\) | Colour 1 of that triangle’s separator |
| \(a\), then later 0-triangle | \(b\) in the slot of \(a\) |
| Earlier 1-triangle, then \(b\) | \(a\) in the slot of \(b\) |
| \(b\), then later 1-triangle | Colour 0 of the separator immediately after \(b\)'s slot |

All these witnesses are normal. In the two within-slot cases the required arc is exactly \(a\to b\). The paper’s simplification avoids choosing an ordinary vertex whose incident arc might be reversed.

### Two exceptional vertices in one column

**CORRECT — PROVED, lines 131–141.** I checked each dependency in the stated order.

- **Line 133.** The special pair \(c_0,c_1\) gives the alternating square with \(a,b\). In its absence every pair in \(X\) occupies distinct slots in index order. A vertex in \(N_C^+(j)\setminus N_C^+(i)\) gives precisely the reverse two-path needed for (1).
- **Lines 134–135.** The out-neighbour of \(c_i\) avoiding \(r(x)\) gives a second exceptional core vertex. For distinct \(r\)-values the later middle vertex beats a core vertex that beats the earlier one. Only ports can share a middle slot, and all ports have \(r=3\).
- **Lines 136–137.** Each private \(w_{t,0}\) beats its own port and loses to every other port of the column. The opposite two-paths for ports in a common slot use distinct private vertices and do not depend on the port chord. Whichever private vertex becomes exceptional has \(r=0\), giving the excluded different-\(r\) case.
- **Line 138.** For the earlier index \(j-1\), the later index \(j\) is exactly its forbidden successor. Hence the later \(w_{u,j}\) beats \(w_{t,j-1}\), which beats \(w_{t,j}\) within its triple. The forced vertex has a different \(r\), including at \(j=0\).
- **Line 139.** For a pair containing \(f_i\) one needs an out-neighbour of the other core vertex, and for \(l_i\) an in-neighbour. These are the correct directions. For a middle vertex use respectively its unique core out-neighbour or any other core vertex. The two extremes admit every core vertex as a reverse witness. All forced pairs have already been excluded.

**CORRECT — PROVED, lines 143–145.** If \(y\) is beyond \(l_i\), the reverse order of the last slots gives \(y=l_j\) and \(j<i\). Then \(f_j\) precedes even \(f_i\), so the stated reverse path works also when \(x=f_i\). In a common constraint slot the two last vertices provide the two opposite paths and are distinct. Either exceptional last vertex contradicts the one-column result.

**COMPUTED cross-check.** I independently built the arcs using forward order and explicit reversals. For the empty formula and the formula with the two clauses \(xxx,\bar x\bar x\bar x\), I checked respectively 786 and 21,600 equal-profile anchor pairs, 72 and 1,248 within-column ordinary pairs, and 81 and 3,702 between-column pairs. All had the required witnesses or led to a forbidden pair. I also compared every arc with `build` on three instances of orders 131, 625 and 531, including a stress test with four coincident column names in a constraint. All agreed.

## 6. Lemma 6 and Theorem 1

**CORRECT — PROVED using Lemma 3, lines 149–153.** Lemma 5 forces a proper frame in every proper cut. Fixing even parity to colour 0 removes exactly the colour-exchange symmetry. The forced columns recover a unique assignment. Conversely, every crossing arc between distinct positions goes forward, including the frame incidences by Lemma 3.3. The pins are monochromatic. Inside each separator triangle there is no crossing arc, inside a constraint slot \(R\) excludes a crossing cycle, and the mixed core slot has a \(3:1\) split. Each side already has \(3(8d+13q)\) separator vertices plus at least six frame vertices. This proves the strict bound and the bijection.

**CORRECT — PROVED using Lemma 6, lines 19–25 and 155.** Add at most \(\max(0,\lceil(\max(k_1,k_2)-2)/2\rceil-\nu)\) unused variables, treating the variable list as part of the constructed formula. The number added is bounded by a constant for each fixed pair. Their complement constraints are included. Both sides of every proper solution exceed the larger bound, so asymmetric bounds and the choice of side labels pose no difficulty. Conversely, any feasible cut is proper. Every output, including a no-instance, satisfies (H) because a side of size two would give a proper cut violating the size bound. The order is linear in the padded formula size and its arc list is polynomial. Size checking and topological sorting give NP membership.

## 7. Theorem 2 and Algorithm A

**CORRECT — PROVED using Lemma 6, lines 9, 27 and 157.** The empty clause list leaves \(b+1\) independently flippable complementary pairs. A successful output would be proper, and its orientation can be fixed using the frame. At most \(b\) pairs meet the guessed vertices. Flipping an untouched pair preserves every guess and changes the side of **every** vertex in those two columns. Both solutions survive every sound propagation step by induction. Uniform completion therefore makes the two columns equal, contradicting the complement constraints. Inconsistent guesses cannot succeed either.

For \(b=4\), \(d=12,\ q=10\), giving \(13+708+940=1661\) vertices and 32 proper cuts up to exchange. The 2,601-vertex example in ANS-1001, lines 221–227, used ten additional constraints, accounting for the difference of 940 vertices.

**CORRECT — PROVED, Algorithm A.** The procedure recorded in `STATE.md:77` and `fixed/c/fn.c:30–38` guesses two per side, propagates alternating-square clauses, and tries both uniform completions. This is covered by Theorem 2, including the restriction to directed alternating path guesses. The proof permits even complete logical forcing of individual memberships. Its scope is the specified uniform completion step.

## 8. Programs, experiments and controls

**CORRECT — COMPUTED, lines 161–164 and 166, `check.py:12–46, 46–148, 150–212`.** I ran the frozen `run_checks.sh` with assertions enabled. It exited 0 and its output matched `output/run_checks.out` byte for byte. The incremental test rejects precisely a new alternating square containing the newly added vertex. Acyclicity is hereditary, so pruning is exhaustive. Fixing the first vertex on one side counts each cut once up to exchange.

I also enumerated proper cuts using a separate routine on the supplied builder’s output, in construction order. It extends proper prefixes and introduces a new size-two side directly by the two-path criterion. This gave the following counts.

| Formula | Vertices | Proper cuts up to exchange |
|---|---:|---:|
| No variables | 131 | 1 |
| \(x\) | 531 | 1 |
| One free variable | 437 | 2 |
| \(x\land\neg x\) | 625 | 0 |
| Three clauses on \(x,y\) | 1,025 | 1 |
| Four clauses on \(x,y\) | 1,119 | 0 |

The supplied run also checked (H), the \(n+1\) trivial cuts in each case, 300 random tournaments of orders 2 through 8, and all 32 intended cuts at order 1,661. Of 12 guesses consistent with solutions, four were required to form directed paths, eight forced additional vertices, and both completions failed for all twelve. The sample supports the implementation. The universal quantifier follows from the flip proof.

**CORRECT — COMPUTED, line 163 and `check.py:163–167`.** I independently reproduced each specific mutation. Reversing \(0\to2\) in \(F\) breaks the mask-row test at row 0, where \(2756\subseteq2798\) in bit-set notation. Transitive \(C\) fails both the neighbour and closure tests. Duplicating \(B_{0,0}\) as \(B_{0,1}\) breaks incomparability. These are three specific controls.

**CORRECT — COMPUTED, first control at line 165 and `check.py:190–191`.** Restoring the six terminal pin arcs to forward orientation gives four proper cuts instead of one at order 131. The two constants can now be chosen independently.

**GAP in the supplied evidence, repaired — second control at line 165, `check.py:192–193`.** The claim “also if all anchors of one colour have the same out-neighbours in \(F\)” concerns full cuts. The program prints 110 versus 45 cuts on the first 43 vertices in `order(V)`. A prefix cut need not extend. The code also merges both colours’ profiles and only prints the comparison.

**PROVED repair.** Take the first separator triangle of the affected colour as one side and all remaining vertices as the other. Its three vertices have identical external neighbourhoods. They agree on \(F\) by the change, on other anchors by the inter-triangle rules, and on ordinary vertices by position, since this triangle is nonterminal. No alternating square can use two identical crossing rows. This gives an extra proper acyclic cut even if only one colour’s profiles are merged. **COMPUTED** on the full 131-vertex instance with both colours merged to their respective type-0 masks, my enumerator found **401 proper cuts** up to exchange. I also directly verified the first colour-0 triangle as a side in the modified instance and its failure with the original masks.

**CORRECT as a historical sample — lines 9 and 168.** The corrected experiment record in `STATE.md:86–89, 101–102` gives \(3447+24+3543+1534=8548\) trials at orders 9–13, with repetitions possible. The earlier attribution of 3,543 cases to orders 14–15 was corrected. I did not replay those historical seeds. In a separate random walk preserving a known \(6:7\) cut, I checked (H) and found a successful four-vertex guess with propagation and uniform completion on each of 8,001 distinct labelled 13-vertex tournaments. These samples give no general guarantee.

## 9. Earlier work and editorial points

**CORRECT — source comparison, lines 15–17, 170 and 182.** BPY Theorem 21 concerns acyclic 2-dicolouring, which requires acyclicity inside both parts as well as across them and imposes no such lower bounds. Its algorithm does not immediately decide Problem 3. The earlier input-bounds reduction uses growing thresholds to select block sizes, so its hardness conclusion alone does not yield fixed bounds. The extension from the present reduction to all fixed pairs follows immediately from its large-side guarantee. I found no quick deduction of the fixed-\((2,2)\) hardness from the earlier results examined. [BPY, §4.2, Theorem 21](https://arxiv.org/pdf/2511.20246v1)

I made one plain web search on 2026-12-26 JST for `tournaments "spanning acyclic bipartite tournament" complexity NP-complete fixed bounds acyclic cut Bang-Jensen problem 3`. It returned the source question and related tournament problems. I found no earlier fixed-bounds solution in those results. I checked the local arXiv v1 text directly for Problem 3 and Theorem 21. The web tool could not open the versioned arXiv PDF directly. The original search history in line 170 was outside my independent search. No priority conclusion follows. [BPY, p. 4](https://arxiv.org/pdf/2511.20246v1#page=4) · [Accessible copy of the question](https://www.researchgate.net/publication/397984021_Acyclic_dichromatic_number_of_oriented_graphs/fulltext/69267841f4878b75fc79697c/Acyclic-dichromatic-number-of-oriented-graphs.pdf?origin=scientificContributions#page=4)

Two minor wording changes would improve reproducibility and precision.

- **Line 170.** Replace “makes the problem easier” with “the resulting problem is in P.” Strict complexity separation would require \(P\ne NP\).
- **`README.md:30`, `run_checks.sh:2–7`.** The assertion guarantee presumes ordinary Python execution. `PYTHONOPTIMIZE=1` disables assertions. A guard such as `if not __debug__: raise SystemExit("Assertions required")` would make the stated guarantee unconditional for the supplied Python program.

**Recommendation:** Accept the mathematical arguments. Add the three-vertex witness at line 165 so the full control claim has a proof in the paper itself.
